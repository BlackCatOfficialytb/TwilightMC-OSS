//! ATLauncher modpack support (https://api.atlauncher.com/v1).
//!
//! Mirrors the read-only reference `upstream/prism/launcher/modplatform/atlauncher`
//! (`ATLPackIndex`, `ATLPackManifest`, `ATLPackInstallTask`) as a self-contained
//! Rust resolver:
//!
//! - **index** `GET {api}/packs/simple`
//! - **pack** `GET {api}/pack/{safe_name}` (advertised versions)
//! - **manifest** `GET {download}/packs/{safe_name}/versions/{version}/Configs.json`
//! - **configs** `GET {download}/packs/{safe_name}/versions/{version}/Configs.zip`
//!
//! ATLauncher packs carry an explicit loader and a curated client mod list.
//! Artifacts are downloaded (MD5/SHA-1 verified when declared), extracted with
//! a **Zip-Slip** guard and linked into the shared CAS. Loader artifacts stay
//! out of the instance: `instance.json` pins the loader and version, and the
//! launch pipeline resolves the actual loader files.

use std::path::PathBuf;

use serde::{Deserialize, Serialize};

/// ATLauncher API base.
pub(crate) const ATL_API_BASE: &str = "https://api.atlauncher.com/v1";
/// ATLauncher artifact/CDN base (manifests, configs and pack mods).
pub(crate) const ATL_DOWNLOAD_BASE: &str = "https://download.nodecdn.net/containers/atl";

/// One ATLauncher pack (index entry or `pack/{safe_name}` detail).
#[derive(Debug, Clone, Default, Serialize, Deserialize)]
pub struct AtlauncherPack {
    #[serde(default)]
    pub id: i64,
    #[serde(default)]
    pub name: String,
    /// API `safeName`; serialized as `safe_name` for the UI.
    #[serde(rename(deserialize = "safeName"), default)]
    pub safe_name: String,
    /// API `type` (`public` / `private`); serialized as `pack_type`.
    #[serde(rename(deserialize = "type"), default)]
    pub pack_type: String,
    /// `launcher/images/<lowercased safeName>.png` on the ATLauncher CDN.
    #[serde(default)]
    pub icon_url: String,
    /// Published versions; empty on index entries and filled by pack detail.
    #[serde(default)]
    pub versions: Vec<AtlauncherVersion>,
}

/// One published ATLauncher version.
#[derive(Debug, Clone, Default, Serialize, Deserialize, PartialEq, Eq)]
pub struct AtlauncherVersion {
    #[serde(default)]
    pub version: String,
    #[serde(default)]
    pub minecraft: String,
    /// Unix seconds (`0` when the API omits it).
    #[serde(default)]
    pub published: i64,
}

#[derive(Debug, Clone, Default, Deserialize)]
struct AtlauncherManifest {
    #[serde(default)]
    minecraft: String,
    #[serde(rename = "noConfigs", default)]
    no_configs: bool,
    #[serde(default)]
    loader: AtlauncherLoader,
    #[serde(default)]
    mods: Vec<AtlauncherMod>,
    #[serde(default)]
    configs: Option<AtlauncherConfigs>,
}

#[derive(Debug, Clone, Default, Deserialize)]
struct AtlauncherLoader {
    #[serde(rename = "type", default)]
    kind: String,
    #[serde(default)]
    metadata: AtlauncherLoaderMetadata,
}

#[derive(Debug, Clone, Default, Deserialize)]
struct AtlauncherLoaderMetadata {
    #[serde(default)]
    version: String,
    #[serde(default)]
    loader: String,
}

#[derive(Debug, Clone, Default, Deserialize)]
struct AtlauncherConfigs {
    #[serde(default)]
    sha1: String,
}

#[derive(Debug, Clone, Default, Deserialize)]
struct AtlauncherMod {
    #[serde(default)]
    url: String,
    #[serde(default)]
    file: String,
    #[serde(default)]
    md5: String,
    #[serde(default)]
    download: String,
    #[serde(rename = "type", default)]
    kind: String,
    #[serde(default)]
    client: bool,
    #[serde(default)]
    optional: bool,
    #[serde(default)]
    selected: bool,
    #[serde(rename = "extractTo", default)]
    extract_to: String,
}

#[derive(Debug, Clone, PartialEq, Eq)]
struct ResolvedAtlauncherLoader {
    loader: Option<String>,
    loader_version: Option<String>,
}

/// Directory an ATLauncher mod artifact belongs to.
#[derive(Debug, Clone, PartialEq, Eq)]
enum ModAction {
    /// Write the downloaded file into this directory under its `file` name.
    File(PathBuf),
    /// Extract the downloaded archive into this directory (Zip-Slip guarded).
    Extract(PathBuf),
    /// Legacy jarmods / decompression / MCPC entries the launcher cannot use.
    Skip,
}

fn http_client(user_agent: &str) -> reqwest::Client {
    reqwest::Client::builder()
        .user_agent(user_agent.to_owned())
        .build()
        .unwrap_or_else(|_| reqwest::Client::new())
}

fn join_url(base: &str, path: &str) -> String {
    format!(
        "{}/{}",
        base.trim_end_matches('/'),
        path.trim_start_matches('/')
    )
}

/// Percent-encodes one URL path segment (pack names/versions are API data).
fn encode_segment(value: &str) -> String {
    let mut out = String::with_capacity(value.len());
    for byte in value.bytes() {
        if byte.is_ascii_alphanumeric() || matches!(byte, b'-' | b'.' | b'_' | b'~') {
            out.push(char::from(byte));
        } else {
            out.push_str(&format!("%{byte:02X}"));
        }
    }
    out
}

fn validate_pack_name(name: &str) -> Result<&str, String> {
    let trimmed = name.trim();
    if trimmed.is_empty()
        || trimmed.len() > 128
        || !trimmed
            .bytes()
            .all(|b| b.is_ascii_alphanumeric() || matches!(b, b'-' | b'_'))
    {
        return Err("invalid ATLauncher pack name".to_owned());
    }
    Ok(trimmed)
}

fn validate_version(version: &str) -> Result<&str, String> {
    let trimmed = version.trim();
    if trimmed.is_empty()
        || trimmed.len() > 128
        || trimmed.contains('/')
        || trimmed.contains('\\')
        || trimmed.contains("..")
        || trimmed.chars().any(char::is_control)
    {
        return Err("invalid ATLauncher pack version".to_owned());
    }
    Ok(trimmed)
}

fn icon_url(download_base: &str, safe_name: &str) -> String {
    join_url(
        download_base,
        &format!("launcher/images/{}.png", safe_name.to_ascii_lowercase()),
    )
}

async fn get_json(client: &reqwest::Client, url: &str) -> Result<serde_json::Value, String> {
    let response = client
        .get(url)
        .send()
        .await
        .map_err(|e| format!("ATLauncher request failed: {e}"))?;
    if !response.status().is_success() {
        return Err(format!(
            "ATLauncher request failed ({}): {url}",
            response.status()
        ));
    }
    response
        .json::<serde_json::Value>()
        .await
        .map_err(|e| format!("invalid ATLauncher response: {e}"))
}

async fn download_bytes(client: &reqwest::Client, url: &str) -> Result<Vec<u8>, String> {
    let response = client
        .get(url)
        .send()
        .await
        .map_err(|e| format!("ATLauncher download failed: {e}"))?;
    if !response.status().is_success() {
        return Err(format!(
            "ATLauncher download failed ({}): {url}",
            response.status()
        ));
    }
    Ok(response.bytes().await.map_err(|e| e.to_string())?.to_vec())
}

fn md5_hex(bytes: &[u8]) -> String {
    use md5::{Digest, Md5};
    let mut hasher = Md5::new();
    hasher.update(bytes);
    format!("{:x}", hasher.finalize())
}

fn sha1_hex(bytes: &[u8]) -> String {
    use sha1::{Digest, Sha1};
    let mut hasher = Sha1::new();
    hasher.update(bytes);
    format!("{:x}", hasher.finalize())
}

fn verify_md5(bytes: &[u8], expected: &str) -> Result<(), String> {
    let expected = expected.trim().to_ascii_lowercase();
    if expected.is_empty() {
        return Ok(());
    }
    let actual = md5_hex(bytes);
    if actual != expected {
        return Err(format!(
            "ATLauncher mod checksum mismatch (expected {expected}, got {actual})"
        ));
    }
    Ok(())
}

fn verify_sha1(bytes: &[u8], expected: &str) -> Result<(), String> {
    let expected = expected.trim().to_ascii_lowercase();
    if expected.is_empty() {
        return Ok(());
    }
    let actual = sha1_hex(bytes);
    if actual != expected {
        return Err(format!(
            "ATLauncher config checksum mismatch (expected {expected}, got {actual})"
        ));
    }
    Ok(())
}

/// `GET {api}/packs/simple`, keeping public packs and attaching icon URLs.
pub(crate) async fn fetch_atlauncher_packs_core(
    api_base: &str,
    download_base: &str,
    user_agent: &str,
) -> Result<Vec<AtlauncherPack>, String> {
    let client = http_client(user_agent);
    let url = join_url(api_base, "packs/simple");
    let root = get_json(&client, &url).await?;
    let data = root
        .get("data")
        .and_then(serde_json::Value::as_array)
        .ok_or_else(|| "ATLauncher pack index is missing `data`".to_owned())?;
    let mut packs = Vec::new();
    for entry in data {
        let Ok(mut pack) = serde_json::from_value::<AtlauncherPack>(entry.clone()) else {
            continue;
        };
        if pack.safe_name.trim().is_empty() || pack.pack_type != "public" {
            continue;
        }
        pack.icon_url = icon_url(download_base, &pack.safe_name);
        packs.push(pack);
    }
    packs.sort_by_key(|pack| pack.name.to_ascii_lowercase());
    Ok(packs)
}

/// `GET {api}/pack/{safe_name}`, returning the advertised versions.
pub(crate) async fn fetch_atlauncher_pack_core(
    api_base: &str,
    download_base: &str,
    safe_name: &str,
    user_agent: &str,
) -> Result<AtlauncherPack, String> {
    let safe_name = validate_pack_name(safe_name)?;
    let client = http_client(user_agent);
    let url = join_url(api_base, &format!("pack/{}", encode_segment(safe_name)));
    let root = get_json(&client, &url).await?;
    let data = root
        .get("data")
        .ok_or_else(|| "ATLauncher pack response is missing `data`".to_owned())?;
    let mut pack: AtlauncherPack = serde_json::from_value(data.clone())
        .map_err(|e| format!("invalid ATLauncher pack response: {e}"))?;
    pack.versions.retain(|v| !v.version.trim().is_empty());
    pack.versions
        .sort_by_key(|version| std::cmp::Reverse(version.published));
    pack.safe_name = safe_name.to_owned();
    pack.icon_url = icon_url(download_base, safe_name);
    Ok(pack)
}

/// `GET {download}/packs/{safe_name}/versions/{version}/Configs.json`.
async fn fetch_atlauncher_manifest_core(
    download_base: &str,
    safe_name: &str,
    version: &str,
    user_agent: &str,
) -> Result<AtlauncherManifest, String> {
    let safe_name = validate_pack_name(safe_name)?;
    let version = validate_version(version)?;
    let client = http_client(user_agent);
    let url = join_url(
        download_base,
        &format!(
            "packs/{}/versions/{}/Configs.json",
            encode_segment(safe_name),
            encode_segment(version)
        ),
    );
    let root = get_json(&client, &url).await?;
    serde_json::from_value(root).map_err(|e| format!("invalid ATLauncher pack manifest: {e}"))
}

fn resolve_atlauncher_loader(
    loader: &AtlauncherLoader,
) -> Result<ResolvedAtlauncherLoader, String> {
    let kind = loader.kind.trim().to_ascii_lowercase();
    if kind.is_empty() || kind == "vanilla" || kind == "none" {
        return Ok(ResolvedAtlauncherLoader {
            loader: None,
            loader_version: None,
        });
    }
    let version = match kind.as_str() {
        "fabric" | "quilt" => loader.metadata.loader.trim(),
        "forge" | "neoforge" => loader.metadata.version.trim(),
        other => {
            return Err(format!("unsupported ATLauncher loader type: {other}"));
        }
    };
    Ok(ResolvedAtlauncherLoader {
        loader: Some(kind),
        loader_version: (!version.is_empty()).then(|| version.to_owned()),
    })
}

fn mod_action(module: &AtlauncherMod, minecraft: &str) -> ModAction {
    let kind = module.kind.trim().to_ascii_lowercase();
    match kind.as_str() {
        "mods" => ModAction::File(PathBuf::from("mods")),
        "flan" => ModAction::File(PathBuf::from("Flan")),
        "dependency" | "depandency" => ModAction::File(PathBuf::from("mods").join(minecraft)),
        "ic2lib" => ModAction::File(PathBuf::from("mods").join("ic2")),
        "denlib" => ModAction::File(PathBuf::from("mods").join("denlib")),
        "coremods" => ModAction::File(PathBuf::from("coremods")),
        "plugins" => ModAction::File(PathBuf::from("plugins")),
        "texturepack" => ModAction::File(PathBuf::from("texturepacks")),
        "resourcepack" => ModAction::File(PathBuf::from("resourcepacks")),
        "shaderpack" => ModAction::File(PathBuf::from("shaderpacks")),
        "millenaire" => ModAction::File(PathBuf::from("millenaire")),
        "extract" | "texturepackextract" | "resourcepackextract" => {
            let target = match module.extract_to.trim().to_ascii_lowercase().as_str() {
                "" | "root" => PathBuf::new(),
                "mods" => PathBuf::from("mods"),
                "coremods" => PathBuf::from("coremods"),
                "texturepack" => PathBuf::from("texturepacks"),
                "resourcepack" => PathBuf::from("resourcepacks"),
                "shaderpack" => PathBuf::from("shaderpacks"),
                "plugins" => PathBuf::from("plugins"),
                _ => PathBuf::new(),
            };
            ModAction::Extract(target)
        }
        // `jar` / `forge` are legacy jarmods merged into the version jar by
        // Prism; `decomp`/`root`/`mcpc` need launcher-specific handling.
        _ => ModAction::Skip,
    }
}

/// Opens the ATLauncher pack index for the New Instance wizard.
#[tauri::command]
pub async fn discover_atlauncher() -> Result<Vec<AtlauncherPack>, String> {
    let ua = twilight_downloader::user_agent();
    fetch_atlauncher_packs_core(ATL_API_BASE, ATL_DOWNLOAD_BASE, &ua).await
}

/// Fetches one ATLauncher pack with its advertised versions.
#[tauri::command]
pub async fn get_atlauncher_pack(safe_name: String) -> Result<AtlauncherPack, String> {
    let ua = twilight_downloader::user_agent();
    fetch_atlauncher_pack_core(ATL_API_BASE, ATL_DOWNLOAD_BASE, &safe_name, &ua).await
}

/// Installs one ATLauncher pack version into `<instances>/<slug>`:
///
/// - fetch `Configs.json` for the pack version (explicit Minecraft + loader);
/// - extract `Configs.zip` into `minecraft/` (Zip-Slip guarded, SHA-1 verified);
/// - download every client mod (MD5 verified) into its ATLauncher target dir,
///   or extract it for the archive mod types;
/// - CAS-link downloaded mods when `use_cas_links` is enabled;
/// - write `instance.json` with the loader pin and return the instance id.
#[tauri::command]
pub async fn install_atlauncher_pack(
    app: tauri::AppHandle,
    safe_name: String,
    version: Option<String>,
    instance_name: Option<String>,
) -> Result<String, String> {
    let safe_name = validate_pack_name(&safe_name)?.to_owned();
    let ua = twilight_downloader::user_agent();
    let pack = fetch_atlauncher_pack_core(ATL_API_BASE, ATL_DOWNLOAD_BASE, &safe_name, &ua).await?;
    let version = version
        .map(|v| v.trim().to_owned())
        .filter(|v| !v.is_empty())
        .or_else(|| pack.versions.first().map(|v| v.version.clone()))
        .ok_or_else(|| "ATLauncher pack has no published versions".to_owned())?;
    let version = validate_version(&version)?.to_owned();
    let manifest =
        fetch_atlauncher_manifest_core(ATL_DOWNLOAD_BASE, &safe_name, &version, &ua).await?;
    let minecraft = manifest.minecraft.trim().to_owned();
    if minecraft.is_empty() {
        return Err("ATLauncher pack manifest has no Minecraft version".to_owned());
    }
    let resolved = resolve_atlauncher_loader(&manifest.loader)?;

    let name = instance_name
        .map(|n| n.trim().to_owned())
        .filter(|n| !n.is_empty())
        .or_else(|| Some(pack.name.trim().to_owned()).filter(|n| !n.is_empty()))
        .unwrap_or_else(|| safe_name.clone());
    let id = crate::instances::slugify(&name);
    crate::instances::validate_instance_id(&id)?;
    let instances_dir = crate::instances::instances_root(&app).await?;
    let instance_dir = instances_dir.join(&id);
    let minecraft_dir = instance_dir.join("minecraft");
    tokio::fs::create_dir_all(&minecraft_dir)
        .await
        .map_err(|e| e.to_string())?;

    let http = http_client(&ua);
    let emitter =
        crate::downloads::ProgressEmitter::new(&app, "atlauncher-install", "ATLauncher install");
    emitter.set_stage("resolving".to_owned());
    emitter.emit(0, 1, 0, None, true);

    let mut installs: Vec<(ModAction, &AtlauncherMod)> = Vec::new();
    for module in &manifest.mods {
        if !module.client || (module.optional && !module.selected) {
            continue;
        }
        // Browser-distributed mods need manual download; the pack page lists
        // them, and Prism shows a blocked-mods dialog for the same cases.
        if module.download.trim() == "browser"
            || module.url.trim().is_empty()
            || module.file.trim().is_empty()
        {
            continue;
        }
        let action = mod_action(module, &minecraft);
        if action == ModAction::Skip {
            continue;
        }
        installs.push((action, module));
    }

    let has_configs = !manifest.no_configs;
    let total = installs.len() as u64 + u64::from(has_configs);
    let mut completed = 0u64;

    if has_configs {
        emitter.set_stage("downloading".to_owned());
        let url = join_url(
            ATL_DOWNLOAD_BASE,
            &format!(
                "packs/{}/versions/{}/Configs.zip",
                encode_segment(&safe_name),
                encode_segment(&version)
            ),
        );
        let bytes = download_bytes(&http, &url).await?;
        if let Some(configs) = manifest.configs.as_ref() {
            verify_sha1(&bytes, &configs.sha1)?;
        }
        emitter.set_stage("extracting".to_owned());
        crate::technic::extract_zip_safe(&bytes, &minecraft_dir)?;
        completed += 1;
        emitter.emit(completed, total, 0, None, true);
    }

    emitter.set_stage("downloading".to_owned());
    for (action, module) in installs {
        let url = match module.download.trim() {
            "server" => join_url(ATL_DOWNLOAD_BASE, &module.url),
            "direct" => module.url.trim().to_owned(),
            other => return Err(format!("unknown ATLauncher download type: {other}")),
        };
        let bytes = download_bytes(&http, &url).await?;
        verify_md5(&bytes, &module.md5)?;
        match action {
            ModAction::File(relative) => {
                let dir = minecraft_dir.join(relative);
                let Some(path) = crate::technic::safe_zip_entry(&dir, &module.file) else {
                    continue;
                };
                if let Some(parent) = path.parent() {
                    tokio::fs::create_dir_all(parent)
                        .await
                        .map_err(|e| e.to_string())?;
                }
                tokio::fs::write(&path, &bytes)
                    .await
                    .map_err(|e| e.to_string())?;
            }
            ModAction::Extract(relative) => {
                crate::technic::extract_zip_safe(&bytes, &minecraft_dir.join(relative))?;
            }
            ModAction::Skip => {}
        }
        completed += 1;
        emitter.emit(completed, total, 0, None, false);
    }

    if let Some(cas_root) = crate::mods::cas_root_if_enabled(&app).await? {
        let mods_dir = minecraft_dir.join("mods");
        if mods_dir.is_dir() {
            let _ =
                twilight_cas::deduplicate_dirs(&[mods_dir], &cas_root, Some(&["jar", "zip"])).await;
        }
    }

    let meta = crate::instances::InstanceMeta {
        version: minecraft,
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
    // auto-fetch ATLauncher pack image; silent default, never fails install
    let icon_url = if pack.icon_url.is_empty() {
        None
    } else if pack.icon_url.starts_with("http") {
        Some(pack.icon_url.clone())
    } else {
        Some(format!(
            "{}/{}",
            ATL_DOWNLOAD_BASE.trim_end_matches('/'),
            pack.icon_url.trim_start_matches('/')
        ))
    };
    let _ = crate::icon_fetch::fetch_instance_icon(
        &app,
        &instance_dir,
        &id,
        icon_url.as_deref(),
        Some(&instance_dir),
    )
    .await;
    emitter.emit_complete(1, 1, 1, Some(1));
    Ok(id)
}

#[cfg(test)]
mod tests {
    use super::*;

    fn loopback(routes: Vec<(&'static str, u16, String)>) -> String {
        use std::io::{Read, Write};
        use std::net::TcpListener;
        let listener = TcpListener::bind("127.0.0.1:0").unwrap();
        let base = format!("http://{}", listener.local_addr().unwrap());
        let map: std::collections::HashMap<String, (u16, String)> = routes
            .into_iter()
            .map(|(path, status, body)| (path.to_owned(), (status, body)))
            .collect();
        std::thread::spawn(move || {
            for mut stream in listener.incoming().flatten() {
                let mut buf = [0u8; 8192];
                let n = stream.read(&mut buf).unwrap_or(0);
                let request = String::from_utf8_lossy(&buf[..n]);
                let path = request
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
                let response = format!(
                    "HTTP/1.1 {status} TW\r\nContent-Type: application/json\r\nContent-Length: {}\r\nConnection: close\r\n\r\n{body}",
                    body.len()
                );
                let _ = stream.write_all(response.as_bytes());
            }
        });
        base
    }

    #[tokio::test]
    async fn hermetic_index_filters_private_and_pack_detail_lists_versions() {
        let index = r#"{"error":false,"data":[
            {"id":1,"name":"Pack One","safeName":"PackOne","type":"public"},
            {"id":2,"name":"Secret","safeName":"Secret","type":"private"}
        ]}"#;
        let detail = r#"{"error":false,"data":{
            "id":1,"name":"Pack One","safeName":"PackOne","type":"public",
            "versions":[
                {"version":"v1","minecraft":"1.19.2","published":10},
                {"version":"v2","minecraft":"1.20.1","published":20}
            ]
        }}"#;
        let base = loopback(vec![
            ("/packs/simple", 200, index.to_owned()),
            ("/pack/PackOne", 200, detail.to_owned()),
        ]);
        let packs = fetch_atlauncher_packs_core(&base, &base, "test-agent")
            .await
            .unwrap();
        assert_eq!(packs.len(), 1);
        assert_eq!(packs[0].safe_name, "PackOne");
        assert_eq!(packs[0].pack_type, "public");
        assert!(packs[0].icon_url.ends_with("/launcher/images/packone.png"));

        let pack = fetch_atlauncher_pack_core(&base, &base, "PackOne", "test-agent")
            .await
            .unwrap();
        assert_eq!(pack.versions.len(), 2);
        assert_eq!(pack.versions[0].version, "v2");
        assert_eq!(pack.versions[0].minecraft, "1.20.1");
        assert_eq!(pack.versions[1].version, "v1");
    }

    #[test]
    fn response_fields_stay_snake_case_for_the_ui() {
        let pack = AtlauncherPack {
            id: 1,
            name: "Pack One".to_owned(),
            safe_name: "PackOne".to_owned(),
            pack_type: "public".to_owned(),
            icon_url: "icon.png".to_owned(),
            versions: Vec::new(),
        };
        let value = serde_json::to_value(pack).unwrap();
        assert_eq!(value["safe_name"], "PackOne");
        assert_eq!(value["pack_type"], "public");
        assert!(value.get("safeName").is_none());
    }

    #[test]
    fn manifest_loader_and_mod_actions() {
        let manifest: AtlauncherManifest = serde_json::from_value(serde_json::json!({
            "minecraft": "1.20.1",
            "noConfigs": false,
            "loader": { "type": "fabric", "metadata": { "loader": "0.16.7" } },
            "configs": { "filesize": 42, "sha1": "abc" },
            "mods": [
                { "name": "A", "version": "1", "url": "packs/a.jar", "file": "a.jar", "download": "server", "type": "mods", "client": true },
                { "name": "B", "version": "1", "url": "packs/b.jar", "file": "b.jar", "download": "browser", "type": "mods", "client": true },
                { "name": "C", "version": "1", "url": "packs/c.zip", "file": "c.zip", "download": "direct", "type": "extract", "extractTo": "resourcepack", "client": true },
                { "name": "D", "version": "1", "url": "packs/d.jar", "file": "d.jar", "download": "server", "type": "coremods", "client": true }
            ]
        }))
        .unwrap();
        assert_eq!(manifest.minecraft, "1.20.1");
        assert!(!manifest.no_configs);
        assert_eq!(manifest.configs.as_ref().unwrap().sha1, "abc");
        let resolved = resolve_atlauncher_loader(&manifest.loader).unwrap();
        assert_eq!(resolved.loader.as_deref(), Some("fabric"));
        assert_eq!(resolved.loader_version.as_deref(), Some("0.16.7"));
        assert_eq!(
            mod_action(&manifest.mods[0], &manifest.minecraft),
            ModAction::File(PathBuf::from("mods"))
        );
        assert_eq!(
            mod_action(&manifest.mods[2], &manifest.minecraft),
            ModAction::Extract(PathBuf::from("resourcepacks"))
        );
        assert_eq!(
            mod_action(&manifest.mods[3], &manifest.minecraft),
            ModAction::File(PathBuf::from("coremods"))
        );
    }

    #[test]
    fn loader_resolution_covers_vanilla_forge_and_neoforge() {
        let vanilla = resolve_atlauncher_loader(&AtlauncherLoader::default()).unwrap();
        assert_eq!(vanilla.loader, None);

        let forge = resolve_atlauncher_loader(&AtlauncherLoader {
            kind: "forge".to_owned(),
            metadata: AtlauncherLoaderMetadata {
                version: "47.2.0".to_owned(),
                loader: String::new(),
            },
        })
        .unwrap();
        assert_eq!(forge.loader.as_deref(), Some("forge"));
        assert_eq!(forge.loader_version.as_deref(), Some("47.2.0"));

        let neoforge = resolve_atlauncher_loader(&AtlauncherLoader {
            kind: "neoforge".to_owned(),
            metadata: AtlauncherLoaderMetadata {
                version: "21.1.80".to_owned(),
                loader: String::new(),
            },
        })
        .unwrap();
        assert_eq!(neoforge.loader.as_deref(), Some("neoforge"));
        assert_eq!(neoforge.loader_version.as_deref(), Some("21.1.80"));

        let unknown = resolve_atlauncher_loader(&AtlauncherLoader {
            kind: "liteloader".to_owned(),
            metadata: AtlauncherLoaderMetadata::default(),
        });
        assert!(unknown.is_err());
    }

    #[test]
    fn pack_names_and_versions_reject_traversal() {
        assert_eq!(
            validate_pack_name(" AllTheFabric5 ").unwrap(),
            "AllTheFabric5"
        );
        for bad in ["", "../x", "Pack/One", "Pack One", ".."] {
            assert!(validate_pack_name(bad).is_err(), "{bad:?} must be rejected");
        }
        assert_eq!(validate_version("v5.11.0").unwrap(), "v5.11.0");
        for bad in ["", "../x", "v1/2", "v1\\2", "v1\n2"] {
            assert!(validate_version(bad).is_err(), "{bad:?} must be rejected");
        }
        assert_eq!(encode_segment("a b/c"), "a%20b%2Fc");
    }

    #[test]
    fn checksum_helpers_verify_and_reject() {
        assert!(verify_md5(b"abc", "900150983CD24FB0D6963F7D28E17F72").is_ok());
        assert!(verify_md5(b"abc", "deadbeef").is_err());
        assert!(verify_sha1(b"abc", "A9993E364706816ABA3E25717850C26C9CD0D89D").is_ok());
        assert!(verify_sha1(b"abc", "deadbeef").is_err());
        // Missing checksums are tolerated (older manifests omit them).
        assert!(verify_md5(b"abc", "").is_ok());
        assert!(verify_sha1(b"abc", "  ").is_ok());
    }
}
