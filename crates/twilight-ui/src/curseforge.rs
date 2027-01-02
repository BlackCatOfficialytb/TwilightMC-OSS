// CurseForge v1 browser bridge: mod search for one game version + loader
// (personal API key from Settings) and a verified install of a hit's `.jar`
// artifact into an instance's `minecraft/mods` directory. Files blocked for
// distribution carry no download URL — the UI falls back to "Open in Browser"
// plus the manual `.jar` import instead of downloading.

use std::time::Duration;

use serde::Serialize;
use tauri::AppHandle;
use twilight_downloader::{DownloadRequest, ParallelDownloader};

use crate::accounts::{load_settings, settings_path};
use crate::devmode::redact_secret;
use crate::instances::{instances_root, validate_instance_id};
use crate::modpack::{CF_API_BASE, curse_file_name};
use crate::mods::mods_dir;

/// One search hit of the CurseForge mods browser.
#[derive(Debug, Clone, PartialEq, Serialize)]
pub struct CurseSearchResult {
    pub project_id: u64,
    pub title: String,
    pub description: String,
    /// CDN thumbnail URL; empty string when the project has no artwork.
    pub icon_url: String,
    /// First screenshot thumbnail, when the project publishes one.
    pub screenshot_url: String,
    pub downloads: u64,
    pub author: String,
    /// Project page on curseforge.com (the "Open in Browser" fallback target).
    pub website_url: String,
    /// Primary `.jar` artifact of the hit. An empty `download_url` means the
    /// file is blocked for distribution — manual fallback required.
    pub download_url: String,
    pub file_name: String,
    pub sha1: Option<String>,
    /// Game versions from `gameVersions`, for `show_incompatible` gating.
    pub game_versions: Vec<String>,
    /// `false` when exact `mc_version` + active `loader` don't match.
    pub compatible: bool,
}

/// Numeric `modLoaderType` the v1 search endpoint expects (Forge=1,
/// Fabric=4, Quilt=5, NeoForge=6); `None` = vanilla (no loader pin).
pub(crate) fn loader_id(loader: &str) -> Option<u8> {
    match loader.trim().to_ascii_lowercase().as_str() {
        "forge" => Some(1),
        "fabric" => Some(4),
        "quilt" => Some(5),
        "neoforge" => Some(6),
        _ => None,
    }
}

fn str_field(hit: &serde_json::Value, field: &str) -> String {
    hit.get(field)
        .and_then(serde_json::Value::as_str)
        .unwrap_or_default()
        .to_owned()
}

/// SHA-1 of one `latestFiles` entry (`hashes[].algo` 1 = SHA-1, 2 = MD5).
pub(crate) fn entry_sha1(file: &serde_json::Value) -> Option<String> {
    file.get("hashes")?
        .as_array()?
        .iter()
        .find(|h| h.get("algo") == Some(&serde_json::Value::from(1)))
        .and_then(|h| h.get("value"))
        .and_then(serde_json::Value::as_str)
        .map(str::to_owned)
}

/// (downloadUrl, fileName, sha1) of the newest distributable `latestFiles`
/// entry; `None` = every file is blocked for distribution or unusable.
fn pick_primary_file(hit: &serde_json::Value) -> Option<(String, String, Option<String>)> {
    let files = hit.get("latestFiles")?.as_array()?;
    for file in files {
        if file.get("isAvailable") == Some(&serde_json::Value::Bool(false)) {
            continue;
        }
        let url = file
            .get("downloadUrl")
            .and_then(serde_json::Value::as_str)
            .unwrap_or_default();
        if !url.starts_with("https://") {
            continue;
        }
        let file_name = str_field(file, "fileName");
        if file_name.is_empty() {
            continue;
        }
        return Some((url.to_owned(), file_name, entry_sha1(file)));
    }
    None
}

/// Flattens a `/mods/search` response's data hits into browser rows. Hits
/// without a distributable file keep their metadata but carry an empty
/// `download_url` (the blocked-distribution marker).
pub(crate) fn parse_search_hits(raw: &serde_json::Value) -> Vec<CurseSearchResult> {
    raw.get("data")
        .and_then(|hits| hits.as_array())
        .map(|hits| hits.iter().filter_map(parse_hit).collect())
        .unwrap_or_default()
}

fn parse_hit(hit: &serde_json::Value) -> Option<CurseSearchResult> {
    let (download_url, file_name, sha1) = pick_primary_file(hit).unwrap_or_default();
    Some(CurseSearchResult {
        project_id: hit.get("id")?.as_u64()?,
        title: str_field(hit, "name"),
        description: str_field(hit, "summary"),
        icon_url: hit
            .pointer("/logo/thumbnailUrl")
            .and_then(serde_json::Value::as_str)
            .unwrap_or_default()
            .to_owned(),
        screenshot_url: hit
            .pointer("/screenshots/0/thumbnailUrl")
            .or_else(|| hit.pointer("/screenshots/0/url"))
            .and_then(serde_json::Value::as_str)
            .unwrap_or_default()
            .to_owned(),
        downloads: hit
            .get("downloadCount")
            .and_then(serde_json::Value::as_u64)
            .unwrap_or_default(),
        author: hit
            .pointer("/authors/0/name")
            .and_then(serde_json::Value::as_str)
            .unwrap_or_default()
            .to_owned(),
        website_url: hit
            .pointer("/links/websiteUrl")
            .and_then(serde_json::Value::as_str)
            .unwrap_or_default()
            .to_owned(),
        download_url,
        file_name,
        sha1,
        game_versions: hit
            .get("gameVersions")
            .and_then(serde_json::Value::as_array)
            .map(|items| {
                items
                    .iter()
                    .filter_map(serde_json::Value::as_str)
                    .map(str::to_owned)
                    .collect()
            })
            .unwrap_or_default(),
        compatible: true,
    })
}

/// One downloadable (or blocked) file of a CurseForge project. Worlds expose
/// every published file so the inspector can offer a real version dropdown.
#[derive(Debug, Clone, PartialEq, Serialize)]
pub struct CurseFileOption {
    pub file_id: u64,
    pub display_name: String,
    pub file_name: String,
    /// Empty when the author blocked third-party distribution.
    pub download_url: String,
    /// ISO-8601 upload date; also the sort key (newest first).
    pub file_date: String,
    pub game_versions: Vec<String>,
    /// CurseForge release type: 1 = release, 2 = beta, 3 = alpha.
    pub release_type: u8,
    /// `false` when exact `mc_version` + active `loader` don't match.
    pub compatible: bool,
}

/// Flattens a `/mods/{id}/files` response into newest-first file options.
pub(crate) fn parse_curseforge_files(raw: &serde_json::Value) -> Vec<CurseFileOption> {
    let mut files = raw
        .get("data")
        .and_then(|hits| hits.as_array())
        .map(|hits| {
            hits.iter()
                .filter_map(|file| {
                    Some(CurseFileOption {
                        file_id: file.get("id")?.as_u64()?,
                        display_name: str_field(file, "displayName"),
                        file_name: str_field(file, "fileName"),
                        download_url: str_field(file, "downloadUrl"),
                        file_date: str_field(file, "fileDate"),
                        game_versions: file
                            .get("gameVersions")
                            .and_then(|v| v.as_array())
                            .map(|versions| {
                                versions
                                    .iter()
                                    .filter_map(|v| v.as_str())
                                    .map(str::to_owned)
                                    .collect()
                            })
                            .unwrap_or_default(),
                        release_type: file
                            .get("releaseType")
                            .and_then(|v| v.as_u64())
                            .unwrap_or(1) as u8,
                        compatible: true,
                    })
                })
                .collect::<Vec<_>>()
        })
        .unwrap_or_default();
    files.sort_by(|a, b| b.file_date.cmp(&a.file_date));
    files
}

/// Descriptive message for a non-2xx CurseForge response. The v1 API reports
/// `{"error": "..."}` (sometimes nested as `{"error": {...}}`); surface that
/// detail plus an actionable hint for the auth failures users hit most.
pub(crate) fn curseforge_error_message(status: reqwest::StatusCode, body: &str) -> String {
    let detail = serde_json::from_str::<serde_json::Value>(body)
        .ok()
        .and_then(|raw| {
            let error = raw.get("error")?;
            if let Some(message) = error.as_str() {
                return Some(message.to_owned());
            }
            error
                .get("message")
                .and_then(serde_json::Value::as_str)
                .map(str::to_owned)
        })
        .filter(|message| !message.trim().is_empty());
    let detail = detail
        .map(|message| format!(": {message}"))
        .unwrap_or_default();
    match status.as_u16() {
        401 => format!(
            "CurseForge rejected the API key (HTTP 401). Check the key in Settings → General{detail}"
        ),
        403 => format!(
            "CurseForge denied access (HTTP 403). Make sure this API key was approved for the \
             CurseForge API and is pasted without extra spaces{detail}"
        ),
        404 => format!("CurseForge returned HTTP 404 for this search{detail}"),
        _ => format!(
            "CurseForge request failed (HTTP {}){detail}",
            status.as_u16()
        ),
    }
}

/// Reads the explicit CurseForge toggle from a serialized settings object.
/// Files written before the toggle existed are treated as enabled so an
/// existing API key keeps working; an explicit `false` always wins.
pub(crate) fn curseforge_enabled_in(settings: &serde_json::Value) -> bool {
    settings
        .get("curseforge_enabled")
        .and_then(serde_json::Value::as_bool)
        .unwrap_or(true)
}

/// Loads the key and the enabled toggle together so callers can skip every
/// network call when CurseForge is disabled in Settings.
pub(crate) async fn curseforge_settings(app: &AppHandle) -> Result<(String, bool), String> {
    let settings = load_settings(&settings_path(app).await?).await;
    let value = serde_json::to_value(&settings).map_err(|e| e.to_string())?;
    let enabled = curseforge_enabled_in(&value);
    let key = settings.curseforge_api_key.unwrap_or_default();
    Ok((key, enabled))
}

/// Searches CurseForge projects (gameId 432) for one game version + loader
/// using the personal API key from Settings. `class_id` selects the project
/// class: 6 = mods, 12 = resource packs, 6552 = shaders, 17 = worlds,
/// 4471 = modpacks. Keyless users stay on the Modrinth flow — the UI shows
/// the manual fallback instead.
#[tauri::command]
pub async fn search_curseforge_mods(
    app: AppHandle,
    query: String,
    game_version: String,
    loader: String,
    class_id: Option<u32>,
    show_incompatible: Option<bool>,
) -> Result<Vec<CurseSearchResult>, String> {
    let (key, enabled) = curseforge_settings(&app).await?;
    if !enabled {
        return Err("CurseForge is disabled in Settings".to_owned());
    }
    search_curseforge_mods_core(
        CF_API_BASE,
        key.trim(),
        &query,
        &game_version,
        &loader,
        class_id,
        show_incompatible.unwrap_or(false),
    )
    .await
}

/// AppHandle-free core of [`search_curseforge_mods`] for hermetic tests.
///
/// `class_id`: CurseForge Minecraft classes - 6 mods, 12 resource packs,
/// 6552 shaders, 17 worlds, 4471 modpacks (default 6 mods); `modLoaderType`
/// is only pinned for mods (class 6), never for packs/shaders/worlds/modpacks.
pub(crate) async fn search_curseforge_mods_core(
    api_base: &str,
    api_key: &str,
    query: &str,
    game_version: &str,
    loader: &str,
    class_id: Option<u32>,
    show_incompatible: bool,
) -> Result<Vec<CurseSearchResult>, String> {
    if api_key.is_empty() {
        return Err("no CurseForge API key configured".to_owned());
    }
    let class_id = class_id.unwrap_or(6);
    let game_version = game_version.trim();
    let first = curseforge_search_once(
        api_base,
        api_key,
        query,
        game_version,
        loader,
        class_id,
        show_incompatible,
    )
    .await;
    // Unknown/snapshot `gameVersion`s must not throw: retry once without the
    // strict version pin or return a graceful empty list.
    match first {
        Ok(hits) if !hits.is_empty() => Ok(hits),
        Ok(hits) => {
            if game_version.is_empty() || show_incompatible {
                Ok(hits)
            } else {
                curseforge_search_once(
                    api_base,
                    api_key,
                    query,
                    "",
                    loader,
                    class_id,
                    show_incompatible,
                )
                .await
                .or(Ok(Vec::new()))
            }
        }
        Err(err) => {
            // A snapshot/unindexed `gameVersion` may 400, but auth/key errors
            // must not be hidden: don't retry those without the version pin.
            if game_version.is_empty() || show_incompatible || is_auth_or_key_error(&err) {
                Err(err)
            } else {
                curseforge_search_once(
                    api_base,
                    api_key,
                    query,
                    "",
                    loader,
                    class_id,
                    show_incompatible,
                )
                .await
                .or(Ok(Vec::new()))
            }
        }
    }
}

/// Auth/key errors are never hidden by a no-`gameVersion` retry.
fn is_auth_or_key_error(message: &str) -> bool {
    let m = message.to_ascii_lowercase();
    m.contains("http 401")
        || m.contains("http 403")
        || m.contains("api key")
        || m.contains("no curseforge api key")
        || m.contains("x-api-key")
}

/// Valid `/v1/mods/search` URL for one CurseForge search request.
pub(crate) fn curseforge_search_url(
    api_base: &str,
    query: &str,
    game_version: &str,
    loader: &str,
    class_id: u32,
    show_incompatible: bool,
) -> Result<String, String> {
    let mut params = vec![
        ("gameId", "432".to_owned()),
        ("classId", class_id.to_string()),
        ("searchFilter", query.trim().to_owned()),
        ("pageSize", "40".to_owned()),
        // sortField 2 = Popularity, descending: most-installed first
        ("sortField", "2".to_owned()),
        ("sortOrder", "desc".to_owned()),
    ];
    // packs/shaders/worlds/modpacks aren't mod-loader-specific: a loader pin
    // would filter every hit out; `show_incompatible` drops the version pin.
    if class_id == 6
        && !show_incompatible
        && let Some(id) = loader_id(loader)
    {
        params.push(("modLoaderType", id.to_string()));
    }
    if !show_incompatible && !game_version.trim().is_empty() {
        params.push(("gameVersion", game_version.trim().to_owned()));
    }
    reqwest::Url::parse_with_params(format!("{api_base}/mods/search").as_str(), &params)
        .map(|u| u.to_string())
        .map_err(|e| e.to_string())
}

/// One CurseForge `/mods/search` request + graceful parse.
async fn curseforge_search_once(
    api_base: &str,
    api_key: &str,
    query: &str,
    game_version: &str,
    loader: &str,
    class_id: u32,
    show_incompatible: bool,
) -> Result<Vec<CurseSearchResult>, String> {
    let url = curseforge_search_url(
        api_base,
        query,
        game_version,
        loader,
        class_id,
        show_incompatible,
    )
    .map_err(|e| redact_secret(&e, api_key))?;
    let url = reqwest::Url::parse(&url).map_err(|e| redact_secret(&e.to_string(), api_key))?;
    let client = reqwest::Client::new();
    // 429/503 are transient; retry_request caps the budget and the delay.
    let request_client = &client;
    let request_url = &url;
    let resp = crate::net::retry_request(crate::net::MAX_ATTEMPTS, || async move {
        request_client
            .get(request_url.clone())
            .header("x-api-key", api_key)
            .header(reqwest::header::ACCEPT, "application/json")
            .header(reqwest::header::USER_AGENT, crate::modrinth::client_ua())
            .send()
            .await
            .map_err(|e| e.to_string())
    })
    .await
    .map_err(|e| redact_secret(&e, api_key))?;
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
    let raw: serde_json::Value =
        serde_json::from_str(&body).map_err(|e| redact_secret(&e.to_string(), api_key))?;
    let mut hits = parse_search_hits(&raw);
    // A strict search already pinned gameVersion/loader server-side, so its
    // answer is authoritative. `gameVersions` only describes the latest file
    // and lags behind a valid match (snapshots, newly promoted versions, or a
    // compatible older file), so re-filtering on it drops real results. Keep
    // the local comparison only to dim rows in `show_incompatible` mode,
    // where the request omits the version pin; a missing list stays unknown
    // rather than incompatible.
    for hit in &mut hits {
        hit.compatible = !show_incompatible
            || game_version.trim().is_empty()
            || hit.game_versions.is_empty()
            || crate::modrinth::version_matches(game_version, &hit.game_versions);
    }
    Ok(hits)
}

// ---------------------------------------------------------------------------
// Batch preview (CurseForge queue): resolve a project + its required deps
// ---------------------------------------------------------------------------

/// GET `/v1/mods/{id}` -> `data`.
pub(crate) async fn fetch_curseforge_mod(
    api_base: &str,
    api_key: &str,
    mod_id: u64,
) -> Result<serde_json::Value, String> {
    let url = format!("{}/mods/{mod_id}", api_base.trim_end_matches('/'));
    cf_get_json(api_base, api_key, &url)
        .await
        .map(|raw| raw.get("data").cloned().unwrap_or(serde_json::Value::Null))
}

/// GET `/v1/mods/{id}/files` raw `data`; `gameVersion` + `modLoaderType` are
/// sent only when a strict compatible pick is wanted.
pub(crate) async fn fetch_curseforge_files_raw(
    api_base: &str,
    api_key: &str,
    mod_id: u64,
    game_version: &str,
    loader: &str,
    show_incompatible: bool,
) -> Result<Vec<serde_json::Value>, String> {
    let base = api_base.trim_end_matches('/');
    let mut params: Vec<(String, String)> = vec![("pageSize".to_owned(), "50".to_owned())];
    // pin only when strict; unknown versions must not throw
    if !show_incompatible && !game_version.trim().is_empty() {
        params.push(("gameVersion".to_owned(), game_version.trim().to_owned()));
    }
    if !show_incompatible && class_mod_loader_pin(loader).is_some() {
        params.push((
            "modLoaderType".to_owned(),
            class_mod_loader_pin(loader).unwrap(),
        ));
    }
    let url =
        reqwest::Url::parse_with_params(format!("{base}/mods/{mod_id}/files").as_str(), &params)
            .map_err(|e| e.to_string())?;
    let raw = cf_get_json(api_base, api_key, url.as_str()).await?;
    Ok(raw
        .get("data")
        .and_then(serde_json::Value::as_array)
        .cloned()
        .unwrap_or_default())
}

/// `modLoaderType` for the mods class only.
fn class_mod_loader_pin(loader: &str) -> Option<String> {
    loader_id(loader).map(|id| id.to_string())
}

/// GET `/v1/mods/{id}/files/{file}` -> `data`.
pub(crate) async fn fetch_curseforge_file(
    api_base: &str,
    api_key: &str,
    mod_id: u64,
    file_id: u64,
) -> Result<serde_json::Value, String> {
    let url = format!(
        "{}/mods/{mod_id}/files/{file_id}",
        api_base.trim_end_matches('/')
    );
    cf_get_json(api_base, api_key, &url)
        .await
        .map(|raw| raw.get("data").cloned().unwrap_or(serde_json::Value::Null))
}

async fn cf_get_json(
    api_base: &str,
    api_key: &str,
    url: &str,
) -> Result<serde_json::Value, String> {
    let _ = api_base;
    let resp = reqwest::Client::new()
        .get(url)
        .header("x-api-key", api_key)
        .header(reqwest::header::ACCEPT, "application/json")
        .header(reqwest::header::USER_AGENT, crate::modrinth::client_ua())
        .send()
        .await
        .map_err(|e| e.to_string())?;
    let status = resp.status();
    let body = resp.text().await.map_err(|e| e.to_string())?;
    if !status.is_success() {
        return Err(redact_secret(
            &curseforge_error_message(status, &body),
            api_key,
        ));
    }
    serde_json::from_str(&body).map_err(|e| redact_secret(&e.to_string(), api_key))
}

fn cf_num(entry: &serde_json::Value, key: &str) -> Option<u64> {
    entry.get(key).and_then(serde_json::Value::as_u64)
}

fn cf_str<'a>(entry: &'a serde_json::Value, key: &str) -> &'a str {
    entry
        .get(key)
        .and_then(serde_json::Value::as_str)
        .unwrap_or_default()
}

fn cf_game_versions(entry: &serde_json::Value) -> Vec<String> {
    entry
        .get("gameVersions")
        .and_then(serde_json::Value::as_array)
        .map(|v| {
            v.iter()
                .filter_map(|x| x.as_str().map(str::to_owned))
                .collect()
        })
        .unwrap_or_default()
}

fn cf_sha1(entry: &serde_json::Value) -> Option<String> {
    entry
        .get("hashes")
        .and_then(serde_json::Value::as_array)
        .and_then(|h| {
            h.iter()
                .find(|x| x.get("algo").and_then(serde_json::Value::as_u64) == Some(1))
        })
        .and_then(|x| x.get("value").and_then(serde_json::Value::as_str))
        .map(str::to_owned)
}

fn cf_required_dependencies(entry: &serde_json::Value) -> Vec<u64> {
    entry
        .get("dependencies")
        .and_then(serde_json::Value::as_array)
        .map(|deps| {
            deps.iter()
                .filter(|d| d.get("relationType").and_then(serde_json::Value::as_u64) == Some(3))
                .filter_map(|d| cf_num(d, "modId"))
                .collect()
        })
        .unwrap_or_default()
}

fn cf_pick_raw<'a>(
    files: &'a [serde_json::Value],
    game_version: &str,
    loader: &str,
) -> Option<&'a serde_json::Value> {
    // prefer a distributable, version+loader match; never hide every file
    let matches = |f: &&serde_json::Value| {
        !cf_str(f, "downloadUrl").is_empty()
            && crate::modrinth::version_matches(game_version, &cf_game_versions(f))
            && cf_loader_matches(loader, &cf_game_versions(f))
    };
    files
        .iter()
        .find(matches)
        .or_else(|| files.iter().find(|f| !cf_str(f, "downloadUrl").is_empty()))
        .or_else(|| files.first())
}

fn cf_loader_matches(loader: &str, game_versions: &[String]) -> bool {
    let tag = loader.trim().to_ascii_lowercase();
    if tag.is_empty() {
        return true;
    }
    // a missing loader tag means unknown, treated as compatible
    let loader_tags = [
        "fabric",
        "forge",
        "quilt",
        "neoforge",
        "liteloader",
        "legacyfabric",
    ];
    let has_loader_tag = game_versions
        .iter()
        .any(|v| loader_tags.contains(&v.to_ascii_lowercase().as_str()));
    if !has_loader_tag {
        return true;
    }
    game_versions.iter().any(|v| v.eq_ignore_ascii_case(&tag))
}

/// Resolves one CurseForge project + recursive required dependencies into
/// review rows (no downloads), mirroring `preview_project_with_deps`.
#[allow(clippy::too_many_arguments)]
pub(crate) async fn preview_curseforge_with_deps(
    app: &AppHandle,
    project_id: &str,
    title: &str,
    file_pin: Option<&str>,
    game_version: &str,
    loader: &str,
    parent: Option<&str>,
    existing: &std::collections::HashSet<String>,
) -> Result<Vec<crate::modrinth::ModDownloadPreview>, String> {
    let (key, enabled) = curseforge_settings(app).await?;
    if !enabled {
        return Err("CurseForge is disabled in Settings".to_owned());
    }
    let key = key.trim().to_owned();
    if key.is_empty() {
        return Err("no CurseForge API key configured".to_owned());
    }
    let mut rows = Vec::new();
    let mut visited = std::collections::HashSet::new();
    Box::pin(preview_curseforge_inner(
        crate::modpack::CF_API_BASE,
        &key,
        project_id,
        title,
        file_pin,
        game_version,
        loader,
        parent,
        existing,
        &mut rows,
        &mut visited,
    ))
    .await?;
    Ok(rows)
}

#[allow(clippy::too_many_arguments)]
async fn preview_curseforge_inner(
    api_base: &str,
    api_key: &str,
    project_id: &str,
    title: &str,
    file_pin: Option<&str>,
    game_version: &str,
    loader: &str,
    parent: Option<&str>,
    existing: &std::collections::HashSet<String>,
    rows: &mut Vec<crate::modrinth::ModDownloadPreview>,
    visited: &mut std::collections::HashSet<String>,
) -> Result<(), String> {
    let mod_id: u64 = project_id
        .trim()
        .parse()
        .map_err(|_| format!("invalid CurseForge project id {project_id:?}"))?;
    let key = format!("curseforge:{mod_id}");
    if !visited.insert(key.clone()) {
        return Ok(()); // cycle
    }
    let mod_meta = fetch_curseforge_mod(api_base, api_key, mod_id).await?;
    let name = if title.trim().is_empty() {
        cf_str(&mod_meta, "name")
    } else {
        title
    }
    .to_owned();
    let name = if name.trim().is_empty() {
        format!("Mod {mod_id}")
    } else {
        name
    };

    // choose the file: an exact pinned file id, else newest compatible
    let pinned_file = file_pin.and_then(|p| p.trim().parse::<u64>().ok());
    let mut file_entry: Option<serde_json::Value> = match pinned_file {
        Some(file_id) => match fetch_curseforge_file(api_base, api_key, mod_id, file_id).await {
            Ok(entry) if !entry.is_null() => Some(entry),
            _ => None,
        },
        None => None,
    };
    if file_entry.is_none() {
        let strict =
            fetch_curseforge_files_raw(api_base, api_key, mod_id, game_version, loader, false)
                .await
                .unwrap_or_default();
        file_entry = cf_pick_raw(&strict, game_version, loader).cloned();
    }
    if file_entry.is_none() {
        // strict pin found nothing: retry without version pin, never hide
        let loose =
            fetch_curseforge_files_raw(api_base, api_key, mod_id, game_version, loader, true)
                .await
                .unwrap_or_default();
        file_entry = cf_pick_raw(&loose, game_version, loader).cloned();
    }
    let file_entry = file_entry.ok_or_else(|| {
        format!("no downloadable CurseForge file for {name} ({mod_id}) on {game_version} {loader}")
    })?;

    // required CurseForge dependencies (relationType == 3)
    for dep_id in cf_required_dependencies(&file_entry) {
        Box::pin(preview_curseforge_inner(
            api_base,
            api_key,
            &dep_id.to_string(),
            "",
            None,
            game_version,
            loader,
            Some(name.as_str()),
            existing,
            rows,
            visited,
        ))
        .await?;
    }

    let file_name = cf_str(&file_entry, "fileName").to_owned();
    let download_url = cf_str(&file_entry, "downloadUrl").to_owned();
    let safe_name = crate::modpack::curse_file_name(&file_name, &download_url);
    let installed = existing.contains(&safe_name.to_ascii_lowercase());
    let required_by = parent.map(|p| vec![p.to_owned()]).unwrap_or_default();
    rows.push(crate::modrinth::ModDownloadPreview {
        project_id: mod_id.to_string(),
        platform: "curseforge".to_owned(),
        title: name,
        version: if cf_str(&file_entry, "displayName").is_empty() {
            file_name.clone()
        } else {
            cf_str(&file_entry, "displayName").to_owned()
        },
        filename: safe_name,
        url: download_url,
        sha1: cf_sha1(&file_entry),
        size: cf_num(&file_entry, "fileLength").unwrap_or(0),
        required_by,
        installed,
        advisories: Vec::new(),
        security: None,
        modgrade_url: crate::modgrade::MODGRADE_DOCS_URL.to_owned(),
        modrinth_verified: false,
        release_type: match cf_num(&file_entry, "releaseType").unwrap_or(1) {
            2 => "beta",
            3 => "alpha",
            _ => "release",
        }
        .to_owned(),
    });
    Ok(())
}

/// Installs one CurseForge hit's `.jar` artifact into the instance mods dir
/// (AtomicDownloader write, SHA-1 verified when the hit carries a hash).
/// Trust boundary: the fetch must stay on CurseForge's CDN and the write
/// inside the mods dir. Blocked hits (empty download_url) never reach this —
/// the UI shows the manual fallback instead.
#[tauri::command]
pub async fn install_curseforge_mod(
    app: AppHandle,
    instance_id: String,
    download_url: String,
    file_name: String,
    sha1: Option<String>,
) -> Result<String, String> {
    validate_instance_id(&instance_id)?;
    let root = instances_root(&app).await?;
    let dir = mods_dir(&root, &instance_id).await?;
    let name = curse_file_name(&file_name, &download_url);
    if name.is_empty() || !download_url.starts_with("https://") {
        return Err("missing file name or download url".to_owned());
    }
    let host = reqwest::Url::parse(&download_url)
        .ok()
        .and_then(|u| u.host_str().map(str::to_owned))
        .unwrap_or_default();
    // ponytail: pin the CurseForge CDN hosts; widen if the CDN ever splits
    if !twilight_downloader::host_is_domain_or_subdomain(&host, "forgecdn.net") {
        return Err("downloads must come from the CurseForge CDN".to_owned());
    }
    let reqs = [DownloadRequest {
        url: download_url.clone(),
        dest: dir.join(&name),
        sha1: sha1.clone(),
    }];
    let emitter =
        crate::downloads::ProgressEmitter::new(&app, format!("cf-mod-{instance_id}"), name.clone());
    let cb = crate::downloads::parallel_progress_callback(emitter.clone());
    let downloaded = ParallelDownloader::new(reqwest::Client::new(), 1)
        .with_progress(cb)
        .download_all(&reqs)
        .await
        .map_err(|e| e.to_string())?;
    emitter.emit_complete(downloaded.len() as u64, reqs.len() as u64, 0, None);
    let dest = dir.join(&name);
    if let Some(cas_root) = crate::mods::cas_root_if_enabled(&app).await? {
        crate::mods::cas_dedupe_dest(&cas_root, &dest).await?;
    }
    // CDN host was pinned above: this jar is a public CurseForge artifact.
    let _ = crate::provenance::record_public_mod(
        &root.join(&instance_id),
        &name,
        &name,
        None,
        None,
        "curseforge",
        sha1.as_deref(),
    );
    crate::cas::maybe_auto_deduplicate(app);
    Ok(name)
}

/// Installs one CurseForge resource pack / shader `.zip` into the instance's
/// `resourcepacks` or `shaderpacks` dir (SHA-1 verified when supplied).
/// Same trust boundary as [`install_curseforge_mod`]: CurseForge CDN only.
#[tauri::command]
pub async fn install_curseforge_pack(
    app: AppHandle,
    instance_id: String,
    download_url: String,
    file_name: String,
    sha1: Option<String>,
    project_type: String,
) -> Result<String, String> {
    let dir_name = match project_type.as_str() {
        "resourcepack" => "resourcepacks",
        "shader" => "shaderpacks",
        other => return Err(format!("unsupported project type {other:?}")),
    };
    validate_instance_id(&instance_id)?;
    let root = instances_root(&app).await?;
    let dir = root.join(&instance_id).join("minecraft").join(dir_name);
    tokio::fs::create_dir_all(&dir)
        .await
        .map_err(|e| e.to_string())?;
    let name = curse_file_name(&file_name, &download_url);
    if name.is_empty() || !download_url.starts_with("https://") {
        return Err("missing file name or download url".to_owned());
    }
    let host = reqwest::Url::parse(&download_url)
        .ok()
        .and_then(|u| u.host_str().map(str::to_owned))
        .unwrap_or_default();
    if !twilight_downloader::host_is_domain_or_subdomain(&host, "forgecdn.net") {
        return Err("downloads must come from the CurseForge CDN".to_owned());
    }
    let reqs = [DownloadRequest {
        url: download_url,
        dest: dir.join(&name),
        sha1,
    }];
    let emitter = crate::downloads::ProgressEmitter::new(
        &app,
        format!("cf-pack-{instance_id}-{dir_name}"),
        name.clone(),
    );
    let cb = crate::downloads::parallel_progress_callback(emitter.clone());
    let downloaded = ParallelDownloader::new(reqwest::Client::new(), 1)
        .with_progress(cb)
        .download_all(&reqs)
        .await
        .map_err(|e| e.to_string())?;
    emitter.emit_complete(downloaded.len() as u64, reqs.len() as u64, 0, None);
    crate::cas::maybe_auto_deduplicate(app);
    Ok(name)
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn curseforge_search_url_is_strict_and_escaped() {
        // mods class 6 + loader pin + version pin + escaped query.
        let url = curseforge_search_url("http://x/v1", "hello world", "1.21.4", "fabric", 6, false)
            .unwrap();
        assert!(url.starts_with("http://x/v1/mods/search?"), "{url}");
        assert!(url.contains("gameId=432"), "{url}");
        assert!(url.contains("classId=6"), "{url}");
        assert!(url.contains("pageSize=40"), "{url}");
        assert!(url.contains("sortField=2"), "{url}");
        assert!(url.contains("sortOrder=desc"), "{url}");
        assert!(url.contains("searchFilter=hello+world"), "{url}");
        assert!(url.contains("gameVersion=1.21.4"), "{url}");
        assert!(url.contains("modLoaderType=4"), "{url}");

        // packs/shaders/worlds/modpacks never pin a loader.
        for class_id in [12, 6552, 17, 4471] {
            let url =
                curseforge_search_url("http://x/v1", "q", "1.21.4", "fabric", class_id, false)
                    .unwrap();
            assert!(url.contains(&format!("classId={class_id}")), "{url}");
            assert!(!url.contains("modLoaderType"), "{url}");
        }

        // snapshot/unknown version is URL-encoded, not malformed; fallback drops it.
        let snapshot =
            curseforge_search_url("http://x/v1", "", "26.4-pre-3", "", 6, false).unwrap();
        assert!(snapshot.contains("gameVersion=26.4-pre-3"), "{snapshot}");
        let no_version = curseforge_search_url("http://x/v1", "", "", "", 6, false).unwrap();
        assert!(!no_version.contains("gameVersion"), "{no_version}");

        // show_incompatible drops version/loader pins.
        let inc = curseforge_search_url("http://x/v1", "", "1.21.4", "fabric", 6, true).unwrap();
        assert!(!inc.contains("gameVersion"), "{inc}");
        assert!(!inc.contains("modLoaderType"), "{inc}");
    }

    /// One-shot loopback CurseForge stand-in: answers `/v1/mods/search` with
    /// the canned body, forwards the raw request through a channel (header
    /// assertions), 404 otherwise.
    fn loopback_api(body: String) -> (String, std::sync::mpsc::Receiver<String>) {
        loopback_api_status(200, body)
    }

    /// Same stand-in with an arbitrary status, used for auth-error tests.
    fn loopback_api_status(
        status: u16,
        body: String,
    ) -> (String, std::sync::mpsc::Receiver<String>) {
        use std::io::{Read, Write};
        use std::net::TcpListener;

        let listener = TcpListener::bind("127.0.0.1:0").unwrap();
        let base = format!("http://{}", listener.local_addr().unwrap());
        let (tx, rx) = std::sync::mpsc::channel();
        std::thread::spawn(move || {
            for mut stream in listener.incoming().flatten() {
                let mut buf = [0u8; 4096];
                let n = stream.read(&mut buf).unwrap_or(0);
                let _ = tx.send(String::from_utf8_lossy(&buf[..n]).into_owned());
                let req = String::from_utf8_lossy(&buf[..n]);
                let path = req
                    .split_whitespace()
                    .nth(1)
                    .unwrap_or_default()
                    .split('?')
                    .next()
                    .unwrap_or_default();
                let (status, body) = if path == "/v1/mods/search" {
                    (status, body.clone())
                } else {
                    (404, "{\"error\":\"not_found\"}".to_owned())
                };
                let resp = format!(
                    "HTTP/1.1 {status} TW\r\nContent-Type: application/json\r\nContent-Length: {}\r\nConnection: close\r\n\r\n{body}",
                    body.len()
                );
                let _ = stream.write_all(resp.as_bytes());
            }
        });
        (format!("{base}/v1"), rx)
    }

    /// Hermetic: a CurseForge project `1154099` + required dependency `999`,
    /// no network, verifies integer id routing + dependency recursion.
    #[tokio::test]
    async fn preview_curseforge_resolves_numeric_id_and_required_dependencies() {
        use std::io::{Read, Write};
        use std::net::TcpListener;

        let listener = TcpListener::bind("127.0.0.1:0").unwrap();
        let base = format!("http://{}/v1", listener.local_addr().unwrap());
        std::thread::spawn(move || {
            for mut stream in listener.incoming().flatten() {
                let mut buf = [0u8; 8192];
                let n = stream.read(&mut buf).unwrap_or(0);
                let req = String::from_utf8_lossy(&buf[..n]);
                let path = req
                    .split_whitespace()
                    .nth(1)
                    .unwrap_or_default()
                    .split('?')
                    .next()
                    .unwrap_or_default();
                let body = match path {
                    "/v1/mods/1154099" => r#"{"data":{"id":1154099,"name":"TestMod"}}"#.to_owned(),
                    "/v1/mods/1154099/files" => r#"{"data":[{"id":1,"displayName":"TestMod 1.0","fileName":"testmod-1.0.jar","downloadUrl":"https://edge.forgecdn.net/files/1/1/testmod-1.0.jar","gameVersions":["1.21.4","Fabric"],"fileDate":"2024-01-02T00:00:00Z","releaseType":1,"fileLength":1234,"hashes":[{"algo":1,"value":"abc123"}],"dependencies":[{"modId":999,"relationType":3}]}]}"#.to_owned(),
                    "/v1/mods/999" => r#"{"data":{"id":999,"name":"LibMod"}}"#.to_owned(),
                    "/v1/mods/999/files" => r#"{"data":[{"id":2,"displayName":"LibMod 1.0","fileName":"libmod-1.0.jar","downloadUrl":"https://edge.forgecdn.net/files/9/9/libmod-1.0.jar","gameVersions":["1.21.4","Fabric"],"fileDate":"2024-01-01T00:00:00Z","releaseType":1,"fileLength":5,"hashes":[],"dependencies":[]}]}"#.to_owned(),
                    _ => r#"{"error":"not_found"}"#.to_owned(),
                };
                let status = if path == "/v1/mods/1154099"
                    || path.ends_with("/files")
                    || path == "/v1/mods/999"
                {
                    200
                } else {
                    404
                };
                let resp = format!(
                    "HTTP/1.1 {status} TW\r\nContent-Type: application/json\r\nContent-Length: {}\r\nConnection: close\r\n\r\n{body}",
                    body.len()
                );
                let _ = stream.write_all(resp.as_bytes());
            }
        });

        let existing = std::collections::HashSet::new();
        let mut rows = Vec::new();
        let mut visited = std::collections::HashSet::new();
        preview_curseforge_inner(
            &base,
            "key",
            "1154099", // numeric id as a string; also accepts a bare integer upstream
            "",
            None,
            "1.21.4",
            "fabric",
            None,
            &existing,
            &mut rows,
            &mut visited,
        )
        .await
        .unwrap();

        assert_eq!(rows.len(), 2, "root + required dependency");
        // dependency pushed before root; root keeps its required_by parent
        let lib = rows.iter().find(|r| r.project_id == "999").unwrap();
        assert_eq!(lib.platform, "curseforge");
        assert_eq!(lib.title, "LibMod");
        let root = rows.iter().find(|r| r.project_id == "1154099").unwrap();
        assert_eq!(root.title, "TestMod");
        assert_eq!(root.filename, "testmod-1.0.jar");
        assert_eq!(root.sha1.as_deref(), Some("abc123"));
        assert_eq!(
            root.url,
            "https://edge.forgecdn.net/files/1/1/testmod-1.0.jar"
        );
    }

    /// `preview_mod_download_queue` input must accept CurseForge's numeric id
    /// `1154099` (not `invalid type: integer, expected a string`).
    #[test]
    fn preview_mod_download_queue_input_accepts_integer_project_id() {
        let projects: Vec<crate::modrinth::ModQueueItem> = serde_json::from_value(serde_json::json!([
            { "project_id": 1154099, "title": "TestMod", "version": null, "platform": "curseforge" },
            { "project_id": "1154099", "title": "TestMod", "version_id": 12345, "platform": "curseforge" },
            { "project_id": "AANobbMI", "title": "Modrinth", "version": null, "platform": "modrinth" }
        ]))
        .unwrap();
        assert_eq!(projects[0].project_id, "1154099");
        assert_eq!(projects[0].platform.as_deref(), Some("curseforge"));
        assert_eq!(projects[0].version, None);
        assert_eq!(projects[0].file_id, None);
        // numeric version_id (CurseForge file id) normalized to a string
        assert_eq!(projects[1].version.as_deref(), Some("12345"));
        assert_eq!(projects[1].project_id, "1154099");
        assert_eq!(projects[2].platform.as_deref(), Some("modrinth"));
        assert_eq!(projects[2].project_id, "AANobbMI");
    }

    /// Canned search response: one distributable hit (SHA-1 hashed) and one
    /// blocked for distribution (downloadUrl null).
    fn search_json(available_url: &str) -> String {
        format!(
            r#"{{"data":[{{"id":238222,"name":"Just Enough Items","summary":"Item and recipe viewing.","downloadCount":420000000,"authors":[{{"name":"mezz"}}],"links":{{"websiteUrl":"https://www.curseforge.com/minecraft/mc-mods/jei"}},"logo":{{"thumbnailUrl":"https://media.forgecdn.net/avatars/jei.png"}},"gameVersions":["1.21.4","Fabric"],"latestFiles":[{{"fileName":"jei-1.21.4-fabric.jar","downloadUrl":"{available_url}","isAvailable":true,"hashes":[{{"value":"abc123","algo":1}}]}}]}},{{"id":9999,"name":"Blocked Mod","summary":"Cannot be distributed.","downloadCount":1,"authors":[{{"name":"anon"}}],"links":{{"websiteUrl":"https://www.curseforge.com/minecraft/mc-mods/blocked"}},"logo":null,"gameVersions":["1.21.4","Fabric"],"latestFiles":[{{"fileName":"blocked.jar","downloadUrl":null,"isAvailable":false}}]}}]}}"#
        )
    }

    #[test]
    fn parse_search_hits_reads_fields_and_marks_blocked() {
        let raw: serde_json::Value = serde_json::from_str(&search_json(
            "https://mediafilez.forgecdn.net/files/jei.jar",
        ))
        .unwrap();
        let hits = parse_search_hits(&raw);
        assert_eq!(hits.len(), 2);
        assert_eq!(hits[0].project_id, 238222);
        assert_eq!(hits[0].title, "Just Enough Items");
        assert_eq!(hits[0].author, "mezz");
        assert_eq!(hits[0].downloads, 420000000);
        assert_eq!(
            hits[0].website_url,
            "https://www.curseforge.com/minecraft/mc-mods/jei"
        );
        assert_eq!(
            hits[0].download_url,
            "https://mediafilez.forgecdn.net/files/jei.jar"
        );
        assert_eq!(hits[0].file_name, "jei-1.21.4-fabric.jar");
        assert_eq!(hits[0].sha1.as_deref(), Some("abc123"));
        // blocked for distribution: metadata intact, no usable URL
        assert_eq!(hits[1].project_id, 9999);
        assert_eq!(hits[1].title, "Blocked Mod");
        assert!(hits[1].download_url.is_empty());
        assert!(hits[1].file_name.is_empty());
    }

    #[test]
    fn loader_ids_map_to_api_codes() {
        assert_eq!(loader_id("forge"), Some(1));
        assert_eq!(loader_id("Fabric"), Some(4));
        assert_eq!(loader_id("quilt"), Some(5));
        assert_eq!(loader_id("NeoForge"), Some(6));
        assert_eq!(loader_id("vanilla"), None);
    }

    #[tokio::test]
    async fn search_sends_key_and_parses_loopback_response() {
        let (api, rx) = loopback_api(search_json("https://mediafilez.forgecdn.net/files/jei.jar"));
        let hits = search_curseforge_mods_core(
            &api,
            "test-key-123",
            "jei",
            "1.21.4",
            "fabric",
            None,
            false,
        )
        .await
        .unwrap();
        assert_eq!(hits.len(), 2);
        assert_eq!(hits[0].file_name, "jei-1.21.4-fabric.jar");
        // the personal key travels in the x-api-key header, filters ride along
        let req = rx.recv_timeout(std::time::Duration::from_secs(5)).unwrap();
        assert!(req.contains("x-api-key: test-key-123"));
        assert!(
            req.to_ascii_lowercase()
                .contains("accept: application/json")
        );
        assert!(req.contains("gameId=432"));
        assert!(req.contains("classId=6"));
        assert!(req.contains("modLoaderType=4"));
        assert!(req.contains("gameVersion=1.21.4"));
        assert!(req.contains("searchFilter=jei"));
    }

    #[tokio::test]
    async fn strict_search_keeps_server_matched_hit_when_latest_file_versions_lag() {
        // CurseForge matches a project because an older file supports 26.3
        // while `gameVersions` (the latest file) still says 26.2. That server
        // match must survive the summary re-check instead of emptying the list.
        let body = r#"{"data":[{"id":424242,"name":"Future Mod","summary":"","downloadCount":7,"authors":[{"name":"dev"}],"links":{"websiteUrl":"https://www.curseforge.com/minecraft/mc-mods/future"},"logo":null,"gameVersions":["26.2","Fabric"],"latestFiles":[]}]}"#;
        let (api, _rx) = loopback_api(body.to_owned());
        let hits = search_curseforge_mods_core(&api, "key", "", "26.3", "fabric", None, false)
            .await
            .unwrap();
        assert_eq!(hits.len(), 1);
        assert_eq!(hits[0].title, "Future Mod");
        assert!(hits[0].compatible);

        // `show_incompatible` omits the server pin, so the lagging summary is
        // classified locally and the row is still returned (dimmed by the UI).
        let (api, _rx) = loopback_api(body.to_owned());
        let hits = search_curseforge_mods_core(&api, "key", "", "26.3", "fabric", None, true)
            .await
            .unwrap();
        assert_eq!(hits.len(), 1);
        assert!(!hits[0].compatible);
    }

    #[tokio::test]
    async fn pack_search_uses_class_id_and_skips_loader_pin() {
        let (api, rx) = loopback_api(search_json(
            "https://mediafilez.forgecdn.net/files/pack.zip",
        ));
        search_curseforge_mods_core(
            &api,
            "key",
            "shaders",
            "1.21.4",
            "fabric",
            Some(6552),
            false,
        )
        .await
        .unwrap();
        let req = rx.recv_timeout(std::time::Duration::from_secs(5)).unwrap();
        assert!(req.contains("classId=6552"));
        assert!(!req.contains("modLoaderType"));
    }

    #[test]
    fn error_messages_explain_auth_failures() {
        let forbidden = curseforge_error_message(
            reqwest::StatusCode::FORBIDDEN,
            r#"{"error":{"message":"API key not approved"}}"#,
        );
        assert!(forbidden.contains("HTTP 403"));
        assert!(forbidden.contains("API key not approved"));
        let unauthorized = curseforge_error_message(reqwest::StatusCode::UNAUTHORIZED, "{}");
        assert!(unauthorized.contains("HTTP 401"));
        let other =
            curseforge_error_message(reqwest::StatusCode::BAD_GATEWAY, r#"{"error":"upstream"}"#);
        assert!(other.contains("HTTP 502"));
        assert!(other.contains("upstream"));
    }

    #[tokio::test]
    async fn search_without_key_errors_before_any_network_call() {
        let (api, _rx) = loopback_api(search_json("https://mediafilez.forgecdn.net/files/x.jar"));
        let err = search_curseforge_mods_core(&api, "", "jei", "1.21.4", "fabric", None, false)
            .await
            .unwrap_err();
        assert!(err.contains("no CurseForge API key"));
    }

    #[tokio::test]
    async fn api_key_is_redacted_from_401_error_details() {
        const KEY: &str = "cf-super-secret-key-42";
        let (api, rx) =
            loopback_api_status(401, format!(r#"{{"error":"invalid key {KEY} rejected"}}"#));
        let err = search_curseforge_mods_core(&api, KEY, "jei", "1.21.4", "fabric", None, false)
            .await
            .unwrap_err();
        assert!(err.contains("HTTP 401"), "{err}");
        assert!(err.contains("********"), "{err}");
        assert!(!err.contains(KEY), "raw key leaked into error: {err}");
        // 401 is non-retryable: exactly one request reached the loopback API
        let request = rx.recv_timeout(std::time::Duration::from_secs(5)).unwrap();
        assert!(request.contains(&format!("x-api-key: {KEY}")));
        assert!(
            rx.recv_timeout(std::time::Duration::from_millis(100))
                .is_err(),
            "401 must not be retried"
        );
    }

    #[test]
    fn explicit_disable_wins_and_legacy_settings_stay_enabled() {
        assert!(!curseforge_enabled_in(&serde_json::json!({
            "curseforge_enabled": false
        })));
        assert!(curseforge_enabled_in(&serde_json::json!({
            "curseforge_enabled": true
        })));
        assert!(curseforge_enabled_in(&serde_json::json!({
            "curseforge_api_key": "legacy-key"
        })));
    }
}

// ============= CurseForge modpacks (classId=4471) =============

/// Modpack class id.
pub(crate) const CURSEFORGE_MODPACK_CLASS_ID: u32 = 4471;
/// Worlds class id (no `modLoaderType` pin).
pub(crate) const CURSEFORGE_WORLD_CLASS_ID: u32 = 17;

/// Searches CurseForge modpacks (`classId=4471`, `gameId=432`, no loader
/// pin); empty `query` returns popular/recommended by downloads.
#[tauri::command]
pub async fn search_curseforge_modpacks(
    app: AppHandle,
    query: String,
    game_version: Option<String>,
    show_incompatible: Option<bool>,
) -> Result<Vec<CurseSearchResult>, String> {
    let (key, enabled) = curseforge_settings(&app).await?;
    if !enabled {
        return Err(
            "CurseForge is disabled in Settings -> Services -> API Keys -> CurseForge".to_owned(),
        );
    }
    if key.trim().is_empty() {
        return Err("no CurseForge API key configured; set it in Settings -> Services -> API Keys -> CurseForge".to_owned());
    }
    search_curseforge_mods_core(
        crate::modpack::CF_API_BASE,
        key.trim(),
        &query,
        game_version.as_deref().unwrap_or("").trim(),
        "",
        Some(CURSEFORGE_MODPACK_CLASS_ID),
        show_incompatible.unwrap_or(false),
    )
    .await
}

/// Searches CurseForge worlds (`classId=17`, `gameId=432`, **no `modLoaderType`
/// pin**); empty `query` returns popular.
#[tauri::command]
pub async fn search_curseforge_worlds(
    app: AppHandle,
    query: String,
) -> Result<Vec<CurseSearchResult>, String> {
    let (key, enabled) = curseforge_settings(&app).await?;
    if !enabled {
        return Err(
            "CurseForge is disabled in Settings -> Services -> API Keys -> CurseForge".to_owned(),
        );
    }
    if key.trim().is_empty() {
        return Err("no CurseForge API key configured; set it in Settings -> Services -> API Keys -> CurseForge".to_owned());
    }
    search_curseforge_mods_core(
        crate::modpack::CF_API_BASE,
        key.trim(),
        &query,
        "",
        "",
        Some(CURSEFORGE_WORLD_CLASS_ID),
        false,
    )
    .await
}

/// Lists every published file for one CurseForge project. Used by the worlds
/// inspector's version dropdown; blocked files stay visible with an empty
/// download URL so the UI can offer the browser fallback.
#[tauri::command]
pub async fn list_curseforge_files(
    app: AppHandle,
    project_id: u64,
    game_version: Option<String>,
    loader: Option<String>,
    show_incompatible: Option<bool>,
) -> Result<Vec<CurseFileOption>, String> {
    let (key, enabled) = curseforge_settings(&app).await?;
    if !enabled {
        return Err(
            "CurseForge is disabled in Settings -> Services -> API Keys -> CurseForge".to_owned(),
        );
    }
    if key.trim().is_empty() {
        return Err("no CurseForge API key configured; set it in Settings -> Services -> API Keys -> CurseForge".to_owned());
    }
    list_curseforge_files_core(
        CF_API_BASE,
        key.trim(),
        project_id,
        game_version.as_deref().unwrap_or_default(),
        loader.as_deref().unwrap_or_default(),
        show_incompatible.unwrap_or(false),
    )
    .await
}

/// AppHandle-free core of [`list_curseforge_files`] for hermetic tests.
pub(crate) async fn list_curseforge_files_core(
    api_base: &str,
    api_key: &str,
    project_id: u64,
    game_version: &str,
    loader: &str,
    show_incompatible: bool,
) -> Result<Vec<CurseFileOption>, String> {
    if api_key.is_empty() {
        return Err("no CurseForge API key configured".to_owned());
    }
    let url = reqwest::Url::parse_with_params(
        format!("{}/mods/{project_id}/files", api_base.trim_end_matches('/')).as_str(),
        &[("pageSize", "50")],
    )
    .map_err(|e| redact_secret(&e.to_string(), api_key))?;
    let client = reqwest::Client::new();
    let request_client = &client;
    let request_url = &url;
    let resp = crate::net::retry_request(crate::net::MAX_ATTEMPTS, || async move {
        request_client
            .get(request_url.clone())
            .header("x-api-key", api_key)
            .header(reqwest::header::ACCEPT, "application/json")
            .header(reqwest::header::USER_AGENT, crate::modrinth::client_ua())
            .send()
            .await
            .map_err(|e| e.to_string())
    })
    .await
    .map_err(|e| redact_secret(&e, api_key))?;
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
    let raw: serde_json::Value =
        serde_json::from_str(&body).map_err(|e| redact_secret(&e.to_string(), api_key))?;
    let mut files = parse_curseforge_files(&raw);
    for file in &mut files {
        // CurseForge `gameVersions` carries the exact `mc_version`; `loader`
        // matching is API-side; `show_incompatible` keeps incompatible entries
        // flagged `compatible:false`. `game_version` empty (worlds) = any.
        file.compatible = crate::modrinth::version_matches(game_version, &file.game_versions)
            && crate::modrinth::loader_matches(loader, &file.game_versions);
    }
    if !show_incompatible {
        files.retain(|file| file.compatible);
    }
    Ok(files)
}

fn parse_modloader_id(id: &str) -> (Option<String>, Option<String>) {
    let id = id.trim();
    for prefix in ["forge-", "fabric-", "quilt-", "neoforge-", "legacyfabric-"] {
        if let Some(rest) = id.to_ascii_lowercase().strip_prefix(prefix) {
            let loader = prefix.trim_end_matches('-');
            let loader = if loader == "legacyfabric" {
                "legacyfabric"
            } else {
                loader
            };
            let version = id[prefix.len()..].trim();
            let _ = rest;
            return (
                Some(loader.to_owned()),
                if version.is_empty() {
                    None
                } else {
                    Some(version.to_owned())
                },
            );
        }
    }
    (None, None)
}

/// Installs a CurseForge modpack: downloads the selected file, creates an
/// instance, runs the `import_curseforge_pack` pipeline + keeps manual
/// browser fallback for blocked mods. `file_id` selects the version.
#[tauri::command]
pub async fn install_curseforge_modpack(
    app: AppHandle,
    project_id: u64,
    download_url: String,
    instance_name: Option<String>,
    expected_sha1: Option<String>,
) -> Result<String, String> {
    let (key, enabled) = curseforge_settings(&app).await?;
    if !enabled {
        return Err(
            "CurseForge is disabled in Settings -> Services -> API Keys -> CurseForge".to_owned(),
        );
    }
    let key = key.trim().to_owned();
    let display_name = instance_name
        .map(|n| n.trim().to_owned())
        .filter(|n| !n.is_empty())
        .unwrap_or_else(|| format!("curseforge-{project_id}"));

    let download_url = download_url.trim().to_owned();
    if download_url.is_empty() {
        // blocked for distribution: manual browser fallback
        return Err(format!(
            "CurseForge modpack file is blocked for distribution; open it in your browser and import manually. project {project_id}"
        ));
    }

    // download the pack zip: manual redirect following so the CurseForge
    // `x-api-key` header is stripped on any cross-host redirect, every hop
    // is URL-policy validated, and the body is size-bounded.
    let mut headers: Vec<(String, String)> = Vec::new();
    if !key.is_empty() {
        headers.push(("x-api-key".to_owned(), key.clone()));
    }
    let zip_bytes = twilight_downloader::fetch_bytes_following_redirects(
        &download_url,
        &headers,
        &["x-api-key"],
        1024 * 1024 * 1024,
    )
    .await
    .map_err(|e| e.to_string())?;
    // Verify the archive against the SHA-1 the CurseForge API published for
    // this exact file (passed through from the search row).
    if let Some(expected) = expected_sha1
        .as_deref()
        .map(str::trim)
        .filter(|s| !s.is_empty())
    {
        use sha1::Digest as _;
        let actual = twilight_downloader::to_hex(&sha1::Sha1::digest(&zip_bytes));
        if !actual.eq_ignore_ascii_case(expected) {
            return Err(format!(
                "CurseForge modpack SHA-1 mismatch: expected {expected}, got {actual}"
            ));
        }
    }

    // peek manifest.json for minecraft version + loader
    let manifest = twilight_modrinth::extract_archive(&zip_bytes)
        .ok()
        .and_then(|entries| {
            let prefix = entries
                .iter()
                .find(|(n, _)| n.ends_with("manifest.json"))
                .map(|(n, _)| n.trim_end_matches("manifest.json").to_owned())
                .unwrap_or_default();
            entries
                .into_iter()
                .find(|(n, _)| n.strip_prefix(&prefix) == Some("manifest.json"))
                .map(|(_, b)| b)
        })
        .and_then(|b| serde_json::from_slice::<serde_json::Value>(&b).ok());
    let (mc_version, loader, loader_version) = if let Some(m) = &manifest {
        let mc = m
            .pointer("/minecraft/version")
            .and_then(|v| v.as_str())
            .unwrap_or("")
            .to_owned();
        let primary_loader = m
            .pointer("/minecraft/modLoaders")
            .and_then(|l| l.as_array())
            .and_then(|a| {
                a.iter()
                    .find(|x| x.get("primary").and_then(|p| p.as_bool()).unwrap_or(false))
                    .or_else(|| a.first())
            })
            .and_then(|x| x.get("id").and_then(|v| v.as_str()))
            .unwrap_or("");
        let (loader, loader_version) = parse_modloader_id(primary_loader);
        (mc, loader, loader_version)
    } else {
        (String::new(), None, None)
    };

    // create instance
    let id = {
        let base = display_name
            .to_ascii_lowercase()
            .chars()
            .map(|c| if c.is_ascii_alphanumeric() { c } else { '-' })
            .collect::<String>();
        let id = base
            .split('-')
            .filter(|p| !p.is_empty())
            .collect::<Vec<_>>()
            .join("-");
        if id.is_empty() {
            format!("curseforge-{project_id}")
        } else {
            id
        }
    };
    crate::instances::validate_instance_id(&id)?;
    let instances_dir = crate::instances::instances_root(&app).await?;
    let instance_dir = instances_dir.join(&id);
    tokio::fs::create_dir_all(instance_dir.join("minecraft"))
        .await
        .map_err(|e| e.to_string())?;
    let meta = crate::instances::InstanceMeta {
        version: if mc_version.is_empty() {
            "unknown".to_owned()
        } else {
            mc_version
        },
        name: display_name,
        loader,
        loader_version,
        ..crate::instances::InstanceMeta::default()
    };
    crate::instances::write_meta(&instance_dir, &meta).await?;

    // stage zip + run import pipeline
    let staging = instance_dir.join(".cfpack.zip");
    tokio::fs::write(&staging, &zip_bytes)
        .await
        .map_err(|e| e.to_string())?;
    let zip_path = staging.display().to_string();
    let res = crate::modpack::import_curseforge_pack(app.clone(), zip_path, id.clone()).await;
    let _ = tokio::fs::remove_file(&staging).await;
    res?;
    // auto-fetch CurseForge project logo (else a bundled override icon);
    // silent default, never fails install
    let icon_url = tokio::time::timeout(
        Duration::from_secs(5),
        fetch_curseforge_mod(crate::modpack::CF_API_BASE, &key, project_id),
    )
    .await
    .ok()
    .and_then(Result::ok)
    .and_then(|m| {
        m.pointer("/logo/url")
            .or_else(|| m.pointer("/logo/thumbnailUrl"))
            .and_then(serde_json::Value::as_str)
            .map(str::to_owned)
    });
    let _ = crate::icon_fetch::fetch_instance_icon(
        &app,
        &instance_dir,
        &id,
        icon_url.as_deref(),
        Some(&instance_dir),
    )
    .await;
    crate::cas::maybe_auto_deduplicate(app);
    Ok(id)
    // note: blocked mods are reported in CurseImportReport; manual fallback
    // remains available via open-external + import.
}

// ============= CurseForge worlds (classId=17) =============

fn sanitize_world_slug(name: &str) -> String {
    let slug = name
        .trim()
        .to_ascii_lowercase()
        .chars()
        .map(|c| if c.is_ascii_alphanumeric() { c } else { '-' })
        .collect::<String>()
        .split('-')
        .filter(|p| !p.is_empty())
        .collect::<Vec<_>>()
        .join("-");
    if slug.is_empty() {
        "world".to_owned()
    } else {
        slug
    }
}

/// Zip-Slip safe extraction of a CurseForge world zip into `saves_dir`.
/// Handles both `level.dat` at archive root and a single top-level
/// `<WorldName>/level.dat`; rejects traversal. Returns worlds_dir written.
pub(crate) fn extract_curseforge_world_zip(
    bytes: &[u8],
    saves_dir: &std::path::Path,
    world_slug: &str,
) -> Result<std::path::PathBuf, String> {
    let entries = twilight_modrinth::extract_archive(bytes).map_err(|e| e.to_string())?;
    // determine prefix: root `level.dat` or `<top>/level.dat`
    let has_root_level = entries
        .iter()
        .any(|(n, _)| n.trim_start_matches('/') == "level.dat");
    let prefix = if has_root_level {
        String::new()
    } else {
        entries
            .iter()
            .find_map(|(n, _)| {
                let n = n.trim_start_matches('/');
                n.strip_suffix("level.dat")
                    .map(|p| p.trim_end_matches('/').to_owned())
                    .filter(|p| !p.is_empty() && !p.contains('/'))
            })
            .unwrap_or_default()
    };
    let world_target = saves_dir.join(world_slug);
    std::fs::create_dir_all(&world_target).map_err(|e| e.to_string())?;
    for (name, content) in &entries {
        let n = name.replace('\\', "/");
        let n = n.trim_start_matches('/');
        // skip directory entries
        if n.ends_with('/') {
            continue;
        }
        let rel = if !prefix.is_empty() {
            match n
                .strip_prefix(&format!("{prefix}/"))
                .or_else(|| n.strip_prefix(&prefix))
            {
                Some(r) => r.trim_start_matches('/'),
                None => continue, // outside the world folder
            }
        } else {
            n
        };
        if rel.is_empty() {
            continue;
        }
        let Some(target) = crate::technic::safe_zip_entry(&world_target, rel) else {
            continue; // Zip-Slip: drop
        };
        if let Some(parent) = target.parent() {
            std::fs::create_dir_all(parent).map_err(|e| e.to_string())?;
        }
        std::fs::write(&target, content).map_err(|e| e.to_string())?;
    }
    Ok(world_target)
}

/// Installs a CurseForge world `.zip` into `<instance>/minecraft/saves/<slug>`.
#[tauri::command]
pub async fn install_curseforge_world(
    app: AppHandle,
    instance_id: String,
    download_url: String,
    file_name: String,
    project_id: Option<u64>,
) -> Result<String, String> {
    crate::instances::validate_instance_id(&instance_id)?;
    let (_, enabled) = curseforge_settings(&app).await?;
    if !enabled {
        return Err(
            "CurseForge is disabled in Settings -> Services -> API Keys -> CurseForge".to_owned(),
        );
    }
    let _ = project_id;
    if download_url.trim().is_empty() {
        return Err(
            "CurseForge world has no download URL; open it in your browser and import manually"
                .to_owned(),
        );
    }
    let host = reqwest::Url::parse(download_url.trim())
        .ok()
        .and_then(|u| u.host_str().map(str::to_owned))
        .unwrap_or_default();
    // Keep the same CDN trust boundary as mod/pack installs.
    if !twilight_downloader::host_is_domain_or_subdomain(&host, "forgecdn.net") {
        return Err("downloads must come from the CurseForge CDN".to_owned());
    }
    let instances_root = crate::instances::instances_root(&app).await?;
    let instance_dir = instances_root.join(&instance_id);
    let saves_dir = instance_dir.join("minecraft").join("saves");
    tokio::fs::create_dir_all(&saves_dir)
        .await
        .map_err(|e| e.to_string())?;
    let slug = sanitize_world_slug(file_name.trim_end_matches(".zip").trim_end_matches(".ZIP"));
    // Stage the archive inside the instance so the downloader writes through
    // the same progress pipeline (and `<ProgressBar />`) as mods and packs.
    let staging_dir = instance_dir.join(".cf-world");
    tokio::fs::create_dir_all(&staging_dir)
        .await
        .map_err(|e| e.to_string())?;
    let zip_path = staging_dir.join(format!("{slug}.zip"));
    let _ = tokio::fs::remove_file(&zip_path).await;
    let reqs = [DownloadRequest {
        url: download_url.trim().to_owned(),
        dest: zip_path.clone(),
        sha1: None,
    }];
    let emitter = crate::downloads::ProgressEmitter::new(
        &app,
        format!("cf-world-{instance_id}"),
        file_name.clone(),
    );
    let cb = crate::downloads::parallel_progress_callback(emitter.clone());
    let downloaded = ParallelDownloader::new(reqwest::Client::new(), 1)
        .with_progress(cb)
        .download_all(&reqs)
        .await
        .map_err(|e| e.to_string())?;
    emitter.emit_complete(downloaded.len() as u64, reqs.len() as u64, 0, None);
    let bytes = tokio::fs::read(&zip_path)
        .await
        .map_err(|e| e.to_string())?;
    let extracted = extract_curseforge_world_zip(&bytes, &saves_dir, &slug);
    let _ = tokio::fs::remove_dir_all(&staging_dir).await;
    let world_dir = extracted?;
    Ok(world_dir.display().to_string())
}

// ============= Feature 4 hermetic tests =============

#[cfg(test)]
mod feature4_tests {
    use super::*;

    fn crc32_of(data: &[u8]) -> u32 {
        let mut crc: u32 = 0xFFFF_FFFF;
        for &byte in data {
            crc ^= u32::from(byte);
            for _ in 0..8 {
                let mask = (crc & 1).wrapping_neg();
                crc = (crc >> 1) ^ (0xEDB8_8320 & mask);
            }
        }
        !crc
    }

    fn stored_zip(entries: &[(&str, &[u8])]) -> Vec<u8> {
        let mut out = Vec::new();
        let mut central = Vec::new();
        for (name, content) in entries {
            let name_bytes = name.as_bytes();
            let crc = crc32_of(content);
            let offset = out.len() as u32;
            out.extend_from_slice(b"PK\x03\x04");
            out.extend_from_slice(&20u16.to_le_bytes());
            out.extend_from_slice(&[0; 8]);
            out.extend_from_slice(&crc.to_le_bytes());
            out.extend_from_slice(&(content.len() as u32).to_le_bytes());
            out.extend_from_slice(&(content.len() as u32).to_le_bytes());
            out.extend_from_slice(&(name_bytes.len() as u16).to_le_bytes());
            out.extend_from_slice(&0u16.to_le_bytes());
            out.extend_from_slice(name_bytes);
            out.extend_from_slice(content);
            central.extend_from_slice(b"PK\x01\x02");
            central.extend_from_slice(&[20u8; 2]);
            central.extend_from_slice(&[20u8; 2]);
            central.extend_from_slice(&[0; 8]);
            central.extend_from_slice(&crc.to_le_bytes());
            central.extend_from_slice(&(content.len() as u32).to_le_bytes());
            central.extend_from_slice(&(content.len() as u32).to_le_bytes());
            central.extend_from_slice(&(name_bytes.len() as u16).to_le_bytes());
            central.extend_from_slice(&[0; 12]);
            central.extend_from_slice(&offset.to_le_bytes());
            central.extend_from_slice(name_bytes);
        }
        let central_offset = out.len() as u32;
        out.extend_from_slice(&central);
        out.extend_from_slice(b"PK\x05\x06");
        out.extend_from_slice(&[0; 4]);
        out.extend_from_slice(&(entries.len() as u16).to_le_bytes());
        out.extend_from_slice(&(entries.len() as u16).to_le_bytes());
        out.extend_from_slice(&(central.len() as u32).to_le_bytes());
        out.extend_from_slice(&central_offset.to_le_bytes());
        out.extend_from_slice(&0u16.to_le_bytes());
        out
    }

    fn search_body() -> String {
        r#"{"data":[{"id":123,"name":"SkyFactory","summary":"pack","downloadCount":5,"authors":[{"name":"x"}],"logo":{"thumbnailUrl":""},"links":{"websiteUrl":""},"latestFiles":[]}],"pagination":{"totalCount":1}}"#.to_owned()
    }

    #[tokio::test]
    async fn modpack_search_uses_class_id_4471_no_loader_pin() {
        let listener = std::net::TcpListener::bind("127.0.0.1:0").unwrap();
        let base = format!("http://{}", listener.local_addr().unwrap());
        let (tx, rx) = std::sync::mpsc::channel();
        let body = search_body();
        std::thread::spawn(move || {
            let (mut stream, _) = listener.accept().unwrap();
            let mut buf = [0u8; 8192];
            let n = std::io::Read::read(&mut stream, &mut buf).unwrap_or(0);
            let req = String::from_utf8_lossy(&buf[..n]).into_owned();
            let _ = tx.send(req);
            let resp = format!(
                "HTTP/1.1 200 TW\r\nContent-Type: application/json\r\nContent-Length: {}\r\nConnection: close\r\n\r\n{body}",
                body.len()
            );
            let _ = std::io::Write::write_all(&mut stream, resp.as_bytes());
        });
        search_curseforge_mods_core(
            &base,
            "key",
            "",
            "",
            "fabric",
            Some(CURSEFORGE_MODPACK_CLASS_ID),
            false,
        )
        .await
        .unwrap();
        let req = rx.recv_timeout(std::time::Duration::from_secs(5)).unwrap();
        assert!(req.contains("gameId=432"), "{req}");
        assert!(req.contains("classId=4471"), "{req}");
        assert!(!req.contains("modLoaderType"), "{req}");
    }

    #[tokio::test]
    async fn world_search_uses_class_id_17_no_loader_pin() {
        let listener = std::net::TcpListener::bind("127.0.0.1:0").unwrap();
        let base = format!("http://{}", listener.local_addr().unwrap());
        let (tx, rx) = std::sync::mpsc::channel();
        let body = search_body();
        std::thread::spawn(move || {
            let (mut stream, _) = listener.accept().unwrap();
            let mut buf = [0u8; 8192];
            let n = std::io::Read::read(&mut stream, &mut buf).unwrap_or(0);
            let req = String::from_utf8_lossy(&buf[..n]).into_owned();
            let _ = tx.send(req);
            let resp = format!(
                "HTTP/1.1 200 TW\r\nContent-Type: application/json\r\nContent-Length: {}\r\nConnection: close\r\n\r\n{body}",
                body.len()
            );
            let _ = std::io::Write::write_all(&mut stream, resp.as_bytes());
        });
        search_curseforge_mods_core(
            &base,
            "key",
            "",
            "",
            "fabric",
            Some(CURSEFORGE_WORLD_CLASS_ID),
            false,
        )
        .await
        .unwrap();
        let req = rx.recv_timeout(std::time::Duration::from_secs(5)).unwrap();
        assert!(req.contains("gameId=432"), "{req}");
        assert!(req.contains("classId=17"), "{req}");
        assert!(!req.contains("modLoaderType"), "{req}");
    }

    #[test]
    fn world_zip_root_level_dat_extracts_safe() {
        let dir = std::env::temp_dir().join(format!("cfworld-root-{}", std::process::id()));
        let _ = std::fs::remove_dir_all(&dir);
        let zip = stored_zip(&[
            ("level.dat", b"NBT"),
            ("region/r.0.0.mca", b"region"),
            ("../evil.txt", b"gotcha"),
        ]);
        let out = extract_curseforge_world_zip(&zip, &dir, "myworld").unwrap();
        assert!(out.join("level.dat").is_file());
        assert!(out.join("region/r.0.0.mca").is_file());
        assert!(!dir.parent().unwrap().join("evil.txt").exists());
        assert!(!out.join("evil.txt").exists());
        let _ = std::fs::remove_dir_all(&dir);
    }

    #[test]
    fn world_zip_nested_top_folder_level_dat_extracts_safe() {
        let dir = std::env::temp_dir().join(format!("cfworld-nested-{}", std::process::id()));
        let _ = std::fs::remove_dir_all(&dir);
        let zip = stored_zip(&[
            ("MyWorld/level.dat", b"NBT"),
            ("MyWorld/region/r.0.0.mca", b"region"),
            ("MyWorld/../../escape.txt", b"nope"),
        ]);
        let out = extract_curseforge_world_zip(&zip, &dir, "myworld").unwrap();
        assert!(
            out.join("level.dat").is_file(),
            "nested <WorldName>/level.dat hoisted"
        );
        assert!(out.join("region/r.0.0.mca").is_file());
        assert!(!out.join("escape.txt").exists());
        assert!(!dir.parent().unwrap().join("escape.txt").exists());
        let _ = std::fs::remove_dir_all(&dir);
    }

    #[test]
    fn parse_modloader_id_variants() {
        assert_eq!(
            parse_modloader_id("forge-47.1.0"),
            (Some("forge".to_owned()), Some("47.1.0".to_owned()))
        );
        assert_eq!(
            parse_modloader_id("fabric-0.15.0"),
            (Some("fabric".to_owned()), Some("0.15.0".to_owned()))
        );
        assert_eq!(parse_modloader_id(""), (None, None));
    }

    #[test]
    fn parse_search_hits_reads_first_screenshot() {
        let raw = serde_json::json!({
            "data": [{
                "id": 7,
                "name": "World",
                "summary": "A world",
                "downloadCount": 12,
                "authors": [{"name": "builder"}],
                "logo": null,
                "links": {},
                "screenshots": [{
                    "thumbnailUrl": "https://cdn.example/thumb.jpg",
                    "url": "https://cdn.example/full.jpg"
                }],
                "latestFiles": []
            }]
        });
        let hits = parse_search_hits(&raw);
        assert_eq!(hits.len(), 1);
        assert_eq!(hits[0].screenshot_url, "https://cdn.example/thumb.jpg");
    }

    #[tokio::test]
    async fn world_file_listing_parses_newest_first() {
        let listener = std::net::TcpListener::bind("127.0.0.1:0").unwrap();
        let base = format!("http://{}", listener.local_addr().unwrap());
        let (tx, rx) = std::sync::mpsc::channel();
        let body = r#"{"data":[
            {"id":1,"displayName":"v1","fileName":"w1.zip","downloadUrl":"https://edge.forgecdn.net/w1.zip","fileDate":"2024-01-01T00:00:00Z","gameVersions":["1.20.1","Forge"],"releaseType":1},
            {"id":2,"displayName":"v2","fileName":"w2.zip","downloadUrl":null,"fileDate":"2025-01-01T00:00:00Z","gameVersions":["1.21"],"releaseType":2}
        ]}"#.to_owned();
        std::thread::spawn(move || {
            let (mut stream, _) = listener.accept().unwrap();
            let mut buf = [0u8; 8192];
            let n = std::io::Read::read(&mut stream, &mut buf).unwrap_or(0);
            let req = String::from_utf8_lossy(&buf[..n]).into_owned();
            let _ = tx.send(req);
            let resp = format!(
                "HTTP/1.1 200 TW\r\nContent-Type: application/json\r\nContent-Length: {}\r\nConnection: close\r\n\r\n{body}",
                body.len()
            );
            let _ = std::io::Write::write_all(&mut stream, resp.as_bytes());
        });
        let files = list_curseforge_files_core(&base, "key", 123, "", "", false)
            .await
            .unwrap();
        assert_eq!(files.len(), 2);
        assert_eq!(files[0].file_id, 2, "newest file first");
        assert!(files[0].download_url.is_empty(), "blocked file kept");
        assert_eq!(
            files[1].game_versions,
            vec!["1.20.1".to_owned(), "Forge".to_owned()]
        );
        let req = rx.recv_timeout(std::time::Duration::from_secs(5)).unwrap();
        assert!(req.contains("/mods/123/files"), "{req}");
        assert!(req.contains("x-api-key: key"), "{req}");
    }
}
