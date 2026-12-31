use std::collections::{HashMap, HashSet};
use std::path::{Path, PathBuf};

use serde::{Deserialize, Serialize};
use sha1::{Digest as _, Sha1};
use sha2::{Sha256, Sha512};

use crate::PackError;

pub const MODRINTH_API_BASE: &str = "https://api.modrinth.com/v2";
pub const CURSEFORGE_API_BASE: &str = "https://api.curseforge.com/v1";
pub const DEFAULT_MAX_ARTIFACT_BYTES: usize = 512 * 1024 * 1024;

const CONTENT_FOLDERS: [&str; 3] = ["mods", "resourcepacks", "shaderpacks"];

/// JSON manifest that will be written to the archive root by the v2 exporter.
#[derive(Debug, Clone, PartialEq, Eq)]
pub struct PackJsonManifest {
    /// Base name without `.json`, e.g. `modrinth-mods`.
    pub stem: String,
    pub json: Vec<u8>,
}

/// One indexed Modrinth/CurseForge file.
#[derive(Debug, Clone, PartialEq, Eq, Default, Serialize, Deserialize)]
pub struct PackContentEntry {
    #[serde(default)]
    pub project_id: String,
    #[serde(default)]
    pub slug: String,
    #[serde(default)]
    pub name: String,
    #[serde(default)]
    pub version_number: String,
    #[serde(default)]
    pub version_id: String,
    #[serde(default)]
    pub filename: String,
    #[serde(default)]
    pub sha1: String,
    /// MD5 checksum (CurseForge fingerprints publish one).
    #[serde(default, skip_serializing_if = "Option::is_none")]
    pub md5: Option<String>,
    #[serde(default, skip_serializing_if = "Option::is_none")]
    pub sha256: Option<String>,
    #[serde(default, skip_serializing_if = "Option::is_none")]
    pub sha512: Option<String>,
    #[serde(default)]
    pub file_size: u64,
    #[serde(default)]
    pub was_disabled: bool,
    /// Modrinth CDN URL; tried first on import to avoid API rate limits.
    #[serde(default)]
    pub cdn_url: String,
    /// Legacy CurseForge direct URL. Never written by v2 exports and never
    /// used for downloads: CurseForge resolution is API-only (Core API v1).
    #[serde(default, skip_serializing_if = "Option::is_none")]
    pub download_url: Option<String>,
    #[serde(default, skip_serializing_if = "Option::is_none")]
    pub file_id: Option<u64>,
    /// RFC 3339 UTC timestamp taken from the local file metadata.
    #[serde(default)]
    pub date_installed: String,
    /// RFC 3339 UTC timestamp taken from the local file metadata.
    #[serde(default)]
    pub date_modified: String,
}

/// Root content index (`modrinth-mods.json`, `curseforge-shaderpacks.json`, ...).
#[derive(Debug, Clone, PartialEq, Eq, Serialize, Deserialize)]
pub struct PackContentIndex {
    #[serde(default = "default_index_schema")]
    pub schema: String,
    pub source: String,
    pub kind: String,
    #[serde(default)]
    pub entries: Vec<PackContentEntry>,
}

fn default_index_schema() -> String {
    "twilight-pack-index-v1".to_owned()
}

impl PackContentIndex {
    pub fn from_json_bytes(filename: &str, bytes: &[u8]) -> Result<Self, PackError> {
        let value: serde_json::Value = serde_json::from_slice(bytes)
            .map_err(|e| PackError::Manifest(format!("invalid index {filename}: {e}")))?;
        if let Some(arr) = value.as_array() {
            let entries: Vec<PackContentEntry> =
                serde_json::from_value(serde_json::Value::Array(arr.clone()))
                    .map_err(|e| PackError::Manifest(format!("invalid index {filename}: {e}")))?;
            let (source, kind) = infer_source_kind(filename);
            return Ok(Self {
                schema: default_index_schema(),
                source,
                kind,
                entries,
            });
        }
        serde_json::from_value(value)
            .map_err(|e| PackError::Manifest(format!("invalid index {filename}: {e}")))
    }
}

fn infer_source_kind(filename: &str) -> (String, String) {
    let lower = filename.to_ascii_lowercase();
    let source = if lower.starts_with("modrinth") {
        "modrinth".to_owned()
    } else if lower.starts_with("curseforge") {
        "curseforge".to_owned()
    } else {
        String::new()
    };
    let kind = if lower.contains("resourcepacks") {
        "resourcepacks".to_owned()
    } else if lower.contains("shaderpacks") {
        "shaderpacks".to_owned()
    } else {
        "mods".to_owned()
    };
    (source, kind)
}

/// API endpoints and keys used during indexing and import resolution.
#[derive(Debug, Clone, PartialEq, Eq)]
pub struct ContentServiceConfig {
    pub modrinth_api_base: String,
    pub modrinth_token: Option<String>,
    pub curseforge_api_base: String,
    pub curseforge_api_key: Option<String>,
    pub curseforge_enabled: bool,
    pub max_file_bytes: usize,
}

impl Default for ContentServiceConfig {
    fn default() -> Self {
        Self {
            modrinth_api_base: MODRINTH_API_BASE.to_owned(),
            modrinth_token: None,
            curseforge_api_base: CURSEFORGE_API_BASE.to_owned(),
            curseforge_api_key: None,
            curseforge_enabled: true,
            max_file_bytes: DEFAULT_MAX_ARTIFACT_BYTES,
        }
    }
}

impl ContentServiceConfig {
    fn active_cf_key(&self) -> Option<&str> {
        if !self.curseforge_enabled {
            return None;
        }
        self.curseforge_api_key
            .as_deref()
            .map(str::trim)
            .filter(|k| !k.is_empty())
    }
}

#[derive(Debug, Clone, PartialEq, Eq)]
pub struct ScannedContentFile {
    pub folder: String,
    /// Actual on-disk name including any `.disabled` suffix.
    pub on_disk_filename: String,
    /// Base file name without `.disabled`.
    pub filename: String,
    pub was_disabled: bool,
    pub logical_path: String,
    pub sha1: String,
    pub sha512: String,
    pub sha256: String,
    pub size: u64,
    /// RFC 3339 UTC timestamp from the local file metadata.
    pub date_installed: String,
    /// RFC 3339 UTC timestamp from the local file metadata.
    pub date_modified: String,
}

#[derive(Debug, Clone, PartialEq, Eq, Default)]
pub struct ContentIndexBuild {
    pub manifests: Vec<PackJsonManifest>,
    /// Logical payload paths (`minecraft/mods/...`) represented in indexes;
    /// these are omitted from `overrides/` during export.
    pub excluded_payload: Vec<String>,
    pub modrinth_matched: usize,
    pub curseforge_matched: usize,
}

fn hex(bytes: &[u8]) -> String {
    const HEX: &[u8; 16] = b"0123456789abcdef";
    let mut out = String::with_capacity(bytes.len() * 2);
    for b in bytes {
        out.push(HEX[(b >> 4) as usize] as char);
        out.push(HEX[(b & 0x0f) as usize] as char);
    }
    out
}

fn scan_folder(instance_dir: &Path, folder: &str) -> Result<Vec<ScannedContentFile>, PackError> {
    let dir = instance_dir.join("minecraft").join(folder);
    if !dir.is_dir() {
        return Ok(Vec::new());
    }
    let mut paths: Vec<_> = std::fs::read_dir(&dir)?
        .collect::<Result<Vec<_>, _>>()?
        .into_iter()
        .map(|e| e.path())
        .filter(|p| p.is_file())
        .collect();
    paths.sort();
    let mut out = Vec::new();
    for path in paths {
        let actual = path
            .file_name()
            .unwrap_or_default()
            .to_string_lossy()
            .to_string();
        let (base, was_disabled) = match actual.strip_suffix(".disabled") {
            Some(base) => (base.to_owned(), true),
            None => (actual.clone(), false),
        };
        let lower = base.to_ascii_lowercase();
        let recognized = if folder == "mods" {
            lower.ends_with(".jar") || lower.ends_with(".litemod")
        } else {
            lower.ends_with(".zip")
        };
        if !recognized {
            continue;
        }
        let bytes = std::fs::read(&path)?;
        let metadata = std::fs::metadata(&path)?;
        let modified = metadata.modified().ok();
        let installed = metadata.created().ok().or(modified);
        let date_modified = modified
            .map(crate::format_system_time_rfc3339)
            .unwrap_or_else(crate::rfc3339_utc_now);
        let date_installed = installed
            .map(crate::format_system_time_rfc3339)
            .unwrap_or_else(|| date_modified.clone());
        out.push(ScannedContentFile {
            folder: folder.to_owned(),
            on_disk_filename: actual.clone(),
            filename: base,
            was_disabled,
            logical_path: format!("minecraft/{folder}/{actual}"),
            sha1: hex(&Sha1::digest(&bytes)),
            sha512: hex(&Sha512::digest(&bytes)),
            sha256: hex(&Sha256::digest(&bytes)),
            size: bytes.len() as u64,
            date_installed,
            date_modified,
        });
    }
    Ok(out)
}

/// Scans `minecraft/mods`, `resourcepacks` and `shaderpacks` for recognized
/// files, including `.disabled` twins.
pub fn scan_instance_content(instance_dir: &Path) -> Result<Vec<ScannedContentFile>, PackError> {
    let mut out = Vec::new();
    for folder in CONTENT_FOLDERS {
        out.extend(scan_folder(instance_dir, folder)?);
    }
    Ok(out)
}

fn apply_auth(req: reqwest::RequestBuilder, token: Option<&str>) -> reqwest::RequestBuilder {
    match token.map(str::trim).filter(|t| !t.is_empty()) {
        Some(token) => req.header(reqwest::header::AUTHORIZATION, token),
        None => req,
    }
}

async fn post_json(
    client: &reqwest::Client,
    url: &str,
    token: Option<&str>,
    body: &serde_json::Value,
) -> Result<serde_json::Value, String> {
    let req = client
        .post(url)
        .header(
            reqwest::header::USER_AGENT,
            twilight_downloader::user_agent(),
        )
        .header(reqwest::header::ACCEPT, "application/json")
        .json(body);
    let resp = apply_auth(req, token)
        .send()
        .await
        .map_err(|e| e.to_string())?;
    if !resp.status().is_success() {
        return Err(format!("HTTP {}", resp.status().as_u16()));
    }
    resp.json().await.map_err(|e| e.to_string())
}

async fn get_json(
    client: &reqwest::Client,
    url: reqwest::Url,
    headers: &[(&str, String)],
) -> Result<serde_json::Value, String> {
    let mut req = client
        .get(url)
        .header(
            reqwest::header::USER_AGENT,
            twilight_downloader::user_agent(),
        )
        .header(reqwest::header::ACCEPT, "application/json");
    for (name, value) in headers {
        req = req.header(*name, value);
    }
    let resp = req.send().await.map_err(|e| e.to_string())?;
    if !resp.status().is_success() {
        return Err(format!("HTTP {}", resp.status().as_u16()));
    }
    resp.json().await.map_err(|e| e.to_string())
}

fn version_file_for<'a>(
    version: &'a serde_json::Value,
    sha1: &str,
    filename: &str,
) -> Option<&'a serde_json::Value> {
    let files = version.get("files")?.as_array()?;
    files
        .iter()
        .find(|file| {
            file.pointer("/hashes/sha1")
                .and_then(serde_json::Value::as_str)
                .is_some_and(|hash| hash.eq_ignore_ascii_case(sha1))
        })
        .or_else(|| {
            files.iter().find(|file| {
                file.get("filename")
                    .and_then(serde_json::Value::as_str)
                    .is_some_and(|name| name.eq_ignore_ascii_case(filename))
            })
        })
        .or_else(|| {
            files
                .iter()
                .find(|file| file.get("primary") == Some(&serde_json::Value::Bool(true)))
        })
        .or_else(|| files.first())
}

/// Builds Modrinth-first, CurseForge-fallback content indexes for a `.twpack`
/// v2 export. Matched files are returned in `excluded_payload`; unmatched
/// files remain local overrides. Network failures degrade gracefully to local
/// overrides.
pub async fn build_content_indexes(
    instance_dir: &Path,
    config: &ContentServiceConfig,
    client: &reqwest::Client,
) -> Result<ContentIndexBuild, PackError> {
    let scanned = scan_instance_content(instance_dir)?;
    if scanned.is_empty() {
        return Ok(ContentIndexBuild::default());
    }
    let mut excluded: HashSet<String> = HashSet::new();
    let mut modrinth_by_folder: HashMap<String, Vec<PackContentEntry>> = HashMap::new();
    let mut curse_by_folder: HashMap<String, Vec<PackContentEntry>> = HashMap::new();

    // ---- Modrinth batch hash lookup ----
    let unique_hashes: Vec<String> = {
        let mut seen = HashSet::new();
        scanned
            .iter()
            .filter(|f| seen.insert(f.sha1.clone()))
            .map(|f| f.sha1.clone())
            .collect()
    };
    let mut version_by_hash: HashMap<String, serde_json::Value> = HashMap::new();
    let base = config.modrinth_api_base.trim_end_matches('/').to_owned();
    for chunk in unique_hashes.chunks(100) {
        let body = serde_json::json!({ "hashes": chunk, "algorithm": "sha1" });
        if let Ok(value) = post_json(
            client,
            &format!("{base}/version_files"),
            config.modrinth_token.as_deref(),
            &body,
        )
        .await
            && let Some(map) = value.as_object()
        {
            for (hash, entry) in map {
                version_by_hash.insert(hash.to_ascii_lowercase(), entry.clone());
            }
        }
    }

    // Batch project metadata for slugs and titles (best effort).
    let mut project_ids: Vec<String> = Vec::new();
    let mut seen_ids = HashSet::new();
    for version in version_by_hash.values() {
        if let Some(pid) = version
            .get("project_id")
            .and_then(serde_json::Value::as_str)
            .filter(|id| !id.is_empty())
            && seen_ids.insert(pid.to_owned())
        {
            project_ids.push(pid.to_owned());
        }
    }
    let mut project_meta: HashMap<String, (String, String)> = HashMap::new();
    if !project_ids.is_empty()
        && let Ok(mut url) = reqwest::Url::parse(&format!("{base}/projects"))
    {
        url.query_pairs_mut().append_pair(
            "ids",
            &serde_json::to_string(&project_ids).unwrap_or_else(|_| "[]".into()),
        );
        let headers: Vec<(&str, String)> = match config
            .modrinth_token
            .as_deref()
            .map(str::trim)
            .filter(|t| !t.is_empty())
        {
            Some(token) => vec![("Authorization", token.to_owned())],
            None => Vec::new(),
        };
        if let Ok(serde_json::Value::Array(projects)) = get_json(client, url, &headers).await {
            for project in projects {
                let id = project
                    .get("id")
                    .and_then(serde_json::Value::as_str)
                    .unwrap_or_default()
                    .to_owned();
                let slug = project
                    .get("slug")
                    .and_then(serde_json::Value::as_str)
                    .unwrap_or_default()
                    .to_owned();
                let title = project
                    .get("title")
                    .and_then(serde_json::Value::as_str)
                    .unwrap_or_default()
                    .to_owned();
                if !id.is_empty() {
                    project_meta.insert(id, (slug, title));
                }
            }
        }
    }

    for file in &scanned {
        let Some(version) = version_by_hash.get(&file.sha1) else {
            continue;
        };
        let Some(selected) = version_file_for(version, &file.sha1, &file.filename) else {
            continue;
        };
        let project_id = version
            .get("project_id")
            .and_then(serde_json::Value::as_str)
            .unwrap_or_default()
            .to_owned();
        let (slug, title) = project_meta
            .get(&project_id)
            .cloned()
            .unwrap_or_else(|| (String::new(), String::new()));
        let name = if !title.trim().is_empty() {
            title
        } else {
            version
                .get("name")
                .and_then(serde_json::Value::as_str)
                .unwrap_or(&file.filename)
                .to_owned()
        };
        let cdn_url = selected
            .get("url")
            .and_then(serde_json::Value::as_str)
            .unwrap_or_default()
            .to_owned();
        let entry = PackContentEntry {
            project_id,
            slug,
            name,
            version_number: version
                .get("version_number")
                .or_else(|| version.get("name"))
                .and_then(serde_json::Value::as_str)
                .unwrap_or_default()
                .to_owned(),
            version_id: version
                .get("id")
                .and_then(serde_json::Value::as_str)
                .unwrap_or_default()
                .to_owned(),
            filename: file.filename.clone(),
            sha1: file.sha1.clone(),
            md5: None,
            sha256: Some(file.sha256.clone()),
            sha512: selected
                .pointer("/hashes/sha512")
                .and_then(serde_json::Value::as_str)
                .map(str::to_owned),
            file_size: selected
                .get("size")
                .and_then(serde_json::Value::as_u64)
                .unwrap_or(file.size),
            was_disabled: file.was_disabled,
            cdn_url,
            download_url: None,
            file_id: None,
            date_installed: file.date_installed.clone(),
            date_modified: file.date_modified.clone(),
        };
        modrinth_by_folder
            .entry(file.folder.clone())
            .or_default()
            .push(entry);
        excluded.insert(file.logical_path.clone());
    }

    // ---- CurseForge fingerprint fallback for unmatched files only ----
    if let Some(api_key) = config.active_cf_key() {
        let unmatched: Vec<&ScannedContentFile> = scanned
            .iter()
            .filter(|f| !excluded.contains(&f.logical_path))
            .collect();
        if !unmatched.is_empty() {
            let mut fingerprints = Vec::new();
            for file in &unmatched {
                let path = instance_dir
                    .join("minecraft")
                    .join(&file.folder)
                    .join(&file.on_disk_filename);
                if let Ok(bytes) = std::fs::read(path) {
                    fingerprints.push(serde_json::json!({
                        "fingerprint": curseforge_fingerprint(&bytes),
                        "size": bytes.len(),
                    }));
                }
            }
            if !fingerprints.is_empty() {
                let base = config.curseforge_api_base.trim_end_matches('/');
                let req = client
                    .post(format!("{base}/fingerprints"))
                    .header(
                        reqwest::header::USER_AGENT,
                        twilight_downloader::user_agent(),
                    )
                    .header(reqwest::header::ACCEPT, "application/json")
                    .header("x-api-key", api_key)
                    .json(&serde_json::json!({ "fingerprints": fingerprints }));
                if let Ok(resp) = req.send().await
                    && resp.status().is_success()
                    && let Ok(value) = resp.json::<serde_json::Value>().await
                    && let Some(matches) = value
                        .pointer("/data/exactMatches")
                        .and_then(serde_json::Value::as_array)
                {
                    let mut used = HashSet::new();
                    for item in matches {
                        let file_obj = item.get("file").unwrap_or(item);
                        let file_name = file_obj
                            .get("fileName")
                            .and_then(serde_json::Value::as_str)
                            .unwrap_or_default()
                            .to_owned();
                        let target = unmatched.iter().find(|scan| {
                            !used.contains(&scan.logical_path)
                                && scan.filename.eq_ignore_ascii_case(&file_name)
                        });
                        let Some(scan) = target else { continue };
                        used.insert(scan.logical_path.clone());
                        let file_id = file_obj
                            .get("id")
                            .and_then(serde_json::Value::as_u64)
                            .unwrap_or(0);
                        let project_id = file_obj
                            .get("modId")
                            .and_then(serde_json::Value::as_u64)
                            .unwrap_or(0);
                        let hash_for = |algo: u64| -> Option<String> {
                            file_obj
                                .get("hashes")
                                .and_then(serde_json::Value::as_array)
                                .and_then(|hashes| {
                                    hashes.iter().find(|h| {
                                        h.get("algo") == Some(&serde_json::Value::from(algo))
                                    })
                                })
                                .and_then(|h| h.get("value"))
                                .and_then(serde_json::Value::as_str)
                                .map(str::to_owned)
                        };
                        let sha1 = hash_for(1).unwrap_or_default();
                        let md5 = hash_for(2).filter(|m| !m.trim().is_empty());
                        let display = file_obj
                            .get("displayName")
                            .and_then(serde_json::Value::as_str)
                            .filter(|s| !s.trim().is_empty())
                            .unwrap_or(&file_name)
                            .to_owned();
                        let entry = PackContentEntry {
                            project_id: project_id.to_string(),
                            slug: String::new(),
                            name: display.clone(),
                            version_number: display,
                            version_id: file_id.to_string(),
                            filename: scan.filename.clone(),
                            sha1,
                            md5,
                            sha256: None,
                            sha512: None,
                            file_size: file_obj
                                .get("fileLength")
                                .and_then(serde_json::Value::as_u64)
                                .unwrap_or(scan.size),
                            was_disabled: scan.was_disabled,
                            cdn_url: String::new(),
                            download_url: None,
                            file_id: Some(file_id),
                            date_installed: scan.date_installed.clone(),
                            date_modified: scan.date_modified.clone(),
                        };
                        curse_by_folder
                            .entry(scan.folder.clone())
                            .or_default()
                            .push(entry);
                        excluded.insert(scan.logical_path.clone());
                    }
                }
            }
        }
    }

    let mut manifests = Vec::new();
    let mut modrinth_matched = 0usize;
    let mut curseforge_matched = 0usize;
    for folder in CONTENT_FOLDERS {
        if let Some(entries) = modrinth_by_folder.remove(folder)
            && !entries.is_empty()
        {
            modrinth_matched += entries.len();
            manifests.push(PackJsonManifest {
                stem: format!("modrinth-{folder}"),
                json: serde_json::to_vec_pretty(&PackContentIndex {
                    schema: default_index_schema(),
                    source: "modrinth".to_owned(),
                    kind: folder.to_owned(),
                    entries,
                })
                .map_err(|e| PackError::Manifest(e.to_string()))?,
            });
        }
        if let Some(entries) = curse_by_folder.remove(folder)
            && !entries.is_empty()
        {
            curseforge_matched += entries.len();
            manifests.push(PackJsonManifest {
                stem: format!("curseforge-{folder}"),
                json: serde_json::to_vec_pretty(&PackContentIndex {
                    schema: default_index_schema(),
                    source: "curseforge".to_owned(),
                    kind: folder.to_owned(),
                    entries,
                })
                .map_err(|e| PackError::Manifest(e.to_string()))?,
            });
        }
    }

    let mut excluded_payload: Vec<String> = excluded.into_iter().collect();
    excluded_payload.sort();
    Ok(ContentIndexBuild {
        manifests,
        excluded_payload,
        modrinth_matched,
        curseforge_matched,
    })
}

/// CurseForge Murmur2 fingerprint (seed 1 over whitespace-stripped bytes).
pub fn curseforge_fingerprint(bytes: &[u8]) -> u32 {
    let data: Vec<u8> = bytes
        .iter()
        .copied()
        .filter(|b| !matches!(b, 9 | 10 | 13 | 32))
        .collect();
    let len = data.len();
    let mut h: u32 = 1 ^ (len as u32);
    let mut i = 0usize;
    while i + 4 <= len {
        let mut k = u32::from_le_bytes([data[i], data[i + 1], data[i + 2], data[i + 3]]);
        k = k.wrapping_mul(0x5bd1_e995);
        k ^= k >> 24;
        k = k.wrapping_mul(0x5bd1_e995);
        h = h.wrapping_mul(0x5bd1_e995) ^ k;
        i += 4;
    }
    match len - i {
        3 => {
            h ^= (data[i + 2] as u32) << 16;
            h ^= (data[i + 1] as u32) << 8;
            h ^= data[i] as u32;
            h = h.wrapping_mul(0x5bd1_e995);
        }
        2 => {
            h ^= (data[i + 1] as u32) << 8;
            h ^= data[i] as u32;
            h = h.wrapping_mul(0x5bd1_e995);
        }
        1 => {
            h ^= data[i] as u32;
            h = h.wrapping_mul(0x5bd1_e995);
        }
        _ => {}
    }
    if len > 0 {
        h ^= h >> 13;
        h = h.wrapping_mul(0x5bd1_e995);
        h ^= h >> 15;
    }
    h
}

fn validate_leaf(filename: &str) -> Result<String, PackError> {
    if filename.is_empty()
        || filename.trim() != filename
        || filename == "."
        || filename == ".."
        || filename.contains(['/', '\\', ':', '\0'])
        || filename.chars().any(char::is_control)
        || filename.ends_with('.')
    {
        return Err(PackError::UnsafeEntry(filename.to_owned()));
    }
    Ok(filename.to_owned())
}

/// One CurseForge file that could not be downloaded (blocked distribution or
/// missing key). The UI maps this to `CurseMissingMod` for its modal.
#[derive(Debug, Clone, PartialEq, Eq, Serialize, Deserialize)]
pub struct CurseMissingEntry {
    pub project_id: u64,
    pub file_id: u64,
    pub required: bool,
    pub url: String,
    pub name: String,
    pub download_url: String,
}

/// Result of the full v2 import pipeline.
#[derive(Debug, Clone, PartialEq, Eq, Serialize, Deserialize)]
pub struct TwpackV2ImportReport {
    pub manifest: crate::TwpackManifestV2,
    pub downloaded: Vec<String>,
    pub overrides: usize,
    pub curse_missing: Vec<CurseMissingEntry>,
}

fn verify_entry_hashes(entry: &PackContentEntry, bytes: &[u8]) -> Result<(), PackError> {
    let mut checked = false;
    if !entry.sha1.trim().is_empty() {
        let actual = hex(&Sha1::digest(bytes));
        if !actual.eq_ignore_ascii_case(entry.sha1.trim()) {
            return Err(PackError::other(format!(
                "SHA-1 mismatch for {}: expected {}, got {actual}",
                entry.filename,
                entry.sha1.trim()
            )));
        }
        checked = true;
    }
    if let Some(expected) = entry
        .md5
        .as_deref()
        .map(str::trim)
        .filter(|s| !s.is_empty())
    {
        let actual = hex(&md5::Md5::digest(bytes));
        if !actual.eq_ignore_ascii_case(expected) {
            return Err(PackError::other(format!(
                "MD5 mismatch for {}: expected {expected}, got {actual}",
                entry.filename
            )));
        }
        checked = true;
    }
    if let Some(expected) = entry
        .sha512
        .as_deref()
        .map(str::trim)
        .filter(|s| !s.is_empty())
    {
        let actual = hex(&Sha512::digest(bytes));
        if !actual.eq_ignore_ascii_case(expected) {
            return Err(PackError::other(format!(
                "SHA-512 mismatch for {}: expected {expected}, got {actual}",
                entry.filename
            )));
        }
        checked = true;
    }
    if let Some(expected) = entry
        .sha256
        .as_deref()
        .map(str::trim)
        .filter(|s| !s.is_empty())
    {
        let actual = hex(&Sha256::digest(bytes));
        if !actual.eq_ignore_ascii_case(expected) {
            return Err(PackError::other(format!(
                "SHA-256 mismatch for {}: expected {expected}, got {actual}",
                entry.filename
            )));
        }
        checked = true;
    }
    if !checked {
        return Err(PackError::other(format!(
            "{} has no checksum to verify",
            entry.filename
        )));
    }
    Ok(())
}

struct ArtifactError {
    status: Option<u16>,
    message: String,
}

async fn fetch_artifact(
    client: &reqwest::Client,
    url: &str,
    max_bytes: usize,
) -> Result<Vec<u8>, ArtifactError> {
    twilight_downloader::validate_download_url(url).map_err(|message| ArtifactError {
        status: None,
        message,
    })?;
    let resp = client
        .get(url)
        .header(
            reqwest::header::USER_AGENT,
            twilight_downloader::user_agent(),
        )
        .send()
        .await
        .map_err(|e| ArtifactError {
            status: None,
            message: e.to_string(),
        })?;
    let status = resp.status();
    if !status.is_success() {
        return Err(ArtifactError {
            status: Some(status.as_u16()),
            message: format!("HTTP {}", status.as_u16()),
        });
    }
    if let Some(len) = resp.content_length()
        && len > max_bytes as u64
    {
        return Err(ArtifactError {
            status: None,
            message: "file exceeds size limit".to_owned(),
        });
    }
    let final_url = resp.url().as_str().to_owned();
    twilight_downloader::validate_download_url(&final_url).map_err(|message| ArtifactError {
        status: None,
        message,
    })?;
    let bytes = resp.bytes().await.map_err(|e| ArtifactError {
        status: None,
        message: e.to_string(),
    })?;
    if bytes.len() > max_bytes {
        return Err(ArtifactError {
            status: None,
            message: "file exceeds size limit".to_owned(),
        });
    }
    Ok(bytes.to_vec())
}

async fn fetch_modrinth_api_file(
    client: &reqwest::Client,
    config: &ContentServiceConfig,
    entry: &PackContentEntry,
) -> Result<Vec<u8>, PackError> {
    if entry.version_id.trim().is_empty() {
        return Err(PackError::other(format!(
            "Modrinth entry {} has no version_id for API fallback",
            entry.filename
        )));
    }
    let base = config.modrinth_api_base.trim_end_matches('/');
    let url = format!("{base}/version/{}", entry.version_id.trim());
    let mut req = client
        .get(&url)
        .header(
            reqwest::header::USER_AGENT,
            twilight_downloader::user_agent(),
        )
        .header(reqwest::header::ACCEPT, "application/json");
    if let Some(token) = config
        .modrinth_token
        .as_deref()
        .map(str::trim)
        .filter(|t| !t.is_empty())
    {
        req = req.header(reqwest::header::AUTHORIZATION, token);
    }
    let resp = req
        .send()
        .await
        .map_err(|e| PackError::other(format!("Modrinth API fallback failed: {e}")))?;
    if !resp.status().is_success() {
        return Err(PackError::other(format!(
            "Modrinth API fallback failed with HTTP {}",
            resp.status().as_u16()
        )));
    }
    let value: serde_json::Value = resp
        .json()
        .await
        .map_err(|e| PackError::other(format!("invalid Modrinth API response: {e}")))?;
    let selected = version_file_for(&value, &entry.sha1, &entry.filename).ok_or_else(|| {
        PackError::other(format!(
            "Modrinth version has no file for {}",
            entry.filename
        ))
    })?;
    let remote_url = selected
        .get("url")
        .and_then(serde_json::Value::as_str)
        .ok_or_else(|| PackError::other("Modrinth API response has no file URL"))?;
    let bytes = fetch_artifact(client, remote_url, config.max_file_bytes)
        .await
        .map_err(|e| {
            PackError::other(format!("Modrinth fallback download failed: {}", e.message))
        })?;
    verify_entry_hashes(entry, &bytes)?;
    if let Some(expected) = selected
        .pointer("/hashes/sha1")
        .and_then(serde_json::Value::as_str)
        .filter(|s| !s.is_empty())
    {
        let actual = hex(&Sha1::digest(&bytes));
        if !actual.eq_ignore_ascii_case(expected) {
            return Err(PackError::other(format!(
                "Modrinth API SHA-1 mismatch for {}: expected {expected}, got {actual}",
                entry.filename
            )));
        }
    }
    Ok(bytes)
}

/// CurseForge resolution is API-only: a stored `download_url` is never
/// trusted or fetched. The Core API v1 file endpoint supplies the current
/// download URL, and `downloadUrl: null` (blocked distribution) returns
/// `None` so the caller routes the item to `CurseMissingModsModal`.
async fn fetch_curseforge_resolved(
    client: &reqwest::Client,
    config: &ContentServiceConfig,
    entry: &PackContentEntry,
) -> Result<Option<Vec<u8>>, PackError> {
    let Some(api_key) = config.active_cf_key() else {
        return Ok(None);
    };
    let project_id: u64 = entry.project_id.trim().parse().unwrap_or(0);
    let file_id: u64 = entry
        .file_id
        .or_else(|| entry.version_id.trim().parse::<u64>().ok())
        .unwrap_or(0);
    if project_id == 0 || file_id == 0 {
        return Ok(None);
    }
    let url = format!(
        "{}/mods/{project_id}/files/{file_id}",
        config.curseforge_api_base.trim_end_matches('/')
    );
    let resp = client
        .get(&url)
        .header(
            reqwest::header::USER_AGENT,
            twilight_downloader::user_agent(),
        )
        .header(reqwest::header::ACCEPT, "application/json")
        .header("x-api-key", api_key)
        .send()
        .await
        .map_err(|e| PackError::other(format!("CurseForge API failed: {e}")))?;
    if !resp.status().is_success() {
        return Ok(None);
    }
    let value: serde_json::Value = resp
        .json()
        .await
        .map_err(|e| PackError::other(format!("invalid CurseForge API response: {e}")))?;
    let data = value.get("data").unwrap_or(&value);
    let Some(download_url) = data
        .get("downloadUrl")
        .and_then(serde_json::Value::as_str)
        .map(str::trim)
        .filter(|u| twilight_downloader::validate_download_url(u).is_ok())
    else {
        return Ok(None);
    };
    let bytes = fetch_artifact(client, download_url, config.max_file_bytes)
        .await
        .map_err(|e| PackError::other(format!("CurseForge download failed: {}", e.message)))?;
    verify_entry_hashes(entry, &bytes)?;
    Ok(Some(bytes))
}

async fn write_artifact(dest: &Path, bytes: &[u8]) -> Result<(), PackError> {
    if let Some(parent) = dest.parent() {
        tokio::fs::create_dir_all(parent).await?;
    }
    let tmp = dest.with_extension(format!(
        "twpack-part-{}-{}",
        std::process::id(),
        std::time::SystemTime::now()
            .duration_since(std::time::UNIX_EPOCH)
            .unwrap_or_default()
            .as_nanos()
    ));
    tokio::fs::write(&tmp, bytes).await?;
    if tokio::fs::rename(&tmp, dest).await.is_err() {
        let _ = tokio::fs::remove_file(dest).await;
        if let Err(e) = tokio::fs::rename(&tmp, dest).await {
            let _ = tokio::fs::remove_file(&tmp).await;
            return Err(PackError::Io(e));
        }
    }
    Ok(())
}

/// Resolves downloaded entries from decoded v2 indexes into `dest/minecraft`.
pub async fn resolve_v2_indexes(
    dest: &Path,
    indexes: &[PackContentIndex],
    config: &ContentServiceConfig,
    client: &reqwest::Client,
) -> Result<(Vec<String>, Vec<CurseMissingEntry>), PackError> {
    let mut downloaded = Vec::new();
    let mut curse_missing = Vec::new();
    for index in indexes {
        if !CONTENT_FOLDERS.contains(&index.kind.as_str()) {
            return Err(PackError::UnsafeEntry(index.kind.clone()));
        }
        for entry in &index.entries {
            let mut filename = validate_leaf(&entry.filename)?;
            if entry.was_disabled && !filename.ends_with(".disabled") {
                filename.push_str(".disabled");
            }
            let target = dest.join("minecraft").join(&index.kind).join(&filename);
            let bytes = if index.source.eq_ignore_ascii_case("modrinth") {
                let mut result = Err(ArtifactError {
                    status: None,
                    message: "no CDN URL".to_owned(),
                });
                if !entry.cdn_url.trim().is_empty() {
                    match fetch_artifact(client, entry.cdn_url.trim(), config.max_file_bytes).await
                    {
                        Ok(bytes) => {
                            if let Err(err) = verify_entry_hashes(entry, &bytes) {
                                result = Err(ArtifactError {
                                    status: None,
                                    message: err.to_string(),
                                });
                            } else {
                                result = Ok(bytes);
                            }
                        }
                        Err(err) => result = Err(err),
                    }
                }
                match result {
                    Ok(bytes) => bytes,
                    Err(cdn_err) => {
                        // The CDN may be stale (404/410) or unreachable: fall back to
                        // `GET /v2/version/{version_id}` and re-verify hashes.
                        let _ = cdn_err.status;
                        fetch_modrinth_api_file(client, config, entry).await?
                    }
                }
            } else if index.source.eq_ignore_ascii_case("curseforge") {
                match fetch_curseforge_resolved(client, config, entry).await? {
                    Some(bytes) => bytes,
                    None => {
                        let project_id: u64 = entry.project_id.trim().parse().unwrap_or(0);
                        let file_id: u64 = entry
                            .file_id
                            .or_else(|| entry.version_id.trim().parse::<u64>().ok())
                            .unwrap_or(0);
                        curse_missing.push(CurseMissingEntry {
                            project_id,
                            file_id,
                            required: true,
                            url: format!("https://www.curseforge.com/projects/{project_id}"),
                            name: if entry.name.trim().is_empty() {
                                format!("Mod #{project_id}")
                            } else {
                                entry.name.clone()
                            },
                            download_url: format!(
                                "https://www.curseforge.com/projects/{project_id}/files/{file_id}"
                            ),
                        });
                        continue;
                    }
                }
            } else {
                return Err(PackError::Manifest(format!(
                    "unsupported index source {:?}",
                    index.source
                )));
            };
            write_artifact(&target, &bytes).await?;
            downloaded.push(format!("{}/{}", index.kind, filename));
        }
    }
    Ok((downloaded, curse_missing))
}

/// Path helper exported for tests/UI: `<instance>/minecraft/<kind>/<file>`.
pub fn content_target_path(instance_dir: &Path, kind: &str, filename: &str) -> PathBuf {
    instance_dir.join("minecraft").join(kind).join(filename)
}

/// Full async v2 import: extracts staging/overrides, reads indexes, resolves
/// downloads (CDN first, API fallback) and returns the v2 manifest.
pub async fn import_twpack_v2(
    archive: &Path,
    dest: &Path,
    config: &ContentServiceConfig,
) -> Result<TwpackV2ImportReport, PackError> {
    import_twpack_v2_with_safety(archive, dest, config, None).await
}

/// Same as [`import_twpack_v2`], with an optional safety gate wired to
/// Modgrade by the desktop app. When the root `metadata.json` sets
/// `packwiz_integration: true`, downloads are resolved through
/// `twilight-packwiz` (download URL policy + exact hash check + gate).
pub async fn import_twpack_v2_with_safety(
    archive: &Path,
    dest: &Path,
    config: &ContentServiceConfig,
    safety: Option<&crate::PackwizSafetyGate>,
) -> Result<TwpackV2ImportReport, PackError> {
    let extracted = crate::extract_twpack_v2_for_import(archive, dest)?;
    if extracted.manifest.packwiz_integration {
        let downloaded = resolve_packwiz_embedded(
            dest,
            &extracted.packwiz_files,
            config.max_file_bytes,
            safety,
        )
        .await?;
        return Ok(TwpackV2ImportReport {
            manifest: extracted.manifest,
            downloaded,
            overrides: extracted.overrides,
            curse_missing: Vec::new(),
        });
    }
    let client = twilight_downloader::http_client();
    let (downloaded, curse_missing) =
        resolve_v2_indexes(dest, &extracted.indexes, config, &client).await?;
    Ok(TwpackV2ImportReport {
        manifest: extracted.manifest,
        downloaded,
        overrides: extracted.overrides,
        curse_missing,
    })
}

async fn resolve_packwiz_embedded(
    dest: &Path,
    files: &[(String, Vec<u8>)],
    max_file_bytes: usize,
    safety: Option<&crate::PackwizSafetyGate>,
) -> Result<Vec<String>, PackError> {
    let pack_dir = crate::stage_dir();
    std::fs::create_dir_all(&pack_dir)?;
    let result = (async {
        for (rel, bytes) in files {
            crate::validate_entry_path(rel)?;
            let path = pack_dir.join(rel);
            if let Some(parent) = path.parent() {
                tokio::fs::create_dir_all(parent).await?;
            }
            tokio::fs::write(&path, bytes).await?;
        }
        let source = pack_dir.join("pack.toml").to_string_lossy().into_owned();
        let options = twilight_packwiz::PackwizImportOptions { max_file_bytes };
        let report =
            twilight_packwiz::import_packwiz(&source, &dest.join("minecraft"), &options, safety)
                .await
                .map_err(|e| PackError::Manifest(format!("packwiz import failed: {e}")))?;
        Ok::<Vec<String>, PackError>(report.files.into_iter().map(|f| f.path).collect())
    })
    .await;
    let _ = std::fs::remove_dir_all(&pack_dir);
    result
}

#[cfg(test)]
mod tests {
    use super::*;
    use crate::{PackManifest, TwpackCompressionOptions, export_twpack_v2};
    use std::collections::HashMap;
    use tokio::io::{AsyncReadExt, AsyncWriteExt};

    type Routes = HashMap<String, (u16, Vec<u8>)>;

    fn temp_dir(tag: &str) -> PathBuf {
        static SEQ: std::sync::atomic::AtomicU64 = std::sync::atomic::AtomicU64::new(0);
        let dir = std::env::temp_dir().join(format!(
            "twpack-content-{tag}-{}-{}",
            std::process::id(),
            SEQ.fetch_add(1, std::sync::atomic::Ordering::Relaxed)
        ));
        let _ = std::fs::remove_dir_all(&dir);
        std::fs::create_dir_all(&dir).unwrap();
        dir
    }

    fn json_route(value: serde_json::Value) -> (u16, Vec<u8>) {
        (200, serde_json::to_vec(&value).unwrap())
    }

    fn spawn_on(listener: tokio::net::TcpListener, routes: Routes) {
        tokio::spawn(async move {
            while let Ok((mut sock, _)) = listener.accept().await {
                let routes = routes.clone();
                tokio::spawn(async move {
                    let mut buf = Vec::new();
                    let mut chunk = [0u8; 4096];
                    let header_end;
                    loop {
                        let n = match sock.read(&mut chunk).await {
                            Ok(0) | Err(_) => return,
                            Ok(n) => n,
                        };
                        buf.extend_from_slice(&chunk[..n]);
                        if let Some(pos) = buf.windows(4).position(|w| w == b"\r\n\r\n") {
                            header_end = pos + 4;
                            break;
                        }
                    }
                    let head = String::from_utf8_lossy(&buf[..header_end]).to_string();
                    let mut lines = head.lines();
                    let request_line = lines.next().unwrap_or_default();
                    let mut parts = request_line.split_whitespace();
                    let method = parts.next().unwrap_or_default().to_owned();
                    let target = parts
                        .next()
                        .unwrap_or_default()
                        .split('?')
                        .next()
                        .unwrap_or_default()
                        .to_owned();
                    let mut content_length = 0usize;
                    for line in lines {
                        if let Some((name, value)) = line.split_once(':')
                            && name.trim().eq_ignore_ascii_case("content-length")
                        {
                            content_length = value.trim().parse().unwrap_or(0);
                        }
                    }
                    while buf.len() < header_end + content_length {
                        let n = match sock.read(&mut chunk).await {
                            Ok(0) | Err(_) => break,
                            Ok(n) => n,
                        };
                        buf.extend_from_slice(&chunk[..n]);
                    }
                    let key = format!("{method} {target}");
                    let (status, body) = routes
                        .get(&key)
                        .cloned()
                        .unwrap_or((404, b"not found".to_vec()));
                    let head = format!(
                        "HTTP/1.1 {status} OK\r\nContent-Type: application/json\r\nContent-Length: {}\r\nConnection: close\r\n\r\n",
                        body.len()
                    );
                    let mut full = head.into_bytes();
                    full.extend_from_slice(&body);
                    let _ = sock.write_all(&full).await;
                    let _ = sock.flush().await;
                });
            }
        });
    }

    fn assert_rfc3339_utc(value: &str) {
        assert_eq!(value.len(), 20, "{value}");
        assert!(value.ends_with('Z'), "{value}");
        assert_eq!(&value[4..5], "-");
        assert_eq!(&value[7..8], "-");
        assert_eq!(&value[10..11], "T");
        assert_eq!(&value[13..14], ":");
        assert_eq!(&value[16..17], ":");
    }

    #[tokio::test]
    async fn v2_export_import_falls_back_to_modrinth_api_and_keeps_local_override() {
        const MATCHED: &[u8] = b"modrinth-jar-payload";
        const LOCAL: &[u8] = b"unmatched-local-jar";
        let root = temp_dir("modrinth");
        let instance = root.join("inst");
        std::fs::create_dir_all(instance.join("minecraft/mods")).unwrap();
        std::fs::create_dir_all(instance.join("minecraft/config")).unwrap();
        std::fs::write(instance.join("minecraft/mods/matched.jar"), MATCHED).unwrap();
        std::fs::write(instance.join("minecraft/mods/local.jar"), LOCAL).unwrap();
        std::fs::write(instance.join("minecraft/config/options.txt"), b"fov:0.5").unwrap();

        let sha1 = hex(&Sha1::digest(MATCHED));
        let sha512 = hex(&Sha512::digest(MATCHED));
        let listener = tokio::net::TcpListener::bind("127.0.0.1:0").await.unwrap();
        let addr = listener.local_addr().unwrap();
        let base = format!("http://{addr}");
        let file_json = |url: String| {
            serde_json::json!({
                "filename": "matched.jar",
                "primary": true,
                "size": MATCHED.len(),
                "url": url,
                "hashes": { "sha1": sha1, "sha512": sha512 },
            })
        };
        let mut routes = Routes::new();
        let mut lookup = serde_json::Map::new();
        lookup.insert(
            sha1.clone(),
            serde_json::json!({
                "id": "V1",
                "project_id": "P1",
                "name": "Matched Mod",
                "version_number": "1.0.0",
                "files": [file_json(format!("{base}/cdn/matched.jar"))],
            }),
        );
        routes.insert(
            "POST /v2/version_files".into(),
            json_route(serde_json::Value::Object(lookup)),
        );
        routes.insert(
            "GET /v2/projects".into(),
            json_route(serde_json::json!([{
                "id": "P1",
                "slug": "matched-mod",
                "title": "Matched Mod",
            }])),
        );
        routes.insert(
            "GET /v2/version/V1".into(),
            json_route(serde_json::json!({
                "id": "V1",
                "project_id": "P1",
                "version_number": "1.0.0",
                "files": [file_json(format!("{base}/api/matched.jar"))],
            })),
        );
        // `/cdn/matched.jar` is intentionally absent: it returns HTTP 404 so
        // the importer must use `GET /v2/version/{id}` and re-verify hashes.
        routes.insert("GET /api/matched.jar".into(), (200, MATCHED.to_vec()));
        spawn_on(listener, routes);

        let config = ContentServiceConfig {
            modrinth_api_base: format!("{base}/v2"),
            curseforge_api_base: format!("{base}/v1"),
            modrinth_token: None,
            curseforge_api_key: None,
            curseforge_enabled: true,
            max_file_bytes: 1024 * 1024,
        };
        let client = twilight_downloader::http_client();
        let build = build_content_indexes(&instance, &config, &client)
            .await
            .unwrap();
        assert_eq!(build.modrinth_matched, 1);
        assert_eq!(build.manifests.len(), 1);
        assert_eq!(build.manifests[0].stem, "modrinth-mods");
        assert!(
            build
                .excluded_payload
                .contains(&"minecraft/mods/matched.jar".to_owned())
        );
        assert!(
            !build
                .excluded_payload
                .contains(&"minecraft/mods/local.jar".to_owned())
        );

        let index: PackContentIndex = serde_json::from_slice(&build.manifests[0].json).unwrap();
        assert_eq!(index.source, "modrinth");
        assert_eq!(index.entries.len(), 1);
        let entry = &index.entries[0];
        assert_eq!(entry.project_id, "P1");
        assert_eq!(entry.slug, "matched-mod");
        assert_eq!(entry.version_id, "V1");
        assert_rfc3339_utc(&entry.date_installed);
        assert_rfc3339_utc(&entry.date_modified);

        let dest = root.join("pack.twpack");
        let options = TwpackCompressionOptions::default();
        let manifest = PackManifest::new("Content Pack", "26.3");
        let exported = export_twpack_v2(
            &instance,
            &dest,
            crate::build_v2_manifest(&manifest, &options),
            &build.manifests,
            &build.excluded_payload,
            &options,
        )
        .unwrap();
        assert_eq!(exported.indexes.len(), 1);
        assert!(!exported.packwiz_integration);
        assert!(
            exported.indexes[0].starts_with("modrinth-mods.json"),
            "{:?}",
            exported.indexes
        );

        let out = root.join("out");
        let report = import_twpack_v2(&dest, &out, &config).await.unwrap();
        assert_eq!(report.downloaded, vec!["mods/matched.jar".to_owned()]);
        assert!(report.curse_missing.is_empty());
        assert_eq!(
            std::fs::read(out.join("minecraft/mods/matched.jar")).unwrap(),
            MATCHED
        );
        assert_eq!(
            std::fs::read(out.join("minecraft/mods/local.jar")).unwrap(),
            LOCAL,
            "unmatched local jar travels in overrides"
        );
        assert_eq!(
            std::fs::read(out.join("minecraft/config/options.txt")).unwrap(),
            b"fov:0.5"
        );
        let _ = std::fs::remove_dir_all(&root);
    }

    #[tokio::test]
    async fn curseforge_fallback_resolves_matched_and_reports_blocked() {
        const CF: &[u8] = b"curseforge-mod-bytes";
        const BLOCKED: &[u8] = b"blocked-mod-bytes";
        let root = temp_dir("curseforge");
        let instance = root.join("inst");
        std::fs::create_dir_all(instance.join("minecraft/mods")).unwrap();
        std::fs::write(instance.join("minecraft/mods/cf.jar"), CF).unwrap();
        std::fs::write(instance.join("minecraft/mods/blocked.jar"), BLOCKED).unwrap();

        let sha_cf = hex(&Sha1::digest(CF));
        let md5_cf = hex(&md5::Md5::digest(CF));
        let sha_blocked = hex(&Sha1::digest(BLOCKED));
        let listener = tokio::net::TcpListener::bind("127.0.0.1:0").await.unwrap();
        let addr = listener.local_addr().unwrap();
        let base = format!("http://{addr}");
        let mut routes = Routes::new();
        routes.insert(
            "POST /v2/version_files".into(),
            json_route(serde_json::json!({})),
        );
        routes.insert(
            "POST /v1/fingerprints".into(),
            json_route(serde_json::json!({
                "data": {
                    "exactMatches": [
                        {
                            "file": {
                                "id": 55,
                                "modId": 77,
                                "fileName": "cf.jar",
                                "displayName": "CF Mod",
                                "fileLength": CF.len(),
                                "downloadUrl": format!("{base}/cdn/cf.jar"),
                                "hashes": [
                                    { "algo": 1, "value": sha_cf },
                                    { "algo": 2, "value": md5_cf }
                                ],
                            }
                        },
                        {
                            "file": {
                                "id": 66,
                                "modId": 88,
                                "fileName": "blocked.jar",
                                "displayName": "Blocked Mod",
                                "fileLength": BLOCKED.len(),
                                "downloadUrl": null,
                                "hashes": [{ "algo": 1, "value": sha_blocked }],
                            }
                        }
                    ]
                }
            })),
        );
        // CurseForge is API-only: the Core API resolves the download URL for
        // the available file and reports null for the blocked one. The
        // fingerprint response's `downloadUrl` must never be exported or used.
        routes.insert(
            "GET /v1/mods/77/files/55".into(),
            json_route(serde_json::json!({
                "data": {
                    "id": 55,
                    "modId": 77,
                    "fileName": "cf.jar",
                    "downloadUrl": format!("{base}/cdn/cf.jar")
                }
            })),
        );
        routes.insert(
            "GET /v1/mods/88/files/66".into(),
            json_route(serde_json::json!({
                "data": { "id": 66, "modId": 88, "fileName": "blocked.jar", "downloadUrl": null }
            })),
        );
        routes.insert("GET /cdn/cf.jar".into(), (200, CF.to_vec()));
        spawn_on(listener, routes);

        let config = ContentServiceConfig {
            modrinth_api_base: format!("{base}/v2"),
            curseforge_api_base: format!("{base}/v1"),
            modrinth_token: None,
            curseforge_api_key: Some("test-key".into()),
            curseforge_enabled: true,
            max_file_bytes: 1024 * 1024,
        };
        let client = twilight_downloader::http_client();
        let build = build_content_indexes(&instance, &config, &client)
            .await
            .unwrap();
        assert_eq!(build.curseforge_matched, 2);
        assert_eq!(build.manifests.len(), 1);
        assert_eq!(build.manifests[0].stem, "curseforge-mods");
        // API-only: the stored index carries numeric ids and hashes, never a
        // `download_url` taken from the fingerprint response.
        let index_text = String::from_utf8(build.manifests[0].json.clone()).unwrap();
        assert!(!index_text.contains("download_url"), "{index_text}");
        let cf_index: PackContentIndex = serde_json::from_slice(&build.manifests[0].json).unwrap();
        let cf_entry = cf_index
            .entries
            .iter()
            .find(|entry| entry.filename == "cf.jar")
            .unwrap();
        assert_eq!(cf_entry.project_id, "77");
        assert_eq!(cf_entry.file_id, Some(55));
        assert_eq!(cf_entry.sha1, sha_cf);
        assert_eq!(cf_entry.md5.as_deref(), Some(md5_cf.as_str()));
        assert_eq!(cf_entry.file_size, CF.len() as u64);
        assert!(cf_entry.download_url.is_none());

        let dest = root.join("pack.twpack");
        let options = TwpackCompressionOptions::default();
        let manifest = PackManifest::new("CF Pack", "1.20.1");
        let exported = export_twpack_v2(
            &instance,
            &dest,
            crate::build_v2_manifest(&manifest, &options),
            &build.manifests,
            &build.excluded_payload,
            &options,
        )
        .unwrap();
        assert!(!exported.packwiz_integration);
        let metadata_bytes = crate::read_entry_bytes(&dest, crate::METADATA_JSON)
            .unwrap()
            .unwrap();
        let metadata_text = String::from_utf8(metadata_bytes).unwrap();
        assert!(metadata_text.contains("\"packwiz_integration\": false"));

        let out = root.join("out");
        let report = import_twpack_v2(&dest, &out, &config).await.unwrap();
        assert_eq!(report.downloaded, vec!["mods/cf.jar".to_owned()]);
        assert_eq!(
            std::fs::read(out.join("minecraft/mods/cf.jar")).unwrap(),
            CF
        );
        assert_eq!(report.curse_missing.len(), 1);
        let missing = &report.curse_missing[0];
        assert_eq!(missing.project_id, 88);
        assert_eq!(missing.file_id, 66);
        assert_eq!(missing.name, "Blocked Mod");
        assert!(missing.download_url.contains("88"));
        assert!(!out.join("minecraft/mods/blocked.jar").exists());
        let _ = std::fs::remove_dir_all(&root);
    }

    #[tokio::test]
    async fn packwiz_integration_round_trip_downloads_through_packwiz() {
        const MATCHED: &[u8] = b"packwiz-mod-payload";
        let root = temp_dir("packwiz");
        let instance = root.join("inst");
        std::fs::create_dir_all(instance.join("minecraft/mods")).unwrap();
        std::fs::write(instance.join("minecraft/mods/pw.jar"), MATCHED).unwrap();

        let sha1 = hex(&Sha1::digest(MATCHED));
        let sha512 = hex(&Sha512::digest(MATCHED));
        let listener = tokio::net::TcpListener::bind("127.0.0.1:0").await.unwrap();
        let addr = listener.local_addr().unwrap();
        let base = format!("http://{addr}");
        let mut routes = Routes::new();
        let mut lookup = serde_json::Map::new();
        lookup.insert(
            sha1.clone(),
            serde_json::json!({
                "id": "V9",
                "project_id": "P9",
                "name": "Packwiz Mod",
                "version_number": "2.0.0",
                "files": [{
                    "filename": "pw.jar",
                    "primary": true,
                    "size": MATCHED.len(),
                    "url": format!("{base}/cdn/pw.jar"),
                    "hashes": { "sha1": sha1, "sha512": sha512 },
                }],
            }),
        );
        routes.insert(
            "POST /v2/version_files".into(),
            json_route(serde_json::Value::Object(lookup)),
        );
        routes.insert(
            "GET /v2/projects".into(),
            json_route(serde_json::json!([{
                "id": "P9",
                "slug": "packwiz-mod",
                "title": "Packwiz Mod",
            }])),
        );
        routes.insert("GET /cdn/pw.jar".into(), (200, MATCHED.to_vec()));
        spawn_on(listener, routes);

        let config = ContentServiceConfig {
            modrinth_api_base: format!("{base}/v2"),
            curseforge_api_base: format!("{base}/v1"),
            modrinth_token: None,
            curseforge_api_key: None,
            curseforge_enabled: true,
            max_file_bytes: 1024 * 1024,
        };
        let client = twilight_downloader::http_client();
        let build = build_content_indexes(&instance, &config, &client)
            .await
            .unwrap();
        assert_eq!(build.modrinth_matched, 1);

        let dest = root.join("packwiz.twpack");
        let options = TwpackCompressionOptions::default();
        let manifest = PackManifest::new("Packwiz Pack", "1.21.1");
        let mut v2 = crate::build_v2_manifest(&manifest, &options);
        v2.loader = "fabric".into();
        v2.loader_version = "0.16.9".into();
        v2.packwiz_integration = true;
        let exported = export_twpack_v2(
            &instance,
            &dest,
            v2,
            &build.manifests,
            &build.excluded_payload,
            &options,
        )
        .unwrap();
        assert!(exported.packwiz_integration);
        for entry in ["pack.toml", "index.toml"] {
            assert!(
                crate::read_entry_bytes(&dest, entry).unwrap().is_some(),
                "missing {entry}"
            );
        }
        let extracted = root.join("extracted");
        let parsed = crate::extract_twpack_v2_for_import(&dest, &extracted).unwrap();
        assert!(
            parsed
                .packwiz_files
                .iter()
                .any(|(rel, _)| rel == "pack.toml")
        );
        assert!(
            parsed
                .packwiz_files
                .iter()
                .any(|(rel, _)| rel == "index.toml")
        );
        assert!(
            parsed
                .packwiz_files
                .iter()
                .any(|(rel, _)| rel.starts_with("mods/") && rel.ends_with(".pw.toml"))
        );

        let out = root.join("out");
        let report = import_twpack_v2(&dest, &out, &config).await.unwrap();
        assert_eq!(report.downloaded, vec!["mods/pw.jar".to_owned()]);
        assert!(report.curse_missing.is_empty());
        assert_eq!(
            std::fs::read(out.join("minecraft/mods/pw.jar")).unwrap(),
            MATCHED
        );

        // A Modgrade-style safety gate blocks the download before writing.
        let blocked_out = root.join("blocked");
        let gate = |candidate: &crate::PackwizSafetyCandidate| -> Result<(), String> {
            if candidate.filename == "pw.jar" {
                Err("Modgrade blocked this file".to_owned())
            } else {
                Ok(())
            }
        };
        let err = crate::import_twpack_v2_with_safety(&dest, &blocked_out, &config, Some(&gate))
            .await
            .unwrap_err();
        assert!(err.to_string().contains("Modgrade"), "{err}");
        assert!(!blocked_out.join("minecraft/mods/pw.jar").exists());
        let _ = std::fs::remove_dir_all(&root);
    }
}
