//! Technic Platform modpack support (https://api.technicpack.net).
//!
//! Mirrors the read-only reference `upstream/prism/launcher/modplatform/technic`
//! (`SolderPackManifest`, `SolderPackInstallTask`, `SingleZipPackInstallTask`,
//! `TechnicPackProcessor`) as a self-contained Rust resolver:
//!
//! - **search** `GET {api}/search?q=...&build=prism`
//! - **pack** `GET {api}/modpack/<slug>?build=prism`
//! - **Solder** (when `solder` is non-empty on the pack):
//!   `GET {solder}/modpack/<slug>` (builds) and
//!   `GET {solder}/modpack/<slug>/<build>` (minecraft + mods).
//!
//! Payloads are ZIPs. Every archive entry is extracted with a **Zip-Slip**
//! guard (no `..`, no absolute/drive/UNC paths, no backslashes, output stays
//! under the target root). Downloaded mods/files are linked into the shared
//! CAS. Minecraft version + modloader are resolved into a playable instance.

use std::path::{Component, Path, PathBuf};

use serde::{Deserialize, Serialize};

/// Technic Platform API base.
pub(crate) const TECHNIC_API_BASE: &str = "https://api.technicpack.net";
/// `build` query value Prism uses.
const TECHNIC_BUILD: &str = "prism";

/// One Technic search hit.
#[derive(Debug, Clone, Serialize, Deserialize, Default)]
pub struct TechnicSearchResult {
    pub name: String,
    pub slug: String,
    #[serde(default)]
    pub url: String,
    #[serde(default)]
    pub description: String,
    #[serde(default)]
    pub icon_url: String,
    #[serde(default)]
    pub downloads: u64,
    #[serde(default)]
    pub recommended: bool,
}

/// A Technic modpack (`/modpack/<slug>`).
#[derive(Debug, Clone, Serialize, Deserialize, Default)]
pub struct TechnicPack {
    #[serde(default)]
    pub name: String,
    #[serde(default)]
    pub slug: String,
    #[serde(default)]
    pub url: String,
    /// Minecraft version reported by Technic.
    #[serde(default)]
    pub minecraft: String,
    /// Pack version/build.
    #[serde(default)]
    pub version: String,
    #[serde(default)]
    pub recommended: String,
    #[serde(default)]
    pub latest: String,
    /// Solder API base URL; non-empty => Solder mode.
    #[serde(default)]
    pub solder: String,
    /// Single-zip pack payload URL (non-Solder packs).
    #[serde(default)]
    pub download: String,
    /// Modloader hint (usually `forge-<version>` / empty).
    #[serde(default)]
    pub forge: String,
    /// Pack icon URL (the API returns `{ "url": "..." }`).
    #[serde(default, rename = "icon", deserialize_with = "de_icon_url")]
    pub icon_url: String,
    /// Builds advertised by the pack (Solder packs may rely on the Solder API).
    #[serde(default)]
    pub builds: Vec<String>,
}

/// Technic returns `icon` as an object (`{ "url": ... }`) on pack detail and
/// as a string on some list payloads; accept both.
fn de_icon_url<'de, D>(deserializer: D) -> Result<String, D::Error>
where
    D: serde::Deserializer<'de>,
{
    let value = serde_json::Value::deserialize(deserializer)?;
    Ok(match value {
        serde_json::Value::String(url) => url,
        serde_json::Value::Object(map) => map
            .get("url")
            .and_then(serde_json::Value::as_str)
            .unwrap_or_default()
            .to_owned(),
        _ => String::new(),
    })
}

/// Solder `GET {solder}/modpack/<slug>`.
#[derive(Debug, Clone, Serialize, Deserialize, Default)]
pub struct SolderPackInfo {
    #[serde(default)]
    pub name: String,
    #[serde(default)]
    pub recommended: String,
    #[serde(default)]
    pub latest: String,
    #[serde(default)]
    pub builds: Vec<String>,
}

/// Solder `GET {solder}/modpack/<slug>/<build>`.
#[derive(Debug, Clone, Serialize, Deserialize, Default)]
pub struct SolderBuild {
    /// Minecraft version; overrides the pack-level value when non-empty.
    #[serde(default)]
    pub minecraft: String,
    /// Modloader version (usually Forge); empty = vanilla.
    #[serde(default)]
    pub forge: String,
    #[serde(default)]
    pub mods: Vec<SolderMod>,
    #[serde(default)]
    pub java: String,
    #[serde(default)]
    pub memory: String,
}

/// One Solder mod (a ZIP extracted at the root of `minecraft/`).
#[derive(Debug, Clone, Serialize, Deserialize, Default)]
pub struct SolderMod {
    #[serde(default)]
    pub name: String,
    #[serde(default)]
    pub version: String,
    #[serde(default)]
    pub md5: String,
    #[serde(default)]
    pub url: String,
    #[serde(default)]
    pub filesize: u64,
    #[serde(default)]
    pub minecraft_version: String,
}

fn client(user_agent: &str) -> reqwest::Client {
    reqwest::Client::builder()
        .user_agent(user_agent.to_owned())
        .build()
        .unwrap_or_else(|_| reqwest::Client::new())
}

async fn get_json(
    client: &reqwest::Client,
    url: &str,
    api_key: Option<&str>,
) -> Result<serde_json::Value, String> {
    let mut req = client.get(url);
    if let Some(key) = api_key.map(str::trim).filter(|k| !k.is_empty()) {
        // Technic API / Platform key when configured.
        req = req.header(reqwest::header::AUTHORIZATION, key);
    }
    let resp = req.send().await.map_err(|e| e.to_string())?;
    if !resp.status().is_success() {
        return Err(format!("Technic request failed ({}): {url}", resp.status()));
    }
    resp.json::<serde_json::Value>()
        .await
        .map_err(|e| e.to_string())
}

/// `GET {api}/search?q=...&build=prism`.
pub(crate) async fn search_technic_core(
    api_base: &str,
    query: &str,
    api_key: Option<&str>,
    user_agent: &str,
) -> Result<Vec<TechnicSearchResult>, String> {
    let url = reqwest::Url::parse_with_params(
        format!("{}/search", api_base.trim_end_matches('/')).as_str(),
        &[("q", query.trim()), ("build", TECHNIC_BUILD)],
    )
    .map_err(|e| e.to_string())?;
    let client = client(user_agent);
    let json = get_json(&client, url.as_str(), api_key).await?;
    // Technic returns either a bare array or `{ "payload": [...] }`.
    let array = json
        .get("payload")
        .and_then(|p| p.as_array())
        .or_else(|| json.as_array())
        .cloned()
        .unwrap_or_default();
    let mut out = Vec::new();
    for entry in array {
        let name = entry
            .get("name")
            .and_then(|v| v.as_str())
            .unwrap_or_default()
            .to_owned();
        let slug = entry
            .get("slug")
            .and_then(|v| v.as_str())
            .or_else(|| {
                entry
                    .get("url")
                    .and_then(|v| v.as_str())
                    .and_then(|u| u.rsplit('/').next())
            })
            .unwrap_or_default()
            .to_owned();
        if slug.is_empty() {
            continue;
        }
        out.push(TechnicSearchResult {
            name: if name.is_empty() { slug.clone() } else { name },
            slug,
            url: entry
                .get("url")
                .and_then(|v| v.as_str())
                .unwrap_or_default()
                .to_owned(),
            description: entry
                .get("description")
                .and_then(|v| v.as_str())
                .unwrap_or_default()
                .to_owned(),
            icon_url: entry
                .get("icon")
                .and_then(|v| v.as_str())
                .unwrap_or_default()
                .to_owned(),
            downloads: entry.get("downloads").and_then(|v| v.as_u64()).unwrap_or(0),
            recommended: entry
                .get("recommended")
                .and_then(|v| v.as_bool())
                .unwrap_or(false),
        });
    }
    Ok(out)
}

/// `GET {api}/modpack/<slug>?build=prism`.
pub(crate) async fn fetch_technic_pack_core(
    api_base: &str,
    slug: &str,
    api_key: Option<&str>,
    user_agent: &str,
) -> Result<TechnicPack, String> {
    let url = format!(
        "{}/modpack/{}?build={}",
        api_base.trim_end_matches('/'),
        slug.trim(),
        TECHNIC_BUILD
    );
    let client = client(user_agent);
    let json = get_json(&client, &url, api_key).await?;
    serde_json::from_value::<TechnicPack>(json).map_err(|e| format!("bad Technic pack: {e}"))
}

fn solder_base(solder: &str) -> String {
    solder.trim().trim_end_matches('/').to_owned()
}

/// `GET {solder}/modpack/<slug>`.
pub(crate) async fn fetch_solder_info_core(
    solder: &str,
    slug: &str,
    api_key: Option<&str>,
    user_agent: &str,
) -> Result<SolderPackInfo, String> {
    let url = format!("{}/modpack/{}", solder_base(solder), slug.trim());
    let client = client(user_agent);
    let json = get_json(&client, &url, api_key).await?;
    serde_json::from_value::<SolderPackInfo>(json).map_err(|e| format!("bad Solder pack info: {e}"))
}

/// `GET {solder}/modpack/<slug>/<build>`.
pub(crate) async fn fetch_solder_build_core(
    solder: &str,
    slug: &str,
    build: &str,
    api_key: Option<&str>,
    user_agent: &str,
) -> Result<SolderBuild, String> {
    let url = format!(
        "{}/modpack/{}/{}",
        solder_base(solder),
        slug.trim(),
        build.trim()
    );
    let client = client(user_agent);
    let json = get_json(&client, &url, api_key).await?;
    serde_json::from_value::<SolderBuild>(json).map_err(|e| format!("bad Solder build: {e}"))
}

// ---- Zip-Slip safe extraction ----

/// True when `name` (a zip entry) is a safe relative path under `root`.
pub(crate) fn safe_zip_entry(root: &Path, name: &str) -> Option<PathBuf> {
    let name = name.replace('\\', "/");
    if name.is_empty() || name.starts_with('/') || name.starts_with('~') {
        return None;
    }
    let mut out = root.to_path_buf();
    for part in name.split('/') {
        match part {
            "" | "." => continue,
            ".." => return None,
            other => {
                // reject Windows drive letters / UNC / reserved prefixes
                if other.contains(':') || other == ".." {
                    return None;
                }
                out.push(other);
            }
        }
    }
    // final containment check
    let root_canon = root.components().collect::<Vec<_>>();
    let out_canon = out.components().collect::<Vec<_>>();
    if out_canon.len() < root_canon.len() {
        return None;
    }
    for c in &out_canon[root_canon.len()..] {
        if matches!(
            c,
            Component::ParentDir | Component::RootDir | Component::Prefix(_)
        ) {
            return None;
        }
    }
    if !out.starts_with(root) {
        return None;
    }
    Some(out)
}

/// Extracts a ZIP archive into `dest`, skipping/rejecting unsafe entries.
/// Returns the number of files written.
pub(crate) fn extract_zip_safe(archive: &[u8], dest: &Path) -> Result<usize, String> {
    let entries = twilight_modrinth::extract_archive(archive).map_err(|e| e.to_string())?;
    let mut written = 0usize;
    std::fs::create_dir_all(dest).map_err(|e| e.to_string())?;
    for (name, content) in entries {
        // directory entries have empty content + trailing slash
        if name.ends_with('/') || name.ends_with('\\') {
            if let Some(dir) = safe_zip_entry(dest, &name) {
                let _ = std::fs::create_dir_all(dir);
            }
            continue;
        }
        let Some(target) = safe_zip_entry(dest, &name) else {
            // Zip-Slip attempt: silently drop the entry (never escape `dest`).
            continue;
        };
        if let Some(parent) = target.parent() {
            std::fs::create_dir_all(parent).map_err(|e| e.to_string())?;
        }
        std::fs::write(&target, &content).map_err(|e| e.to_string())?;
        written += 1;
    }
    Ok(written)
}

// ---- loader resolution ----

/// Resolved modloader for a Technic pack.
#[derive(Debug, Clone, PartialEq, Eq)]
pub struct ResolvedLoader {
    /// `None` = vanilla; `Some("forge")`, `Some("fabric")`, `Some("quilt")`, `Some("neoforge")`.
    pub loader: Option<String>,
    pub loader_version: Option<String>,
}

fn parse_forge_hint(hint: &str) -> Option<String> {
    let h = hint.trim();
    if h.is_empty() {
        return None;
    }
    // `forge-14.23.5.2847`, `1.12.2-14.23.5.2847`, `14.23.5.2847`, `net.minecraftforge:forge:1.12.2-14.23.5.2847`
    let lower = h.to_ascii_lowercase();
    if let Some(version) = h.rsplit(':').next().filter(|_| h.contains(':')) {
        // maven coordinate `...:forge:1.12.2-14.23.5.2847`
        let v = version.trim();
        let v = v.split_once('-').map(|(_, r)| r).unwrap_or(v); // strip `1.12.2-`
        if !v.is_empty() {
            return Some(v.to_owned());
        }
    }
    if lower.starts_with("forge-") {
        let v = &h["forge-".len()..];
        let v = v.trim();
        if !v.is_empty() {
            return Some(v.to_owned());
        }
    }
    // `1.12.2-14.23.5.2847` (mc-version dash forge-version)
    if let Some((mc, forge)) = h.split_once('-')
        && !forge.is_empty()
        && forge.chars().next().is_some_and(|c| c.is_ascii_digit())
        && mc.chars().next().is_some_and(|c| c.is_ascii_digit())
    {
        return Some(forge.to_owned());
    }
    // bare forge version number
    if h.chars().next().is_some_and(|c| c.is_ascii_digit()) && !h.contains(' ') {
        return Some(h.to_owned());
    }
    None
}

/// Resolve loader + version from a Technic `forge` hint and/or extracted
/// `version.json` / `bin/version.json`. Defaults to vanilla.
pub(crate) fn resolve_technic_loader(
    forge_hint: &str,
    version_json: Option<&serde_json::Value>,
) -> ResolvedLoader {
    if let Some(v) = version_json {
        // version.json libraries can carry the loader coordinate.
        if let Some(libs) = v.get("libraries").and_then(|l| l.as_array()) {
            for lib in libs {
                let name = lib.get("name").and_then(|n| n.as_str()).unwrap_or_default();
                let lower = name.to_ascii_lowercase();
                if lower.starts_with("net.minecraftforge:forge:")
                    || lower.starts_with("net.minecraftforge:fmlloader:")
                {
                    let coord = name.rsplit(':').next().unwrap_or_default();
                    let forge_version = coord
                        .split_once('-')
                        .map(|(_, r)| r.to_owned())
                        .unwrap_or_else(|| coord.to_owned());
                    if !forge_version.is_empty() {
                        return ResolvedLoader {
                            loader: Some("forge".to_owned()),
                            loader_version: Some(forge_version),
                        };
                    }
                }
                if lower.starts_with("net.fabricmc:fabric-loader:") {
                    return ResolvedLoader {
                        loader: Some("fabric".to_owned()),
                        loader_version: name.rsplit(':').next().map(str::to_owned),
                    };
                }
                if lower.starts_with("org.quiltmc:quilt-loader:") {
                    return ResolvedLoader {
                        loader: Some("quilt".to_owned()),
                        loader_version: name.rsplit(':').next().map(str::to_owned),
                    };
                }
            }
        }
    }
    if let Some(forge) = parse_forge_hint(forge_hint) {
        return ResolvedLoader {
            loader: Some("forge".to_owned()),
            loader_version: Some(forge),
        };
    }
    ResolvedLoader {
        loader: None,
        loader_version: None,
    }
}

// ---- instance install ----

fn slugify(s: &str) -> String {
    s.trim()
        .to_ascii_lowercase()
        .chars()
        .map(|c| if c.is_ascii_alphanumeric() { c } else { '-' })
        .collect::<String>()
        .split('-')
        .filter(|p| !p.is_empty())
        .collect::<Vec<_>>()
        .join("-")
}

/// Featured/discover Technic packs (`GET {api}/discover?build=prism`, falling
/// back to `search?q=&build=prism`). Used when the search box is empty.
#[tauri::command]
pub async fn discover_technic(app: tauri::AppHandle) -> Result<Vec<TechnicSearchResult>, String> {
    let s = crate::accounts::load_settings(
        &crate::accounts::settings_path(&app)
            .await
            .unwrap_or_default(),
    )
    .await;
    let api_base = s
        .technic_api_base_url
        .as_deref()
        .filter(|u| !u.trim().is_empty())
        .unwrap_or(TECHNIC_API_BASE);
    let ua = twilight_downloader::user_agent();
    let key = s.technic_api_key.as_deref();
    // try `/discover` first; fall back to empty-query search
    if let Ok(hits) = discover_technic_core(api_base, key, &ua).await
        && !hits.is_empty()
    {
        return Ok(hits);
    }
    search_technic_core(api_base, "", key, &ua).await
}

/// `GET {api}/discover?build=prism`.
pub(crate) async fn discover_technic_core(
    api_base: &str,
    api_key: Option<&str>,
    user_agent: &str,
) -> Result<Vec<TechnicSearchResult>, String> {
    let url = reqwest::Url::parse_with_params(
        format!("{}/discover", api_base.trim_end_matches('/')).as_str(),
        &[("build", TECHNIC_BUILD)],
    )
    .map_err(|e| e.to_string())?;
    let client = client(user_agent);
    let json = get_json(&client, url.as_str(), api_key).await?;
    let array = json
        .get("payload")
        .and_then(|p| p.as_array())
        .or_else(|| json.as_array())
        .cloned()
        .unwrap_or_default();
    let mut out = Vec::new();
    for entry in array {
        let slug = entry
            .get("slug")
            .and_then(|v| v.as_str())
            .unwrap_or_default()
            .to_owned();
        if slug.is_empty() {
            continue;
        }
        let name = entry
            .get("name")
            .and_then(|v| v.as_str())
            .unwrap_or(&slug)
            .to_owned();
        out.push(TechnicSearchResult {
            name,
            slug,
            url: entry
                .get("url")
                .and_then(|v| v.as_str())
                .unwrap_or_default()
                .to_owned(),
            description: entry
                .get("description")
                .and_then(|v| v.as_str())
                .unwrap_or_default()
                .to_owned(),
            icon_url: entry
                .get("icon")
                .and_then(|v| v.as_str())
                .unwrap_or_default()
                .to_owned(),
            downloads: entry.get("downloads").and_then(|v| v.as_u64()).unwrap_or(0),
            recommended: entry
                .get("recommended")
                .and_then(|v| v.as_bool())
                .unwrap_or(false),
        });
    }
    Ok(out)
}

/// Searches Technic.
#[tauri::command]
pub async fn search_technic(
    app: tauri::AppHandle,
    query: String,
) -> Result<Vec<TechnicSearchResult>, String> {
    let s = crate::accounts::load_settings(
        &crate::accounts::settings_path(&app)
            .await
            .unwrap_or_default(),
    )
    .await;
    let api_base = s
        .technic_api_base_url
        .as_deref()
        .filter(|u| !u.trim().is_empty())
        .unwrap_or(TECHNIC_API_BASE);
    let ua = twilight_downloader::user_agent();
    search_technic_core(api_base, &query, s.technic_api_key.as_deref(), &ua).await
}

/// Fetches one Technic pack summary + advertised builds.
#[tauri::command]
pub async fn get_technic_pack(app: tauri::AppHandle, slug: String) -> Result<TechnicPack, String> {
    let s = crate::accounts::load_settings(
        &crate::accounts::settings_path(&app)
            .await
            .unwrap_or_default(),
    )
    .await;
    let api_base = s
        .technic_api_base_url
        .as_deref()
        .filter(|u| !u.trim().is_empty())
        .unwrap_or(TECHNIC_API_BASE);
    let ua = twilight_downloader::user_agent();
    fetch_technic_pack_core(api_base, &slug, s.technic_api_key.as_deref(), &ua).await
}

/// Technic version/build list for a pack (Solder `builds` when `solder`, else
/// pack `builds`, else `recommended`/`latest`/`version`).
#[tauri::command]
pub async fn get_technic_versions(
    app: tauri::AppHandle,
    slug: String,
) -> Result<Vec<String>, String> {
    let pack = get_technic_pack(app.clone(), slug.clone()).await?;
    let s = crate::accounts::load_settings(
        &crate::accounts::settings_path(&app)
            .await
            .unwrap_or_default(),
    )
    .await;
    let ua = twilight_downloader::user_agent();
    if !pack.solder.trim().is_empty() {
        let info =
            fetch_solder_info_core(&pack.solder, &slug, s.technic_api_key.as_deref(), &ua).await?;
        let mut builds = info.builds;
        if builds.is_empty() {
            for v in [info.recommended, info.latest] {
                if !v.is_empty() {
                    builds.push(v);
                }
            }
        }
        return Ok(builds);
    }
    let mut builds = pack.builds.clone();
    for v in [
        pack.recommended.clone(),
        pack.latest.clone(),
        pack.version.clone(),
    ] {
        if !v.is_empty() && !builds.contains(&v) {
            builds.push(v);
        }
    }
    Ok(builds)
}

/// Installs a Technic modpack into a playable instance.
///
/// - `version` (optional build): Solder build, else pack version.
/// - Solder packs: download every mod zip, extract (Zip-Slip guarded).
/// - Single-zip packs: download `download`, extract (Zip-Slip guarded).
/// - Resolve Minecraft version + Forge/Fabric/Quilt loader.
/// - CAS-link downloaded artifacts when `use_cas_links` is enabled.
/// Returns the created instance id.
#[tauri::command]
pub async fn install_technic_pack(
    app: tauri::AppHandle,
    slug: String,
    version: Option<String>,
    instance_name: Option<String>,
) -> Result<String, String> {
    let s = crate::accounts::load_settings(
        &crate::accounts::settings_path(&app)
            .await
            .unwrap_or_default(),
    )
    .await;
    let api_base = s
        .technic_api_base_url
        .as_deref()
        .filter(|u| !u.trim().is_empty())
        .unwrap_or(TECHNIC_API_BASE);
    let api_key = s.technic_api_key.clone();
    let ua = twilight_downloader::user_agent();
    let pack_slug = slug.trim().to_owned();
    let pack = fetch_technic_pack_core(api_base, &pack_slug, api_key.as_deref(), &ua).await?;
    let name = instance_name
        .map(|n| n.trim().to_owned())
        .filter(|n| !n.is_empty())
        .or_else(|| Some(pack.name.clone()).filter(|n| !n.is_empty()))
        .unwrap_or_else(|| pack_slug.clone());
    let id = slugify(&name);
    crate::instances::validate_instance_id(&id)?;
    let instances_dir = crate::instances::instances_root(&app).await?;
    let instance_dir = instances_dir.join(&id);
    let minecraft_dir = instance_dir.join("minecraft");
    tokio::fs::create_dir_all(&minecraft_dir)
        .await
        .map_err(|e| e.to_string())?;

    let emitter =
        crate::downloads::ProgressEmitter::new(&app, "technic-install", "Technic install");
    emitter.set_stage("resolving".to_owned());
    emitter.emit(0, 1, 0, None, true);

    let http = reqwest::Client::builder()
        .user_agent(ua.clone())
        .build()
        .unwrap_or_else(|_| reqwest::Client::new());
    let mut minecraft_version = pack.minecraft.clone();
    let mut forge_hint = pack.forge.clone();
    let mut version_json: Option<serde_json::Value> = None;

    let build_choice = version
        .map(|v| v.trim().to_owned())
        .filter(|v| !v.is_empty())
        .or_else(|| Some(pack.recommended.clone()).filter(|v| !v.is_empty()))
        .or_else(|| Some(pack.latest.clone()).filter(|v| !v.is_empty()))
        .or_else(|| Some(pack.version.clone()).filter(|v| !v.is_empty()));

    let is_solder = !pack.solder.trim().is_empty();
    if is_solder {
        // Solder mode
        let solder = pack.solder.trim();
        let info = fetch_solder_info_core(solder, &pack_slug, api_key.as_deref(), &ua)
            .await
            .ok();
        let build = build_choice
            .clone()
            .or_else(|| {
                info.as_ref()
                    .map(|i| i.recommended.clone())
                    .filter(|v| !v.is_empty())
            })
            .or_else(|| {
                info.as_ref()
                    .map(|i| i.latest.clone())
                    .filter(|v| !v.is_empty())
            })
            .or_else(|| info.as_ref().and_then(|i| i.builds.first().cloned()))
            .ok_or_else(|| "no Solder build available".to_owned())?;
        let solder_build =
            fetch_solder_build_core(solder, &pack_slug, &build, api_key.as_deref(), &ua).await?;
        if !solder_build.minecraft.is_empty() {
            minecraft_version = solder_build.minecraft.clone();
        }
        if !solder_build.forge.is_empty() {
            forge_hint = solder_build.forge.clone();
        }
        emitter.set_stage("downloading".to_owned());
        let total = solder_build.mods.len().max(1);
        for (i, m) in solder_build.mods.iter().enumerate() {
            if m.url.trim().is_empty() {
                continue;
            }
            let bytes = download_bytes(&http, &m.url, api_key.as_deref()).await?;
            // Zip-Slip guarded extraction at the root of `minecraft/`.
            extract_zip_safe(&bytes, &minecraft_dir)?;
            emitter.emit(i as u64 + 1, total as u64, 0, None, false);
        }
    } else {
        // Single-zip mode
        let payload_url = pack.download.trim();
        if payload_url.is_empty() {
            return Err("Technic pack has no `download` URL and no `solder`".to_owned());
        }
        emitter.set_stage("downloading".to_owned());
        let bytes = download_bytes(&http, payload_url, api_key.as_deref()).await?;
        emitter.set_stage("extracting".to_owned());
        extract_zip_safe(&bytes, &minecraft_dir)?;
        // detect version.json (root or bin/) + forge hints
        version_json = read_version_json(&minecraft_dir);
        if let Some(mc) = version_json.as_ref().and_then(|v| {
            v.get("inheritsFrom")
                .and_then(|x| x.as_str())
                .filter(|s| !s.is_empty())
                .map(str::to_owned)
        }) {
            minecraft_version = mc;
        }
        // legacy `bin/modpack.jar` version.json
        if version_json.is_none()
            && let Some(jar) = read_file(&minecraft_dir.join("bin").join("modpack.jar"))
            && let Ok(entries) = twilight_modrinth::extract_archive(&jar)
            && let Some((_, vj)) = entries.into_iter().find(|(n, _)| {
                n.trim_start_matches('/') == "version.json" || n.ends_with("/version.json")
            })
            && let Ok(parsed) = serde_json::from_slice::<serde_json::Value>(&vj)
        {
            version_json = Some(parsed.clone());
            if let Some(mc) = parsed
                .get("inheritsFrom")
                .and_then(|x| x.as_str())
                .filter(|s| !s.is_empty())
            {
                minecraft_version = mc.to_owned();
            }
        }
    }

    if minecraft_version.trim().is_empty() {
        return Err("could not resolve Minecraft version for Technic pack".to_owned());
    }

    let resolved = resolve_technic_loader(&forge_hint, version_json.as_ref());

    // CAS linking for downloaded artifacts.
    if let Some(cas_root) = crate::mods::cas_root_if_enabled(&app).await? {
        let mods_dir = minecraft_dir.join("mods");
        let libraries_dir = minecraft_dir.join("libraries");
        let mut dirs = Vec::new();
        if mods_dir.is_dir() {
            dirs.push(mods_dir);
        }
        if libraries_dir.is_dir() {
            dirs.push(libraries_dir);
        }
        if !dirs.is_empty() {
            let _ = twilight_cas::deduplicate_dirs(&dirs, &cas_root, Some(&["jar", "zip"])).await;
        }
    }

    let meta = crate::instances::InstanceMeta {
        version: minecraft_version,
        name,
        loader: resolved.loader,
        loader_version: resolved.loader_version,
        last_played: 0,
        total_time_played: 0,
        icon_key: None,
        custom_icon: None,
        jvm_args: Vec::new(),
        compatible_java_majors: None,
    };
    crate::instances::write_meta(&instance_dir, &meta).await?;
    // auto-fetch Technic project icon (`icon.url`); silent default, never fails
    let icon_url = Some(pack.icon_url.trim()).filter(|url| !url.is_empty());
    let _ = crate::icon_fetch::fetch_instance_icon(
        &app,
        &instance_dir,
        &id,
        icon_url,
        Some(&instance_dir),
    )
    .await;
    emitter.emit_complete(1, 1, 1, Some(1));
    Ok(id)
}

async fn download_bytes(
    http: &reqwest::Client,
    url: &str,
    api_key: Option<&str>,
) -> Result<Vec<u8>, String> {
    let mut req = http.get(url);
    if let Some(key) = api_key.map(str::trim).filter(|k| !k.is_empty()) {
        req = req.header(reqwest::header::AUTHORIZATION, key);
    }
    let resp = req.send().await.map_err(|e| e.to_string())?;
    if !resp.status().is_success() {
        return Err(format!("download failed ({}): {url}", resp.status()));
    }
    Ok(resp.bytes().await.map_err(|e| e.to_string())?.to_vec())
}

fn read_file(path: &Path) -> Option<Vec<u8>> {
    std::fs::read(path).ok()
}

fn read_version_json(minecraft_dir: &Path) -> Option<serde_json::Value> {
    for candidate in [
        minecraft_dir.join("version.json"),
        minecraft_dir.join("bin").join("version.json"),
        minecraft_dir
            .join(".minecraft")
            .join("bin")
            .join("version.json"),
    ] {
        if let Some(bytes) = read_file(&candidate)
            && let Ok(parsed) = serde_json::from_slice::<serde_json::Value>(&bytes)
        {
            return Some(parsed);
        }
    }
    None
}

#[cfg(test)]
mod tests {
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

    /// Minimal stored (uncompressed) ZIP with real CRC-32 checksums.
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

    #[test]
    fn zip_slip_entries_are_rejected() {
        let root = std::path::Path::new("/safe/root");
        assert!(safe_zip_entry(root, "mods/ok.jar").is_some());
        assert!(safe_zip_entry(root, "a/b/c.txt").is_some());
        for evil in [
            "../evil.txt",
            "mods/../../evil.txt",
            "/etc/passwd",
            "..\\evil.txt",
            "mods\\..\\..\\evil.txt",
            "C:/Windows/evil.dll",
            "C:\\Windows\\evil.dll",
            "C:evil",
            "",
        ] {
            assert!(
                safe_zip_entry(root, evil).is_none(),
                "{evil:?} must be refused"
            );
        }
    }

    #[test]
    fn extract_zip_safe_drops_traversal_and_writes_safe_files() {
        let dir = std::env::temp_dir().join(format!("technic-zip-{}", std::process::id()));
        let _ = std::fs::remove_dir_all(&dir);
        let zip = stored_zip(&[
            ("mods/foo.jar", b"jar-bytes"),
            ("config/foo.cfg", b"cfg"),
            ("../pwned.txt", b"gotcha"),
            ("mods/../../escape.txt", b"nope"),
            ("/abs.txt", b"nope"),
        ]);
        let written = extract_zip_safe(&zip, &dir).unwrap();
        assert_eq!(written, 2, "only safe entries written");
        assert_eq!(
            std::fs::read(dir.join("mods/foo.jar")).unwrap(),
            b"jar-bytes"
        );
        assert_eq!(std::fs::read(dir.join("config/foo.cfg")).unwrap(), b"cfg");
        assert!(!dir.parent().unwrap().join("pwned.txt").exists());
        assert!(!dir.join("escape.txt").exists());
        let _ = std::fs::remove_dir_all(&dir);
    }

    #[test]
    fn forge_hint_parsing() {
        assert_eq!(
            parse_forge_hint("forge-14.23.5.2847"),
            Some("14.23.5.2847".to_owned())
        );
        assert_eq!(
            parse_forge_hint("1.12.2-14.23.5.2847"),
            Some("14.23.5.2847".to_owned())
        );
        assert_eq!(
            parse_forge_hint("14.23.5.2847"),
            Some("14.23.5.2847".to_owned())
        );
        assert_eq!(
            parse_forge_hint("net.minecraftforge:forge:1.12.2-14.23.5.2847"),
            Some("14.23.5.2847".to_owned())
        );
        assert_eq!(parse_forge_hint(""), None);
        assert_eq!(parse_forge_hint("vanilla"), None);
    }

    #[test]
    fn loader_resolution_prefers_version_json_then_forge_hint() {
        let vanilla = resolve_technic_loader("", None);
        assert_eq!(vanilla.loader, None);
        let forge = resolve_technic_loader("forge-47.1.0", None);
        assert_eq!(forge.loader.as_deref(), Some("forge"));
        assert_eq!(forge.loader_version.as_deref(), Some("47.1.0"));
        let vj = serde_json::json!({
            "libraries": [{ "name": "net.minecraftforge:forge:1.20.1-47.1.0" }]
        });
        let from_json = resolve_technic_loader("", Some(&vj));
        assert_eq!(from_json.loader.as_deref(), Some("forge"));
        assert_eq!(from_json.loader_version.as_deref(), Some("47.1.0"));
        let fabric =
            serde_json::json!({ "libraries": [{ "name": "net.fabricmc:fabric-loader:0.15.0" }] });
        let f = resolve_technic_loader("", Some(&fabric));
        assert_eq!(f.loader.as_deref(), Some("fabric"));
        assert_eq!(f.loader_version.as_deref(), Some("0.15.0"));
    }

    fn loopback(routes: Vec<(&'static str, u16, String)>) -> String {
        use std::io::{Read, Write};
        use std::net::TcpListener;
        let listener = TcpListener::bind("127.0.0.1:0").unwrap();
        let base = format!("http://{}", listener.local_addr().unwrap());
        let map: std::collections::HashMap<String, (u16, String)> = routes
            .into_iter()
            .map(|(p, s, b)| (p.to_owned(), (s, b)))
            .collect();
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
                let (status, body) = map
                    .get(path)
                    .cloned()
                    .unwrap_or((404, "{\"error\":\"nf\"}".to_owned()));
                let resp = format!(
                    "HTTP/1.1 {status} TW\r\nContent-Type: application/json\r\nContent-Length: {}\r\nConnection: close\r\n\r\n{body}",
                    body.len()
                );
                let _ = stream.write_all(resp.as_bytes());
            }
        });
        base
    }

    #[tokio::test]
    async fn hermetic_technic_search_and_pack_parsing() {
        let base = loopback(vec![
            ("/search", 200, r#"{"payload":[{"name":"Feed the Beast","slug":"feed-the-beast","url":"http://x/ftb","downloads":42,"recommended":true}]}"#.to_owned()),
            ("/modpack/feed-the-beast", 200, r#"{"name":"Feed the Beast","slug":"feed-the-beast","minecraft":"1.12.2","version":"1.5.0","recommended":"1.5.0","latest":"1.5.0","solder":"","download":"http://x/pack.zip","forge":"1.12.2-14.23.5.2847"}"#.to_owned()),
        ]);
        let hits = search_technic_core(&base, "ftb", None, "test-agent")
            .await
            .unwrap();
        assert_eq!(hits.len(), 1);
        assert_eq!(hits[0].slug, "feed-the-beast");
        assert_eq!(hits[0].downloads, 42);
        let pack = fetch_technic_pack_core(&base, "feed-the-beast", None, "test-agent")
            .await
            .unwrap();
        assert_eq!(pack.minecraft, "1.12.2");
        assert_eq!(pack.download, "http://x/pack.zip");
        let resolved = resolve_technic_loader(&pack.forge, None);
        assert_eq!(resolved.loader.as_deref(), Some("forge"));
        assert_eq!(resolved.loader_version.as_deref(), Some("14.23.5.2847"));
    }

    #[tokio::test]
    async fn hermetic_solder_pack_and_build_parsing() {
        let solder_json =
            r#"{"name":"Sky","recommended":"1.0","latest":"1.1","builds":["1.0","1.1"]}"#;
        let build_json = r#"{"minecraft":"1.7.10","forge":"1.7.10-10.13.4.1614","mods":[{"name":"somemod","version":"1.0","md5":"d41d8cd98f00b204e9800998ecf8427e","url":"http://x/somemod.zip","filesize":123}]}"#;
        let base = loopback(vec![
            ("/modpack/sky", 200, solder_json.to_owned()),
            ("/modpack/sky/1.1", 200, build_json.to_owned()),
        ]);
        let solder_base = format!("{base}/");
        let info = fetch_solder_info_core(&solder_base, "sky", None, "test-agent")
            .await
            .unwrap();
        assert_eq!(info.builds, vec!["1.0", "1.1"]);
        assert_eq!(info.recommended, "1.0");
        let build = fetch_solder_build_core(&solder_base, "sky", "1.1", None, "test-agent")
            .await
            .unwrap();
        assert_eq!(build.minecraft, "1.7.10");
        assert_eq!(build.mods.len(), 1);
        assert_eq!(build.mods[0].url, "http://x/somemod.zip");
        let resolved = resolve_technic_loader(&build.forge, None);
        assert_eq!(resolved.loader.as_deref(), Some("forge"));
        assert_eq!(resolved.loader_version.as_deref(), Some("10.13.4.1614"));
    }

    #[test]
    fn pack_icon_accepts_object_and_string_forms() {
        let object: TechnicPack = serde_json::from_value(serde_json::json!({
            "name": "Tekkit",
            "icon": { "url": "https://cdn.technicpack.net/pack.png" }
        }))
        .unwrap();
        assert_eq!(object.icon_url, "https://cdn.technicpack.net/pack.png");
        let string: TechnicPack = serde_json::from_value(serde_json::json!({
            "name": "Tekkit",
            "icon": "https://cdn.technicpack.net/legacy.png"
        }))
        .unwrap();
        assert_eq!(string.icon_url, "https://cdn.technicpack.net/legacy.png");
    }
}
