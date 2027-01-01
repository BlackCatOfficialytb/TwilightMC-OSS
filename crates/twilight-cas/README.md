# twilight-cas

[![crates.io](https://img.shields.io/crates/v/twilight-cas.svg?style=flat-square)](https://crates.io/crates/twilight-cas)
[![docs.rs](https://docs.rs/twilight-cas/badge.svg?style=flat-square)](https://docs.rs/twilight-cas)
[![License: Apache-2.0](https://img.shields.io/badge/License-Apache--2.0-blue.svg?style=flat-square)](https://github.com/BlackCatOfficialytb/TwilightMC-OSS/blob/main/LICENSE.md)

uv-style **global content-addressable store (CAS)** engine — a small,
dependency-light library (`tokio`, `sha1`, `sha2`, optional `blake3`,
`reflink-copy`, `thiserror`, `serde`) built for game launchers and AI model
managers. It is **Apache-2.0 licensed** and completely game- and
launcher-agnostic.

## Planned rename (`twilightmc-cas`)

Not published yet: the real `Apache-2.0` implementation is planned to move to
the `twilightmc-cas` crate name first. After that, `twilight-cas` `0.3.2` will
be published as a thin deprecated compatibility wrapper re-exporting
`pub use twilightmc_cas::*;`. See the migration checklist in the repository
`TODO.md`.

## Layout

```
<cas_root>/sha1/<xx>/<full_sha1_hash>      # HashAlgorithm::Sha1 (default)
<cas_root>/sha256/<xx>/<full_sha256_hash>  # HashAlgorithm::Sha256 (opt-in)
<cas_root>/blake3/<xx>/<full_blake3_hash>  # HashAlgorithm::Blake3 (feature)
```

## API overview

```rust
// Hash + atomic ingest (existing blobs are reused; renames are atomic).
let result = twilight_cas::ingest_file(&cas_root, "big.jar").await?;
let blob = twilight_cas::blob_path(&cas_root, &result.hash); // <cas_root>/sha1/..

// SHA-256 works the same way, in its own store directory.
let result = twilight_cas::ingest_file_with(&cas_root, "model.bin",
    twilight_cas::HashAlgorithm::Sha256).await?;
let blob = twilight_cas::blob_path_with(&cas_root,
    twilight_cas::HashAlgorithm::Sha256, &result.hash); // <cas_root>/sha256/..

// Enable the `blake3` feature to use BLAKE3 in the same API.
let result = twilight_cas::ingest_file_with(&cas_root, "model.bin",
    twilight_cas::HashAlgorithm::Blake3).await?;

// Link an existing blob to any destination (reflink → hardlink → NTFS
// junction → symlink → copy). `dest` must not exist yet; failure modes still
// produce a valid file, just as a copy.
let kind = twilight_cas::link_or_copy(&blob, "dest.jar").await?;
// LinkKind::Reflink | Hardlink | Junction | Symlink | Copy

// Generic deduplication: replace duplicate copies in `dirs` with links.
let report = twilight_cas::deduplicate_dirs(&dirs, &cas_root, Some(&["jar", "zip"])).await?;
// Or configure algorithm + concurrency cap explicitly:
let report = twilight_cas::deduplicate_dirs_with_options(
    &dirs,
    &cas_root,
    None,
    twilight_cas::DedupeOptions {
        algorithm: twilight_cas::HashAlgorithm::Sha256,
        max_concurrency: Some(4),
    },
).await?;
// DedupeReport { scanned_files, deduplicated_files, linked_count,
//                bytes_reclaimed, links_by_kind, already_linked_files }

// Generic GC: remove CAS blobs referenced by no active directory (or scope to one algorithm store).
let report = twilight_cas::cas_garbage_collect_dirs(&cas_root, &active_dirs).await?;
let sha256_gc = twilight_cas::cas_garbage_collect_dirs_with(
    &cas_root,
    &active_dirs,
    twilight_cas::HashAlgorithm::Sha256,
).await?;
// GcReport { reclaimed_bytes, removed_blobs }

// Live stats for dashboards (counts every algorithm store).
let stats = twilight_cas::cas_stats(&cas_root)?; // CasStats { blob_count, total_size_bytes }
```

## v0.3.1 highlights

Cross-process safety polish: ingest, dedupe and garbage collection now
serialize on a `<cas_root>/.cas.lock` OS advisory lock (released automatically
on crash, so no stale lock files). GC's reference scan propagates every
non-`NotFound` metadata error instead of skipping unreadable entries, and the
dedupe publish fallback stages a second temp copy and atomically renames it
into place, so a consumer file is never unlinked before a complete replacement
is ready.

## v0.3.0 highlights

Optional `blake3` Cargo feature adds `HashAlgorithm::Blake3` (the enum is
now `#[non_exhaustive]`, so future algorithms can land in minor releases).
Garbage collection no longer deletes blobs that are still referenced:
0-byte files record the empty-content digest for every algorithm, active
symlinks pointing into the store record their blob hash lexically, and the
reference scan descends into nested symlinked/junction directories with a
visited-directory cycle guard. The incomplete-scan guard
(`CasError::UnsafeGc`) now keys on non-empty references, so a stray empty
file cannot make a partial scan look complete.

## v0.2.1 highlights

Safety hardening: blob ingest now propagates rename failures instead of
reporting a missing blob as success, deduplication never unlinks a consumer
file unless the blob verifiably exists (replacement links are built at a
temp sibling and renamed over), and garbage collection refuses to run when
an active directory is missing/unmounted or the referenced scan comes back
empty while blobs exist (`CasError::UnsafeGc`; use
`cas_garbage_collect_dirs_forced` only after independently verifying the
scan). Dedup/candidate directory traversal does not follow symlinked
directories (the v0.3.0 GC reference scan follows them with a cycle guard,
since following is the only way to see references inside shared folders).

## v0.2.0 highlights

### True CoW reflinks first (`LinkKind::Reflink`)

The strategy cascade now starts with a real copy-on-write clone instead of a
hardlink:

```
Reflink (APFS clonefile / Linux Btrfs-XFS FICLONE / Windows ReFS block clone)
  → Hardlink
  → NTFS directory junction (directories, Windows)
  → Symlink
  → Copy
```

A reflink is as instant as a hardlink but gets its own inode and its own
metadata, so writing to the linked file never mutates the shared blob. When
the filesystem cannot clone extents the cascade falls through to the previous
behaviour unchanged — existing callers keep working, and the realized mix is
reported per strategy (`LinkKindCounts`, now including `reflinks`; the
persisted `link-kinds.txt` counter gained a fifth column and still reads
files written by 0.1.x).

### Hash algorithms

`HashAlgorithm::Sha1` stays the default and first-class store, so existing
`<cas_root>/sha1/<xx>/<hash>` stores and callers are untouched.
`HashAlgorithm::Sha256` (via `sha2`) writes to `<cas_root>/sha256/<xx>/<hash>`
for external, general-purpose Rust adopters. With the optional `blake3` Cargo
feature, `HashAlgorithm::Blake3` writes to `<cas_root>/blake3/<xx>/<hash>`.
`cas_stats` and the garbage collector cover every enabled algorithm store that
exists.

### Zero-read already-linked skip

Before a candidate is opened, the scan compares its platform file identity —
`dev`/`ino` from `MetadataExt` on Unix, volume serial + file index
(`GetFileInformationByHandle`) on Windows — against an in-memory index of
multi-linked CAS blobs. Files that are *already* hardlinked to their blob are
resolved in microseconds with **zero disk reads, zero hashing and zero
relinking**; repeat `deduplicate_dirs` runs over an already-deduplicated
library touch metadata only. The same check short-circuits `ingest_file`, and
resolves GC's referenced set without re-reading linked files.

### Bounded parallel I/O

`deduplicate_dirs` and `cas_garbage_collect_dirs` no longer hash file by file.
Hashing, blob creation and GC reference scanning run as blocking tasks on a
pool capped at `std::thread::available_parallelism()` (bounded by a
`tokio::sync::Semaphore`, with 64 KiB `BufReader`s), so multi-core machines get
multi-core throughput without exhausting file descriptors. GC hashes each
referenced file once even when several algorithm stores are present.

## Design notes

- **Strategy cascade, zero privilege required**: hardlinks on NTFS/ext4/APFS
  work without admin; Windows junctions work without developer mode; the
  final fallback is a plain file copy — links degrade gracefully instead of
  breaking consumers.
- **Atomic ingestion**: blobs are written to a uniquely named temp file and
  renamed, so concurrent ingests converge and interrupted writes never leave
  corrupt blobs.
- **No IPC, no OS deps**: everything is filesystem + `tokio` — safe to embed
  in other tools.

## License

Apache-2.0 (like `twilight-manifest`, `twilight-downloader`,
`twilight-runtime`, `twilight-horizon`). The full license text ships with this
crate as [`LICENSE`](LICENSE); the launcher's multi-tier licensing policy —
including the AGPL-3.0-or-later application tier and commercial alternatives —
is documented at
<https://github.com/BlackCatOfficialytb/TwilightMC-OSS/blob/main/LICENSE.md>.
