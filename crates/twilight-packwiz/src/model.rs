use std::collections::BTreeMap;

use serde::{Deserialize, Serialize};

pub const PACK_FORMAT: &str = "packwiz:1.1.0";

fn default_pack_format() -> String {
    PACK_FORMAT.to_owned()
}

fn default_hash_format() -> String {
    "sha256".to_owned()
}

fn default_index_file() -> String {
    "index.toml".to_owned()
}

fn default_version() -> String {
    "1.0.0".to_owned()
}

/// `pack.toml`
#[derive(Debug, Clone, PartialEq, Eq, Serialize, Deserialize)]
#[serde(rename_all = "kebab-case")]
pub struct PackToml {
    pub name: String,
    #[serde(default, skip_serializing_if = "Option::is_none")]
    pub author: Option<String>,
    #[serde(default = "default_version")]
    pub version: String,
    #[serde(default = "default_pack_format")]
    pub pack_format: String,
    #[serde(default)]
    pub index: PackIndexRef,
    #[serde(default)]
    pub versions: BTreeMap<String, String>,
}

impl PackToml {
    pub fn new(
        name: impl Into<String>,
        version: impl Into<String>,
        mc_version: impl Into<String>,
    ) -> Self {
        let mut versions = BTreeMap::new();
        versions.insert("minecraft".to_owned(), mc_version.into());
        Self {
            name: name.into(),
            author: None,
            version: version.into(),
            pack_format: default_pack_format(),
            index: PackIndexRef::default(),
            versions,
        }
    }
}

/// `[index]` in `pack.toml`.
#[derive(Debug, Clone, PartialEq, Eq, Serialize, Deserialize)]
#[serde(rename_all = "kebab-case")]
pub struct PackIndexRef {
    #[serde(default = "default_index_file")]
    pub file: String,
    #[serde(default = "default_hash_format")]
    pub hash_format: String,
    #[serde(default, skip_serializing_if = "Option::is_none")]
    pub hash: Option<String>,
}

impl Default for PackIndexRef {
    fn default() -> Self {
        Self {
            file: default_index_file(),
            hash_format: default_hash_format(),
            hash: None,
        }
    }
}

/// `index.toml`
#[derive(Debug, Clone, PartialEq, Eq, Serialize, Deserialize)]
#[serde(rename_all = "kebab-case")]
pub struct IndexToml {
    #[serde(default = "default_hash_format")]
    pub hash_format: String,
    #[serde(default)]
    pub files: Vec<IndexEntry>,
}

impl Default for IndexToml {
    fn default() -> Self {
        Self {
            hash_format: default_hash_format(),
            files: Vec::new(),
        }
    }
}

/// One `[[files]]` row in `index.toml`.
#[derive(Debug, Clone, PartialEq, Eq, Serialize, Deserialize)]
#[serde(rename_all = "kebab-case")]
pub struct IndexEntry {
    /// Relative path in the pack directory, e.g. `mods/sodium.pw.toml`.
    pub file: String,
    pub hash: String,
    #[serde(default)]
    pub metafile: bool,
}

/// Side support of one Packwiz metafile.
#[derive(Debug, Clone, Copy, PartialEq, Eq, Serialize, Deserialize, Default)]
#[serde(rename_all = "lowercase")]
pub enum PackwizSide {
    Client,
    Server,
    #[default]
    Both,
}

/// `mods/*.pw.toml`, `resourcepacks/*.pw.toml`, `shaderpacks/*.pw.toml`.
#[derive(Debug, Clone, PartialEq, Eq, Serialize, Deserialize)]
#[serde(rename_all = "kebab-case")]
pub struct PackwizMetafile {
    pub name: String,
    pub filename: String,
    #[serde(default)]
    pub side: PackwizSide,
    #[serde(default, skip_serializing_if = "Option::is_none")]
    pub download: Option<PackwizDownload>,
    #[serde(default, skip_serializing_if = "Option::is_none")]
    pub update: Option<PackwizUpdate>,
}

/// `[download]`
#[derive(Debug, Clone, PartialEq, Eq, Serialize, Deserialize)]
#[serde(rename_all = "kebab-case")]
pub struct PackwizDownload {
    #[serde(default = "default_hash_format")]
    pub hash_format: String,
    pub hash: String,
    pub url: String,
    #[serde(default, skip_serializing_if = "Option::is_none")]
    pub size: Option<u64>,
}

/// `[update]`
#[derive(Debug, Clone, PartialEq, Eq, Default, Serialize, Deserialize)]
#[serde(rename_all = "kebab-case")]
pub struct PackwizUpdate {
    #[serde(default, skip_serializing_if = "Option::is_none")]
    pub modrinth: Option<ModrinthUpdate>,
    #[serde(default, skip_serializing_if = "Option::is_none")]
    pub curseforge: Option<CurseForgeUpdate>,
}

#[derive(Debug, Clone, PartialEq, Eq, Serialize, Deserialize)]
#[serde(rename_all = "kebab-case")]
pub struct ModrinthUpdate {
    pub mod_id: String,
    pub version: String,
}

#[derive(Debug, Clone, PartialEq, Eq, Serialize, Deserialize)]
#[serde(rename_all = "kebab-case")]
pub struct CurseForgeUpdate {
    pub project_id: u64,
    pub file_id: u64,
}

/// Content category of an exported item.
#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub enum PackwizCategory {
    Mods,
    Resourcepacks,
    Shaderpacks,
}

impl PackwizCategory {
    pub const fn dir(self) -> &'static str {
        match self {
            Self::Mods => "mods",
            Self::Resourcepacks => "resourcepacks",
            Self::Shaderpacks => "shaderpacks",
        }
    }
}

/// One indexed artifact to write as a Packwiz metafile.
#[derive(Debug, Clone, PartialEq, Eq)]
pub struct PackwizExportEntry {
    pub category: PackwizCategory,
    pub name: String,
    pub filename: String,
    pub side: PackwizSide,
    pub download: PackwizDownload,
    pub update: Option<PackwizUpdate>,
}

/// Inputs for writing a Packwiz directory.
#[derive(Debug, Clone, PartialEq, Eq)]
pub struct PackwizExportOptions {
    pub name: String,
    pub author: Option<String>,
    pub version: String,
    pub mc_version: String,
    pub loader: Option<(String, String)>,
}

/// Summary returned after writing a Packwiz directory.
#[derive(Debug, Clone, PartialEq, Eq)]
pub struct PackwizExportSummary {
    pub metafiles: usize,
    pub override_files: usize,
    pub index_hash: String,
}
