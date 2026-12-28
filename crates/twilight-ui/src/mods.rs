// Mods management: listing, enable/disable (rename), delete and import of
// `.jar` / `.litemod` files inside an instance's `minecraft/mods` directory.
// Enabled mods live as `<name>.jar` or `<name>.litemod`; disabled ones as
// `<name>.jar.disabled` or `<name>.litemod.disabled`. The legacy Milestone-1
// `<name>.disabled` twin-flag form is still read and is upgraded to the
// canonical `.jar` pair on the next toggle.

use std::collections::HashMap;
use std::path::{Path, PathBuf};
use std::sync::{Mutex, OnceLock};
use std::time::UNIX_EPOCH;

use serde::Serialize;
use tauri::AppHandle;
use twilight_modrinth::{ModMetadata, extract_mod_metadata};

use crate::accounts::{load_settings, settings_path};
use crate::instances::{FileEntry, instances_root, list_dir_files_with_sha1, validate_instance_id};
use crate::storage::shared_root;

/// The shared CAS root when the user enabled zero-copy linking
/// (`use_cas_links`), else `None`.
pub(crate) async fn cas_root_if_enabled(app: &AppHandle) -> Result<Option<PathBuf>, String> {
    let settings = load_settings(&settings_path(app).await?).await;
    if !settings.use_cas_links {
        return Ok(None);
    }
    Ok(Some(shared_root(app).await?.join("cas")))
}

/// Deduplicates an existing file: ingests it into the CAS and atomically
/// replaces `dest` with a hardlink/symlink (best-effort copy fallback).
/// Safe when the blob is already present — the result is the same either way.
pub(crate) async fn cas_dedupe_dest(cas_root: &Path, dest: &Path) -> Result<(), String> {
    let Some(meta) = tokio::fs::metadata(dest).await.ok().filter(|m| m.is_file()) else {
        return Ok(()); // nothing to dedupe
    };
    if meta.len() == 0 {
        return Ok(());
    }
    let ingest = twilight_cas::ingest_file(cas_root, dest)
        .await
        .map_err(|e| e.to_string())?;
    let blob = twilight_cas::blob_path(cas_root, &ingest.hash);
    if !tokio::fs::try_exists(&blob)
        .await
        .map_err(|e| e.to_string())?
    {
        return Ok(());
    }
    if tokio::fs::try_exists(dest)
        .await
        .map_err(|e| e.to_string())?
    {
        tokio::fs::remove_file(dest)
            .await
            .map_err(|e| e.to_string())?;
    }
    if twilight_cas::link_or_copy(&blob, dest).await.is_err() {
        tokio::fs::copy(&blob, dest)
            .await
            .map_err(|e| e.to_string())?;
    }
    Ok(())
}

#[derive(Debug, Clone, Serialize)]
pub struct ModEntry {
    /// Exact on-disk file name, e.g. `sodium.jar` or `sodium.jar.disabled`.
    pub filename: String,
    /// Human-readable title from in-JAR metadata (e.g. `Fabric API`, `Hotwire`),
    /// falling back to a cleaned filename. See `twilight_modrinth::extract_mod_metadata`.
    pub name: String,
    /// Mod version from in-JAR metadata, when available.
    pub version: Option<String>,
    /// Short description from in-JAR metadata, when available.
    pub description: Option<String>,
    /// Minecraft version requirement from in-JAR metadata, when available.
    pub mc_version: Option<String>,
    /// True while the loader picks the file up (`*.jar` / `*.litemod` on disk).
    pub is_enabled: bool,
    /// File size in bytes.
    pub file_size: u64,
    /// Last-modified time, Unix seconds (`0` = unknown). Used for `Modified` sort.
    pub modified: u64,
    /// SHA-1 hex of the file contents, cached by `(path, size, mtime)`. `None`
    /// when the file could not be read; lets the UI key security verdicts by
    /// `(filename, sha1)` so replaced mods never inherit stale badges.
    pub sha1: Option<String>,
}

/// Archive kind behind a mod filename; toggling keeps `.litemod` mods as
/// `.litemod` instead of renaming them into `.jar` archives.
#[derive(Debug, Clone, Copy, PartialEq, Eq)]
enum ModArchiveKind {
    Jar,
    LiteMod,
    LegacyDisabled,
}

/// Splits a mods-dir file name into its cleaned base name, enabled state and
/// archive kind; files that are not mods return `None`.
fn classify(file_name: &str) -> Option<(String, bool, ModArchiveKind)> {
    // order matters: the canonical `.disabled` twins must win over the legacy
    // extensionless form and `.litemod.disabled` must be checked before its
    // suffix could be confused with any shorter form.
    let (base, enabled, kind) = if let Some(base) = file_name.strip_suffix(".litemod.disabled") {
        (base, false, ModArchiveKind::LiteMod)
    } else if let Some(base) = file_name.strip_suffix(".litemod") {
        (base, true, ModArchiveKind::LiteMod)
    } else if let Some(base) = file_name.strip_suffix(".jar.disabled") {
        (base, false, ModArchiveKind::Jar)
    } else if let Some(base) = file_name.strip_suffix(".jar") {
        (base, true, ModArchiveKind::Jar)
    } else {
        // legacy `<name>.disabled` twin-flag form
        let base = file_name.strip_suffix(".disabled")?;
        (base, false, ModArchiveKind::LegacyDisabled)
    };
    Some((base.to_owned(), enabled, kind))
}

/// True for files the mods manager recognizes (enabled or disabled `.jar` /
/// `.litemod`, including the legacy `.disabled` form).
pub(crate) fn is_mod_file_name(file_name: &str) -> bool {
    classify(file_name).is_some()
}

/// In-memory metadata cache keyed by `(path, size, mtime)`: opening the Mods
/// tab again, or a re-render, never re-reads a JAR whose bytes are unchanged.
#[derive(Hash, Eq, PartialEq, Clone)]
struct ModMetaCacheKey {
    path: PathBuf,
    size: u64,
    mtime_ns: u128,
}

static MOD_META_CACHE: OnceLock<Mutex<HashMap<ModMetaCacheKey, ModMetadata>>> = OnceLock::new();

fn mod_meta_cache() -> &'static Mutex<HashMap<ModMetaCacheKey, ModMetadata>> {
    MOD_META_CACHE.get_or_init(|| Mutex::new(HashMap::new()))
}

/// Reads a JAR's bytes once and caches the extracted metadata. Any read error
/// yields `ModMetadata::default()`; the cache stores it so a broken JAR is not
/// re-read on every open.
async fn mod_metadata_cached(path: &Path, size: u64, mtime_ns: u128) -> ModMetadata {
    let key = ModMetaCacheKey {
        path: path.to_path_buf(),
        size,
        mtime_ns,
    };
    if let Some(cached) = mod_meta_cache()
        .lock()
        .ok()
        .and_then(|guard| guard.get(&key).cloned())
    {
        return cached;
    }
    let meta = match tokio::fs::read(path).await {
        Ok(bytes) => extract_mod_metadata(&bytes),
        Err(_) => ModMetadata::default(),
    };
    if let Ok(mut guard) = mod_meta_cache().lock() {
        guard.insert(key, meta.clone());
    }
    meta
}

fn non_empty(value: Option<String>) -> Option<String> {
    value.and_then(|s| {
        let t = s.trim().to_owned();
        if t.is_empty() { None } else { Some(t) }
    })
}

/// Filenames are file leaves inside the mods dir; reject anything that could
/// reach out of it or does not look like a mod archive copy.
pub(crate) fn validate_mod_filename(filename: &str) -> Result<(), String> {
    if filename.is_empty()
        || filename.contains('/')
        || filename.contains('\\')
        || filename.contains("..")
    {
        return Err("invalid mod filename".into());
    }
    if classify(filename).is_none() {
        return Err("mods live as .jar / .litemod files (optionally .disabled)".into());
    }
    Ok(())
}

pub(crate) async fn mods_dir(root: &Path, instance_id: &str) -> Result<PathBuf, String> {
    let dir = root.join(instance_id).join("minecraft").join("mods");
    tokio::fs::create_dir_all(&dir)
        .await
        .map_err(|e| e.to_string())?;
    Ok(dir)
}

async fn list_mods_in(dir: &Path) -> Result<Vec<ModEntry>, String> {
    let mut mods = Vec::new();
    let mut entries = tokio::fs::read_dir(dir).await.map_err(|e| e.to_string())?;
    while let Some(entry) = entries.next_entry().await.map_err(|e| e.to_string())? {
        let path = entry.path();
        if !path.is_file() {
            continue;
        }
        let file_name = entry.file_name().to_string_lossy().to_string();
        let Some((clean_name, is_enabled, _)) = classify(&file_name) else {
            continue;
        };
        let fs_meta = path.metadata().ok();
        let file_size = fs_meta.as_ref().map(|m| m.len()).unwrap_or_default();
        let mtime_ns = fs_meta
            .and_then(|m| m.modified().ok())
            .and_then(|t| t.duration_since(UNIX_EPOCH).ok())
            .map(|d| d.as_nanos())
            .unwrap_or(0);
        let meta = mod_metadata_cached(&path, file_size, mtime_ns).await;
        let sha1 = crate::malware_detector::sha1_file_cached(&path);
        let name = non_empty(meta.name).unwrap_or(clean_name);
        let version = non_empty(meta.version);
        let description = non_empty(meta.description);
        let mc_version = non_empty(meta.mc_version);
        mods.push(ModEntry {
            filename: file_name,
            name,
            version,
            description,
            mc_version,
            is_enabled,
            file_size,
            modified: (mtime_ns / 1_000_000_000) as u64,
            sha1,
        });
    }
    mods.sort_by(|a, b| {
        a.name
            .to_ascii_lowercase()
            .cmp(&b.name.to_ascii_lowercase())
    });
    Ok(mods)
}

/// Renames between `x.jar` and `x.jar.disabled` (and `x.litemod` /
/// `x.litemod.disabled`). Passing an already-target filename is a no-op; the
/// legacy `x.disabled` form upgrades to `x.jar`.
pub(crate) async fn toggle_mod_in(dir: &Path, filename: &str, enable: bool) -> Result<(), String> {
    validate_mod_filename(filename)?;
    let Some((base, _, kind)) = classify(filename) else {
        return Err(format!("not a mod file: {filename}"));
    };
    let suffix = match kind {
        ModArchiveKind::LiteMod => ".litemod",
        ModArchiveKind::Jar | ModArchiveKind::LegacyDisabled => ".jar",
    };
    let to = if enable {
        format!("{base}{suffix}")
    } else {
        format!("{base}{suffix}.disabled")
    };
    if filename == to {
        return Ok(());
    }
    let from = dir.join(filename);
    if !from.is_file() {
        return Err(format!("mod {filename} is not present"));
    }
    tokio::fs::rename(from, dir.join(to))
        .await
        .map_err(|e| e.to_string())
}

/// Renames a resourcepack or shaderpack archive between `x.zip` and
/// `x.zip.disabled`. Passing an already-matching filename is a no-op.
pub(crate) async fn toggle_pack_in(dir: &Path, filename: &str, enable: bool) -> Result<(), String> {
    if filename.is_empty()
        || filename.contains('/')
        || filename.contains('\\')
        || filename.contains("..")
        || filename.contains(':')
    {
        return Err("invalid pack filename".into());
    }
    let lower = filename.to_ascii_lowercase();
    let base = if let Some(stripped) = lower.strip_suffix(".zip.disabled") {
        let _ = stripped;
        &filename[..filename.len() - ".disabled".len()]
    } else if lower.ends_with(".zip") {
        filename
    } else {
        return Err(format!("not a pack archive: {filename}"));
    };
    let to = if enable {
        base.to_owned()
    } else {
        format!("{base}.disabled")
    };
    if filename == to {
        return Ok(());
    }
    let from = dir.join(filename);
    if !from.is_file() {
        return Err(format!("pack {filename} is not present"));
    }
    tokio::fs::rename(from, dir.join(to))
        .await
        .map_err(|e| e.to_string())
}

/// Lists the instance's mods (disabled twins included) with sizes.
#[tauri::command]
pub async fn list_instance_mods(
    app: AppHandle,
    instance_id: String,
) -> Result<Vec<ModEntry>, String> {
    validate_instance_id(&instance_id)?;
    let root = instances_root(&app).await?;
    list_mods_in(&mods_dir(&root, &instance_id).await?).await
}

/// Enables or disables a listed mod file (`.jar` / `.litemod`, keeping its
/// archive extension; the legacy `.disabled` form resumes as `.jar`).
#[tauri::command]
pub async fn toggle_mod(
    app: AppHandle,
    instance_id: String,
    filename: String,
    enable: bool,
) -> Result<(), String> {
    validate_instance_id(&instance_id)?;
    let root = instances_root(&app).await?;
    toggle_mod_in(&mods_dir(&root, &instance_id).await?, &filename, enable).await
}

/// Removes a listed mod file from the instance mods dir for good.
#[tauri::command]
pub async fn delete_mod(
    app: AppHandle,
    instance_id: String,
    filename: String,
) -> Result<(), String> {
    validate_instance_id(&instance_id)?;
    let root = instances_root(&app).await?;
    delete_mod_in(&mods_dir(&root, &instance_id).await?, &filename).await
}

async fn delete_mod_in(dir: &Path, filename: &str) -> Result<(), String> {
    validate_mod_filename(filename)?;
    let file = dir.join(filename);
    if !file.is_file() {
        return Err(format!("mod {filename} is not present"));
    }
    tokio::fs::remove_file(file)
        .await
        .map_err(|e| e.to_string())
}

/// Copies an external `.jar` / `.litemod` into the instance mods dir (enabled
/// on arrival).
#[tauri::command]
pub async fn import_mod(
    app: AppHandle,
    instance_id: String,
    jar_path: String,
) -> Result<(), String> {
    validate_instance_id(&instance_id)?;
    let src = PathBuf::from(&jar_path);
    if !src.is_file() {
        return Err(format!("file not found: {jar_path}"));
    }
    let Some(file_name) = src.file_name().map(|n| n.to_string_lossy().to_string()) else {
        return Err("invalid mod file name".into());
    };
    let lower_name = file_name.to_ascii_lowercase();
    if !lower_name.ends_with(".jar") && !lower_name.ends_with(".litemod") {
        return Err("mod files must be .jar or .litemod archives".into());
    }
    let dest = mods_dir(&instances_root(&app).await?, &instance_id)
        .await?
        .join(&file_name);
    if dest.exists() {
        return Err(format!("mod {file_name} already exists"));
    }
    if let Some(cas_root) = cas_root_if_enabled(&app).await? {
        // ingest into CAS first, then install the jar as a hardlink — the
        // source copy never duplicates into the mods dir.
        let ingest = twilight_cas::ingest_file(&cas_root, &src)
            .await
            .map_err(|e| e.to_string())?;
        let blob = twilight_cas::blob_path(&cas_root, &ingest.hash);
        if twilight_cas::link_or_copy(&blob, &dest).await.is_err() {
            tokio::fs::copy(&src, &dest)
                .await
                .map_err(|e| e.to_string())?;
        }
    } else {
        tokio::fs::copy(&src, &dest)
            .await
            .map_err(|e| e.to_string())?;
    }
    crate::cas::maybe_auto_deduplicate(app);
    Ok(())
}

/// Sub-directory of a pack kind (`resourcepack` | `shader`).
pub(crate) fn packs_dir_name(project_type: &str) -> Result<&'static str, String> {
    match project_type {
        "resourcepack" => Ok("resourcepacks"),
        "shader" => Ok("shaderpacks"),
        other => Err(format!("unsupported pack kind {other:?}")),
    }
}

/// Pack file names must stay plain single `.zip` components.
pub(crate) fn validate_pack_filename(filename: &str) -> Result<(), String> {
    if filename.is_empty()
        || filename.contains('/')
        || filename.contains('\\')
        || filename.contains("..")
        || filename.contains(':')
    {
        return Err("invalid pack filename".into());
    }
    if !filename.to_ascii_lowercase().ends_with(".zip") {
        return Err("packs live as .zip archives".into());
    }
    Ok(())
}

pub(crate) async fn packs_dir(
    root: &Path,
    instance_id: &str,
    project_type: &str,
) -> Result<PathBuf, String> {
    let dir = root
        .join(instance_id)
        .join("minecraft")
        .join(packs_dir_name(project_type)?);
    tokio::fs::create_dir_all(&dir)
        .await
        .map_err(|e| e.to_string())?;
    Ok(dir)
}

/// Lists the instance's pack archives (`resourcepacks` or `shaderpacks`),
/// newest-first. A missing directory is an empty list.
#[tauri::command]
pub async fn list_instance_packs(
    app: AppHandle,
    instance_id: String,
    project_type: String,
) -> Result<Vec<FileEntry>, String> {
    validate_instance_id(&instance_id)?;
    let root = instances_root(&app).await?;
    let dir = packs_dir(&root, &instance_id, &project_type).await?;
    list_dir_files_with_sha1(&dir, &["zip"]).await
}

/// Removes a listed pack archive from the instance for good.
#[tauri::command]
pub async fn delete_pack(
    app: AppHandle,
    instance_id: String,
    project_type: String,
    file_name: String,
) -> Result<(), String> {
    validate_instance_id(&instance_id)?;
    validate_pack_filename(&file_name)?;
    let root = instances_root(&app).await?;
    let file = packs_dir(&root, &instance_id, &project_type)
        .await?
        .join(&file_name);
    if !file.is_file() {
        return Err(format!("pack {file_name} is not present"));
    }
    tokio::fs::remove_file(file)
        .await
        .map_err(|e| e.to_string())
}

/// Result of importing one pack archive.
#[derive(Debug, Clone, PartialEq, Eq, Serialize)]
#[serde(rename_all = "camelCase")]
pub struct PackImportOutcome {
    /// True when the archive was copied into the instance.
    pub imported: bool,
    /// True when the archive contains `.ttf` (or `assets/*/font/` `.ttc`/`.otf`).
    pub contains_truetype_fonts: bool,
    /// Matching archive entry names, in central-directory order.
    pub font_entries: Vec<String>,
    /// True when the UI must ask the user before this pack is copied.
    pub requires_confirmation: bool,
}

impl PackImportOutcome {
    fn from_scan(imported: bool, scan: twilight_modrinth::ResourcePackFontScan) -> Self {
        Self {
            imported,
            contains_truetype_fonts: scan.contains_truetype_fonts,
            font_entries: scan.font_entries,
            requires_confirmation: false,
        }
    }

    fn needs_confirmation(scan: twilight_modrinth::ResourcePackFontScan) -> Self {
        Self {
            imported: false,
            contains_truetype_fonts: scan.contains_truetype_fonts,
            font_entries: scan.font_entries,
            requires_confirmation: true,
        }
    }
}

/// A font-bearing pack needs explicit confirmation only for resource packs on
/// `>= 1.20.5`, the versions that load fonts through the vulnerable FreeType
/// path. Shader packs never reach the font renderer.
fn pack_font_confirmation_required(
    instance_version: &str,
    project_type: &str,
    scan: &twilight_modrinth::ResourcePackFontScan,
) -> bool {
    scan.contains_truetype_fonts
        && project_type == "resourcepack"
        && twilight_launch::requires_resource_pack_font_confirmation(instance_version)
}

/// Copies an external pack archive into the packs dir after inspecting its ZIP
/// entries for FreeType fonts (`Minecraft2Shell`, CVE-2026-10701).
///
/// The first call with a font-bearing archive returns
/// `requires_confirmation: true` without copying. The UI then asks the user and
/// re-invokes with `confirm_fonts: true`; the archive is read and scanned again
/// immediately before writing, so the bytes that land in the instance are the
/// exact bytes that passed the check.
#[tauri::command]
pub async fn import_pack(
    app: AppHandle,
    instance_id: String,
    project_type: String,
    file_path: String,
    confirm_fonts: Option<bool>,
) -> Result<PackImportOutcome, String> {
    validate_instance_id(&instance_id)?;
    let src = PathBuf::from(&file_path);
    if !src.is_file() {
        return Err(format!("file not found: {file_path}"));
    }
    let Some(file_name) = src.file_name().map(|n| n.to_string_lossy().to_string()) else {
        return Err("invalid pack file name".into());
    };
    validate_pack_filename(&file_name)?;
    let root = instances_root(&app).await?;
    let meta = crate::instances::read_launch_meta(&root.join(&instance_id)).await?;
    let pack_dir = root
        .join(&instance_id)
        .join("minecraft")
        .join(packs_dir_name(&project_type)?);
    let dest = pack_dir.join(&file_name);
    if dest.exists() {
        return Err(format!("pack {file_name} already exists"));
    }

    // First read: tell the UI whether this archive needs confirmation. On the
    // confirmed retry this same read re-inspects the source immediately before
    // the copy, so a swapped file is scanned again rather than trusted.
    let bytes = tokio::fs::read(&src)
        .await
        .map_err(|e| format!("cannot read {file_name}: {e}"))?;
    let scan = twilight_modrinth::scan_resource_pack_fonts(&bytes)
        .map_err(|e| format!("cannot inspect {file_name}: {e}"))?;
    if pack_font_confirmation_required(&meta.version, &project_type, &scan)
        && !confirm_fonts.unwrap_or(false)
    {
        return Ok(PackImportOutcome::needs_confirmation(scan));
    }
    tokio::fs::create_dir_all(&pack_dir)
        .await
        .map_err(|e| e.to_string())?;
    // Write the exact buffer that was scanned, never re-open the source here.
    tokio::fs::write(&dest, &bytes)
        .await
        .map_err(|e| e.to_string())?;
    crate::cas::maybe_auto_deduplicate(app);
    Ok(PackImportOutcome::from_scan(true, scan))
}

#[cfg(test)]
mod tests {
    use super::*;
    use crate::instances::create_instance_in;

    fn temp_root() -> std::path::PathBuf {
        static NEXT_TEMP: std::sync::atomic::AtomicU64 = std::sync::atomic::AtomicU64::new(0);
        std::env::temp_dir().join(format!(
            "twi-mods-test-{}-{}-{}",
            std::process::id(),
            NEXT_TEMP.fetch_add(1, std::sync::atomic::Ordering::Relaxed),
            std::time::SystemTime::now()
                .duration_since(std::time::UNIX_EPOCH)
                .unwrap_or_default()
                .subsec_nanos()
        ))
    }

    #[tokio::test]
    async fn list_toggle_delete_round_trip() {
        let root = temp_root();
        std::fs::create_dir_all(&root).unwrap();
        let inst = create_instance_in(&root, "Modded", "1.21.4", None, None)
            .await
            .unwrap();
        let mods = mods_dir(&root, &inst.id).await.unwrap();
        tokio::fs::write(mods.join("sodium.jar"), b"x")
            .await
            .unwrap();
        tokio::fs::write(mods.join("lithium.jar.disabled"), b"yy")
            .await
            .unwrap();
        // legacy twin-flag form from earlier milestones reads as disabled
        tokio::fs::write(mods.join("optifine.disabled"), b"z")
            .await
            .unwrap();

        let listed = list_mods_in(&mods).await.unwrap();
        assert_eq!(listed.len(), 3, "alphabetical: {listed:?}");
        assert_eq!(listed[0].name, "lithium");
        assert!(!listed[0].is_enabled);
        assert_eq!(listed[0].filename, "lithium.jar.disabled");
        assert_eq!(listed[0].file_size, 2);
        assert_eq!(
            listed[0].sha1.as_deref(),
            Some(crate::modgrade::sha1_hex(b"yy").as_str())
        );
        assert_eq!(listed[1].name, "optifine");
        assert!(!listed[1].is_enabled);
        assert_eq!(listed[1].filename, "optifine.disabled");
        assert_eq!(listed[2].name, "sodium");
        assert!(listed[2].is_enabled);
        assert_eq!(listed[2].filename, "sodium.jar");
        assert_eq!(listed[2].file_size, 1);
        assert_eq!(
            listed[2].sha1.as_deref(),
            Some(crate::modgrade::sha1_hex(b"x").as_str())
        );

        // enable the disabled one: the twin-flag file flips to .jar
        toggle_mod_in(&mods, "lithium.jar.disabled", true)
            .await
            .unwrap();
        assert!(mods.join("lithium.jar").exists());
        assert!(!mods.join("lithium.jar.disabled").exists());

        // disabling an enabled one parks it under .jar.disabled
        toggle_mod_in(&mods, "sodium.jar", false).await.unwrap();
        assert!(mods.join("sodium.jar.disabled").exists());
        assert!(!mods.join("sodium.jar").exists());

        // toggling into the same state is a silent no-op
        toggle_mod_in(&mods, "sodium.jar.disabled", false)
            .await
            .unwrap();

        // the legacy form upgrades to the canonical pair when enabled
        toggle_mod_in(&mods, "optifine.disabled", true)
            .await
            .unwrap();
        assert!(mods.join("optifine.jar").exists());
        assert!(!mods.join("optifine.disabled").exists());

        // delete removes the file and then reports it gone
        delete_mod_in(&mods, "optifine.jar").await.unwrap();
        assert!(!mods.join("optifine.jar").exists());
        assert!(delete_mod_in(&mods, "optifine.jar").await.is_err());

        // traversal and shape guards
        assert!(toggle_mod_in(&mods, "../evil.jar", true).await.is_err());
        assert!(toggle_mod_in(&mods, "sub\\dir.jar", false).await.is_err());
        assert!(toggle_mod_in(&mods, "not-a-mod.txt", true).await.is_err());
        assert!(delete_mod_in(&mods, "..\\escape.jar").await.is_err());
    }

    #[tokio::test]
    async fn litemod_listing_and_toggle_preserve_litemod_extension() {
        let dir = temp_root();
        std::fs::create_dir_all(&dir).unwrap();
        std::fs::write(dir.join("optifine.litemod"), b"enabled").unwrap();
        std::fs::write(dir.join("old.litemod.disabled"), b"disabled").unwrap();

        let listed = list_mods_in(&dir).await.unwrap();
        assert_eq!(listed.len(), 2, "listed: {listed:?}");
        let old = listed
            .iter()
            .find(|m| m.filename == "old.litemod.disabled")
            .unwrap();
        assert!(!old.is_enabled);
        assert_eq!(old.name, "old");
        let optifine = listed
            .iter()
            .find(|m| m.filename == "optifine.litemod")
            .unwrap();
        assert!(optifine.is_enabled);
        assert_eq!(optifine.name, "optifine");

        // Disabling keeps `.litemod` as the archive extension.
        toggle_mod_in(&dir, "optifine.litemod", false)
            .await
            .unwrap();
        assert!(dir.join("optifine.litemod.disabled").exists());
        assert!(!dir.join("optifine.litemod").exists());
        assert!(!dir.join("optifine.jar.disabled").exists());

        // Re-enabling restores the original `.litemod` name.
        toggle_mod_in(&dir, "optifine.litemod.disabled", true)
            .await
            .unwrap();
        assert!(dir.join("optifine.litemod").exists());
        assert!(!dir.join("optifine.litemod.disabled").exists());
        assert!(!dir.join("optifine.jar").exists());

        // Disabled `.litemod.disabled` toggles into the enabled form.
        toggle_mod_in(&dir, "old.litemod.disabled", true)
            .await
            .unwrap();
        assert!(dir.join("old.litemod").exists());

        // Guards accept both modern mod extensions and legacy disabled names.
        assert!(validate_mod_filename("mod.jar").is_ok());
        assert!(validate_mod_filename("mod.jar.disabled").is_ok());
        assert!(validate_mod_filename("mod.litemod").is_ok());
        assert!(validate_mod_filename("mod.litemod.disabled").is_ok());
        assert!(validate_mod_filename("mod.disabled").is_ok());
        assert!(validate_mod_filename("mod.txt").is_err());
        assert!(validate_mod_filename("mod.litemod.txt").is_err());
    }

    #[tokio::test]
    async fn mod_entry_sha1_changes_when_file_contents_change() {
        let dir = temp_root();
        std::fs::create_dir_all(&dir).unwrap();
        std::fs::write(dir.join("sodium.jar"), b"one").unwrap();
        let first = list_mods_in(&dir).await.unwrap();
        let first_sha1 = first[0].sha1.clone().expect("sha1 hashed");
        assert_eq!(first_sha1.len(), 40);

        std::fs::write(dir.join("sodium.jar"), b"replaced-contents").unwrap();
        let second = list_mods_in(&dir).await.unwrap();
        let second_sha1 = second[0].sha1.clone().expect("sha1 rehashed");
        assert_ne!(first_sha1, second_sha1);
        assert_eq!(
            second_sha1,
            crate::malware_detector::sha1_file_cached(&dir.join("sodium.jar")).unwrap()
        );
    }

    fn font_scan() -> twilight_modrinth::ResourcePackFontScan {
        twilight_modrinth::ResourcePackFontScan {
            contains_truetype_fonts: true,
            font_entries: vec!["assets/minecraft/font/custom.ttf".to_owned()],
        }
    }

    #[test]
    fn font_confirmation_only_applies_to_modern_resource_packs() {
        assert!(pack_font_confirmation_required(
            "1.21.4",
            "resourcepack",
            &font_scan()
        ));
        assert!(!pack_font_confirmation_required(
            "1.20.4",
            "resourcepack",
            &font_scan()
        ));
        assert!(!pack_font_confirmation_required(
            "1.21.4",
            "shader",
            &font_scan()
        ));
        assert!(!pack_font_confirmation_required(
            "1.21.4",
            "resourcepack",
            &twilight_modrinth::ResourcePackFontScan::default()
        ));
    }

    #[test]
    fn pack_import_outcomes_surface_font_names_and_confirmation() {
        let blocked = PackImportOutcome::needs_confirmation(font_scan());
        assert!(!blocked.imported);
        assert!(blocked.requires_confirmation);
        assert!(blocked.contains_truetype_fonts);
        assert_eq!(blocked.font_entries, ["assets/minecraft/font/custom.ttf"]);

        let imported = PackImportOutcome::from_scan(true, font_scan());
        assert!(imported.imported);
        assert!(!imported.requires_confirmation);
    }
}
