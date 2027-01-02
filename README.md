<img src="https://raw.githubusercontent.com/BlackCatOfficialytb/TwilightMC-OSS/main/crates/twilight-ui/ui/public/logo.png" alt="TwilightMC logo" width="140" align="center">

# TwilightMC

> Our slogan: Extremely small when packed; open it, and it becomes a Swiss-knife powerful tool

[![snapshot](https://github.com/BlackCatOfficialytb/TwilightMC-OSS/actions/workflows/snapshot.yml/badge.svg)](https://github.com/BlackCatOfficialytb/TwilightMC-OSS/actions/workflows/snapshot.yml)
[![alpha](https://github.com/BlackCatOfficialytb/TwilightMC-OSS/actions/workflows/alpha.yml/badge.svg)](https://github.com/BlackCatOfficialytb/TwilightMC-OSS/actions/workflows/alpha.yml)
[![beta](https://github.com/BlackCatOfficialytb/TwilightMC-OSS/actions/workflows/beta.yml/badge.svg)](https://github.com/BlackCatOfficialytb/TwilightMC-OSS/actions/workflows/beta.yml)
[![release](https://github.com/BlackCatOfficialytb/TwilightMC-OSS/actions/workflows/release.yml/badge.svg)](https://github.com/BlackCatOfficialytb/TwilightMC-OSS/actions/workflows/release.yml)
[![Total Downloads](https://img.shields.io/github/downloads/BlackCatOfficialytb/TwilightMC-OSS/total?label=Downloads&logo=github&style=flat-square)](https://github.com/BlackCatOfficialytb/TwilightMC-OSS/releases)
[![Language: Rust 2024](https://img.shields.io/badge/Rust-2024%20Edition-black?logo=rust&logoColor=white&style=flat-square)](https://www.rust-lang.org/)
[![Discord](https://img.shields.io/badge/Discord-Join%20Chat-5865F2?logo=discord&logoColor=white&style=flat-square)](https://dsc.gg/blackcatofficial)
[![Ask DeepWiki](https://deepwiki.com/badge.svg)](https://deepwiki.com/BlackCatOfficialytb/TwilightMC-OSS)

**TwilightMC** is a clean-room, Rust-bred Minecraft launcher **and server
manager**: a Prism Launcher–style core rebuilt from scratch in pure Rust —
Mojang manifest pipelines, metadata failover mirrors, parallel SHA-1-verified
downloads, JVM discovery and offline profiles — shipped as a dependency-free
CLI binary named `twilight` plus the `twilight-ui` Tauri v2 desktop GUI. It
composites Fabric, Quilt, Forge, NeoForge, Legacy Fabric and CleanroomMC
instances, installs Modrinth `.mrpack` and Prism/CurseForge packs, runs a
native Horizon engine path over a uv-style zero-copy CAS, and creates and
manages Minecraft servers (including PumpkinMC/SteelMC and Minekube Connect).

No Mojang assets or launcher code is bundled or copied: everything here is
original work (see [CONTRIBUTING.md](CONTRIBUTING.md)).

Documentation, package-repository setup and the full CLI guide live in the
[TwilightMC wiki](https://github.com/BlackCatOfficialytb/TwilightMC-OSS/wiki).

## Screenshots

<!--
  Maintainer: the images below are the current hosted set. To swap them for a
  local 4-5 image gallery, drop the files under `docs/screenshots/` and use:

  ![Home](docs/screenshots/home.webp)
  ![Instance browser](docs/screenshots/instances.webp)
  ![Server manager](docs/screenshots/servers.webp)
  ![Mod browser](docs/screenshots/mods.webp)
  ![Settings](docs/screenshots/settings.webp)
-->

<img width="1496" height="852" alt="Screenshot_20261206_223339" src="https://github.com/user-attachments/assets/14e94fd6-4ae5-493f-a933-262b4fa22a73" />
<img width="1496" height="852" alt="Screenshot_20261206_223519" src="https://github.com/user-attachments/assets/0328ddd3-e882-45b8-aeab-359d5639c0aa" />
<img width="1496" height="852" alt="Screenshot_20261206_223545" src="https://github.com/user-attachments/assets/7137f368-2c73-48b7-8056-14173dbf9437" />
<img width="1496" height="852" alt="Screenshot_20261206_223714" src="https://github.com/user-attachments/assets/cfff5da5-2d98-4541-824b-743c6c0b6ab2" />
<img width="1496" height="852" alt="Screenshot_20261206_223736" src="https://github.com/user-attachments/assets/71b60c4d-9d97-449c-8447-295c7e461679" />
<img width="1496" height="852" alt="Screenshot_20261206_223817" src="https://github.com/user-attachments/assets/1c45f217-09f5-4770-b15c-cf8172409c5d" />

## Live sites

- [TwilightMC (Official website)](https://twilightmc.blackcatofficial.dpdns.org/)
- [TwilightMC (GitHub Pages)](https://blackcatofficialytb.github.io/TwilightMC-OSS/)

---

## Features

- **End-to-end launch pipeline** — `twilight launch` resolves a version through
  the metadata failover chain, stages its manifest and client jar, downloads
  every library in parallel with SHA-1 verification, fills the asset store
  (classic `assets/virtual/<id>` exports included), extracts natives with the
  platform 7-Zip CLI, assembles the JVM command line and spawns the game with
  output streamed back to the console.
- **Seven-loader compositing** — Fabric (meta v2), Quilt (meta v3), Forge,
  NeoForge, Legacy Fabric, CleanroomMC, and OrnitheMC resolve into one composite launch:
  the loader main class takes over, loader libraries join the shared store and
  lead the classpath, and the vanilla client jar stays last. CleanroomMC
  launches pass the BareBones core-mod gate, with 1-click Modrinth installs
  for Fugue, MixinBooter and ConfigAnyTime. `--dry-run` shows the exact plan
  first.
- **Modrinth & universal pack import** — `twilight modpack install` reads an
  `.mrpack` from a path or `http(s)://` URL (strict `modrinth.index.json`,
  client-env filtering, zip-slip-guarded overrides, loader libraries). The GUI
  adds a searchable Modrinth browser with 1-click SHA-1-verified installs,
  global drag-and-drop for `.mrpack`/`.zip`/`.twpack`, Prism/MultiMC instance
  import and CurseForge `manifest.json` packs (keyless imports list skipped
  files instead of failing). `.twpack` is TwilightMC's 7z instance container
  with a pure-Rust fallback encoder and traversal-guarded extraction. Client Mode
  includes OneClient (by Polyfrost) as a runtime-fetched Modrinth modpack preset
  with explicit attribution and no bundled GPL artifacts.
- **Microsoft accounts & 3D skins** — OAuth2 device-code sign-in through the
  Xbox Live → XSTS → Minecraft Services chain, MSA refresh-token grants,
  offline v3 UUIDs, custom Yggdrasil/Ely.by servers with sha256-verified
  authlib-injector, plus an in-app 3D skin/cape viewer and editor.
- **Server creator & Minekube Connect** — Vanilla, Paper, Purpur, Fabric,
  Forge, NeoForge, Velocity, PumpkinMC (Rust) and SteelMC (Rust) servers with
  version/build resolution, EULA and `server.properties` editors, live console
  with command input, CPU/memory metrics, file manager, backups, startup
  flags, AuthMe/Connect plugin installs and the Minekube Connect tunnel
  (install/enable/disable, share-address detection, live tunnel status).
- **Native Horizon engine** — clean-room integration with the
  [Horizon](https://github.com/horizon-rust/horizon) engine (`horizon-client`,
  `--resources/--game-dir/--home`, read-once session on stdin, prepared
  resource schema 7 / output version 5). Releases install from Settings, and
  Mojang assets are prepared on demand and linked from the CAS — never
  bundled.
- **uv-style zero-copy storage (`twilight-cas v0.2.0`)** — the Apache-2.0
  `twilight-cas` crate ingests blobs into global SHA-1 and SHA-256 stores (plus
  optional BLAKE3) with zero-read already-linked detection, bounded parallel
  I/O, and a CoW reflink → hardlink → NTFS junction → symlink → copy cascade,
  so instances share `libraries/`, `assets/` and mods without admin privileges.
- **Accessibility, themes & localization** — nine theme presets (Twilight,
  Catppuccin ×4, Nord, Tokyo Night, Gruvbox ×2, High Contrast), Blind Mode
  with Minecraft Access guidance, Deaf Mode with enforced subtitles, and a
  complete English/Vietnamese Fluent catalogue with a live language switch.
- **App Developer Mode** — an opt-in 7-click unlock that reveals the 🛠️
  Developer tab: JDWP debugger attach (`address=127.0.0.1:5005` by default), Mixin
  export/verbose flags, WebView DevTools, symlink/CAS diagnostics and a raw
  config viewer. Debug flags are injected only when Developer Mode is on.
- **Modest node requirements** — one binary, one stable Rust toolchain to
  build, and a `7z` executable on `PATH` for native-extraction days.

## Download & install

> **Official Sources Only**
>
> Download TwilightMC only from these official, maintainer-controlled channels.
> Any other website, repack, or mirror is unofficial and is **not guaranteed to be safe**.
>
> - **Official website:** <https://twilightmc.blackcatofficial.dpdns.org/>
> - **GitHub Releases:** <https://github.com/BlackCatOfficialytb/TwilightMC-OSS/releases>
> - **AUR / VAUR packages:** `twilightmc-bin`, `twilightmc-star-bin`,
>   `twilightmc-bolide-bin`, `twilightmc-snapshot-bin`, `twilightmc-git`
> - **Official APT / RPM repository:**
>   <https://blackcatofficialytb.github.io/TwilightMC-OSS/packages/>
> - **Maintainer-owned Scoop and Homebrew taps:**
>   `BlackCatOfficialytb/scoop-twilightmc`,
>   `BlackCatOfficialytb/homebrew-twilightmc`
> - **Tangled mirror:** <https://tangled.org/quanvm0501.tngl.sh/TwilightMC-OSS>
>   (`did:plc:umos2sv23c6dhocw5kp7em6x`)
>
> Warning: any other website, repack, or mirror is unofficial and not guaranteed to be safe.

<a href="https://repology.org/project/twilightmc/versions">
    <img src="https://repology.org/badge/vertical-allrepos/twilightmc.svg" alt="Packaging status" align="right">
</a>

Grab a platform archive from the
[GitHub releases page](https://github.com/BlackCatOfficialytb/TwilightMC-OSS/releases)
(or the rolling `snapshot` pre-release for the newest build). Every archive
unpacks into a single `twilight-…-<platform>` folder and contains:

| File | Purpose |
| --- | --- |
| `twilight` / `twilight.exe` | The **CLI**: `launch`, `modpack install`, JVM discovery. |
| `twilight-ui` / `twilight-ui.exe` | The **desktop GUI** (Tauri v2 + Svelte 5 frontend). |
| Runtime libraries *(when required)* | e.g. `WebView2Loader.dll` and the MinGW-w64 GCC runtime DLLs (`libgcc_s_seh-1.dll`, `libstdc++-6.dll`, `libwinpthread-1.dll`) in the Windows MinGW archive — keep them next to the executables. |
| `README.md`, `VERSION.md`, `CREDITS.md`, `LICENSE.md`, `LICENSE_AGPL`, `LICENSE_APACHE` | Governance & licensing docs. |

**Archive formats** — the portable archives are `.zip` on Windows and
macOS and `.tar.zst` (Zstandard) on Linux (x86_64 and aarch64). The
installers and package-manager channels listed below are attached to the
same release.
Unpack the tarballs with `tar -xf <archive>.tar.zst` — minimal Linux
containers first need the `zstd` package (`apt install zstd`,
`apk add zstd`, `pacman -S zstd`, …), since both GNU tar and bsdtar call
it for the compression step. The `.zip` archives open with any standard
unzip tool.

Run the GUI with `twilight-ui`, drive everything from scripts with `twilight`.

### Windows

- **Installer** — the NSIS `.exe` (`…-setup.exe`) or the `.msi` package. Both
  install the GUI and the CLI and add Start-menu entries.
- **Portable** — the `.zip` archive: unpack it and run `twilight-ui.exe`.
- **Scoop**:

```powershell
scoop bucket add twilightmc https://github.com/BlackCatOfficialytb/scoop-twilightmc
scoop install twilightmc-star
```

### macOS

- **Disk image** — the `.dmg`: drag **TwilightMC** into *Applications*. The
  `.zip` archive holds the same app for manual placement.
- **Homebrew Cask**:

```sh
brew tap BlackCatOfficialytb/twilightmc
brew install --cask twilightmc-star
```

The app is unsigned, so Gatekeeper blocks the first launch. Clear the
quarantine flag once:

```sh
xattr -cr /Applications/TwilightMC.app
```

### Linux

- **`.AppImage`** — `chmod +x twilight-….AppImage`, then run it.
- **`.deb` / `.rpm`** — `sudo apt install ./<file>.deb` or
  `sudo dnf install ./<file>.rpm`.
- **Portable `.tar.zst`** — unpack with `tar -xf`.
- **Arch AUR** — `twilightmc-bin` (stable), `twilightmc-star-bin` (beta),
  `twilightmc-bolide-bin` (alpha), `twilightmc-snapshot-bin` (rolling) and
  `twilightmc-git` (source build):

```sh
yay -S twilightmc-bin
```

The APT and DNF repositories below are served from GitHub Pages
(`/packages/deb`, `/packages/rpm`) and signed with
`/packages/keyring/pubkey.gpg`.

### Debian / Ubuntu (APT)

```bash
curl -fsSL https://blackcatofficialytb.github.io/TwilightMC-OSS/packages/keyring/pubkey.gpg | sudo gpg --dearmor -o /usr/share/keyrings/twilightmc.gpg
echo "deb [signed-by=/usr/share/keyrings/twilightmc.gpg] https://blackcatofficialytb.github.io/TwilightMC-OSS/packages/deb twilightmc main" | sudo tee /etc/apt/sources.list.d/twilightmc.list
sudo apt update
sudo apt install twilight-ui
```


### Fedora / RHEL / AlmaLinux (DNF)

```bash
sudo tee /etc/yum.repos.d/twilightmc.repo <<'REPO'
[twilightmc-stable]
name=TwilightMC Stable
baseurl=https://blackcatofficialytb.github.io/TwilightMC-OSS/packages/rpm/stable/$basearch
enabled=1
gpgcheck=1
repo_gpgcheck=1
gpgkey=https://blackcatofficialytb.github.io/TwilightMC-OSS/packages/keyring/pubkey.gpg
REPO
sudo dnf install twilightmc-stable-ui  # GUI
# sudo dnf install twilightmc-stable    # CLI
```

Replace `stable` with `beta`, `alpha` or `snapshot` for another channel.

### Homebrew formula (Linux)

```sh
brew install BlackCatOfficialytb/twilightmc/twilightmc-star
```

### Mirrors

The canonical source, issues and release notes live on
[GitHub](https://github.com/BlackCatOfficialytb/TwilightMC-OSS). A read-only
Tangled mirror is kept in sync by
[`.github/workflows/mirror-tangled.yml`](.github/workflows/mirror-tangled.yml),
including every branch and tag, so either host serves the same commits. Verified
mirror URLs, in priority order:

- GitHub: `https://github.com/BlackCatOfficialytb/TwilightMC-OSS`
- Tangled (Named): `https://tangled.org/quanvm0501.tngl.sh/TwilightMC-OSS`
- Tangled (DID permalink, no `.git` suffix):
  `https://tangled.org/did:plc:umos2sv23c6dhocw5kp7em6x`

Report bugs and open pull requests on GitHub; the Tangled mirror is a
distribution mirror, not a second tracker.

Per-platform notes:

- **Windows** — the GUI needs the WebView2 Runtime (preinstalled on Windows 11;
  Windows 10 fetches it on first run). MSVC and Clang builds link the WebView2
  loader statically; the MinGW-w64 build bundles `WebView2Loader.dll` beside
  the executables (its GCC runtime is linked statically) — unpack the whole
  archive, never copy `twilight-ui.exe` out of its folder alone.
- **Linux** — the GUI needs WebKitGTK 4.1 at runtime (Debian/Ubuntu:
  `sudo apt install libwebkit2gtk-4.1-0`; Fedora: `webkit2gtk4.1`). The CLI
  stays dependency-free.
- **macOS** — both binaries run as-is; the system WebKit (WKWebView) needs
  nothing extra. Launch the GUI with `./twilight-ui`.
- **FreeBSD** — no pre-built archive is published. The VM build was brittle
  and slow, so automated FreeBSD packages were retired; build the CLI from
  source instead (`cargo build --release -p twilight-cli`). The Tauri GUI
  stack (wry/tao) is not officially supported on FreeBSD.

## Build

Requires a stable Rust toolchain (edition 2024):

```sh
cargo build --release --locked    # binary lands in target/release/
cargo test --workspace
```

Quality gates a contribution must pass (the same ones CI runs):

```sh
cargo fmt --all -- --check
cargo clippy --workspace --all-targets -- -D warnings
cargo test --workspace
```

## Usage

```
twilight launch <VERSION_OR_ID> [flags]
twilight modpack install <PATH_OR_URL> [flags]
twilight java        # scan the system for JVMs and print them
twilight versions    # resolve the vanilla version list through the failover chain
```

### Launch examples

```sh
# See the fully assembled command without downloading or spawning anything
twilight launch latest --dry-run

# Plain vanilla 1.21.4 as the default offline user "Steve"
twilight launch 1.21.4

# Fabric with a pinned loader version onto an explicit 26.3-style instance
twilight launch 1.21.4 --loader fabric --loader-version 0.16.9

# Point the artifact root at a Prism Launcher data directory to share libraries
twilight launch 1.21.4 --shared-dir "%APPDATA%\.jdks-dir" --username Alex

# Fixed JVM instead of discovery (PATH scan → OS roots → JAVA_HOME/registry)
twilight launch latest --java "C:\Program Files\Eclipse Adoptium\jdk-21\bin\java.exe"
```

`launch` flags (all also settable via `TWILIGHTMC_*` environment variables):

| Flag | Meaning |
| --- | --- |
| `--username NAME` | Offline profile name; deterministic offline UUID. Defaults to `Steve`. |
| `--instance-dir DIR` | Instance root. Defaults to `<shared-dir>/instances/<version>`. |
| `--shared-dir DIR` | Shared artifact root (`libraries/`, `assets/`). |
| `--temp-dir DIR` | Staging root. Defaults to `<system-temp>/twilightmc_staging`. |
| `--java FILE` | Explicit JVM executable; without it, full JVM discovery + best-match selection runs. |
| `--loader LOADER` | `fabric` or `quilt` (case-insensitive); anything else is a loud error. |
| `--loader-version VERSION` | Pin a loader release; omitted resolves the latest stable. |
| `--dry-run` | Print the assembled command and exit: no downloads, no native writes, no spawn. |

### Modpack examples

```sh
# Local archive, staged into <shared>/instances/<pack-name-slug>
twilight modpack install path\to\pack.mrpack

# Straight from a CDN — prints a launch hint when it finishes
twilight modpack install https://cdn.example.org/pack.mrpack

# Inspect the plan first: files, overrides, loader, destinations, dependencies
twilight modpack install pack.mrpack --dry-run
```

## Why this is made

Coming soon

## On-disk layout

All state lives under one shared root and per-instance game dirs:

```
<shared-dir>/
├── libraries/                  # vanilla + loader libraries, shared across instances
├── assets/                     # asset store; virtual indexes also export assets/virtual/<id>
└── instances/
    └── <name>/
        └── minecraft/          # the game directory: saves/, options.txt, versions/, ...
```

Instance `<name>` is the launched version id, or the pack-name slug generated
by `modpack install`. `--instance-dir` renames it; `--shared-dir` relocates
the artifact root (point it at a Prism data dir to reuse its stores).

## Workspace architecture

Fourteen focused crates, each covered by its own tests — network paths run
against loopback HTTP servers, so the suite stays hermetic:

| Crate | Responsibility |
| --- | --- |
| `twilight-manifest` | Version list / version file parsing, metadata failover mirrors, per-version Java compat and asset-index exposure. |
| `twilight-downloader` | Parallel artifact downloads with SHA-1 verification and staging summaries. |
| `twilight-cas` | uv-style global content-addressable store with hardlink → NTFS junction → symlink → copy cascading links; Apache-2.0, self-contained and crates.io-ready (`v0.1.0`). |
| `twilight-horizon` | Clean-room native Horizon integration: release install, prepared-resource schema 7, on-demand Mojang asset store, read-once session hand-over and `horizon-client` launch assembly. |
| `twilight-runtime` | System JVM discovery (PATH + OS roots + `JAVA_HOME`/Windows registry) and best-JVM selection against required majors. |
| `twilight-launch` | Classpath/argument assembly, natives extraction (7-Zip CLI), asynchronous process spawner, Cleanroom BareBones gate and opt-in JDWP/Mixin debug flags. |
| `twilight-auth` | Offline v3 UUID profiles, Microsoft OAuth2 device flow (Xbox → XSTS → Minecraft), MSA refresh and sha256-verified authlib-injector. |
| `twilight-modloader` | Fabric, Quilt, Forge, NeoForge, Legacy Fabric and CleanroomMC profile resolution into composite launch data. |
| `twilight-modrinth` | `.mrpack` engine: strict index parsing, env filtering, pure-Rust ZIP/DEFLATE reader (CRC-32 verified), zip-slip-safe overrides extraction, installer. |
| `twilightmc-pack` | `.twpack` v2 instance format: 7z CLI-first with a pure-Rust encoder fallback, content indexes, Packwiz embedding and zip-slip-guarded extraction. |
| `twilightmc-packwiz` | Clean-room Packwiz `pack.toml` / `index.toml` / `*.pw.toml` export and import with download URL policy, hash verification and an optional safety gate. |
| `twilight-server` | Server engine: nine supported softwares, artifact resolution, EULA/`server.properties` management, Minekube Connect/AuthMe assets and async process control. |
| `twilight-cli` | clap 4 command surface, isolated `ArtifactStaging` under `<temp>/twilightmc_staging`, and the end-to-end `launch` / `modpack install` pipelines. |
| `twilight-ui` | Tauri v2 desktop launcher and server manager (Svelte 5 + Tailwind v4 frontend) bridging the backend crates over IPC, with Modrinth browsing, account manager, CAS/Developer diagnostics and EN/VI localization. |

## Testing

```sh
cargo test --workspace
```

Everything is hermetic: version JSON fixtures are inline strings, DEFLATE
fixtures are committed hex blobs, and every network path is exercised against
a one-request-per-connection loopback server. Platform-specific tests are
`#[cfg]`-gated (e.g. the Windows `reg query` parser runs only on Windows, the
POSIX `bin/java` scan only off it) — CI builds the union across all five
platforms.

## Versioning & snapshot releases

Versions follow the spec in [VERSION.md](VERSION.md) using PEP 440 /
classic-Minecraft pre-release notation:

```
TwilightMC Bolide (v1.2.3a1)                      # alpha build 1 of milestone 1.2.3
TwilightMC Star   (v1.2.3b1)                      # beta build 1 of milestone 1.2.3
TwilightMC v1.2.3                                 # stable
TwilightMC Snapshot vX.Y.Z-ddmmyyyy-<commit>      # ddmmyyyy = UTC build date, <commit> = short hash
```

Legacy `alpha-vX.Y.Z` / `beta-vX.Y.Z-bN` tags remain valid and are still
recognised by the workflows and the in-app updater, but new builds use the
compact `vX.Y.ZaN` / `vX.Y.ZbN` spelling.

Pushes to `main` (or manual `workflow_dispatch` runs) start the pipeline in
[`.github/workflows/snapshot.yml`](.github/workflows/snapshot.yml):

1. **Verify** — `cargo fmt --all -- --check`, `cargo clippy --workspace
   --all-targets -- -D warnings`, `cargo test --workspace`, then compute the
   snapshot identity (workspace version + UTC date + short commit).
2. **Build** — seven-target matrix: Windows (MSVC, MinGW-GNU, and
   Clang-compiled), Linux (GCC, Clang with `CC=clang`/`CXX=clang++`, and
   ARM64 built natively on GitHub's free `ubuntu-24.04-arm` runner for SBCs
   such as the Raspberry Pi 5, Radxa Rock 5, Orange Pi and Asahi Linux on
   `aarch64-unknown-linux-gnu`), and macOS on Apple Silicon
   (`aarch64-apple-darwin`). Every job rebuilds the Svelte frontend first
   (`npm ci && npm run build`) because the Tauri GUI embeds it at compile
   time, then compiles **both** binaries in release mode — `twilight` (CLI)
   and `twilight-ui` (GUI) — and stages them with any runtime libraries the
   build emits (e.g. `WebView2Loader.dll` on the MinGW target, whose GCC
   runtime is statically linked) plus the full governance docs (`README.md`,
   `VERSION.md`, `CREDITS.md`, `LICENSE.md`, `LICENSE_AGPL`,
   `LICENSE_APACHE`). A staging assertion fails the job immediately if
   either binary is missing. Each result is packaged as
   `twilight-snapshot-vX.Y.Z-ddmmyyyy-<commit>-<platform-toolchain>` —
   `.zip` on Windows and macOS, `.tar.zst` (Zstandard) on Linux — and a
   `checksums.sha256` of all archives is regenerated per build.
3. **Release** — push-hosted only: the rolling `snapshot` **pre-release** is
   refreshed on GitHub Releases, titled
   `TwilightMC Snapshot vX.Y.Z-ddmmyyyy-<commit>`, each build superseding the
   previous one. Manual dispatch runs verify + build artifacts only and never
   touches a release.

All four channels share the reusable
[`.github/workflows/_build.yml`](.github/workflows/_build.yml)
(`on: workflow_call`); the channel files only own their triggers:

| Workflow | Trigger | Release |
| --- | --- | --- |
| [`snapshot.yml`](.github/workflows/snapshot.yml) | push to `main`, `workflow_dispatch` | rolling `snapshot` pre-release |
| [`alpha.yml`](.github/workflows/alpha.yml) | push `vX.Y.ZaN` or legacy `alpha-*` | `TwilightMC Bolide (<tag>)`, pre-release |
| [`beta.yml`](.github/workflows/beta.yml) | push `vX.Y.ZbN` or legacy `beta-*` | `TwilightMC Star (<tag>)`, pre-release |
| [`release.yml`](.github/workflows/release.yml) | push `vX.Y.Z` (no `a`/`b`/`-` suffix) | `TwilightMC <tag>`, stable |

Tagged releases are created by the workflow itself (`gh release create
--generate-notes`), so the tag patterns stay disjoint and a tag never builds
twice. FreeBSD is no longer part of the automated matrix: the VM job was slow
and kept breaking on upstream system crates, so FreeBSD users build the CLI
from source (`cargo build --release -p twilight-cli`).

## Security & unsigned binaries

Every TwilightMC build — all four channels (`Stable`, `Star`, `Bolide` and
`Snapshot`) — is currently **unsigned**: we do not yet ship a commercial
code-signing certificate, so Windows SmartScreen and macOS Gatekeeper will
warn the first time you run a downloaded binary. Nothing is wrong with the
archive; it simply has no third-party signature attached yet.

Once community funding allows — voluntary support goes exclusively through
[Ko-fi](https://ko-fi.com/quanvm0501alt1) — and as we evaluate open-source
signing foundations during Beta and Stable, the project plans to obtain a
trusted, affordable code-signing certificate so these SmartScreen and
Gatekeeper warnings can be removed. Until then, verify the published
checksums and use the walkthrough below.

There is no trust gap to bridge, because every binary is compiled
reproducibly, straight from public open-source commits, by the public GitHub
Actions workflows in [`.github/workflows/`](.github/workflows/) — the exact
artifacts the runners produce are attached to the releases, and the workflow
source is auditable commit by commit.

### Verify the archive you downloaded

Each release ships a `checksums.sha256` covering every archive. Compare your
download before opening it:

Windows (PowerShell, run inside the download folder):

```powershell
# check one archive against the published digest
Get-FileHash .\twilight-alpha-v0.4.0-windows-msvc-x86_64.zip -Algorithm SHA256

# or verify every archive against checksums.sha256 at once
Get-Content .\checksums.sha256 | ForEach-Object {
    $parts = $_ -split '  ', 2
    $hash = (Get-FileHash $parts[1].Trim() -Algorithm SHA256).Hash.ToLower()
    "$($hash -eq $parts[0]) $($parts[1].Trim())"
}
```

Linux and macOS (run inside the download folder):

```sh
sha256sum -c checksums.sha256      # GNU coreutils (Linux), BusyBox, or `shasum -a 256 -c` on macOS
```

### Bypass the "unknown publisher" warnings

Windows SmartScreen: when the *Windows protected your PC* dialog appears,
click **More info**, then **Run anyway**.

macOS Gatekeeper: if macOS refuses to open the binary, open
**System Settings → Privacy & Security** and click **Open Anyway** next to
the blocked app, or from a terminal:

```sh
xattr -cr /path/to/twilight       # strips the quarantine attribute
```

On Linux nothing intervenes for the pre-built archives; FreeBSD users build
from source (`chmod +x target/release/twilight` if needed).

## License

TwilightMC uses a multi-tier model: the core utility crates are **Apache-2.0**,
the application crates are **AGPL-3.0-or-later** — see
[LICENSE.md](LICENSE.md). Upstream projects, APIs and people that made this
possible are credited in [CREDITS.md](CREDITS.md). By contributing you accept the CLA terms
in [CONTRIBUTING.md](CONTRIBUTING.md).

