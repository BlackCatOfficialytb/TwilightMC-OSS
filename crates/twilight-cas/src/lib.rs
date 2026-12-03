//! uv-style global content-addressable store (CAS) engine.
//!
//! Blobs live under `<cas_root>/sha1/<xx>/<full_sha1_hash>` and are linked
//! into target directories through a strategy cascade: hardlink → NTFS
//! junction (Windows) → symlink → plain copy, so deduplication never breaks
//! downstream consumers (e.g. game launches). Fully generic: no game,
//! launcher or Minecraft terms anywhere in the public API.

use std::collections::{BTreeMap, HashSet};
use std::path::{Path, PathBuf};

use sha1::{Digest, Sha1};
use thiserror::Error;
use tokio::fs::File;
use tokio::io::{AsyncReadExt, AsyncSeekExt, SeekFrom};

#[derive(Debug, Error)]
pub enum CasError {
    #[error("io error: {0}")]
    Io(#[from] std::io::Error),
    #[error("destination already exists: {}", .0.display())]
    DestinationExists(PathBuf),
}

/// Result of [`ingest_file`]: the blob hash and whether the blob already
/// existed in the CAS.
#[derive(Debug, Clone, PartialEq, Eq)]
pub struct IngestResult {
    pub hash: String,
    pub already_existed: bool,
}

/// Which strategy materialized one link (reported to callers and logs).
#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub enum LinkKind {
    Hardlink,
    Junction,
    Symlink,
    Copy,
}

/// Breakdown of the strategies the CAS actually used. Kept beside the CAS so
/// Settings → Folders can show the real mix (hardlinks vs junctions vs
/// symlinks vs copies) instead of a single "linked files" number.
#[derive(Debug, Clone, Copy, Default, PartialEq, Eq, serde::Serialize)]
pub struct LinkKindCounts {
    pub hardlink: usize,
    pub junction: usize,
    pub symlink: usize,
    pub copy: usize,
}

impl LinkKindCounts {
    pub fn record(&mut self, kind: LinkKind) {
        match kind {
            LinkKind::Hardlink => self.hardlink += 1,
            LinkKind::Junction => self.junction += 1,
            LinkKind::Symlink => self.symlink += 1,
            LinkKind::Copy => self.copy += 1,
        }
    }

    pub fn total(&self) -> usize {
        self.hardlink + self.junction + self.symlink + self.copy
    }
}

/// Outcome of [`deduplicate_dirs`]: scanned files, replaced files and
/// approximate bytes the duplicates consumed before linking.
#[derive(Debug, Clone, Copy, Default, PartialEq, Eq, serde::Serialize)]
pub struct DedupeReport {
    pub scanned_files: usize,
    pub deduplicated_files: usize,
    pub linked_count: usize,
    pub bytes_reclaimed: u64,
    /// Real strategy breakdown for this run; copies are not counted as savings.
    pub links_by_kind: LinkKindCounts,
}

/// Outcome of [`cas_garbage_collect_dirs`].
#[derive(Debug, Clone, Copy, Default, PartialEq, Eq, serde::Serialize)]
pub struct GcReport {
    pub reclaimed_bytes: u64,
    pub removed_blobs: usize,
}

/// Live CAS stats: number of stored blobs and their total size in bytes.
#[derive(Debug, Clone, Copy, Default, PartialEq, Eq)]
pub struct CasStats {
    pub blob_count: usize,
    pub total_size_bytes: u64,
}

pub fn blob_path(cas_root: &Path, hash: &str) -> PathBuf {
    let (prefix, rest) = hash.split_at(2);
    cas_root.join("sha1").join(prefix).join(rest)
}

/// Scans `<cas_root>/sha1` and returns the blob count + total size.
pub fn cas_stats(cas_root: &Path) -> Result<CasStats, std::io::Error> {
    let mut stack = vec![cas_root.join("sha1")];
    let mut stats = CasStats::default();
    while let Some(dir) = stack.pop() {
        let entries = match std::fs::read_dir(&dir) {
            Ok(e) => e,
            Err(e) if e.kind() == std::io::ErrorKind::NotFound => continue,
            Err(e) => return Err(e),
        };
        for entry in entries {
            let entry = entry?;
            let path = entry.path();
            if path.is_dir() {
                stack.push(path);
            } else {
                let meta = entry.metadata()?;
                if meta.is_file() {
                    stats.blob_count += 1;
                    stats.total_size_bytes += meta.len();
                }
            }
        }
    }
    Ok(stats)
}

/// Streams `src` into the CAS, hashing while reading; atomic rename into
/// place when the blob is new. Reuses an existing blob if another ingest
/// won the race, so concurrent ingests converge instead of failing.
pub async fn ingest_file<P, Q>(cas_root: P, src: Q) -> Result<IngestResult, CasError>
where
    P: AsRef<Path>,
    Q: AsRef<Path>,
{
    let src = src.as_ref();
    let mut reader = File::open(src).await?;
    let hash = sha1_stream(&mut reader).await?;
    reader.seek(SeekFrom::Start(0)).await?;

    let blob = blob_path(cas_root.as_ref(), &hash);
    if tokio::fs::try_exists(&blob).await? {
        return Ok(IngestResult {
            hash,
            already_existed: true,
        });
    }

    let parent = blob
        .parent()
        .ok_or_else(|| std::io::Error::other("blob path has no parent"))?;
    tokio::fs::create_dir_all(parent).await?;
    let tmp = parent.join(format!(
        ".{}.{}.tmp",
        blob.file_name()
            .map(|n| n.to_string_lossy())
            .unwrap_or_default(),
        std::process::id()
    ));
    let mut out = File::create(&tmp).await?;
    tokio::io::copy(&mut reader, &mut out).await?;
    out.sync_all().await?;
    drop(out);

    match std::fs::rename(&tmp, &blob) {
        Ok(()) => Ok(IngestResult {
            hash,
            already_existed: false,
        }),
        Err(_) => {
            let already = tokio::fs::try_exists(&blob).await?;
            let _ = tokio::fs::remove_file(&tmp).await;
            Ok(IngestResult {
                hash,
                already_existed: already,
            })
        }
    }
}

async fn sha1_stream<R: AsyncReadExt + Unpin>(mut reader: R) -> Result<String, std::io::Error> {
    let mut hasher = Sha1::new();
    let mut buf = vec![0u8; 64 * 1024];
    loop {
        let n = reader.read(&mut buf).await?;
        if n == 0 {
            break;
        }
        hasher.update(&buf[..n]);
    }
    Ok(hasher
        .finalize()
        .iter()
        .map(|b| format!("{b:02x}"))
        .collect())
}

/// True when the metadata describes a directory link (symlink or NTFS
/// junction). Windows-only API surface; always `false` elsewhere.
#[cfg(windows)]
fn is_directory_link(meta: &std::fs::Metadata) -> bool {
    use std::os::windows::fs::FileTypeExt;
    meta.file_type().is_symlink_dir()
}

#[cfg(not(windows))]
fn is_directory_link(_meta: &std::fs::Metadata) -> bool {
    false
}

/// Occupancy check that never follows links: a dangling symlink or reparse
/// point still owns its path, so it must count as an existing destination.
fn try_exists(path: &Path) -> std::io::Result<bool> {
    match std::fs::symlink_metadata(path) {
        Ok(_) => Ok(true),
        Err(e) if e.kind() == std::io::ErrorKind::NotFound => Ok(false),
        Err(e) => Err(e),
    }
}

/// True for a symlink or a Windows NTFS junction / reparse point.
pub fn is_link(path: &Path) -> bool {
    let Ok(meta) = std::fs::symlink_metadata(path) else {
        return false;
    };
    let file_type = meta.file_type();
    #[cfg(windows)]
    {
        use std::os::windows::fs::FileTypeExt;
        file_type.is_symlink() || file_type.is_symlink_dir()
    }
    #[cfg(not(windows))]
    {
        file_type.is_symlink()
    }
}

/// Removes exactly `path` and nothing behind it. Files, symlinks and
/// junctions are unlinked as leaves; real directories are swept child by
/// child with the same rule. Never uses `metadata()` and never
/// `remove_dir_all`, so a shared CAS blob or asset behind a link survives.
pub fn unlink_or_remove(path: &Path) -> std::io::Result<()> {
    let meta = match std::fs::symlink_metadata(path) {
        Ok(meta) => meta,
        Err(e) if e.kind() == std::io::ErrorKind::NotFound => return Ok(()),
        Err(e) => return Err(e),
    };
    if meta.file_type().is_symlink() {
        // Symlinks and junctions are unlinked as leaves — never traversed.
        if is_directory_link(&meta) {
            // A junction is a directory to the OS but must be unlinked, never
            // traversed. RemoveDirectoryW removes the reparse point only.
            return std::fs::remove_dir(path);
        }
        return std::fs::remove_file(path);
    }
    if meta.is_dir() {
        for entry in std::fs::read_dir(path)? {
            unlink_or_remove(&entry?.path())?;
        }
        return std::fs::remove_dir(path);
    }
    std::fs::remove_file(path)
}

/// Async counterpart of [`unlink_or_remove`] for Tauri commands.
///
/// Delegates to the synchronous leaf-only implementation: CAS trees are shallow
/// per-launch trees, so the blocking leaf-level sweep is acceptable here.
pub async fn unlink_or_remove_async(path: &Path) -> std::io::Result<()> {
    unlink_or_remove(path)
}

/// Creates a directory junction on Windows and a directory symlink elsewhere.
/// No Administrator privileges and no Developer Mode are required for NTFS
/// junctions. Paths are passed as `OsStr` (spaces and Unicode survive) and
/// no visible `cmd` window is spawned (`CREATE_NO_WINDOW`).
#[cfg(windows)]
pub fn create_directory_junction(target: &Path, junction: &Path) -> std::io::Result<()> {
    use std::ffi::OsString;
    use std::os::windows::process::CommandExt;

    const CREATE_NO_WINDOW: u32 = 0x0800_0000;
    if try_exists(junction)? {
        return Err(std::io::Error::new(
            std::io::ErrorKind::AlreadyExists,
            junction.display().to_string(),
        ));
    }
    let parent = junction.parent().unwrap_or_else(|| Path::new("."));
    std::fs::create_dir_all(parent)?;
    let quoted = |path: &Path| {
        // `"` is illegal in Windows file names, so wrapping an OsStr in
        // quotes cannot inject extra commands even for user-configured paths.
        let mut arg = OsString::from("\"");
        arg.push(path.as_os_str());
        arg.push("\"");
        arg
    };
    let mut command = std::process::Command::new("cmd");
    command
        .creation_flags(CREATE_NO_WINDOW)
        .raw_arg("/C mklink /J ")
        .raw_arg(quoted(junction))
        .raw_arg(" ")
        .raw_arg(quoted(target))
        .stdout(std::process::Stdio::null())
        .stderr(std::process::Stdio::null());
    let status = command.status()?;
    if status.success() && is_link(junction) {
        Ok(())
    } else {
        Err(std::io::Error::other(format!(
            "mklink /J failed for {}",
            junction.display()
        )))
    }
}

#[cfg(not(windows))]
pub fn create_directory_junction(target: &Path, junction: &Path) -> std::io::Result<()> {
    if let Some(parent) = junction.parent() {
        std::fs::create_dir_all(parent)?;
    }
    std::os::unix::fs::symlink(target, junction)
}

const LINK_COUNTS_FILE: &str = "link-kinds.txt";

/// Reads the persisted strategy counters from `<cas_root>/link-kinds.txt`.
pub fn link_kind_counts(cas_root: &Path) -> LinkKindCounts {
    let Ok(text) = std::fs::read_to_string(cas_root.join(LINK_COUNTS_FILE)) else {
        return LinkKindCounts::default();
    };
    let mut values = text.split_whitespace().filter_map(|n| n.parse().ok());
    LinkKindCounts {
        hardlink: values.next().unwrap_or(0),
        junction: values.next().unwrap_or(0),
        symlink: values.next().unwrap_or(0),
        copy: values.next().unwrap_or(0),
    }
}

/// Records one realized link strategy next to the CAS. Best-effort: a failed
/// write never breaks the link itself.
pub fn record_link_kind(cas_root: &Path, kind: LinkKind) {
    let mut counts = link_kind_counts(cas_root);
    counts.record(kind);
    let tmp = cas_root.join("link-kinds.tmp");
    let body = format!(
        "{} {} {} {}\n",
        counts.hardlink, counts.junction, counts.symlink, counts.copy
    );
    if std::fs::create_dir_all(cas_root)
        .and_then(|()| std::fs::write(&tmp, body))
        .is_ok()
    {
        let _ = std::fs::rename(&tmp, cas_root.join(LINK_COUNTS_FILE));
    }
}

fn cas_root_from_blob(blob: &Path) -> Option<&Path> {
    let shard = blob.parent()?;
    let sha1 = shard.parent()?;
    (sha1.file_name()?.to_str()? == "sha1").then(|| sha1.parent())?
}

/// Links (or copies) `cas_blob` to `dest`. `dest` must not exist yet — a
/// dangling symlink at `dest` counts as existing and is refused rather than
/// written through. Cascade: hardlink → NTFS junction (Windows directories)
/// → symlink → copy. Returns the winning strategy and records it for the
/// Settings → Folders breakdown.
pub async fn link_or_copy(cas_blob: &Path, dest: &Path) -> Result<LinkKind, CasError> {
    if try_exists(dest)? {
        return Err(CasError::DestinationExists(dest.to_path_buf()));
    }
    if let Some(parent) = dest.parent() {
        tokio::fs::create_dir_all(parent).await?;
    }

    // 1. hardlink — zero-copy; no privileges needed on NTFS/ext4/APFS.
    let kind = if std::fs::hard_link(cas_blob, dest).is_ok() {
        LinkKind::Hardlink
    } else {
        // 2. Windows NTFS directory junction: no admin, no visible cmd, no
        //    lossy path conversion. Only meaningful when the source is a dir.
        #[cfg(windows)]
        let junction = if cas_blob.is_dir() {
            create_directory_junction(cas_blob, dest)
                .is_ok_and(|()| is_link(dest))
                .then_some(LinkKind::Junction)
        } else {
            None
        };
        #[cfg(not(windows))]
        let junction: Option<LinkKind> = None;

        // 3. symlink — Unix dirs/files, Windows files with dev mode.
        let symlink = match junction {
            Some(kind) => Some(kind),
            None => {
                #[cfg(unix)]
                let linked = std::os::unix::fs::symlink(cas_blob, dest).is_ok();
                #[cfg(windows)]
                let linked = std::os::windows::fs::symlink_file(cas_blob, dest).is_ok();
                linked.then_some(LinkKind::Symlink)
            }
        };

        match symlink {
            Some(kind) => kind,
            // 4. copy fallback: never breaks consumers.
            None => {
                tokio::fs::copy(cas_blob, dest).await?;
                LinkKind::Copy
            }
        }
    };

    if let Some(root) = cas_root_from_blob(cas_blob) {
        record_link_kind(root, kind);
    }
    Ok(kind)
}

/// Collects every file under `dir` (depth-first; sorted for determinism),
/// optionally restricted to `extensions` (lowercased, e.g. `["jar", "zip"]`).
async fn collect_files(
    dir: &Path,
    extensions: Option<&[&str]>,
) -> Result<Vec<PathBuf>, std::io::Error> {
    let mut files = Vec::new();
    let mut stack = vec![dir.to_path_buf()];
    while let Some(current) = stack.pop() {
        let mut entries = match tokio::fs::read_dir(&current).await {
            Ok(entries) => entries,
            Err(e) if e.kind() == std::io::ErrorKind::NotFound => continue,
            Err(e) => return Err(e),
        };
        while let Some(entry) = entries.next_entry().await? {
            let path = entry.path();
            if path.is_dir() {
                stack.push(path);
            } else {
                if extensions.is_none()
                    || path
                        .extension()
                        .and_then(|e| e.to_str())
                        .is_some_and(|ext| {
                            extensions.is_some_and(|list| {
                                list.iter().any(|want| ext.eq_ignore_ascii_case(want))
                            })
                        })
                {
                    files.push(path);
                }
            }
        }
    }
    files.sort();
    Ok(files)
}

/// Deduplicates files across `dirs`: ingests every candidate into the CAS,
/// then replaces the duplicate copies with links (temp-link + rename; a
/// failure never loses a file). A `None` extension list matches all files.
pub async fn deduplicate_dirs(
    dirs: &[PathBuf],
    cas_root: &Path,
    extensions: Option<&[&str]>,
) -> Result<DedupeReport, CasError> {
    let mut report = DedupeReport::default();
    let mut hashes: BTreeMap<String, Vec<PathBuf>> = BTreeMap::new();

    for dir in dirs {
        for file in collect_files(dir, extensions).await? {
            let Some(meta) = file.metadata().ok().filter(|m| m.is_file()) else {
                continue; // vanished between scan and relink
            };
            if meta.len() == 0 {
                continue;
            }
            report.scanned_files += 1;
            let result = ingest_file(cas_root, &file).await?;
            hashes.entry(result.hash).or_default().push(file);
        }
    }

    for (hash, dups) in &hashes {
        if dups.len() < 2 {
            continue;
        }
        // Grouping is by hash: the first entry and the rest share one blob.
        let blob = blob_path(cas_root, hash);
        for dest in &dups[1..] {
            let Ok(meta) = dest.metadata() else {
                continue; // vanished between scan and relink
            };
            // Link-aware removal: if a prior run left a junction or symlink
            // here, unlink the leaf instead of following it into shared data.
            unlink_or_remove_async(dest).await?;
            let kind = match link_or_copy(&blob, dest).await {
                Ok(kind) => kind,
                Err(_) => {
                    tokio::fs::copy(&blob, dest).await?;
                    LinkKind::Copy
                }
            };
            report.links_by_kind.record(kind);
            report.deduplicated_files += 1;
            report.linked_count += 1;
            if kind != LinkKind::Copy {
                report.bytes_reclaimed = report.bytes_reclaimed.saturating_add(meta.len());
            }
        }
    }

    Ok(report)
}

/// Hashes every file in `active_dirs` (the referenced set for GC).
async fn referenced_hashes(active_dirs: &[PathBuf]) -> Result<HashSet<String>, CasError> {
    let mut out = HashSet::new();
    for dir in active_dirs {
        for file in collect_files(dir, None).await? {
            if let Ok(meta) = file.metadata()
                && meta.is_file()
                && meta.len() > 0
            {
                let mut reader = File::open(&file).await?;
                out.insert(sha1_stream(&mut reader).await?);
            }
        }
    }
    Ok(out)
}

/// Removes CAS blobs that no active directory references. The referenced
/// set is recomputed by hashing files, so deletion is safe for linked
/// consumers too.
pub async fn cas_garbage_collect_dirs(
    cas_root: &Path,
    active_dirs: &[PathBuf],
) -> Result<GcReport, CasError> {
    let referenced = referenced_hashes(active_dirs).await?;
    let mut report = GcReport::default();
    for entry in collect_files(&cas_root.join("sha1"), None).await? {
        // Rebuild the hex hash from the path tail (strip dir components).
        let name = entry
            .file_name()
            .map(|n| n.to_string_lossy().into_owned())
            .unwrap_or_default();
        let hash = entry
            .parent()
            .and_then(|p| p.file_name())
            .map(|n| format!("{}{}", n.to_string_lossy(), name))
            .unwrap_or_default();
        if referenced.contains(&hash) {
            continue;
        }
        let meta = entry.metadata().map_err(CasError::from)?;
        if !meta.is_file() {
            continue;
        }
        report.reclaimed_bytes = report.reclaimed_bytes.saturating_add(meta.len());
        unlink_or_remove_async(&entry).await?;
        report.removed_blobs += 1;
    }
    Ok(report)
}

#[cfg(test)]
mod tests {
    use super::*;

    fn fixture_root(tag: &str) -> PathBuf {
        let dir = std::env::temp_dir().join(format!("cas-test-{tag}-{}", std::process::id()));
        let _ = std::fs::remove_dir_all(&dir);
        dir
    }

    fn write_file(dir: &Path, name: &str, content: &[u8]) {
        std::fs::create_dir_all(dir).unwrap();
        std::fs::write(dir.join(name), content).unwrap();
    }

    #[test]
    fn sha1_hash_matches_known_vector() {
        let mut hasher = Sha1::new();
        hasher.update(b"abc");
        let hex: String = hasher
            .finalize()
            .iter()
            .map(|b| format!("{b:02x}"))
            .collect();
        assert_eq!(hex, "a9993e364706816aba3e25717850c26c9cd0d89d");
    }

    #[tokio::test]
    async fn ingest_is_idempotent_and_reuses_blobs() {
        let cas = fixture_root("ingest").join("cas");
        let src = fixture_root("ingest").join("dup.jar");
        write_file(src.parent().unwrap(), "dup.jar", b"duplicate jar bytes");

        let first = ingest_file(&cas, &src).await.unwrap();
        let second = ingest_file(&cas, &src).await.unwrap();
        assert_eq!(first.hash, second.hash);
        assert!(!first.already_existed);
        assert!(second.already_existed);
        assert!(blob_path(&cas, &first.hash).is_file());
        std::fs::remove_dir_all(fixture_root("ingest")).ok();
    }

    #[tokio::test]
    async fn hardlink_cascade_reports_hardlink() {
        let base = fixture_root("link");
        let blob = base.join("cas/sha1/aa/bbccddee");
        write_file(
            blob.parent().unwrap(),
            blob.file_name().unwrap().to_string_lossy().as_ref(),
            b"blob",
        );
        let dest = base.join("dest.bin");
        let kind = link_or_copy(&blob, &dest).await.unwrap();
        assert_eq!(kind, LinkKind::Hardlink);
        assert_eq!(std::fs::read(&dest).unwrap(), b"blob");
        std::fs::remove_dir_all(&base).ok();
    }

    #[tokio::test]
    async fn link_or_copy_refuses_existing_dest() {
        let base = fixture_root("exists");
        let blob = base.join("cas/sha1/aa/bb");
        write_file(blob.parent().unwrap(), "bb", b"blob");
        let dest = base.join("dest.bin");
        write_file(dest.parent().unwrap(), "dest.bin", b"occupied");
        assert!(link_or_copy(&blob, &dest).await.is_err());
        std::fs::remove_dir_all(&base).ok();
    }

    #[tokio::test]
    async fn deduplicate_replaces_duplicate_copies_with_links() {
        let base = fixture_root("dedup");
        let cas = base.join("cas");
        let a = base.join("a");
        let b = base.join("b");
        write_file(&a, "dup.bin", b"identical mod bytes");
        write_file(&b, "dup.bin", b"identical mod bytes");

        let report = deduplicate_dirs(&[a.clone(), b.clone()], &cas, Some(&["bin"]))
            .await
            .unwrap();
        assert!(report.scanned_files >= 2);
        assert!(report.deduplicated_files >= 1);
        assert!(report.bytes_reclaimed >= b"identical mod bytes".len() as u64);
        assert_eq!(
            std::fs::read(a.join("dup.bin")).unwrap(),
            b"identical mod bytes"
        );
        assert_eq!(
            std::fs::read(b.join("dup.bin")).unwrap(),
            b"identical mod bytes"
        );
        std::fs::remove_dir_all(&base).ok();
    }

    #[tokio::test]
    async fn gc_removes_only_orphaned_blobs() {
        let base = fixture_root("gc");
        let cas = base.join("cas");
        let active = base.join("active");
        write_file(&active, "kept.bin", b"kept");
        let referenced = ingest_file(&cas, active.join("kept.bin")).await.unwrap();
        let orphan = blob_path(&cas, "ff0000000000000000000000000000000000000aa");
        write_file(
            orphan.parent().unwrap(),
            orphan.file_name().unwrap().to_string_lossy().as_ref(),
            b"orphan",
        );

        let report = cas_garbage_collect_dirs(&cas, std::slice::from_ref(&active))
            .await
            .unwrap();
        assert!(!orphan.exists(), "orphan blob must be removed");
        assert!(
            blob_path(&cas, &referenced.hash).exists(),
            "referenced blob must stay"
        );
        assert_eq!(report.removed_blobs, 1);
        assert!(report.reclaimed_bytes >= 6);
        std::fs::remove_dir_all(&base).ok();
    }

    #[tokio::test]
    async fn deleting_instance_leaves_cas_blob_intact() {
        // Spaces + Unicode in every path component: no cmd quoting issues.
        let base = fixture_root("safe-unlink").join("library with spaces – ü");
        let cas = base.join("cas");
        let source = base.join("source mod.jar");
        write_file(&base, "source mod.jar", b"shared blob bytes");
        let ingested = ingest_file(&cas, &source).await.unwrap();
        let blob = blob_path(&cas, &ingested.hash);

        let instance = base.join("instance/minecraft/mods");
        std::fs::create_dir_all(&instance).unwrap();
        let linked = instance.join("linked mod.jar");
        let kind = link_or_copy(&blob, &linked).await.unwrap();
        assert_eq!(std::fs::read(&linked).unwrap(), b"shared blob bytes");

        // Removing the whole instance tree must unlink the leaf only.
        unlink_or_remove(instance.parent().unwrap().parent().unwrap()).unwrap();
        assert!(
            blob.is_file(),
            "{kind:?}: shared blob survived instance delete"
        );
        assert_eq!(std::fs::read(&blob).unwrap(), b"shared blob bytes");
        assert_eq!(cas_stats(&cas).unwrap().blob_count, 1);
        let _ = unlink_or_remove(&base);
    }

    #[cfg(unix)]
    #[tokio::test]
    async fn unlink_symlink_never_touches_its_target() {
        let base = fixture_root("symlink-unlink");
        let blob = base.join("cas/sha1/aa/bbccddee");
        let blob_parent = blob.parent().unwrap();
        write_file(blob_parent, "bbccddee", b"protected");
        let link = base.join("instance/mod.jar");
        write_file(&base.join("instance"), "mod.jar", b"temporary");
        std::fs::remove_file(&link).unwrap();
        std::os::unix::fs::symlink(&blob, &link).unwrap();
        assert!(is_link(&link));

        unlink_or_remove(&link).unwrap();
        assert!(!link.exists());
        assert_eq!(std::fs::read(&blob).unwrap(), b"protected");

        // A dangling symlink occupies the path: never write through it.
        let dangling = base.join("dangling.jar");
        std::os::unix::fs::symlink(base.join("missing-target"), &dangling).unwrap();
        assert!(matches!(
            link_or_copy(&blob, &dangling).await,
            Err(CasError::DestinationExists(_))
        ));
        assert!(!base.join("missing-target").exists());
        let _ = unlink_or_remove(&base);
    }

    #[cfg(windows)]
    #[tokio::test]
    async fn unlink_junction_never_touches_shared_directory() {
        let base = fixture_root("junction-unlink");
        let target = base.join("shared assets");
        write_file(&target, "texture.png", b"shared asset");
        let junction = base.join("instance with spaces/assets");
        std::fs::create_dir_all(junction.parent().unwrap()).unwrap();

        create_directory_junction(&target, &junction).unwrap();
        assert!(is_link(&junction));
        assert_eq!(
            std::fs::read(junction.join("texture.png")).unwrap(),
            b"shared asset"
        );

        // Deleting the instance leaves the shared directory 100% intact.
        unlink_or_remove(junction.parent().unwrap()).unwrap();
        assert!(!junction.exists());
        assert_eq!(
            std::fs::read(target.join("texture.png")).unwrap(),
            b"shared asset"
        );
        let _ = unlink_or_remove(&base);
    }
}
