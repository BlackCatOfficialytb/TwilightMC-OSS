// Modrinth v2 browser bridge: project search for one game version + loader,
// and a one-click install of the primary `.jar` artifact into an instance's
// `minecraft/mods` directory (AtomicDownloader writes; SHA-1 verified).

use std::collections::HashSet;
use std::path::Path;
use std::time::Duration;

use serde::Serialize;
use tauri::AppHandle;
use twilight_downloader::{DownloadRequest, ParallelDownloader};

use crate::instances::{instances_root, validate_instance_id};
use crate::mods::mods_dir;

pub(crate) const API_BASE: &str = "https://api.modrinth.com/v2";

/// Modrinth project ids of the two Fabric compatibility layers: raw
/// `fabric-api` and Quilt's drop-in replacement (Quilted Fabric API / QSL).
const FABRIC_API_ID: &str = "P7dR8mSH";
const QFAPI_ID: &str = "qvIfYCYJ";

/// Modrinth project id of Legacy Fabric API (`legacy-fabric-api`).
const LEGACY_FABRIC_API_ID: &str = "9CJED7xi";

/// Modrinth project id of Ornithe Standard Libraries (`osl`).
const OSL_ID: &str = "EHGtwpJv";

/// Loaders a version search covers, native-first. Quilt runs Fabric mods
/// through QFAPI, so quilt searches resolve both `quilt` AND `fabric`
/// builds (native quilt preferred, fabric as fallback). Legacy Fabric is the
/// mirror image: it prefers its own `legacy-fabric` tag and falls back to the
/// plain `fabric` tag for mods that never retagged. Ornithe uses its own
/// loader tag and can also consume plain Fabric builds where compatible.
/// Everything else resolves its own loader only.
pub(crate) fn loader_candidates(loader: &str) -> Vec<String> {
    let tag = loader.trim().to_ascii_lowercase();
    if tag.is_empty() {
        // No loader pin: callers query without a loader facet.
        return vec![String::new()];
    }
    match tag.as_str() {
        "quilt" => vec!["quilt".to_owned(), "fabric".to_owned()],
        "legacyfabric" | "legacy-fabric" => {
            vec!["legacy-fabric".to_owned(), "fabric".to_owned()]
        }
        "ornithe" | "ornithemc" => vec!["ornithe".to_owned(), "fabric".to_owned()],
        "liteloader" => vec!["liteloader".to_owned()],
        _ => vec![tag],
    }
}

/// Loader families that can run on an instance using `loader`. Quilt runs
/// Fabric jars through QFAPI; Legacy Fabric falls back to plain Fabric.
fn active_loader_tags(loader: &str) -> HashSet<String> {
    loader_candidates(loader)
        .into_iter()
        .map(|tag| tag.to_ascii_lowercase())
        .collect()
}

/// Forge and NeoForge share a library ecosystem for dependency purposes, as
/// do Quilt/Fabric/Legacy Fabric. Used only to recognise foreign-loader deps.
fn loader_family_group(tag: &str) -> &str {
    match tag {
        "forge" | "neoforge" => "forge",
        "fabric" | "legacy-fabric" | "quilt" => "fabric",
        other => other,
    }
}

fn same_loader_family(a: &str, b: &str) -> bool {
    loader_family_group(a) == loader_family_group(b)
}

/// `true` when `mc_version` matches exactly (empty `mc_version` = any).
pub fn version_matches(mc_version: &str, game_versions: &[String]) -> bool {
    let wanted = mc_version.trim();
    if wanted.is_empty() {
        return true;
    }
    game_versions.iter().any(|v| v.trim() == wanted)
}

/// `true` when the active `loader` is supported. Quilt also accepts Fabric
/// (`quilt` + `fabric`), Legacy Fabric accepts `fabric`, Ornithe accepts
/// `fabric`. Empty `loader` = any.
pub fn loader_matches(loader: &str, loaders: &[String]) -> bool {
    let tag = loader.trim().to_ascii_lowercase();
    if tag.is_empty() {
        return true;
    }
    let active = active_loader_tags(&tag);
    loaders.iter().any(|t| {
        let t = t.trim().to_ascii_lowercase();
        active.contains(&t)
    })
}

/// Strict compatibility: exact `mc_version` AND active `loader`.
pub fn is_compatible(
    mc_version: &str,
    loader: &str,
    game_versions: &[String],
    loaders: &[String],
) -> bool {
    version_matches(mc_version, game_versions) && loader_matches(loader, loaders)
}

fn version_loader_tags(entry: &serde_json::Value) -> HashSet<String> {
    entry
        .get("loaders")
        .and_then(serde_json::Value::as_array)
        .map(|tags| {
            tags.iter()
                .filter_map(serde_json::Value::as_str)
                .map(|tag| tag.trim().to_ascii_lowercase())
                .filter(|tag| !tag.is_empty())
                .collect()
        })
        .unwrap_or_default()
}

fn loader_label(tag: &str) -> String {
    match tag {
        "neoforge" => "NeoForge".to_owned(),
        "legacy-fabric" => "Legacy Fabric".to_owned(),
        "ornithe" | "ornithemc" => "Ornithe".to_owned(),
        _ => {
            let mut chars = tag.chars();
            match chars.next() {
                Some(first) => format!("{}{}", first.to_ascii_uppercase(), chars.as_str()),
                None => String::new(),
            }
        }
    }
}

/// Best-effort check for the Modrinth "unified jar" trap: multi-loader jars
/// list every loader's required deps in one flat array (e.g. Zoomify's
/// KotlinLangForge on Fabric). When a dep has no build for the active loader
/// but only for the *other* families the parent version also targets, it is a
/// foreign-loader dep: skip it instead of failing the whole batch. Returns
/// the advisory text when the skip is justified, `None` otherwise (>= an
/// explicitly unknown loader or any genuine active-loader dep stays strict).
async fn cross_loader_dep_note(
    client: &reqwest::Client,
    api_base: &str,
    dep_id: &str,
    game_version: &str,
    loader: &str,
    parent_entry: &serde_json::Value,
) -> Result<Option<String>, String> {
    let active = active_loader_tags(loader);
    if active.is_empty() || active.iter().any(|tag| tag.is_empty()) {
        return Ok(None);
    }
    let parent_loaders = version_loader_tags(parent_entry);
    let other_families: Vec<&String> = parent_loaders
        .iter()
        .filter(|parent| !active.iter().any(|tag| same_loader_family(tag, parent)))
        .collect();
    if other_families.is_empty() {
        return Ok(None); // parent only targets the active loader: stay strict
    }

    // Unfiltered by loader (still pinned to the game version): the dep's own
    // builds tell us which families it actually ships for.
    let resp = client
        .get(versions_url(api_base, dep_id, game_version, "")?)
        .header(reqwest::header::USER_AGENT, client_ua())
        .send()
        .await
        .and_then(reqwest::Response::error_for_status);
    let Ok(resp) = resp else {
        return Ok(None); // no evidence: let the normal compatibility error speak
    };
    let raw = resp.json::<serde_json::Value>().await;
    let Ok(serde_json::Value::Array(versions)) = raw else {
        return Ok(None); // no evidence: let the normal compatibility error speak
    };
    let mut dep_loaders = HashSet::new();
    for version in &versions {
        dep_loaders.extend(version_loader_tags(version));
    }
    if dep_loaders.is_empty()
        || dep_loaders
            .iter()
            .any(|dep| active.iter().any(|tag| same_loader_family(tag, dep)))
        || !dep_loaders.iter().all(|dep| {
            other_families
                .iter()
                .any(|tag| same_loader_family(tag, dep))
        })
    {
        return Ok(None);
    }

    let title = fetch_project_title(client, api_base, dep_id)
        .await
        .unwrap_or_else(|_| dep_id.to_owned());
    let mut families: Vec<String> = dep_loaders.iter().map(|tag| loader_label(tag)).collect();
    families.sort();
    families.dedup();
    Ok(Some(format!(
        "Skipped {title} ({}-only dependency on multi-loader jar)",
        families.join("/")
    )))
}

/// Dependency substitution for compatibility layers: a Fabric mod's
/// `fabric-api` requirement is rewired to `qfapi` on Quilt, `legacy-fabric-api`
/// on Legacy Fabric, and `osl` on Ornithe, so instances get the compatible
/// runtime library for their loader.
fn substitute_dependency<'a>(project_id: &'a str, loader: &str) -> &'a str {
    let tag = loader.trim().to_ascii_lowercase();
    if project_id != FABRIC_API_ID {
        return project_id;
    }
    match tag.as_str() {
        "quilt" => QFAPI_ID,
        "legacyfabric" | "legacy-fabric" => LEGACY_FABRIC_API_ID,
        "ornithe" | "ornithemc" => OSL_ID,
        _ => project_id,
    }
}

/// One search hit of the in-app mods browser.
#[derive(Debug, Clone, PartialEq, Serialize)]
pub struct ModSearchResult {
    pub project_id: String,
    pub title: String,
    pub description: String,
    /// CDN icon URL; empty string when the project has no artwork.
    pub icon_url: String,
    pub downloads: u64,
    pub author: String,
    /// Game versions the project lists; used for `show_incompatible` gating.
    pub game_versions: Vec<String>,
    /// Loader tags the project lists (e.g. `fabric`, `quilt`, `neoforge`).
    pub loaders: Vec<String>,
    /// `false` when exact `mc_version` + active `loader` don't match.
    pub compatible: bool,
}

/// One assistive-mod suggestion of the accessibility suite.
#[derive(Debug, Clone, PartialEq, Serialize)]
pub struct AccessibilityModSuggestion {
    pub project_id: &'static str,
    pub title: &'static str,
    /// `core` = needed for the mode, `optional` = nice-to-have.
    pub role: &'static str,
    pub description: &'static str,
}

/// The curated Blind/Deaf Mode catalog. Fabric-only for now: the other
/// loaders (NeoForge/Forge) have no assistive coverage yet.
pub(crate) fn accessibility_candidates(
    blind_mode: bool,
    deaf_mode: bool,
) -> Vec<AccessibilityModSuggestion> {
    let mut mods = Vec::new();
    if blind_mode {
        mods.push(AccessibilityModSuggestion {
            project_id: "minecraft-access",
            title: "Minecraft Access",
            role: "core",
            description: "Screen reader & 3D spatial navigation for blind players.",
        });
        mods.push(AccessibilityModSuggestion {
            project_id: "sound-physics-remastered",
            title: "Sound Physics Remastered",
            role: "optional",
            description: "Spatial acoustics & directional echoes for audio navigation.",
        });
    }
    if deaf_mode {
        mods.push(AccessibilityModSuggestion {
            project_id: "echosight",
            title: "EchoSight",
            role: "core",
            description: "Directional sound radar & priority subtitles.",
        });
        mods.push(AccessibilityModSuggestion {
            project_id: "subtitles-visualizer",
            title: "Subtitles Visualizer",
            role: "optional",
            description: "In-world directional subtitle markers.",
        });
        mods.push(AccessibilityModSuggestion {
            project_id: "visible-sound",
            title: "Visible Sound",
            role: "optional",
            description: "In-world block/entity sound highlights.",
        });
        mods.push(AccessibilityModSuggestion {
            project_id: "soundsight",
            title: "SoundSight",
            role: "optional",
            description: "Visual threat ring & enhanced subtitles.",
        });
    }
    mods
}

/// Flattens a `/search` response's hits into browser rows.
fn string_list(value: &serde_json::Value, key: &str) -> Vec<String> {
    value
        .get(key)
        .and_then(serde_json::Value::as_array)
        .map(|items| {
            items
                .iter()
                .filter_map(serde_json::Value::as_str)
                .map(str::trim)
                .filter(|s| !s.is_empty())
                .map(str::to_owned)
                .collect()
        })
        .unwrap_or_default()
}

/// Union of several list fields, preserving first-seen spelling/order. Search
/// hits expose `versions`/`categories`, while version endpoints use
/// `game_versions`/`loaders`; accepting both keeps the browser independent of
/// which endpoint produced the row.
fn merged_string_list(value: &serde_json::Value, keys: &[&str]) -> Vec<String> {
    let mut out: Vec<String> = Vec::new();
    for key in keys {
        for item in string_list(value, key) {
            if !out.iter().any(|seen| seen.eq_ignore_ascii_case(&item)) {
                out.push(item);
            }
        }
    }
    out
}

pub(crate) fn parse_search_hits(raw: &serde_json::Value) -> Vec<ModSearchResult> {
    raw.get("hits")
        .and_then(|hits| hits.as_array())
        .map(|hits| {
            hits.iter()
                .filter_map(|hit| {
                    let project_id = hit.get("project_id")?.as_str()?.to_owned();
                    Some(ModSearchResult {
                        title: hit
                            .get("title")
                            .and_then(|t| t.as_str())
                            .unwrap_or_default()
                            .to_owned(),
                        description: hit
                            .get("description")
                            .and_then(|d| d.as_str())
                            .unwrap_or_default()
                            .to_owned(),
                        icon_url: hit
                            .get("icon_url")
                            .and_then(|i| i.as_str())
                            .unwrap_or_default()
                            .to_owned(),
                        downloads: hit.get("downloads")?.as_u64().unwrap_or_default(),
                        author: hit
                            .get("author")
                            .and_then(|a| a.as_str())
                            .unwrap_or_default()
                            .to_owned(),
                        project_id,
                        // `/v2/search` hits use `versions` + `categories`
                        // (loaders live in the category list); version
                        // responses use `game_versions` + `loaders`.
                        game_versions: merged_string_list(hit, &["game_versions", "versions"]),
                        loaders: merged_string_list(
                            hit,
                            &["loaders", "categories", "display_categories"],
                        ),
                        compatible: true,
                    })
                })
                .collect()
        })
        .unwrap_or_default()
}

/// Picks the version row to install: the list is newest-first, so the first
/// entry wins. `Ok(None)` means "compatible build exists but carries no files".
fn pick_version_entry(raw: &serde_json::Value) -> Result<Option<&serde_json::Value>, String> {
    let list = raw
        .as_array()
        .ok_or_else(|| format!("unexpected Modrinth response: {raw}"))?;
    Ok(list.first())
}

/// Validates a server-supplied artifact filename as a single leaf name
/// before it is ever `join`ed onto a target directory: no separators, no
/// drive/ADS `:` , no `.`/`..`, no trailing dot/space, no control chars.
pub(crate) fn validate_leaf_filename(filename: &str) -> Result<String, String> {
    if filename.is_empty()
        || filename.trim() != filename
        || filename.ends_with('.')
        || filename == "."
        || filename == ".."
        || filename.contains('/')
        || filename.contains('\\')
        || filename.contains(':')
        || filename.chars().any(|c| c.is_control())
    {
        return Err(format!("invalid file name {filename:?}"));
    }
    Ok(filename.to_owned())
}

/// (url, filename, sha1, size) of the primary artifact of a version entry:
/// the flag-marked primary minimizes ambiguity, falling back to the first
/// file matching one of `exts` when a version carries no primary marker.
pub(crate) fn pick_primary_file(
    entry: &serde_json::Value,
    exts: &[&str],
) -> Option<(String, String, Option<String>, u64)> {
    let files = entry.get("files")?.as_array()?;
    let mut first_match = None;
    for file in files {
        let Some(filename) = file.get("filename").and_then(serde_json::Value::as_str) else {
            continue;
        };
        // A filename carrying separators/traversal is never a candidate:
        // it would escape the target dir at `join` time.
        if validate_leaf_filename(filename).is_err() {
            continue;
        }
        let lower = filename.to_ascii_lowercase();
        if !exts.iter().any(|ext| lower.ends_with(ext)) {
            continue;
        }
        let Some(url) = file.get("url").and_then(serde_json::Value::as_str) else {
            continue;
        };
        let sha1 = file
            .pointer("/hashes/sha1")
            .and_then(serde_json::Value::as_str)
            .map(str::to_owned);
        let size = file
            .get("size")
            .and_then(serde_json::Value::as_u64)
            .unwrap_or(0);
        let candidate = (url.to_owned(), filename.to_owned(), sha1, size);
        if file.get("primary") == Some(&serde_json::Value::Bool(true)) {
            return Some(candidate);
        }
        if first_match.is_none() {
            first_match = Some(candidate);
        }
    }
    first_match
}

/// `true` when the loader (or its search candidates) is LiteLoader.
pub(crate) fn is_liteloader(loader: &str) -> bool {
    loader_candidates(loader)
        .iter()
        .any(|tag| tag.trim().eq_ignore_ascii_case("liteloader"))
}

/// Picks the primary mod artifact of a version entry for the active
/// loader. LiteLoader versions ship `.litemod` (single-file mods), and that
/// file is preferred over any `.jar`; every other loader ships `.jar`.
pub(crate) fn pick_mod_primary_file(
    entry: &serde_json::Value,
    loader: &str,
) -> Option<(String, String, Option<String>, u64)> {
    if is_liteloader(loader)
        && let Some(file) = pick_primary_file(entry, &[".litemod"])
    {
        return Some(file);
    }
    pick_primary_file(entry, &[".jar"])
}

pub(crate) fn client_ua() -> String {
    twilight_downloader::user_agent()
}

/// Search facets block (project_type, optional version + loader pins,
/// optional OR'd category filters). Quilt searches cover both the `quilt`
/// and `fabric` category facets (OR groups), everything else pins one.
fn search_facets(
    project_type: &str,
    game_version: &str,
    loader: &str,
    categories: &[String],
) -> serde_json::Value {
    let project_type = project_type.trim().to_ascii_lowercase();
    let project_type = if project_type.is_empty() {
        "mod"
    } else {
        project_type.as_str()
    };
    // Modrinth facets are AND-of-ORs: every outer array must match, while
    // entries inside one array are alternatives. Keep project_type, version
    // and each category in their own AND group, and put all loader candidates
    // (quilt + fabric, legacy-fabric + fabric, ...) in a single OR group.
    let mut groups = vec![vec![format!("project_type:{project_type}")]];
    if !game_version.trim().is_empty() {
        groups.push(vec![format!("versions:{}", game_version.trim())]);
    }
    let loader_group: Vec<String> = loader_candidates(loader)
        .into_iter()
        .filter(|tag| !tag.is_empty())
        .map(|tag| format!("categories:{tag}"))
        .collect();
    if !loader_group.is_empty() {
        groups.push(loader_group);
    }
    for category in categories {
        let tag = category.trim().to_ascii_lowercase();
        if !tag.is_empty() {
            groups.push(vec![format!("categories:{tag}")]);
        }
    }
    serde_json::json!(groups)
}

/// Modrinth `index` sort; unknown values fall back to `relevance`. `updated`
/// and `newest` etc. are orthogonal to `facets`, so an empty query stays valid.
pub(crate) fn modrinth_index(index: &str) -> &'static str {
    match index.trim() {
        "downloads" => "downloads",
        "follows" => "follows",
        "newest" => "newest",
        "updated" => "updated",
        _ => "relevance",
    }
}

/// Searches Modrinth (`project_type`: mod by default, resourcepack or shader
/// for the pack tabs; version/loader facets when provided) — feeds the browser
/// modal. Most-installed first on empty queries.
#[tauri::command]
#[allow(clippy::too_many_arguments)] // flat IPC arguments map 1:1 to the wizard filters
pub async fn search_modrinth_mods(
    app: AppHandle,
    query: String,
    game_version: String,
    loader: String,
    categories: Option<Vec<String>>,
    index: Option<String>,
    project_type: Option<String>,
    show_incompatible: Option<bool>,
) -> Result<Vec<ModSearchResult>, String> {
    let settings = crate::accounts::load_settings(
        &crate::accounts::settings_path(&app)
            .await
            .unwrap_or_default(),
    )
    .await;
    search_modrinth_mods_core(
        API_BASE,
        settings.modrinth_token.as_deref(),
        &query,
        &game_version,
        &loader,
        categories.unwrap_or_default(),
        index.as_deref().unwrap_or_default(),
        project_type.as_deref().unwrap_or("mod"),
        show_incompatible.unwrap_or(false),
    )
    .await
}

/// Hermetic core: `api_base` + optional `token`; used by tests with loopback.
#[allow(clippy::too_many_arguments)]
pub(crate) async fn search_modrinth_mods_core(
    api_base: &str,
    token: Option<&str>,
    query: &str,
    game_version: &str,
    loader: &str,
    categories: Vec<String>,
    index: &str,
    project_type: &str,
    show_incompatible: bool,
) -> Result<Vec<ModSearchResult>, String> {
    let url = reqwest::Url::parse_with_params(
        format!("{}/search", api_base.trim_end_matches('/')).as_str(),
        &[
            ("query", query.trim()),
            ("limit", "40"),
            ("index", modrinth_index(index)),
            (
                "facets",
                &search_facets(
                    project_type.trim(),
                    if show_incompatible {
                        ""
                    } else {
                        game_version.trim()
                    },
                    if show_incompatible { "" } else { loader.trim() },
                    &categories,
                )
                .to_string(),
            ),
        ],
    )
    .map_err(|e| e.to_string())?;
    let client = reqwest::Client::new();
    let mut req = client
        .get(url)
        .header(reqwest::header::USER_AGENT, client_ua());
    if let Some(token) = token.map(str::trim).filter(|t| !t.is_empty()) {
        // Modrinth personal token attached via `Authorization` when configured.
        req = req.header(reqwest::header::AUTHORIZATION, token);
    }
    let raw = req
        .send()
        .await
        .map_err(|e| e.to_string())?
        .error_for_status()
        .map_err(|e| e.to_string())?
        .json::<serde_json::Value>()
        .await
        .map_err(|e| e.to_string())?;
    let mut hits = parse_search_hits(&raw);
    // A strict search already pinned version + loader in the facets, so the
    // server's answer is authoritative. Re-checking the summary fields here
    // used to drop every hit because `/v2/search` calls them `versions` and
    // `categories`, not `game_versions`/`loaders`. Keep the local check only
    // for the "show incompatible" mode (where those facets are omitted) and
    // treat an omitted summary field as unknown, never as incompatible.
    for hit in &mut hits {
        hit.compatible = if show_incompatible {
            hit.game_versions.is_empty()
                || hit.loaders.is_empty()
                || is_compatible(game_version, loader, &hit.game_versions, &hit.loaders)
        } else {
            true
        };
    }
    if !show_incompatible {
        hits.retain(|hit| hit.compatible);
    }
    Ok(hits)
}

/// Installs a Modrinth **modpack**: resolves the `.mrpack` file for the
/// selected version (or latest compatible) and installs it through the shared
/// `.mrpack` pipeline. `version_id` selects a specific version; blank = latest.
/// Returns the created instance id.
#[tauri::command]
pub async fn install_modrinth_modpack(
    app: AppHandle,
    project_id: String,
    version_id: Option<String>,
    instance_name: Option<String>,
) -> Result<String, String> {
    let entry = resolve_modpack_version_entry(&project_id, version_id.as_deref()).await?;
    let Some((url, _filename, sha1, _size)) = pick_primary_file(&entry, &[".mrpack"]) else {
        return Err(format!(
            "version {} carries no .mrpack artifact",
            entry
                .get("version_number")
                .and_then(|v| v.as_str())
                .unwrap_or("?")
        ));
    };
    let icon_url = project_icon_url(&project_id).await;
    let id = crate::modpack::install_pack_with_icon_verified(
        &app,
        &url,
        instance_name.as_deref().unwrap_or(""),
        icon_url.as_deref(),
        sha1.as_deref(),
    )
    .await?;
    crate::cas::maybe_auto_deduplicate(app);
    Ok(id)
}

/// Fetches a Modrinth project's `icon_url` for instance artwork; `None` on any
/// error (silent default fallback).
async fn project_icon_url(project_id: &str) -> Option<String> {
    let url = format!("{API_BASE}/project/{project_id}");
    let value = reqwest::Client::builder()
        .timeout(Duration::from_secs(5))
        .build()
        .ok()?
        .get(url)
        .header(reqwest::header::USER_AGENT, client_ua())
        .send()
        .await
        .ok()?
        .error_for_status()
        .ok()?
        .json::<serde_json::Value>()
        .await
        .ok()?;
    value
        .get("icon_url")
        .and_then(serde_json::Value::as_str)
        .map(str::trim)
        .filter(|icon| !icon.is_empty())
        .map(str::to_owned)
}

/// Fetches the version entry for a Modrinth modpack project.
async fn resolve_modpack_version_entry(
    project_id: &str,
    version_id: Option<&str>,
) -> Result<serde_json::Value, String> {
    let client = reqwest::Client::new();
    if let Some(version_id) = version_id.map(str::trim).filter(|v| !v.is_empty()) {
        let url = format!("{API_BASE}/project/{project_id}/version/{version_id}");
        return client
            .get(url)
            .header(reqwest::header::USER_AGENT, client_ua())
            .send()
            .await
            .map_err(|e| e.to_string())?
            .error_for_status()
            .map_err(|e| e.to_string())?
            .json::<serde_json::Value>()
            .await
            .map_err(|e| e.to_string());
    }
    // latest: first (Modrinth returns newest first)
    let url = format!("{API_BASE}/project/{project_id}/version");
    let versions = client
        .get(url)
        .header(reqwest::header::USER_AGENT, client_ua())
        .send()
        .await
        .map_err(|e| e.to_string())?
        .error_for_status()
        .map_err(|e| e.to_string())?
        .json::<Vec<serde_json::Value>>()
        .await
        .map_err(|e| e.to_string())?;
    versions
        .into_iter()
        .next()
        .ok_or_else(|| format!("no versions for Modrinth project {project_id}"))
}

/// Installs one mod: resolves the latest compatible Modrinth version of the
/// project and downloads its primary jar into the instance mods dir.
/// Returns the installed file name.
#[tauri::command]
pub async fn install_modrinth_mod(
    app: AppHandle,
    instance_id: String,
    project_id: String,
    game_version: String,
    loader: String,
) -> Result<String, String> {
    let mut names =
        install_mod_with_deps(app, instance_id, project_id, game_version, loader).await?;
    names
        .pop()
        .ok_or_else(|| "nothing was installed".to_owned())
}

fn validate_project_id(project_id: &str) -> Result<(), String> {
    if project_id.is_empty()
        || !project_id
            .chars()
            .all(|c| c.is_ascii_alphanumeric() || c == '-' || c == '_')
    {
        return Err(format!("invalid project id {project_id:?}"));
    }
    Ok(())
}

/// `/project/{id}/version` URL pinned to one game version (+ loader pin only
/// when provided — pack searches run keyless of loaders).
fn versions_url(
    api_base: &str,
    project_id: &str,
    game_version: &str,
    loader: &str,
) -> Result<reqwest::Url, String> {
    let base = format!("{api_base}/project/{project_id}/version");
    let tag = loader.trim().to_ascii_lowercase();
    if tag.is_empty() {
        return reqwest::Url::parse_with_params(
            base.as_str(),
            &[(
                "game_versions",
                &serde_json::json!([game_version.trim()]).to_string(),
            )],
        )
        .map_err(|e| e.to_string());
    }
    reqwest::Url::parse_with_params(
        base.as_str(),
        &[
            (
                "game_versions",
                &serde_json::json!([game_version.trim()]).to_string(),
            ),
            ("loaders", &serde_json::json!([tag]).to_string()),
        ],
    )
    .map_err(|e| e.to_string())
}

/// Latest version entry of `project_id` compatible with the game version +
/// loader (`None` = no compatible build). Quilt resolves native quilt builds
/// first, falling back to fabric builds. Shared by suggestions and installs.
pub(crate) async fn fetch_compatible_version(
    client: &reqwest::Client,
    api_base: &str,
    project_id: &str,
    game_version: &str,
    loader: &str,
) -> Result<Option<serde_json::Value>, String> {
    for tag in loader_candidates(loader) {
        let raw = client
            .get(versions_url(api_base, project_id, game_version, &tag)?)
            .header(reqwest::header::USER_AGENT, client_ua())
            .send()
            .await
            .map_err(|e| e.to_string())?
            .error_for_status()
            .map_err(|e| e.to_string())?
            .json::<serde_json::Value>()
            .await
            .map_err(|e| e.to_string())?;
        let entry = pick_version_entry(&raw).map(|entry| entry.cloned())?;
        if entry.is_some() {
            return Ok(entry);
        }
    }
    Ok(None)
}

/// Installs one Modrinth project's primary jar into `mods_dir`, resolving and
/// installing its `required` dependencies first (recursively, cycle-guarded
/// via `visited`). Returns every downloaded file name in install order.
/// AppHandle-free core for hermetic tests.
#[allow(clippy::too_many_arguments)]
async fn install_project_with_deps(
    client: &reqwest::Client,
    api_base: &str,
    mods_dir: &Path,
    cas_root: Option<&Path>,
    project_id: &str,
    game_version: &str,
    loader: &str,
    parent: Option<&str>,
    visited: &mut HashSet<String>,
    app_handle: Option<&AppHandle>,
) -> Result<Vec<String>, String> {
    validate_project_id(project_id)?;
    if !visited.insert(project_id.to_owned()) {
        return Ok(Vec::new()); // dependency diamond / cycle: already handled
    }
    let entry =
        match fetch_compatible_version(client, api_base, project_id, game_version, loader).await? {
            Some(entry) => entry,
            None => {
                return Err(incompatible_version_error(
                    client,
                    api_base,
                    project_id,
                    game_version,
                    loader,
                    parent,
                    None,
                )
                .await);
            }
        };

    // required dependencies install before the main jar; Quilt rewires
    // `fabric-api` to `qfapi` so raw Fabric API jars never land on Quilt
    let deps: Vec<String> = entry
        .get("dependencies")
        .and_then(serde_json::Value::as_array)
        .map(|deps| {
            deps.iter()
                .filter(|dep| {
                    dep.get("dependency_type")
                        .and_then(serde_json::Value::as_str)
                        == Some("required")
                })
                .filter_map(|dep| dep.get("project_id").and_then(serde_json::Value::as_str))
                .map(|dep| substitute_dependency(dep, loader).to_owned())
                .collect()
        })
        .unwrap_or_default();
    let mut installed = Vec::new();
    for dep in deps {
        // A unified jar lists every loader's deps in one flat array. Skip a
        // dep that only ships for the parent's other loader families.
        if fetch_compatible_version(client, api_base, &dep, game_version, loader)
            .await?
            .is_none()
            && cross_loader_dep_note(client, api_base, &dep, game_version, loader, &entry)
                .await?
                .is_some()
        {
            continue;
        }
        // boxed: async recursion needs indirection to be sized
        installed.extend(
            Box::pin(install_project_with_deps(
                client,
                api_base,
                mods_dir,
                cas_root,
                &dep,
                game_version,
                loader,
                Some(project_id),
                visited,
                app_handle,
            ))
            .await?,
        );
    }

    let Some((url, filename, sha1, _size)) = pick_mod_primary_file(&entry, loader) else {
        return Err(format!(
            "version {} carries no mod artifact",
            entry
                .get("version_number")
                .and_then(|v| v.as_str())
                .unwrap_or("?")
        ));
    };
    let filename = validate_leaf_filename(&filename)?;
    let dest = mods_dir.join(&filename);
    let expected_sha1 = sha1.clone();
    let reqs = [DownloadRequest {
        url,
        dest: dest.clone(),
        sha1,
    }];
    if let Some(app) = app_handle {
        let emitter = crate::downloads::ProgressEmitter::new(
            app,
            format!("modrinth-{project_id}"),
            filename.clone(),
        );
        let cb = crate::downloads::parallel_progress_callback(emitter.clone());
        let downloaded = ParallelDownloader::new(client.clone(), 4)
            .with_progress(cb)
            .download_all(&reqs)
            .await
            .map_err(|e| e.to_string())?;
        emitter.emit_complete(downloaded.len() as u64, reqs.len() as u64, 0, None);
    } else {
        ParallelDownloader::new(client.clone(), 4)
            .download_all(&reqs)
            .await
            .map_err(|e| e.to_string())?;
    }
    if let Some(cas_root) = cas_root {
        crate::mods::cas_dedupe_dest(cas_root, &dest).await?;
    }
    installed.push(filename.clone());
    // Provenance: only CDN-verified public artifacts get a record. The
    // crash scrubber uses this file to decide which mod names may be shared.
    // `mods_dir` is `<instance>/minecraft/mods`, so two levels up is the
    // instance directory that holds provenance and launch metadata.
    if let Some(instance_dir) = mods_dir.parent().and_then(Path::parent) {
        let _ = crate::provenance::record_public_mod(
            instance_dir,
            &filename,
            project_id,
            None,
            entry.get("version_number").and_then(|v| v.as_str()),
            "modrinth",
            expected_sha1.as_deref(),
        );
    }
    Ok(installed)
}

/// Installs one mod plus its `required` Modrinth dependencies (e.g.
/// `minecraft-access` pulling `fabric-api`) into the instance mods dir.
/// Returns every installed file name in install order.
#[tauri::command]
pub async fn install_mod_with_deps(
    app: AppHandle,
    instance_id: String,
    project_id: String,
    game_version: String,
    loader: String,
) -> Result<Vec<String>, String> {
    validate_instance_id(&instance_id)?;
    validate_project_id(&project_id)?;
    let root = instances_root(&app).await?;
    let dir = mods_dir(&root, &instance_id).await?;
    let cas_root = crate::mods::cas_root_if_enabled(&app).await?;
    let mut visited = HashSet::new();
    let installed = install_project_with_deps(
        &reqwest::Client::new(),
        API_BASE,
        &dir,
        cas_root.as_deref(),
        &project_id,
        &game_version,
        &loader,
        None,
        &mut visited,
        Some(&app),
    )
    .await?;
    crate::cas::maybe_auto_deduplicate(app);
    Ok(installed)
}

/// Downloads one resourcepack or shaderpack: resolves the latest compatible
/// Modrinth version of the project and fetches its primary file into
/// `resourcepacks` / `shaderpacks`. Returns the installed file name.
#[tauri::command]
pub async fn download_modrinth_pack(
    app: AppHandle,
    instance_id: String,
    project_id: String,
    game_version: String,
    project_type: String,
) -> Result<String, String> {
    let dir_name = match project_type.as_str() {
        "resourcepack" => "resourcepacks",
        "shader" => "shaderpacks",
        other => return Err(format!("unsupported project type {other:?}")),
    };
    validate_instance_id(&instance_id)?;
    validate_project_id(&project_id)?;
    let root = instances_root(&app).await?;
    let dir = root.join(&instance_id).join("minecraft").join(dir_name);
    tokio::fs::create_dir_all(&dir)
        .await
        .map_err(|e| e.to_string())?;
    // loader "" = no loaders facet / pin: packs are loader-agnostic zips
    let entry = match fetch_compatible_version(
        &reqwest::Client::new(),
        API_BASE,
        &project_id,
        game_version.trim(),
        "",
    )
    .await?
    {
        Some(entry) => entry,
        None => {
            return Err(incompatible_version_error(
                &reqwest::Client::new(),
                API_BASE,
                &project_id,
                game_version.trim(),
                "",
                None,
                None,
            )
            .await);
        }
    };
    let Some((url, filename, sha1, _size)) = pick_primary_file(&entry, &[".zip"]) else {
        return Err(format!(
            "version {} carries no .zip artifact",
            entry
                .get("version_number")
                .and_then(|v| v.as_str())
                .unwrap_or("?")
        ));
    };
    let filename = validate_leaf_filename(&filename)?;
    let dest = dir.join(&filename);
    let reqs = [DownloadRequest {
        url,
        dest: dest.clone(),
        sha1,
    }];
    let emitter = crate::downloads::ProgressEmitter::new(
        &app,
        format!("pack-{project_type}-{project_id}"),
        filename.clone(),
    );
    let cb = crate::downloads::parallel_progress_callback(emitter.clone());
    let downloaded = ParallelDownloader::new(reqwest::Client::new(), 4)
        .with_progress(cb)
        .download_all(&reqs)
        .await
        .map_err(|e| e.to_string())?;
    emitter.emit_complete(downloaded.len() as u64, reqs.len() as u64, 0, None);
    crate::cas::maybe_auto_deduplicate(app);
    Ok(filename)
}

/// One queued mod of the batch download review: the browser passes the
/// project id, its display title and (when the user pinned one) the exact
/// version id. `project_id` tolerates a JSON integer (CurseForge ids like
/// `1154099`) and is normalized to a string — never a Modrinth query when
/// `platform` says `curseforge`.
///
/// Deserialization is hand-written: a payload may carry both spellings at
/// once (`version` + `version_id`/`versionId`, `project_id` + `projectId`)
/// without tripping serde's `duplicate field` error. The explicit id wins.
#[derive(Debug, Clone, PartialEq)]
pub struct ModQueueItem {
    /// `"modrinth"` or `"curseforge"`; absent infers CurseForge for a
    /// numeric id and Modrinth otherwise (`1154099` is a CurseForge id).
    pub platform: Option<String>,
    /// Project id: Modrinth slug/id (string) or CurseForge numeric id.
    /// `projectId` is accepted as a fallback spelling.
    pub project_id: String,
    pub title: String,
    /// Pinned exact version: a Modrinth version id or a CurseForge file id
    /// (numeric or string); `None` resolves the newest compatible file.
    /// `version_id`/`versionId` are accepted; when both the explicit id and
    /// the legacy `version` key arrive, the explicit id wins.
    pub version: Option<String>,
    /// Explicit CurseForge file id when queued; `None` = latest compatible.
    pub file_id: Option<String>,
}

impl<'de> serde::Deserialize<'de> for ModQueueItem {
    fn deserialize<D>(deserializer: D) -> Result<Self, D::Error>
    where
        D: serde::Deserializer<'de>,
    {
        use serde::de::{IgnoredAny, MapAccess, Visitor};

        /// Read an optional string-or-integer id; `null` stays `None`.
        fn next_id<'de, A>(map: &mut A) -> Result<Option<String>, A::Error>
        where
            A: MapAccess<'de>,
        {
            Ok(map
                .next_value::<Option<crate::serde_id::StringOrInt>>()?
                .map(crate::serde_id::StringOrInt::into_string))
        }

        struct ItemVisitor;

        impl<'de> Visitor<'de> for ItemVisitor {
            type Value = ModQueueItem;

            fn expecting(&self, f: &mut std::fmt::Formatter<'_>) -> std::fmt::Result {
                f.write_str("a mod download queue item")
            }

            fn visit_map<A>(self, mut map: A) -> Result<Self::Value, A::Error>
            where
                A: MapAccess<'de>,
            {
                let mut platform: Option<String> = None;
                let mut project_id: Option<String> = None;
                let mut project_id_alias: Option<String> = None;
                let mut title = String::new();
                let mut version: Option<String> = None;
                let mut version_id: Option<String> = None;
                let mut version_id_alias: Option<String> = None;
                let mut file_id: Option<String> = None;

                while let Some(key) = map.next_key::<String>()? {
                    match key.as_str() {
                        "platform" => platform = map.next_value()?,
                        "project_id" => project_id = next_id(&mut map)?,
                        "projectId" => project_id_alias = next_id(&mut map)?,
                        "title" => title = map.next_value()?,
                        "version" => version = next_id(&mut map)?,
                        "version_id" => version_id = next_id(&mut map)?,
                        "versionId" => version_id_alias = next_id(&mut map)?,
                        "file_id" => file_id = next_id(&mut map)?,
                        _ => {
                            let _: IgnoredAny = map.next_value()?;
                        }
                    }
                }

                Ok(ModQueueItem {
                    platform,
                    project_id: project_id
                        .or(project_id_alias)
                        .ok_or_else(|| serde::de::Error::missing_field("project_id"))?,
                    title,
                    version: version_id.or(version_id_alias).or(version),
                    file_id,
                })
            }
        }

        deserializer.deserialize_map(ItemVisitor)
    }
}

/// One review-table row: a queued mod or an auto-added required dependency.
#[derive(Debug, Clone, PartialEq, Serialize)]
pub struct ModDownloadPreview {
    pub project_id: String,
    /// `"modrinth"` or `"curseforge"` — which CDN serves `url`.
    pub platform: String,
    pub title: String,
    pub version: String,
    pub filename: String,
    pub url: String,
    pub sha1: Option<String>,
    pub size: u64,
    /// Which queued mods pull this row in (empty for the queued roots).
    pub required_by: Vec<String>,
    /// A file with this name already sits in the instance mods dir.
    pub installed: bool,
    /// Non-blocking notes, e.g. a foreign-loader dep skipped from a unified jar.
    pub advisories: Vec<String>,
    /// `malware_detector::SecurityStatus`, when scanned. Non-blocking except
    /// `ConfirmedMalware`. Default `not_checked`.
    #[serde(default, skip_serializing_if = "Option::is_none")]
    pub security: Option<crate::malware_detector::SecurityStatus>,
    /// Clickable Modgrade page (`project.url`, default `https://modgrade.com`).
    #[serde(default, skip_serializing_if = "String::is_empty")]
    pub modgrade_url: String,
    /// `true` when hash verified live on Modrinth.
    #[serde(default)]
    pub modrinth_verified: bool,
    /// `"release"`, `"beta"`, or `"alpha"` (version_type / CurseForge releaseType).
    #[serde(default)]
    pub release_type: String,
}

/// Lowercased file names already in the mods dir (installed highlighting).
fn list_existing_files(dir: &Path) -> HashSet<String> {
    std::fs::read_dir(dir)
        .map(|entries| {
            entries
                .flatten()
                .filter_map(|e| e.file_name().into_string().ok())
                .map(|n| n.to_ascii_lowercase())
                .collect()
        })
        .unwrap_or_default()
}

/// One exact version entry by version id (`None` = 404).
async fn fetch_version_entry(
    client: &reqwest::Client,
    api_base: &str,
    project_id: &str,
    version_id: &str,
) -> Result<Option<serde_json::Value>, String> {
    let url = format!("{api_base}/project/{project_id}/version/{version_id}");
    let resp = client
        .get(url)
        .header(reqwest::header::USER_AGENT, client_ua())
        .send()
        .await
        .map_err(|e| e.to_string())?;
    if resp.status() == reqwest::StatusCode::NOT_FOUND {
        return Ok(None);
    }
    Ok(Some(
        resp.error_for_status()
            .map_err(|e| e.to_string())?
            .json::<serde_json::Value>()
            .await
            .map_err(|e| e.to_string())?,
    ))
}

/// Display title of a project (`/project/{id}`; falls back to the id).
async fn fetch_project_title(
    client: &reqwest::Client,
    api_base: &str,
    project_id: &str,
) -> Result<String, String> {
    let url = format!("{api_base}/project/{project_id}");
    let resp = client
        .get(url)
        .header(reqwest::header::USER_AGENT, client_ua())
        .send()
        .await
        .map_err(|e| e.to_string())?;
    if resp.status() == reqwest::StatusCode::NOT_FOUND {
        return Ok(project_id.to_owned());
    }
    let raw: serde_json::Value = resp
        .error_for_status()
        .map_err(|e| e.to_string())?
        .json()
        .await
        .map_err(|e| e.to_string())?;
    Ok(raw
        .get("title")
        .and_then(serde_json::Value::as_str)
        .unwrap_or(project_id)
        .to_owned())
}

/// Human-readable "no compatible build" error: resolves the project title
/// (and the parent mod that pulled it in, if any) so users see e.g.
/// `ModernFix (nmDcB62a)` instead of a bare project id. Best-effort: title
/// lookups fall back to the id and never mask the original failure.
async fn incompatible_version_error(
    client: &reqwest::Client,
    api_base: &str,
    project_id: &str,
    game_version: &str,
    loader: &str,
    parent_id: Option<&str>,
    parent_title: Option<&str>,
) -> String {
    let title = fetch_project_title(client, api_base, project_id)
        .await
        .unwrap_or_else(|_| project_id.to_owned());
    let loader = loader.trim();
    let loader_clause = if loader.is_empty() {
        String::new()
    } else {
        format!(" ({loader})")
    };
    let mut message = format!(
        "No compatible version of {title} ({project_id}) found for Minecraft {}{loader_clause}",
        game_version.trim()
    );
    if parent_id.is_some() || parent_title.is_some() {
        let parent = match (parent_title, parent_id) {
            (Some(title), Some(id)) => format!("{title} ({id})"),
            (Some(title), None) => title.to_owned(),
            (None, Some(id)) => format!(
                "{} ({id})",
                fetch_project_title(client, api_base, id)
                    .await
                    .unwrap_or_else(|_| id.to_owned())
            ),
            (None, None) => unreachable!(),
        };
        message.push_str(&format!(", required by {parent}"));
    }
    message
}

/// Recursively resolves one queued mod plus its required dependencies into
/// review rows (no downloads). Shared dependencies collect every parent;
/// `in_progress` guards cycles the same way installs do.
#[allow(clippy::too_many_arguments)]
async fn preview_project_with_deps(
    client: &reqwest::Client,
    api_base: &str,
    project_id: &str,
    title: Option<&str>,
    version_override: Option<&str>,
    game_version: &str,
    loader: &str,
    parent: Option<&str>,
    rows: &mut Vec<ModDownloadPreview>,
    index: &mut std::collections::HashMap<String, usize>,
    in_progress: &mut HashSet<String>,
    existing: &HashSet<String>,
) -> Result<(), String> {
    let project_id = substitute_dependency(project_id, loader);
    if let Some(&at) = index.get(project_id) {
        // already resolved: just record this parent
        if let Some(parent) = parent
            && !rows[at].required_by.iter().any(|r| r == parent)
        {
            rows[at].required_by.push(parent.to_owned());
        }
        return Ok(());
    }
    if !in_progress.insert(project_id.to_owned()) {
        return Ok(()); // cycle: resolved higher up the stack
    }
    validate_project_id(project_id)?;
    let entry = match version_override {
        Some(v) => fetch_version_entry(client, api_base, project_id, v)
            .await?
            .ok_or_else(|| format!("version {v:?} of {project_id} is unavailable"))?,
        None => match fetch_compatible_version(client, api_base, project_id, game_version, loader)
            .await?
        {
            Some(entry) => entry,
            None => {
                return Err(incompatible_version_error(
                    client,
                    api_base,
                    project_id,
                    game_version,
                    loader,
                    None,
                    parent,
                )
                .await);
            }
        },
    };
    let title = match title {
        Some(t) => t.to_owned(),
        None => fetch_project_title(client, api_base, project_id).await?,
    };

    let deps: Vec<String> = entry
        .get("dependencies")
        .and_then(serde_json::Value::as_array)
        .map(|deps| {
            deps.iter()
                .filter(|dep| {
                    dep.get("dependency_type")
                        .and_then(serde_json::Value::as_str)
                        == Some("required")
                })
                .filter_map(|dep| dep.get("project_id").and_then(serde_json::Value::as_str))
                .map(|dep| substitute_dependency(dep, loader).to_owned())
                .collect()
        })
        .unwrap_or_default();
    let mut advisories: Vec<String> = Vec::new();
    for dep in deps {
        // Unified-jar trap: a required dep may only exist for the parent's
        // other loader families (KotlinLangForge on Fabric). Skip it with a
        // non-blocking advisory instead of aborting the whole review queue.
        if fetch_compatible_version(client, api_base, &dep, game_version, loader)
            .await?
            .is_none()
            && let Some(note) =
                cross_loader_dep_note(client, api_base, &dep, game_version, loader, &entry).await?
        {
            advisories.push(note);
            continue;
        }
        // boxed: async recursion needs indirection to be sized
        Box::pin(preview_project_with_deps(
            client,
            api_base,
            &dep,
            None,
            None,
            game_version,
            loader,
            Some(&title),
            rows,
            index,
            in_progress,
            existing,
        ))
        .await?;
    }

    let Some((url, filename, sha1, size)) = pick_mod_primary_file(&entry, loader) else {
        return Err(format!(
            "version {} carries no mod artifact",
            entry
                .get("version_number")
                .and_then(|v| v.as_str())
                .unwrap_or("?")
        ));
    };
    let installed = existing.contains(&filename.to_ascii_lowercase());
    index.insert(project_id.to_owned(), rows.len());
    in_progress.remove(project_id);
    rows.push(ModDownloadPreview {
        project_id: project_id.to_owned(),
        platform: "modrinth".to_owned(),
        title,
        version: entry
            .get("version_number")
            .and_then(|v| v.as_str())
            .unwrap_or_default()
            .to_owned(),
        filename,
        url,
        sha1,
        size,
        required_by: parent.map(|p| vec![p.to_owned()]).unwrap_or_default(),
        installed,
        advisories,
        security: None,
        modgrade_url: crate::modgrade::MODGRADE_DOCS_URL.to_owned(),
        modrinth_verified: false,
        release_type: entry
            .get("version_type")
            .and_then(|v| v.as_str())
            .unwrap_or("release")
            .to_ascii_lowercase(),
    });
    Ok(())
}

/// Resolves the queued mods plus their recursive required dependencies into
/// review rows — the Freesm-style "confirm your selection" table before any
/// download starts.
#[tauri::command]
pub async fn preview_mod_download_queue(
    app: AppHandle,
    instance_id: String,
    projects: Vec<ModQueueItem>,
    game_version: String,
    loader: String,
) -> Result<Vec<ModDownloadPreview>, String> {
    validate_instance_id(&instance_id)?;
    let root = instances_root(&app).await?;
    let dir = mods_dir(&root, &instance_id).await?;
    let existing = list_existing_files(&dir);
    let client = reqwest::Client::new();
    let mut rows = Vec::new();
    let mut index = std::collections::HashMap::new();
    let mut in_progress = HashSet::new();
    for item in &projects {
        let platform = item
            .platform
            .clone()
            .unwrap_or_default()
            .trim()
            .to_ascii_lowercase();
        let numeric_id = item.project_id.parse::<u64>().is_ok();
        // explicit platform wins; absent infers CurseForge for a numeric id
        let is_curseforge = match platform.as_str() {
            "curseforge" => true,
            "modrinth" => false,
            _ => numeric_id,
        };
        if is_curseforge {
            // CurseForge ids are numeric; never query Modrinth for them.
            let mut cf = crate::curseforge::preview_curseforge_with_deps(
                &app,
                &item.project_id,
                item.title.as_str(),
                item.file_id.as_deref().or(item.version.as_deref()),
                &game_version,
                &loader,
                None,
                &existing,
            )
            .await?;
            // merge into the shared dedup machinery (CF and Modrinth keys
            // can't collide; CF ids are numeric strings in their own space)
            for row in cf.drain(..) {
                rows.push(row);
            }
            continue;
        }
        validate_project_id(&item.project_id)?;
        preview_project_with_deps(
            &client,
            API_BASE,
            &item.project_id,
            Some(&item.title),
            item.version.as_deref(),
            &game_version,
            &loader,
            None,
            &mut rows,
            &mut index,
            &mut in_progress,
            &existing,
        )
        .await?;
    }
    if let Ok(feed_res) = crate::modgrade::modgrade_malware_feed(app).await {
        for row in &mut rows {
            if row.platform == "modrinth" {
                let (status, modrinth_verified, _reason, modgrade_url) =
                    crate::malware_detector::evaluate_modrinth_project(
                        &feed_res.feed,
                        &row.project_id,
                        row.sha1.as_deref(),
                    );
                row.security = Some(status);
                row.modrinth_verified = modrinth_verified;
                row.modgrade_url = modgrade_url;
            }
        }
    }
    Ok(rows)
}

/// One compatible version of a project (newest-first inspector dropdown).
#[derive(Debug, Clone, PartialEq, Serialize)]
pub struct ModrinthVersionRow {
    /// Modrinth version id (the value the version override carries).
    pub id: String,
    pub version: String,
    pub version_type: String,
    pub date: String,
    /// `false` when exact `mc_version` + active `loader` don't match.
    pub compatible: bool,
    /// Game versions the version lists.
    pub game_versions: Vec<String>,
    /// Loader tags the version lists.
    pub loaders: Vec<String>,
}

/// The versions of `project_id` compatible with the game version + loader
/// (quilt covers both quilt and fabric loaders in one OR'd request).
async fn list_compatible_versions(
    client: &reqwest::Client,
    api_base: &str,
    project_id: &str,
    game_version: &str,
    loader: &str,
    show_incompatible: bool,
) -> Result<Vec<ModrinthVersionRow>, String> {
    let mut params = Vec::new();
    if !show_incompatible {
        params.push((
            "loaders",
            serde_json::json!(loader_candidates(loader)).to_string(),
        ));
    }
    if !show_incompatible && !game_version.trim().is_empty() {
        params.push((
            "game_versions",
            serde_json::json!([game_version.trim()]).to_string(),
        ));
    }
    let url = reqwest::Url::parse_with_params(
        format!("{api_base}/project/{project_id}/version").as_str(),
        &params,
    )
    .map_err(|e| e.to_string())?;
    let raw = client
        .get(url)
        .header(reqwest::header::USER_AGENT, client_ua())
        .send()
        .await
        .map_err(|e| e.to_string())?
        .error_for_status()
        .map_err(|e| e.to_string())?
        .json::<Vec<serde_json::Value>>()
        .await
        .map_err(|e| e.to_string())?;
    let mut rows: Vec<ModrinthVersionRow> = raw
        .iter()
        .map(|v| {
            let game_versions = string_list(v, "game_versions");
            let loaders = string_list(v, "loaders");
            let compatible = is_compatible(game_version, loader, &game_versions, &loaders);
            ModrinthVersionRow {
                id: v
                    .get("id")
                    .and_then(serde_json::Value::as_str)
                    .unwrap_or_default()
                    .to_owned(),
                version: v
                    .get("version_number")
                    .and_then(serde_json::Value::as_str)
                    .unwrap_or_default()
                    .to_owned(),
                version_type: v
                    .get("version_type")
                    .and_then(serde_json::Value::as_str)
                    .unwrap_or_default()
                    .to_owned(),
                date: v
                    .get("date_published")
                    .and_then(serde_json::Value::as_str)
                    .unwrap_or_default()
                    .to_owned(),
                compatible,
                game_versions,
                loaders,
            }
        })
        .collect();
    if !show_incompatible {
        rows.retain(|row| row.compatible);
    }
    Ok(rows)
}

/// Full project details for the browser inspector: `/project/{id}` body plus
/// the compatible version dropdown rows.
#[tauri::command]
pub async fn get_modrinth_project_details(
    project_id: String,
    game_version: String,
    loader: String,
    show_incompatible: Option<bool>,
) -> Result<serde_json::Value, String> {
    validate_project_id(&project_id)?;
    let client = reqwest::Client::new();
    let project: serde_json::Value = client
        .get(format!("{API_BASE}/project/{project_id}"))
        .header(reqwest::header::USER_AGENT, client_ua())
        .send()
        .await
        .map_err(|e| e.to_string())?
        .error_for_status()
        .map_err(|e| e.to_string())?
        .json()
        .await
        .map_err(|e| e.to_string())?;
    let versions = list_compatible_versions(
        &client,
        API_BASE,
        &project_id,
        &game_version,
        &loader,
        show_incompatible.unwrap_or(false),
    )
    .await?;
    Ok(serde_json::json!({
        "project_id": project_id,
        "title": project.get("title").and_then(serde_json::Value::as_str).unwrap_or_default(),
        "description": project.get("description").and_then(serde_json::Value::as_str).unwrap_or_default(),
        "body": project.get("body").and_then(serde_json::Value::as_str).unwrap_or_default(),
        "downloads": project.get("downloads").and_then(serde_json::Value::as_u64).unwrap_or(0),
        "author": project.get("owner").and_then(serde_json::Value::as_str).unwrap_or_default(),
        "icon_url": project.get("icon_url").and_then(serde_json::Value::as_str).unwrap_or_default(),
        "versions": versions,
    }))
}

/// One artifact of the batch download (a checked review-table row).
#[derive(Debug, Clone, PartialEq, serde::Deserialize)]
pub struct BatchFile {
    pub url: String,
    pub filename: String,
    pub sha1: Option<String>,
    /// `"modrinth"` (default CDN `*.modrinth.com`) or `"curseforge"`
    /// (CurseForge CDN `*.forgecdn.net`).
    #[serde(default)]
    pub platform: Option<String>,
}

async fn run_mod_batch(
    app: &AppHandle,
    instance_id: &str,
    files: Vec<BatchFile>,
    task: Option<crate::tasks::TaskHandle>,
) -> Result<Vec<String>, String> {
    validate_instance_id(instance_id)?;
    let root = instances_root(app).await?;
    let dir = mods_dir(&root, instance_id).await?;
    let mut reqs = Vec::with_capacity(files.len());
    let mut platforms: Vec<String> = Vec::with_capacity(files.len());
    for file in files {
        // trust boundary: the webview names the file, so keep the write
        // inside the mods dir and the fetch on the allowed CDNs
        validate_leaf_filename(&file.filename)?;
        let host = reqwest::Url::parse(&file.url)
            .ok()
            .and_then(|u| u.host_str().map(str::to_owned))
            .unwrap_or_default();
        let platform = file
            .platform
            .clone()
            .unwrap_or_else(|| "modrinth".to_owned());
        let allowed = if platform.eq_ignore_ascii_case("curseforge") {
            twilight_downloader::host_is_domain_or_subdomain(&host, "forgecdn.net")
        } else {
            twilight_downloader::host_is_domain_or_subdomain(&host, "modrinth.com")
        };
        if !file.url.starts_with("https://") || !allowed {
            return Err(format!("downloads must come from the {} CDN", platform));
        }
        let filename = if platform.eq_ignore_ascii_case("curseforge") {
            crate::modpack::curse_file_name(&file.filename, &file.url)
        } else {
            file.filename.clone()
        };
        platforms.push(if platform.eq_ignore_ascii_case("curseforge") {
            "curseforge".to_owned()
        } else {
            "modrinth".to_owned()
        });
        reqs.push(DownloadRequest {
            url: file.url,
            dest: dir.join(&filename),
            sha1: file.sha1,
        });
    }
    let cas_root = crate::mods::cas_root_if_enabled(app).await?;
    let emitter = crate::downloads::ProgressEmitter::new(app, "modrinth-batch", "Mods download");
    let cb = crate::downloads::parallel_progress_callback(emitter.clone());
    let progress_task = task.clone();
    let cb = move |progress: twilight_downloader::DownloadProgress| {
        if let Some(handle) = progress_task.as_ref() {
            let total_bytes = progress
                .total_bytes_known
                .then_some(progress.known_total_bytes);
            handle.progress(
                progress.completed_files,
                progress.total_files,
                progress.downloaded_bytes,
                total_bytes,
            );
        }
        cb(progress);
    };
    let downloader = ParallelDownloader::new(reqwest::Client::new(), 6).with_progress(cb);
    let download_fut = downloader.download_all(&reqs);
    let downloaded = match task.as_ref() {
        Some(handle) => {
            tokio::select! {
                biased;
                _ = handle.cancelled() => return Err("download cancelled".to_owned()),
                result = download_fut => result,
            }
        }
        None => download_fut.await,
    }
    .map_err(|e| e.to_string())?;
    emitter.emit_complete(downloaded.len() as u64, reqs.len() as u64, 0, None);
    if let Some(cas_root) = cas_root.as_deref() {
        for file in &downloaded {
            crate::mods::cas_dedupe_dest(cas_root, &file.dest).await?;
        }
    }
    for (i, req) in reqs.iter().enumerate() {
        let name = req
            .dest
            .file_name()
            .and_then(|n| n.to_str())
            .unwrap_or_default();
        let platform = platforms.get(i).map(String::as_str).unwrap_or("modrinth");
        let (project_id, version) = if platform == "curseforge" {
            (name.to_owned(), None)
        } else {
            crate::provenance::modrinth_ids_from_url(&req.url)
                .unwrap_or_else(|| (name.to_owned(), None))
        };
        let _ = crate::provenance::record_public_mod(
            &root.join(instance_id),
            name,
            &project_id,
            None,
            version.as_deref(),
            platform,
            req.sha1.as_deref(),
        );
    }
    crate::cas::maybe_auto_deduplicate(app.clone());
    let names: Vec<String> = downloaded
        .into_iter()
        .map(|f| {
            f.dest
                .file_name()
                .map(|n| n.to_string_lossy().into_owned())
                .unwrap_or_default()
        })
        .collect();
    if let Some(handle) = task.as_ref() {
        handle.complete();
    }
    Ok(names)
}

#[tauri::command]
pub async fn install_modrinth_batch(
    app: AppHandle,
    instance_id: String,
    files: Vec<BatchFile>,
) -> Result<Vec<String>, String> {
    let task = crate::tasks::registry_from_app(&app).map(|registry| {
        registry.start(
            crate::tasks::NewTask::new(
                format!("Mods: Downloading {} file(s)", files.len()),
                crate::tasks::TaskKind::Download,
            )
            .with_total_steps(files.len() as u64),
        )
    });
    if let Some(handle) = task.as_ref() {
        let app_retry = app.clone();
        let instance_retry = instance_id.clone();
        let files_retry = files.clone();
        handle.set_retry(move |fresh| {
            let app = app_retry.clone();
            let instance_id = instance_retry.clone();
            let files = files_retry.clone();
            tauri::async_runtime::spawn(async move {
                if let Err(err) =
                    run_mod_batch(&app, &instance_id, files, Some(fresh.clone())).await
                {
                    fresh.fail(err);
                }
            });
        });
    }
    let result = run_mod_batch(&app, &instance_id, files, task.clone()).await;
    if let Err(err) = &result
        && let Some(handle) = task.as_ref()
    {
        handle.fail(err.clone());
    }
    result
}

/// Modrinth slugs of the BareBones core mods with keyless downloads; Scalar
/// Legacy is CurseForge-only, so it is not part of the zero-key flow.
pub(crate) const CLEANROOM_CORE_MODS: &[&str] = &["fugue", "mixinbooter", "configanytime"];

/// One-click install of the Modrinth-hosted BareBones core mods (Fugue,
/// MixinBooter, ConfigAnytime) for 1.12.2 forge: no keys, every fetch stays on
/// api.modrinth.com / the Modrinth CDN. Marks the gate satisfied on success —
/// Scalar Legacy is dropped (CurseForge-only); the UI tells the user.
#[tauri::command]
pub async fn install_cleanroom_core_mods(
    app: AppHandle,
    instance_id: String,
) -> Result<Vec<String>, String> {
    validate_instance_id(&instance_id)?;
    let root = instances_root(&app).await?;
    let dir = mods_dir(&root, &instance_id).await?;
    let client = reqwest::Client::new();
    let cas_root = crate::mods::cas_root_if_enabled(&app).await?;
    let mut installed = Vec::new();
    for slug in CLEANROOM_CORE_MODS {
        installed.extend(
            install_project_with_deps(
                &client,
                API_BASE,
                &dir,
                cas_root.as_deref(),
                slug,
                "1.12.2",
                "forge",
                None,
                &mut HashSet::new(),
                Some(&app),
            )
            .await?,
        );
    }
    // the three core mods satisfy the gate on their own (Scalar dropped), so
    // write the same verified-import marker the CurseForge importer writes
    std::fs::write(
        dir.join(twilight_launch::BAREBONES_MARKER_FILE),
        "modrinth core mods\n",
    )
    .map_err(|e| e.to_string())?;
    crate::cas::maybe_auto_deduplicate(app);
    Ok(installed)
}

#[tauri::command]
pub async fn suggest_accessibility_mods(
    game_version: String,
    loader: String,
    blind_mode: bool,
    deaf_mode: bool,
) -> Result<Vec<AccessibilityModSuggestion>, String> {
    suggest_accessibility_mods_core(
        &reqwest::Client::new(),
        API_BASE,
        &game_version,
        &loader,
        blind_mode,
        deaf_mode,
    )
    .await
}

/// AppHandle-free core of `suggest_accessibility_mods` for hermetic tests.
pub(crate) async fn suggest_accessibility_mods_core(
    client: &reqwest::Client,
    api_base: &str,
    game_version: &str,
    loader: &str,
    blind_mode: bool,
    deaf_mode: bool,
) -> Result<Vec<AccessibilityModSuggestion>, String> {
    if !loader.trim().eq_ignore_ascii_case("fabric") && !loader.trim().eq_ignore_ascii_case("quilt")
    {
        // the curated catalog targets Fabric/Quilt; other loaders get nothing yet
        return Ok(Vec::new());
    }
    let mut out = Vec::new();
    for candidate in accessibility_candidates(blind_mode, deaf_mode) {
        let compatible =
            fetch_compatible_version(client, api_base, candidate.project_id, game_version, loader)
                .await?
                .is_some();
        if compatible {
            out.push(candidate);
        }
    }
    Ok(out)
}

#[cfg(test)]
mod tests {
    use super::*;

    /// Regression: the review modal used to send both `version` and
    /// `version_id`; serde aliases treated them as one field and failed with
    /// `duplicate field 'version'`. Both version spellings and both project
    /// id spellings must coexist, including a numeric CurseForge id.
    #[test]
    fn mod_queue_item_accepts_duplicate_version_and_project_id_spellings() {
        let item: ModQueueItem = serde_json::from_value(serde_json::json!({
            "platform": "curseforge",
            "project_id": 1154099,
            "projectId": "1154099",
            "title": "TestMod",
            "version": "v1",
            "version_id": "v1",
            "versionId": "v1",
            "file_id": 987654
        }))
        .unwrap();
        assert_eq!(item.project_id, "1154099");
        assert_eq!(item.platform.as_deref(), Some("curseforge"));
        assert_eq!(item.title, "TestMod");
        assert_eq!(item.version.as_deref(), Some("v1"));
        assert_eq!(item.file_id.as_deref(), Some("987654"));
    }

    /// The canonical `version_id` wins when a legacy `version` key rides
    /// along; absent ids resolve to `None` instead of an error.
    #[test]
    fn mod_queue_item_prefers_explicit_version_id() {
        let item: ModQueueItem = serde_json::from_value(serde_json::json!({
            "project_id": "AANobbMI",
            "version": "display-1.0",
            "version_id": "Vabc123"
        }))
        .unwrap();
        assert_eq!(item.project_id, "AANobbMI");
        assert_eq!(item.version.as_deref(), Some("Vabc123"));
        assert_eq!(item.platform, None);
        assert_eq!(item.file_id, None);

        let unpinned: ModQueueItem = serde_json::from_value(serde_json::json!({
            "project_id": "AANobbMI"
        }))
        .unwrap();
        assert_eq!(unpinned.version, None);
    }

    /// Hermetic Modrinth **modpack** search + version selection against a
    /// loopback stand-in (no network).
    #[tokio::test]
    async fn modpack_search_and_version_selection_hermetic() {
        let search_body = r#"{"hits":[{"project_id":"AABBCC","title":"My Pack","description":"desc","icon_url":"","downloads":123,"author":"someone","project_type":"modpack"}],"total_hits":1,"offset":0,"limit":40}"#;
        let versions_body = r#"[{"id":"V1","version_number":"1.0.0","version_type":"release","date_published":"2024-01-01T00:00:00Z","files":[{"filename":"mypack-1.0.0.mrpack","primary":true,"url":"http://loopback/mypack-1.0.0.mrpack","hashes":{"sha1":"abc"},"size":10}]}]"#;
        let api = loopback_api(|_base| {
            vec![
                ("/v2/search", 200, search_body.to_owned()),
                ("/v2/project/AABBCC/version", 200, versions_body.to_owned()),
                (
                    "/v2/project/AABBCC/version/V1",
                    200,
                    r#"{"id":"V1","version_number":"1.0.0","version_type":"release","files":[{"filename":"mypack-1.0.0.mrpack","primary":true,"url":"http://loopback/mypack-1.0.0.mrpack"}]}"#.to_owned(),
                ),
            ]
        });
        let client = reqwest::Client::new();
        let hits = search_modrinth_mods_core(
            &api,
            None,
            "",
            "",
            "",
            vec![],
            "relevance",
            "modpack",
            false,
        )
        .await
        .unwrap();
        assert_eq!(hits.len(), 1);
        assert_eq!(hits[0].project_id, "AABBCC");
        let versions = list_compatible_versions(&client, &api, "AABBCC", "", "", false)
            .await
            .unwrap();
        assert_eq!(versions.len(), 1);
        assert_eq!(versions[0].id, "V1");
        let entry = client
            .get(format!("{api}/project/AABBCC/version/V1"))
            .send()
            .await
            .unwrap()
            .json::<serde_json::Value>()
            .await
            .unwrap();
        let picked = pick_primary_file(&entry, &[".mrpack"]).expect(".mrpack artifact");
        assert_eq!(picked.1, "mypack-1.0.0.mrpack");
        assert!(picked.0.ends_with("mypack-1.0.0.mrpack"));
    }

    #[tokio::test]
    async fn version_rows_flag_and_hide_incompatible_when_strict_hermetic() {
        let body = r#"[
          {"id":"OLD","version_number":"1.0.0","version_type":"release","date_published":"2024-01-01T00:00:00Z","game_versions":["26.3"],"loaders":["fabric"]},
          {"id":"NEW","version_number":"2.0.0","version_type":"release","date_published":"2024-02-01T00:00:00Z","game_versions":["26.4-pre-3"],"loaders":["fabric"]},
          {"id":"FORGE","version_number":"3.0.0","version_type":"release","date_published":"2024-03-01T00:00:00Z","game_versions":["26.4-pre-3"],"loaders":["forge"]}
        ]"#;
        let api = loopback_api(|_| vec![("/v2/project/AABBCC/version", 200, body.to_owned())]);
        let client = reqwest::Client::new();
        // strict: only the exact mc_version + loader row survives
        let strict =
            list_compatible_versions(&client, &api, "AABBCC", "26.4-pre-3", "fabric", false)
                .await
                .unwrap();
        assert_eq!(strict.len(), 1, "{strict:?}");
        assert_eq!(strict[0].id, "NEW");
        assert!(strict[0].compatible);
        // included: every row is returned, incompatible ones flagged
        let loose = list_compatible_versions(&client, &api, "AABBCC", "26.4-pre-3", "fabric", true)
            .await
            .unwrap();
        assert_eq!(loose.len(), 3);
        let old = loose.iter().find(|row| row.id == "OLD").unwrap();
        assert!(!old.compatible);
        assert_eq!(old.game_versions, vec!["26.3".to_owned()]);
        let forge = loose.iter().find(|row| row.id == "FORGE").unwrap();
        assert!(!forge.compatible);
        let new = loose.iter().find(|row| row.id == "NEW").unwrap();
        assert!(new.compatible);
    }

    #[test]
    fn loader_matching_accepts_fabric_derivatives_only() {
        let fabric = vec!["fabric".to_owned()];
        assert!(loader_matches("quilt", &fabric));
        assert!(loader_matches("legacy-fabric", &fabric));
        assert!(loader_matches("ornithe", &fabric));
        assert!(!loader_matches("neoforge", &fabric));
        let neoforge = vec!["neoforge".to_owned()];
        assert!(loader_matches("NeoForge", &neoforge));
        // Forge and NeoForge are separate loaders for the compatibility badge
        assert!(!loader_matches("forge", &neoforge));
        assert!(loader_matches("", &[]));
    }

    #[test]
    fn exact_version_match_is_required() {
        let versions = vec!["26.3".to_owned(), "26.4-pre-3".to_owned()];
        assert!(version_matches("26.4-pre-3", &versions));
        assert!(version_matches("26.3", &versions));
        assert!(!version_matches("26.4", &versions));
        assert!(version_matches("", &[]));
    }

    #[test]
    fn search_hits_flatten_and_skip_broken_rows() {
        let raw: serde_json::Value = serde_json::from_str(
            r#"{
              "hits": [
                {"project_id":"AABB1122CCDD4455","title":"Sodium","description":"Modern rendering engine.",
                 "icon_url":"https://cdn.modrinth.com/a.png","downloads":4210000,"author":"jellysquid3"},
                {"project_id":"EEFF5566AABB7788","title":"Lithium","description":"Game logic optimizations.",
                 "icon_url":"","downloads":3300000,"author":"jellysquid3"},
                {"project_id":"not-an-id-with-dashes","title":"Broken"}
              ]
            }"#,
        )
        .unwrap();

        let rows = parse_search_hits(&raw);
        // the third hit carries no downloads number -> dropped as broken
        assert_eq!(rows.len(), 2);
        assert_eq!(rows[0].title, "Sodium");
        assert_eq!(rows[0].project_id, "AABB1122CCDD4455");
        assert_eq!(rows[0].downloads, 4_210_000);
        assert_eq!(rows[0].author, "jellysquid3");
        assert_eq!(rows[1].icon_url, "");
    }

    #[test]
    fn search_hits_read_versions_and_categories_from_the_search_schema() {
        // Real `/v2/search` hit shape: versions + categories (loaders included
        // in categories), not game_versions + loaders.
        let raw: serde_json::Value = serde_json::from_str(
            r#"{"hits":[{
              "project_id":"AABB1122CCDD4455","title":"Sodium",
              "description":"Modern rendering engine.","icon_url":"",
              "downloads":4210000,"author":"jellysquid3",
              "categories":["fabric","optimization"],
              "display_categories":["optimization"],
              "versions":["26.3","26.4-pre-3"]
            }]}"#,
        )
        .unwrap();

        let rows = parse_search_hits(&raw);
        assert_eq!(rows.len(), 1);
        assert_eq!(rows[0].game_versions, ["26.3", "26.4-pre-3"]);
        assert!(rows[0].loaders.iter().any(|tag| tag == "fabric"));
        assert!(is_compatible(
            "26.3",
            "fabric",
            &rows[0].game_versions,
            &rows[0].loaders
        ));
    }

    #[tokio::test]
    async fn empty_query_fabric_26_3_keeps_faceted_search_hits() {
        let body = r#"{"hits":[{
          "project_id":"AABB1122CCDD4455","title":"Sodium",
          "description":"Modern rendering engine.","icon_url":"",
          "downloads":4210000,"author":"jellysquid3",
          "categories":["fabric","optimization"],
          "display_categories":["optimization"],
          "versions":["26.3"]
        }],"total_hits":1,"offset":0,"limit":40}"#;
        let api = loopback_api(|_| vec![("/v2/search", 200, body.to_owned())]);
        let hits =
            search_modrinth_mods_core(&api, None, "", "26.3", "fabric", vec![], "", "mod", false)
                .await
                .unwrap();
        assert_eq!(hits.len(), 1, "faceted hits must not be post-filtered out");
        assert_eq!(hits[0].title, "Sodium");
        assert!(hits[0].compatible);
    }

    #[test]
    fn primary_file_prefers_primary_jars_and_resolves_sha1() {
        let entry: serde_json::Value = serde_json::from_str(
            r#"{
              "version_number": "0.16.9",
              "files": [
                {"filename":"source.zip","primary":false,
                 "url":"https://cdn.modrinth.com/x/source.zip"},
                {"filename":"sodium.jar","primary":true,
                 "url":"https://cdn.modrinth.com/x/sodium.jar",
                 "hashes":{"sha1":"abc123"}},
                {"filename":"aux.jar","primary":false,
                 "url":"https://cdn.modrinth.com/x/aux.jar"}
              ]
            }"#,
        )
        .unwrap();

        let (url, filename, sha1, _size) = pick_primary_file(&entry, &[".jar"]).unwrap();
        assert_eq!(filename, "sodium.jar");
        assert_eq!(url, "https://cdn.modrinth.com/x/sodium.jar");
        assert_eq!(sha1.as_deref(), Some("abc123"));

        // no primary flag present -> first .jar wins
        let bare: serde_json::Value = serde_json::from_str(
            r#"{"files":[{"filename":"first.jar","url":"https://cdn/f.jar"}]}"#,
        )
        .unwrap();
        let (_, filename, _, _) = pick_primary_file(&bare, &[".jar"]).unwrap();
        assert_eq!(filename, "first.jar");

        // empty version list means "no compatible build"
        assert!(
            pick_version_entry(&serde_json::json!([]))
                .unwrap()
                .is_none()
        );
        assert_eq!(
            pick_version_entry(&serde_json::json!([{"version_number":"1"}]))
                .unwrap()
                .and_then(|e| e.get("version_number"))
                .and_then(|v| v.as_str()),
            Some("1")
        );
    }

    #[test]
    fn modrinth_index_is_whitelisted_and_updated_does_not_conflict() {
        assert_eq!(modrinth_index(""), "relevance");
        assert_eq!(modrinth_index("relevance"), "relevance");
        assert_eq!(modrinth_index("updated"), "updated");
        assert_eq!(modrinth_index("downloads"), "downloads");
        assert_eq!(modrinth_index("newest"), "newest");
        assert_eq!(modrinth_index("follows"), "follows");
        assert_eq!(modrinth_index("bogus"), "relevance");
    }

    #[test]
    fn facets_pin_project_type_gaps_stay_lean() {
        assert_eq!(
            search_facets("mod", "1.21.4", "Fabric", &[]),
            serde_json::json!([
                ["project_type:mod"],
                ["versions:1.21.4"],
                ["categories:fabric"]
            ])
        );
        assert_eq!(
            search_facets("mod", "  ", "", &[]),
            serde_json::json!([["project_type:mod"]])
        );
        // pack tabs pin resourcepack/shader and skip the loader facet
        assert_eq!(
            search_facets("resourcepack", "1.21.4", "", &[]),
            serde_json::json!([["project_type:resourcepack"], ["versions:1.21.4"]])
        );
    }

    #[test]
    fn liteloader_facets_pin_only_the_liteloader_category() {
        // LiteLoader-only instances search strictly the liteloader
        // category - never forge/neoforge unless the instance's Version
        // Components also contain Forge alongside LiteLoader.
        assert_eq!(
            search_facets("mod", "1.12.2", "LiteLoader", &[]),
            serde_json::json!([
                ["project_type:mod"],
                ["versions:1.12.2"],
                ["categories:liteloader"]
            ])
        );
        assert_eq!(
            search_facets("mod", "  ", "liteloader", &[]),
            serde_json::json!([["project_type:mod"], ["categories:liteloader"]])
        );
    }

    #[test]
    fn liteloader_matching_is_strict() {
        // a LiteLoader loader pin only accepts versions that list the
        // liteloader tag; forge-only versions are incompatible
        assert!(loader_matches("liteloader", &["liteloader".to_owned()]));
        assert!(!loader_matches("liteloader", &["forge".to_owned()]));
        assert!(!loader_matches("liteloader", &["neoforge".to_owned()]));
        assert!(loader_matches(
            "liteloader",
            &["liteloader".to_owned(), "forge".to_owned()]
        ));
    }

    #[test]
    fn pick_mod_primary_file_prefers_litemod_for_liteloader() {
        // a LiteLoader version may carry both .jar and .litemod files; the
        // .litemod is the primary file
        let entry: serde_json::Value = serde_json::json!({
            "files": [
                {"filename":"mod.jar","primary":true,"url":"https://cdn.modrinth.com/x/mod.jar"},
                {"filename":"mod.litemod","primary":false,"url":"https://cdn.modrinth.com/x/mod.litemod","hashes":{"sha1":"abc"},"size":5}
            ]
        });
        let picked = pick_mod_primary_file(&entry, "liteloader").expect("litemod artifact");
        assert_eq!(picked.1, "mod.litemod");
        assert_eq!(picked.2.as_deref(), Some("abc"));
        // non-LiteLoader loaders keep the .jar preference
        let picked = pick_mod_primary_file(&entry, "fabric").unwrap();
        assert_eq!(picked.1, "mod.jar");
        // a LiteLoader version without .litemod falls back to .jar
        let jar_only: serde_json::Value = serde_json::json!({"files":[
            {"filename":"mod.jar","primary":true,"url":"https://cdn.modrinth.com/x/mod.jar"}
        ]});
        let picked = pick_mod_primary_file(&jar_only, "liteloader").unwrap();
        assert_eq!(picked.1, "mod.jar");
    }

    #[test]
    fn validate_leaf_filename_accepts_litemod_archives() {
        assert!(validate_leaf_filename("liteloader-extra.litemod").is_ok());
        assert!(validate_leaf_filename("some-mod.litemod.disabled").is_ok());
        // traversal and separator forms are still rejected
        assert!(validate_leaf_filename("../evil.litemod").is_err());
        assert!(validate_leaf_filename("sub/evil.litemod").is_err());
    }

    #[test]
    fn quilt_facets_cover_fabric_and_categories_or_together() {
        // quilt OR fabric loaders, plus one OR group per picked category
        assert_eq!(
            search_facets(
                "mod",
                "1.21.4",
                "Quilt",
                &["Optimization".to_owned(), " Utility".to_owned()]
            ),
            serde_json::json!([
                ["project_type:mod"],
                ["versions:1.21.4"],
                ["categories:quilt", "categories:fabric"],
                ["categories:optimization"],
                ["categories:utility"]
            ])
        );
    }

    #[test]
    fn quilt_substitutes_fabric_api_dependency() {
        // only quilt rewires the raw Fabric API requirement; fabric keeps it
        assert_eq!(substitute_dependency(FABRIC_API_ID, "quilt"), QFAPI_ID);
        assert_eq!(substitute_dependency(FABRIC_API_ID, "Quilt"), QFAPI_ID);
        assert_eq!(
            substitute_dependency(FABRIC_API_ID, "fabric"),
            FABRIC_API_ID
        );
        assert_eq!(
            substitute_dependency("cloth-config", "quilt"),
            "cloth-config"
        );
        assert_eq!(substitute_dependency(FABRIC_API_ID, "ornithe"), OSL_ID);
        // loader candidates: quilt resolves native quilt first, then fabric
        assert_eq!(
            loader_candidates("Quilt"),
            vec!["quilt".to_owned(), "fabric".to_owned()]
        );
        assert_eq!(loader_candidates("Fabric"), vec!["fabric".to_owned()]);
        assert_eq!(
            loader_candidates("ornithe"),
            vec!["ornithe".to_owned(), "fabric".to_owned()]
        );
        assert_eq!(loader_candidates(""), vec![String::new()]);
    }

    /// Canned `/version` response: one compatible release with the primary
    /// jar served from the loopback and the given dependencies array.
    fn version_json(base: &str, jar: &str, deps: &str) -> String {
        format!(
            r#"[{{"version_number":"1.0.0","files":[{{"filename":"{jar}","primary":true,"url":"{base}/jar/{jar}"}}],"dependencies":{deps}}}]"#
        )
    }

    /// One-shot loopback Modrinth stand-in: answers every connection with the
    /// canned body for the request path (404 otherwise), then closes.
    fn loopback_api(routes: impl FnOnce(&str) -> Vec<(&'static str, u16, String)>) -> String {
        use std::collections::HashMap;
        use std::io::{Read, Write};
        use std::net::TcpListener;

        let listener = TcpListener::bind("127.0.0.1:0").unwrap();
        let base = format!("http://{}", listener.local_addr().unwrap());
        let map: HashMap<String, (u16, String)> = routes(&base)
            .into_iter()
            .map(|(path, status, body)| (path.to_owned(), (status, body)))
            .collect();
        std::thread::spawn(move || {
            for mut stream in listener.incoming().flatten() {
                let mut buf = [0u8; 4096];
                let n = stream.read(&mut buf).unwrap_or(0);
                let req = String::from_utf8_lossy(&buf[..n]);
                let path = req
                    .split_whitespace()
                    .nth(1)
                    .unwrap_or_default()
                    .split('?')
                    .next()
                    .unwrap_or_default();
                let (status, body) = map
                    .get(path)
                    .cloned()
                    .unwrap_or_else(|| (404, "{\"error\":\"not_found\"}".to_owned()));
                let resp = format!(
                    "HTTP/1.1 {status} TW\r\nContent-Type: application/json\r\nContent-Length: {}\r\nConnection: close\r\n\r\n{body}",
                    body.len()
                );
                let _ = stream.write_all(resp.as_bytes());
            }
        });
        format!("{base}/v2")
    }

    #[tokio::test]
    async fn suggestions_filter_to_compatible_fabric_versions() {
        let api = loopback_api(|base| {
            vec![
                (
                    "/v2/project/minecraft-access/version",
                    200,
                    version_json(base, "minecraft-access.jar", "[]"),
                ),
                // no compatible build -> filtered out of the suggestions
                (
                    "/v2/project/sound-physics-remastered/version",
                    200,
                    "[]".to_owned(),
                ),
                (
                    "/v2/project/echosight/version",
                    200,
                    version_json(base, "echosight.jar", "[]"),
                ),
                (
                    "/v2/project/subtitles-visualizer/version",
                    200,
                    version_json(base, "subtitles-visualizer.jar", "[]"),
                ),
                (
                    "/v2/project/visible-sound/version",
                    200,
                    version_json(base, "visible-sound.jar", "[]"),
                ),
                (
                    "/v2/project/soundsight/version",
                    200,
                    version_json(base, "soundsight.jar", "[]"),
                ),
            ]
        });
        let client = reqwest::Client::new();

        let blind = suggest_accessibility_mods_core(&client, &api, "1.21.4", "fabric", true, false)
            .await
            .unwrap();
        // sound-physics-remastered has no compatible build -> dropped
        assert_eq!(blind.len(), 1);
        assert_eq!(blind[0].project_id, "minecraft-access");
        assert_eq!(blind[0].role, "core");

        // quilt gets the same catalog (compatibility checks fall back to
        // fabric builds via QFAPI)
        let quilt = suggest_accessibility_mods_core(&client, &api, "1.21.4", "quilt", true, false)
            .await
            .unwrap();
        assert_eq!(quilt.len(), 1);
        assert_eq!(quilt[0].project_id, "minecraft-access");

        // other loaders get nothing without touching the network
        let forge = suggest_accessibility_mods_core(&client, &api, "1.21.4", "forge", true, true)
            .await
            .unwrap();
        assert!(forge.is_empty());

        let deaf = suggest_accessibility_mods_core(&client, &api, "1.21.4", "fabric", false, true)
            .await
            .unwrap();
        assert_eq!(
            deaf.iter().map(|m| m.project_id).collect::<Vec<_>>(),
            vec![
                "echosight",
                "subtitles-visualizer",
                "visible-sound",
                "soundsight"
            ]
        );
    }

    #[tokio::test]
    async fn install_resolves_required_deps_first_and_skips_optional() {
        let api = loopback_api(|base| {
            vec![
                (
                    "/v2/project/minecraft-access/version",
                    200,
                    version_json(
                        base,
                        "minecraft-access.jar",
                        r#"[{"project_id":"fabric-api","version_id":"FA","dependency_type":"required"},{"project_id":"cloth-config","version_id":"CC","dependency_type":"optional"}]"#,
                    ),
                ),
                (
                    "/v2/project/fabric-api/version",
                    200,
                    version_json(base, "fabric-api.jar", "[]"),
                ),
                // optional dependency: must never be requested (the 500 would fail the install)
                ("/v2/project/cloth-config/version", 500, String::new()),
                (
                    "/jar/minecraft-access.jar",
                    200,
                    "minecraft-access-jar-bytes".to_owned(),
                ),
                (
                    "/jar/fabric-api.jar",
                    200,
                    "fabric-api-jar-bytes".to_owned(),
                ),
            ]
        });
        let dir = std::env::temp_dir().join(format!("tw-access-install-{}", std::process::id()));
        let _ = std::fs::remove_dir_all(&dir);
        std::fs::create_dir_all(&dir).unwrap();
        let client = reqwest::Client::new();
        let mut visited = HashSet::new();

        let installed = install_project_with_deps(
            &client,
            &api,
            &dir,
            None,
            "minecraft-access",
            "1.21.4",
            "fabric",
            None,
            &mut visited,
            None,
        )
        .await
        .unwrap();

        // the required dep installs before the main jar; the optional dep never does
        assert_eq!(installed, vec!["fabric-api.jar", "minecraft-access.jar"]);
        assert!(dir.join("fabric-api.jar").is_file());
        assert!(dir.join("minecraft-access.jar").is_file());
        assert!(!dir.join("cloth-config.jar").exists());
        std::fs::remove_dir_all(&dir).unwrap();
    }

    #[tokio::test]
    async fn quilt_install_substitutes_fabric_api_with_qfapi() {
        let api = loopback_api(|base| {
            vec![
                (
                    "/v2/project/minecraft-access/version",
                    200,
                    version_json(
                        base,
                        "minecraft-access-quilt.jar",
                        // the raw Fabric API requirement, by project id
                        r#"[{"project_id":"P7dR8mSH","version_id":"FA","dependency_type":"required"}]"#,
                    ),
                ),
                // the raw fabric-api route would 500: substitution must never ask it
                ("/v2/project/P7dR8mSH/version", 500, String::new()),
                // the substituted qfapi dependency resolves fine on quilt
                (
                    "/v2/project/qvIfYCYJ/version",
                    200,
                    version_json(base, "qfapi.jar", "[]"),
                ),
                (
                    "/jar/minecraft-access-quilt.jar",
                    200,
                    "mc-access-bytes".to_owned(),
                ),
                ("/jar/qfapi.jar", 200, "qfapi-bytes".to_owned()),
            ]
        });
        let dir = std::env::temp_dir().join(format!("tw-quilt-install-{}", std::process::id()));
        let _ = std::fs::remove_dir_all(&dir);
        std::fs::create_dir_all(&dir).unwrap();
        let client = reqwest::Client::new();
        let mut visited = HashSet::new();

        let installed = install_project_with_deps(
            &client,
            &api,
            &dir,
            None,
            "minecraft-access",
            "1.21.4",
            "quilt",
            None,
            &mut visited,
            None,
        )
        .await
        .unwrap();

        // qfapi (the substitute) installs before the main jar; no raw fabric-api jar
        assert_eq!(installed, vec!["qfapi.jar", "minecraft-access-quilt.jar"]);
        assert!(dir.join("qfapi.jar").is_file());
        assert!(!dir.join("fabric-api.jar").exists());
        std::fs::remove_dir_all(&dir).unwrap();
    }

    #[tokio::test]
    async fn incompatible_install_error_names_title_version_and_parent() {
        let api = loopback_api(|_base| {
            vec![
                // no build of the child mod matches the pinned game version
                ("/v2/project/child/version", 200, "[]".to_owned()),
                (
                    "/v2/project/child",
                    200,
                    r#"{"title":"Child Mod"}"#.to_owned(),
                ),
                (
                    "/v2/project/parent",
                    200,
                    r#"{"title":"Parent Mod"}"#.to_owned(),
                ),
            ]
        });
        let dir = std::env::temp_dir().join(format!("tw-error-format-{}", std::process::id()));
        let _ = std::fs::remove_dir_all(&dir);
        std::fs::create_dir_all(&dir).unwrap();
        let client = reqwest::Client::new();
        let mut visited = HashSet::new();

        let err = install_project_with_deps(
            &client,
            &api,
            &dir,
            None,
            "child",
            "1.21.4",
            "fabric",
            Some("parent"),
            &mut visited,
            None,
        )
        .await
        .unwrap_err();

        assert!(err.contains("No compatible version of Child Mod (child)"));
        assert!(err.contains("found for Minecraft 1.21.4 (fabric)"));
        assert!(err.contains("required by Parent Mod (parent)"));
        std::fs::remove_dir_all(&dir).unwrap();
    }

    /// Canned version JSON with explicit loader tags (unified-jar fixtures).
    fn version_json_with_loaders(base: &str, jar: &str, deps: &str, loaders: &str) -> String {
        format!(
            r#"[{{"version_number":"1.0.0","loaders":{loaders},"files":[{{"filename":"{jar}","primary":true,"url":"{base}/jar/{jar}"}}],"dependencies":{deps}}}]"#
        )
    }

    /// Query-aware loopback: filters `/version` arrays by the `loaders` query
    /// param, so a loader-pinned fetch returns `[]` while the unfiltered
    /// diagnostic fetch still sees the foreign-loader builds.
    fn loopback_versions_api(
        routes: impl FnOnce(&str) -> Vec<(&'static str, u16, String)>,
    ) -> String {
        use std::collections::HashMap;
        use std::io::{Read, Write};
        use std::net::TcpListener;

        let listener = TcpListener::bind("127.0.0.1:0").unwrap();
        let base = format!("http://{}", listener.local_addr().unwrap());
        let map: HashMap<String, (u16, String)> = routes(&base)
            .into_iter()
            .map(|(path, status, body)| (path.to_owned(), (status, body)))
            .collect();
        let server_base = base.clone();
        std::thread::spawn(move || {
            for mut stream in listener.incoming().flatten() {
                let mut buf = [0u8; 8192];
                let n = stream.read(&mut buf).unwrap_or(0);
                let req = String::from_utf8_lossy(&buf[..n]);
                let target = req.split_whitespace().nth(1).unwrap_or_default().to_owned();
                let path = target.split('?').next().unwrap_or_default().to_owned();
                let (status, mut body) = map
                    .get(&path)
                    .cloned()
                    .unwrap_or_else(|| (404, "{\"error\":\"not_found\"}".to_owned()));
                if status == 200
                    && let Ok(url) = reqwest::Url::parse(&format!("{server_base}{target}"))
                {
                    let wanted_loaders: Vec<String> = url
                        .query_pairs()
                        .find(|(key, _)| key == "loaders")
                        .and_then(|(_, value)| serde_json::from_str(&value).ok())
                        .unwrap_or_default();
                    if !wanted_loaders.is_empty()
                        && let Ok(serde_json::Value::Array(mut versions)) =
                            serde_json::from_str::<serde_json::Value>(&body)
                    {
                        versions.retain(|version| {
                            version
                                .get("loaders")
                                .and_then(|v| v.as_array())
                                .map(|tags| {
                                    tags.iter().filter_map(|tag| tag.as_str()).any(|tag| {
                                        wanted_loaders
                                            .iter()
                                            .any(|wanted| wanted.eq_ignore_ascii_case(tag))
                                    })
                                })
                                .unwrap_or(true)
                        });
                        body = serde_json::to_string(&versions).unwrap_or(body);
                    }
                }
                let resp = format!(
                    "HTTP/1.1 {status} TW\r\nContent-Type: application/json\r\nContent-Length: {}\r\nConnection: close\r\n\r\n{body}",
                    body.len()
                );
                let _ = stream.write_all(resp.as_bytes());
            }
        });
        format!("{base}/v2")
    }

    #[tokio::test]
    async fn unified_jar_skips_foreign_loader_dependency_with_advisory() {
        let api = loopback_versions_api(|base| {
            vec![
                (
                    "/v2/project/zoomify/version",
                    200,
                    version_json_with_loaders(
                        base,
                        "zoomify.jar",
                        r#"[{"project_id":"kotlin","dependency_type":"required"}]"#,
                        r#"["fabric","neoforge"]"#,
                    ),
                ),
                (
                    "/v2/project/kotlin/version",
                    200,
                    version_json_with_loaders(base, "kotlin.jar", "[]", r#"["forge","neoforge"]"#),
                ),
                (
                    "/v2/project/kotlin",
                    200,
                    r#"{"title":"KotlinLangForge"}"#.to_owned(),
                ),
            ]
        });
        let client = reqwest::Client::new();
        let mut rows = Vec::new();
        let mut index = std::collections::HashMap::new();
        let mut in_progress = HashSet::new();
        let existing = HashSet::new();

        preview_project_with_deps(
            &client,
            &api,
            "zoomify",
            Some("Zoomify"),
            None,
            "26.3",
            "fabric",
            None,
            &mut rows,
            &mut index,
            &mut in_progress,
            &existing,
        )
        .await
        .unwrap();

        assert_eq!(rows.len(), 1);
        assert_eq!(rows[0].project_id, "zoomify");
        assert!(
            rows[0]
                .advisories
                .iter()
                .any(|note| note.contains("Skipped KotlinLangForge"))
        );
        assert!(rows[0].advisories[0].contains("NeoForge"));
    }

    #[tokio::test]
    async fn fabric_only_parent_missing_fabric_dependency_still_fails() {
        let api = loopback_api(|base| {
            vec![
                (
                    "/v2/project/fabricparent/version",
                    200,
                    version_json_with_loaders(
                        base,
                        "fabricparent.jar",
                        r#"[{"project_id":"missing","dependency_type":"required"}]"#,
                        r#"["fabric"]"#,
                    ),
                ),
                ("/v2/project/missing/version", 200, "[]".to_owned()),
                (
                    "/v2/project/missing",
                    200,
                    r#"{"title":"Missing Mod"}"#.to_owned(),
                ),
            ]
        });
        let client = reqwest::Client::new();
        let mut rows = Vec::new();
        let mut index = std::collections::HashMap::new();
        let mut in_progress = HashSet::new();
        let existing = HashSet::new();

        let err = preview_project_with_deps(
            &client,
            &api,
            "fabricparent",
            Some("FabricParent"),
            None,
            "26.3",
            "fabric",
            None,
            &mut rows,
            &mut index,
            &mut in_progress,
            &existing,
        )
        .await
        .unwrap_err();

        assert!(err.contains("No compatible version of Missing Mod (missing)"));
        assert!(err.contains("found for Minecraft 26.3 (fabric)"));
        assert!(err.contains("required by FabricParent"));
    }
}
