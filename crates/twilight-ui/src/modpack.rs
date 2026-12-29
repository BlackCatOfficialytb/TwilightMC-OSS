// IPC bridge to the Modrinth `.mrpack` installer (`twilight-cli::modpack`).
// `inspect_modpack` reads pack facts (name, summary, versions, loader, file
// counts) for the drop-target modal; `install_mrpack` / `install_modpack`
// stage downloads + overrides into a new managed instance and write its
// `instance.json` metadata so the grid sees it.

use std::path::{Path, PathBuf};

use serde::{Deserialize, Serialize};
use tauri::AppHandle;
use twilight_modrinth::{Mrpack, extract_archive};

use twilight_cli::ModpackArgs;

use crate::devmode::redact_secret;
use crate::instance::resolved_instances_root;
use crate::instances::{self, InstanceMeta, instances_root, slugify, write_meta};
use crate::storage::shared_root;

/// Pack facts shown by the drag-and-drop install modal.
#[derive(Debug, Clone, PartialEq, Serialize)]
pub struct ModpackInfo {
    pub name: String,
    /// Long-form description; empty when the pack carries none.
    pub summary: String,
    pub version_id: String,
    /// Target Minecraft version (`minecraft` dependency).
    pub game_version: String,
    /// `"fabric"` / `"quilt"`; empty means vanilla.
    pub loader: String,
    /// Pinned loader version; empty resolves the latest stable.
    pub loader_version: String,
    /// Entries in the index (`mods/…`, configs, overrides).
    pub file_count: usize,
    /// Entries actually downloaded for a client install
    /// (server-side-unsupported files never stage).
    pub download_count: usize,
    /// Extractable `overrides/` entries copied into the instance.
    pub override_count: usize,
    /// Archive size in bytes.
    pub archive_size: u64,
}

/// Reads the archive bytes: `http(s)://` URLs go through the strict
/// download-URL policy (https/loopback, redirect re-validation, size bound),
/// anything else is a local file path. When `expected_sha1` is given (the
/// Modrinth-published hash of this exact `.mrpack`), the bytes are verified
/// against it before returning.
pub(crate) async fn fetch_archive(path_or_url: &str) -> Result<(u64, Vec<u8>), String> {
    fetch_archive_verified(path_or_url, None).await
}

pub(crate) async fn fetch_archive_verified(
    path_or_url: &str,
    expected_sha1: Option<&str>,
) -> Result<(u64, Vec<u8>), String> {
    let bytes = if path_or_url.starts_with("http://") || path_or_url.starts_with("https://") {
        twilight_downloader::fetch_bytes_following_redirects(
            path_or_url,
            &[],
            &[],
            1024 * 1024 * 1024,
        )
        .await
        .map_err(|e| format!("cannot download {path_or_url}: {e}"))?
    } else {
        tokio::fs::read(path_or_url)
            .await
            .map_err(|e| format!("cannot read {path_or_url}: {e}"))?
    };
    if let Some(expected) = expected_sha1.map(str::trim).filter(|s| !s.is_empty()) {
        use sha1::Digest as _;
        let actual = twilight_downloader::to_hex(&sha1::Sha1::digest(&bytes));
        if !actual.eq_ignore_ascii_case(expected) {
            return Err(format!(
                "modpack archive SHA-1 mismatch: expected {expected}, got {actual}"
            ));
        }
    }
    let len = u64::try_from(bytes.len()).unwrap_or(u64::MAX);
    Ok((len, bytes))
}

/// Parses the pack and extracts the facts both inspect and install need.
async fn load_pack(
    path_or_url: &str,
) -> Result<(u64, Mrpack, twilight_modrinth::ModpackIndex), String> {
    load_pack_verified(path_or_url, None).await
}

async fn load_pack_verified(
    path_or_url: &str,
    expected_sha1: Option<&str>,
) -> Result<(u64, Mrpack, twilight_modrinth::ModpackIndex), String> {
    let (size, bytes) = fetch_archive_verified(path_or_url, expected_sha1).await?;
    let mrpack = Mrpack::from_bytes(bytes).map_err(|e| format!("not a valid .mrpack: {e}"))?;
    let index = mrpack.index().clone();
    Ok((size, mrpack, index))
}

/// Loader decision from the dependencies table, mirroring the CLI: the four
/// spec loader keys; a pack claiming more than one loader is rejected.
fn detect_loader(
    dependencies: &std::collections::BTreeMap<String, String>,
) -> Result<(String, String), String> {
    const KEYS: [(&str, &str); 6] = [
        ("fabric-loader", "fabric"),
        ("quilt-loader", "quilt"),
        ("forge", "forge"),
        ("neoforge", "neoforge"),
        ("legacy-fabric", "legacyfabric"),
        ("ornithe-loader", "ornithe"),
    ];
    let claimed: Vec<(&str, String)> = KEYS
        .iter()
        .filter_map(|(key, token)| {
            dependencies
                .get(*key)
                .map(|version| (*token, version.trim().to_owned()))
        })
        .collect();
    match claimed.len() {
        0 => Ok((String::new(), String::new())),
        1 => Ok((claimed[0].0.to_owned(), claimed[0].1.clone())),
        _ => Err(format!(
            "this pack declares more than one mod loader ({})",
            claimed
                .iter()
                .map(|(token, _)| *token)
                .collect::<Vec<_>>()
                .join(", ")
        )),
    }
}

fn non_empty(value: &str) -> Option<String> {
    let trimmed = value.trim();
    (!trimmed.is_empty()).then(|| trimmed.to_owned())
}

/// The instance's display id: the user's choice when non-empty, else the
/// pack label (name, falling back to the version id, then `modpack`).
fn chosen_id(index: &twilight_modrinth::ModpackIndex, instance_name: &str) -> String {
    let pack_label = non_empty(&index.name)
        .unwrap_or_else(|| non_empty(&index.version_id).unwrap_or_else(|| "modpack".into()));
    non_empty(instance_name).unwrap_or(pack_label)
}

/// Grid metadata for the freshly staged pack: the `minecraft` dependency is
/// the launch version (version id as a last resort), the loader table feeds
/// the loader pins, play counters start at zero.
fn meta_from_index(
    index: &twilight_modrinth::ModpackIndex,
    chosen: &str,
    loader: &str,
    loader_version: &str,
) -> InstanceMeta {
    InstanceMeta {
        version: non_empty(
            index
                .dependencies
                .get("minecraft")
                .map(String::as_str)
                .unwrap_or_default(),
        )
        .unwrap_or_else(|| non_empty(&index.version_id).unwrap_or_else(|| "unknown".into())),
        name: chosen.to_owned(),
        loader: non_empty(loader),
        loader_version: non_empty(loader_version),
        ..InstanceMeta::default()
    }
}

/// Reads the pack facts for the install modal and the universal importer.
pub(crate) async fn inspect_modpack_core(path_or_url: &str) -> Result<ModpackInfo, String> {
    let path_or_url = path_or_url.trim().to_owned();
    if path_or_url.is_empty() {
        return Err("modpack path or URL is required".into());
    }
    let (size, mrpack, index) = load_pack(&path_or_url).await?;
    let (loader, loader_version) = detect_loader(&index.dependencies)?;
    let game_dir = PathBuf::new();
    let download_count = mrpack
        .download_requests(&game_dir)
        .map_err(|e| e.to_string())?
        .len();
    let override_count = mrpack.override_paths().map_err(|e| e.to_string())?.len();
    Ok(ModpackInfo {
        name: index.name,
        summary: index.summary.unwrap_or_default(),
        version_id: index.version_id,
        game_version: non_empty(
            index
                .dependencies
                .get("minecraft")
                .map(String::as_str)
                .unwrap_or_default(),
        )
        .unwrap_or_default(),
        loader,
        loader_version,
        file_count: index.files.len(),
        download_count,
        override_count,
        archive_size: size,
    })
}

#[tauri::command]
pub async fn inspect_modpack(path_or_url: String) -> Result<ModpackInfo, String> {
    inspect_modpack_core(&path_or_url).await
}

/// Installs a .mrpack into an already-resolved instance directory. Used by
/// drop/wizard installs and runtime-fetched packs such as OneClient.
pub(crate) async fn install_pack_into_dir(
    app: &AppHandle,
    path_or_url: &str,
    instance_dir: &std::path::Path,
) -> Result<twilight_modrinth::ModpackIndex, String> {
    install_pack_into_dir_verified(app, path_or_url, instance_dir, None).await
}

pub(crate) async fn install_pack_into_dir_verified(
    app: &AppHandle,
    path_or_url: &str,
    instance_dir: &std::path::Path,
    expected_sha1: Option<&str>,
) -> Result<twilight_modrinth::ModpackIndex, String> {
    let path_or_url = path_or_url.trim();
    if path_or_url.is_empty() {
        return Err("modpack path or URL is required".into());
    }
    let emitter = crate::downloads::ProgressEmitter::new(app, "modpack-install", "Modpack install");
    emitter.set_stage("downloading".to_owned());
    emitter.emit(0, 1, 0, None, true);
    let (_size, _mrpack, index) = load_pack_verified(path_or_url, expected_sha1).await?;

    let shared_dir = shared_root(app).await?;
    tokio::fs::create_dir_all(instance_dir)
        .await
        .map_err(|e| format!("cannot create instance dir: {e}"))?;

    let args = ModpackArgs {
        path_or_url: path_or_url.to_owned(),
        instance_dir: Some(instance_dir.to_path_buf()),
        shared_dir: Some(shared_dir),
        temp_dir: None,
        dry_run: false,
        expected_sha1: expected_sha1.map(str::to_owned),
    };
    emitter.set_stage("installing".to_owned());
    emitter.emit(0, 1, 0, None, true);
    twilight_cli::modpack::run_install(args)
        .await
        .map_err(|e| e.to_string())?;
    emitter.emit_complete(1, 1, 1, Some(1));

    for file in &index.files {
        let Some(name) = file.path.strip_prefix("mods/") else {
            continue;
        };
        if name.is_empty() || name.contains('/') || !name.to_ascii_lowercase().ends_with(".jar") {
            continue;
        }
        let Some((project_id, version)) = file
            .downloads
            .first()
            .and_then(|url| crate::provenance::modrinth_ids_from_url(url))
        else {
            continue;
        };
        let _ = crate::provenance::record_public_mod(
            instance_dir,
            name,
            &project_id,
            None,
            version.as_deref(),
            "modrinth",
            Some(&file.hashes.sha1),
        );
    }
    Ok(index)
}

/// Core install shared by the drop modal and the wizard's Modpack tab:
/// stages the pack into the resolved instances library under a user-chosen
/// (or pack-derived) id and writes the grid metadata, then returns the id.
pub(crate) async fn install_pack(
    app: &AppHandle,
    path_or_url: &str,
    instance_name: &str,
) -> Result<String, String> {
    install_pack_with_icon(app, path_or_url, instance_name, None).await
}

/// Same pipeline as [`install_pack`], with an optional project icon URL from
/// the catalog that supplied the pack (Modrinth project `icon_url`). The icon
/// is best-effort and never fails the install.
pub(crate) async fn install_pack_with_icon(
    app: &AppHandle,
    path_or_url: &str,
    instance_name: &str,
    icon_url: Option<&str>,
) -> Result<String, String> {
    install_pack_with_icon_verified(app, path_or_url, instance_name, icon_url, None).await
}

pub(crate) async fn install_pack_with_icon_verified(
    app: &AppHandle,
    path_or_url: &str,
    instance_name: &str,
    icon_url: Option<&str>,
    expected_sha1: Option<&str>,
) -> Result<String, String> {
    let path_or_url = path_or_url.trim();
    if path_or_url.is_empty() {
        return Err("modpack path or URL is required".into());
    }
    let (_size, _mrpack, index) = load_pack_verified(path_or_url, expected_sha1).await?;
    let (loader, loader_version) = detect_loader(&index.dependencies)?;

    let chosen = chosen_id(&index, instance_name);
    let id = slugify(&chosen);
    instances::validate_instance_id(&id)?;

    let instances_dir = resolved_instances_root(app).await?;
    let instance_dir = instances_dir.join(&id);
    install_pack_into_dir_verified(app, path_or_url, &instance_dir, expected_sha1).await?;

    let meta = meta_from_index(&index, &chosen, &loader, &loader_version);
    write_meta(&instance_dir, &meta).await?;
    // auto-fetch modpack project icon; silent default fallback, never fails install
    let _ = crate::icon_fetch::fetch_instance_icon(
        app,
        &instance_dir,
        &id,
        icon_url,
        Some(&instance_dir),
    )
    .await;
    Ok(id)
}

/// Installs a dropped `.mrpack` (local path) into the shared instance
/// library, returning the created instance id for grid auto-selection.
#[tauri::command]
pub async fn install_mrpack(
    app: AppHandle,
    path_or_url: String,
    instance_name: String,
) -> Result<String, String> {
    let id = install_pack(&app, &path_or_url, &instance_name).await?;
    crate::cas::maybe_auto_deduplicate(app);
    Ok(id)
}

/// Installs a `.mrpack` (local path or URL) from the wizard's Modpack tab;
/// the pack label names the instance.
#[tauri::command]
pub async fn install_modpack(app: AppHandle, path_or_url: String) -> Result<String, String> {
    let id = install_pack(&app, &path_or_url, "").await?;
    crate::cas::maybe_auto_deduplicate(app);
    Ok(id)
}

/// The CurseForge `manifest.json` schema (subset; unknown fields ignored).
#[derive(Debug, Deserialize)]
pub(crate) struct CurseManifest {
    #[serde(default)]
    pub(crate) name: String,
    #[serde(default)]
    pub(crate) version: String,
    #[serde(default)]
    pub(crate) files: Vec<CurseFileRef>,
    /// Folder the pack mirrors the game dir from (`overrides` by default).
    #[serde(default)]
    pub(crate) overrides: String,
    #[serde(default)]
    pub(crate) minecraft: CurseMinecraft,
    /// Cleanroom-style Java requirement, surfaced by import inspection.
    #[serde(default)]
    pub(crate) compatible_java_majors: Vec<i32>,
}

/// The `minecraft` block: target game version and the loaders the pack needs.
#[derive(Debug, Default, Deserialize)]
pub(crate) struct CurseMinecraft {
    #[serde(default)]
    pub(crate) version: String,
    #[serde(rename = "modLoaders", default)]
    pub(crate) mod_loaders: Vec<CurseModLoader>,
}

/// One `minecraft.modLoaders[]` entry, e.g. `{ "id": "fabric-0.16.9" }`.
#[derive(Debug, Deserialize)]
pub(crate) struct CurseModLoader {
    #[serde(default)]
    pub(crate) id: String,
    #[serde(default)]
    pub(crate) primary: bool,
}

/// One `files[]` entry: CurseForge project + file ids (no URLs in manifests).
#[derive(Debug, Deserialize)]
pub(crate) struct CurseFileRef {
    #[serde(rename = "projectID", default)]
    pub(crate) project_id: u64,
    #[serde(rename = "fileID", default)]
    pub(crate) file_id: u64,
    #[serde(default)]
    pub(crate) required: bool,
}

/// Parses a CurseForge manifest from raw archive bytes for the inspect preview.
pub(crate) fn parse_curse_manifest(bytes: &[u8]) -> Result<CurseManifest, String> {
    serde_json::from_slice(bytes).map_err(|e| format!("malformed CurseForge manifest.json: {e}"))
}

/// Browser fallback for a manifest file that could not be downloaded (no API
/// key or 3rd-party distribution blocked): the project page on CurseForge.
pub(crate) fn curse_fallback_url(project_id: u64, _file_id: u64) -> String {
    format!("https://www.curseforge.com/projects/{project_id}")
}

/// Exact browser URL of one file on a CurseForge project's Files page.
pub(crate) fn curse_file_page_url(project_id: u64, file_id: u64) -> String {
    if file_id != 0 {
        format!("https://www.curseforge.com/projects/{project_id}/files/{file_id}")
    } else {
        curse_fallback_url(project_id, file_id)
    }
}

/// One manifest mod the importer could not fetch, with its browser fallback.
#[derive(Debug, Clone, PartialEq, Serialize, Deserialize)]
pub struct CurseMissingMod {
    pub project_id: u64,
    pub file_id: u64,
    pub required: bool,
    pub url: String,
    /// Human-readable mod name (CurseForge `name`, `modlist.html` link text,
    /// or `#project/file` fallback) for the blocked/missing-mods dialog.
    #[serde(default)]
    pub name: String,
    /// Exact browser URL to download this file manually (CurseForge files
    /// page for the project; falls back to `curseforge.com/projects/{id}`).
    #[serde(default)]
    pub download_url: String,
}

/// What a CurseForge import did, shown in the gate dialog after it runs.
#[derive(Debug, Clone, PartialEq, Serialize)]
pub struct CurseImportReport {
    pub name: String,
    pub version: String,
    pub overrides_extracted: usize,
    pub files_listed: usize,
    /// Mod jars fetched through the CurseForge API (needs the Settings key).
    pub mods_downloaded: Vec<String>,
    /// Manifest files not downloaded (no key, or the API fetch failed).
    pub mods_skipped: usize,
    /// Manifest files with a direct browser fallback link, never silent.
    pub missing_mods: Vec<CurseMissingMod>,
    /// True when the BareBones gate marker was written for this import.
    pub barebones_marker: bool,
}

/// One Downloads-folder jar that matches a blocked mod and was installed.
#[derive(Debug, Clone, PartialEq, serde::Serialize)]
pub struct InstalledDownload {
    pub source_path: String,
    pub dest_path: String,
    pub file_name: String,
    pub project_id: u64,
    pub file_id: u64,
}

/// Matches a downloaded jar filename against blocked/missing mods. Matches on
/// exact `name`, a file-id or project-id substring. Returns the index into `missing`.
pub(crate) fn match_download_to_missing(
    file_name: &str,
    missing: &[CurseMissingMod],
) -> Option<usize> {
    let name = file_name.trim();
    let stem = name.strip_suffix(".jar").unwrap_or(name);
    let lower = stem.to_ascii_lowercase();
    if let Some(i) = missing
        .iter()
        .position(|m| m.name.eq_ignore_ascii_case(name) || m.download_url.ends_with(name))
    {
        return Some(i);
    }
    if let Some(i) = missing
        .iter()
        .position(|m| m.file_id != 0 && lower.contains(&m.file_id.to_string()))
    {
        return Some(i);
    }
    if let Some(i) = missing
        .iter()
        .position(|m| m.project_id != 0 && lower.contains(&m.project_id.to_string()))
    {
        return Some(i);
    }
    None
}

/// Scans a Downloads directory for `.jar`s matching `missing`, moves them
/// (or CAS-links into `<instance>/minecraft/mods/`). Never deletes the mods/
/// dir; best-effort per file. Hermetic over the filesystem.
#[tauri::command]
pub async fn scan_downloads_and_install_tauri(
    app: AppHandle,
    instance_id: String,
    downloads_dir: String,
    missing: Vec<CurseMissingMod>,
) -> Result<Vec<InstalledDownload>, String> {
    instances::validate_instance_id(&instance_id)?;
    let root = instances::instances_root(&app).await?;
    let mods_dir = root.join(instance_id).join("minecraft").join("mods");
    let cas = crate::mods::cas_root_if_enabled(&app).await?;
    Ok(scan_downloads_and_install(
        std::path::Path::new(&downloads_dir),
        &mods_dir,
        &missing,
        cas.as_deref(),
    )
    .await)
}

pub async fn scan_downloads_and_install(
    downloads_dir: &Path,
    minecraft_mods_dir: &Path,
    missing: &[CurseMissingMod],
    cas_root: Option<&Path>,
) -> Vec<InstalledDownload> {
    let mut installed = Vec::new();
    let _ = std::fs::create_dir_all(minecraft_mods_dir);
    let Ok(read) = std::fs::read_dir(downloads_dir) else {
        return installed;
    };
    let mut candidates: Vec<PathBuf> = Vec::new();
    for entry in read.flatten() {
        let path = entry.path();
        if !path.is_file() {
            continue;
        }
        if path
            .extension()
            .and_then(|e| e.to_str())
            .map(|e| e.eq_ignore_ascii_case("jar"))
            != Some(true)
        {
            continue;
        }
        candidates.push(path);
    }
    candidates.sort();
    for src in candidates {
        let file_name = src
            .file_name()
            .map(|n| n.to_string_lossy().into_owned())
            .unwrap_or_default();
        let Some(idx) = match_download_to_missing(&file_name, missing) else {
            continue;
        };
        let dest = minecraft_mods_dir.join(&file_name);
        if std::fs::rename(&src, &dest).is_err() {
            if std::fs::copy(&src, &dest).is_ok() {
                let _ = std::fs::remove_file(&src);
            } else {
                continue;
            }
        }
        if let Some(cas_root) = cas_root {
            let _ = crate::mods::cas_dedupe_dest(cas_root, &dest).await;
        }
        let target = &missing[idx];
        installed.push(InstalledDownload {
            source_path: src.display().to_string(),
            dest_path: dest.display().to_string(),
            file_name,
            project_id: target.project_id,
            file_id: target.file_id,
        });
    }
    installed
}

/// One `<a>` link parsed out of a CurseForge `modlist.html`.
#[derive(Debug, Clone, PartialEq)]
pub(crate) struct ModlistEntry {
    pub name: String,
    pub url: String,
    /// `/projects/<id>` numeric project id, when present.
    pub project_id: Option<u64>,
    /// `/minecraft/mc-mods/<slug>` slug, when present.
    pub slug: Option<String>,
}

/// Parses CurseForge `modlist.html` links (`/minecraft/mc-mods/<slug>`,
/// `/projects/<id>`, optionally `.../files/<fileId>`) into mod entries. The
/// project id/slug is cross-referenced against `manifest.json` `files` for
/// exact file ids; this only recovers human names + browser URLs. No network.
pub(crate) fn parse_modlist_html(html: &str) -> Vec<ModlistEntry> {
    let mut out = Vec::new();
    let mut rest = html;
    while let Some(a_pos) = find_ci(rest, "<a ") {
        let after = &rest[a_pos + 3..];
        let Some(tag_end) = after.find('>') else {
            break;
        };
        let tag = &after[..tag_end];
        let inner_start = tag_end + 1;
        let body = &after[inner_start..];
        let close = find_ci(body, "</a").unwrap_or(body.len());
        let inner = strip_tags(&body[..close]);
        let name = html_unescape(inner.trim());
        if let Some(href) = extract_attr(tag, "href") {
            let url = href.trim().to_owned();
            let (project_id, slug) = parse_cf_link(&url);
            if project_id.is_some() || slug.is_some() {
                out.push(ModlistEntry {
                    name,
                    url,
                    project_id,
                    slug,
                });
            }
        }
        rest = &after[close.min(after.len())..];
        if rest.len() < 4 {
            break;
        }
    }
    out
}

fn find_ci(haystack: &str, needle: &str) -> Option<usize> {
    let h = haystack.to_ascii_lowercase();
    let n = needle.to_ascii_lowercase();
    h.find(&n)
}

fn strip_tags(s: &str) -> String {
    let mut out = String::new();
    let mut depth = 0;
    for c in s.chars() {
        match c {
            '<' => depth += 1,
            '>' => {
                if depth > 0 {
                    depth -= 1;
                }
            }
            _ if depth == 0 => out.push(c),
            _ => {}
        }
    }
    out
}

fn html_unescape(s: &str) -> String {
    s.replace("&amp;", "&")
        .replace("&lt;", "<")
        .replace("&gt;", ">")
        .replace("&quot;", "\"")
        .replace("&#39;", "'")
        .replace("&nbsp;", " ")
}

fn extract_attr(tag: &str, attr: &str) -> Option<String> {
    let lower = tag.to_ascii_lowercase();
    let key = format!("{attr}=");
    let pos = lower.find(&key)?;
    let after = &tag[pos + key.len()..];
    let after = after.trim_start();
    let quote = after.chars().next()?;
    if quote == '"' || quote == '\'' {
        let end = after[1..].find(quote)?;
        Some(after[1..1 + end].to_owned())
    } else {
        let end = after.find([' ', '>', '/']).unwrap_or(after.len());
        Some(after[..end].to_owned())
    }
}

/// Extracts `(project_id, slug)` from a CurseForge link.
fn parse_cf_link(url: &str) -> (Option<u64>, Option<String>) {
    let lower = url.to_ascii_lowercase();
    if let Some(idx) = lower.find("/projects/") {
        let rest = &url[idx + "/projects/".len()..];
        let id_str = rest.split(['/', '?', '#']).next().unwrap_or("");
        if let Ok(id) = id_str.parse::<u64>() {
            return (Some(id), None);
        }
    }
    if let Some(idx) = lower.find("/minecraft/mc-mods/") {
        let rest = &url[idx + "/minecraft/mc-mods/".len()..];
        let slug = rest.split(['/', '?', '#']).next().unwrap_or("").to_owned();
        if !slug.is_empty() {
            if let Ok(id) = slug.parse::<u64>() {
                return (Some(id), None);
            }
            return (None, Some(slug));
        }
    }
    (None, None)
}

/// Best-effort human name for a project id from parsed `modlist.html`.
pub(crate) fn modlist_name_for(entries: &[ModlistEntry], project_id: u64) -> Option<String> {
    entries
        .iter()
        .find(|e| e.project_id == Some(project_id) && !e.name.is_empty())
        .map(|e| e.name.clone())
}

pub(crate) const CF_API_BASE: &str = "https://api.curseforge.com/v1";

/// A disabled CurseForge toggle forces the keyless safe-mode path even when a
/// key is still stored in Settings: the import lists the files as skipped and
/// never contacts the API.
pub(crate) fn effective_curseforge_key(api_key: &str, enabled: bool) -> &str {
    if enabled { api_key.trim() } else { "" }
}

/// Resolves the instance `minecraft` dir a CurseForge pack extracts into.
async fn game_dir_for(app: &AppHandle, instance_id: &str) -> Result<PathBuf, String> {
    instances::validate_instance_id(instance_id)?;
    let root = instances_root(app).await?;
    Ok(root.join(instance_id).join("minecraft"))
}

/// Destination for one `overrides/` entry, or `None` when it does not belong
/// to the overrides folder or escapes the game dir (zip-slip guard).
fn override_dest(game_dir: &Path, overrides_dir: &str, name: &str) -> Option<PathBuf> {
    let rest = name.strip_prefix(overrides_dir)?;
    let rel = rest.strip_prefix(['/', '\\'])?;
    if rel.is_empty() {
        return None;
    }
    let mut dest = game_dir.to_path_buf();
    for component in Path::new(rel).components() {
        match component {
            std::path::Component::Normal(part) => dest.push(part),
            // `..`, absolute roots, Windows prefixes: never leave the game dir
            _ => return None,
        }
    }
    Some(dest)
}

/// Writes `data` to `dest` via a temp sibling + atomic rename, so replacing
/// a CAS-hardlinked jar/config never mutates the shared blob inode in place.
fn write_file_atomic(dest: &Path, data: &[u8]) -> Result<(), String> {
    let tmp = dest.with_extension(format!("tw-tmp-{}", std::process::id()));
    std::fs::write(&tmp, data).map_err(|e| e.to_string())?;
    std::fs::rename(&tmp, dest).map_err(|e| {
        let _ = std::fs::remove_file(&tmp);
        e.to_string()
    })
}

/// Mod-jar file name for a CurseForge download: the API's `fileName` (or the
/// URL's last segment), stripped of path/separator characters.
pub(crate) fn curse_file_name(file_name: &str, url: &str) -> String {
    let raw = if !file_name.is_empty() {
        file_name.to_owned()
    } else {
        reqwest::Url::parse(url)
            .ok()
            .and_then(|u| {
                u.path_segments()
                    .and_then(|mut segments| segments.next_back().map(str::to_owned))
            })
            .unwrap_or_default()
    };
    raw.chars()
        .filter(|c| !matches!(c, '/' | '\\' | ':' | '*' | '?' | '"' | '<' | '>' | '|'))
        .collect::<String>()
        .trim()
        .to_owned()
}

/// A CurseForge file resolved by the API (downloadUrl + fileName + ids).
#[derive(Debug, Clone, PartialEq, Default)]
pub(crate) struct CurseResolvedFile {
    pub file_id: u64,
    pub project_id: u64,
    pub download_url: String,
    pub file_name: String,
}

/// Batch-resolves CurseForge file ids via `POST {api_base}/mods/files`
/// (`{"fileIds":[...]}`). On any failure (or per missing entry) falls back to
/// per-file `GET {api_base}/mods/{project}/files/{file}`. Returns one entry
/// per requested `file_id`; `download_url` is empty when blocked/unresolved.
pub(crate) async fn resolve_curse_files_batch(
    client: &reqwest::Client,
    api_base: &str,
    api_key: &str,
    file_ids: &[u64],
    id_to_project: &[(u64, u64)],
) -> Vec<CurseResolvedFile> {
    let project_of = |file_id: u64| -> u64 {
        id_to_project
            .iter()
            .find(|(f, _)| *f == file_id)
            .map(|(_, p)| *p)
            .unwrap_or(0)
    };
    let mut out: std::collections::BTreeMap<u64, CurseResolvedFile> = file_ids
        .iter()
        .map(|id| {
            (
                *id,
                CurseResolvedFile {
                    file_id: *id,
                    project_id: project_of(*id),
                    ..Default::default()
                },
            )
        })
        .collect();

    // ---- POST /mods/files (batch) ----
    if !file_ids.is_empty() {
        let url = format!("{api_base}/mods/files");
        let body = serde_json::json!({ "fileIds": file_ids });
        let batch = crate::net::retry_request(crate::net::MAX_ATTEMPTS, || {
            let url = url.clone();
            let body = body.clone();
            async move {
                client
                    .post(&url)
                    .header("x-api-key", api_key)
                    .header(reqwest::header::ACCEPT, "application/json")
                    .json(&body)
                    .send()
                    .await
                    .map_err(|e| e.to_string())
            }
        })
        .await;
        if let Ok(resp) = batch
            && resp.status().is_success()
            && let Ok(json) = resp.json::<serde_json::Value>().await
            && let Some(data) = json.get("data").and_then(|d| d.as_array())
        {
            for file in data {
                let fid = file.get("id").and_then(|v| v.as_u64()).unwrap_or(0);
                if fid == 0 {
                    continue;
                }
                let entry = out.entry(fid).or_insert_with(|| CurseResolvedFile {
                    file_id: fid,
                    project_id: project_of(fid),
                    ..Default::default()
                });
                entry.download_url = file
                    .get("downloadUrl")
                    .and_then(|v| v.as_str())
                    .unwrap_or("")
                    .to_owned();
                entry.file_name = file
                    .get("fileName")
                    .and_then(|v| v.as_str())
                    .unwrap_or("")
                    .to_owned();
                if let Some(mid) = file.get("modId").and_then(|v| v.as_u64()) {
                    entry.project_id = mid;
                }
            }
        }
    }

    // ---- GET fallback per unresolved id ----
    let unresolved: Vec<(u64, u64)> = out
        .iter()
        .filter(|(_, v)| v.download_url.is_empty())
        .map(|(fid, v)| (*fid, v.project_id))
        .collect();
    for (fid, pid) in unresolved {
        let url = format!("{api_base}/mods/{pid}/files/{fid}");
        let resp = match client
            .get(&url)
            .header("x-api-key", api_key)
            .header(reqwest::header::ACCEPT, "application/json")
            .send()
            .await
        {
            Ok(r) => r,
            Err(_) => continue,
        };
        if !resp.status().is_success() {
            continue;
        }
        let json = match resp.json::<serde_json::Value>().await {
            Ok(j) => j,
            Err(_) => continue,
        };
        let data = json.get("data").cloned().unwrap_or(json);
        if let Some(entry) = out.get_mut(&fid) {
            entry.download_url = data
                .get("downloadUrl")
                .and_then(|v| v.as_str())
                .unwrap_or("")
                .to_owned();
            entry.file_name = data
                .get("fileName")
                .and_then(|v| v.as_str())
                .unwrap_or("")
                .to_owned();
            if let Some(mid) = data.get("modId").and_then(|v| v.as_u64()) {
                entry.project_id = mid;
            }
        }
    }

    out.into_values().collect()
}

/// Downloads a CurseForge jar into `mods_dir`, returning the safe file name.
async fn download_curse_jar(
    client: &reqwest::Client,
    download_url: &str,
    mods_dir: &Path,
    file_name: &str,
) -> Result<String, String> {
    if !download_url.starts_with("https://") {
        return Err("blocked: no https download url".into());
    }
    let name = curse_file_name(file_name, download_url);
    if name.is_empty() {
        return Err("empty file name".into());
    }
    let resp = client
        .get(download_url)
        .send()
        .await
        .map_err(|e| e.to_string())?
        .error_for_status()
        .map_err(|e| e.to_string())?;
    let bytes = resp.bytes().await.map_err(|e| e.to_string())?;
    let _ = std::fs::create_dir_all(mods_dir);
    std::fs::write(mods_dir.join(&name), &bytes).map_err(|e| e.to_string())?;
    Ok(name)
}

/// Fetches one CurseForge mod file into `mods_dir`; `Ok(None)` = skipped
/// (fetch failed or no usable URL - the import itself stays successful).
#[allow(dead_code)]
async fn fetch_curse_file(
    client: &reqwest::Client,
    api_base: &str,
    api_key: &str,
    project_id: u64,
    file_id: u64,
    mods_dir: &Path,
) -> Result<Option<String>, String> {
    let url = format!("{api_base}/mods/{project_id}/files/{file_id}");
    let request_url = &url;
    let metadata = crate::net::retry_request(crate::net::MAX_ATTEMPTS, || async move {
        client
            .get(request_url)
            .header("x-api-key", api_key)
            .header(reqwest::header::ACCEPT, "application/json")
            .send()
            .await
            .map_err(|e| e.to_string())
    })
    .await
    .map_err(|e| redact_secret(&e, api_key))?;
    let status = metadata.status();
    if !status.is_success() {
        let body = metadata.text().await.unwrap_or_default();
        return Err(redact_secret(
            &crate::curseforge::curseforge_error_message(status, &body),
            api_key,
        ));
    }
    let data = metadata.json::<serde_json::Value>().await.map_err(|e| {
        redact_secret(
            &format!("cannot parse CurseForge file metadata: {e}"),
            api_key,
        )
    })?;
    let download_url = data
        .pointer("/data/downloadUrl")
        .and_then(serde_json::Value::as_str)
        .unwrap_or_default();
    if !download_url.starts_with("https://") {
        return Ok(None);
    }
    let file_name = data
        .pointer("/data/fileName")
        .and_then(serde_json::Value::as_str)
        .unwrap_or_default();
    let name = curse_file_name(file_name, download_url);
    if name.is_empty() {
        return Ok(None);
    }
    let Ok(resp) = client.get(download_url).send().await else {
        return Ok(None);
    };
    let Ok(resp) = resp.error_for_status() else {
        return Ok(None);
    };
    let Ok(bytes) = resp.bytes().await else {
        return Ok(None);
    };
    std::fs::write(mods_dir.join(&name), &bytes).map_err(|e| e.to_string())?;
    Ok(Some(name))
}

/// Imports a CurseForge modpack zip (manifest.json + overrides/) into an
/// existing instance: `overrides/` lands in the instance's `minecraft` dir
/// (zip-slip guarded) and the BareBones gate marker is written when the pack
/// is the BareBones Template. Manifest mod files resolve through
/// api.curseforge.com only when the user configured an API key in Settings —
/// without a key they are reported as skipped, keeping the default flow FOSS.
#[tauri::command]
pub async fn import_curseforge_pack(
    app: AppHandle,
    zip_path: String,
    instance_id: String,
) -> Result<CurseImportReport, String> {
    let bytes = std::fs::read(&zip_path).map_err(|e| format!("cannot read {zip_path}: {e}"))?;
    let game_dir = game_dir_for(&app, &instance_id).await?;
    let (key, enabled) = crate::curseforge::curseforge_settings(&app).await?;
    let api_key = effective_curseforge_key(&key, enabled);
    let cas_root = crate::mods::cas_root_if_enabled(&app).await?;
    let report =
        import_curseforge_pack_core(&game_dir, api_key, &bytes, cas_root.as_deref()).await?;
    crate::cas::maybe_auto_deduplicate(app);
    Ok(report)
}

/// Returns the single top-level wrapper folder an archive nests its files in
/// (e.g. `MyPack/`), or an empty prefix when the files live at the root.
pub(crate) fn archive_prefix(entries: &[(String, Vec<u8>)], marker: &str) -> String {
    for (name, _) in entries {
        let Some(prefix) = name.strip_suffix(marker) else {
            continue;
        };
        let folder = prefix.trim_end_matches(['/', '\\']);
        if !folder.is_empty() && !folder.contains(['/', '\\']) {
            return format!("{folder}/");
        }
    }
    String::new()
}

/// AppHandle-free core of [`import_curseforge_pack`] for hermetic tests.
pub(crate) async fn import_curseforge_pack_core(
    game_dir: &Path,
    api_key: &str,
    bytes: &[u8],
    cas_root: Option<&Path>,
) -> Result<CurseImportReport, String> {
    let entries = extract_archive(bytes).map_err(|e| e.to_string())?;
    let prefix = archive_prefix(&entries, "manifest.json");
    let manifest_raw = entries
        .iter()
        .find(|(name, _)| name.strip_prefix(&prefix) == Some("manifest.json"))
        .map(|(_, data)| data)
        .ok_or_else(|| "not a CurseForge modpack: manifest.json is missing".to_owned())?;
    let manifest = parse_curse_manifest(manifest_raw)?;

    // CurseForge manifest downloads must always land in `<instance>/minecraft/mods/`.
    // `game_dir` is the instance `minecraft/` dir (`game_dir_for` returns it;
    // callers in tests pass it explicitly). The dir is created so a
    // blocked/empty `mods/` is never silently left behind.
    let mods_dir = game_dir.join("mods");
    let _ = std::fs::create_dir_all(&mods_dir);

    let overrides_dir = if manifest.overrides.is_empty() {
        "overrides".to_owned()
    } else {
        manifest.overrides.trim_matches(['/', '\\']).to_owned()
    };
    let mut overrides_extracted = 0usize;
    for (name, data) in &entries {
        // A cursed archive may hide both payloads under a single wrapper
        // folder; strip it before matching the manifest-declared overrides.
        let clean = name.strip_prefix(&prefix).unwrap_or(name);
        let Some(dest) = override_dest(game_dir, &overrides_dir, clean)
            .or_else(|| override_dest(game_dir, "client-overrides", clean))
        else {
            continue;
        };
        if clean.ends_with('/') {
            std::fs::create_dir_all(&dest).map_err(|e| e.to_string())?;
            continue;
        }
        if let Some(parent) = dest.parent() {
            std::fs::create_dir_all(parent).map_err(|e| e.to_string())?;
        }
        write_file_atomic(&dest, data)?;
        if let Some(cas_root) = cas_root {
            crate::mods::cas_dedupe_dest(cas_root, &dest).await?;
        }
        overrides_extracted += 1;
    }

    // the marker satisfies the BareBones gate on its own; only the BareBones
    // pack earns it (its overrides/mods carry the real compat jars)
    let barebones = manifest.name.to_ascii_lowercase().contains("barebones");
    if barebones {
        std::fs::create_dir_all(&mods_dir).map_err(|e| e.to_string())?;
        std::fs::write(
            mods_dir.join(twilight_launch::BAREBONES_MARKER_FILE),
            format!("imported: {} {}\n", manifest.name, manifest.version),
        )
        .map_err(|e| e.to_string())?;
    }

    // manifest files need the API to resolve URLs; zero-key flow lists them
    // as skipped instead (the UI tells the user what to do about Scalar)
    let mut downloaded = Vec::new();
    let mut skipped = 0usize;
    let mut missing_mods = Vec::new();
    // CurseForge `modlist.html`: human names + project links matched against `manifest.json`.
    let modlist_html = entries
        .iter()
        .find(|(n, _)| {
            let c = n.strip_prefix(&prefix).unwrap_or(n);
            c.eq_ignore_ascii_case("modlist.html")
        })
        .map(|(_, d)| String::from_utf8_lossy(d).into_owned())
        .unwrap_or_default();
    let modlist_entries = parse_modlist_html(&modlist_html);
    let modlist_names: std::collections::BTreeMap<u64, String> = modlist_entries
        .iter()
        .filter_map(|e| e.project_id.map(|id| (id, e.name.clone())))
        .filter(|(_, name)| !name.is_empty())
        .collect();
    let listed: Vec<_> = manifest
        .files
        .iter()
        .filter(|f| f.project_id != 0 && f.file_id != 0)
        .collect();
    let skipped_entry = |file: &&CurseFileRef| CurseMissingMod {
        project_id: file.project_id,
        file_id: file.file_id,
        required: file.required,
        url: curse_fallback_url(file.project_id, file.file_id),
        name: modlist_names
            .get(&file.project_id)
            .cloned()
            .or_else(|| modlist_name_for(&modlist_entries, file.project_id))
            .unwrap_or_else(|| format!("Mod #{}", file.project_id)),
        download_url: curse_file_page_url(file.project_id, file.file_id),
    };
    if api_key.trim().is_empty() {
        skipped = listed.len();
        missing_mods.extend(listed.iter().map(skipped_entry));
    } else {
        let client = reqwest::Client::new();
        // Batch-resolve all file ids in one `POST /v1/mods/files`; per-file
        // `GET /mods/{project}/files/{file}` is the fallback. Blocked files
        // (no `downloadUrl`) are reported, never silently dropped.
        let file_ids: Vec<u64> = listed.iter().map(|f| f.file_id).collect();
        let resolved = resolve_curse_files_batch(
            &client,
            CF_API_BASE,
            api_key.trim(),
            &file_ids,
            &listed
                .iter()
                .map(|f| (f.file_id, f.project_id))
                .collect::<Vec<_>>(),
        )
        .await;
        let by_id: std::collections::BTreeMap<u64, CurseResolvedFile> =
            resolved.into_iter().map(|r| (r.file_id, r)).collect();
        for file in &listed {
            let entry = by_id.get(&file.file_id).cloned();
            let downloaded_name = match entry {
                Some(meta) if !meta.download_url.is_empty() => {
                    download_curse_jar(&client, &meta.download_url, &mods_dir, &meta.file_name)
                        .await
                        .ok()
                }
                _ => None,
            };
            match downloaded_name {
                Some(name) => {
                    let file_sha1 = twilight_downloader::sha1_of_file(&mods_dir.join(&name))
                        .await
                        .ok();
                    let _ = crate::provenance::record_public_mod(
                        game_dir.parent().unwrap_or(game_dir),
                        &name,
                        &file.project_id.to_string(),
                        None,
                        Some(&file.file_id.to_string()),
                        "curseforge",
                        file_sha1.as_deref(),
                    );
                    downloaded.push(name);
                }
                None => {
                    skipped += 1;
                    missing_mods.push(skipped_entry(file));
                }
            }
        }
    }

    Ok(CurseImportReport {
        name: manifest.name,
        version: manifest.version,
        overrides_extracted,
        files_listed: listed.len(),
        mods_downloaded: downloaded,
        mods_skipped: skipped,
        missing_mods,
        barebones_marker: barebones,
    })
}

#[cfg(test)]
mod tests {
    use super::*;
    use std::collections::BTreeMap;

    fn index_with(
        name: &str,
        version_id: &str,
        deps: &[(&str, &str)],
    ) -> twilight_modrinth::ModpackIndex {
        twilight_modrinth::ModpackIndex {
            format_version: 1,
            game: "minecraft".into(),
            name: name.into(),
            version_id: version_id.into(),
            summary: None,
            dependencies: deps
                .iter()
                .map(|(k, v)| ((*k).to_owned(), (*v).to_owned()))
                .collect(),
            files: vec![],
        }
    }

    #[test]
    fn loader_decision_mirrors_the_cli_rules() {
        let deps = BTreeMap::from([("fabric-loader".to_owned(), "0.16.9".to_owned())]);
        assert_eq!(
            detect_loader(&deps).unwrap(),
            ("fabric".to_owned(), "0.16.9".to_owned())
        );

        let deps = BTreeMap::from([("quilt-loader".to_owned(), "   ".to_owned())]);
        assert_eq!(
            detect_loader(&deps).unwrap(),
            ("quilt".to_owned(), String::new()),
            "empty pin defers to the latest stable"
        );

        assert_eq!(
            detect_loader(&BTreeMap::new()).unwrap(),
            (String::new(), String::new())
        );

        let deps = BTreeMap::from([
            ("fabric-loader".to_owned(), "0.16.9".to_owned()),
            ("quilt-loader".to_owned(), "0.26.4".to_owned()),
        ]);
        assert!(detect_loader(&deps).is_err(), "ambiguous pack rejected");
    }

    #[test]
    fn instance_id_prefers_the_user_choice_then_the_pack_label() {
        let index = index_with("Twilight Archive Pack", "tap-1.0.0", &[]);
        assert_eq!(chosen_id(&index, "  My Pack "), "My Pack");
        assert_eq!(
            chosen_id(&index, "   "),
            "Twilight Archive Pack",
            "pack name"
        );

        let unnamed = index_with("   ", "tap-1.0.0", &[]);
        assert_eq!(chosen_id(&unnamed, ""), "tap-1.0.0", "version id fallback");

        let bare = index_with("   ", "   ", &[]);
        assert_eq!(chosen_id(&bare, ""), "modpack");
    }

    #[test]
    fn metadata_uses_the_minecraft_dependency_and_loader_table() {
        let index = index_with(
            "Pack",
            "v1",
            &[("minecraft", "1.21.4"), ("fabric-loader", "0.16.9")],
        );
        let meta = meta_from_index(&index, "My Pack", "fabric", "0.16.9");
        assert_eq!(meta.version, "1.21.4");
        assert_eq!(meta.name, "My Pack");
        assert_eq!(meta.loader.as_deref(), Some("fabric"));
        assert_eq!(meta.loader_version.as_deref(), Some("0.16.9"));
        assert_eq!(meta.last_played, 0);

        // no minecraft dependency: the version id carries the launch version
        let bare = index_with("Pack", "26.4-snapshot-8", &[]);
        let meta = meta_from_index(&bare, "x", "", "   ");
        assert_eq!(meta.version, "26.4-snapshot-8");
        assert_eq!(meta.loader, None, "vanilla pack");
        assert_eq!(meta.loader_version, None, "whitespace pin is not a pin");
    }

    /// Bitwise CRC-32 (reflected, 0xEDB88320): the zip reader verifies every
    /// entry against this, so the test archive must carry real checksums.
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

    /// Builds a minimal stored (uncompressed) ZIP from `(name, content)` pairs.
    fn stored_zip(entries: &[(&str, &[u8])]) -> Vec<u8> {
        let mut out: Vec<u8> = Vec::new();
        let mut central: Vec<u8> = Vec::new();
        for (name, content) in entries {
            let name_bytes = name.as_bytes();
            let crc = crc32_of(content);
            let offset = out.len() as u32;
            // local file header
            out.extend_from_slice(b"PK\x03\x04");
            out.extend_from_slice(&20u16.to_le_bytes()); // version needed
            out.extend_from_slice(&0u16.to_le_bytes()); // flags
            out.extend_from_slice(&0u16.to_le_bytes()); // stored
            out.extend_from_slice(&0u16.to_le_bytes()); // time
            out.extend_from_slice(&0u16.to_le_bytes()); // date
            out.extend_from_slice(&crc.to_le_bytes());
            out.extend_from_slice(&(content.len() as u32).to_le_bytes());
            out.extend_from_slice(&(content.len() as u32).to_le_bytes());
            out.extend_from_slice(&(name_bytes.len() as u16).to_le_bytes());
            out.extend_from_slice(&0u16.to_le_bytes()); // extra len
            out.extend_from_slice(name_bytes);
            out.extend_from_slice(content);
            // central directory record
            central.extend_from_slice(b"PK\x01\x02");
            central.extend_from_slice(&20u16.to_le_bytes()); // version made
            central.extend_from_slice(&20u16.to_le_bytes()); // version needed
            central.extend_from_slice(&0u16.to_le_bytes()); // flags
            central.extend_from_slice(&0u16.to_le_bytes()); // stored
            central.extend_from_slice(&0u16.to_le_bytes()); // time
            central.extend_from_slice(&0u16.to_le_bytes()); // date
            central.extend_from_slice(&crc.to_le_bytes());
            central.extend_from_slice(&(content.len() as u32).to_le_bytes());
            central.extend_from_slice(&(content.len() as u32).to_le_bytes());
            central.extend_from_slice(&(name_bytes.len() as u16).to_le_bytes());
            central.extend_from_slice(&0u16.to_le_bytes()); // extra
            central.extend_from_slice(&0u16.to_le_bytes()); // comment
            central.extend_from_slice(&0u16.to_le_bytes()); // disk start
            central.extend_from_slice(&0u16.to_le_bytes()); // internal attrs
            central.extend_from_slice(&0u32.to_le_bytes()); // external attrs
            central.extend_from_slice(&offset.to_le_bytes());
            central.extend_from_slice(name_bytes);
        }
        let central_offset = out.len() as u32;
        out.extend_from_slice(&central);
        // end of central directory
        out.extend_from_slice(b"PK\x05\x06");
        out.extend_from_slice(&0u16.to_le_bytes()); // disk
        out.extend_from_slice(&0u16.to_le_bytes()); // cd disk
        out.extend_from_slice(&(entries.len() as u16).to_le_bytes());
        out.extend_from_slice(&(entries.len() as u16).to_le_bytes());
        out.extend_from_slice(&(central.len() as u32).to_le_bytes());
        out.extend_from_slice(&central_offset.to_le_bytes());
        out.extend_from_slice(&0u16.to_le_bytes()); // comment len
        out
    }

    fn scratch(tag: &str) -> PathBuf {
        static NEXT_TEMP: std::sync::atomic::AtomicU64 = std::sync::atomic::AtomicU64::new(0);
        let seq = NEXT_TEMP.fetch_add(1, std::sync::atomic::Ordering::Relaxed);
        let dir = std::env::temp_dir().join(format!(
            "cfpack-{tag}-{}-{seq}-{}",
            std::process::id(),
            std::time::SystemTime::now()
                .duration_since(std::time::UNIX_EPOCH)
                .map(|d| d.subsec_nanos())
                .unwrap_or_default()
        ));
        std::fs::create_dir_all(&dir).unwrap();
        dir
    }

    /// Loopback CurseForge file-metadata endpoint answering every request with
    /// the same status/body (no CDN download is reached in these tests).
    fn loopback_cf_file(status: u16, body: String) -> String {
        use std::io::{Read, Write};
        use std::net::TcpListener;

        let listener = TcpListener::bind("127.0.0.1:0").unwrap();
        let base = format!("http://{}", listener.local_addr().unwrap());
        std::thread::spawn(move || {
            for mut stream in listener.incoming().flatten() {
                let mut buf = [0u8; 2048];
                let _ = stream.read(&mut buf);
                let response = format!(
                    "HTTP/1.1 {status} TW\r\nContent-Type: application/json\r\nContent-Length: {}\r\nConnection: close\r\n\r\n{body}",
                    body.len()
                );
                let _ = stream.write_all(response.as_bytes());
            }
        });
        base
    }

    #[test]
    fn disabled_toggle_forces_the_keyless_import_path() {
        assert_eq!(effective_curseforge_key("  cf-key  ", true), "cf-key");
        assert_eq!(effective_curseforge_key("  cf-key  ", false), "");
    }

    #[tokio::test]
    async fn file_metadata_error_redacts_the_api_key() {
        const KEY: &str = "cf-import-secret-99";
        let api = loopback_cf_file(401, format!(r#"{{"error":"rejected key {KEY}"}}"#));
        let client = reqwest::Client::new();
        let dir = scratch("redact");
        let err = fetch_curse_file(&client, &api, KEY, 42, 7, &dir)
            .await
            .unwrap_err();
        assert!(err.contains("HTTP 401"), "{err}");
        assert!(err.contains("********"), "{err}");
        assert!(!err.contains(KEY), "raw key leaked into error: {err}");
        std::fs::remove_dir_all(&dir).ok();
    }

    #[tokio::test]
    async fn downloads_watcher_matches_jars_and_installs_into_minecraft_mods() {
        let base = scratch("dlwatch");
        let downloads = base.join("Downloads");
        std::fs::create_dir_all(&downloads).unwrap();
        let mods = base.join("instance").join("minecraft").join("mods");
        let missing = vec![CurseMissingMod {
            project_id: 410222,
            file_id: 5123456,
            required: true,
            url: "https://www.curseforge.com/projects/410222".into(),
            name: "Amazing Mod".into(),
            download_url: "https://www.curseforge.com/projects/410222/files/5123456".into(),
        }];
        std::fs::write(downloads.join("amazing-mod-5123456.jar"), b"jar").unwrap();
        std::fs::write(downloads.join("unrelated.jar"), b"jar").unwrap();
        std::fs::write(downloads.join("readme.txt"), b"txt").unwrap();
        let installed = scan_downloads_and_install(&downloads, &mods, &missing, None).await;
        assert_eq!(installed.len(), 1);
        assert!(
            mods.join("amazing-mod-5123456.jar").is_file(),
            "moved into minecraft/mods/"
        );
        assert!(mods.is_dir());
        assert!(
            downloads.join("unrelated.jar").is_file(),
            "unrelated left in Downloads"
        );
        assert!(
            !downloads.join("amazing-mod-5123456.jar").exists(),
            "matched moved out of Downloads"
        );
        std::fs::remove_dir_all(&base).ok();
    }

    #[test]
    fn modlist_html_links_are_parsed_and_matched_against_manifest() {
        let html = r#"<ul>
            <li><a href="https://www.curseforge.com/minecraft/mc-mods/sodium">Sodium</a></li>
            <li><a href="https://www.curseforge.com/projects/394468">Just Enough Items</a></li>
            <li><a href="/minecraft/mc-mods/lithium/files/12345">Lithium</a></li>
            <li><a href="https://example.com/unrelated">Nope</a></li>
        </ul>"#;
        let entries = parse_modlist_html(html);
        assert_eq!(entries.len(), 3);
        assert!(
            entries
                .iter()
                .any(|e| e.slug.as_deref() == Some("sodium") && e.name == "Sodium")
        );
        assert!(
            entries
                .iter()
                .any(|e| e.project_id == Some(394468) && e.name == "Just Enough Items")
        );
        assert!(entries.iter().any(|e| e.slug.as_deref() == Some("lithium")));
        // matched against manifest.json project id -> human name
        assert_eq!(
            modlist_name_for(&entries, 394468).as_deref(),
            Some("Just Enough Items")
        );
    }

    #[test]
    fn curse_file_page_urls_are_exact() {
        assert_eq!(
            curse_fallback_url(238222, 5123456),
            "https://www.curseforge.com/projects/238222"
        );
        assert_eq!(
            curse_file_page_url(238222, 5123456),
            "https://www.curseforge.com/projects/238222/files/5123456"
        );
        assert_eq!(
            curse_file_page_url(238222, 0),
            "https://www.curseforge.com/projects/238222"
        );
    }

    #[tokio::test]
    async fn curseforge_modlist_html_enriches_names_and_never_silently_empties_mods() {
        // manifest lists a blocked project; modlist.html supplies the human
        // name + project link; no API key -> reported missing, mods/ created.
        let manifest = br#"{"manifestType":"minecraftModpack","manifestVersion":1,
            "name":"Blocked Pack","version":"1.0","files":[{"projectID":410222,"fileID":5123456,"required":true}],
            "overrides":"overrides"}"#;
        let modlist = br#"<ul><li><a href="https://www.curseforge.com/projects/410222">Amazing Mod</a></li></ul>"#;
        let zip = stored_zip(&[("manifest.json", manifest), ("modlist.html", modlist)]);
        let game_dir = scratch("modlist");
        let minecraft = game_dir.join("minecraft");
        std::fs::create_dir_all(&minecraft).unwrap();
        let report = import_curseforge_pack_core(&minecraft, "", &zip, None)
            .await
            .unwrap();
        // `<instance>/minecraft/mods/` exists; blocked file reported, not silent.
        assert!(
            minecraft.join("mods").is_dir(),
            "mods/ must exist, not be silently empty"
        );
        assert_eq!(report.mods_skipped, 1);
        assert_eq!(report.missing_mods.len(), 1);
        assert_eq!(report.missing_mods[0].name, "Amazing Mod");
        assert_eq!(report.missing_mods[0].project_id, 410222);
        assert_eq!(
            report.missing_mods[0].download_url,
            "https://www.curseforge.com/projects/410222/files/5123456"
        );
        assert_eq!(
            report.missing_mods[0].url,
            "https://www.curseforge.com/projects/410222"
        );
        std::fs::remove_dir_all(&game_dir).ok();
    }

    #[tokio::test]
    async fn zero_key_import_extracts_overrides_and_earns_the_marker() {
        let manifest = br#"{"manifestType":"minecraftModpack","manifestVersion":1,
            "name":"BareBones Template (Cleanroom)","version":"1.3.0",
            "files":[{"projectID":410222,"fileID":5123456,"required":true}],
            "overrides":"overrides"}"#;
        let zip = stored_zip(&[
            ("manifest.json", manifest),
            ("overrides/mods/fugue-1.0.jar", b"fugue jar"),
            ("overrides/config/barebones.cfg", b"cfg"),
            ("overrides/", b""),
        ]);
        let game_dir = scratch("import");
        let report = import_curseforge_pack_core(&game_dir, "", &zip, None)
            .await
            .unwrap();
        assert_eq!(report.name, "BareBones Template (Cleanroom)");
        assert_eq!(report.version, "1.3.0");
        assert_eq!(report.overrides_extracted, 2, "dir entry is not a write");
        assert_eq!(report.mods_downloaded, Vec::<String>::new());
        assert_eq!(report.mods_skipped, 1, "zero-key flow skips API files");
        assert!(report.barebones_marker);
        assert!(game_dir.join("mods/fugue-1.0.jar").exists());
        assert!(game_dir.join("config/barebones.cfg").exists());
        assert!(
            game_dir
                .join("mods/barebones-template-cleanroom.marker")
                .exists()
        );
        std::fs::remove_dir_all(&game_dir).ok();
    }

    #[tokio::test]
    async fn zip_slip_entries_never_leave_the_game_dir() {
        let manifest = br#"{"name":"BareBones Template (Cleanroom)","version":"1.0.0",
            "files":[],"overrides":"overrides"}"#;
        let zip = stored_zip(&[
            ("manifest.json", manifest),
            ("overrides/mods/ok.jar", b"ok"),
            ("overrides/../evil.txt", b"escaped"),
            ("overrides/../../worse.txt", b"more escaped"),
        ]);
        let game_dir = scratch("slip");
        let report = import_curseforge_pack_core(&game_dir, "", &zip, None)
            .await
            .unwrap();
        assert_eq!(report.overrides_extracted, 1, "only the safe entry");
        assert!(game_dir.join("mods/ok.jar").exists());
        assert!(!std::env::temp_dir().join("evil.txt").exists());
        assert!(!std::env::temp_dir().join("worse.txt").exists());
        std::fs::remove_dir_all(&game_dir).ok();
    }

    #[tokio::test]
    async fn non_barebones_packs_earn_no_marker() {
        let manifest = br#"{"name":"Some Other Pack","version":"2.0.0",
            "files":[],"overrides":"overrides"}"#;
        let zip = stored_zip(&[
            ("manifest.json", manifest),
            ("overrides/config/x.cfg", b"x"),
        ]);
        let game_dir = scratch("other");
        let report = import_curseforge_pack_core(&game_dir, "", &zip, None)
            .await
            .unwrap();
        assert!(!report.barebones_marker);
        assert!(
            !game_dir
                .join("mods/barebones-template-cleanroom.marker")
                .exists()
        );
        assert_eq!(report.overrides_extracted, 1);
        std::fs::remove_dir_all(&game_dir).ok();
    }

    #[tokio::test]
    async fn archives_without_a_manifest_are_rejected() {
        let zip = stored_zip(&[("readme.txt", b"no manifest")]);
        let game_dir = scratch("nomanifest");
        let err = import_curseforge_pack_core(&game_dir, "", &zip, None)
            .await
            .unwrap_err();
        assert!(err.contains("manifest.json is missing"));
        std::fs::remove_dir_all(&game_dir).ok();
    }
}
