// IPC bridge to the `.twpack` (7z) instance format. Export writes a v2 pack:
// an uncompressed root `metadata.json`, Packwiz-style root content indexes
// (`modrinth-*.json(.zst)` / `curseforge-*.json(.zst)`) and unmatched payload
// under `overrides/minecraft/`. Import dispatches by `format_version` so
// legacy v1 packs (`twilight-pack.json`, `minecraft/...`) keep working.

use std::path::{Path, PathBuf};

use serde::Serialize;
use tauri::AppHandle;
use twilight_pack::{
    ContentServiceConfig, PackManifest, PackwizSafetyCandidate, PackwizSafetyGate,
    TwpackArchiveManifest, TwpackCompressionOptions, TwpackFormat, build_content_indexes,
    build_v2_manifest, detect_twpack_format, export_twpack_v2, import_twpack,
    import_twpack_v2_with_safety, read_twpack_manifest,
};

use crate::instance::resolved_instances_root;
use crate::instances::{self, InstanceMeta, instances_root, slugify, write_meta};
use crate::modpack::CurseMissingMod;

/// Pack facts shown by the `.twpack` import modal.
#[derive(Debug, Clone, Serialize)]
pub struct TwpackInfo {
    /// Pack name recorded in the manifest.
    pub name: String,
    /// Target Minecraft version.
    pub game_version: String,
    pub loader: Option<String>,
    pub loader_version: Option<String>,
    /// Payload entry count (files + directories).
    pub file_count: usize,
}

/// Ensures the destination carries a `.twpack` suffix.
fn normalize_dest(dest: PathBuf) -> PathBuf {
    let is_twpack = dest
        .extension()
        .and_then(|e| e.to_str())
        .is_some_and(|e| e.eq_ignore_ascii_case("twpack"));
    if is_twpack {
        dest
    } else {
        dest.with_extension("twpack")
    }
}

/// Effective Modrinth/CurseForge settings for `.twpack` v2 index lookups.
pub(crate) async fn content_service_config(app: &AppHandle) -> ContentServiceConfig {
    let mut config = ContentServiceConfig::default();
    if let Ok(path) = crate::accounts::settings_path(app).await {
        let settings = crate::accounts::load_settings(&path).await;
        config.modrinth_token = settings.modrinth_token.clone();
        config.curseforge_enabled = settings.curseforge_enabled;
        let key = crate::modpack::effective_curseforge_key(
            settings.curseforge_api_key.as_deref().unwrap_or_default(),
            settings.curseforge_enabled,
        );
        config.curseforge_api_key = (!key.is_empty()).then(|| key.to_owned());
    }
    config
}

/// Exports an instance into a user-chosen `.twpack` path.
#[tauri::command]
pub async fn export_instance_twpack(
    app: AppHandle,
    instance_id: String,
    dest_path: String,
) -> Result<String, String> {
    instances::validate_instance_id(&instance_id)?;
    let root = instances_root(&app).await?;
    let dir = root.join(&instance_id);
    if !dir.is_dir() {
        return Err(format!("unknown instance {instance_id}"));
    }
    let dest = normalize_dest(PathBuf::from(dest_path.trim()));
    if dest.as_os_str().is_empty() {
        return Err("destination path is required".into());
    }
    // packing into the instance's own tree would include the growing archive
    if dest.starts_with(&dir) {
        return Err("destination must be outside the instance directory".into());
    }
    if let Some(parent) = dest.parent()
        && !parent.is_dir()
    {
        return Err(format!(
            "destination directory missing: {}",
            parent.display()
        ));
    }

    // the manifest carries the instance identity the grid already knows
    let meta = instances::read_meta(&dir).await.unwrap_or(InstanceMeta {
        version: instance_id.clone(),
        name: instance_id.clone(),
        ..InstanceMeta::default()
    });
    let mut manifest = PackManifest::new(
        if meta.name.trim().is_empty() {
            instance_id.clone()
        } else {
            meta.name.clone()
        },
        meta.version.clone(),
    );
    manifest.loader = meta.loader.clone();
    manifest.loader_version = meta.loader_version.clone();
    manifest.compatible_java_majors = meta.compatible_java_majors.clone().unwrap_or_default();

    let emitter = crate::downloads::ProgressEmitter::new(
        &app,
        format!("twpack-export-{instance_id}"),
        "Twilight pack export",
    );
    emitter.emit(0, 1, 0, None, true);
    let config = content_service_config(&app).await;
    let client = twilight_downloader::http_client();
    let build = build_content_indexes(&dir, &config, &client)
        .await
        .map_err(|e| e.to_string())?;
    let options = TwpackCompressionOptions::default();
    let v2_manifest = build_v2_manifest(&manifest, &options);
    let dest_out = dest.clone();
    let index_manifests = build.manifests;
    let excluded_payload = build.excluded_payload;
    let options_for_export = options.clone();
    tokio::task::spawn_blocking(move || {
        export_twpack_v2(
            &dir,
            &dest_out,
            v2_manifest,
            &index_manifests,
            &excluded_payload,
            &options_for_export,
        )
    })
    .await
    .map_err(|e| e.to_string())?
    .map_err(|e| e.to_string())?;
    emitter.emit_complete(1, 1, 1, Some(1));
    Ok(dest.display().to_string())
}

/// Reads only the pack manifest for the import modal (and the universal
/// importer's format preview).
pub(crate) async fn inspect_twpack_core(path: &str) -> Result<TwpackInfo, String> {
    let archive = path.trim().to_owned();
    if archive.is_empty() {
        return Err("pack path is required".into());
    }
    let manifest = tokio::task::spawn_blocking(move || read_twpack_manifest(Path::new(&archive)))
        .await
        .map_err(|e| e.to_string())?
        .map_err(|e| e.to_string())?;
    Ok(match manifest {
        TwpackArchiveManifest::V1(m) => TwpackInfo {
            name: m.name,
            game_version: m.minecraft_version,
            loader: m.loader,
            loader_version: m.loader_version,
            file_count: m.files.len(),
        },
        TwpackArchiveManifest::V2(m) => TwpackInfo {
            name: m.name,
            game_version: m.mc_version,
            loader: (!m.loader.trim().is_empty()).then_some(m.loader),
            loader_version: (!m.loader_version.trim().is_empty()).then_some(m.loader_version),
            file_count: m.indexes.len(),
        },
    })
}

#[tauri::command]
pub async fn inspect_twpack(path: String) -> Result<TwpackInfo, String> {
    inspect_twpack_core(&path).await
}

/// Installs a `.twpack` into the resolved instances library as a new managed
/// instance. Returns its id plus blocked CurseForge files (v2 only).
pub(crate) async fn install_twpack_core(
    app: AppHandle,
    path: String,
    instance_name: String,
) -> Result<(String, Vec<CurseMissingMod>), String> {
    let archive = path.trim().to_owned();
    if archive.is_empty() {
        return Err("pack path is required".into());
    }
    if !Path::new(&archive).is_file() {
        return Err(format!("pack not found: {archive}"));
    }
    let format = {
        let archive_for_detect = archive.clone();
        tokio::task::spawn_blocking(move || detect_twpack_format(Path::new(&archive_for_detect)))
            .await
            .map_err(|e| e.to_string())?
            .map_err(|e| e.to_string())?
    };
    // the manifest names the pack and pins the launch version/loader
    let dispatched = {
        let archive_for_manifest = archive.clone();
        tokio::task::spawn_blocking(move || read_twpack_manifest(Path::new(&archive_for_manifest)))
            .await
            .map_err(|e| e.to_string())?
            .map_err(|e| e.to_string())?
    };
    let (pack_name, mc_version, loader, loader_version, compatible_java_majors) = match dispatched {
        TwpackArchiveManifest::V1(m) => (
            m.name,
            m.minecraft_version,
            m.loader,
            m.loader_version,
            m.compatible_java_majors,
        ),
        TwpackArchiveManifest::V2(m) => (
            m.name,
            m.mc_version,
            (!m.loader.trim().is_empty()).then_some(m.loader),
            (!m.loader_version.trim().is_empty()).then_some(m.loader_version),
            m.compatible_java_majors,
        ),
    };

    let chosen = {
        let typed = instance_name.trim();
        if typed.is_empty() {
            if pack_name.trim().is_empty() {
                "twpack".to_owned()
            } else {
                pack_name.trim().to_owned()
            }
        } else {
            typed.to_owned()
        }
    };
    let id = slugify(&chosen);
    instances::validate_instance_id(&id)?;
    let instances_dir = resolved_instances_root(&app).await?;
    let instance_dir = instances_dir.join(&id);
    if instance_dir.exists() {
        return Err(format!("instance {id} already exists; pick another name"));
    }

    let emitter = crate::downloads::ProgressEmitter::new(
        &app,
        format!("twpack-install-{id}"),
        pack_name.clone(),
    );
    emitter.set_stage("extracting".to_owned());
    emitter.emit(0, 1, 0, None, true);
    let mut missing_mods = Vec::new();
    match format {
        TwpackFormat::V1 => {
            let extract_into = instance_dir.clone();
            let archive_for_extract = archive.clone();
            let extracted = tokio::task::spawn_blocking(move || {
                import_twpack(Path::new(&archive_for_extract), &extract_into)
            })
            .await
            .map_err(|e| e.to_string())?
            .map_err(|e| e.to_string());
            if let Err(e) = extracted {
                let _ = twilight_cas::unlink_or_remove_async(&instance_dir).await;
                return Err(e);
            }
        }
        TwpackFormat::V2 => {
            let config = content_service_config(&app).await;
            // Packwiz-integrated packs (metadata.json `packwiz_integration:
            // true`) route downloads through twilight-packwiz with the
            // Modgrade gate below (offline malware feed, best effort).
            let feed = crate::modgrade::modgrade_malware_feed(app.clone())
                .await
                .ok()
                .map(|cached| crate::modgrade::MalwareIndex::from_feed(&cached.feed));
            let safety = move |candidate: &PackwizSafetyCandidate| -> Result<(), String> {
                if let Some(index) = &feed
                    && (index.is_confirmed_malware_sha1(&candidate.sha1)
                        || candidate
                            .project_id
                            .as_deref()
                            .is_some_and(|id| index.is_confirmed_malware_project(id)))
                {
                    return Err(format!(
                        "Modgrade confirmed malware for {}",
                        candidate.filename
                    ));
                }
                Ok(())
            };
            let safety_gate: &PackwizSafetyGate = &safety;
            let archive_for_import = archive.clone();
            let dest_dir = instance_dir.clone();
            let report = match import_twpack_v2_with_safety(
                Path::new(&archive_for_import),
                &dest_dir,
                &config,
                Some(safety_gate),
            )
            .await
            {
                Ok(report) => report,
                Err(e) => {
                    let _ = twilight_cas::unlink_or_remove_async(&instance_dir).await;
                    return Err(e.to_string());
                }
            };
            missing_mods = report
                .curse_missing
                .into_iter()
                .map(|m| CurseMissingMod {
                    project_id: m.project_id,
                    file_id: m.file_id,
                    required: m.required,
                    url: if m.url.trim().is_empty() {
                        crate::modpack::curse_fallback_url(m.project_id, m.file_id)
                    } else {
                        m.url
                    },
                    name: if m.name.trim().is_empty() {
                        format!("Mod #{}", m.project_id)
                    } else {
                        m.name
                    },
                    download_url: if m.download_url.trim().is_empty() {
                        crate::modpack::curse_file_page_url(m.project_id, m.file_id)
                    } else {
                        m.download_url
                    },
                })
                .collect();
        }
    }
    emitter.emit_complete(1, 1, 1, Some(1));

    let meta = InstanceMeta {
        version: if mc_version.trim().is_empty() {
            "unknown".to_owned()
        } else {
            mc_version.clone()
        },
        name: chosen,
        loader,
        loader_version,
        compatible_java_majors: if compatible_java_majors.is_empty() {
            None
        } else {
            Some(compatible_java_majors)
        },
        ..InstanceMeta::default()
    };
    write_meta(&instance_dir, &meta).await?;
    Ok((id, missing_mods))
}

/// Installs a `.twpack` into the resolved instances library as a new managed
/// instance, returning its id for grid auto-selection.
#[tauri::command]
pub async fn install_twpack(
    app: AppHandle,
    path: String,
    instance_name: String,
) -> Result<String, String> {
    let (id, _) = install_twpack_core(app, path, instance_name).await?;
    Ok(id)
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn twpack_suffix_is_enforced() {
        assert_eq!(
            normalize_dest(PathBuf::from("C:\\out\\pack")),
            PathBuf::from("C:\\out\\pack.twpack")
        );
        assert_eq!(
            normalize_dest(PathBuf::from("pack.TWPACK")),
            PathBuf::from("pack.TWPACK"),
            "case-insensitive suffix kept"
        );
    }
}
