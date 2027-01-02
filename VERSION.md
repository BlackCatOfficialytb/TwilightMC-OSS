# VERSION.md — TwilightMC Release & Deprecation Policy

## 1. Version format

Every published artifact — crates, the CLI executable and release tags —
carries the product version, presented in **PEP 440 / Classic Minecraft**
notation:

```
TwilightMC Bolide (vX.Y.ZaN)
TwilightMC Star (vX.Y.ZbN)
TwilightMC Star (vX.Y.ZpreN)
TwilightMC Star (vX.Y.ZrcN)
TwilightMC vX.Y.Z
TwilightMC Snapshot vX.Y.Z-ddmmyyyy-<commit>
```

The `vX.Y.Z` semantics below drive every numbered channel — **Stable, Star
and Bolide**; a Snapshot reuses the same triple as its milestone target (§2):

- **X — major upgrade.** Breaking changes (renamed/removed subcommands,
  changed flag semantics, unreadable on-disk formats) increment X.
- **Y — minor update.** Backwards-compatible features increment Y.
- **Z — subupdate.** Bug fixes and identical-behaviour repairs increment Z.
  The subupdate component may be omitted in prose: `v1.2` is shorthand for
  `v1.2.0`. Official release tags always spell out the full `vX.Y.Z`.
- **`aN`** — Bolide (alpha) build `N` of that milestone. `N` starts at `1`
  and increases for every Bolide build of the same `X.Y.Z`.
- **`bN`** — Star (beta) build `N` of that milestone. `N` starts at `1` and
  increases for every Star build of the same `X.Y.Z`.
- **`preN`** - Feature-frozen Star pre-release build `N` of that milestone.
  `N` starts at `1` and increases for every pre-release of the same
  `X.Y.Z`. Pre-releases are Star-channel builds: they use the Star
  channel, badge `Pre-release`, and rank above every Star beta of
  the same milestone (`bN < preN`), below the milestone `vX.Y.Z`.
- **`rcN`** - Star release candidate build `N` of that milestone. `N`
  starts at `1` and increases for every release candidate of the same
  `X.Y.Z`. Release candidates are Star-channel builds: they use the Star
  channel, badge `RC`, and rank above every Star pre-release and beta of
  the same milestone (`bN < preN < rcN`), below the milestone `vX.Y.Z`.
- **`<commit>`** in snapshots — short git hash of the built revision
  (minimum 7 characters).

### Example strings

```
v1.2.0                   → TwilightMC v1.2.0
v2.1.3                   → TwilightMC v2.1.3
v1.2.3a1                 → TwilightMC Bolide (v1.2.3a1)
v1.2.3a2                 → TwilightMC Bolide (v1.2.3a2)
v1.2.3b1                 → TwilightMC Star (v1.2.3b1)
v1.2.3pre1                 → TwilightMC Star (v1.2.3pre1)
v1.2.3rc1                 → TwilightMC Star (v1.2.3rc1)
v1.2.3-06112026-6c2d471  → TwilightMC Snapshot v1.2.3-06112026-6c2d471
```

The `vX.Y` shorthand is prose-only. Official release tags — the ones that
trigger the release workflows — always spell out the full `vX.Y.Z`
(`v1.0.0`, never `v1.0`) so tag ordering and comparisons stay unambiguous.
Bolide/Star suffixes are lowercase and directly appended, exactly like
classic Minecraft `1.8.9a`-style builds and PEP 440 pre-releases.

Historical tags `alpha-vX.Y.Z[...]` and `beta-vX.Y.Z-bN` remain valid and
are still recognised by the release workflows and the in-app updater; new
builds use the compact `vX.Y.ZaN` / `vX.Y.ZbN` / `vX.Y.ZpreN` /
`vX.Y.ZrcN` spelling only.

All crates in the workspace share one release train (`version.workspace =
true` in every crate), so the workspace `version` field is the numeric part
of the product version; in the two-component case it always carries the
implicit `.0`.

## 2. Release channels

| Channel     | Tag / version string              | Meaning |
|-------------|-----------------------------------|---------|
| **Stable**    | `vX.Y.Z`                          | No suffix. Fully supported: bug-fix releases are cut against the latest Stable minor only. |
| **Star**      | `vX.Y.ZbN`, `vX.Y.ZpreN`, `vX.Y.ZrcN`, `N ≥ 1`               | *Beta*. Feature-complete for the upcoming milestone. Public API and on-disk formats are frozen; only bug fixes and polish land. Legacy `beta-vX.Y.Z-bN` tags are still accepted. |
| **Bolide**    | `vX.Y.ZaN`, `N ≥ 1`               | *Alpha*. May crash, may rewrite formats. APIs, CLI flags and staging layouts can change without notice between Bolide numbers. Legacy `alpha-vX.Y.Z` / `alpha-vX.Y.Z-bN` tags are still accepted. |
| **Snapshot**  | tag `snapshot`; `vX.Y.Z-ddmmyyyy-<commit>` | *Rolling*. Built straight from `main`, at least one per week while development is active. `ddmmyyyy` is the build date (two-digit day and month, four-digit year — `06112026` = 6 November 2026). Snapshots are **never patched** — a bad snapshot is superseded by the next one. |

Pre-release tags (`vX.Y.ZpreN`, e.g. `v0.1.0pre1`) are Star-channel
builds: they use the Star channel, badge `Pre-release`, and rank above
every Star beta of the same milestone (`bN < preN`), below the
milestone's Stable. Release candidate tags (`vX.Y.ZrcN`, e.g.
`v0.1.0rc1`) are final pre-stable Star-channel builds: badge `RC`, ranking
above every pre-release and beta of the same milestone
(`bN < preN < rcN`), below the milestone's Stable.

`X.Y.Z` on a Star/Bolide/Snapshot build is the milestone **target** it is
believed to ship as, and must be `>=` the highest published version.

### Rolling snapshot tag

Snapshot builds always publish to the single rolling git tag `snapshot` —
never to dated or per-commit tags — and every push to `main` replaces the
previous snapshot release: the `snapshot` tag is force-moved to the built
commit, the old release object is deleted (the tag is kept so the fixed
`.../releases/tag/snapshot` URL stays valid), and a brand-new `--prerelease`
release is created immediately so GitHub assigns a fresh `published_at`
and the rolling snapshot stays at the top of the Releases list. The rolling tag
carries no version information itself: the **release title** spells the full
identity (`TwilightMC Snapshot vX.Y.Z-ddmmyyyy-<commit>`) and every artifact
or archive is named with the same full identity
(`twilight-snapshot-vX.Y.Z-ddmmyyyy-<commit>-<platform-toolchain>`), plus a
`checksums.sha256` alongside them. Archives ship as `.zip` on Windows and
macOS and as `.tar.zst` (Zstandard) on Linux.

### Ascending order for the same milestone

```
v1.2.3-06112026-6c2d471 < v1.2.3a1 < v1.2.3a2 < v1.2.3b1 < v1.2.3pre1 < v1.2.3rc1 < v1.2.3
```

the last snapshot of a milestone is the last thing you test *before* it goes
Stable.

## 3. Ordering rules

The format is deliberately *not* strict SemVer 2.0.0 — the two-component
`vX.Y` shorthand and the zero-padded snapshot date would both fail SemVer
validators — so precedence is defined here:

1. Compare X, then Y, then Z (a missing Z counts as `0`).
2. Same numbers: channel ranking is **Stable > Star > Bolide > Snapshot**.
3. Star/Bolide: higher `N` is newer; Star pre-releases (`preN`) rank above every Star beta of the same milestone (`bN < preN`), and Star release candidates (`rcN`) rank above every pre-release and beta (`preN < rcN`), both below the milestone `vX.Y.Z`.
4. Snapshot: a later `ddmmyyyy` is newer; equal dates order by the commit
   hash (greater is newer).

## 4. Bump rules

- **Z (subupdate)** — bug fixes and identical-behaviour repairs. No new CLI
  flags, no new public crate functions beyond trivial additions.
- **Y (minor update)** — backwards-compatible features: new subcommand, new
  flag, new public crate API, staging-layout *extensions* that older
  versions tolerate.
- **X (major upgrade)** — breaking change: renamed or removed subcommand,
  changed flag semantics, changed staging/shared-directory layout in a way
  an older version cannot read, MSRV bump.
- **0.x caveat** — before `1.0.0`, minor bumps may carry breaking CLI
  changes, but they must be flagged `⚠ BREAKING` in the changelog and follow
  the notice period in §5.

## 5. Deprecation policy

1. A deprecated CLI subcommand/flag or a deprecated public crate API is
   **announced in the changelog** of the channel where the deprecation
   appears, and keeps functioning unchanged.
2. For Stable releases, removal happens **no earlier than two minor versions
   later**, and always in a minor (0.x: the next one).
3. Bolide and Snapshot builds offer no deprecation window — anything can
   change or vanish without notice.
4. On-disk compatibility (instance directories, `horizon-assets.json`,
   staging layout) follows the same ramp: reading is permissive, writing a
   format an older release cannot read counts as a breaking change.
5. Release tags and their binary checksums are **immutable**. A broken
   release is fixed by a new update (`Z`); force-updating an existing tag is
   only tolerated for a confirmed supply-chain/security incident, and must
   be disclosed in the changelog.

## 6. Current version

- Current line: `0.2.1` on `main`. The workspace crates, CLI, GUI and release
  artifacts use this canonical baseline; `crates/twilight-cas` is a separately
  published library and remains at `0.3.1`; `twilightmc-pack` and
  `twilightmc-packwiz` remain at `0.1.0`.
- Canonical `v0.2.1a1` Bolide Alpha (`TwilightMC Bolide`):
  - **Background Tasks UI** - 4-corner Background Tasks widget with manager
    dialogs for sequential tasks, network errors, concurrent downloads, and
    the Freesm-style mod download review.
  - **Official sources notice** - documents official download channels and
    warns that other sites, repacks, and mirrors are unofficial, plus a new
    download page and in-app About & Updates notice.
- Canonical `v0.2.0rc1` Star Release Candidate:
  - **LiteLoader official repositories** — removes all BMCLAPI references,
    resolves `com.mumfrey:liteloader` via Mumfrey's live `repo.mumfrey.com`
    snapshots/public/legacy chain with `maven-metadata.xml` timestamped
    snapshot resolution, and adds an optional `liteloader_mirror_url` override
    in Settings → Services.
- Canonical `v0.2.0b1` Star Beta (first `0.2.0` build; Bolide was skipped for
  this milestone):
  - **`twilight-cas` 0.3.1** — content-addressable storage and cascading
    zero-copy link engine.
  - **Task backend Phase A** — backend task registry for background work.
  - **`twilightmc-packwiz`** — clean-room Packwiz generation support.
  - **`.twpack` v2** — canonical uncompressed root `metadata.json`,
    `metadata.json.zst` compression option, 7z payload support, API-only
    CurseForge export, and optional `packwiz_integration`.
  - **Loaders** — Legacy FML as the default for legacy Minecraft versions and
    nightly-only Horizon builds.
  - **Export & Launch UI** — export modpack modal (mrpack/twpack/packwiz),
    launch mode split dropdowns (normal/offline/demo), and global/per-instance
    profiler settings.
- Canonical `v0.1.2` patch line:
  - **Horizon downloader fix** — avoids picking `launcher@*` and SDK
    `game-<hash>-*` archives, selecting the real `nightly-*` release's
    `horizon-windows-x64.zip` game archive; adds fail-closed `SHA256SUMS`
    verification and aligns Horizon `26.4.1` references.
- Canonical `0.1.1` feature line:
  - **Content Updates** for Mods, Resource Packs and Shader Packs — batch
    update checking with Modrinth lookups, CurseForge fallback, Modgrade
    security enrichment and a review/apply modal with atomic verified
    replacement.
  - **LiteLoader `.litemod` support** — detection, search/install and
    loader-aware version selection, plus **Copy Mods as Real Files** to turn
    CAS-linked mod entries into standalone files.
  - **`show_terminal_on_launch` toggle** — opt-in terminal visibility when
    launching an instance.
  - **Updated `upstream/` references** — refreshed read-only mirrors of the
    upstream reference sources.
  - **`twilightmc-git` packaging fix** — single GitHub source with aligned
    `sha256sums` instead of the split source/checksum path.
- Canonical `0.1.0` series:
  - **Bolide (alpha)**: `v0.1.0a1` through `v0.1.0a8` — the eight Bolide builds
    of this milestone.
  - **Star (beta)**: `v0.1.0b1` through `v0.1.0b8`, plus patch builds
    `v0.1.0b7.1` and `v0.1.0b7.2`.
  - **Star pre-release**: `v0.1.0pre1` and `v0.1.0pre2` — feature-frozen
    Star-channel builds (`TwilightMC Star (v0.1.0preN)`, badge `Pre-release`),
    ranking above every beta and below `v0.1.0`.
  - **Star release candidate**: `v0.1.0rc1` — the final pre-stable Release
    Candidate (`TwilightMC Star (v0.1.0rc1)`, badge `RC`), ranking above every
    pre-release and beta and below `v0.1.0`.
  - **Stable**: `v0.1.0` — the canonical Stable release of this line, published
    after the release-candidate cycle.
  - **Snapshot**: rolling `snapshot` tag, titled
    `TwilightMC Snapshot v0.1.0-ddmmyyyy-<commit>`.
- The reset series has no separate `0.8.0` history: the legacy tags below are
  the same releases renumbered into the canonical `0.1.0` series. Remote tags
  and releases have **not** been renamed yet; this table is a dry run pending
  maintainer sign-off.

| Legacy tag | Canonical tag | Channel |
|---|---|---|
| `alpha-v0.0.1` | `v0.1.0a1` | Bolide |
| `alpha-v0.0.2` | `v0.1.0a2` | Bolide |
| `alpha-v0.0.3` | `v0.1.0a3` | Bolide |
| `alpha-v0.4.0` | `v0.1.0a4` | Bolide |
| `alpha-v0.5.0` | `v0.1.0a5` | Bolide |
| `alpha-v0.6.0` | `v0.1.0a6` | Bolide |
| `alpha-v0.7.0` | `v0.1.0a7` | Bolide |
| `alpha-v0.7.1` | `v0.1.0a8` | Bolide |
| `v0.8.0b1` | `v0.1.0b1` | Star (beta) |
| `v0.8.0b2` | `v0.1.0b2` | Star (beta) |
| `v0.8.0b3` | `v0.1.0b3` | Star (beta) |
| `v0.8.0b4` | `v0.1.0b4` | Star (beta) |
| `v0.8.0b5` | `v0.1.0b5` | Star (beta) |
| `v0.8.0b6` | `v0.1.0b6` | Star (beta) |
| `v0.8.0b7` | `v0.1.0b7` | Star (beta) |
| `v0.8.0b7.1` | `v0.1.0b7.1` | Star (beta patch) |
| `v0.8.0b7.2` | `v0.1.0b7.2` | Star (beta patch) |
| `v0.8.0b8` | `v0.1.0b8` | Star (beta) |
| `v0.8.0pre1` | `v0.1.0pre1` | Star (pre-release) |
| `v0.8.0pre2` | `v0.1.0pre2` | Star (pre-release) |
| `snapshot` | `snapshot` (unchanged, rolling) | Snapshot |

- **AUR epoch**: generated PKGBUILDs carry `epoch=1` so pacman treats the
  reset `0.1.0` series as newer than previously published `0.8.0` packages.
- **Download URL impact**: renaming tags/releases changes direct asset URLs
  consumed by Scoop manifests, Homebrew tap Casks/Formulas, AUR PKGBUILD and
  `.SRCINFO` sources, APT repository metadata, and the Tangled mirror. Those
  consumers must be re-synced (or redirected) together with any approved tag
  and release rename; do not rename remote tags before that sign-off.

## 7. Supported build targets

Every published build is compiled for the officially tier-supported targets
below (one shared 7-target matrix in `.github/workflows/_build.yml`, called by
`snapshot.yml`, `alpha.yml`, `beta.yml` and `release.yml`):

| Target                        | Platform                                          |
|-------------------------------|---------------------------------------------------|
| `x86_64-pc-windows-msvc`      | Windows 64-bit (MSVC; also the Clang-compiled build) |
| `x86_64-pc-windows-gnu`       | Windows 64-bit (MinGW-GNU)                        |
| `x86_64-unknown-linux-gnu`    | Linux 64-bit (GCC; also the Clang-compiled build) |
| `aarch64-unknown-linux-gnu`   | **Linux ARM64** — Raspberry Pi 4/5, Radxa Rock 5, Orange Pi and other SBCs, cross-compiled with `gcc-aarch64-linux-gnu` |
| `aarch64-apple-darwin`        | macOS on Apple Silicon                            |

FreeBSD (`x86_64-unknown-freebsd`) was removed from the automated matrix: the
VM build was slow and repeatedly broke on upstream system crates
(`sysinfo` / `webkit2-gtk`). FreeBSD remains **source-build supported** —
compile the CLI directly with `cargo build --release -p twilight-cli`; the
Tauri GUI stack is not officially supported there.

Archive formats per platform: `.zip` on Windows (all three toolchains) and
macOS, `.tar.zst` (Zstandard) on Linux (x86_64 and ARM64) — unpack the
tarballs with `tar -xf <archive>.tar.zst`; minimal Linux containers need the
`zstd` package for that.

A target earns official support only when its build job is green in the CI
matrix; ad-hoc local builds of other targets are best-effort and untested.
