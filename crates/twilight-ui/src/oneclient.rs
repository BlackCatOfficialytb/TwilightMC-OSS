use serde::Serialize;
use twilight_oneclient_modpack_compatible_layer::{
    ONECLIENT_ATTRIBUTION, OneClientLoader, OneClientVersion, fetch_versions, profile_id,
    resolve_latest,
};

use crate::instances::{InstanceMeta, instances_root, write_meta};
use crate::modpack;

#[derive(Debug, Clone, Serialize)]
pub struct OneClientCatalogRow {
    pub id: String,
    pub name: String,
    pub loader: String,
    pub mc_version: String,
    pub java_major: Option<u8>,
    /// `"mrpack"` (Modrinth CDN) or `"multimc-zip"` (Polyfrost CDN). The UI
    /// uses this to show the matching source attribution.
    pub package_format: String,
    pub attribution: String,
    pub installed_instance_id: Option<String>,
}

fn row_from_version(
    version: &OneClientVersion,
    installed_instance_id: Option<String>,
) -> OneClientCatalogRow {
    OneClientCatalogRow {
        id: version.id.clone(),
        name: version.name.clone(),
        loader: version.loader.as_str().to_owned(),
        mc_version: version.mc_version.clone(),
        java_major: version.java_major,
        package_format: version.package_format.clone(),
        attribution: ONECLIENT_ATTRIBUTION.to_owned(),
        installed_instance_id,
    }
}

/// Non-empty trimmed metadata pin, mirroring the importer's `optional`.
fn pin(value: &str) -> Option<String> {
    let value = value.trim();
    (!value.is_empty()).then(|| value.to_owned())
}

/// Loader build declared by a `.mrpack` dependency table. The four loaders the
/// spec names plus the Legacy Fabric / Ornithe spellings TwilightMC knows.
fn loader_version_from_index(index: &twilight_modrinth::ModpackIndex) -> Option<String> {
    [
        "fabric-loader",
        "quilt-loader",
        "ornithe-loader",
        "legacy-fabric",
    ]
    .iter()
    .find_map(|key| index.dependencies.get(*key))
    .and_then(|version| pin(version))
}

async fn installed_id(
    root: &std::path::Path,
    loader: OneClientLoader,
    mc_version: &str,
) -> Option<String> {
    let id = profile_id(loader, mc_version);
    let meta = root.join(&id).join("instance.json");
    if tokio::fs::try_exists(meta).await.ok()? {
        Some(id)
    } else {
        None
    }
}

#[tauri::command]
pub async fn list_oneclient_versions(
    app: tauri::AppHandle,
) -> Result<Vec<OneClientCatalogRow>, String> {
    let client = reqwest::Client::new();
    let versions = fetch_versions(&client).await.map_err(|e| e.to_string())?;
    let root = instances_root(&app).await?;
    let mut rows = Vec::new();
    for v in versions {
        let installed = installed_id(&root, v.loader, &v.mc_version).await;
        rows.push(row_from_version(&v, installed));
    }
    Ok(rows)
}

#[tauri::command]
pub async fn install_oneclient_instance(
    app: tauri::AppHandle,
    loader: String,
    mc_version: String,
) -> Result<String, String> {
    let Some(loader) = OneClientLoader::from_token(&loader) else {
        return Err(format!("unsupported OneClient loader: {loader}"));
    };
    let client = reqwest::Client::new();
    // `resolve_latest` short-circuits Ornithe 1.8.9 to the static Polyfrost
    // bundle, so this install never depends on Modrinth for that pair.
    let version = resolve_latest(&client, loader, &mc_version)
        .await
        .map_err(|e| e.to_string())?;

    let id = profile_id(loader, &mc_version);
    let root = instances_root(&app).await?;
    tokio::fs::create_dir_all(&root)
        .await
        .map_err(|e| format!("cannot create instances root: {e}"))?;
    let dir = root.join(&id);
    if dir.exists() {
        // Reinstall/update: keep directory id stable for the preset card.
        let _ = tokio::fs::remove_dir_all(&dir).await;
    }

    let meta = match version.package_format.as_str() {
        "mrpack" => {
            let index = modpack::install_pack_into_dir(&app, &version.package_url, &dir).await?;
            InstanceMeta {
                name: version.name,
                version: mc_version.clone(),
                loader: Some(loader.as_str().to_owned()),
                loader_version: loader_version_from_index(&index),
                ..InstanceMeta::default()
            }
        }
        "multimc-zip" => {
            let info =
                crate::import::install_prism_archive_into_dir(&app, &version.package_url, &dir)
                    .await?;
            // Trust the bundle's own component list over the catalog's
            // product label: Polyfrost's 1.8.9 bundle carries Calamus gen2
            // mappings. Its JvmArgs are required for the bundled mods to
            // start; its component patches declare the Java requirement.
            let mut meta = InstanceMeta {
                name: version.name,
                version: mc_version.clone(),
                loader: pin(&info.loader).or_else(|| Some(loader.as_str().to_owned())),
                loader_version: pin(&info.loader_version),
                icon_key: info.icon_key,
                override_jvm_args: !info.jvm_args.is_empty(),
                jvm_args: crate::instances::join_jvm_tokens(&info.jvm_args),
                append_global_jvm_args: !info.jvm_args.is_empty(),
                compatible_java_majors: if info.compatible_java_majors.is_empty() {
                    None
                } else {
                    Some(info.compatible_java_majors)
                },
                ..InstanceMeta::default()
            };
            crate::instances::apply_prism_cfg_overrides(&mut meta, &info.prism_cfg);
            if !info.jvm_args.is_empty() && !info.prism_cfg.contains_key("OverrideJavaArgs") {
                meta.override_jvm_args = true;
                meta.append_global_jvm_args = true;
            }
            meta
        }
        other => return Err(format!("unsupported OneClient package format: {other}")),
    };
    // OneClient 1.8.9 Ornithe always targets Java 25 (the bundled
    // Polyfrost/Ornithe 1.8.9 recipe hard-requires JDK 25; choosing Java 8
    // crashes on unsupported JVM flags). This overrides any weaker pack pin.
    let meta = if mc_version.trim() == "1.8.9" {
        let mut meta = meta;
        meta.compatible_java_majors = Some(vec![25]);
        meta
    } else {
        meta
    };
    write_meta(&dir, &meta).await?;
    // Bundled pack icons only; OneClient has no project icon URL. Silent default.
    let _ = crate::icon_fetch::fetch_instance_icon(&app, &dir, &id, None, Some(&dir)).await;
    crate::cas::maybe_auto_deduplicate(app);
    Ok(id)
}
