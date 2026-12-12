//! Minecraft-specific CAS wrappers: instance scanning lives here so
//! `twilight-cas` itself stays game-agnostic.

use std::path::{Path, PathBuf};
use std::sync::atomic::{AtomicBool, Ordering};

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

/// Instances roots to scan for one configured directory.
///
/// A user can point `instances_dir` (or an adopted Prism store on a mounted
/// drive such as `/run/media/arch/<UUID>/prism`) at either the instances
/// root itself (`.../prism/instances`) or at the vendor store root above it
/// (`.../prism`, whose children include `instances/` and `libraries/`).
/// Scanning both — deduplicated — makes CAS discovery correct for either
/// shape: the store-root scan contributes nothing under `instances/mods`,
/// and the nested scan finds the real instance subtrees.
pub(crate) fn instance_scan_roots(instances_dir: &Path) -> Vec<PathBuf> {
    let mut roots = vec![instances_dir.to_path_buf()];
    let nested = instances_dir.join("instances");
    if nested.is_dir() && nested != instances_dir {
        roots.push(nested);
    }
    roots
}

/// Scans active instances' linked subtrees: mods, resource/shader packs,
/// launch libraries and client jars. Both the configured directory and its
/// `instances/` child (Prism store root) are scanned, deduplicated.
pub(crate) fn scan_active_dirs(instances_dir: &Path) -> Vec<PathBuf> {
    let mut dirs = Vec::new();
    for root in instance_scan_roots(instances_dir) {
        for instance in instance_dirs(&root) {
            for sub in CAS_SUBDIRS {
                let dir = instance.join(sub);
                if dir.is_dir() {
                    dirs.push(dir);
                }
            }
        }
    }
    dirs.sort();
    dirs.dedup();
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

static AUTO_DEDUP_RUNNING: AtomicBool = AtomicBool::new(false);

struct AutoDedupGuard;

impl Drop for AutoDedupGuard {
    fn drop(&mut self) {
        AUTO_DEDUP_RUNNING.store(false, Ordering::SeqCst);
    }
}

/// Core automatic deduplication helper: runs only when both `use_cas_links`
/// and `auto_deduplicate_cas` are true, and skips overlapping runs via an
/// atomic guard.
pub(crate) async fn run_auto_deduplicate_if_enabled(
    use_cas_links: bool,
    auto_deduplicate_cas: bool,
    instances_dir: &Path,
    cas_root: &Path,
) -> Result<Option<twilight_cas::DedupeReport>, String> {
    if !(use_cas_links && auto_deduplicate_cas) {
        return Ok(None);
    }
    if AUTO_DEDUP_RUNNING
        .compare_exchange(false, true, Ordering::SeqCst, Ordering::SeqCst)
        .is_err()
    {
        return Ok(None);
    }
    let _guard = AutoDedupGuard;
    deduplicate_instances(instances_dir, cas_root)
        .await
        .map(Some)
}

/// Non-blocking background trigger invoked after mod, pack, or modpack
/// installs/imports. Never blocks callers or fails installations.
pub(crate) fn maybe_auto_deduplicate(app: AppHandle) {
    tauri::async_runtime::spawn(async move {
        let Ok(settings_path) = crate::accounts::settings_path(&app).await else {
            return;
        };
        let settings = crate::accounts::load_settings(&settings_path).await;
        if !(settings.use_cas_links && settings.auto_deduplicate_cas) {
            return;
        }
        let Ok(instances_dir) = crate::instances::instances_root(&app).await else {
            return;
        };
        let Ok(shared_dir) = crate::storage::shared_root(&app).await else {
            return;
        };
        let cas_root = shared_dir.join("cas");
        match run_auto_deduplicate_if_enabled(
            settings.use_cas_links,
            settings.auto_deduplicate_cas,
            &instances_dir,
            &cas_root,
        )
        .await
        {
            Ok(Some(report)) => {
                crate::debug_protocol::trace(&app).record(
                    "cas",
                    "auto_deduplicate",
                    format!(
                        "deduplicated {} file(s) ({} reflinked, {} cross-filesystem symlink(s), {} fallback(s)), saved {} bytes{}",
                        report.deduplicated_files,
                        report.links_by_kind.reflinks,
                        report.cross_filesystem_links,
                        report.fallback_errors.len(),
                        report.bytes_reclaimed,
                        if report.fallback_errors.is_empty() {
                            String::new()
                        } else {
                            format!("; [CAS] fallbacks: {}", report.fallback_errors.join(" | "))
                        }
                    ),
                    None,
                );
            }
            Ok(None) => {}
            Err(err) => {
                crate::debug_protocol::trace(&app).record(
                    "cas",
                    "auto_deduplicate_error",
                    err,
                    None,
                );
            }
        }
    });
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

#[cfg(test)]
mod tests {
    use super::*;

    #[tokio::test]
    async fn auto_deduplicate_respects_flags_and_deduplicates_jars() {
        let base = std::env::temp_dir().join(format!("tw-auto-cas-{}", std::process::id()));
        let _ = tokio::fs::remove_dir_all(&base).await;
        let instances = base.join("instances");
        let cas = base.join("cas");
        let mod_a = instances.join("inst-a").join("mods");
        let mod_b = instances.join("inst-b").join("mods");
        tokio::fs::create_dir_all(&mod_a).await.unwrap();
        tokio::fs::create_dir_all(&mod_b).await.unwrap();

        let payload = vec![0x50u8; 8192];
        tokio::fs::write(mod_a.join("shared.jar"), &payload)
            .await
            .unwrap();
        tokio::fs::write(mod_b.join("shared.jar"), &payload)
            .await
            .unwrap();

        // Disabled auto-dedup or disabled CAS linking is a strict no-op.
        assert!(
            run_auto_deduplicate_if_enabled(false, true, &instances, &cas)
                .await
                .unwrap()
                .is_none()
        );
        assert!(
            run_auto_deduplicate_if_enabled(true, false, &instances, &cas)
                .await
                .unwrap()
                .is_none()
        );
        assert!(!cas.exists());

        // When both flags are enabled, duplicate jars are deduplicated into CAS.
        let report = run_auto_deduplicate_if_enabled(true, true, &instances, &cas)
            .await
            .unwrap()
            .expect("auto deduplication should run when enabled");
        assert!(report.deduplicated_files >= 1);
        assert!(report.bytes_reclaimed > 0);
        assert!(cas.exists());

        let _ = tokio::fs::remove_dir_all(&base).await;
    }

    #[tokio::test]
    async fn scan_active_dirs_discovers_prism_store_root_and_instances_root() {
        // Prism store on a mounted drive: <root>/instances/<inst>/mods, with
        // libraries/ beside instances/. Both <root> and <root>/instances
        // must be discovered, deduplicated, without double-counting.
        let base = std::env::temp_dir().join(format!("tw-cas-scan-{}", std::process::id()));
        let _ = tokio::fs::remove_dir_all(&base).await;
        let store = base.join("prism");
        let mods = store.join("instances/inst-a/mods");
        tokio::fs::create_dir_all(&mods).await.unwrap();
        tokio::fs::create_dir_all(store.join("libraries"))
            .await
            .unwrap();

        let from_store = scan_active_dirs(&store);
        assert_eq!(from_store, vec![mods.clone()]);

        let from_instances = scan_active_dirs(&store.join("instances"));
        assert_eq!(from_instances, vec![mods]);

        assert_eq!(
            instance_scan_roots(&store),
            vec![store.clone(), store.join("instances")]
        );
        let _ = tokio::fs::remove_dir_all(&base).await;
    }
}
