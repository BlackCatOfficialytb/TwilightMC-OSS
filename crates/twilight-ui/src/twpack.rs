// IPC bridge to the `.twpack` (7z) instance format. Export writes a v2 pack:
// an uncompressed root `metadata.json`, Packwiz-style root content indexes
// (`modrinth-*.json(.zst)` / `curseforge-*.json(.zst)`) and unmatched payload
// under `overrides/minecraft/`. Import dispatches by `format_version` so
// legacy v1 packs (`twilight-pack.json`, `minecraft/...`) keep working.

use std::path::{Path, PathBuf};

use serde::{Deserialize, Serialize};
use tauri::AppHandle;
use twilightmc_pack::{
    ContentServiceConfig, PackManifest, PackwizSafetyCandidate, PackwizSafetyGate,
    TwpackArchiveManifest, TwpackCompressionOptions, TwpackFormat, build_content_indexes,
    build_v2_manifest, detect_twpack_format, export_twpack_v2, import_twpack,
    import_twpack_v2_with_safety, override_path_selected, packwiz_entries_from_indexes,
    payload_logical_paths, read_twpack_manifest,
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

/// Export options for `.twpack` v2 and Packwiz folder exports. Fields use
/// `snake_case` on the IPC boundary; metadata overrides are optional (an empty
/// string keeps the instance value). Override paths are logical payload paths
/// such as `minecraft/mods/` or `minecraft/mods/x.jar`.
#[derive(Debug, Clone, Default, Serialize, Deserialize)]
#[serde(default)]
pub struct TwpackExportOptions {
    pub name: String,
    pub version: String,
    pub summary: String,
    pub author: String,
    pub override_include: Vec<String>,
    pub override_exclude: Vec<String>,
    pub packwiz_integration: bool,
    pub compression: TwpackCompressionOptions,
}

/// Returns the payload paths the include/exclude rules drop from `overrides/`.
fn twpack_override_drops(payload: &[String], options: &TwpackExportOptions) -> Vec<String> {
    payload
        .iter()
        .filter(|path| {
            !override_path_selected(path, &options.override_include, &options.override_exclude)
        })
        .cloned()
        .collect()
}

/// Status of the optional `7z` CLI reported to the export modal.
#[derive(Debug, Clone, Serialize)]
#[serde(rename_all = "camelCase")]
pub struct SevenzCliStatus {
    pub available: bool,
    pub path: Option<String>,
    pub version: Option<String>,
}

/// Exports an instance into a user-chosen `.twpack` path.
#[tauri::command]
pub async fn export_instance_twpack(
    app: AppHandle,
    instance_id: String,
    dest_path: String,
    options: Option<TwpackExportOptions>,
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

    let effective = options.unwrap_or_default();
    effective
        .compression
        .validate()
        .map_err(|e| e.to_string())?;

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
    // metadata overrides: a non-empty field wins over the instance metadata
    if !effective.name.trim().is_empty() {
        manifest.name = effective.name.trim().to_owned();
    }
    if !effective.version.trim().is_empty() {
        manifest.version = Some(effective.version.trim().to_owned());
    }
    if !effective.summary.trim().is_empty() {
        manifest.summary = Some(effective.summary.trim().to_owned());
    }
    if !effective.author.trim().is_empty() {
        manifest.author = Some(effective.author.trim().to_owned());
    }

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
    let payload_paths = payload_logical_paths(&dir).map_err(|e| e.to_string())?;
    let drops = twpack_override_drops(&payload_paths, &effective);
    let mut excluded_payload = build.excluded_payload;
    for path in drops {
        if !excluded_payload.contains(&path) {
            excluded_payload.push(path);
        }
    }
    let mut v2_manifest = build_v2_manifest(&manifest, &effective.compression);
    v2_manifest.packwiz_integration = effective.packwiz_integration;
    let dest_out = dest.clone();
    let index_manifests = build.manifests;
    let options_for_export = effective.compression.clone();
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

/// Reports whether a `7z`/`7za` executable is discoverable and its version.
#[tauri::command]
pub fn check_sevenz_cli() -> SevenzCliStatus {
    match twilightmc_pack::sevenz_cli() {
        Some(path) => {
            let version = std::process::Command::new(&path)
                .output()
                .ok()
                .and_then(|out| {
                    String::from_utf8_lossy(&out.stdout)
                        .lines()
                        .map(str::trim)
                        .find(|line| !line.is_empty() && line.contains("7-Zip"))
                        .map(str::to_owned)
                });
            SevenzCliStatus {
                available: true,
                path: Some(path.display().to_string()),
                version,
            }
        }
        None => SevenzCliStatus {
            available: false,
            path: None,
            version: None,
        },
    }
}

/// Lists an instance's payload paths (logs, caches and other excluded folders
/// are omitted by the payload walker) for the export override checklist.
#[tauri::command]
pub async fn list_instance_override_paths(
    app: AppHandle,
    instance_id: String,
) -> Result<Vec<String>, String> {
    instances::validate_instance_id(&instance_id)?;
    let root = instances_root(&app).await?;
    let dir = root.join(&instance_id);
    if !dir.is_dir() {
        return Err(format!("unknown instance {instance_id}"));
    }
    payload_logical_paths(&dir).map_err(|e| e.to_string())
}

/// Exports an instance as a Packwiz folder: `pack.toml` + `index.toml` +
/// `*.pw.toml` metafiles derived from the content indexes.
#[tauri::command]
pub async fn export_instance_packwiz(
    app: AppHandle,
    instance_id: String,
    dest_dir: String,
    options: Option<TwpackExportOptions>,
) -> Result<String, String> {
    instances::validate_instance_id(&instance_id)?;
    let root = instances_root(&app).await?;
    let dir = root.join(&instance_id);
    if !dir.is_dir() {
        return Err(format!("unknown instance {instance_id}"));
    }
    let dest_dir = dest_dir.trim().to_owned();
    if dest_dir.is_empty() {
        return Err("destination directory is required".into());
    }
    if Path::new(&dest_dir).starts_with(dir.as_path()) {
        return Err("destination must be outside the instance directory".into());
    }
    let effective = options.unwrap_or_default();
    let meta = instances::read_meta(&dir).await.unwrap_or(InstanceMeta {
        version: instance_id.clone(),
        name: instance_id.clone(),
        ..InstanceMeta::default()
    });
    let config = content_service_config(&app).await;
    let client = twilight_downloader::http_client();
    let build = build_content_indexes(&dir, &config, &client)
        .await
        .map_err(|e| e.to_string())?;
    let entries = packwiz_entries_from_indexes(&build.manifests).map_err(|e| e.to_string())?;
    let name = if !effective.name.trim().is_empty() {
        effective.name.trim().to_owned()
    } else if !meta.name.trim().is_empty() {
        meta.name.clone()
    } else {
        instance_id.clone()
    };
    let version = if !effective.version.trim().is_empty() {
        effective.version.trim().to_owned()
    } else {
        "1.0.0".to_owned()
    };
    let author = (!effective.author.trim().is_empty()).then(|| effective.author.trim().to_owned());
    let mc_version = if meta.version.trim().is_empty() {
        "unknown".to_owned()
    } else {
        meta.version.trim().to_owned()
    };
    let loader = match (
        meta.loader
            .as_deref()
            .map(str::trim)
            .filter(|s| !s.is_empty()),
        meta.loader_version
            .as_deref()
            .map(str::trim)
            .filter(|s| !s.is_empty()),
    ) {
        (Some(loader), Some(loader_version)) => {
            Some((loader.to_owned(), loader_version.to_owned()))
        }
        _ => None,
    };
    let packwiz_options = twilightmc_packwiz::PackwizExportOptions {
        name,
        author,
        version,
        mc_version,
        loader,
    };
    twilightmc_packwiz::export_packwiz_directory(
        &packwiz_options,
        &entries,
        None,
        Path::new(&dest_dir),
    )
    .map_err(|e| e.to_string())?;
    Ok(dest_dir)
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
            // true`) route downloads through twilightmc-packwiz with the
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

    #[test]
    fn twpack_override_drops_without_filters_is_empty() {
        let payload = vec![
            "minecraft/config/".to_owned(),
            "minecraft/config/options.txt".to_owned(),
        ];
        let options = TwpackExportOptions::default();
        assert!(twpack_override_drops(&payload, &options).is_empty());
    }

    #[test]
    fn twpack_override_drops_apply_exclude_and_include() {
        let payload = vec![
            "minecraft/mods/".to_owned(),
            "minecraft/mods/sodium.jar".to_owned(),
            "minecraft/config/options.txt".to_owned(),
        ];
        let excluded = TwpackExportOptions {
            override_exclude: vec!["minecraft/mods/".to_owned()],
            ..TwpackExportOptions::default()
        };
        assert_eq!(
            twpack_override_drops(&payload, &excluded),
            vec![
                "minecraft/mods/".to_owned(),
                "minecraft/mods/sodium.jar".to_owned()
            ]
        );
        let included = TwpackExportOptions {
            override_include: vec!["minecraft/config/options.txt".to_owned()],
            ..TwpackExportOptions::default()
        };
        assert_eq!(
            twpack_override_drops(&payload, &included),
            vec![
                "minecraft/mods/".to_owned(),
                "minecraft/mods/sodium.jar".to_owned()
            ]
        );
    }

    #[test]
    fn twpack_options_deserialize_from_snake_case_ipc() {
        let opts: TwpackExportOptions = serde_json::from_str(
            r#"{
                "name": "Pack", "version": "2.0.0", "summary": "Desc", "author": "Me",
                "override_include": ["minecraft/config/"], "override_exclude": [],
                "packwiz_integration": true,
                "compression": { "method": "LZMA2", "level": 9, "dict_size": "64m",
                    "word_size": 64, "solid": false, "threads": 2 }
            }"#,
        )
        .unwrap();
        assert_eq!(opts.name, "Pack");
        assert!(opts.packwiz_integration);
        assert_eq!(opts.compression.level, 9);
        assert_eq!(opts.compression.dict_size.as_deref(), Some("64m"));
        assert!(!opts.compression.solid);
        // missing fields fall back to defaults
        let defaults: TwpackExportOptions = serde_json::from_str("{}").unwrap();
        assert_eq!(defaults.compression, TwpackCompressionOptions::default());
    }
}
