//! Official FTB modpack support (`https://api.feed-the-beast.com/v1/modpacks`).
//!
//! Public, keyless API endpoints used:
//!
//! - **popular** `GET {api}/public/modpack/popular/installs/20`
//! - **search** `GET {api}/public/modpack/search/20?term=<q>`
//! - **pack** `GET {api}/public/modpack/{id}`
//! - **version** `GET {api}/public/modpack/{id}/{version_id}`
//!
//! The list/search endpoints return FTB pack ids, so summaries are resolved by
//! fetching each pack detail. Installing a version resolves the Minecraft and
//! modloader targets and downloads every client file through the shared safe
//! pipeline: strict download-URL policy, atomic SHA-1 verified downloads,
//! Modgrade confirmed-malware blocking, optional CAS de-duplication and
//! `download-progress` events for the UI progress bar.

use std::path::{Path, PathBuf};
use std::sync::Arc;

use serde::{Deserialize, Serialize};
use tauri::AppHandle;
use twilight_downloader::{DownloadRequest, ParallelDownloader};

/// Official FTB modpacks API base.
pub(crate) const FTB_API_BASE: &str = "https://api.feed-the-beast.com/v1/modpacks/";

// ---- IPC response models -------------------------------------------------

/// One search / popular FTB pack card.
#[derive(Debug, Clone, Default, PartialEq, Eq, Serialize, Deserialize)]
pub struct FtbPackSummary {
    pub id: u64,
    pub name: String,
    pub slug: String,
    pub synopsis: String,
    /// FTB release channel: `release`, `beta`, `alpha`, ...
    #[serde(rename = "type", default)]
    pub pack_type: String,
    pub plays: u64,
    pub installs: u64,
    pub released: i64,
    pub updated: i64,
    pub icon_url: String,
}

/// A published pack version with its resolved environment.
#[derive(Debug, Clone, Default, PartialEq, Eq, Serialize, Deserialize)]
pub struct FtbVersion {
    pub id: u64,
    pub name: String,
    #[serde(rename = "type", default)]
    pub pack_type: String,
    pub released: i64,
    pub updated: i64,
    pub minecraft: String,
    /// Empty = vanilla; otherwise `forge`, `neoforge`, `fabric`, `quilt`.
    pub loader: String,
    pub loader_version: String,
    pub java_version: String,
    pub memory_min: u64,
    pub memory_recommended: u64,
}

/// Full FTB pack detail returned by `get_ftb_pack`.
#[derive(Debug, Clone, Default, PartialEq, Eq, Serialize, Deserialize)]
pub struct FtbPack {
    pub id: u64,
    pub name: String,
    pub slug: String,
    pub synopsis: String,
    pub description: String,
    #[serde(rename = "type", default)]
    pub pack_type: String,
    pub plays: u64,
    pub installs: u64,
    pub released: i64,
    pub updated: i64,
    pub icon_url: String,
    pub tags: Vec<String>,
    pub versions: Vec<FtbVersion>,
}

impl FtbPack {
    fn summary(&self) -> FtbPackSummary {
        FtbPackSummary {
            id: self.id,
            name: self.name.clone(),
            slug: self.slug.clone(),
            synopsis: self.synopsis.clone(),
            pack_type: self.pack_type.clone(),
            plays: self.plays,
            installs: self.installs,
            released: self.released,
            updated: self.updated,
            icon_url: self.icon_url.clone(),
        }
    }
}

// ---- API wire models -----------------------------------------------------

#[derive(Debug, Deserialize, Default)]
struct RawFtbIdList {
    #[serde(default)]
    packs: Option<Vec<u64>>,
}

#[derive(Debug, Deserialize, Default)]
struct RawFtbPack {
    #[serde(default)]
    id: u64,
    #[serde(default)]
    name: String,
    #[serde(default)]
    slug: String,
    #[serde(default)]
    description: String,
    #[serde(default)]
    synopsis: String,
    #[serde(rename = "type", default)]
    pack_type: String,
    #[serde(default)]
    released: i64,
    #[serde(default)]
    updated: i64,
    #[serde(default)]
    plays: u64,
    #[serde(default)]
    installs: u64,
    #[serde(default)]
    private: bool,
    #[serde(default)]
    tags: Vec<RawFtbTag>,
    #[serde(default)]
    art: Vec<RawFtbArt>,
    #[serde(default)]
    versions: Vec<RawFtbVersion>,
}

#[derive(Debug, Deserialize, Default)]
struct RawFtbTag {
    #[serde(default)]
    name: String,
}

#[derive(Debug, Deserialize, Default)]
struct RawFtbArt {
    #[serde(default)]
    url: String,
    #[serde(rename = "type", default)]
    kind: String,
    #[serde(default)]
    title: String,
}

#[derive(Debug, Deserialize, Default)]
struct RawFtbVersion {
    #[serde(default)]
    id: u64,
    #[serde(default)]
    name: String,
    #[serde(rename = "type", default)]
    pack_type: String,
    #[serde(default)]
    released: i64,
    #[serde(default)]
    updated: i64,
    #[serde(default)]
    private: bool,
    #[serde(default)]
    specs: RawFtbSpecs,
    #[serde(default)]
    targets: Vec<FtbTarget>,
}

#[derive(Debug, Deserialize, Default)]
struct RawFtbSpecs {
    #[serde(default)]
    minimum: u64,
    #[serde(default)]
    recommended: u64,
}

/// One `targets[]` entry (`game:minecraft=1.20.1`, `modloader:forge=47.2.0`,
/// `runtime:java=17.0.2+8`).
#[derive(Debug, Clone, Default, PartialEq, Eq, Deserialize)]
pub(crate) struct FtbTarget {
    #[serde(default)]
    pub(crate) name: String,
    #[serde(default)]
    pub(crate) version: String,
    #[serde(rename = "type", default)]
    pub(crate) kind: String,
}

/// Clean parsed version detail (`/public/modpack/{id}/{version_id}`).
#[derive(Debug, Clone, Default, Deserialize)]
pub(crate) struct FtbVersionDetail {
    #[serde(default)]
    pub(crate) id: u64,
    #[serde(default)]
    pub(crate) parent: u64,
    #[serde(default)]
    pub(crate) targets: Vec<FtbTarget>,
    #[serde(default)]
    pub(crate) files: Vec<FtbFileEntry>,
}

#[derive(Debug, Clone, Default, Deserialize)]
pub(crate) struct FtbFileEntry {
    #[serde(default)]
    pub(crate) path: String,
    #[serde(default)]
    pub(crate) name: String,
    #[serde(default)]
    pub(crate) url: String,
    #[serde(default)]
    pub(crate) mirrors: Vec<String>,
    #[serde(default)]
    pub(crate) sha1: String,
    #[serde(default)]
    pub(crate) hashes: RawFtbHashes,
    #[serde(default)]
    pub(crate) size: u64,
    #[serde(default)]
    pub(crate) serveronly: bool,
    #[serde(default)]
    pub(crate) optional: bool,
    #[serde(default)]
    pub(crate) curseforge: Option<serde_json::Value>,
}

#[derive(Debug, Clone, Default, Deserialize)]
pub(crate) struct RawFtbHashes {
    #[serde(default)]
    pub(crate) sha1: String,
}

/// Client file selected by the install plan.
#[derive(Debug, Clone, PartialEq, Eq)]
pub(crate) struct FtbPlannedFile {
    pub(crate) dest: PathBuf,
    pub(crate) display_name: String,
    pub(crate) sha1: String,
    pub(crate) size: u64,
    /// Validated candidate URLs: primary first, then mirrors.
    pub(crate) urls: Vec<String>,
    pub(crate) project_id: Option<String>,
}

/// Resolved Minecraft / loader / Java pins for one version.
#[derive(Debug, Clone, Default, PartialEq, Eq)]
pub(crate) struct ResolvedFtbLoader {
    pub(crate) minecraft: String,
    pub(crate) loader: Option<String>,
    pub(crate) loader_version: Option<String>,
    pub(crate) java_major: Option<i32>,
}

// ---- HTTP helpers --------------------------------------------------------

fn api_url(api_base: &str, path: &str) -> String {
    format!(
        "{}/{}",
        api_base.trim_end_matches('/'),
        path.trim_start_matches('/')
    )
}

fn ftb_http_client(user_agent: &str) -> reqwest::Client {
    reqwest::Client::builder()
        .user_agent(user_agent.to_owned())
        .redirect(twilight_downloader::safe_redirect_policy())
        .build()
        .unwrap_or_else(|_| {
            reqwest::Client::builder()
                .user_agent(user_agent.to_owned())
                .build()
                .unwrap_or_else(|_| reqwest::Client::new())
        })
}

async fn get_json(client: &reqwest::Client, url: &str) -> Result<serde_json::Value, String> {
    let response = client
        .get(url)
        .header(reqwest::header::ACCEPT, "application/json")
        .send()
        .await
        .map_err(|e| format!("FTB request failed: {e}"))?;
    if !response.status().is_success() {
        return Err(format!("FTB request failed ({}): {url}", response.status()));
    }
    response
        .json::<serde_json::Value>()
        .await
        .map_err(|e| format!("invalid FTB response: {e}"))
}

fn check_status(value: &serde_json::Value) -> Result<(), String> {
    if let Some(status) = value.get("status").and_then(serde_json::Value::as_str) {
        let status = status.trim();
        if !status.is_empty() && !status.eq_ignore_ascii_case("success") {
            return Err(format!("FTB API error: {status}"));
        }
    }
    Ok(())
}

fn parse_id_list(value: &serde_json::Value) -> Result<Vec<u64>, String> {
    check_status(value)?;
    let raw: RawFtbIdList = serde_json::from_value(value.clone())
        .map_err(|e| format!("invalid FTB pack list response: {e}"))?;
    raw.packs
        .ok_or_else(|| "FTB pack list response is missing `packs`".to_owned())
}

fn pick_icon_url(art: &[RawFtbArt]) -> String {
    art.iter()
        .find(|a| {
            !a.url.trim().is_empty()
                && (a.kind.eq_ignore_ascii_case("square") || a.title.eq_ignore_ascii_case("logo"))
        })
        .or_else(|| art.iter().find(|a| !a.url.trim().is_empty()))
        .map(|a| a.url.trim().to_owned())
        .unwrap_or_default()
}

fn parse_ftb_pack(value: &serde_json::Value) -> Result<FtbPack, String> {
    check_status(value)?;
    let raw: RawFtbPack = serde_json::from_value(value.clone())
        .map_err(|e| format!("invalid FTB modpack response: {e}"))?;
    if raw.id == 0 {
        return Err("FTB modpack response is missing an id".to_owned());
    }
    if raw.private {
        return Err("FTB modpack is private".to_owned());
    }
    let mut versions: Vec<FtbVersion> = raw
        .versions
        .into_iter()
        .filter(|version| !version.private)
        .map(version_from_raw)
        .collect();
    versions.sort_by(|a, b| {
        b.released
            .cmp(&a.released)
            .then_with(|| b.updated.cmp(&a.updated))
            .then_with(|| b.id.cmp(&a.id))
    });
    Ok(FtbPack {
        id: raw.id,
        name: raw.name.trim().to_owned(),
        slug: raw.slug.trim().to_owned(),
        synopsis: raw.synopsis.trim().to_owned(),
        description: raw.description,
        pack_type: raw.pack_type,
        plays: raw.plays,
        installs: raw.installs,
        released: raw.released,
        updated: raw.updated,
        icon_url: pick_icon_url(&raw.art),
        tags: raw
            .tags
            .into_iter()
            .map(|tag| tag.name.trim().to_owned())
            .filter(|name| !name.is_empty())
            .collect(),
        versions,
    })
}

fn version_from_raw(raw: RawFtbVersion) -> FtbVersion {
    let java_version = raw
        .targets
        .iter()
        .find(|t| {
            t.kind.trim().eq_ignore_ascii_case("runtime")
                && t.name.trim().eq_ignore_ascii_case("java")
        })
        .map(|t| t.version.trim().to_owned())
        .unwrap_or_default();
    let (minecraft, loader, loader_version) = match resolve_ftb_loader(&raw.targets) {
        Ok(resolved) => (
            resolved.minecraft,
            resolved.loader.unwrap_or_default(),
            resolved.loader_version.unwrap_or_default(),
        ),
        Err(_) => (String::new(), String::new(), String::new()),
    };
    FtbVersion {
        id: raw.id,
        name: raw.name.trim().to_owned(),
        pack_type: raw.pack_type,
        released: raw.released,
        updated: raw.updated,
        minecraft,
        loader,
        loader_version,
        java_version,
        memory_min: raw.specs.minimum,
        memory_recommended: raw.specs.recommended,
    }
}

async fn fetch_pack_with_client(client: &reqwest::Client, url: &str) -> Result<FtbPack, String> {
    let value = get_json(client, url).await?;
    parse_ftb_pack(&value)
}

async fn fetch_pack_summaries(
    client: &reqwest::Client,
    api_base: &str,
    ids: &[u64],
) -> Result<Vec<FtbPackSummary>, String> {
    if ids.is_empty() {
        return Ok(Vec::new());
    }
    let mut set = tokio::task::JoinSet::new();
    for (index, id) in ids.iter().copied().enumerate() {
        let client = client.clone();
        let url = api_url(api_base, &format!("public/modpack/{id}"));
        set.spawn(async move {
            let result = fetch_pack_with_client(&client, &url).await;
            (index, result)
        });
    }
    let mut slots: Vec<Option<FtbPackSummary>> = vec![None; ids.len()];
    while let Some(joined) = set.join_next().await {
        let Ok((index, result)) = joined else {
            continue;
        };
        if let Ok(pack) = result
            && let Some(slot) = slots.get_mut(index)
        {
            *slot = Some(pack.summary());
        }
    }
    let summaries: Vec<FtbPackSummary> = slots.into_iter().flatten().collect();
    if summaries.is_empty() {
        return Err("failed to load FTB modpack details".to_owned());
    }
    Ok(summaries)
}

/// `GET {api}/public/modpack/popular/installs/20`.
pub(crate) async fn fetch_ftb_popular_core(
    api_base: &str,
    user_agent: &str,
) -> Result<Vec<FtbPackSummary>, String> {
    let client = ftb_http_client(user_agent);
    let url = api_url(api_base, "public/modpack/popular/installs/20");
    let value = get_json(&client, &url).await?;
    let ids = parse_id_list(&value)?;
    fetch_pack_summaries(&client, api_base, &ids).await
}

/// `GET {api}/public/modpack/search/20?term=<q>`. An empty term falls back to
/// the popular installs list.
pub(crate) async fn search_ftb_core(
    api_base: &str,
    query: &str,
    user_agent: &str,
) -> Result<Vec<FtbPackSummary>, String> {
    let term = query.trim();
    if term.is_empty() {
        return fetch_ftb_popular_core(api_base, user_agent).await;
    }
    let client = ftb_http_client(user_agent);
    let url = reqwest::Url::parse_with_params(
        &api_url(api_base, "public/modpack/search/20"),
        &[("term", term)],
    )
    .map_err(|e| format!("invalid FTB search URL: {e}"))?;
    let value = get_json(&client, url.as_str()).await?;
    let ids = parse_id_list(&value)?;
    fetch_pack_summaries(&client, api_base, &ids).await
}

/// `GET {api}/public/modpack/{id}`.
pub(crate) async fn fetch_ftb_pack_core(
    api_base: &str,
    pack_id: u64,
    user_agent: &str,
) -> Result<FtbPack, String> {
    let client = ftb_http_client(user_agent);
    let url = api_url(api_base, &format!("public/modpack/{pack_id}"));
    fetch_pack_with_client(&client, &url).await
}

/// `GET {api}/public/modpack/{id}/{version_id}`.
pub(crate) async fn fetch_ftb_version_core(
    api_base: &str,
    pack_id: u64,
    version_id: u64,
    user_agent: &str,
) -> Result<FtbVersionDetail, String> {
    let client = ftb_http_client(user_agent);
    let url = api_url(api_base, &format!("public/modpack/{pack_id}/{version_id}"));
    let value = get_json(&client, &url).await?;
    parse_ftb_version_detail(&value, pack_id, version_id)
}

fn parse_ftb_version_detail(
    value: &serde_json::Value,
    expected_pack: u64,
    expected_version: u64,
) -> Result<FtbVersionDetail, String> {
    check_status(value)?;
    let detail: FtbVersionDetail = serde_json::from_value(value.clone())
        .map_err(|e| format!("invalid FTB version response: {e}"))?;
    if detail.parent != 0 && detail.parent != expected_pack {
        return Err(format!(
            "FTB version response belongs to pack {}, expected {expected_pack}",
            detail.parent
        ));
    }
    if detail.id != 0 && detail.id != expected_version {
        return Err(format!(
            "FTB version response id {} does not match requested {expected_version}",
            detail.id
        ));
    }
    Ok(detail)
}

// ---- Loader + install planning ------------------------------------------

fn normalize_ftb_loader(name: &str) -> Result<Option<String>, String> {
    let lower = name.trim().to_ascii_lowercase();
    let base = lower.strip_suffix("-loader").unwrap_or(&lower);
    match base {
        "" | "vanilla" | "none" | "minecraft" => Ok(None),
        "forge" | "neoforge" | "fabric" | "quilt" => Ok(Some(base.to_owned())),
        "neo-forge" | "neo_forge" => Ok(Some("neoforge".to_owned())),
        other => Err(format!("unsupported FTB modloader: {other}")),
    }
}

fn parse_java_major(version: &str) -> Option<i32> {
    let version = version.trim();
    if version.is_empty() {
        return None;
    }
    let mut parts = version.split('.');
    let first = parts.next()?;
    let major = if first == "1" {
        parts.next()?.parse::<i32>().ok()?
    } else {
        first.parse::<i32>().ok()?
    };
    (major > 0).then_some(major)
}

/// Resolves the explicit targets from an FTB version response. Missing
/// Minecraft target, conflicting modloaders and unknown loaders are errors.
pub(crate) fn resolve_ftb_loader(targets: &[FtbTarget]) -> Result<ResolvedFtbLoader, String> {
    let mut resolved = ResolvedFtbLoader::default();
    for target in targets {
        let kind = target.kind.trim().to_ascii_lowercase();
        let name = target.name.trim().to_ascii_lowercase();
        let version = target.version.trim();
        match kind.as_str() {
            "game" => {
                if (name.is_empty() || name == "minecraft") && !version.is_empty() {
                    resolved.minecraft = version.to_owned();
                }
            }
            "modloader" => {
                let Some(loader) = normalize_ftb_loader(&name)? else {
                    continue;
                };
                if let Some(existing) = resolved.loader.as_deref()
                    && existing != loader
                {
                    return Err(format!(
                        "FTB version declares multiple modloaders ({existing}, {loader})"
                    ));
                }
                resolved.loader = Some(loader);
                resolved.loader_version = (!version.is_empty()).then(|| version.to_owned());
            }
            "runtime" if name == "java" => {
                resolved.java_major = parse_java_major(version);
            }
            _ => {}
        }
    }
    if resolved.minecraft.is_empty() {
        return Err("FTB pack version has no Minecraft target".to_owned());
    }
    Ok(resolved)
}

fn has_control_chars(value: &str) -> bool {
    value.chars().any(char::is_control)
}

/// Joins an FTB `path` (`./mods/`, `./config/foo`) and `name` below `root`,
/// rejecting absolute paths, traversal components, separators in the file
/// name and control characters.
pub(crate) fn safe_ftb_dest(
    root: &Path,
    raw_path: &str,
    raw_name: &str,
) -> Result<PathBuf, String> {
    if has_control_chars(raw_name) {
        return Err(format!("invalid FTB file name: {raw_name:?}"));
    }
    let name = raw_name.trim();
    if name.is_empty() || name == "." || name == ".." || name.contains(['/', '\\', ':']) {
        return Err(format!("invalid FTB file name: {raw_name:?}"));
    }
    if has_control_chars(raw_path) {
        return Err(format!("unsafe FTB file directory: {raw_path:?}"));
    }
    let dir = raw_path.trim();
    if dir.contains(['\\', ':']) || dir.starts_with('/') {
        return Err(format!("unsafe FTB file directory: {raw_path:?}"));
    }
    let mut dest = root.to_path_buf();
    for segment in dir.split('/') {
        if segment.is_empty() || segment == "." {
            continue;
        }
        if segment == ".." {
            return Err(format!("unsafe FTB file directory: {raw_path:?}"));
        }
        dest.push(segment);
    }
    dest.push(name);
    Ok(dest)
}

fn is_sha1_hex(value: &str) -> bool {
    value.len() == 40 && value.bytes().all(|b| b.is_ascii_hexdigit())
}

fn ftb_file_sha1(file: &FtbFileEntry) -> Result<String, String> {
    let raw = if !file.sha1.trim().is_empty() {
        file.sha1.trim()
    } else {
        file.hashes.sha1.trim()
    };
    if !is_sha1_hex(raw) {
        return Err(format!(
            "FTB file {} is missing a valid SHA-1 hash",
            file.name.trim()
        ));
    }
    Ok(raw.to_ascii_lowercase())
}

fn ftb_file_urls(file: &FtbFileEntry) -> Result<Vec<String>, String> {
    let mut urls = Vec::new();
    let mut first_error: Option<String> = None;
    for candidate in std::iter::once(&file.url).chain(file.mirrors.iter()) {
        let candidate = candidate.trim();
        if candidate.is_empty() {
            continue;
        }
        match twilight_downloader::validate_download_url(candidate) {
            Ok(url) => {
                let normalized = url.to_string();
                if !urls.contains(&normalized) {
                    urls.push(normalized);
                }
            }
            Err(error) => {
                if first_error.is_none() {
                    first_error = Some(error);
                }
            }
        }
    }
    if urls.is_empty() {
        return Err(match first_error {
            Some(error) => format!(
                "FTB file {} has no allowed download URL: {error}",
                file.name.trim()
            ),
            None => format!("FTB file {} has no download URL", file.name.trim()),
        });
    }
    Ok(urls)
}

fn ftb_curse_project(file: &FtbFileEntry) -> Option<String> {
    let value = file.curseforge.as_ref()?.get("project")?;
    let project = value
        .as_str()
        .map(str::to_owned)
        .or_else(|| value.as_u64().map(|id| id.to_string()))?;
    let project = project.trim();
    (!project.is_empty()).then(|| project.to_owned())
}

/// Builds the download plan for the client files of one FTB version. Server
/// only and optional files are skipped (the UI does not offer optional
/// selection); every remaining file gets a safe destination, a mandatory
/// SHA-1 and at least one URL accepted by the shared URL policy.
pub(crate) fn build_ftb_install_plan(
    detail: &FtbVersionDetail,
    minecraft_dir: &Path,
) -> Result<Vec<FtbPlannedFile>, String> {
    let mut plan = Vec::new();
    for file in &detail.files {
        if file.serveronly || file.optional {
            continue;
        }
        let dest = safe_ftb_dest(minecraft_dir, &file.path, &file.name)?;
        let sha1 = ftb_file_sha1(file)?;
        let urls = ftb_file_urls(file)?;
        plan.push(FtbPlannedFile {
            dest,
            display_name: file.name.trim().to_owned(),
            sha1,
            size: file.size,
            urls,
            project_id: ftb_curse_project(file),
        });
    }
    Ok(plan)
}

/// Blocks installs when a planned file matches the confirmed-malware Modgrade
/// feed by SHA-1 or CurseForge project id. `None` (feed unavailable/offline)
/// keeps the install offline-safe.
pub(crate) fn enforce_ftb_modgrade(
    index: Option<&crate::modgrade::MalwareIndex>,
    files: &[FtbPlannedFile],
) -> Result<(), String> {
    let Some(index) = index else {
        return Ok(());
    };
    for file in files {
        if index.is_confirmed_malware_sha1(&file.sha1)
            || file
                .project_id
                .as_deref()
                .is_some_and(|id| index.is_confirmed_malware_project(id))
        {
            return Err(format!(
                "Modgrade confirmed malware for {}",
                file.display_name
            ));
        }
    }
    Ok(())
}

fn should_cas_link(path: &Path) -> bool {
    let ext = path
        .extension()
        .and_then(|e| e.to_str())
        .map(str::to_ascii_lowercase);
    matches!(ext.as_deref(), Some("jar" | "litemod" | "zip"))
}

/// Downloads every planned file with atomic SHA-1 verification. Mirrors are
/// tried as a second pass when the primary URL fails (already verified files
/// are skipped by the downloader). CAS ingestion happens for mod/archive
/// formats only.
pub(crate) async fn download_ftb_files_core(
    http: &reqwest::Client,
    files: &[FtbPlannedFile],
    cas_root: Option<&Path>,
    progress: Option<Arc<dyn Fn(twilight_downloader::DownloadProgress) + Send + Sync>>,
) -> Result<(), String> {
    if files.is_empty() {
        return Ok(());
    }
    let attempts = files
        .iter()
        .map(|file| file.urls.len())
        .max()
        .unwrap_or(1)
        .max(1);
    let mut last_error = String::new();
    for attempt in 0..attempts {
        let requests: Vec<DownloadRequest> = files
            .iter()
            .map(|file| {
                let url = file
                    .urls
                    .get(attempt)
                    .or_else(|| file.urls.last())
                    .cloned()
                    .unwrap_or_default();
                DownloadRequest {
                    url,
                    dest: file.dest.clone(),
                    sha1: Some(file.sha1.clone()),
                }
            })
            .collect();
        let downloader = ParallelDownloader::new(http.clone(), 4);
        let downloader = if let Some(progress) = &progress {
            let progress = progress.clone();
            downloader.with_progress(move |p| (progress.as_ref())(p))
        } else {
            downloader
        };
        match downloader.download_all(&requests).await {
            Ok(_) => {
                if let Some(cas_root) = cas_root {
                    for file in files {
                        if should_cas_link(&file.dest) {
                            crate::mods::cas_dedupe_dest(cas_root, &file.dest).await?;
                        }
                    }
                }
                return Ok(());
            }
            Err(error) => last_error = error.to_string(),
        }
    }
    Err(last_error)
}

// ---- Tauri commands ------------------------------------------------------

/// Lists popular FTB modpacks for the New Instance wizard.
#[tauri::command]
pub async fn discover_ftb() -> Result<Vec<FtbPackSummary>, String> {
    let ua = twilight_downloader::user_agent();
    fetch_ftb_popular_core(FTB_API_BASE, &ua).await
}

/// Searches FTB modpacks; an empty query returns the popular list.
#[tauri::command]
pub async fn search_ftb(query: String) -> Result<Vec<FtbPackSummary>, String> {
    let ua = twilight_downloader::user_agent();
    search_ftb_core(FTB_API_BASE, &query, &ua).await
}

/// Fetches one FTB pack detail including its published versions.
#[tauri::command]
pub async fn get_ftb_pack(pack_id: u64) -> Result<FtbPack, String> {
    let ua = twilight_downloader::user_agent();
    fetch_ftb_pack_core(FTB_API_BASE, pack_id, &ua).await
}

/// Installs one FTB pack version into `<instances>/<slug>`: resolves the
/// Minecraft and modloader targets, validates every client file path/URL/hash,
/// blocks Modgrade-confirmed malware, downloads through `twilight-downloader`
/// with progress events, optional CAS de-duplication, writes `instance.json`
/// and fetches the pack icon best-effort.
#[tauri::command]
pub async fn install_ftb_pack(
    app: AppHandle,
    pack_id: u64,
    version_id: u64,
    instance_name: Option<String>,
) -> Result<String, String> {
    let ua = twilight_downloader::user_agent();
    let (pack, detail) = tokio::try_join!(
        fetch_ftb_pack_core(FTB_API_BASE, pack_id, &ua),
        fetch_ftb_version_core(FTB_API_BASE, pack_id, version_id, &ua),
    )?;
    let resolved = resolve_ftb_loader(&detail.targets)?;
    let name = instance_name
        .map(|n| n.trim().to_owned())
        .filter(|n| !n.is_empty())
        .or_else(|| Some(pack.name.trim().to_owned()).filter(|n| !n.is_empty()))
        .unwrap_or_else(|| format!("FTB {pack_id}"));
    let id = crate::instances::slugify(&name);
    crate::instances::validate_instance_id(&id)?;
    let instances_dir = crate::instances::instances_root(&app).await?;
    let instance_dir = instances_dir.join(&id);
    if tokio::fs::try_exists(&instance_dir)
        .await
        .map_err(|e| e.to_string())?
    {
        return Err(format!("instance {id} already exists; pick another name"));
    }
    let minecraft_dir = instance_dir.join("minecraft");
    let plan = build_ftb_install_plan(&detail, &minecraft_dir)?;
    let feed = crate::modgrade::modgrade_malware_feed(app.clone())
        .await
        .ok()
        .map(|cached| crate::modgrade::MalwareIndex::from_feed(&cached.feed));
    enforce_ftb_modgrade(feed.as_ref(), &plan)?;

    tokio::fs::create_dir_all(&minecraft_dir)
        .await
        .map_err(|e| e.to_string())?;
    let emitter = crate::downloads::ProgressEmitter::new(&app, "ftb-install", "FTB install");
    emitter.set_stage("resolving".to_owned());
    emitter.emit(0, 1, 0, None, true);

    let cas_root = crate::mods::cas_root_if_enabled(&app).await?;
    let http = ftb_http_client(&ua);
    let progress: Arc<dyn Fn(twilight_downloader::DownloadProgress) + Send + Sync> = Arc::new(
        crate::downloads::parallel_progress_callback(emitter.clone()),
    );
    let total_bytes: u64 = plan.iter().map(|file| file.size).sum();
    emitter.set_stage("downloading".to_owned());
    emitter.emit(0, plan.len() as u64, 0, Some(total_bytes), true);
    if let Err(error) =
        download_ftb_files_core(&http, &plan, cas_root.as_deref(), Some(progress)).await
    {
        let _ = twilight_cas::unlink_or_remove_async(&instance_dir).await;
        return Err(error);
    }

    let meta = crate::instances::InstanceMeta {
        version: resolved.minecraft,
        name,
        loader: resolved.loader,
        loader_version: resolved.loader_version,
        compatible_java_majors: resolved.java_major.map(|major| vec![major]),
        ..crate::instances::InstanceMeta::default()
    };
    crate::instances::write_meta(&instance_dir, &meta).await?;
    let icon_url = (!pack.icon_url.trim().is_empty()).then_some(pack.icon_url.as_str());
    let _ = crate::icon_fetch::fetch_instance_icon(
        &app,
        &instance_dir,
        &id,
        icon_url,
        Some(&instance_dir),
    )
    .await;
    let files_done = plan.len() as u64;
    emitter.emit_complete(
        files_done,
        files_done,
        total_bytes,
        (total_bytes > 0).then_some(total_bytes),
    );
    crate::cas::maybe_auto_deduplicate(app);
    Ok(id)
}

#[cfg(test)]
mod tests {
    use super::*;
    use crate::modgrade::{AffectedFile, MalwareFeed, MalwareIndex, MalwareProject};
    use std::collections::HashMap;
    use std::io::{Read, Write};
    use std::net::TcpListener;
    use std::sync::Mutex;

    const UA: &str = "TwilightMC/0.2.0";

    fn sha1_hex(bytes: &[u8]) -> String {
        use sha1::{Digest, Sha1};
        let mut hasher = Sha1::new();
        hasher.update(bytes);
        twilight_downloader::to_hex(&hasher.finalize())
    }

    struct LoopbackServer {
        base: String,
        requests: Arc<Mutex<Vec<String>>>,
    }

    impl LoopbackServer {
        fn new(routes: Vec<(&str, u16, Vec<u8>)>, content_type: &'static str) -> Self {
            let listener = TcpListener::bind("127.0.0.1:0").unwrap();
            let base = format!("http://{}", listener.local_addr().unwrap());
            let map: HashMap<String, (u16, Vec<u8>)> = routes
                .into_iter()
                .map(|(path, status, body)| (path.to_owned(), (status, body)))
                .collect();
            let requests = Arc::new(Mutex::new(Vec::new()));
            let log = requests.clone();
            std::thread::spawn(move || {
                for mut stream in listener.incoming().flatten() {
                    let mut buf = [0u8; 16384];
                    let n = stream.read(&mut buf).unwrap_or(0);
                    if n == 0 {
                        continue;
                    }
                    let request = String::from_utf8_lossy(&buf[..n]).into_owned();
                    if let Ok(mut entries) = log.lock() {
                        entries.push(request.clone());
                    }
                    let target = request
                        .split_whitespace()
                        .nth(1)
                        .unwrap_or("/")
                        .split('?')
                        .next()
                        .unwrap_or("/");
                    let (status, body) = map
                        .get(target)
                        .cloned()
                        .unwrap_or((404, b"not found".to_vec()));
                    let reason = match status {
                        200 => "OK",
                        404 => "Not Found",
                        500 => "Internal Server Error",
                        _ => "Status",
                    };
                    let head = format!(
                        "HTTP/1.1 {status} {reason}\r\nContent-Type: {content_type}\r\nContent-Length: {}\r\nConnection: close\r\n\r\n",
                        body.len()
                    );
                    let _ = stream.write_all(head.as_bytes());
                    let _ = stream.write_all(&body);
                }
            });
            Self { base, requests }
        }

        fn json(routes: Vec<(&str, u16, String)>) -> Self {
            Self::new(
                routes
                    .into_iter()
                    .map(|(path, status, body)| (path, status, body.into_bytes()))
                    .collect(),
                "application/json",
            )
        }

        fn requests(&self) -> Vec<String> {
            self.requests.lock().unwrap().clone()
        }
    }

    fn pack_json(id: u64, name: &str, slug: &str, released: u64) -> String {
        serde_json::json!({
            "status": "success",
            "id": id,
            "name": name,
            "slug": slug,
            "description": "Long description",
            "synopsis": "Short synopsis",
            "type": "release",
            "released": released,
            "updated": released,
            "private": false,
            "plays": 42,
            "installs": 7,
            "tags": [{"id": 1, "name": "Tech"}],
            "art": [{"url": "https://cdn.example/icon.png", "type": "square", "title": "Logo"}],
            "versions": [{
                "id": 500,
                "name": "1.0.0",
                "type": "release",
                "released": released + 1,
                "updated": released + 1,
                "private": false,
                "specs": {"minimum": 4096, "recommended": 6144},
                "targets": [
                    {"id": -1, "name": "minecraft", "version": "1.18.2", "type": "game"},
                    {"id": -1, "name": "forge", "version": "40.1.84", "type": "modloader"},
                    {"id": -1, "name": "java", "version": "17.0.2+8", "type": "runtime"}
                ]
            }]
        })
        .to_string()
    }

    fn target(kind: &str, name: &str, version: &str) -> FtbTarget {
        FtbTarget {
            name: name.to_owned(),
            version: version.to_owned(),
            kind: kind.to_owned(),
        }
    }

    fn file_entry(path: &str, name: &str, url: &str, sha1: &str) -> FtbFileEntry {
        FtbFileEntry {
            path: path.to_owned(),
            name: name.to_owned(),
            url: url.to_owned(),
            sha1: sha1.to_owned(),
            size: 4,
            ..Default::default()
        }
    }

    #[tokio::test]
    async fn popular_resolves_ids_and_sends_twilight_agent() {
        let server = LoopbackServer::json(vec![
            (
                "/public/modpack/popular/installs/20",
                200,
                r#"{"status":"success","packs":[100,35],"count":2,"limit":20}"#.to_owned(),
            ),
            (
                "/public/modpack/100",
                200,
                pack_json(100, "Pack A", "pack-a", 10),
            ),
            (
                "/public/modpack/35",
                200,
                pack_json(35, "Pack B", "pack-b", 20),
            ),
        ]);
        let summaries = fetch_ftb_popular_core(&server.base, UA).await.unwrap();
        assert_eq!(summaries.len(), 2);
        assert_eq!(summaries[0].id, 100);
        assert_eq!(summaries[0].name, "Pack A");
        assert_eq!(summaries[0].synopsis, "Short synopsis");
        assert_eq!(summaries[0].icon_url, "https://cdn.example/icon.png");
        assert_eq!(summaries[0].plays, 42);
        assert_eq!(summaries[1].id, 35);

        let requests = server.requests();
        assert!(
            requests
                .iter()
                .any(|r| r.starts_with("GET /public/modpack/popular/installs/20 ")),
            "{requests:?}"
        );
        for request in &requests {
            let lower = request.to_ascii_lowercase();
            assert!(
                lower.contains("user-agent: twilightmc/0.2.0"),
                "missing TwilightMC UA: {request}"
            );
        }

        let pack = fetch_ftb_pack_core(&server.base, 100, UA).await.unwrap();
        assert_eq!(pack.name, "Pack A");
        assert_eq!(pack.tags, vec!["Tech".to_owned()]);
        assert_eq!(pack.versions.len(), 1);
        assert_eq!(pack.versions[0].minecraft, "1.18.2");
        assert_eq!(pack.versions[0].loader, "forge");
        assert_eq!(pack.versions[0].loader_version, "40.1.84");
        assert_eq!(pack.versions[0].java_version, "17.0.2+8");
        assert_eq!(pack.versions[0].memory_min, 4096);
    }

    #[tokio::test]
    async fn search_encodes_term_and_keeps_server_order() {
        let server = LoopbackServer::json(vec![
            (
                "/public/modpack/search/20",
                200,
                r#"{"status":"success","packs":[33,26],"curseforge":[999]}"#.to_owned(),
            ),
            (
                "/public/modpack/33",
                200,
                pack_json(33, "First", "first", 10),
            ),
            (
                "/public/modpack/26",
                200,
                pack_json(26, "Second", "second", 5),
            ),
        ]);
        let results = search_ftb_core(&server.base, "sky block", UA)
            .await
            .unwrap();
        assert_eq!(results.len(), 2);
        assert_eq!(results[0].id, 33);
        assert_eq!(results[1].id, 26);
        let requests = server.requests();
        let search = requests
            .iter()
            .find(|r| r.starts_with("GET /public/modpack/search/20?"))
            .expect("search endpoint requested");
        let line = search.lines().next().unwrap().to_ascii_lowercase();
        assert!(
            line.contains("term=sky+block") || line.contains("term=sky%20block"),
            "{line}"
        );
        assert!(
            search
                .to_ascii_lowercase()
                .contains("user-agent: twilightmc/0.2.0")
        );
    }

    #[tokio::test]
    async fn search_with_blank_query_uses_popular_endpoint() {
        let server = LoopbackServer::json(vec![
            (
                "/public/modpack/popular/installs/20",
                200,
                r#"{"status":"success","packs":[1]}"#.to_owned(),
            ),
            ("/public/modpack/1", 200, pack_json(1, "One", "one", 1)),
        ]);
        let results = search_ftb_core(&server.base, "   ", UA).await.unwrap();
        assert_eq!(results.len(), 1);
        assert_eq!(results[0].id, 1);
        assert!(
            server
                .requests()
                .iter()
                .any(|r| r.starts_with("GET /public/modpack/popular/installs/20 "))
        );
    }

    #[tokio::test]
    async fn version_detail_parses_targets_and_plans_only_client_files() {
        let sha_a = "A".repeat(40);
        let sha_cfg = "b".repeat(40);
        let version_body = serde_json::json!({
            "status": "success",
            "id": 12180,
            "parent": 35,
            "name": "3.7.0",
            "type": "release",
            "targets": [
                {"id": -1, "name": "minecraft", "version": "1.12.2", "type": "game"},
                {"id": -1, "name": "forge", "version": "14.23.5.2858", "type": "modloader"},
                {"id": -1, "name": "java", "version": "8.0.312+7", "type": "runtime"}
            ],
            "files": [
                {
                    "id": 1, "path": "./mods", "name": "a.jar",
                    "url": "https://edge.forgecdn.net/files/a.jar",
                    "mirrors": ["https://files.feed-the-beast.com/blob/a.jar"],
                    "sha1": sha_a,
                    "hashes": {"sha1": sha_a},
                    "size": 123, "clientonly": true, "serveronly": false, "optional": false,
                    "curseforge": {"project": "609977", "file": "4367610"}
                },
                {
                    "id": 2, "path": "./config/", "name": "b.cfg",
                    "url": "https://files.feed-the-beast.com/blob/b.cfg",
                    "mirrors": [],
                    "sha1": "",
                    "hashes": {"sha1": sha_cfg},
                    "size": 4, "clientonly": false, "serveronly": false, "optional": false
                },
                {
                    "id": 3, "path": "./mods", "name": "server.jar",
                    "url": "https://files.feed-the-beast.com/blob/server.jar",
                    "sha1": sha_a, "size": 5, "serveronly": true
                },
                {
                    "id": 4, "path": "./mods", "name": "optional.jar",
                    "url": "https://files.feed-the-beast.com/blob/optional.jar",
                    "sha1": sha_a, "size": 6, "optional": true
                }
            ]
        })
        .to_string();
        let server = LoopbackServer::json(vec![("/public/modpack/35/12180", 200, version_body)]);
        let detail = fetch_ftb_version_core(&server.base, 35, 12180, UA)
            .await
            .unwrap();
        let resolved = resolve_ftb_loader(&detail.targets).unwrap();
        assert_eq!(resolved.minecraft, "1.12.2");
        assert_eq!(resolved.loader.as_deref(), Some("forge"));
        assert_eq!(resolved.loader_version.as_deref(), Some("14.23.5.2858"));
        assert_eq!(resolved.java_major, Some(8));

        let minecraft_dir = Path::new("instance-root").join("minecraft");
        let plan = build_ftb_install_plan(&detail, &minecraft_dir).unwrap();
        assert_eq!(plan.len(), 2);
        assert_eq!(plan[0].dest, minecraft_dir.join("mods").join("a.jar"));
        assert_eq!(plan[0].sha1, sha_a.to_ascii_lowercase());
        assert_eq!(plan[0].size, 123);
        assert_eq!(
            plan[0].urls,
            vec![
                "https://edge.forgecdn.net/files/a.jar".to_owned(),
                "https://files.feed-the-beast.com/blob/a.jar".to_owned(),
            ]
        );
        assert_eq!(plan[0].project_id.as_deref(), Some("609977"));
        assert_eq!(plan[1].dest, minecraft_dir.join("config").join("b.cfg"));
        assert_eq!(plan[1].sha1, sha_cfg);
        assert_eq!(plan[1].project_id, None);
    }

    #[test]
    fn loader_resolution_covers_forge_fabric_neoforge_and_vanilla() {
        let forge = resolve_ftb_loader(&[
            target("game", "minecraft", "1.18.2"),
            target("modloader", "forge", "40.1.84"),
            target("runtime", "java", "17.0.2+8"),
        ])
        .unwrap();
        assert_eq!(forge.loader.as_deref(), Some("forge"));
        assert_eq!(forge.loader_version.as_deref(), Some("40.1.84"));
        assert_eq!(forge.java_major, Some(17));

        let fabric = resolve_ftb_loader(&[
            target("game", "minecraft", "1.20.1"),
            target("modloader", "fabric-loader", "0.15.11"),
        ])
        .unwrap();
        assert_eq!(fabric.loader.as_deref(), Some("fabric"));
        assert_eq!(fabric.loader_version.as_deref(), Some("0.15.11"));
        assert_eq!(fabric.java_major, None);

        let neoforge = resolve_ftb_loader(&[
            target("game", "minecraft", "1.21.1"),
            target("modloader", "neoforge", "21.1.80"),
        ])
        .unwrap();
        assert_eq!(neoforge.loader.as_deref(), Some("neoforge"));
        assert_eq!(neoforge.loader_version.as_deref(), Some("21.1.80"));

        let vanilla = resolve_ftb_loader(&[target("game", "minecraft", "1.20.1")]).unwrap();
        assert_eq!(vanilla.loader, None);
        assert_eq!(vanilla.loader_version, None);

        assert!(resolve_ftb_loader(&[]).is_err());
        assert!(
            resolve_ftb_loader(&[
                target("game", "minecraft", "1.20.1"),
                target("modloader", "liteloader", "1.0"),
            ])
            .is_err()
        );
        assert!(
            resolve_ftb_loader(&[
                target("game", "minecraft", "1.20.1"),
                target("modloader", "forge", "47.2.0"),
                target("modloader", "fabric", "0.15.11"),
            ])
            .is_err()
        );
    }

    #[test]
    fn safe_paths_reject_traversal_and_absolute_entries() {
        let root = Path::new("ftb-root");
        assert_eq!(
            safe_ftb_dest(root, "./mods/", "a.jar").unwrap(),
            root.join("mods").join("a.jar")
        );
        assert_eq!(
            safe_ftb_dest(root, "./", "pack.mcmeta").unwrap(),
            root.join("pack.mcmeta")
        );
        assert_eq!(
            safe_ftb_dest(root, "./config/sub dir", "b.cfg").unwrap(),
            root.join("config").join("sub dir").join("b.cfg")
        );
        for (path, name) in [
            ("../evil", "a.jar"),
            ("./mods/../../evil", "a.jar"),
            ("/etc", "passwd"),
            ("C:\\evil", "a.jar"),
            ("./mods", "../evil.jar"),
            ("./mods", "a/b.jar"),
            ("./mods", "a\\b.jar"),
            ("./mods", ""),
            ("./mods", ".."),
            ("./mods", "a.jar\n"),
        ] {
            assert!(
                safe_ftb_dest(root, path, name).is_err(),
                "{path:?}/{name:?} must be rejected"
            );
        }
    }

    #[test]
    fn plan_rejects_missing_hash_and_unsafe_urls_but_keeps_valid_mirror() {
        let root = Path::new("root");
        let sha = "c".repeat(40);

        let missing_hash = FtbVersionDetail {
            files: vec![file_entry(
                "./mods",
                "a.jar",
                "https://cdn.example/a.jar",
                "",
            )],
            ..Default::default()
        };
        assert!(
            build_ftb_install_plan(&missing_hash, root)
                .unwrap_err()
                .contains("SHA-1")
        );

        let bad_url = FtbVersionDetail {
            files: vec![file_entry(
                "./mods",
                "a.jar",
                "http://example.com/a.jar",
                &sha,
            )],
            ..Default::default()
        };
        assert!(
            build_ftb_install_plan(&bad_url, root)
                .unwrap_err()
                .contains("no allowed download URL")
        );

        let mut with_mirror = file_entry("./mods", "a.jar", "ftp://evil/a.jar", &sha);
        with_mirror.mirrors = vec!["https://cdn.example/a.jar".to_owned()];
        let plan = build_ftb_install_plan(
            &FtbVersionDetail {
                files: vec![with_mirror],
                ..Default::default()
            },
            root,
        )
        .unwrap();
        assert_eq!(plan.len(), 1);
        assert_eq!(plan[0].urls, vec!["https://cdn.example/a.jar".to_owned()]);
    }

    #[test]
    fn modgrade_confirmed_malware_blocks_by_sha1_or_project() {
        let bad_sha = "d".repeat(40);
        let feed = MalwareFeed {
            projects: vec![
                MalwareProject {
                    id: "999".to_owned(),
                    confirmed: true,
                    affected_files: vec![AffectedFile {
                        sha1: bad_sha.clone(),
                        ..Default::default()
                    }],
                    ..Default::default()
                },
                MalwareProject {
                    id: "1234".to_owned(),
                    confirmed: true,
                    ..Default::default()
                },
            ],
            ..Default::default()
        };
        let index = MalwareIndex::from_feed(&feed);
        let base = FtbPlannedFile {
            dest: PathBuf::from("mods/a.jar"),
            display_name: "a.jar".to_owned(),
            sha1: bad_sha,
            size: 10,
            urls: vec!["https://cdn.example/a.jar".to_owned()],
            project_id: None,
        };
        assert!(
            enforce_ftb_modgrade(Some(&index), std::slice::from_ref(&base))
                .unwrap_err()
                .contains("Modgrade confirmed malware")
        );
        let mut by_project = base.clone();
        by_project.sha1 = "e".repeat(40);
        by_project.project_id = Some("1234".to_owned());
        assert!(enforce_ftb_modgrade(Some(&index), &[by_project]).is_err());
        let clean = FtbPlannedFile {
            sha1: "f".repeat(40),
            project_id: Some("555".to_owned()),
            ..base.clone()
        };
        assert!(enforce_ftb_modgrade(Some(&index), std::slice::from_ref(&clean)).is_ok());
        assert!(enforce_ftb_modgrade(None, &[base]).is_ok());
    }

    fn temp_dir(tag: &str) -> PathBuf {
        use std::sync::atomic::{AtomicU64, Ordering};
        static COUNTER: AtomicU64 = AtomicU64::new(0);
        let n = COUNTER.fetch_add(1, Ordering::Relaxed);
        let dir =
            std::env::temp_dir().join(format!("twilight-ftb-{tag}-{}-{n}", std::process::id()));
        std::fs::create_dir_all(&dir).unwrap();
        dir
    }

    fn count_files(dir: &Path) -> usize {
        let Ok(entries) = std::fs::read_dir(dir) else {
            return 0;
        };
        entries
            .flatten()
            .map(|entry| {
                let path = entry.path();
                if path.is_dir() { count_files(&path) } else { 1 }
            })
            .sum()
    }

    #[tokio::test]
    async fn download_verifies_hashes_falls_back_to_mirrors_and_dedupes_cas() {
        let jar_bytes = b"jar-bytes".to_vec();
        let cfg_bytes = b"config-bytes".to_vec();
        let server = LoopbackServer::new(
            vec![
                ("/files/a.jar", 200, jar_bytes.clone()),
                ("/files/b.cfg", 200, cfg_bytes.clone()),
                ("/mirror/a.jar", 200, jar_bytes.clone()),
            ],
            "application/octet-stream",
        );
        let root = temp_dir("download");
        let cas_root = root.join("cas");
        std::fs::create_dir_all(&cas_root).unwrap();
        let minecraft_dir = root.join("instance").join("minecraft");
        let client = ftb_http_client(UA);

        // Primary + config both work; jar is also ingested into the CAS.
        let files = vec![
            FtbPlannedFile {
                dest: minecraft_dir.join("mods").join("a.jar"),
                display_name: "a.jar".to_owned(),
                sha1: sha1_hex(&jar_bytes),
                size: jar_bytes.len() as u64,
                urls: vec![format!("{}/files/a.jar", server.base)],
                project_id: None,
            },
            FtbPlannedFile {
                dest: minecraft_dir.join("config").join("b.cfg"),
                display_name: "b.cfg".to_owned(),
                sha1: sha1_hex(&cfg_bytes),
                size: cfg_bytes.len() as u64,
                urls: vec![format!("{}/files/b.cfg", server.base)],
                project_id: None,
            },
        ];
        download_ftb_files_core(&client, &files, Some(&cas_root), None)
            .await
            .unwrap();
        assert_eq!(
            std::fs::read(minecraft_dir.join("mods").join("a.jar")).unwrap(),
            jar_bytes
        );
        assert_eq!(
            std::fs::read(minecraft_dir.join("config").join("b.cfg")).unwrap(),
            cfg_bytes
        );
        assert!(
            count_files(&cas_root) > 0,
            "jar should be ingested into the CAS"
        );

        // Primary URL 404s; the second pass succeeds from the mirror.
        let mirror_file = FtbPlannedFile {
            dest: minecraft_dir.join("mods").join("mirrored.jar"),
            display_name: "mirrored.jar".to_owned(),
            sha1: sha1_hex(&jar_bytes),
            size: jar_bytes.len() as u64,
            urls: vec![
                format!("{}/missing/a.jar", server.base),
                format!("{}/mirror/a.jar", server.base),
            ],
            project_id: None,
        };
        download_ftb_files_core(&client, &[mirror_file], None, None)
            .await
            .unwrap();
        assert_eq!(
            std::fs::read(minecraft_dir.join("mods").join("mirrored.jar")).unwrap(),
            jar_bytes
        );

        // Wrong bytes must fail hash verification and leave no destination.
        let mismatch = FtbPlannedFile {
            dest: minecraft_dir.join("mods").join("bad.jar"),
            display_name: "bad.jar".to_owned(),
            sha1: "0".repeat(40),
            size: 4,
            urls: vec![format!("{}/files/a.jar", server.base)],
            project_id: None,
        };
        let error = download_ftb_files_core(&client, &[mismatch], None, None)
            .await
            .unwrap_err();
        assert!(error.contains("sha1 mismatch"), "{error}");
        assert!(!minecraft_dir.join("mods").join("bad.jar").exists());

        let _ = std::fs::remove_dir_all(&root);
    }
}
