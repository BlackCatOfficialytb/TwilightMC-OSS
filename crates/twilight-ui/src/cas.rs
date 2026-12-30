//! Minecraft-specific CAS wrappers: instance scanning lives here so
//! `twilight-cas` itself stays game-agnostic.

use std::path::{Path, PathBuf};
use std::sync::atomic::{AtomicBool, AtomicU64, Ordering};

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
    twilight_cas::deduplicate_dirs(&dirs, cas_root, Some(&["jar", "litemod", "zip"]))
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
        let task = crate::tasks::registry_from_app(&app).map(|registry| {
            registry.start(
                crate::tasks::NewTask::new(
                    "Auto Deduplicate CAS",
                    crate::tasks::TaskKind::CasDedupe,
                )
                .with_total_steps(1),
            )
        });
        match run_auto_deduplicate_if_enabled(
            settings.use_cas_links,
            settings.auto_deduplicate_cas,
            &instances_dir,
            &cas_root,
        )
        .await
        {
            Ok(Some(report)) => {
                if let Some(task) = &task {
                    task.complete();
                }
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
            Ok(None) => {
                if let Some(task) = &task {
                    task.complete();
                }
            }
            Err(err) => {
                if let Some(task) = &task {
                    task.fail(err.clone());
                }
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

/// Removes CAS blobs referenced by no active instance file. Refuses when the
/// configured instances directory is missing/unmounted or the scan finds no
/// active subtrees while blobs exist (see `twilight_cas::UnsafeGc`) — an
/// absent instances root must never read as "delete every blob".
pub async fn cas_garbage_collect(
    cas_root: &Path,
    instances_dir: &Path,
) -> Result<twilight_cas::GcReport, String> {
    if !instances_dir.is_dir() {
        return Err(format!(
            "refusing CAS garbage collection: instances directory {} is missing or unmounted",
            instances_dir.display()
        ));
    }
    let active = scan_active_dirs(instances_dir);
    twilight_cas::cas_garbage_collect_dirs(cas_root, &active)
        .await
        .map_err(|e| e.to_string())
}

/// Result of copying linked/symlinked mods into independent real files.
#[derive(Debug, Clone, Default, PartialEq, Eq, serde::Serialize)]
#[serde(rename_all = "camelCase")]
pub struct MaterializeModsReport {
    /// Linked mod entries replaced with independent regular-file copies.
    pub copied: usize,
    /// Mod entries that were already ordinary single-link files.
    pub already_regular: usize,
    /// Entries that could not be materialized (e.g. dangling symlinks).
    pub failed: usize,
    /// Total payload bytes written into the new regular files.
    pub bytes_copied: u64,
}

static MOD_COPY_COUNTER: AtomicU64 = AtomicU64::new(0);

fn directory_link_error(path: &Path) -> String {
    format!(
        "mods folder {} is a symbolic link or junction; unlink it (remove only the link, leaving its target intact) before copying mods as real files",
        path.display()
    )
}

fn read_dir_paths(dir: &Path) -> std::io::Result<Vec<PathBuf>> {
    std::fs::read_dir(dir)?
        .map(|entry| entry.map(|entry| entry.path()))
        .collect()
}

#[cfg(unix)]
fn is_hardlinked(meta: &std::fs::Metadata) -> bool {
    use std::os::unix::fs::MetadataExt;
    meta.nlink() > 1
}

#[cfg(not(unix))]
fn is_hardlinked(_meta: &std::fs::Metadata) -> bool {
    false
}

/// Replaces one linked mod entry with an independent copy staged in the same
/// directory as `.<filename>.copy-<pid>-<seq>`. The shared CAS blob behind a
/// symlink or hardlink is never modified; only this mod's directory entry is
/// swapped after the staged copy exists and its byte length matches.
fn materialize_mod_file(path: &Path, expected_len: u64) -> Result<u64, String> {
    let parent = path
        .parent()
        .ok_or_else(|| format!("mod path {} has no parent", path.display()))?;
    let file_name = path
        .file_name()
        .and_then(|name| name.to_str())
        .ok_or_else(|| format!("invalid mod filename {}", path.display()))?;

    // Reserve a fresh staging name in the same directory (never follow an
    // existing link there).
    let (staging, dst) = loop {
        let seq = MOD_COPY_COUNTER.fetch_add(1, Ordering::Relaxed);
        let candidate = parent.join(format!(".{file_name}.copy-{}-{seq}", std::process::id()));
        match std::fs::OpenOptions::new()
            .write(true)
            .create_new(true)
            .open(&candidate)
        {
            Ok(file) => break (candidate, file),
            Err(e) if e.kind() == std::io::ErrorKind::AlreadyExists => continue,
            Err(e) => {
                return Err(format!("create staging copy {}: {e}", candidate.display()));
            }
        }
    };

    let result = copy_into_staging(path, &staging, dst, expected_len);
    if result.is_err() {
        let _ = std::fs::remove_file(&staging);
    }
    result
}

fn copy_into_staging(
    source: &Path,
    staging: &Path,
    mut dst: std::fs::File,
    expected_len: u64,
) -> Result<u64, String> {
    let mut src =
        std::fs::File::open(source).map_err(|e| format!("open {}: {e}", source.display()))?;
    let copied =
        std::io::copy(&mut src, &mut dst).map_err(|e| format!("copy {}: {e}", source.display()))?;
    drop(dst);

    let staged_meta = std::fs::symlink_metadata(staging)
        .map_err(|e| format!("inspect staged copy {}: {e}", staging.display()))?;
    if !staged_meta.file_type().is_file() || staged_meta.file_type().is_symlink() {
        return Err(format!(
            "staged copy {} is not a regular file",
            staging.display()
        ));
    }
    if copied != expected_len || staged_meta.len() != expected_len {
        return Err(format!(
            "staged copy {} length mismatch: copied {copied} bytes, staged {} bytes, expected {expected_len}",
            staging.display(),
            staged_meta.len()
        ));
    }

    replace_mod_file(staging, source)?;
    Ok(copied)
}

fn replace_mod_file(staging: &Path, dest: &Path) -> Result<(), String> {
    match std::fs::rename(staging, dest) {
        Ok(()) => Ok(()),
        Err(first) => {
            #[cfg(windows)]
            {
                // Renaming over an existing path can fail on Windows. Unlink
                // only the consumer entry (symlink/hardlink leaf) and retry:
                // the shared CAS blob behind it stays untouched.
                twilight_cas::unlink_or_remove(dest)
                    .map_err(|e| format!("replace {}: {e} (rename: {first})", dest.display()))?;
                std::fs::rename(staging, dest)
                    .map_err(|e| format!("replace {}: {e}", dest.display()))
            }
            #[cfg(not(windows))]
            {
                Err(format!("replace {}: {first}", dest.display()))
            }
        }
    }
}

/// Copies linked/symlinked mods under `<game_dir>/mods` (and immediate
/// versioned subfolders such as `mods/1.12.2/`) into independent real files.
pub(crate) fn materialize_mods_in(game_dir: &Path) -> Result<MaterializeModsReport, String> {
    materialize_mods_dir(&game_dir.join("mods"))
}

pub(crate) fn materialize_mods_dir(mods_dir: &Path) -> Result<MaterializeModsReport, String> {
    let root_meta = match std::fs::symlink_metadata(mods_dir) {
        Ok(meta) => meta,
        Err(e) if e.kind() == std::io::ErrorKind::NotFound => {
            return Ok(MaterializeModsReport::default());
        }
        Err(e) => return Err(format!("cannot inspect {}: {e}", mods_dir.display())),
    };
    if twilight_cas::is_link(mods_dir) {
        return Err(directory_link_error(mods_dir));
    }
    if !root_meta.is_dir() {
        return Err(format!("{} is not a directory", mods_dir.display()));
    }

    // Scan the mods root plus its immediate versioned subfolders
    // (`mods/<mc_version>/`), never descending through directory links.
    let mut dirs = vec![mods_dir.to_path_buf()];
    let mut top_entries =
        read_dir_paths(mods_dir).map_err(|e| format!("cannot read {}: {e}", mods_dir.display()))?;
    top_entries.sort();
    for path in top_entries {
        let Ok(meta) = std::fs::symlink_metadata(&path) else {
            continue;
        };
        if meta.is_dir() {
            dirs.push(path);
            continue;
        }
        if twilight_cas::is_link(&path)
            && std::fs::metadata(&path).is_ok_and(|target| target.is_dir())
        {
            return Err(directory_link_error(&path));
        }
    }

    let mut report = MaterializeModsReport::default();
    for dir in dirs {
        let mut entries = match read_dir_paths(&dir) {
            Ok(entries) => entries,
            Err(e) if e.kind() == std::io::ErrorKind::NotFound => continue,
            Err(e) => return Err(format!("cannot read {}: {e}", dir.display())),
        };
        entries.sort();
        for path in entries {
            let Some(name) = path.file_name().and_then(|name| name.to_str()) else {
                continue;
            };
            if !crate::mods::is_mod_file_name(name) {
                continue;
            }
            let Ok(link_meta) = std::fs::symlink_metadata(&path) else {
                continue;
            };
            if link_meta.is_dir() {
                continue;
            }
            let is_link = twilight_cas::is_link(&path);
            if is_link {
                let Ok(target_meta) = std::fs::metadata(&path) else {
                    // Dangling link: count the failure and leave the link in
                    // place for the user to repair.
                    report.failed += 1;
                    continue;
                };
                if !target_meta.is_file() {
                    report.failed += 1;
                    continue;
                }
                match materialize_mod_file(&path, target_meta.len()) {
                    Ok(bytes) => {
                        report.copied += 1;
                        report.bytes_copied = report.bytes_copied.saturating_add(bytes);
                    }
                    Err(_) => report.failed += 1,
                }
                continue;
            }
            if !link_meta.is_file() {
                continue;
            }
            if is_hardlinked(&link_meta) {
                match materialize_mod_file(&path, link_meta.len()) {
                    Ok(bytes) => {
                        report.copied += 1;
                        report.bytes_copied = report.bytes_copied.saturating_add(bytes);
                    }
                    Err(_) => report.failed += 1,
                }
            } else {
                report.already_regular += 1;
            }
        }
    }
    Ok(report)
}

/// Copies linked/symlinked mods in an instance into independent real files
/// while leaving shared CAS blobs untouched.
#[tauri::command]
pub async fn materialize_instance_mods(
    app: AppHandle,
    instance_id: String,
) -> Result<MaterializeModsReport, String> {
    crate::instances::validate_leaf_id(&instance_id, "instance")?;
    let root = crate::instances::instances_root(&app).await?;
    let instance_dir = root.join(&instance_id);
    let meta = std::fs::symlink_metadata(&instance_dir)
        .map_err(|_| format!("unknown instance {instance_id}"))?;
    if !meta.is_dir() {
        return Err(format!("unknown instance {instance_id}"));
    }
    crate::instances::assert_strictly_under_root(&root, &instance_dir)?;
    let game_path =
        crate::instances::instance_game_path(app.clone(), instance_id.clone(), String::new(), None)
            .await?;
    let game_dir = PathBuf::from(game_path);
    crate::instances::assert_strictly_under_root(&root, &game_dir)?;
    tokio::task::spawn_blocking(move || materialize_mods_in(&game_dir))
        .await
        .map_err(|e| e.to_string())?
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
    let instance_dir = instances_dir.join(&instance_id);
    if !instance_dir.is_dir() {
        return Err(format!("unknown instance {instance_id}"));
    }
    let target = shared_dir.join(&folder);
    let link = instance_dir.join(&folder);
    tokio::fs::create_dir_all(&target)
        .await
        .map_err(|e| e.to_string())?;
    tokio::task::spawn_blocking({
        let target = target.clone();
        let link = link.clone();
        move || link_shared_folder_at(&target, &link)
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

/// Creates the shared-folder junction at a temp sibling name first and only
/// swaps it into place after creation succeeds. An existing link is replaced
/// leaf-only; an existing *real* directory is refused unless empty (never
/// recursively deleted), as is any existing regular file.
fn link_shared_folder_at(target: &Path, link: &Path) -> Result<(), String> {
    let tmp_link = link.with_extension(format!("tw-link-tmp-{}", std::process::id()));
    let _ = twilight_cas::unlink_or_remove(&tmp_link);
    twilight_cas::create_directory_junction(target, &tmp_link).map_err(|e| e.to_string())?;
    // Junction/symlink at the temp name exists: now it is safe to touch the
    // destination — check what is actually there before removing anything.
    match std::fs::symlink_metadata(link) {
        Ok(_) if twilight_cas::is_link(link) => {
            // Replace the old link leaf-only (its target is never traversed).
            twilight_cas::unlink_or_remove(link).map_err(|e| e.to_string())?;
        }
        Ok(meta) if meta.is_dir() => {
            // Real directory: replace only when completely empty.
            let mut entries = std::fs::read_dir(link).map_err(|e| e.to_string())?;
            if entries.next().is_some() {
                let _ = twilight_cas::unlink_or_remove(&tmp_link);
                return Err(format!(
                    "{} is a real folder with contents; refusing to delete it",
                    link.display()
                ));
            }
            std::fs::remove_dir(link).map_err(|e| e.to_string())?;
        }
        Ok(_) => {
            let _ = twilight_cas::unlink_or_remove(&tmp_link);
            return Err(format!(
                "{} exists and is not a linkable folder; refusing to replace it",
                link.display()
            ));
        }
        Err(_) => {}
    }
    std::fs::rename(&tmp_link, link).map_err(|e| {
        let _ = twilight_cas::unlink_or_remove(&tmp_link);
        e.to_string()
    })
}

/// Removes the opt-in shared link at `link` without touching the shared
/// target. Refuses anything that is not a link — a normal local directory
/// must never be recursively deleted here.
fn unlink_shared_folder_at(link: &Path) -> Result<(), String> {
    match std::fs::symlink_metadata(link) {
        Err(_) => return Err(format!("no shared folder link at {}", link.display())),
        Ok(_) if twilight_cas::is_link(link) => {}
        Ok(_) => {
            return Err(format!(
                "{} is a real folder, not a shared link; refusing to delete it",
                link.display()
            ));
        }
    }
    twilight_cas::unlink_or_remove(link).map_err(|e| e.to_string())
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
    unlink_shared_folder_at(&link)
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

    #[test]
    fn unlink_shared_folder_refuses_non_link_dir() {
        let base = std::env::temp_dir().join(format!("tw-unlink-link-{}", std::process::id()));
        let _ = std::fs::remove_dir_all(&base);
        let real = base.join("resourcepacks");
        std::fs::create_dir_all(&real).unwrap();
        std::fs::write(real.join("keep.txt"), b"precious").unwrap();

        // A normal local directory must never be recursively deleted here.
        assert!(unlink_shared_folder_at(&real).is_err());
        assert_eq!(
            std::fs::read(real.join("keep.txt")).unwrap(),
            b"precious",
            "contents must survive a refused unlink"
        );

        // Linking over a non-empty real directory is likewise refused.
        let target = base.join("shared");
        std::fs::create_dir_all(&target).unwrap();
        assert!(link_shared_folder_at(&target, &real).is_err());
        assert_eq!(std::fs::read(real.join("keep.txt")).unwrap(), b"precious");

        let _ = std::fs::remove_dir_all(&base);
    }

    #[test]
    fn link_and_unlink_shared_folder_round_trip() {
        let base = std::env::temp_dir().join(format!("tw-link-shared-{}", std::process::id()));
        let _ = std::fs::remove_dir_all(&base);
        let shared = base.join("shared");
        std::fs::create_dir_all(&shared).unwrap();
        std::fs::write(shared.join("pack.zip"), b"shared-pack").unwrap();
        let instance = base.join("inst");
        std::fs::create_dir_all(&instance).unwrap();
        let link = instance.join("resourcepacks");

        link_shared_folder_at(&shared, &link).unwrap();
        assert!(twilight_cas::is_link(&link), "expected a junction/symlink");
        assert_eq!(
            std::fs::read(link.join("pack.zip")).unwrap(),
            b"shared-pack"
        );

        unlink_shared_folder_at(&link).unwrap();
        assert!(std::fs::symlink_metadata(&link).is_err());
        // The shared target and its contents survive the unlink.
        assert_eq!(
            std::fs::read(shared.join("pack.zip")).unwrap(),
            b"shared-pack"
        );
        let _ = std::fs::remove_dir_all(&base);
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

    fn temp_base(tag: &str) -> PathBuf {
        let base = std::env::temp_dir().join(format!(
            "tw-materialize-{tag}-{}-{}",
            std::process::id(),
            std::time::SystemTime::now()
                .duration_since(std::time::UNIX_EPOCH)
                .unwrap_or_default()
                .as_nanos()
        ));
        let _ = twilight_cas::unlink_or_remove(&base);
        std::fs::create_dir_all(&base).unwrap();
        base
    }

    #[cfg(unix)]
    fn file_symlink(target: &Path, link: &Path) -> std::io::Result<()> {
        std::os::unix::fs::symlink(target, link)
    }

    #[cfg(windows)]
    fn file_symlink(target: &Path, link: &Path) -> std::io::Result<()> {
        std::os::windows::fs::symlink_file(target, link)
    }

    #[cfg(unix)]
    fn dir_symlink(target: &Path, link: &Path) -> std::io::Result<()> {
        std::os::unix::fs::symlink(target, link)
    }

    #[cfg(windows)]
    fn dir_symlink(target: &Path, link: &Path) -> std::io::Result<()> {
        std::os::windows::fs::symlink_dir(target, link)
    }

    fn write_cas_blob(cas: &Path, hash: &str, payload: &[u8]) -> PathBuf {
        let blob = twilight_cas::blob_path(cas, hash);
        std::fs::create_dir_all(blob.parent().unwrap()).unwrap();
        std::fs::write(&blob, payload).unwrap();
        blob
    }

    #[test]
    fn materialize_symlinked_litemod_becomes_real_file_and_keeps_cas_blob() {
        let base = temp_base("symlink");
        let cas = base.join("cas");
        let payload = b"litemod payload stored in the shared CAS";
        let hash = "ab1234567890abcdef1234567890abcdef123456";
        let blob = write_cas_blob(&cas, hash, payload);
        let game = base.join("instance/minecraft");
        let mods = game.join("mods");
        std::fs::create_dir_all(&mods).unwrap();
        let link = mods.join("test.litemod");
        file_symlink(&blob, &link).unwrap();

        let report = materialize_mods_in(&game).unwrap();
        assert_eq!(
            report,
            MaterializeModsReport {
                copied: 1,
                already_regular: 0,
                failed: 0,
                bytes_copied: payload.len() as u64,
            }
        );

        let meta = std::fs::symlink_metadata(&link).unwrap();
        assert!(meta.file_type().is_file(), "mod must now be a regular file");
        assert!(!meta.file_type().is_symlink());
        assert_eq!(std::fs::read(&link).unwrap(), payload);
        assert!(blob.is_file(), "shared CAS blob must survive untouched");
        assert_eq!(std::fs::read(&blob).unwrap(), payload);
        let _ = twilight_cas::unlink_or_remove(&base);
    }

    #[cfg(unix)]
    #[test]
    fn materialize_hardlinked_mod_breaks_link_and_keeps_cas_blob() {
        use std::os::unix::fs::MetadataExt;

        let base = temp_base("hardlink");
        let cas = base.join("cas");
        let payload = b"hardlinked mod payload stored in the shared CAS";
        let hash = "abcdefabcdefabcdefabcdefabcdefabcdefabcd";
        let blob = write_cas_blob(&cas, hash, payload);
        let game = base.join("instance/minecraft");
        let mods = game.join("mods");
        std::fs::create_dir_all(&mods).unwrap();
        let mod_file = mods.join("hardlinked.litemod");
        std::fs::hard_link(&blob, &mod_file).unwrap();
        assert_eq!(std::fs::metadata(&mod_file).unwrap().nlink(), 2);
        assert_eq!(std::fs::metadata(&blob).unwrap().nlink(), 2);

        let report = materialize_mods_in(&game).unwrap();
        assert_eq!(
            report,
            MaterializeModsReport {
                copied: 1,
                already_regular: 0,
                failed: 0,
                bytes_copied: payload.len() as u64,
            }
        );
        assert_eq!(
            std::fs::metadata(&mod_file).unwrap().nlink(),
            1,
            "mod must no longer share an inode with the CAS blob"
        );
        assert_eq!(std::fs::metadata(&blob).unwrap().nlink(), 1);
        assert_eq!(std::fs::read(&mod_file).unwrap(), payload);
        assert_eq!(std::fs::read(&blob).unwrap(), payload);
        // Writing to the real mod copy must not alter the blob.
        std::fs::write(&mod_file, b"changed").unwrap();
        assert_eq!(std::fs::read(&blob).unwrap(), payload);
        let _ = twilight_cas::unlink_or_remove(&base);
    }

    #[test]
    fn materialize_counts_and_skips_regular_mod_file() {
        let base = temp_base("regular");
        let game = base.join("instance/minecraft");
        let mods = game.join("mods");
        std::fs::create_dir_all(&mods).unwrap();
        let regular = mods.join("regular.jar");
        std::fs::write(&regular, b"already a real file").unwrap();

        let report = materialize_mods_in(&game).unwrap();
        assert_eq!(
            report,
            MaterializeModsReport {
                copied: 0,
                already_regular: 1,
                failed: 0,
                bytes_copied: 0,
            }
        );
        assert_eq!(std::fs::read(&regular).unwrap(), b"already a real file");
        let _ = twilight_cas::unlink_or_remove(&base);
    }

    #[test]
    fn materialize_dangling_mod_link_fails_without_deleting_link() {
        let base = temp_base("dangling");
        let game = base.join("instance/minecraft");
        let mods = game.join("mods");
        std::fs::create_dir_all(&mods).unwrap();
        let link = mods.join("dangling.litemod");
        file_symlink(&base.join("missing-cas-blob"), &link).unwrap();
        assert!(std::fs::symlink_metadata(&link).is_ok());

        let report = materialize_mods_in(&game).unwrap();
        assert_eq!(
            report,
            MaterializeModsReport {
                copied: 0,
                already_regular: 0,
                failed: 1,
                bytes_copied: 0,
            }
        );
        let meta = std::fs::symlink_metadata(&link)
            .expect("dangling link must be left in place for the user to repair");
        assert!(meta.file_type().is_symlink());
        assert!(!link.exists());
        let names: Vec<String> = std::fs::read_dir(&mods)
            .unwrap()
            .flatten()
            .map(|entry| entry.file_name().to_string_lossy().into_owned())
            .collect();
        assert_eq!(names, vec!["dangling.litemod"], "no staging leftovers");
        let _ = twilight_cas::unlink_or_remove(&base);
    }

    #[test]
    fn materialize_nested_versioned_mod_symlink() {
        let base = temp_base("nested");
        let cas = base.join("cas");
        let payload = b"versioned LiteLoader mod";
        let hash = "ffffffffffffffffffffffffffffffffffffffff";
        let blob = write_cas_blob(&cas, hash, payload);
        let game = base.join("instance/minecraft");
        let versioned = game.join("mods/1.12.2");
        std::fs::create_dir_all(&versioned).unwrap();
        let link = versioned.join("versioned.litemod");
        file_symlink(&blob, &link).unwrap();

        let report = materialize_mods_in(&game).unwrap();
        assert_eq!(report.copied, 1);
        assert_eq!(report.already_regular, 0);
        assert_eq!(report.failed, 0);
        assert_eq!(report.bytes_copied, payload.len() as u64);
        let meta = std::fs::symlink_metadata(&link).unwrap();
        assert!(meta.file_type().is_file());
        assert!(!meta.file_type().is_symlink());
        assert_eq!(std::fs::read(&link).unwrap(), payload);
        assert_eq!(std::fs::read(&blob).unwrap(), payload);
        let _ = twilight_cas::unlink_or_remove(&base);
    }

    #[test]
    fn materialize_refuses_linked_mods_directory_with_unlink_hint() {
        let base = temp_base("mods-dir-link");
        let shared = base.join("shared-mods");
        std::fs::create_dir_all(&shared).unwrap();
        std::fs::write(shared.join("keep.litemod"), b"keep").unwrap();
        let game = base.join("instance/minecraft");
        std::fs::create_dir_all(&game).unwrap();
        let mods = game.join("mods");
        dir_symlink(&shared, &mods).unwrap();

        let err = materialize_mods_in(&game).unwrap_err();
        assert!(
            err.to_ascii_lowercase().contains("unlink"),
            "error must tell the user to unlink the mods link: {err}"
        );
        assert!(twilight_cas::is_link(&mods), "refused link stays in place");
        assert_eq!(std::fs::read(shared.join("keep.litemod")).unwrap(), b"keep");
        let _ = twilight_cas::unlink_or_remove(&base);
    }
}
