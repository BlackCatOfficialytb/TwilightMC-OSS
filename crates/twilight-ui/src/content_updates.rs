//! Batch content update checker and atomic applier for instance `mods/`,
//! `resourcepacks/`, and `shaderpacks/`.
//!
//! Lookup pipeline:
//! 1. Scan installed archives on disk (`.jar` / `.litemod` for mods, `.zip` for
//!    resource/shader packs, plus `.disabled` twins) and compute SHA-1 hashes.
//! 2. Batch lookup on Modrinth (`POST /v2/version_files` + `POST /v2/version_files/update`)
//!    using exact `mc_version`, strict loader candidates (`quilt` -> `quilt`+`fabric`,
//!    `liteloader` -> `liteloader` + `.litemod` only, `Vanilla`/`Horizon` skip mods,
//!    and `resourcepacks`/`shaderpacks` omit mod-loader pins completely).
//! 3. Fallback to CurseForge for unmatched files only when CurseForge is enabled
//!    and an API key is configured; otherwise gracefully skip without errors.
//! 4. Enrich candidates with Modgrade offline `malware.json` verdicts and block
//!    `ConfirmedMalware` before any download begins.
//! 5. On apply, stream into a staging `.part` file with `url_policy` + redirect
//!    revalidation, verify `expected_size` and `expected_sha1` before touching the
//!    old file, swap atomically (using `twilight_cas::unlink_or_remove_async` so
//!    CAS-linked blobs are never mutated in place), preserve `.disabled` state,
//!    update SHA-1-bound `twilight-mods.json` provenance, and trigger
//!    `maybe_auto_deduplicate`.

use std::collections::{HashMap, HashSet};
use std::path::{Path, PathBuf};
use std::sync::atomic::{AtomicU64, Ordering};

use serde::{Deserialize, Serialize};
use sha1::{Digest, Sha1};
use tauri::AppHandle;
use tokio::io::AsyncWriteExt;

use crate::accounts::{load_settings, settings_path};
use crate::curseforge::{curseforge_error_message, curseforge_settings, entry_sha1, loader_id};
use crate::devmode::redact_secret;
use crate::instances::{
    InstanceMeta, assert_strictly_under_root, instance_game_dir, instances_root, read_launch_meta,
    validate_instance_id,
};
use crate::malware_detector::{
    FileSource, SecurityStatus, direct_check, evaluate_modrinth_project, parse_provenance_value,
    sha1_file_cached,
};
use crate::modgrade::{self, MODGRADE_DOCS_URL, MalwareFeed};
use crate::modpack::CF_API_BASE;
use crate::modrinth::{
    API_BASE as MODRINTH_API_BASE, client_ua, is_compatible, is_liteloader, loader_candidates,
    pick_primary_file, validate_leaf_filename, version_matches,
};
use crate::mods::{
    cas_dedupe_dest, cas_root_if_enabled, validate_mod_filename, validate_pack_filename,
};
use crate::net::{MAX_ATTEMPTS, retry_request};
use crate::provenance::{public_mods, record_public_mod, remove_public_mod};

const MAX_MODRINTH_BATCH: usize = 100;
const MAX_REDIRECTS: usize = 10;
const MAX_UPDATE_BYTES: u64 = 512 * 1024 * 1024;

static STAGE_SEQ: AtomicU64 = AtomicU64::new(0);

/// Source platform for a proposed or applied content update.
#[derive(Debug, Clone, Copy, PartialEq, Eq, Serialize, Deserialize, Default)]
#[serde(rename_all = "snake_case")]
pub enum UpdateProvider {
    #[default]
    Modrinth,
    CurseForge,
}

impl UpdateProvider {
    fn as_str(self) -> &'static str {
        match self {
            Self::Modrinth => "modrinth",
            Self::CurseForge => "curseforge",
        }
    }

    fn file_source(self) -> FileSource {
        match self {
            Self::Modrinth => FileSource::Modrinth,
            Self::CurseForge => FileSource::CurseForge,
        }
    }

    fn cdn_domain(self) -> &'static str {
        match self {
            Self::Modrinth => "modrinth.com",
            Self::CurseForge => "forgecdn.net",
        }
    }
}

/// One proposed content update ready for user review and atomic application.
#[derive(Debug, Clone, Serialize, Deserialize)]
pub struct ContentUpdateItem {
    /// Exact filename currently on disk (including `.disabled` if disabled).
    pub old_filename: String,
    /// SHA-1 of the currently installed file so UI badges stay bound to `(filename, sha1)`.
    #[serde(default)]
    pub old_sha1: String,
    /// Proposed new leaf filename (carrying `.disabled` iff the old file was disabled).
    pub new_filename: String,
    /// Human-readable display title.
    pub display_name: String,
    /// Upstream Modrinth or CurseForge project ID when known.
    pub project_id: Option<String>,
    /// Source provider (`modrinth` or `curseforge`).
    pub provider: UpdateProvider,
    /// Currently installed version string, if known.
    pub current_version: Option<String>,
    /// Target updated version string, if known.
    pub new_version: Option<String>,
    /// Upstream version/file ID for deduplication.
    #[serde(default)]
    pub version_id: Option<String>,
    /// Release channel (`release`, `beta`, `alpha`, `rc`, `unknown`).
    #[serde(default)]
    pub version_type: String,
    /// Download URL for the new primary archive.
    pub download_url: String,
    /// Expected lowercase 40-hex SHA-1 of the new archive.
    pub expected_sha1: String,
    /// Optional expected file size in bytes.
    pub expected_size: Option<u64>,
    /// True when the installed file carried a `.disabled` suffix.
    pub was_disabled: bool,
    /// Security verdict (reuse of `malware_detector::SecurityStatus`).
    pub security: SecurityStatus,
    /// Clickable Modgrade attribution/report URL.
    #[serde(default = "default_modgrade_url")]
    pub modgrade_url: String,
    /// True when verified on Modrinth and absent from the Modgrade malware feed.
    #[serde(default)]
    pub modrinth_verified: bool,
    /// Optional first-line changelog summary.
    #[serde(default)]
    pub changelog_summary: Option<String>,
}

fn default_modgrade_url() -> String {
    MODGRADE_DOCS_URL.to_owned()
}

/// Summary of checking one folder (`mods`, `resourcepacks`, `shaderpacks`).
#[derive(Debug, Clone, Serialize, Deserialize, Default)]
pub struct ContentUpdateCheckResult {
    pub folder: String,
    pub mc_version: String,
    pub loader: String,
    pub managed_modpack: bool,
    pub managed_modpack_kind: Option<String>,
    pub updates: Vec<ContentUpdateItem>,
    pub up_to_date_count: usize,
    pub unmatched_local_count: usize,
    pub skipped_no_cf_key_count: usize,
    pub errors: Vec<String>,
}

/// Per-item outcome returned from applying a batch of updates.
#[derive(Debug, Clone, Serialize, Deserialize, PartialEq, Eq)]
#[serde(tag = "status", rename_all = "snake_case")]
pub enum ContentUpdateApplyResult {
    Updated {
        old_filename: String,
        new_filename: String,
        display_name: String,
        new_sha1: String,
    },
    Failed {
        old_filename: String,
        display_name: String,
        error: String,
    },
    BlockedMalware {
        old_filename: String,
        display_name: String,
        reason: String,
        modgrade_url: String,
    },
}

/// CurseForge lookup configuration resolved from Settings.
#[derive(Debug, Clone, Default)]
pub struct CurseForgeConfig {
    pub enabled: bool,
    pub api_key: Option<String>,
}

impl CurseForgeConfig {
    fn active_key(&self) -> Option<&str> {
        if !self.enabled {
            return None;
        }
        self.api_key
            .as_deref()
            .map(str::trim)
            .filter(|k| !k.is_empty())
    }
}

/// Overrideable API base URLs so unit tests run hermetically on loopback.
#[derive(Debug, Clone, Copy)]
pub(crate) struct UpdateEndpoints<'a> {
    pub modrinth_api_base: &'a str,
    pub curseforge_api_base: &'a str,
}

impl Default for UpdateEndpoints<'static> {
    fn default() -> Self {
        Self {
            modrinth_api_base: MODRINTH_API_BASE,
            curseforge_api_base: CF_API_BASE,
        }
    }
}

#[derive(Debug, Clone)]
struct InstalledArchive {
    filename: String,
    path: PathBuf,
    sha1: String,
    was_disabled: bool,
    display_name: String,
    current_version: Option<String>,
    prov_source: Option<FileSource>,
    prov_project_id: Option<String>,
}

#[derive(Debug, Clone)]
struct ModrinthCurrentFile {
    project_id: String,
    version_id: Option<String>,
    version_number: Option<String>,
}

/// Progress tuple reported while streaming updates.
#[derive(Debug, Clone)]
pub(crate) struct ApplyProgress {
    pub completed_files: u64,
    pub total_files: u64,
    pub downloaded_bytes: u64,
    pub total_bytes: Option<u64>,
}

fn validate_folder(folder: &str) -> Result<&'static str, String> {
    match folder.trim() {
        "mods" => Ok("mods"),
        "resourcepacks" => Ok("resourcepacks"),
        "shaderpacks" => Ok("shaderpacks"),
        other => Err(format!("invalid content folder: {other:?}")),
    }
}

fn is_vanilla_or_horizon(loader: &str) -> bool {
    let tag = loader.trim().to_ascii_lowercase();
    tag.is_empty() || matches!(tag.as_str(), "vanilla" | "horizon" | "horizon-rust")
}

fn has_disabled_suffix(filename: &str) -> bool {
    filename.to_ascii_lowercase().ends_with(".disabled")
}

fn strip_disabled_suffix(filename: &str) -> &str {
    if has_disabled_suffix(filename) {
        &filename[..filename.len() - ".disabled".len()]
    } else {
        filename
    }
}

fn apply_disabled_suffix(filename: &str, was_disabled: bool) -> String {
    let base = strip_disabled_suffix(filename);
    if was_disabled {
        format!("{base}.disabled")
    } else {
        base.to_owned()
    }
}

fn validate_content_filename(folder: &str, loader: &str, filename: &str) -> Result<(), String> {
    validate_leaf_filename(filename)?;
    let base = strip_disabled_suffix(filename);
    match folder {
        "mods" => {
            validate_mod_filename(filename)?;
            if is_liteloader(loader) && !base.to_ascii_lowercase().ends_with(".litemod") {
                return Err("LiteLoader mod updates must be .litemod archives".to_owned());
            }
            if !base.to_ascii_lowercase().ends_with(".jar")
                && !base.to_ascii_lowercase().ends_with(".litemod")
            {
                return Err("mods must be .jar or .litemod archives".to_owned());
            }
            Ok(())
        }
        "resourcepacks" | "shaderpacks" => validate_pack_filename(base),
        other => Err(format!("invalid content folder: {other:?}")),
    }
}

fn valid_sha1_hex(value: &str) -> bool {
    let value = value.trim();
    value.len() == 40 && value.bytes().all(|b| b.is_ascii_hexdigit())
}

fn validate_provider_download_url(
    raw: &str,
    provider: UpdateProvider,
) -> Result<reqwest::Url, String> {
    let parsed = twilight_downloader::validate_download_url(raw)?;
    let host = parsed.host_str().unwrap_or_default();
    if !twilight_downloader::is_loopback_host(host)
        && !twilight_downloader::host_is_domain_or_subdomain(host, provider.cdn_domain())
    {
        return Err(format!(
            "download URL host {host:?} is not allowed for {}",
            provider.as_str()
        ));
    }
    Ok(parsed)
}

fn resolve_folder_dir(instances_root: &Path, instance_id: &str, folder: &str) -> PathBuf {
    let game_dir = instance_game_dir(instances_root, instance_id);
    let candidate = game_dir.join(folder);
    if candidate.is_dir() {
        return candidate;
    }
    let bare = instances_root.join(instance_id).join(folder);
    if bare.is_dir() {
        return bare;
    }
    candidate
}

fn detect_managed_modpack(instance_dir: &Path, instance_id: &str) -> Option<String> {
    if instance_id.to_ascii_lowercase().starts_with("oneclient-") {
        return Some("OneClient".to_owned());
    }
    if instance_dir.join("modrinth.index.json").is_file()
        || instance_dir
            .join("minecraft")
            .join("modrinth.index.json")
            .is_file()
    {
        return Some(".mrpack".to_owned());
    }
    if instance_dir.join("manifest.json").is_file() {
        return Some("CurseForge modpack".to_owned());
    }
    None
}

fn clean_display_name(filename: &str) -> String {
    let base = strip_disabled_suffix(filename);
    let stem = base
        .rsplit_once('.')
        .map(|(s, _)| s)
        .unwrap_or(base)
        .replace(['_', '-'], " ");
    let trimmed = stem.trim();
    if trimmed.is_empty() {
        base.to_owned()
    } else {
        trimmed.to_owned()
    }
}

fn first_line(text: Option<&str>) -> Option<String> {
    let line = text?.lines().map(str::trim).find(|l| !l.is_empty())?;
    let truncated: String = line.chars().take(180).collect();
    Some(truncated)
}

fn normalize_version_type(raw: Option<&str>) -> String {
    match raw.unwrap_or("").trim().to_ascii_lowercase().as_str() {
        "release" => "release",
        "beta" => "beta",
        "alpha" => "alpha",
        "rc" => "rc",
        _ => "unknown",
    }
    .to_owned()
}

fn cf_release_type_name(code: Option<u64>) -> String {
    match code {
        Some(1) => "release",
        Some(2) => "beta",
        Some(3) => "alpha",
        _ => "unknown",
    }
    .to_owned()
}

fn murmur2_curseforge(bytes: &[u8]) -> u32 {
    const M: u32 = 0x5bd1_e995;
    const R: u32 = 24;
    let filtered: Vec<u8> = bytes
        .iter()
        .copied()
        .filter(|b| !matches!(b, 9 | 10 | 13 | 32))
        .collect();
    let len = filtered.len() as u32;
    let mut h: u32 = 1 ^ len;
    let (chunks, rem) = filtered.as_chunks::<4>();
    for chunk in chunks {
        let mut k = u32::from_le_bytes(*chunk);
        k = k.wrapping_mul(M);
        k ^= k >> R;
        k = k.wrapping_mul(M);
        h = h.wrapping_mul(M);
        h ^= k;
    }
    if rem.len() >= 3 {
        h ^= u32::from(rem[2]) << 16;
    }
    if rem.len() >= 2 {
        h ^= u32::from(rem[1]) << 8;
    }
    if !rem.is_empty() {
        h ^= u32::from(rem[0]);
        h = h.wrapping_mul(M);
    }
    h ^= h >> 13;
    h = h.wrapping_mul(M);
    h ^= h >> 15;
    h
}

fn scan_installed_archives(
    instance_dir: &Path,
    folder_dir: &Path,
    folder: &str,
    errors: &mut Vec<String>,
) -> Vec<InstalledArchive> {
    let Ok(read) = std::fs::read_dir(folder_dir) else {
        return Vec::new();
    };
    let prov_map = public_mods(instance_dir);
    let mut archives = Vec::new();
    for entry in read.flatten() {
        let path = entry.path();
        if !path.is_file() {
            continue;
        }
        let filename = entry.file_name().to_string_lossy().into_owned();
        if validate_leaf_filename(&filename).is_err() {
            continue;
        }
        let lower = filename.to_ascii_lowercase();
        let supported = match folder {
            "mods" => {
                lower.ends_with(".jar")
                    || lower.ends_with(".litemod")
                    || lower.ends_with(".jar.disabled")
                    || lower.ends_with(".litemod.disabled")
            }
            "resourcepacks" | "shaderpacks" => {
                lower.ends_with(".zip") || lower.ends_with(".zip.disabled")
            }
            _ => false,
        };
        if !supported {
            continue;
        }
        let Some(sha1) = sha1_file_cached(&path) else {
            errors.push(format!("Could not read {filename} to compute SHA-1"));
            continue;
        };
        let was_disabled = has_disabled_suffix(&filename);
        let lower_base = strip_disabled_suffix(&filename).to_ascii_lowercase();
        let (prov_source, prov_project_id) = prov_map
            .get(&lower)
            .or_else(|| prov_map.get(&lower_base))
            .and_then(|raw| {
                let (src, pid, bound_sha1) = parse_provenance_value(raw);
                let bound = bound_sha1
                    .as_deref()
                    .is_some_and(|b| b.eq_ignore_ascii_case(&sha1));
                bound.then_some((Some(src), pid))
            })
            .unwrap_or((None, None));
        let (display_name, current_version) = if folder == "mods" {
            let meta = std::fs::read(&path)
                .map(|bytes| twilight_modrinth::extract_mod_metadata(&bytes))
                .unwrap_or_default();
            let name = meta
                .name
                .map(|s| s.trim().to_owned())
                .filter(|s| !s.is_empty())
                .unwrap_or_else(|| clean_display_name(&filename));
            let ver = meta
                .version
                .map(|s| s.trim().to_owned())
                .filter(|s| !s.is_empty());
            (name, ver)
        } else {
            (clean_display_name(&filename), None)
        };
        archives.push(InstalledArchive {
            filename,
            path,
            sha1: sha1.to_ascii_lowercase(),
            was_disabled,
            display_name,
            current_version,
            prov_source,
            prov_project_id,
        });
    }
    archives.sort_by(|a, b| {
        a.filename
            .to_ascii_lowercase()
            .cmp(&b.filename.to_ascii_lowercase())
    });
    archives
}

async fn post_json_retry(
    client: &reqwest::Client,
    url: &str,
    body: &serde_json::Value,
    api_key: Option<&str>,
) -> Result<reqwest::Response, String> {
    let url = url.to_owned();
    let payload = body.clone();
    let key = api_key.map(str::to_owned);
    retry_request(MAX_ATTEMPTS, || {
        let client = client.clone();
        let url = url.clone();
        let payload = payload.clone();
        let key = key.clone();
        async move {
            let mut req = client
                .post(&url)
                .header(reqwest::header::USER_AGENT, client_ua())
                .header(reqwest::header::ACCEPT, "application/json")
                .json(&payload);
            if let Some(k) = key.as_deref() {
                req = req.header("x-api-key", k);
            }
            req.send().await.map_err(|e| {
                if let Some(k) = key.as_deref() {
                    redact_secret(&e.to_string(), k)
                } else {
                    e.to_string()
                }
            })
        }
    })
    .await
}

fn string_vec_field(entry: &serde_json::Value, key: &str) -> Vec<String> {
    entry
        .get(key)
        .and_then(serde_json::Value::as_array)
        .map(|items| {
            items
                .iter()
                .filter_map(serde_json::Value::as_str)
                .map(|s| s.trim().to_owned())
                .filter(|s| !s.is_empty())
                .collect()
        })
        .unwrap_or_default()
}

fn pick_update_file(
    entry: &serde_json::Value,
    folder: &str,
    loader: &str,
) -> Option<(String, String, Option<String>, u64)> {
    match folder {
        "mods" if is_liteloader(loader) => pick_primary_file(entry, &[".litemod"]),
        "mods" => pick_primary_file(entry, &[".jar"]),
        _ => pick_primary_file(entry, &[".zip"]),
    }
}

async fn fetch_modrinth_project_titles(
    client: &reqwest::Client,
    api_base: &str,
    project_ids: &[String],
) -> HashMap<String, String> {
    let mut titles = HashMap::new();
    let mut unique: Vec<String> = Vec::new();
    let mut seen = HashSet::new();
    for id in project_ids {
        if !id.is_empty() && seen.insert(id.clone()) {
            unique.push(id.clone());
        }
    }
    for chunk in unique.chunks(MAX_MODRINTH_BATCH) {
        let Ok(ids_json) = serde_json::to_string(chunk) else {
            continue;
        };
        let Ok(url) = reqwest::Url::parse_with_params(
            &format!("{}/projects", api_base.trim_end_matches('/')),
            &[("ids", ids_json)],
        ) else {
            continue;
        };
        let Ok(resp) = client
            .get(url)
            .header(reqwest::header::USER_AGENT, client_ua())
            .header(reqwest::header::ACCEPT, "application/json")
            .send()
            .await
        else {
            continue;
        };
        if !resp.status().is_success() {
            continue;
        }
        let Ok(serde_json::Value::Array(items)) = resp.json::<serde_json::Value>().await else {
            continue;
        };
        for item in items {
            if let (Some(id), Some(title)) = (
                item.get("id").and_then(serde_json::Value::as_str),
                item.get("title").and_then(serde_json::Value::as_str),
            ) {
                let title = title.trim();
                if !title.is_empty() {
                    titles.insert(id.to_owned(), title.to_owned());
                }
            }
        }
    }
    titles
}

#[allow(clippy::too_many_arguments)]
async fn check_modrinth_updates(
    client: &reqwest::Client,
    api_base: &str,
    folder: &str,
    mc_version: &str,
    loader: &str,
    archives: &[InstalledArchive],
    feed: &MalwareFeed,
    errors: &mut Vec<String>,
) -> (Vec<ContentUpdateItem>, HashSet<String>, usize) {
    let mut updates = Vec::new();
    let mut matched_hashes = HashSet::new();
    let mut up_to_date = 0usize;

    let mut unique_hashes: Vec<String> = Vec::new();
    let mut seen_hashes = HashSet::new();
    for arch in archives {
        if valid_sha1_hex(&arch.sha1) && seen_hashes.insert(arch.sha1.clone()) {
            unique_hashes.push(arch.sha1.clone());
        }
    }
    if unique_hashes.is_empty() {
        return (updates, matched_hashes, up_to_date);
    }

    let api_base = api_base.trim_end_matches('/');
    let mut current_map: HashMap<String, ModrinthCurrentFile> = HashMap::new();
    let mut latest_map: HashMap<String, serde_json::Value> = HashMap::new();

    // 1. Lookup current version metadata via POST /v2/version_files
    for chunk in unique_hashes.chunks(MAX_MODRINTH_BATCH) {
        let body = serde_json::json!({
            "hashes": chunk,
            "algorithm": "sha1",
        });
        match post_json_retry(client, &format!("{api_base}/version_files"), &body, None).await {
            Ok(resp) if resp.status().is_success() => {
                if let Ok(serde_json::Value::Object(map)) = resp.json::<serde_json::Value>().await {
                    for (hash, entry) in map {
                        let hash = hash.to_ascii_lowercase();
                        matched_hashes.insert(hash.clone());
                        let project_id = entry
                            .get("project_id")
                            .and_then(serde_json::Value::as_str)
                            .unwrap_or_default()
                            .to_owned();
                        let version_id = entry
                            .get("id")
                            .and_then(serde_json::Value::as_str)
                            .map(str::to_owned);
                        let version_number = entry
                            .get("version_number")
                            .or_else(|| entry.get("name"))
                            .and_then(serde_json::Value::as_str)
                            .map(str::trim)
                            .filter(|s| !s.is_empty())
                            .map(str::to_owned);
                        current_map.insert(
                            hash,
                            ModrinthCurrentFile {
                                project_id,
                                version_id,
                                version_number,
                            },
                        );
                    }
                } else {
                    errors.push("Modrinth /v2/version_files returned invalid JSON".to_owned());
                }
            }
            Ok(resp) => {
                errors.push(format!(
                    "Modrinth /v2/version_files failed (HTTP {})",
                    resp.status().as_u16()
                ));
            }
            Err(err) => {
                errors.push(format!("Modrinth /v2/version_files failed: {err}"));
            }
        }
    }

    // 2. Query latest compatible updates via POST /v2/version_files/update
    let update_hashes: Vec<String> = if current_map.is_empty() {
        Vec::new()
    } else {
        unique_hashes
            .iter()
            .filter(|h| current_map.contains_key(*h))
            .cloned()
            .collect()
    };

    for chunk in update_hashes.chunks(MAX_MODRINTH_BATCH) {
        let mut body = serde_json::Map::new();
        body.insert("hashes".to_owned(), serde_json::json!(chunk));
        body.insert("algorithm".to_owned(), serde_json::json!("sha1"));
        if folder == "mods" {
            let loaders: Vec<String> = loader_candidates(loader)
                .into_iter()
                .filter(|t| !t.is_empty())
                .collect();
            if !loaders.is_empty() {
                body.insert("loaders".to_owned(), serde_json::json!(loaders));
            }
        }
        if !mc_version.trim().is_empty() {
            body.insert(
                "game_versions".to_owned(),
                serde_json::json!([mc_version.trim()]),
            );
        }
        let payload = serde_json::Value::Object(body);
        match post_json_retry(
            client,
            &format!("{api_base}/version_files/update"),
            &payload,
            None,
        )
        .await
        {
            Ok(resp) if resp.status().is_success() => {
                if let Ok(serde_json::Value::Object(map)) = resp.json::<serde_json::Value>().await {
                    for (hash, entry) in map {
                        latest_map.insert(hash.to_ascii_lowercase(), entry);
                    }
                } else {
                    errors
                        .push("Modrinth /v2/version_files/update returned invalid JSON".to_owned());
                }
            }
            Ok(resp) => {
                errors.push(format!(
                    "Modrinth /v2/version_files/update failed (HTTP {})",
                    resp.status().as_u16()
                ));
            }
            Err(err) => {
                errors.push(format!("Modrinth /v2/version_files/update failed: {err}"));
            }
        }
    }

    let project_ids: Vec<String> = current_map
        .values()
        .map(|c| c.project_id.clone())
        .filter(|id| !id.is_empty())
        .collect();
    let titles = fetch_modrinth_project_titles(client, api_base, &project_ids).await;

    for arch in archives {
        let Some(current) = current_map.get(&arch.sha1) else {
            continue;
        };
        let Some(latest) = latest_map.get(&arch.sha1) else {
            // Matched on Modrinth, but no newer compatible build returned for this MC version/loader.
            up_to_date += 1;
            continue;
        };
        let game_versions = string_vec_field(latest, "game_versions");
        let loaders = string_vec_field(latest, "loaders");
        let compat_ok = if folder == "mods" {
            is_compatible(mc_version, loader, &game_versions, &loaders)
        } else {
            version_matches(mc_version, &game_versions)
        };
        if !compat_ok {
            up_to_date += 1;
            continue;
        }
        let Some((url, raw_filename, Some(new_sha1), size)) =
            pick_update_file(latest, folder, loader)
        else {
            up_to_date += 1;
            continue;
        };
        let new_sha1 = new_sha1.trim().to_ascii_lowercase();
        let new_version_id = latest
            .get("id")
            .and_then(serde_json::Value::as_str)
            .map(str::to_owned);
        if new_sha1 == arch.sha1
            || (new_version_id.is_some() && new_version_id == current.version_id)
        {
            up_to_date += 1;
            continue;
        }
        if !valid_sha1_hex(&new_sha1) {
            errors.push(format!(
                "Modrinth update for {} has invalid SHA-1",
                arch.filename
            ));
            continue;
        }
        let new_filename = apply_disabled_suffix(&raw_filename, arch.was_disabled);
        if let Err(err) = validate_content_filename(folder, loader, &new_filename) {
            errors.push(format!(
                "Modrinth update for {} rejected filename {new_filename:?}: {err}",
                arch.filename
            ));
            continue;
        }
        if let Err(err) = validate_provider_download_url(&url, UpdateProvider::Modrinth) {
            errors.push(format!(
                "Modrinth update for {} rejected URL: {err}",
                arch.filename
            ));
            continue;
        }
        let project_id = latest
            .get("project_id")
            .and_then(serde_json::Value::as_str)
            .map(str::to_owned)
            .filter(|s| !s.is_empty())
            .unwrap_or_else(|| current.project_id.clone());
        let (security, modrinth_verified, _reason, modgrade_url) =
            evaluate_modrinth_project(feed, &project_id, Some(&new_sha1));
        let display_name = titles
            .get(&project_id)
            .cloned()
            .unwrap_or_else(|| arch.display_name.clone());
        let new_version = latest
            .get("version_number")
            .or_else(|| latest.get("name"))
            .and_then(serde_json::Value::as_str)
            .map(str::trim)
            .filter(|s| !s.is_empty())
            .map(str::to_owned);
        let version_type = normalize_version_type(
            latest
                .get("version_type")
                .and_then(serde_json::Value::as_str),
        );
        let changelog_summary =
            first_line(latest.get("changelog").and_then(serde_json::Value::as_str));

        updates.push(ContentUpdateItem {
            old_filename: arch.filename.clone(),
            old_sha1: arch.sha1.clone(),
            new_filename,
            display_name,
            project_id: (!project_id.is_empty()).then_some(project_id),
            provider: UpdateProvider::Modrinth,
            current_version: current
                .version_number
                .clone()
                .or_else(|| arch.current_version.clone()),
            new_version,
            version_id: new_version_id,
            version_type,
            download_url: url,
            expected_sha1: new_sha1,
            expected_size: (size > 0).then_some(size),
            was_disabled: arch.was_disabled,
            security,
            modgrade_url,
            modrinth_verified,
            changelog_summary,
        });
    }

    (updates, matched_hashes, up_to_date)
}

async fn cf_get_json_no_redirect(
    client: &reqwest::Client,
    url: &str,
    api_key: &str,
) -> Result<serde_json::Value, String> {
    // The client uses `redirect::Policy::none()`: `x-api-key` is only ever sent
    // to the exact CurseForge URL, never forwarded across a redirect hop.
    let resp = client
        .get(url)
        .header("x-api-key", api_key)
        .header(reqwest::header::ACCEPT, "application/json")
        .header(reqwest::header::USER_AGENT, client_ua())
        .send()
        .await
        .map_err(|e| redact_secret(&e.to_string(), api_key))?;
    let status = resp.status();
    let body = resp
        .text()
        .await
        .map_err(|e| redact_secret(&e.to_string(), api_key))?;
    if !status.is_success() {
        return Err(redact_secret(
            &curseforge_error_message(status, &body),
            api_key,
        ));
    }
    serde_json::from_str(&body).map_err(|e| redact_secret(&e.to_string(), api_key))
}

fn cf_loader_matches(loader: &str, game_versions: &[String]) -> bool {
    let tag = loader.trim().to_ascii_lowercase();
    if tag.is_empty() {
        return true;
    }
    let has = |needle: &str| game_versions.iter().any(|v| v.eq_ignore_ascii_case(needle));
    match tag.as_str() {
        "quilt" => has("quilt") || has("fabric"),
        "legacyfabric" | "legacy-fabric" => {
            has("legacy fabric") || has("legacyfabric") || has("fabric")
        }
        "ornithe" | "ornithemc" => has("ornithe") || has("fabric"),
        "neoforge" => has("neoforge"),
        "forge" => has("forge"),
        "fabric" => has("fabric"),
        "liteloader" => has("liteloader"),
        other => has(other),
    }
}

fn pick_best_curseforge_file(
    files: &[serde_json::Value],
    folder: &str,
    mc_version: &str,
    loader: &str,
) -> Option<(u64, String, String, String, u64, String, String)> {
    let mut candidates: Vec<&serde_json::Value> = files
        .iter()
        .filter(|file| {
            if file.get("isAvailable") == Some(&serde_json::Value::Bool(false)) {
                return false;
            }
            let game_versions = string_vec_field(file, "gameVersions");
            if !version_matches(mc_version, &game_versions) {
                return false;
            }
            if folder == "mods" && !cf_loader_matches(loader, &game_versions) {
                return false;
            }
            let Some(file_name) = file.get("fileName").and_then(serde_json::Value::as_str) else {
                return false;
            };
            let lower = file_name.to_ascii_lowercase();
            let ext_ok = match folder {
                "mods" if is_liteloader(loader) => lower.ends_with(".litemod"),
                "mods" => lower.ends_with(".jar"),
                _ => lower.ends_with(".zip"),
            };
            if !ext_ok {
                return false;
            }
            file.get("downloadUrl")
                .and_then(serde_json::Value::as_str)
                .is_some_and(|u| !u.trim().is_empty())
                && entry_sha1(file).is_some_and(|h| valid_sha1_hex(&h))
        })
        .collect();
    candidates.sort_by(|a, b| {
        let da = a
            .get("fileDate")
            .and_then(serde_json::Value::as_str)
            .unwrap_or_default();
        let db = b
            .get("fileDate")
            .and_then(serde_json::Value::as_str)
            .unwrap_or_default();
        db.cmp(da)
    });
    let file = candidates.into_iter().next()?;
    let id = file.get("id").and_then(serde_json::Value::as_u64)?;
    let url = file
        .get("downloadUrl")
        .and_then(serde_json::Value::as_str)?
        .to_owned();
    let file_name = file
        .get("fileName")
        .and_then(serde_json::Value::as_str)?
        .to_owned();
    let sha1 = entry_sha1(file)?.to_ascii_lowercase();
    let size = file
        .get("fileLength")
        .and_then(serde_json::Value::as_u64)
        .unwrap_or(0);
    let display = file
        .get("displayName")
        .and_then(serde_json::Value::as_str)
        .map(str::trim)
        .filter(|s| !s.is_empty())
        .unwrap_or(&file_name)
        .to_owned();
    let release_type =
        cf_release_type_name(file.get("releaseType").and_then(serde_json::Value::as_u64));
    Some((id, url, file_name, sha1, size, display, release_type))
}

#[allow(clippy::too_many_arguments)]
async fn check_curseforge_fallback(
    client: &reqwest::Client,
    api_base: &str,
    folder: &str,
    mc_version: &str,
    loader: &str,
    unmatched: &[&InstalledArchive],
    cf_config: Option<&CurseForgeConfig>,
    feed: &MalwareFeed,
    errors: &mut Vec<String>,
) -> (Vec<ContentUpdateItem>, usize, usize, usize) {
    let mut updates = Vec::new();
    let mut up_to_date = 0usize;
    let mut matched = 0usize;
    let mut skipped_no_key = 0usize;

    let Some(api_key) = cf_config.and_then(CurseForgeConfig::active_key) else {
        for arch in unmatched {
            if arch.prov_source == Some(FileSource::CurseForge) {
                skipped_no_key += 1;
            }
        }
        return (updates, matched, up_to_date, skipped_no_key);
    };

    let api_base = api_base.trim_end_matches('/');
    let mut resolved_mod_ids: HashMap<String, u64> = HashMap::new();
    let mut fp_to_hashes: HashMap<u32, Vec<String>> = HashMap::new();
    let mut fingerprints = Vec::new();

    for arch in unmatched {
        if arch.prov_source == Some(FileSource::CurseForge)
            && let Some(pid) = arch.prov_project_id.as_deref()
            && let Ok(num) = pid.parse::<u64>()
        {
            resolved_mod_ids.insert(arch.sha1.clone(), num);
            continue;
        }
        if let Ok(bytes) = std::fs::read(&arch.path) {
            let fp = murmur2_curseforge(&bytes);
            if !fp_to_hashes.contains_key(&fp) {
                fingerprints.push(fp);
            }
            fp_to_hashes.entry(fp).or_default().push(arch.sha1.clone());
        }
    }

    if !fingerprints.is_empty() {
        let body = serde_json::json!({ "fingerprints": fingerprints });
        match post_json_retry(
            client,
            &format!("{api_base}/fingerprints/432"),
            &body,
            Some(api_key),
        )
        .await
        {
            Ok(resp) if resp.status().is_success() => {
                if let Ok(raw) = resp.json::<serde_json::Value>().await
                    && let Some(exact) = raw
                        .pointer("/data/exactMatches")
                        .and_then(serde_json::Value::as_array)
                {
                    for hit in exact {
                        let Some(mod_id) = hit.get("id").and_then(serde_json::Value::as_u64) else {
                            continue;
                        };
                        if let Some(fp) = hit
                            .pointer("/file/fileFingerprint")
                            .and_then(serde_json::Value::as_u64)
                            .and_then(|v| u32::try_from(v).ok())
                            && let Some(hashes) = fp_to_hashes.get(&fp)
                        {
                            for hash in hashes {
                                resolved_mod_ids.entry(hash.clone()).or_insert(mod_id);
                            }
                        }
                    }
                }
            }
            Ok(resp) => {
                let status = resp.status();
                let text = resp.text().await.unwrap_or_default();
                errors.push(redact_secret(
                    &curseforge_error_message(status, &text),
                    api_key,
                ));
            }
            Err(err) => errors.push(redact_secret(&err, api_key)),
        }
    }

    for arch in unmatched {
        let Some(&mod_id) = resolved_mod_ids.get(&arch.sha1) else {
            continue;
        };
        matched += 1;
        let mut params = vec![("pageSize".to_owned(), "50".to_owned())];
        if !mc_version.trim().is_empty() {
            params.push(("gameVersion".to_owned(), mc_version.trim().to_owned()));
        }
        if folder == "mods"
            && let Some(lid) = loader_id(loader)
        {
            params.push(("modLoaderType".to_owned(), lid.to_string()));
        }
        let Ok(url) =
            reqwest::Url::parse_with_params(&format!("{api_base}/mods/{mod_id}/files"), &params)
        else {
            continue;
        };
        let raw = match cf_get_json_no_redirect(client, url.as_str(), api_key).await {
            Ok(v) => v,
            Err(err) => {
                errors.push(err);
                continue;
            }
        };
        let Some(files) = raw.get("data").and_then(serde_json::Value::as_array) else {
            up_to_date += 1;
            continue;
        };
        let Some((file_id, dl_url, raw_filename, new_sha1, size, new_display, release_type)) =
            pick_best_curseforge_file(files, folder, mc_version, loader)
        else {
            up_to_date += 1;
            continue;
        };
        if new_sha1 == arch.sha1 {
            up_to_date += 1;
            continue;
        }
        let new_filename = apply_disabled_suffix(&raw_filename, arch.was_disabled);
        if let Err(err) = validate_content_filename(folder, loader, &new_filename) {
            errors.push(format!(
                "CurseForge update for {} rejected filename {new_filename:?}: {err}",
                arch.filename
            ));
            continue;
        }
        if let Err(err) = validate_provider_download_url(&dl_url, UpdateProvider::CurseForge) {
            errors.push(format!(
                "CurseForge update for {} rejected URL: {err}",
                arch.filename
            ));
            continue;
        }
        let mod_id_str = mod_id.to_string();
        let security = direct_check(feed, &new_sha1, Some(&mod_id_str), FileSource::CurseForge)
            .unwrap_or(SecurityStatus::NotChecked);
        let modgrade_url = security
            .modgrade_url()
            .unwrap_or(MODGRADE_DOCS_URL)
            .to_owned();
        updates.push(ContentUpdateItem {
            old_filename: arch.filename.clone(),
            old_sha1: arch.sha1.clone(),
            new_filename,
            display_name: arch.display_name.clone(),
            project_id: Some(mod_id_str),
            provider: UpdateProvider::CurseForge,
            current_version: arch.current_version.clone(),
            new_version: Some(new_display),
            version_id: Some(file_id.to_string()),
            version_type: release_type,
            download_url: dl_url,
            expected_sha1: new_sha1,
            expected_size: (size > 0).then_some(size),
            was_disabled: arch.was_disabled,
            security,
            modgrade_url,
            modrinth_verified: false,
            changelog_summary: None,
        });
    }

    (updates, matched, up_to_date, skipped_no_key)
}

/// AppHandle-free core for checking updates in one folder.
pub(crate) async fn check_content_updates_in(
    instances_root: &Path,
    instance_id: &str,
    folder: &str,
    cf_config: Option<&CurseForgeConfig>,
    feed: &MalwareFeed,
    endpoints: UpdateEndpoints<'_>,
) -> Result<ContentUpdateCheckResult, String> {
    validate_instance_id(instance_id)?;
    let folder = validate_folder(folder)?;
    let instance_dir = instances_root.join(instance_id);
    if !instance_dir.is_dir() {
        return Err(format!("instance directory not found: {instance_id}"));
    }
    let meta = read_launch_meta(&instance_dir).await?;
    let loader = meta.loader.clone().unwrap_or_default();
    let mc_version = meta.version.clone();
    let managed_modpack_kind = detect_managed_modpack(&instance_dir, instance_id);

    let mut result = ContentUpdateCheckResult {
        folder: folder.to_owned(),
        mc_version: mc_version.clone(),
        loader: loader.clone(),
        managed_modpack: managed_modpack_kind.is_some(),
        managed_modpack_kind,
        ..Default::default()
    };

    if folder == "mods" && is_vanilla_or_horizon(&loader) {
        return Ok(result);
    }

    let folder_dir = resolve_folder_dir(instances_root, instance_id, folder);
    if !folder_dir.is_dir() {
        return Ok(result);
    }
    let archives = scan_installed_archives(&instance_dir, &folder_dir, folder, &mut result.errors);
    if archives.is_empty() {
        return Ok(result);
    }

    // API calls do not follow redirects: the CurseForge fallback sends
    // `x-api-key`, so a redirect must never carry the secret to another host.
    let client = reqwest::Client::builder()
        .user_agent(client_ua())
        .redirect(reqwest::redirect::Policy::none())
        .build()
        .map_err(|e| e.to_string())?;
    let (mut updates, mr_matched, mr_up_to_date) = check_modrinth_updates(
        &client,
        endpoints.modrinth_api_base,
        folder,
        &mc_version,
        &loader,
        &archives,
        feed,
        &mut result.errors,
    )
    .await;
    result.up_to_date_count += mr_up_to_date;

    let unmatched: Vec<&InstalledArchive> = archives
        .iter()
        .filter(|a| !mr_matched.contains(&a.sha1))
        .collect();
    let (cf_updates, cf_matched, cf_up_to_date, cf_skipped) = check_curseforge_fallback(
        &client,
        endpoints.curseforge_api_base,
        folder,
        &mc_version,
        &loader,
        &unmatched,
        cf_config,
        feed,
        &mut result.errors,
    )
    .await;
    updates.extend(cf_updates);
    result.up_to_date_count += cf_up_to_date;
    result.skipped_no_cf_key_count = cf_skipped;
    result.unmatched_local_count = unmatched
        .len()
        .saturating_sub(cf_matched)
        .saturating_sub(cf_skipped);

    updates.sort_by(|a, b| {
        a.display_name
            .to_ascii_lowercase()
            .cmp(&b.display_name.to_ascii_lowercase())
    });
    result.updates = updates;
    Ok(result)
}

async fn download_to_part_verified<F>(
    client: &reqwest::Client,
    url: &str,
    provider: UpdateProvider,
    part_path: &Path,
    expected_sha1: &str,
    expected_size: Option<u64>,
    mut on_bytes: F,
) -> Result<(String, u64), String>
where
    F: FnMut(u64, Option<u64>),
{
    let mut current = validate_provider_download_url(url, provider)?;
    let mut resp = None;
    for hop in 0..=MAX_REDIRECTS {
        let r = client
            .get(current.clone())
            .header(reqwest::header::USER_AGENT, client_ua())
            .send()
            .await
            .map_err(|e| format!("download failed: {e}"))?;
        if r.status().is_redirection() {
            if hop == MAX_REDIRECTS {
                return Err("download failed: too many redirects".to_owned());
            }
            let Some(location) = r
                .headers()
                .get(reqwest::header::LOCATION)
                .and_then(|v| v.to_str().ok())
            else {
                return Err("download failed: redirect missing Location header".to_owned());
            };
            let next = current
                .join(location)
                .map_err(|e| format!("invalid redirect URL: {e}"))?;
            // Re-validate every hop against URL policy and CDN host pinning.
            current = validate_provider_download_url(next.as_str(), provider)?;
            continue;
        }
        resp = Some(r);
        break;
    }
    let mut resp = resp.ok_or_else(|| "download failed: no response".to_owned())?;
    if !resp.status().is_success() {
        return Err(format!("download failed (HTTP {})", resp.status().as_u16()));
    }
    let total = resp.content_length().or(expected_size);
    if let Some(sz) = total
        && sz > MAX_UPDATE_BYTES
    {
        return Err(format!(
            "download exceeds maximum allowed size ({sz} bytes)"
        ));
    }

    let mut file = tokio::fs::File::create(part_path)
        .await
        .map_err(|e| format!("cannot create staging file: {e}"))?;
    let mut hasher = Sha1::new();
    let mut written = 0u64;
    on_bytes(0, total);
    while let Some(chunk) = resp
        .chunk()
        .await
        .map_err(|e| format!("download stream error: {e}"))?
    {
        written = written.saturating_add(chunk.len() as u64);
        if written > MAX_UPDATE_BYTES {
            drop(file);
            let _ = tokio::fs::remove_file(part_path).await;
            return Err("download exceeded maximum allowed size".to_owned());
        }
        hasher.update(&chunk);
        if let Err(e) = file.write_all(&chunk).await {
            drop(file);
            let _ = tokio::fs::remove_file(part_path).await;
            return Err(format!("cannot write staging file: {e}"));
        }
        on_bytes(written, total);
    }
    if let Err(e) = file.flush().await {
        drop(file);
        let _ = tokio::fs::remove_file(part_path).await;
        return Err(format!("cannot flush staging file: {e}"));
    }
    drop(file);

    if let Some(expected_sz) = expected_size.filter(|&s| s > 0)
        && written != expected_sz
    {
        let _ = tokio::fs::remove_file(part_path).await;
        return Err(format!(
            "size mismatch: expected {expected_sz} bytes, got {written} bytes"
        ));
    }
    let actual_sha1: String = hasher
        .finalize()
        .iter()
        .map(|b| format!("{b:02x}"))
        .collect();
    if actual_sha1 != expected_sha1.to_ascii_lowercase() {
        let _ = tokio::fs::remove_file(part_path).await;
        return Err(format!(
            "SHA-1 mismatch: expected {expected_sha1}, got {actual_sha1}"
        ));
    }
    Ok((actual_sha1, written))
}

async fn atomic_swap_file(
    folder_dir: &Path,
    old_path: &Path,
    new_path: &Path,
    part_path: &Path,
) -> Result<(), String> {
    let seq = STAGE_SEQ.fetch_add(1, Ordering::Relaxed);
    let backup_path = folder_dir.join(format!(".tw-bak-{}-{seq}", std::process::id()));
    let same_path = old_path == new_path;

    let backup_src = if same_path {
        Some(old_path)
    } else if tokio::fs::try_exists(new_path).await.unwrap_or(false) {
        Some(new_path)
    } else {
        None
    };

    let had_backup = if let Some(src) = backup_src {
        tokio::fs::rename(src, &backup_path)
            .await
            .map_err(|e| format!("cannot stage backup before replace: {e}"))?;
        true
    } else {
        false
    };

    if let Err(err) = tokio::fs::rename(part_path, new_path).await {
        if had_backup {
            let restore_dst = if same_path { old_path } else { new_path };
            let _ = tokio::fs::rename(&backup_path, restore_dst).await;
        }
        let _ = tokio::fs::remove_file(part_path).await;
        return Err(format!("cannot publish updated file: {err}"));
    }

    if had_backup {
        let _ = twilight_cas::unlink_or_remove_async(&backup_path).await;
    }
    if !same_path {
        let _ = twilight_cas::unlink_or_remove_async(old_path).await;
    }
    Ok(())
}

/// AppHandle-free core for safely applying selected updates in one folder.
pub(crate) async fn apply_content_updates_in<F>(
    instances_root: &Path,
    instance_id: &str,
    folder: &str,
    items: &[ContentUpdateItem],
    feed: &MalwareFeed,
    cas_root: Option<&Path>,
    mut on_progress: F,
) -> Result<Vec<ContentUpdateApplyResult>, String>
where
    F: FnMut(ApplyProgress),
{
    validate_instance_id(instance_id)?;
    let folder = validate_folder(folder)?;
    let instance_dir = instances_root.join(instance_id);
    if !instance_dir.is_dir() {
        return Err(format!("instance directory not found: {instance_id}"));
    }
    let meta = read_launch_meta(&instance_dir)
        .await
        .unwrap_or_else(|_| InstanceMeta::default());
    let loader = meta.loader.unwrap_or_default();
    let folder_dir = resolve_folder_dir(instances_root, instance_id, folder);
    tokio::fs::create_dir_all(&folder_dir)
        .await
        .map_err(|e| e.to_string())?;

    // Strict redirect handling: every hop re-validated manually in `download_to_part_verified`.
    let client = reqwest::Client::builder()
        .user_agent(client_ua())
        .redirect(reqwest::redirect::Policy::none())
        .build()
        .map_err(|e| e.to_string())?;

    let total_files = items.len() as u64;
    let mut results = Vec::with_capacity(items.len());

    for (idx, item) in items.iter().enumerate() {
        let completed = idx as u64;

        // 1. Validate old and new filenames strictly BEFORE any network I/O.
        if let Err(err) = validate_content_filename(folder, &loader, &item.old_filename) {
            results.push(ContentUpdateApplyResult::Failed {
                old_filename: item.old_filename.clone(),
                display_name: item.display_name.clone(),
                error: err,
            });
            continue;
        }
        // Authoritatively preserve `.disabled` from the installed filename on disk.
        let old_was_disabled = has_disabled_suffix(&item.old_filename);
        let final_new_filename = apply_disabled_suffix(&item.new_filename, old_was_disabled);
        if let Err(err) = validate_content_filename(folder, &loader, &final_new_filename) {
            results.push(ContentUpdateApplyResult::Failed {
                old_filename: item.old_filename.clone(),
                display_name: item.display_name.clone(),
                error: err,
            });
            continue;
        }

        // 2. Block ConfirmedMalware (either passed in or freshly detected in the local feed).
        if item.security.is_blocking() {
            results.push(ContentUpdateApplyResult::BlockedMalware {
                old_filename: item.old_filename.clone(),
                display_name: item.display_name.clone(),
                reason: item
                    .security
                    .reason()
                    .unwrap_or("Modgrade confirmed malware on this platform")
                    .to_owned(),
                modgrade_url: item
                    .security
                    .modgrade_url()
                    .unwrap_or(&item.modgrade_url)
                    .to_owned(),
            });
            continue;
        }
        if let Some(feed_hit) = direct_check(
            feed,
            &item.expected_sha1,
            item.project_id.as_deref(),
            item.provider.file_source(),
        ) && feed_hit.is_blocking()
        {
            results.push(ContentUpdateApplyResult::BlockedMalware {
                old_filename: item.old_filename.clone(),
                display_name: item.display_name.clone(),
                reason: feed_hit
                    .reason()
                    .unwrap_or("Modgrade confirmed malware on this platform")
                    .to_owned(),
                modgrade_url: feed_hit
                    .modgrade_url()
                    .unwrap_or(MODGRADE_DOCS_URL)
                    .to_owned(),
            });
            continue;
        }

        // 3. Validate expected SHA-1 and ensure the old file exists inside the folder.
        let expected_sha1 = item.expected_sha1.trim().to_ascii_lowercase();
        if !valid_sha1_hex(&expected_sha1) {
            results.push(ContentUpdateApplyResult::Failed {
                old_filename: item.old_filename.clone(),
                display_name: item.display_name.clone(),
                error: "missing or invalid expected SHA-1".to_owned(),
            });
            continue;
        }
        let old_path = folder_dir.join(&item.old_filename);
        if !old_path.is_file() {
            results.push(ContentUpdateApplyResult::Failed {
                old_filename: item.old_filename.clone(),
                display_name: item.display_name.clone(),
                error: format!("installed file not found: {}", item.old_filename),
            });
            continue;
        }
        if let Err(err) = assert_strictly_under_root(&folder_dir, &old_path) {
            results.push(ContentUpdateApplyResult::Failed {
                old_filename: item.old_filename.clone(),
                display_name: item.display_name.clone(),
                error: err,
            });
            continue;
        }

        // 4. Stream download into a unique `.part` file inside `folder_dir`.
        let seq = STAGE_SEQ.fetch_add(1, Ordering::Relaxed);
        let part_path = folder_dir.join(format!(".tw-update-{}-{seq}.part", std::process::id()));
        let actual_sha1 = match download_to_part_verified(
            &client,
            &item.download_url,
            item.provider,
            &part_path,
            &expected_sha1,
            item.expected_size,
            |bytes, total| {
                on_progress(ApplyProgress {
                    completed_files: completed,
                    total_files,
                    downloaded_bytes: bytes,
                    total_bytes: total,
                });
            },
        )
        .await
        {
            Ok((sha1, _bytes)) => sha1,
            Err(err) => {
                let _ = tokio::fs::remove_file(&part_path).await;
                results.push(ContentUpdateApplyResult::Failed {
                    old_filename: item.old_filename.clone(),
                    display_name: item.display_name.clone(),
                    error: err,
                });
                continue;
            }
        };

        // 5. Atomically swap verified `.part` file into place (unlinking old safely).
        let new_path = folder_dir.join(&final_new_filename);
        if let Err(err) = atomic_swap_file(&folder_dir, &old_path, &new_path, &part_path).await {
            results.push(ContentUpdateApplyResult::Failed {
                old_filename: item.old_filename.clone(),
                display_name: item.display_name.clone(),
                error: err,
            });
            continue;
        }

        // 6. Optional CAS dedupe (best-effort; never turns a successful update into failure).
        if let Some(cas) = cas_root {
            let _ = cas_dedupe_dest(cas, &new_path).await;
        }

        // 7. Update SHA-1-bound provenance in `twilight-mods.json`.
        if item.old_filename != final_new_filename {
            let _ = remove_public_mod(&instance_dir, &item.old_filename);
        }
        let prov_id = item
            .project_id
            .as_deref()
            .filter(|s| !s.trim().is_empty())
            .unwrap_or(&final_new_filename);
        let _ = record_public_mod(
            &instance_dir,
            &final_new_filename,
            prov_id,
            None,
            item.new_version.as_deref(),
            item.provider.as_str(),
            Some(&actual_sha1),
        );

        results.push(ContentUpdateApplyResult::Updated {
            old_filename: item.old_filename.clone(),
            new_filename: final_new_filename,
            display_name: item.display_name.clone(),
            new_sha1: actual_sha1,
        });
    }

    Ok(results)
}

/// Checks one instance folder (`mods`, `resourcepacks`, `shaderpacks`) for
/// compatible Modrinth updates (and CurseForge fallback when enabled + key set).
#[tauri::command]
pub async fn check_content_updates(
    app: AppHandle,
    instance_id: String,
    folder: String,
) -> Result<ContentUpdateCheckResult, String> {
    let root = instances_root(&app).await?;
    let (cf_key, cf_enabled) = curseforge_settings(&app).await.unwrap_or_default();
    let cf_cfg = CurseForgeConfig {
        enabled: cf_enabled,
        api_key: (!cf_key.trim().is_empty()).then_some(cf_key),
    };
    let feed = modgrade::modgrade_malware_feed(app)
        .await
        .map(|c| c.feed)
        .unwrap_or_default();
    check_content_updates_in(
        &root,
        &instance_id,
        &folder,
        Some(&cf_cfg),
        &feed,
        UpdateEndpoints::default(),
    )
    .await
}

/// Applies selected updates atomically for one instance folder (`mods`,
/// `resourcepacks`, `shaderpacks`), emitting `download-progress` events.
#[tauri::command]
pub async fn apply_content_updates(
    app: AppHandle,
    instance_id: String,
    folder: String,
    items: Vec<ContentUpdateItem>,
) -> Result<Vec<ContentUpdateApplyResult>, String> {
    let root = instances_root(&app).await?;
    let feed = modgrade::modgrade_malware_feed(app.clone())
        .await
        .map(|c| c.feed)
        .unwrap_or_default();
    let settings = load_settings(&settings_path(&app).await?).await;
    let cas_root = if settings.use_cas_links {
        cas_root_if_enabled(&app).await.ok().flatten()
    } else {
        None
    };
    let task_id = format!("content-updates-{instance_id}-{folder}");
    let emitter = crate::downloads::ProgressEmitter::new(&app, task_id, "Content updates");
    emitter.set_stage("downloading");
    let results = apply_content_updates_in(
        &root,
        &instance_id,
        &folder,
        &items,
        &feed,
        cas_root.as_deref(),
        |p| {
            emitter.emit(
                p.completed_files,
                p.total_files,
                p.downloaded_bytes,
                p.total_bytes,
                false,
            );
        },
    )
    .await?;
    let updated_count = results
        .iter()
        .filter(|r| matches!(r, ContentUpdateApplyResult::Updated { .. }))
        .count() as u64;
    emitter.emit_complete(updated_count, items.len() as u64, 0, None);
    if updated_count > 0 {
        crate::cas::maybe_auto_deduplicate(app);
    }
    Ok(results)
}

#[cfg(test)]
mod tests {
    use std::io::{Read, Write};
    use std::net::TcpListener;
    use std::sync::{Arc, Mutex};

    use super::*;
    use crate::modgrade::{AffectedFile, MalwareProject};

    fn sha1_of(bytes: &[u8]) -> String {
        let mut h = Sha1::new();
        h.update(bytes);
        h.finalize().iter().map(|b| format!("{b:02x}")).collect()
    }

    struct TempEnv {
        root: PathBuf,
    }

    impl TempEnv {
        fn new(label: &str) -> Self {
            let seq = STAGE_SEQ.fetch_add(1, Ordering::Relaxed);
            let root = std::env::temp_dir().join(format!(
                "twi-content-updates-{label}-{}-{seq}",
                std::process::id()
            ));
            let _ = std::fs::remove_dir_all(&root);
            std::fs::create_dir_all(&root).unwrap();
            Self { root }
        }

        fn create_instance(&self, id: &str, version: &str, loader: &str) -> PathBuf {
            let dir = self.root.join(id);
            std::fs::create_dir_all(dir.join("minecraft/mods")).unwrap();
            std::fs::create_dir_all(dir.join("minecraft/resourcepacks")).unwrap();
            std::fs::create_dir_all(dir.join("minecraft/shaderpacks")).unwrap();
            let meta = serde_json::json!({
                "version": version,
                "name": id,
                "loader": if loader.is_empty() { serde_json::Value::Null } else { serde_json::Value::String(loader.to_owned()) },
            });
            std::fs::write(dir.join("instance.json"), meta.to_string()).unwrap();
            dir
        }
    }

    impl Drop for TempEnv {
        fn drop(&mut self) {
            let _ = std::fs::remove_dir_all(&self.root);
        }
    }

    #[derive(Clone)]
    struct RecordedReq {
        method: String,
        path: String,
        body: String,
    }

    fn spawn_loopback<F>(handler: F) -> (String, Arc<Mutex<Vec<RecordedReq>>>)
    where
        F: Fn(&RecordedReq) -> (u16, &'static str, Vec<u8>) + Send + Sync + 'static,
    {
        let listener = TcpListener::bind("127.0.0.1:0").unwrap();
        let addr = listener.local_addr().unwrap();
        let recorded = Arc::new(Mutex::new(Vec::new()));
        let rec_clone = Arc::clone(&recorded);
        let handler = Arc::new(handler);
        std::thread::spawn(move || {
            for stream in listener.incoming() {
                let Ok(mut stream) = stream else {
                    break;
                };
                let _ = stream.set_read_timeout(Some(std::time::Duration::from_secs(5)));
                let mut buf = Vec::new();
                let mut tmp = [0u8; 4096];
                let header_end = loop {
                    match stream.read(&mut tmp) {
                        Ok(0) | Err(_) => break None,
                        Ok(n) => {
                            buf.extend_from_slice(&tmp[..n]);
                            if let Some(pos) = buf.windows(4).position(|w| w == b"\r\n\r\n") {
                                break Some(pos + 4);
                            }
                        }
                    }
                };
                let Some(head_end) = header_end else {
                    continue;
                };
                let head = String::from_utf8_lossy(&buf[..head_end]).into_owned();
                let mut lines = head.lines();
                let request_line = lines.next().unwrap_or_default();
                let mut parts = request_line.split_whitespace();
                let method = parts.next().unwrap_or_default().to_owned();
                let path = parts.next().unwrap_or_default().to_owned();
                let content_len = lines
                    .find_map(|line| {
                        let (k, v) = line.split_once(':')?;
                        k.trim()
                            .eq_ignore_ascii_case("content-length")
                            .then(|| v.trim().parse::<usize>().ok())
                            .flatten()
                    })
                    .unwrap_or(0);
                while buf.len() < head_end + content_len {
                    match stream.read(&mut tmp) {
                        Ok(0) | Err(_) => break,
                        Ok(n) => buf.extend_from_slice(&tmp[..n]),
                    }
                }
                let body_bytes = &buf[head_end..buf.len().min(head_end + content_len)];
                let req = RecordedReq {
                    method,
                    path,
                    body: String::from_utf8_lossy(body_bytes).into_owned(),
                };
                rec_clone.lock().unwrap().push(req.clone());
                let (status, ctype, resp_body) = handler(&req);
                let resp_head = format!(
                    "HTTP/1.1 {status} TW\r\nContent-Type: {ctype}\r\nContent-Length: {}\r\nConnection: close\r\n\r\n",
                    resp_body.len()
                );
                let _ = stream.write_all(resp_head.as_bytes());
                let _ = stream.write_all(&resp_body);
            }
        });
        (format!("http://{addr}"), recorded)
    }

    fn clean_feed() -> MalwareFeed {
        MalwareFeed {
            projects: vec![MalwareProject {
                id: "unrelated-bad".to_owned(),
                slug: "unrelated-bad".to_owned(),
                confirmed: true,
                malware_platforms: vec!["modrinth".to_owned()],
                url: "https://modgrade.com/projects/unrelated-bad".to_owned(),
                ..Default::default()
            }],
            ..Default::default()
        }
    }

    #[tokio::test]
    async fn modrinth_batch_update_covers_fabric_quilt_liteloader_and_packs() {
        let env = TempEnv::new("modrinth-batch");
        let fabric_bytes = b"old-fabric-mod";
        let fabric_sha1 = sha1_of(fabric_bytes);
        let new_fabric_sha1 = sha1_of(b"new-fabric-mod");

        let lite_bytes = b"old-litemod";
        let lite_sha1 = sha1_of(lite_bytes);
        let new_lite_sha1 = sha1_of(b"new-litemod");

        let rp_bytes = b"old-resourcepack";
        let rp_sha1 = sha1_of(rp_bytes);
        let new_rp_sha1 = sha1_of(b"new-resourcepack");

        let sp_bytes = b"old-shaderpack";
        let sp_sha1 = sha1_of(sp_bytes);
        let new_sp_sha1 = sha1_of(b"new-shaderpack");

        let fab_dir = env.create_instance("fab", "1.21.4", "fabric");
        std::fs::write(
            fab_dir.join("minecraft/mods/sodium-0.6.0.jar"),
            fabric_bytes,
        )
        .unwrap();
        std::fs::write(fab_dir.join("minecraft/resourcepacks/rp-1.0.zip"), rp_bytes).unwrap();
        std::fs::write(fab_dir.join("minecraft/shaderpacks/sp-1.0.zip"), sp_bytes).unwrap();

        let lite_dir = env.create_instance("lite", "1.12.2", "liteloader");
        std::fs::write(
            lite_dir.join("minecraft/mods/macros-1.0.litemod"),
            lite_bytes,
        )
        .unwrap();

        let quilt_dir = env.create_instance("quilt", "1.21.4", "quilt");
        std::fs::write(
            quilt_dir.join("minecraft/mods/sodium-0.6.0.jar"),
            fabric_bytes,
        )
        .unwrap();

        let vanilla_dir = env.create_instance("van", "1.21.4", "");
        std::fs::write(vanilla_dir.join("minecraft/mods/ignored.jar"), fabric_bytes).unwrap();

        let (base, recorded) = spawn_loopback({
            let fabric_sha1 = fabric_sha1.clone();
            let new_fabric_sha1 = new_fabric_sha1.clone();
            let lite_sha1 = lite_sha1.clone();
            let new_lite_sha1 = new_lite_sha1.clone();
            let rp_sha1 = rp_sha1.clone();
            let new_rp_sha1 = new_rp_sha1.clone();
            let sp_sha1 = sp_sha1.clone();
            let new_sp_sha1 = new_sp_sha1.clone();
            move |req| {
                if req.path == "/v2/version_files" && req.method == "POST" {
                    let body = serde_json::json!({
                        &fabric_sha1: { "id": "fv1", "project_id": "proj-fab", "version_number": "0.6.0" },
                        &lite_sha1: { "id": "lv1", "project_id": "proj-lite", "version_number": "1.0" },
                        &rp_sha1: { "id": "rv1", "project_id": "proj-rp", "version_number": "1.0" },
                        &sp_sha1: { "id": "sv1", "project_id": "proj-sp", "version_number": "1.0" },
                    });
                    return (200, "application/json", body.to_string().into_bytes());
                }
                if req.path == "/v2/version_files/update" && req.method == "POST" {
                    let payload: serde_json::Value = serde_json::from_str(&req.body).unwrap();
                    let hashes = payload["hashes"].as_array().unwrap();
                    let first = hashes[0].as_str().unwrap();
                    let body = if first == fabric_sha1 {
                        serde_json::json!({
                            &fabric_sha1: {
                                "id": "fv2",
                                "project_id": "proj-fab",
                                "version_number": "0.6.1",
                                "version_type": "release",
                                "loaders": ["fabric"],
                                "game_versions": ["1.21.4"],
                                "files": [{
                                    "primary": true,
                                    "filename": "sodium-0.6.1.jar",
                                    "url": "http://127.0.0.1:9/sodium-0.6.1.jar",
                                    "size": 14,
                                    "hashes": { "sha1": new_fabric_sha1 }
                                }]
                            }
                        })
                    } else if first == lite_sha1 {
                        // Primary is a `.jar` on purpose: LiteLoader must pick `.litemod` only!
                        serde_json::json!({
                            &lite_sha1: {
                                "id": "lv2",
                                "project_id": "proj-lite",
                                "version_number": "1.1",
                                "version_type": "beta",
                                "loaders": ["liteloader"],
                                "game_versions": ["1.12.2"],
                                "files": [
                                    {
                                        "primary": true,
                                        "filename": "macros-1.1.jar",
                                        "url": "http://127.0.0.1:9/macros-1.1.jar",
                                        "size": 11,
                                        "hashes": { "sha1": new_lite_sha1 }
                                    },
                                    {
                                        "primary": false,
                                        "filename": "macros-1.1.litemod",
                                        "url": "http://127.0.0.1:9/macros-1.1.litemod",
                                        "size": 11,
                                        "hashes": { "sha1": new_lite_sha1 }
                                    }
                                ]
                            }
                        })
                    } else if first == rp_sha1 {
                        serde_json::json!({
                            &rp_sha1: {
                                "id": "rv2",
                                "project_id": "proj-rp",
                                "version_number": "1.1",
                                "version_type": "release",
                                "loaders": ["minecraft"],
                                "game_versions": ["1.21.4"],
                                "files": [{
                                    "primary": true,
                                    "filename": "rp-1.1.zip",
                                    "url": "http://127.0.0.1:9/rp-1.1.zip",
                                    "size": 16,
                                    "hashes": { "sha1": new_rp_sha1 }
                                }]
                            }
                        })
                    } else {
                        serde_json::json!({
                            &sp_sha1: {
                                "id": "sv2",
                                "project_id": "proj-sp",
                                "version_number": "1.1",
                                "version_type": "release",
                                "loaders": ["iris"],
                                "game_versions": ["1.21.4"],
                                "files": [{
                                    "primary": true,
                                    "filename": "sp-1.1.zip",
                                    "url": "http://127.0.0.1:9/sp-1.1.zip",
                                    "size": 16,
                                    "hashes": { "sha1": new_sp_sha1 }
                                }]
                            }
                        })
                    };
                    return (200, "application/json", body.to_string().into_bytes());
                }
                if req.path.starts_with("/v2/projects") {
                    let body = serde_json::json!([
                        { "id": "proj-fab", "title": "Sodium" },
                        { "id": "proj-lite", "title": "Macros" },
                        { "id": "proj-rp", "title": "Faithful" },
                        { "id": "proj-sp", "title": "Complementary" }
                    ]);
                    return (200, "application/json", body.to_string().into_bytes());
                }
                (404, "application/json", b"{}".to_vec())
            }
        });
        let mr_base = format!("{base}/v2");
        let cf_base = format!("{base}/v1");
        let eps = UpdateEndpoints {
            modrinth_api_base: &mr_base,
            curseforge_api_base: &cf_base,
        };
        let feed = clean_feed();

        // Vanilla skips mods completely (no HTTP request emitted).
        let van_res = check_content_updates_in(&env.root, "van", "mods", None, &feed, eps)
            .await
            .unwrap();
        assert!(van_res.updates.is_empty());
        assert!(recorded.lock().unwrap().is_empty());

        // Fabric mod update.
        let fab_res = check_content_updates_in(&env.root, "fab", "mods", None, &feed, eps)
            .await
            .unwrap();
        assert_eq!(fab_res.updates.len(), 1);
        assert_eq!(fab_res.updates[0].display_name, "Sodium");
        assert_eq!(fab_res.updates[0].new_filename, "sodium-0.6.1.jar");
        assert_eq!(fab_res.updates[0].security, SecurityStatus::Passed);

        // LiteLoader mod strictly selects `.litemod`.
        let lite_res = check_content_updates_in(&env.root, "lite", "mods", None, &feed, eps)
            .await
            .unwrap();
        assert_eq!(lite_res.updates.len(), 1);
        assert_eq!(lite_res.updates[0].new_filename, "macros-1.1.litemod");

        // Quilt asks Modrinth for `quilt` + `fabric` builds.
        let quilt_res = check_content_updates_in(&env.root, "quilt", "mods", None, &feed, eps)
            .await
            .unwrap();
        assert_eq!(quilt_res.updates.len(), 1);
        assert_eq!(quilt_res.updates[0].new_filename, "sodium-0.6.1.jar");

        // Resourcepacks & shaderpacks omit mod-loader pin on `/v2/version_files/update`.
        let rp_res = check_content_updates_in(&env.root, "fab", "resourcepacks", None, &feed, eps)
            .await
            .unwrap();
        assert_eq!(rp_res.updates.len(), 1);
        assert_eq!(rp_res.updates[0].new_filename, "rp-1.1.zip");

        let sp_res = check_content_updates_in(&env.root, "fab", "shaderpacks", None, &feed, eps)
            .await
            .unwrap();
        assert_eq!(sp_res.updates.len(), 1);
        assert_eq!(sp_res.updates[0].new_filename, "sp-1.1.zip");

        let reqs = recorded.lock().unwrap().clone();
        let update_bodies: Vec<serde_json::Value> = reqs
            .iter()
            .filter(|r| r.path == "/v2/version_files/update")
            .map(|r| serde_json::from_str(&r.body).unwrap())
            .collect();
        assert_eq!(update_bodies.len(), 5);
        assert_eq!(update_bodies[0]["loaders"], serde_json::json!(["fabric"]));
        assert_eq!(
            update_bodies[1]["loaders"],
            serde_json::json!(["liteloader"])
        );
        assert_eq!(
            update_bodies[2]["loaders"],
            serde_json::json!(["quilt", "fabric"])
        );
        assert!(update_bodies[3].get("loaders").is_none());
        assert!(update_bodies[4].get("loaders").is_none());
        assert_eq!(
            update_bodies[0]["game_versions"],
            serde_json::json!(["1.21.4"])
        );
        assert_eq!(
            update_bodies[1]["game_versions"],
            serde_json::json!(["1.12.2"])
        );
        assert_eq!(
            update_bodies[2]["game_versions"],
            serde_json::json!(["1.21.4"])
        );
    }

    #[tokio::test]
    async fn apply_preserves_disabled_suffix_updates_provenance_and_handles_failures() {
        let env = TempEnv::new("apply-flow");
        let inst = env.create_instance("oneclient-1-21-4", "1.21.4", "fabric");
        let old_bytes = b"old-disabled-jar-contents";
        let old_sha1 = sha1_of(old_bytes);
        let new_bytes = b"brand-new-verified-jar-contents";
        let new_sha1 = sha1_of(new_bytes);

        let keep_bytes = b"keep-me-intact";
        let keep_sha1 = sha1_of(keep_bytes);

        std::fs::write(inst.join("minecraft/mods/foo-1.0.jar.disabled"), old_bytes).unwrap();
        std::fs::write(inst.join("minecraft/mods/bar-1.0.jar"), keep_bytes).unwrap();
        std::fs::write(inst.join("minecraft/mods/bad-1.0.jar"), keep_bytes).unwrap();
        let baz_bytes = b"baz-old-contents";
        std::fs::write(inst.join("minecraft/mods/baz-1.0.jar"), baz_bytes).unwrap();
        record_public_mod(
            &inst,
            "foo-1.0.jar.disabled",
            "proj-foo",
            None,
            Some("1.0"),
            "modrinth",
            Some(&old_sha1),
        )
        .unwrap();

        let (dl_base, recorded) = spawn_loopback({
            let new_bytes = new_bytes.to_vec();
            move |req| match req.path.as_str() {
                "/foo-2.0.jar" => (200, "application/java-archive", new_bytes.clone()),
                "/bar-2.0.jar" => (200, "application/java-archive", b"corrupt-bytes".to_vec()),
                "/evil-2.0.jar" => (200, "application/java-archive", b"malware".to_vec()),
                _ => (500, "text/plain", b"server error".to_vec()),
            }
        });

        let feed = MalwareFeed {
            projects: vec![MalwareProject {
                id: "proj-evil".to_owned(),
                slug: "evil".to_owned(),
                confirmed: true,
                malware_platforms: vec!["modrinth".to_owned()],
                url: "https://modgrade.com/projects/evil".to_owned(),
                affected_files: vec![AffectedFile {
                    sha1: sha1_of(b"malware"),
                    ..Default::default()
                }],
                ..Default::default()
            }],
            ..Default::default()
        };

        let items = vec![
            ContentUpdateItem {
                old_filename: "foo-1.0.jar.disabled".to_owned(),
                old_sha1,
                new_filename: "foo-2.0.jar".to_owned(),
                display_name: "Foo".to_owned(),
                project_id: Some("proj-foo".to_owned()),
                provider: UpdateProvider::Modrinth,
                current_version: Some("1.0".to_owned()),
                new_version: Some("2.0".to_owned()),
                version_id: Some("v2".to_owned()),
                version_type: "release".to_owned(),
                download_url: format!("{dl_base}/foo-2.0.jar"),
                expected_sha1: new_sha1.clone(),
                expected_size: Some(new_bytes.len() as u64),
                was_disabled: true,
                security: SecurityStatus::Passed,
                modgrade_url: MODGRADE_DOCS_URL.to_owned(),
                modrinth_verified: true,
                changelog_summary: None,
            },
            ContentUpdateItem {
                old_filename: "bar-1.0.jar".to_owned(),
                old_sha1: keep_sha1.clone(),
                new_filename: "bar-2.0.jar".to_owned(),
                display_name: "Bar".to_owned(),
                project_id: Some("proj-bar".to_owned()),
                provider: UpdateProvider::Modrinth,
                current_version: Some("1.0".to_owned()),
                new_version: Some("2.0".to_owned()),
                version_id: Some("v2".to_owned()),
                version_type: "release".to_owned(),
                download_url: format!("{dl_base}/bar-2.0.jar"),
                expected_sha1: sha1_of(b"expected-different"),
                expected_size: None,
                was_disabled: false,
                security: SecurityStatus::Passed,
                modgrade_url: MODGRADE_DOCS_URL.to_owned(),
                modrinth_verified: true,
                changelog_summary: None,
            },
            ContentUpdateItem {
                old_filename: "bad-1.0.jar".to_owned(),
                old_sha1: keep_sha1,
                new_filename: "evil-2.0.jar".to_owned(),
                display_name: "Evil".to_owned(),
                project_id: Some("proj-evil".to_owned()),
                provider: UpdateProvider::Modrinth,
                current_version: Some("1.0".to_owned()),
                new_version: Some("2.0".to_owned()),
                version_id: Some("v2".to_owned()),
                version_type: "release".to_owned(),
                download_url: format!("{dl_base}/evil-2.0.jar"),
                expected_sha1: sha1_of(b"malware"),
                expected_size: None,
                was_disabled: false,
                // Even if caller tried to pass Passed, the local feed blocks BEFORE download!
                security: SecurityStatus::Passed,
                modgrade_url: "https://modgrade.com/projects/evil".to_owned(),
                modrinth_verified: false,
                changelog_summary: None,
            },
            ContentUpdateItem {
                old_filename: "baz-1.0.jar".to_owned(),
                old_sha1: sha1_of(baz_bytes),
                new_filename: "baz-2.0.jar".to_owned(),
                display_name: "Baz".to_owned(),
                project_id: Some("proj-baz".to_owned()),
                provider: UpdateProvider::Modrinth,
                current_version: Some("1.0".to_owned()),
                new_version: Some("2.0".to_owned()),
                version_id: Some("v2".to_owned()),
                version_type: "release".to_owned(),
                download_url: format!("{dl_base}/baz-2.0.jar"),
                expected_sha1: sha1_of(b"baz-new-contents"),
                expected_size: None,
                was_disabled: false,
                security: SecurityStatus::Passed,
                modgrade_url: MODGRADE_DOCS_URL.to_owned(),
                modrinth_verified: true,
                changelog_summary: None,
            },
        ];

        let results = apply_content_updates_in(
            &env.root,
            "oneclient-1-21-4",
            "mods",
            &items,
            &feed,
            None,
            |_| {},
        )
        .await
        .unwrap();

        assert_eq!(
            results[0],
            ContentUpdateApplyResult::Updated {
                old_filename: "foo-1.0.jar.disabled".to_owned(),
                new_filename: "foo-2.0.jar.disabled".to_owned(),
                display_name: "Foo".to_owned(),
                new_sha1: new_sha1.clone(),
            }
        );
        assert!(matches!(
            &results[1],
            ContentUpdateApplyResult::Failed { old_filename, error, .. }
                if old_filename == "bar-1.0.jar" && error.contains("SHA-1 mismatch")
        ));
        assert!(matches!(
            &results[2],
            ContentUpdateApplyResult::BlockedMalware { old_filename, .. }
                if old_filename == "bad-1.0.jar"
        ));
        assert!(matches!(
            &results[3],
            ContentUpdateApplyResult::Failed {
                old_filename,
                error,
                ..
            } if old_filename == "baz-1.0.jar" && error.contains("HTTP 500")
        ));

        // `.disabled` suffix preserved and old disabled jar removed.
        assert!(!inst.join("minecraft/mods/foo-1.0.jar.disabled").exists());
        assert_eq!(
            std::fs::read(inst.join("minecraft/mods/foo-2.0.jar.disabled")).unwrap(),
            new_bytes
        );
        // Failed SHA-1 leaves old jar untouched and no leftover `.part` files.
        assert_eq!(
            std::fs::read(inst.join("minecraft/mods/bar-1.0.jar")).unwrap(),
            keep_bytes
        );
        // Failed download (HTTP 500) also leaves the old jar byte-for-byte intact.
        assert_eq!(
            std::fs::read(inst.join("minecraft/mods/baz-1.0.jar")).unwrap(),
            baz_bytes
        );
        let leftovers: Vec<_> = std::fs::read_dir(inst.join("minecraft/mods"))
            .unwrap()
            .flatten()
            .filter(|e| e.file_name().to_string_lossy().ends_with(".part"))
            .collect();
        assert!(leftovers.is_empty());

        // Malware file must NEVER have been downloaded.
        assert!(
            recorded
                .lock()
                .unwrap()
                .iter()
                .all(|r| r.path != "/evil-2.0.jar")
        );

        // Provenance updated with new filename + SHA-1 and old key removed.
        let prov = public_mods(&inst);
        assert!(!prov.contains_key("foo-1.0.jar.disabled"));
        assert_eq!(
            prov.get("foo-2.0.jar.disabled").map(String::as_str),
            Some(format!("modrinth:proj-foo/2.0@{new_sha1}").as_str())
        );

        // OneClient detected as managed modpack.
        assert_eq!(
            detect_managed_modpack(&inst, "oneclient-1-21-4").as_deref(),
            Some("OneClient")
        );
    }

    #[tokio::test]
    async fn curseforge_missing_key_skips_gracefully_while_modrinth_updates_succeed() {
        let env = TempEnv::new("cf-skip");
        let inst = env.create_instance("cf-box", "1.21.4", "fabric");
        let cf_bytes = b"cf-only-jar";
        let cf_sha1 = sha1_of(cf_bytes);
        let mr_bytes = b"mr-mod-jar";
        let mr_sha1 = sha1_of(mr_bytes);
        let new_mr_sha1 = sha1_of(b"mr-mod-new-jar");
        std::fs::write(inst.join("minecraft/mods/cfmod-1.0.jar"), cf_bytes).unwrap();
        std::fs::write(inst.join("minecraft/mods/mrmod-1.0.jar"), mr_bytes).unwrap();
        record_public_mod(
            &inst,
            "cfmod-1.0.jar",
            "123456",
            None,
            Some("1.0"),
            "curseforge",
            Some(&cf_sha1),
        )
        .unwrap();

        let (base, recorded) = spawn_loopback({
            let mr_sha1 = mr_sha1.clone();
            let new_mr_sha1 = new_mr_sha1.clone();
            move |req| {
                if req.path == "/v2/version_files" && req.method == "POST" {
                    let body = serde_json::json!({
                        &mr_sha1: { "id": "mv1", "project_id": "proj-mr", "version_number": "1.0" }
                    });
                    return (200, "application/json", body.to_string().into_bytes());
                }
                if req.path == "/v2/version_files/update" && req.method == "POST" {
                    let body = serde_json::json!({
                        &mr_sha1: {
                            "id": "mv2",
                            "project_id": "proj-mr",
                            "version_number": "2.0",
                            "version_type": "release",
                            "loaders": ["fabric"],
                            "game_versions": ["1.21.4"],
                            "files": [{
                                "primary": true,
                                "filename": "mrmod-2.0.jar",
                                "url": "http://127.0.0.1:9/mrmod-2.0.jar",
                                "size": new_mr_sha1.len(),
                                "hashes": { "sha1": new_mr_sha1 }
                            }]
                        }
                    });
                    return (200, "application/json", body.to_string().into_bytes());
                }
                if req.path.starts_with("/v2/projects") {
                    let body = serde_json::json!([{ "id": "proj-mr", "title": "MR Mod" }]);
                    return (200, "application/json", body.to_string().into_bytes());
                }
                (500, "application/json", b"{}".to_vec())
            }
        });
        let mr_base = format!("{base}/v2");
        let cf_base = format!("{base}/v1");
        let eps = UpdateEndpoints {
            modrinth_api_base: &mr_base,
            curseforge_api_base: &cf_base,
        };
        let cf_cfg = CurseForgeConfig {
            enabled: true,
            api_key: None,
        };
        let res = check_content_updates_in(
            &env.root,
            "cf-box",
            "mods",
            Some(&cf_cfg),
            &clean_feed(),
            eps,
        )
        .await
        .unwrap();
        assert_eq!(res.updates.len(), 1);
        assert_eq!(res.updates[0].provider, UpdateProvider::Modrinth);
        assert_eq!(res.updates[0].new_filename, "mrmod-2.0.jar");
        assert_eq!(res.updates[0].display_name, "MR Mod");
        assert!(res.errors.is_empty());
        assert_eq!(res.skipped_no_cf_key_count, 1);
        assert!(
            recorded
                .lock()
                .unwrap()
                .iter()
                .all(|r| !r.path.starts_with("/v1/"))
        );
    }
}
