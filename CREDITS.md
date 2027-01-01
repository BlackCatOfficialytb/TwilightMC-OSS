# Credits & Acknowledgments

TwilightMC is an independent launcher built on the shoulders of the Minecraft
launcher and modding community. This file credits the projects and people who
made it possible.

## Upstream reference projects

The `upstream/` directory vendors complete snapshots of the projects below as
**reference material only** — none of it is compiled into TwilightMC. The Rust
codebase is an independent implementation shaped by studying how these
launchers solve the same problems. Their licenses (GPL-3.0 unless noted)
govern those snapshots themselves.

### Prism Launcher

- **https://github.com/PrismLauncher/PrismLauncher** · GPL-3.0 · a fork of MultiMC
- Shape-shaping contributions: the instance-library model and its foreign
  metadata compatibility (`instance.cfg` + `mmc-pack.json` scanning),
  the metadata failover chain (Mojang `piston-meta` primary with Prism and
  Freesm mirrors), instance-root resolution conventions and icon artwork
  conventions.

### Horizon Launcher

- **https://github.com/horizon-rust/horizon** · LGPL-3.0 · a Rust-native
  open-source Minecraft launcher/engine (used as a read-only reference by
  `twilight-horizon` for asset layout and engine integration; the GitLab
  project of the same name is kept only as a fallback feed).
- **https://github.com/horizon-rust/horizon-mods** · MIT · the Horizon mod
  registry (read-only reference submodule; its generated index is published
  at `https://horizon-rust.github.io/horizon-mods/index.json`).

### Freesm Launcher

- **https://github.com/FreesmTeam/FreesmLauncher** · GPL-3.0 · a Prism fork
- Shape-shaping contributions: offline-bypass and
  [authlib-injector](https://github.com/yushijinhun/authlib-injector) custom
  Yggdrasil (third-party account server) integration guidance, plus the third
  metadata failover mirror (`meta.freesmlauncher.org`).

### Modrinth (modrinth-code / labrinth)

- **https://github.com/modrinth/code** · per-package licensing (the
  modrinth-code `app-lib` backend is GPL-3.0-only)
- Shape-shaping contributions: launcher engineering standards, the composite
  launch-overlay approach, and the Modrinth project ecosystem TwilightMC
  integrates with (browser + `.mrpack` installer).

### OneLauncher (Polyfrost)

- **https://github.com/Polyfrost/OneLauncher** · **GPL-3.0-only** · read-only
  architectural reference submodule at `upstream/onelauncher`. TwilightMC is an
  independent implementation. **Clean-room:** zero code copied into TwilightMC;
  nothing is compiled or linked; core libraries remain pure `Apache-2.0` and
  application crates `AGPL-3.0-or-later`. The `GPL-3.0-only` submodule neither
  relicenses nor contaminates TwilightMC.

### Pandora Launcher

- **https://github.com/Moulberry/PandoraLauncher** · **MIT** · read-only
  reference submodule at `upstream/pandora` for optional instance sandboxing,
  credential handling and deduplication design ideas (see
  `docs/plans/sandboxing-plan.md`). **Clean-room:** zero code copied into
  TwilightMC; nothing is compiled, linked, or shipped; the snapshot keeps its
  own MIT license. The planned standalone `twilightmc-sandbox` crate is
  `MPL-2.0` and is independent of this submodule.

## Ecosystem, APIs & services

- **Mojang** — `piston-meta` version manifests, `libraries.minecraft.net` and
  the asset store (`resources.download.minecraft.net`) that every launch is
  built from.
- **Fabric** — meta v2 (`meta.fabricmc.net`), `maven.fabricmc.net` and the
  Knot loader that Fabric and Quilt launches compose through.
- **Quilt** — meta v3 (`meta.quiltmc.org`) and `maven.quiltmc.org`.
- **Legacy Fabric** — meta v2 at `meta.legacyfabric.net` and
  `maven.legacyfabric.net`, the pre-1.14 Fabric backport stack.
- **CleanroomMC** — [github.com/CleanroomMC/Cleanroom](https://github.com/CleanroomMC/Cleanroom),
  a 1.12.2 Forge fork that boots on modern Java; its published MMC component
  packs (`cleanroom-<version>.zip`) and `maven.cleanroommc.com` supply the
  launch data.
- **Modrinth** — the v2 API, the `.mrpack` pack format and
  `cdn.modrinth.com` power the in-app mods browser and the drag-and-drop
  pack installer. The planned **Minecraft Access** integration for the Blind
  Mode accessibility profile installs straight from Modrinth.
- **ATLauncher** — [atlauncher.com](https://atlauncher.com/) and the public
  `api.atlauncher.com/v1` pack index/version API. Pack manifests, configs and
  mod artifacts are fetched from `download.nodecdn.net` at runtime; no
  ATLauncher code or artifacts are bundled in this repository.
- **Feed The Beast** — FTB packs are import-only. Users download packs through
  the FTB App or [feed-the-beast.com](https://feed-the-beast.com/) and import
  the archive; TwilightMC ships no FTB API client, key or scraped metadata.
- **OrnitheMC** — [ornithemc.net](https://ornithemc.net/) provides the
  Ornithe loader/meta/maven stack used for legacy and modern Ornithe
  instances (Calamus mappings, `ornithe-loader`, Ornithe Meta v2).
- **OneClient (Polyfrost)** — [modrinth.com/modpack/oneclient-modpack](https://modrinth.com/modpack/oneclient-modpack)
  is a third-party modpack by Polyfrost. TwilightMC's compatibility layer
  fetches OneClient metadata/artifacts at runtime from Modrinth and does not
  bundle GPL OneClient code or artifacts in this repository.
- **MultiMC** — the original launcher whose instance metadata formats Prism
  carried forward and TwilightMC now reads in place.
- **XMCL** — inspiration for the dynamic accent color engine
  (whole-shell recolor from a single pick).

## Interface iconography

The launcher ships four vendored icon packs (in `crates/twilight-ui/ui/public/icons/`)
plus a Twemoji fallback. The **Fluent (Auto)** default picks Fluent or Fluent Dark
by the theme ground; a missing glyph always falls back to Twemoji.

The separate **Emoji pack** selector (Settings → Appearance) can repaint emoji
with Google Noto Color Emoji or Microsoft Fluent Emoji (3D, Color, Flat and
High Contrast). Twemoji remains the default and the fallback for every pack.

- **Fluent / Fluent Dark (Freesm Launcher icon pack)**
  [github.com/FreesmTeam/FreesmLauncher](https://github.com/FreesmTeam/FreesmLauncher)
  — vendored SVGs based on **Microsoft's Fluent UI System Icons**
  ([github.com/microsoft/fluentui-system-icons](https://github.com/microsoft/fluentui-system-icons),
  MIT). Credited to the FreesmTeam (GPL-3.0 pack packaging) and Microsoft.
- **Breeze Dark / Breeze Light (Prism Launcher icon pack)**
  [github.com/PrismLauncher/PrismLauncher](https://github.com/PrismLauncher/PrismLauncher)
  — vendored SVGs of KDE's **Breeze icon theme**
  ([invent.kde.org/frameworks/breeze-icons](https://invent.kde.org/frameworks/breeze-icons),
  LGPL-2.1-or-later). Credited to the Prism team (GPL-3.0 pack packaging) and
  the KDE Visual Design Group.
- **Prism PE Colored (Prism Launcher PE icon pack)**
  [github.com/PrismLauncher/PrismLauncher](https://github.com/PrismLauncher/PrismLauncher)
  — full-color portable-edition style SVGs, GPL-3.0, credited to the Prism team.
- **Twitter Twemoji**
  ([github.com/twitter/twemoji](https://github.com/twitter/twemoji)) — the
  default and fallback glyph set (with additions from
  [github.com/jdecked/twemoji](https://github.com/jdecked/twemoji)), licensed
  under the **Creative Commons Attribution 4.0 International (CC-BY 4.0)**
  license. Attribution is kept here as long as any Twemoji glyphs ship.
- **Google Noto Color Emoji**
  ([github.com/googlefonts/noto-emoji](https://github.com/googlefonts/noto-emoji))
  — the optional Noto pack (`public/emoji/noto/`) vendors the official 128×128
  PNGs for the same strict glyph subset, **Apache-2.0**. Credited to Google and
  the Noto project.
- **Microsoft Fluent Emoji**
  ([github.com/microsoft/fluentui-emoji](https://github.com/microsoft/fluentui-emoji))
  — the optional Fluent packs (`public/emoji/fluent/`) vendor the official
  Color, Flat and High Contrast SVGs plus 3D artwork resized to 128×128
  lossless WebP, **MIT**. Credited to Microsoft.

### Instance icons

The instance icon picker (`crates/twilight-ui/ui/public/instance-icons/`) and its
Twemoji tab reuse the same upstream art:

- **Prism / MultiMC classic instance icons**
  [github.com/PrismLauncher/PrismLauncher](https://github.com/PrismLauncher/PrismLauncher)
  (`launcher/resources/multimc/scalable/instances`) — the grass/dirt/stone/
  diamond/creeper/enderman/netherstar/loader-brand set, GPL-3.0, credited to the
  Prism Launcher and MultiMC contributors. Vendored verbatim under
  `public/instance-icons/prism/` so the picker works fully offline.
- **Freesm classic instance icons (32×32 legacy PNGs)**
  [github.com/FreesmTeam/FreesmLauncher](https://github.com/FreesmTeam/FreesmLauncher)
  (`launcher/resources/multimc/32x32/instances/<icon>_legacy.png`, `develop`
  branch) — the original pixel-art instance icons (grass, dirt, stone, brick,
  planks, diamond, gold, iron, tnt, creeper, skeleton, steve, herobrine, gear,
  magitech, meat, …), GPL-3.0, credited to the Freesm Launcher contributors.
  Vendored verbatim under `public/instance-icons/legacy/` and exposed in the
  picker's "Classic" tab via `freesm:<name>` keys so the picker works fully
  offline.
- **Twemoji instance tab** — the curated gaming/Minecraft subset (crossed swords,
  shield, pickaxe, bow, gem, fire, rocket, crab, star, compass, dragon, …) ships
  from the same CC-BY 4.0 set described above, under `public/twemoji/`.

## Community Inspiration & Special Thanks

- Special thanks to `cheryy_on_top` and `mimoji` from `discord.gg/sabatank`
  for the hilarious late-night debate about the Minecraft Narrator jumpscare
  (listening to Lofi gone wrong) that sparked the idea for the Blind & Deaf
  accessibility modes.

## TwilightMC

Built and maintained by **BlackCat** and the TwilightMC contributors.
Contributions are welcome under the CLA terms in
[CONTRIBUTING.md](CONTRIBUTING.md); the full license model (core crates
Apache-2.0, application crates AGPL-3.0-or-later) lives in
[LICENSE.md](LICENSE.md).
