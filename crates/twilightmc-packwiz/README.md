# twilightmc-packwiz

[![crates.io](https://img.shields.io/crates/v/twilightmc-packwiz.svg?style=flat-square)](https://crates.io/crates/twilightmc-packwiz)
[![docs.rs](https://docs.rs/twilightmc-packwiz/badge.svg?style=flat-square)](https://docs.rs/twilightmc-packwiz)
[![License: Apache-2.0](https://img.shields.io/badge/License-Apache--2.0-blue.svg?style=flat-square)](https://github.com/BlackCatOfficialytb/TwilightMC-OSS/blob/main/crates/twilightmc-packwiz/LICENSE)

Standalone, clean-room Packwiz support for Rust: export and import
`pack.toml`, `index.toml` and `mods/*.pw.toml` / `resourcepacks/*.pw.toml` /
`shaderpacks/*.pw.toml` without a Java installer. It has no unpublished
internal path dependencies, so it can be built and published to crates.io on
its own.

Repository: <https://github.com/BlackCatOfficialytb/TwilightMC-OSS/tree/main/crates/twilightmc-packwiz>

## Features

- **Export** a complete Packwiz directory (or the Packwiz manifests embedded
  inside a `.twpack` v2 archive): `pack.toml`, `index.toml`, metafiles with
  `[download]` / `[update]` blocks (Modrinth and CurseForge), and
  `overrides/` copied from a local directory.
- **Import** a local or HTTPS Packwiz pack into a game directory using a pure
  Rust async pipeline: validates relative paths, downloads with bounded
  redirects, verifies SHA-1 / SHA-256 / SHA-512 hashes and sizes, and skips
  server-only files.
- **Strict download URL policy**: HTTPS only (HTTP is allowed only for explicit
  loopback hosts), no userinfo, no private/link-local/metadata IP ranges, no
  internal host suffixes, and redirects are re-validated on every hop.
- **Optional safety gate callback** (`PackwizSafetyGate`) invoked for every
  candidate file before it is written; the TwilightMC desktop app wires this
  to Modgrade.
- Configurable max file size (`PackwizImportOptions`).

## Installation

```sh
cargo add twilightmc-packwiz
```

## Usage

```rust
use twilightmc_packwiz::{
    PackwizCategory, PackwizDownload, PackwizExportEntry, PackwizExportOptions, PackwizSide,
    export_packwiz_directory,
};

let options = PackwizExportOptions {
    name: "Example Pack".into(),
    author: Some("Author".into()),
    version: "1.0.0".into(),
    mc_version: "1.21.1".into(),
    loader: Some(("fabric".into(), "0.16.9".into())),
};
let entries = [PackwizExportEntry {
    category: PackwizCategory::Mods,
    name: "Sodium".into(),
    filename: "sodium.jar".into(),
    side: PackwizSide::Client,
    download: PackwizDownload {
        hash_format: "sha256".into(),
        hash: "…".into(),
        url: "https://cdn.modrinth.com/data/…/sodium.jar".into(),
        size: None,
    },
    update: None,
}];
export_packwiz_directory(&options, &entries, None, std::path::Path::new("pack"))?;
# Ok::<(), twilightmc_packwiz::PackwizError>(())
```

Import is asynchronous:

```rust,no_run
use twilightmc_packwiz::{PackwizImportOptions, import_packwiz};

# async fn run() -> Result<(), twilightmc_packwiz::PackwizError> {
let report = import_packwiz(
    "https://example.com/pack/pack.toml",
    std::path::Path::new("instance/minecraft"),
    &PackwizImportOptions::default(),
    None,
).await?;
println!("installed {} files", report.files.len());
# Ok(()) }
```

## Security

Every downloaded URL was validated against the strict download URL policy, and
each `[download]` hash is verified before writing. Paths are checked against
traversal, absolute paths, drive prefixes and backslashes. A process-wide
`User-Agent` override is available through `set_user_agent_override`.

## License

Licensed under the **Apache License, Version 2.0**.

- License text: [LICENSE](https://github.com/BlackCatOfficialytb/TwilightMC-OSS/blob/main/crates/twilightmc-packwiz/LICENSE)
- Apache-2.0: <https://www.apache.org/licenses/LICENSE-2.0>

Copyright the TwilightMC contributors.
