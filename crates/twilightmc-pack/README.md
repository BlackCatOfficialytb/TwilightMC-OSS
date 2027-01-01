# twilightmc-pack

[![crates.io](https://img.shields.io/crates/v/twilightmc-pack.svg?style=flat-square)](https://crates.io/crates/twilightmc-pack)
[![docs.rs](https://docs.rs/twilightmc-pack/badge.svg?style=flat-square)](https://docs.rs/twilightmc-pack)
[![License: Apache-2.0](https://img.shields.io/badge/License-Apache--2.0-blue.svg?style=flat-square)](https://github.com/BlackCatOfficialytb/TwilightMC-OSS/blob/main/crates/twilightmc-pack/LICENSE)

Implementation of the TwilightMC **`.twpack` v2** modpack archive format: a
7z-based container with an uncompressed root `metadata.json`, Modrinth and
CurseForge content indexes, optional Packwiz integration, and
`overrides/minecraft/` for unmatched local files. Legacy `.twpack` v1
archives (`twilight-pack.json`) remain readable.

Format specification: <https://github.com/BlackCatOfficialytb/TwilightMC-OSS/wiki/Twpack-v2-Spec>

Repository: <https://github.com/BlackCatOfficialytb/TwilightMC-OSS/tree/main/crates/twilightmc-pack>

## Features

- **`.twpack` v2 export and import** with format-version dispatch:
  - `metadata.json` (`format_version: 2`) written uncompressed (`7z -mx=0
    -m0=Copy`) and validated, including an inline JSON schema description.
  - Content indexes `modrinth-{mods,resourcepacks,shaderpacks}.json(.zst)` and
    `curseforge-{mods,resourcepacks,shaderpacks}.json(.zst)`; small
    incompressible JSON stays plain `.json`.
  - CurseForge resolution is **API-only** (numeric `project_id` / `file_id`,
    Core API lookup, SHA-1/MD5 verification); blocked files are reported as a
    manual-download list.
  - Optional `packwiz_integration`: embeds `pack.toml`, `index.toml` and
    `*.pw.toml` manifests and resolves downloads through `twilightmc-packwiz`.
  - Unmatched local files and configs under `overrides/minecraft/`.
- **7z compression**: LZMA2 (default, level 5 / Normal, solid), configurable
  method / level / dictionary / word size / solid mode / threads. Uses the
  7-Zip CLI when available and falls back to the pure-Rust `sevenz-rust2`
  encoder.
- **Safe extraction**: rejects zip-slip / path traversal, absolute paths,
  drive prefixes and escaping entries; bounds archive entry sizes and depths.
- Shared download URL policy (HTTPS only except loopback, no private/internal
  hosts, strict redirect re-validation), mandatory hash verification, and an
  optional safety gate (`PackwizSafetyGate`) before writing files.

## Installation

```sh
cargo add twilightmc-pack
```

`twilightmc-pack` depends on `twilightmc-packwiz`, which is published at the
same version line. Publish order for crates.io maintainers is:

1. `twilightmc-packwiz` `0.1.0`
2. `twilightmc-pack` `0.1.0`

No other unpublished internal path dependencies are required.

## Usage

```rust,no_run
use twilightmc_pack::{PackManifest, TwpackCompressionOptions};

let manifest = PackManifest::new("Example Pack", "1.21.1");
let options = TwpackCompressionOptions::default();
// Pass the manifest and options to the export/import helpers; see the
// crates.io documentation for `export_twpack_v2`, `import_twpack_v2` and
// `import_twpack_v2_with_safety`.
let _ = (manifest, options);
```

## Security

Archive entries are validated before extraction, downloads are restricted by
the shared URL policy, and every downloaded artifact is verified against its
recorded hashes (SHA-1 and, where present, MD5/SHA-256/SHA-512). Blocked
CurseForge files are never downloaded and are surfaced to the caller instead.

## License

Licensed under the **Apache License, Version 2.0**.

- License text: [LICENSE](https://github.com/BlackCatOfficialytb/TwilightMC-OSS/blob/main/crates/twilightmc-pack/LICENSE)
- Apache-2.0: <https://www.apache.org/licenses/LICENSE-2.0>

Copyright the TwilightMC contributors.
