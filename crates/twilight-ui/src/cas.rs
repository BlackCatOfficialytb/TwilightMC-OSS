//! Minecraft-specific CAS wrappers: instance scanning lives here so
//! `twilight-cas` itself stays game-agnostic.

use std::path::{Path, PathBuf};

use tauri::AppHandle;

/// All instance dirs under the instances root.
fn instance_dirs(instances_dir: &Path) -> Vec<PathBuf> {
    std::fs::read_dir(instances_dir)
        .map(|entries| {
            entries
                .flatten()
                .map(|e| e.path())
                .filter(|p| p.is_dir())
                .collect::<Vec<_>>()
        })
        .unwrap_or_default()
}

/// Subtrees whose duplicate jars/zips are worth linking into the CAS.
const CAS_SUBDIRS: &[&str] = &[
    "mods",
    "resourcepacks",
    "shaderpacks",
    "libraries",
    "versions",
    "minecraft/mods",
    "minecraft/libraries",
];

/// Scans active instances' linked subtrees: mods, resource/shader packs,
/// launch libraries and client jars.
pub(crate) fn scan_active_dirs(instances_dir: &Path) -> Vec<PathBuf> {
    let mut dirs = Vec::new();
    for instance in instance_dirs(instances_dir) {
        for sub in CAS_SUBDIRS {
            let dir = instance.join(sub);
            if dir.is_dir() {
                dirs.push(dir);
            }
        }
    }
    dirs
}

/// Dedupes jars/zips across active instance dirs into the global CAS.
pub async fn deduplicate_instances(
    instances_dir: &Path,
    cas_root: &Path,
) -> Result<twilight_cas::DedupeReport, String> {
    let dirs = scan_active_dirs(instances_dir);
    twilight_cas::deduplicate_dirs(&dirs, cas_root, Some(&["jar", "zip"]))
        .await
        .map_err(|e| e.to_string())
}

/// Links duplicate launch artifacts (libraries / downloaded jars) into the
/// CAS before a game launch, when `use_cas_links` is enabled.
pub async fn link_launch_artifacts(
    instance_dir: &Path,
    shared_dir: &Path,
    cas_root: &Path,
) -> Result<twilight_cas::DedupeReport, String> {
    let mut dirs = Vec::new();
    for root in [instance_dir, shared_dir] {
        for sub in ["libraries", "versions", "minecraft/libraries"] {
            let dir = root.join(sub);
            if dir.is_dir() {
                dirs.push(dir);
            }
        }
    }
    twilight_cas::deduplicate_dirs(&dirs, cas_root, Some(&["jar"]))
        .await
        .map_err(|e| e.to_string())
}

/// Removes CAS blobs referenced by no active instance file.
pub async fn cas_garbage_collect(
    cas_root: &Path,
    instances_dir: &Path,
) -> Result<twilight_cas::GcReport, String> {
    let active = scan_active_dirs(instances_dir);
    twilight_cas::cas_garbage_collect_dirs(cas_root, &active)
        .await
        .map_err(|e| e.to_string())
}

/// Shared directories a user may opt into linking across instances.
const SHARED_LINK_DIRS: &[&str] = &["resourcepacks", "shaderpacks", "assets"];

/// Opt-in shared directory link. Replaces an existing local directory with a
/// junction/symlink to `<shared>/<folder>`; the shared target is never
/// deleted or traversed. Returns the realized link strategy as a string.
#[tauri::command]
pub async fn link_shared_folder(
    app: AppHandle,
    instance_id: String,
    folder: String,
) -> Result<String, String> {
    if !SHARED_LINK_DIRS.contains(&folder.as_str()) {
        return Err(format!("unsupported shared folder {folder:?}"));
    }
    crate::instances::validate_instance_id(&instance_id)?;
    let instances_dir = crate::instances::instances_root(&app).await?;
    let shared_dir = crate::storage::shared_root(&app).await?;
    let target = shared_dir.join(&folder);
    let link = instances_dir.join(&instance_id).join(&folder);
    tokio::fs::create_dir_all(&target)
        .await
        .map_err(|e| e.to_string())?;
    if twilight_cas::is_link(&link) || link.exists() {
        twilight_cas::unlink_or_remove_async(&link)
            .await
            .map_err(|e| e.to_string())?;
    }
    tokio::task::spawn_blocking({
        let target = target.clone();
        let link = link.clone();
        move || twilight_cas::create_directory_junction(&target, &link)
    })
    .await
    .map_err(|e| e.to_string())?
    .map_err(|e| e.to_string())?;
    let kind = if twilight_cas::is_link(&link) {
        if cfg!(windows) {
            twilight_cas::LinkKind::Junction
        } else {
            twilight_cas::LinkKind::Symlink
        }
    } else {
        twilight_cas::LinkKind::Copy
    };
    twilight_cas::record_link_kind(&shared_dir.join("cas"), kind);
    Ok(format!("{kind:?}"))
}

/// Removes an opt-in shared link without touching the shared target.
#[tauri::command]
pub async fn unlink_shared_folder(
    app: AppHandle,
    instance_id: String,
    folder: String,
) -> Result<(), String> {
    if !SHARED_LINK_DIRS.contains(&folder.as_str()) {
        return Err(format!("unsupported shared folder {folder:?}"));
    }
    crate::instances::validate_instance_id(&instance_id)?;
    let instances_dir = crate::instances::instances_root(&app).await?;
    let link = instances_dir.join(&instance_id).join(&folder);
    twilight_cas::unlink_or_remove_async(&link)
        .await
        .map_err(|e| e.to_string())
}
