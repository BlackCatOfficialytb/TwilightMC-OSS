//! The Horizon mod registry index (schema 1), as published by
//! `horizon-rust/horizon-mods` and consumed by the official launcher.
//!
//! Verified against `upstream/horizon` (`docs/modding/src/reference/
//! registry-index.md`, `docs/mod-browser.md`) and the live index at
//! [`crate::MOD_REGISTRY_INDEX_URL`]:
//!
//! * The launcher reads the index as the signed registry list
//!   (`https://dl.playhorizon.dev/{tag}/registry.json`, see
//!   [`crate::DIST_BASE`]) pins it by SHA-256 and size; the index itself is
//!   fetched as `objects/<sha256>` from the list's bases.
//! * Each project version names one file: a plain name, an HTTPS URL of one
//!   of the two launcher-accepted shapes
//!   (`github.com/horizon-rust/horizon-mods/releases/download/<id>-<version>/<name>`
//!   or `github.com/<owner>/<repo>/releases/download/<tag>/<name>`), its
//!   size (at most 64 MiB) and lowercase hex SHA-256.
//! * Before a file is installed, `index::check_file` verifies size +
//!   SHA-256, revocation, the author's minisign signature when the project
//!   has a key, and the file's own manifest against the entry. This module
//!   implements the parse + size/SHA-256/revocation core; signature and
//!   per-kind manifest checks belong to a future mod-browser surface.

use serde::Deserialize;

use crate::error::HorizonError;
use crate::release::MOD_REGISTRY_INDEX_URL;

/// The generated registry index (`index.json`, schema 1).
#[derive(Debug, Clone, PartialEq, Deserialize)]
pub struct RegistryIndex {
    pub schema: u64,
    #[serde(default)]
    pub generated: Option<String>,
    #[serde(default)]
    pub projects: Vec<RegistryProject>,
    #[serde(default)]
    pub revoked: Vec<RevokedFile>,
}

#[derive(Debug, Clone, PartialEq, Deserialize)]
pub struct RegistryProject {
    pub id: String,
    /// `mod`, `native-mod`, `modpack`, `resourcepack`, `shader`,
    /// `shaderpack`, `datapack` (unknown kinds are kept, never offered).
    pub kind: String,
    #[serde(default)]
    pub name: String,
    #[serde(default)]
    pub summary: Option<String>,
    #[serde(default)]
    pub license: Option<String>,
    #[serde(default)]
    pub source: Option<String>,
    #[serde(default)]
    pub versions: Vec<RegistryVersion>,
}

#[derive(Debug, Clone, PartialEq, Deserialize)]
pub struct RegistryVersion {
    pub version: String,
    #[serde(default)]
    pub published: Option<String>,
    #[serde(default)]
    pub game: Option<String>,
    pub file: RegistryFile,
}

#[derive(Debug, Clone, PartialEq, Deserialize)]
pub struct RegistryFile {
    pub name: String,
    pub url: String,
    pub size: u64,
    pub sha256: String,
}

/// One taken-down file: every version of `id`, or the one file whose
/// SHA-256 matches when `sha256` is present.
#[derive(Debug, Clone, PartialEq, Deserialize)]
pub struct RevokedFile {
    pub id: String,
    #[serde(default)]
    pub sha256: Option<String>,
    #[serde(default)]
    pub reason: Option<String>,
}

/// Parses a schema-1 registry index. A higher schema is refused whole
/// ("update Horizon") rather than misread, matching the official reader.
pub fn parse_registry_index(bytes: &[u8]) -> Result<RegistryIndex, HorizonError> {
    let index: RegistryIndex = serde_json::from_slice(bytes)
        .map_err(|e| HorizonError::Archive(format!("invalid registry index: {e}")))?;
    if index.schema > 1 {
        return Err(HorizonError::Archive(format!(
            "registry index schema {} is newer than supported schema 1; update Horizon",
            index.schema
        )));
    }
    Ok(index)
}

/// Fetches and parses the registry index from `url` (default
/// [`MOD_REGISTRY_INDEX_URL`]) under the shared download URL policy.
pub async fn fetch_registry_index(url: Option<&str>) -> Result<RegistryIndex, HorizonError> {
    let target = url.unwrap_or(MOD_REGISTRY_INDEX_URL);
    let bytes =
        twilight_downloader::fetch_bytes_following_redirects(target, &[], &[], 64 * 1024 * 1024)
            .await?;
    parse_registry_index(&bytes)
}

impl RegistryIndex {
    /// Whether `file` (by project id + SHA-256) has been taken down.
    pub fn is_revoked(&self, project_id: &str, sha256: &str) -> bool {
        self.revoked.iter().any(|entry| {
            entry.id == project_id
                && entry
                    .sha256
                    .as_deref()
                    .is_none_or(|revoked| revoked.eq_ignore_ascii_case(sha256))
        })
    }

    /// The `check_file` core: size + SHA-256 match the entry and the file
    /// is not revoked.
    pub fn check_file(&self, project_id: &str, file: &RegistryFile, bytes: &[u8]) -> bool {
        use sha2::Digest as _;
        if bytes.len() as u64 != file.size || self.is_revoked(project_id, &file.sha256) {
            return false;
        }
        twilight_downloader::to_hex(&sha2::Sha256::digest(bytes))
            .eq_ignore_ascii_case(file.sha256.trim())
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    const SAMPLE: &str = r#"{
      "schema": 1,
      "generated": "2026-10-24T18:00:00Z",
      "projects": [{
        "id": "coords_hud", "kind": "mod", "name": "Coordinates HUD",
        "summary": "One line.", "license": "MIT",
        "source": "https://github.com/horizon-rust/horizon-mods",
        "versions": [{
          "version": "0.1.0", "published": "2026-10-24", "game": "26.4.1",
          "file": {
            "name": "coords_hud-0.1.0.hmod",
            "url": "https://github.com/horizon-rust/horizon-mods/releases/download/coords_hud-0.1.0/coords_hud-0.1.0.hmod",
            "size": 3,
            "sha256": "ba7816bf8f01cfea414140de5dae2223b00361a396177a9cb410ff61f20015ad"
          }
        }]
      }],
      "revoked": [{ "id": "bad_mod", "sha256": "1111", "reason": "took down" }]
    }"#;

    #[test]
    fn schema1_index_parses_and_checks_files() {
        let index = parse_registry_index(SAMPLE.as_bytes()).unwrap();
        assert_eq!(index.projects.len(), 1);
        let project = &index.projects[0];
        assert_eq!(project.id, "coords_hud");
        let file = &project.versions[0].file;
        // sha256("abc") is the well-known ba7816… vector.
        assert!(index.check_file("coords_hud", file, b"abc"));
        assert!(!index.check_file("coords_hud", file, b"abcd"));
        assert!(!index.check_file("coords_hud", file, b"abd"));
        assert!(index.is_revoked("bad_mod", "1111"));
        assert!(!index.is_revoked("bad_mod", "2222"));
        assert!(!index.is_revoked("coords_hud", &file.sha256));
    }

    #[test]
    fn newer_schema_is_refused_whole() {
        let future = SAMPLE.replace("\"schema\": 1", "\"schema\": 2");
        assert!(parse_registry_index(future.as_bytes()).is_err());
    }
}
