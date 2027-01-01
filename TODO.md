# TODO

## Community Inspiration & Special Thanks

- Special thanks to `cheryy_on_top` and `mimoji` from `discord.gg/sabatank` for the hilarious late-night debate about the Minecraft Narrator jumpscare (listening to Lofi gone wrong) that sparked the idea for the Blind & Deaf accessibility modes.

## Active backlog (post-optimization, ordered)

1. [ ] **`twilight-other-client-detector` (Beta)** — Apache-2.0 Rust detector crate plus a `TwilightCoreMod` IPC bridge (separate repo) that detects installed third-party clients (Lunar, Badlion, Feather, Dawn, OneClient, Essential, Cactus) and exposes optional cosmetic brand-signal mode in the UI. Detection is informational/cosmetic only; it must never bypass, weaken, or interfere with any anticheat, integrity, or server security system.
2. [ ] **Code signing preparation** — apply to open-source signing foundations as they are evaluated during Beta/Stable (Windows Authenticode for the 7-zip/MSI-less `.exe` pair, plus the macOS `codesign`/notarization path) and complete a full dependency-license review of the shipped binaries (AGPL/Apache/BSD notices, `CREDITS.md` completeness) before the first Stable; a trusted, affordable certificate is planned once community funding allows.
3. [ ] **1.0 UI overhaul backlog / GPUI `bolide-gpui`** — evaluate the GPUI-based `bolide-gpui` shell as the 1.0 client (native renderer, no WebView2/WebKitGTK dependency), with the current Tauri UI kept as the fallback until the rewrite reaches feature parity.
4. [ ] **Separate-repo `TwilightCoreMod` + cosmetics sync** — `TwilightCoreMod` lives in its own repository and is consumed here as an external artifact; add the cosmetics sync channel (cape/elytra catalogue + account cosmetics manifest) so server and client see the same cosmetics set.
5. [ ] **`packwiz` modpack format support** — import/export `pack.toml` + `index.toml` packwiz packs (hash-pinned file list, optional server pack sync) alongside the existing Modrinth `.mrpack` and Prism flows, reusing the shared block/warn provenance checks.
6. [ ] **`twilight-cas` v0.3.1 (post-0.8.0)** — minor GC lock and metadata tweaks: add a cross-process GC/dedupe lock plus metadata/stat guards around the Windows rename/unlink publish fallback in `crates/twilight-cas/src/lib.rs`, keeping the crate at `0.3.0` for the `v0.8.0pre1` release.

## Post-Beta / 1.0 Security Hardening

- [ ] **TwilightMC GUI Plugins System (UI-only, Post-Beta / 1.0, grouped with Sandboxing)** - sandboxed GUI Plugin API for the desktop `twilight-ui` only (UI widgets, themes, panel extensions), enabling community-built extensions alongside **Official TwilightMC Community Supported Plugins**. Rationale: keep integrations such as an external, community-maintained **CurseForge Official Launcher API Key Fetcher** out of core so TwilightMC avoids Overwolf/CurseForge legal liability while users can opt in. Execution stays inside a capability sandbox: every plugin must pass explicit capability prompts and cannot read credentials, tokens, or host filesystems without the user's per-capability approval.
- [ ] **Three-layer Instance Sandboxing & OS Keyring (Pandora/Modrinth-style)** — see [`docs/plans/sandboxing-plan.md`](docs/plans/sandboxing-plan.md); `upstream/pandora` is a read-only MIT reference (zero code copied).
  - [ ] **Layer 1 — Passive OS Sandboxing:** OS process sandboxing (`bubblewrap` on Linux, Windows AppContainer / Restricted Token with `twilight-cas` ACL awareness, macOS sandbox profile) behind an explicit disable toggle, limiting filesystem, device, IPC and network access to the instance.
  - [ ] **Layer 2 — MPL-2.0 Deception-Based Dynamic Sandbox (`twilightmc-sandbox`):** standalone MPL-2.0 crate with per-launch honeytokens/fake credentials (inert decoys), synthetic filesystem markers and an outbound network sinkhole with local-only logging/alerts.
  - [ ] **Layer 3 — Credential Isolation & Session Token Proxy:** OS Keyring credential storage (`keyring`) for Microsoft/CurseForge tokens with automatic token redaction in game logs and console output; pass a dummy access token to the sandboxed Minecraft JVM and intercept/swap the real Mojang/Ely.by token inside a local session proxy on multiplayer join so malicious mods cannot read real session credentials from JVM args or process memory.
  - [ ] **License tier guard:** existing core crates stay `Apache-2.0` and application crates stay `AGPL-3.0-or-later`; only the planned standalone `twilightmc-sandbox` crate is `MPL-2.0`.
- [x] **`twilight-cas` v0.2.0 (`crates.io` prep)** — true CoW reflink (`reflink-copy`) first in cascade + `HashAlgorithm::Sha256` (`sha2`) alongside `Sha1` + zero-read file-identity skip + bounded parallel dedup/GC + `Reflinks` diagnostics in `twilight-ui`.
- [x] Modgrade API + Modrinth verification security scanner — completed — strictly opt-in (off by default), hash-only lookup (never leaking private file paths/names), non-blocking when offline or if the external API is unavailable, and `[UNVERIFIED / PURGED FROM PLATFORM]` for revoked or 404 Modrinth files.

## Crates.io migration checklists

- [ ] **`twilight-cas` → `twilightmc-cas` (do not rename yet)**
  - [ ] Publish `twilightmc-cas` (`Apache-2.0`, the real implementation) to crates.io first.
  - [ ] Publish `twilight-cas` `0.3.2` as a thin compatibility wrapper (`pub use twilightmc_cas::*;`) with a deprecated rename note pointing to `twilightmc-cas`.
  - [ ] Only after both publishes: update workspace imports/dependencies to `twilightmc-cas`; keep `twilight-cas` `0.3.2` published for existing consumers.
