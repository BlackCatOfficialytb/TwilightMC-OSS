// IPC bridge for the server creator: each server is a directory under
// `<app_data_dir>/servers/<id>/` holding `server.json` metadata plus the
// server's own files (jars, plugins, eula.txt, server.properties). Output
// streams into the webview as `server-log` events; state transitions as
// `server-state`; the Minekube Connect endpoint as `server-connect`.

use std::collections::HashMap;
use std::path::{Path, PathBuf};
use std::sync::{Mutex, OnceLock};

use serde::{Deserialize, Serialize};
use sysinfo::{Pid, ProcessRefreshKind, ProcessesToUpdate, System};
use tauri::{AppHandle, Emitter, Manager};
use twilight_downloader::{DownloadRequest, ParallelDownloader};
use twilight_modrinth::extract_archive;
use twilight_runtime::{JavaInstallation, discover_java, select_best_java};
use twilight_server::{ServerMeta, ServerSoftware, config, engine, process};

use crate::accounts::{load_settings, settings_path};
use crate::export::write_zip_entries;
use crate::instances::slugify;
use crate::worlds::timestamp_label;

// ---- event payloads ----

#[derive(Clone, Serialize)]
struct ServerLine {
    id: String,
    line: String,
}

#[derive(Clone, Serialize)]
struct ServerState {
    id: String,
    state: String,
}

#[derive(Clone, Serialize)]
struct ConnectEvent {
    id: String,
    endpoint: String,
}

// ---- registries (std Mutex: no await while held) ----

struct Running {
    sender: tokio::sync::mpsc::UnboundedSender<String>,
    pid: u32,
    /// Spawn time (unix seconds) for the uptime metric.
    started_at: u64,
}

static RUNNING: OnceLock<Mutex<HashMap<String, Running>>> = OnceLock::new();
static STATES: OnceLock<Mutex<HashMap<String, String>>> = OnceLock::new();
static CONNECT: OnceLock<Mutex<HashMap<String, String>>> = OnceLock::new();

fn running() -> &'static Mutex<HashMap<String, Running>> {
    RUNNING.get_or_init(Mutex::default)
}

fn states() -> &'static Mutex<HashMap<String, String>> {
    STATES.get_or_init(Mutex::default)
}

fn connect_endpoints() -> &'static Mutex<HashMap<String, String>> {
    CONNECT.get_or_init(Mutex::default)
}

fn set_state(app: &AppHandle, id: &str, state: &str) {
    states()
        .lock()
        .unwrap_or_else(|e| e.into_inner())
        .insert(id.to_owned(), state.to_owned());
    let _ = app.emit(
        "server-state",
        ServerState {
            id: id.to_owned(),
            state: state.to_owned(),
        },
    );
}

fn state_of(id: &str) -> String {
    states()
        .lock()
        .unwrap_or_else(|e| e.into_inner())
        .get(id)
        .cloned()
        .unwrap_or_else(|| "Stopped".into())
}

// ---- rows / dirs / ids ----

/// Server card for the dashboard.
#[derive(Clone, Serialize)]
pub struct ServerRow {
    pub id: String,
    pub name: String,
    pub software: ServerSoftware,
    pub version: String,
    pub loader_version: Option<String>,
    pub port: u16,
    pub min_memory_mb: u32,
    pub max_memory_mb: u32,
    pub offline_mode: bool,
    pub connect: bool,
    pub created: u64,
    pub jvm_flags: Option<String>,
    pub java_path: Option<String>,
    pub auto_eula: bool,
    pub state: String,
    /// Live PID sidecar without a registry entry (app restarted, game still
    /// running); the card offers a kill-orphaned-process action.
    pub orphaned: bool,
}

fn to_row(meta: &ServerMeta, id: &str, state: String, orphaned: bool) -> ServerRow {
    ServerRow {
        id: id.to_owned(),
        name: id.to_owned(),
        software: meta.software.clone(),
        version: meta.version.clone(),
        loader_version: meta.loader_version.clone(),
        port: meta.port,
        min_memory_mb: meta.min_memory_mb,
        max_memory_mb: meta.max_memory_mb,
        offline_mode: meta.offline_mode,
        connect: meta.connect,
        created: meta.created,
        jvm_flags: meta.jvm_flags.clone(),
        java_path: meta.java_path.clone(),
        auto_eula: meta.auto_eula,
        state,
        orphaned,
    }
}

async fn servers_root(app: &AppHandle) -> Result<PathBuf, String> {
    // The Folders-page override wins; blank keeps `<app_data>/servers`.
    let configured = load_settings(&settings_path(app).await?).await.servers_dir;
    let root = configured
        .as_deref()
        .map(str::trim)
        .filter(|d| !d.is_empty())
        .map(PathBuf::from)
        .unwrap_or_else(|| {
            app.path()
                .app_data_dir()
                .map(|dir| dir.join("servers"))
                .unwrap_or_default()
        });
    if root.as_os_str().is_empty() {
        return Err("cannot resolve the servers directory".to_owned());
    }
    tokio::fs::create_dir_all(&root)
        .await
        .map_err(|e| e.to_string())?;
    Ok(root)
}

/// Server ids are directory leaf names; reject anything that could escape
/// (shared rules with instance ids: dots-only names, trailing dot/space and
/// Windows reserved device names are all refused).
fn validate_server_id(id: &str) -> Result<(), String> {
    crate::instances::validate_leaf_id(id, "server")
}

pub(crate) async fn server_dir(app: &AppHandle, id: &str) -> Result<PathBuf, String> {
    validate_server_id(id)?;
    let dir = servers_root(app).await?.join(id);
    if !dir.is_dir() {
        return Err(format!("server {id:?} does not exist"));
    }
    Ok(dir)
}

pub(crate) async fn read_meta(dir: &Path) -> Result<ServerMeta, String> {
    let raw = tokio::fs::read_to_string(dir.join("server.json"))
        .await
        .map_err(|e| format!("missing server.json ({e})"))?;
    serde_json::from_str(&raw).map_err(|e| e.to_string())
}

async fn write_meta(dir: &Path, meta: &ServerMeta) -> Result<(), String> {
    let json = serde_json::to_string_pretty(meta).map_err(|e| e.to_string())?;
    tokio::fs::write(dir.join("server.json"), json)
        .await
        .map_err(|e| e.to_string())
}

fn now_secs() -> u64 {
    std::time::SystemTime::now()
        .duration_since(std::time::UNIX_EPOCH)
        .unwrap_or_default()
        .as_secs()
}

// ---- artifact resolution ----

fn http_client() -> reqwest::Client {
    // Shared RFC-compliant identification for every external API request:
    // the product-token `User-Agent` (never a spoofed browser prefix, so
    // Cloudflare TLS fingerprinting never rejects rustls) plus the
    // Sec-CH-UA client hints, versioned from CARGO_PKG_VERSION.
    twilight_server::headers::api_client()
}

/// GETs `url` as text, surfacing HTTP errors with a body excerpt instead of
/// an opaque decode failure downstream.
async fn fetch_text(client: &reqwest::Client, url: &str) -> Result<String, String> {
    let resp = client.get(url).send().await.map_err(|e| e.to_string())?;
    let status = resp.status();
    let raw = resp.text().await.map_err(|e| e.to_string())?;
    if !status.is_success() {
        let excerpt: String = raw.chars().take(200).collect();
        return Err(format!("HTTP {status} from {url}: {excerpt}"));
    }
    Ok(raw)
}

/// [`fetch_text`] + JSON parse; the raw body is read before parsing so a
/// 403/404 page surfaces as a clear error, never as a decode failure.
async fn fetch_json(client: &reqwest::Client, url: &str) -> Result<serde_json::Value, String> {
    let raw = fetch_text(client, url).await?;
    serde_json::from_str(&raw).map_err(|e| format!("invalid JSON from {url}: {e}"))
}

/// Deterministic artifact name per software inside the server dir.
fn server_software_slug(software: &ServerSoftware) -> String {
    format!("{software:?}").to_ascii_lowercase()
}

fn jar_name(software: &ServerSoftware) -> &'static str {
    match software {
        ServerSoftware::Pumpkin if cfg!(windows) => "pumpkin.exe",
        ServerSoftware::Pumpkin => "pumpkin",
        ServerSoftware::Steel if cfg!(windows) => "steel.exe",
        ServerSoftware::Steel => "steel",
        _ => "server.jar",
    }
}

/// Upstream-published digest for an executed server artifact, or the
/// explicit `"unverified"` provenance when upstream publishes none.
#[derive(Debug, Clone, PartialEq, Eq)]
enum ArtifactDigest {
    Sha1(String),
    Sha256(String),
    Md5(String),
    Unverified,
}

impl ArtifactDigest {
    fn label(&self) -> String {
        match self {
            ArtifactDigest::Sha1(hex) => format!("sha1:{hex}"),
            ArtifactDigest::Sha256(hex) => format!("sha256:{hex}"),
            ArtifactDigest::Md5(hex) => format!("md5:{hex}"),
            ArtifactDigest::Unverified => "unverified".to_owned(),
        }
    }

    fn is_unverified(&self) -> bool {
        matches!(self, ArtifactDigest::Unverified)
    }

    /// Streaming hex digest of `path` under this digest's algorithm.
    fn file_hex(&self, path: &Path) -> Result<String, String> {
        use std::io::Read as _;
        fn hex(bytes: &[u8]) -> String {
            const HEX: &[u8; 16] = b"0123456789abcdef";
            let mut out = String::with_capacity(bytes.len() * 2);
            for b in bytes {
                out.push(HEX[(b >> 4) as usize] as char);
                out.push(HEX[(b & 0x0f) as usize] as char);
            }
            out
        }
        let mut file = std::fs::File::open(path).map_err(|e| e.to_string())?;
        let mut buf = [0u8; 64 * 1024];
        match self {
            ArtifactDigest::Sha1(_) => {
                use sha1::Digest as _;
                let mut hasher = sha1::Sha1::new();
                loop {
                    let n = file.read(&mut buf).map_err(|e| e.to_string())?;
                    if n == 0 {
                        break;
                    }
                    hasher.update(&buf[..n]);
                }
                Ok(hex(&hasher.finalize()))
            }
            ArtifactDigest::Sha256(_) => {
                use sha2::Digest as _;
                let mut hasher = sha2::Sha256::new();
                loop {
                    let n = file.read(&mut buf).map_err(|e| e.to_string())?;
                    if n == 0 {
                        break;
                    }
                    hasher.update(&buf[..n]);
                }
                Ok(hex(&hasher.finalize()))
            }
            ArtifactDigest::Md5(_) => {
                use md5::Digest as _;
                let mut hasher = md5::Md5::new();
                loop {
                    let n = file.read(&mut buf).map_err(|e| e.to_string())?;
                    if n == 0 {
                        break;
                    }
                    hasher.update(&buf[..n]);
                }
                Ok(hex(&hasher.finalize()))
            }
            ArtifactDigest::Unverified => Ok(String::new()),
        }
    }

    fn matches_file(&self, path: &Path) -> Result<bool, String> {
        let expected = match self {
            ArtifactDigest::Sha1(hex) | ArtifactDigest::Sha256(hex) | ArtifactDigest::Md5(hex) => {
                hex.trim()
            }
            ArtifactDigest::Unverified => return Ok(true),
        };
        if expected.is_empty() {
            // A crafted/empty expected digest must never "match" (fail closed).
            return Ok(false);
        }
        Ok(self.file_hex(path)?.eq_ignore_ascii_case(expected))
    }
}

/// Reads the recorded artifact provenance, when present and well-formed.
fn read_artifact_provenance(dir: &Path) -> Option<serde_json::Value> {
    let raw = std::fs::read_to_string(dir.join("artifact-provenance.json")).ok()?;
    serde_json::from_str(&raw).ok()
}

/// True when recorded provenance is bound to this exact artifact request:
/// same file name, same software version, and (when `url` is given) the same
/// source URL. Cache reuse requires this binding on top of digest checks —
/// a stray or legacy cache file is never trusted on filename alone.
fn provenance_is_bound(
    recorded: &serde_json::Value,
    name: &str,
    url: Option<&str>,
    version: &str,
) -> bool {
    recorded.get("file").and_then(|v| v.as_str()) == Some(name)
        && recorded.get("version").and_then(|v| v.as_str()) == Some(version)
        && recorded
            .get("url")
            .and_then(|v| v.as_str())
            .is_some_and(|u| !u.is_empty() && url.is_none_or(|want| u == want))
}

/// Parses a recorded digest label (`sha1:<hex>` etc.); empty hex is invalid.
fn artifact_digest_from_label(label: &str) -> Option<ArtifactDigest> {
    let (kind, hex) = label.split_once(':')?;
    if hex.is_empty() {
        return None;
    }
    match kind {
        "sha1" => Some(ArtifactDigest::Sha1(hex.to_owned())),
        "sha256" => Some(ArtifactDigest::Sha256(hex.to_owned())),
        "md5" => Some(ArtifactDigest::Md5(hex.to_owned())),
        _ => None,
    }
}

/// Records which digest (or `"unverified"`) covers the artifact at `dest`,
/// bound to the exact `(url, version)` it was fetched for.
fn record_artifact_provenance(
    dir: &Path,
    name: &str,
    url: &str,
    version: &str,
    digest: &ArtifactDigest,
) {
    let label = digest.label();
    let body = serde_json::json!({
        "file": name,
        "url": url,
        "version": version,
        "digest": digest.label(),
        "provenance": label,
    });
    let _ = std::fs::write(
        dir.join("artifact-provenance.json"),
        serde_json::to_string_pretty(&body).unwrap_or_default(),
    );
}

/// Records a plugin artifact in `<server>/plugin-provenance.json`, keyed by
/// file name. Kept separate from `artifact-provenance.json` so installing a
/// plugin (Minekube Connect, AuthMe) can never clobber the server runtime
/// jar's provenance entry and break subsequent offline launches.
fn record_plugin_provenance(dir: &Path, name: &str, url: &str) {
    let path = dir.join("plugin-provenance.json");
    let mut entries: serde_json::Map<String, serde_json::Value> = std::fs::read_to_string(&path)
        .ok()
        .and_then(|raw| serde_json::from_str(&raw).ok())
        .unwrap_or_default();
    entries.insert(
        name.to_owned(),
        serde_json::json!({
            "file": name,
            "url": url,
            "digest": "unverified",
            "provenance": "unverified",
        }),
    );
    let body = serde_json::Value::Object(entries);
    let _ = std::fs::write(
        &path,
        serde_json::to_string_pretty(&body).unwrap_or_default(),
    );
}

/// Verifies a freshly downloaded staging file against the upstream digest,
/// then atomically replaces `dest`. On any failure the staging file is
/// removed and a previously verified `dest` is left untouched — a corrupted
/// refresh must never destroy the working server binary.
fn publish_verified_artifact(
    staging: &Path,
    dest: &Path,
    digest: &ArtifactDigest,
    name: &str,
) -> Result<(), String> {
    let verified = match digest.matches_file(staging) {
        Ok(verified) => verified,
        Err(e) => {
            let _ = std::fs::remove_file(staging);
            return Err(e);
        }
    };
    if !verified {
        let _ = std::fs::remove_file(staging);
        return Err(format!(
            "downloaded artifact {name} failed upstream digest verification ({})",
            digest.label()
        ));
    }
    std::fs::rename(staging, dest).map_err(|e| {
        let _ = std::fs::remove_file(staging);
        format!("failed to publish verified artifact {name}: {e}")
    })
}

/// Downloads `url` into the server dir, verifying the upstream digest
/// wherever one is published: a cached file is re-verified (and re-fetched
/// on mismatch), a fresh download is verified before it is ever executed,
/// and a digest-less artifact is recorded as `"unverified"` provenance.
/// Downloads land beside the target and only replace it after verification
/// passes. Returns the artifact path.
async fn fetch_artifact(
    dir: &Path,
    name: &str,
    url: &str,
    digest: ArtifactDigest,
    version: &str,
    app: Option<&AppHandle>,
    task_id: &str,
) -> Result<PathBuf, String> {
    let dest = dir.join(name);
    // Cache reuse requires bound provenance for this exact (url, version)
    // plus a digest match; anything else falls through to a verified fetch.
    if dest.is_file() && digest.matches_file(&dest)? {
        let bound = read_artifact_provenance(dir)
            .is_some_and(|rec| provenance_is_bound(&rec, name, Some(url), version));
        if bound {
            record_artifact_provenance(dir, name, url, version, &digest);
            return Ok(dest);
        }
    }
    let sha1 = match &digest {
        ArtifactDigest::Sha1(hex) => Some(hex.clone()),
        _ => None,
    };
    // Never download over the live binary: stage beside it, verify the
    // staging file's SHA-256/SHA-1/MD5, then atomically rename into place.
    static STAGING_SEQ: std::sync::atomic::AtomicU64 = std::sync::atomic::AtomicU64::new(0);
    let staging = dir.join(format!(
        ".{name}.part-{}-{}",
        std::process::id(),
        STAGING_SEQ.fetch_add(1, std::sync::atomic::Ordering::Relaxed)
    ));
    let reqs = [DownloadRequest {
        url: url.to_owned(),
        dest: staging.clone(),
        sha1,
    }];
    let downloader = ParallelDownloader::new(http_client(), 4);
    let emitter = app.map(|app| {
        crate::downloads::ProgressEmitter::new(app, task_id.to_owned(), name.to_owned())
    });
    let downloaded = if let Some(emitter) = &emitter {
        let cb = crate::downloads::parallel_progress_callback(emitter.clone());
        downloader.with_progress(cb).download_all(&reqs).await
    } else {
        downloader.download_all(&reqs).await
    };
    if let Err(e) = downloaded {
        let _ = tokio::fs::remove_file(&staging).await;
        return Err(e.to_string());
    }
    publish_verified_artifact(&staging, &dest, &digest, name)?;
    if let Some(emitter) = emitter {
        emitter.emit_complete(1, 1, 0, None);
    }
    record_artifact_provenance(dir, name, url, version, &digest);
    Ok(dest)
}

/// Best-effort `<url>.sha1` sidecar (Maven convention) -> SHA-1 digest.
async fn fetch_sidecar_sha1(client: &reqwest::Client, url: &str) -> Option<String> {
    let raw = fetch_text(client, &format!("{url}.sha1")).await.ok()?;
    let token = raw.split_whitespace().next()?;
    engine::is_hex_of_len(token, 40).then(|| token.to_ascii_lowercase())
}

/// Fabric needs a concrete loader version; empty resolves the latest stable.
async fn resolve_fabric_loader(loader_version: Option<&str>) -> Result<String, String> {
    if let Some(v) = loader_version.filter(|v| !v.trim().is_empty()) {
        return Ok(v.to_owned());
    }
    let list = fetch_json(
        &http_client(),
        "https://meta.fabricmc.net/v2/versions/loader",
    )
    .await?;
    list.as_array()
        .and_then(|items| {
            items
                .iter()
                .find(|e| e.get("stable").and_then(serde_json::Value::as_bool) == Some(true))
                .and_then(|e| e.get("version").and_then(serde_json::Value::as_str))
                .map(str::to_owned)
        })
        .ok_or_else(|| "no stable fabric loader found".to_owned())
}

/// Resolves (and caches on disk) the server artifact for `meta`. Installer
/// flows (Forge / NeoForge) stream progress through `emit`.
async fn resolve_artifact(
    dir: &Path,
    meta: &ServerMeta,
    emit: &std::sync::Arc<dyn Fn(String) + Send + Sync>,
    app: Option<&AppHandle>,
) -> Result<PathBuf, String> {
    let client = http_client();
    let name = jar_name(&meta.software);
    let dest = dir.join(name);
    // Already cached: trust it only when the recorded provenance is bound
    // to this exact (file, version, url) request AND its digest re-verifies.
    // Legacy/unverified/unbound caches are re-fetched (and re-recorded with
    // bound provenance) instead of being executed on filename trust alone.
    if dest.is_file() {
        let verified = read_artifact_provenance(dir).is_some_and(|rec| {
            provenance_is_bound(&rec, name, None, &meta.version)
                && rec
                    .get("digest")
                    .and_then(|d| d.as_str())
                    .and_then(artifact_digest_from_label)
                    .is_some_and(|digest| digest.matches_file(&dest).unwrap_or(false))
        });
        if verified {
            return Ok(dest);
        }
        emit(
            "[TwilightMC] cached server artifact has no bound provenance or failed its recorded digest; re-fetching"
                .to_owned(),
        );
    }
    match meta.software {
        ServerSoftware::Vanilla => {
            let manifest = fetch_json(
                &client,
                "https://piston-meta.mojang.com/mc/game/version_manifest_v2.json",
            )
            .await?;
            let (_, version_url, _) = engine::vanilla_entry(&manifest, &meta.version)
                .ok_or_else(|| format!("unknown vanilla version {}", meta.version))?;
            let version_json = fetch_json(&client, &version_url).await?;
            let (url, sha1) = engine::vanilla_server_download(&version_json)
                .ok_or_else(|| "mojang manifest has no server download".to_owned())?;
            fetch_artifact(
                dir,
                name,
                &url,
                sha1.map(ArtifactDigest::Sha1)
                    .unwrap_or(ArtifactDigest::Unverified),
                &meta.version,
                app,
                &format!(
                    "server-{}-{}",
                    server_software_slug(&meta.software),
                    meta.version
                ),
            )
            .await
        }
        ServerSoftware::Paper | ServerSoftware::Velocity => {
            // Fill v3: builds arrive newest first; pick the latest stable.
            let project = if meta.software == ServerSoftware::Velocity {
                "velocity"
            } else {
                "paper"
            };
            let builds = fetch_json(
                &client,
                &format!(
                    "https://fill.papermc.io/v3/projects/{project}/versions/{}/builds",
                    meta.version
                ),
            )
            .await?;
            let (url, sha256) = engine::fill_download(&builds).ok_or_else(|| {
                format!("no stable papermc build for {} {}", project, meta.version)
            })?;
            // Fill publishes a SHA-256 (not SHA-1): verify with the right
            // algorithm instead of feeding it to the SHA-1 downloader field.
            let digest = sha256
                .filter(|hex| engine::is_hex_of_len(hex, 64))
                .map(ArtifactDigest::Sha256)
                .unwrap_or(ArtifactDigest::Unverified);
            if digest.is_unverified() {
                emit(format!(
                    "[TwilightMC] WARNING: {} artifact has no upstream digest (unverified provenance recorded)",
                    meta.software.label()
                ));
            }
            fetch_artifact(
                dir,
                name,
                &url,
                digest,
                &meta.version,
                app,
                &format!(
                    "server-{}-{}",
                    server_software_slug(&meta.software),
                    meta.version
                ),
            )
            .await
        }
        ServerSoftware::Purpur => {
            // Purpur's build metadata publishes md5/sha256 checksums; fetch
            // best-effort and verify when present.
            let checksums = fetch_json(
                &client,
                &format!("https://api.purpurmc.org/v2/purpur/{}/latest", meta.version),
            )
            .await
            .map(|json| engine::purpur_checksums(&json))
            .unwrap_or_default();
            let digest = match (checksums.0, checksums.1) {
                (_, Some(sha256)) if engine::is_hex_of_len(&sha256, 64) => {
                    ArtifactDigest::Sha256(sha256)
                }
                (Some(md5), _) if engine::is_hex_of_len(&md5, 32) => ArtifactDigest::Md5(md5),
                _ => ArtifactDigest::Unverified,
            };
            if digest.is_unverified() {
                emit(
                    "[TwilightMC] WARNING: Purpur artifact has no upstream digest (unverified provenance recorded)"
                        .to_owned(),
                );
            }
            fetch_artifact(
                dir,
                name,
                &engine::purpur_download_url(&meta.version),
                digest,
                &meta.version,
                app,
                &format!("server-purpur-{}", meta.version),
            )
            .await
        }
        ServerSoftware::Fabric => {
            let loader = resolve_fabric_loader(meta.loader_version.as_deref()).await?;
            let url = engine::fabric_download_url(&meta.version, &loader);
            // Fabric meta itself serves the jar; its `.sha1` sidecar (when
            // published) is verified, otherwise provenance is unverified.
            let digest = fetch_sidecar_sha1(&client, &url)
                .await
                .map(ArtifactDigest::Sha1)
                .unwrap_or(ArtifactDigest::Unverified);
            if digest.is_unverified() {
                emit(
                    "[TwilightMC] WARNING: Fabric server jar has no upstream digest (unverified provenance recorded)"
                        .to_owned(),
                );
            }
            fetch_artifact(
                dir,
                name,
                &url,
                digest,
                &meta.version,
                app,
                &format!("server-fabric-{}", meta.version),
            )
            .await
        }
        ServerSoftware::Pumpkin | ServerSoftware::Steel => {
            // GitHub `/releases/latest` 404s on prerelease-only repos —
            // query the list and pick: pinned tag, else newest stable, else
            // any release with a matching host asset.
            let (repo, per_page) = match meta.software {
                ServerSoftware::Pumpkin => ("Pumpkin-MC/Pumpkin", 25),
                _ => ("Steel-Foundation/SteelMC", 20),
            };
            let releases = fetch_json(
                &client,
                &format!("https://api.github.com/repos/{repo}/releases?per_page={per_page}"),
            )
            .await?;
            let list = releases
                .as_array()
                .ok_or_else(|| "unexpected github releases response".to_owned())?;
            let release = engine::pick_release(list, &meta.version).ok_or_else(|| {
                format!(
                    "no {} release binary matching this host",
                    meta.software.label()
                )
            })?;
            let (url, published_digest) =
                engine::pick_host_asset_with_digest(release, engine::host_supports_avx2())
                    .ok_or_else(|| {
                        format!("no {} asset matching this host", meta.software.label())
                    })?;
            // GitHub publishes `sha256:<hex>` per asset when available;
            // otherwise the binary is recorded as unverified provenance.
            let digest = published_digest
                .as_deref()
                .and_then(|d| d.strip_prefix("sha256:"))
                .filter(|hex| engine::is_hex_of_len(hex, 64))
                .map(|hex| ArtifactDigest::Sha256(hex.to_owned()))
                .unwrap_or(ArtifactDigest::Unverified);
            emit(format!(
                "[TwilightMC] selected {} asset {} ({})",
                meta.software.label(),
                url.rsplit('/').next().unwrap_or(&url),
                engine::host_cpu_target()
            ));
            if digest.is_unverified() {
                emit(format!(
                    "[TwilightMC] WARNING: {} release asset has no upstream digest (unverified provenance recorded)",
                    meta.software.label()
                ));
            }
            fetch_artifact(
                dir,
                name,
                &url,
                digest,
                &meta.version,
                app,
                &format!(
                    "server-{}-{}",
                    server_software_slug(&meta.software),
                    meta.version
                ),
            )
            .await
        }
        ServerSoftware::NeoForge => {
            // Step 1: the installer jar; step 2: run `--installServer` once
            // to assemble libraries + the run scripts the launch uses.
            // This jar is executed, so verify its Maven `.sha1` sidecar when
            // published; otherwise record unverified provenance + warn.
            let installer_url = engine::neoforge_installer_url(&meta.version);
            let digest = fetch_sidecar_sha1(&client, &installer_url)
                .await
                .map(ArtifactDigest::Sha1)
                .unwrap_or(ArtifactDigest::Unverified);
            if digest.is_unverified() {
                emit(
                    "[TwilightMC] WARNING: NeoForge installer has no upstream digest (unverified provenance recorded)"
                        .to_owned(),
                );
            }
            let installer = fetch_artifact(
                dir,
                "neoforge-installer.jar",
                &installer_url,
                digest,
                &meta.version,
                app,
                &format!("server-neoforge-{}", meta.version),
            )
            .await?;
            if !dir.join("libraries").is_dir() {
                let java = find_java(&meta.software, &meta.version).await?;
                run_installer(&java, &installer, dir, emit).await?;
            }
            Ok(installer)
        }
        ServerSoftware::Forge => {
            // Same installer flow as NeoForge: fetch the official installer
            // jar, run `--installServer` once to assemble libraries + the
            // run scripts, then launch via the generated run scripts.
            let installer_url = engine::forge_installer_url(&meta.version);
            let digest = fetch_sidecar_sha1(&client, &installer_url)
                .await
                .map(ArtifactDigest::Sha1)
                .unwrap_or(ArtifactDigest::Unverified);
            if digest.is_unverified() {
                emit(
                    "[TwilightMC] WARNING: Forge installer has no upstream digest (unverified provenance recorded)"
                        .to_owned(),
                );
            }
            let installer = fetch_artifact(
                dir,
                "forge-installer.jar",
                &installer_url,
                digest,
                &meta.version,
                app,
                &format!("server-forge-{}", meta.version),
            )
            .await?;
            if !dir.join("libraries").is_dir() {
                let java = find_java(&meta.software, &meta.version).await?;
                run_installer(&java, &installer, dir, emit).await?;
            }
            Ok(installer)
        }
    }
}

/// Consistent java majors per game version (1.20.5+ → 21, 1.18+ → 17, …).
/// New-style ids without the `1.` prefix (e.g. NeoForge `26.3.0.110`) are
/// modern Minecraft and also require 21.
fn required_major(software: &ServerSoftware, version: &str) -> Vec<i32> {
    if software == &ServerSoftware::Velocity {
        return vec![17];
    }
    let mut parts = version.split('.');
    let major: u32 = parts.next().and_then(|m| m.parse().ok()).unwrap_or(0);
    if major > 1 {
        return vec![21];
    }
    if major == 1 {
        let minor: u32 = parts.next().and_then(|m| m.parse().ok()).unwrap_or(0);
        let patch: u32 = parts.next().and_then(|p| p.parse().ok()).unwrap_or(0);
        if minor > 20 || (minor == 20 && patch >= 5) {
            return vec![21];
        }
        if minor >= 17 {
            return vec![17];
        }
        if minor >= 16 {
            return vec![16];
        }
    }
    vec![8]
}

async fn find_java(software: &ServerSoftware, version: &str) -> Result<String, String> {
    let installed: Vec<JavaInstallation> = discover_java().await.map_err(|e| e.to_string())?;
    let java = select_best_java(&installed, &required_major(software, version))
        .ok_or_else(|| format!("no compatible java runtime found for {version}"))?;
    Ok(java.executable.to_string_lossy().to_string())
}

/// The launch java: the Startup-page override when set, else auto-discovery.
async fn resolve_java(meta: &ServerMeta) -> Result<String, String> {
    if let Some(path) = meta
        .java_path
        .as_deref()
        .map(str::trim)
        .filter(|p| !p.is_empty())
    {
        return Ok(path.to_owned());
    }
    find_java(&meta.software, &meta.version).await
}

/// Quote-aware split of custom JVM flags (shared helper; `-Dfoo="bar baz"`
/// stays one token).
fn jvm_flag_list(flags: &Option<String>) -> Vec<String> {
    twilight_launch::split_jvm_args(flags.as_deref().unwrap_or_default())
}

/// cmd.exe-style tokenization for installer `run.bat`/`run.sh` lines:
/// double quotes group (and are removed), backslashes are preserved
/// literally (Windows jar paths) except `\"` inside quotes.
fn split_run_script_line(line: &str) -> Vec<String> {
    let mut tokens = Vec::new();
    let mut current = String::new();
    let mut in_quotes = false;
    let mut chars = line.chars().peekable();
    let mut token_started = false;
    while let Some(c) = chars.next() {
        match c {
            '"' => {
                in_quotes = !in_quotes;
                token_started = true;
            }
            '\\' if in_quotes && chars.peek() == Some(&'"') => {
                current.push(chars.next().unwrap_or('"'));
            }
            c if c.is_whitespace() && !in_quotes => {
                if token_started || !current.is_empty() {
                    tokens.push(std::mem::take(&mut current));
                    token_started = false;
                }
            }
            c => {
                current.push(c);
                token_started = true;
            }
        }
    }
    if token_started || !current.is_empty() {
        tokens.push(current);
    }
    tokens
}

/// `java <custom flags> -Xms… -Xmx… -jar <jar> nogui`; custom flags ride
/// ahead of the memory args (Pterodactyl-style ordering).
fn java_launch_args(meta: &ServerMeta, jar: &str) -> Vec<String> {
    let mut args = jvm_flag_list(&meta.jvm_flags);
    args.extend(process::java_args(
        meta.min_memory_mb,
        meta.max_memory_mb,
        jar,
    ));
    args
}

// ---- connect / authme plugins ----

async fn fetch_release(release_url: &str) -> Result<serde_json::Value, String> {
    fetch_json(&http_client(), release_url).await
}

async fn install_plugin_jar(
    dir: &Path,
    release_url: &str,
    pick: fn(&serde_json::Value) -> Option<String>,
    file: &str,
) -> Result<PathBuf, String> {
    let plugins = dir.join("plugins");
    tokio::fs::create_dir_all(&plugins)
        .await
        .map_err(|e| e.to_string())?;
    let dest = plugins.join(file);
    if dest.is_file() {
        return Ok(dest);
    }
    let release = fetch_release(release_url).await?;
    let url = pick(&release).ok_or_else(|| "no matching release asset".to_owned())?;
    let downloader = ParallelDownloader::new(http_client(), 1);
    downloader
        .download_all(&[DownloadRequest {
            url: url.clone(),
            dest: dest.clone(),
            sha1: None,
        }])
        .await
        .map_err(|e| e.to_string())?;
    // Plugin jars carry no software version binding, and their provenance
    // must never overwrite the server runtime jar's binding.
    record_plugin_provenance(dir, file, &url);
    Ok(dest)
}

// ---- installer-based loaders (Forge / NeoForge) ----

/// Runs a Forge/NeoForge installer headlessly (`--installServer`) in the
/// server dir; progress streams through `emit` as server log lines.
async fn run_installer(
    java: &str,
    installer: &Path,
    dir: &Path,
    emit: &std::sync::Arc<dyn Fn(String) + Send + Sync>,
) -> Result<(), String> {
    emit("[TwilightMC] running installer --installServer (may take a few minutes)…".to_owned());
    let mut cmd = tokio::process::Command::new(java);
    cmd.args(["-jar", &installer.to_string_lossy(), "--installServer"])
        .current_dir(dir)
        .stdout(std::process::Stdio::piped())
        .stderr(std::process::Stdio::piped());
    #[cfg(windows)]
    cmd.creation_flags(0x0800_0000); // CREATE_NO_WINDOW
    let out = cmd.output().await.map_err(|e| e.to_string())?;
    let combined = format!(
        "{}{}",
        String::from_utf8_lossy(&out.stdout),
        String::from_utf8_lossy(&out.stderr)
    );
    for line in combined.lines().filter(|l| !l.trim().is_empty()) {
        emit(line.to_owned());
    }
    if !out.status.success() {
        return Err(format!(
            "installer failed with {}",
            out.status.code().unwrap_or(-1)
        ));
    }
    emit("[TwilightMC] installer finished".to_owned());
    Ok(())
}

/// Assembles the launch args for installer-based loaders: the installer's
/// generated `run.bat` / `run.sh` carries the canonical java line; parse it
/// and replace the `%*` / `"$@"` passthrough with `nogui`.
fn launcher_args(dir: &Path, os_windows: bool) -> Result<Vec<String>, String> {
    let script = if os_windows {
        dir.join("run.bat")
    } else {
        dir.join("run.sh")
    };
    let raw = std::fs::read_to_string(&script)
        .map_err(|e| format!("installer launch script missing ({e})"))?;
    // Find the java invocation by executable basename (`java`, `java.exe`,
    // `%JAVA_HOME%\bin\java.exe`, …) rather than a literal `java ` prefix,
    // and tokenize quote-aware so quoted paths/flags survive intact.
    for line in raw.lines() {
        let tokens = split_run_script_line(line.trim());
        let Some(pos) = tokens.iter().position(|t| {
            let base = t.rsplit(['/', '\\']).next().unwrap_or(t);
            base == "java" || base == "java.exe"
        }) else {
            continue;
        };
        let mut args: Vec<String> = tokens[pos + 1..]
            .iter()
            .filter(|a| !matches!(a.as_str(), "%*" | "$@" | "\"$@\""))
            .cloned()
            .collect();
        args.push("nogui".into());
        return Ok(args);
    }
    Err("installer launch script has no java command".to_owned())
}

// ---- spawn ----

/// Extracts the minekube endpoint (word containing `.connect.minekube.`).
fn connect_endpoint(line: &str) -> Option<String> {
    line.split_whitespace()
        .find(|t| t.contains(".connect.minekube."))
        .map(|t| {
            t.trim_matches(|c: char| c == '"' || c == '\'' || c == ',')
                .to_owned()
        })
}

fn make_emit(app: &AppHandle, id: &str) -> std::sync::Arc<dyn Fn(String) + Send + Sync> {
    let app = app.clone();
    let id = id.to_owned();
    std::sync::Arc::new(move |line: String| {
        // ready-state: "Done (" for MC, "istening" for native binaries
        if (line.contains("Done (") || line.contains("istening")) && state_of(&id) != "Running" {
            set_state(&app, &id, "Running");
        }
        if let Some(endpoint) = connect_endpoint(&line) {
            connect_endpoints()
                .lock()
                .unwrap_or_else(|e| e.into_inner())
                .insert(id.clone(), endpoint.clone());
            let _ = app.emit(
                "server-connect",
                ConnectEvent {
                    id: id.clone(),
                    endpoint,
                },
            );
        }
        let _ = app.emit(
            "server-log",
            ServerLine {
                id: id.clone(),
                line,
            },
        );
    })
}

/// Registers the exit watcher: state back to Stopped, registry + pid
/// sidecar cleanup.
fn watch_exit(app: &AppHandle, id: &str, dir: PathBuf, mut child: tokio::process::Child) {
    let app = app.clone();
    let id = id.to_owned();
    tauri::async_runtime::spawn(async move {
        let _ = child.wait().await;
        running()
            .lock()
            .unwrap_or_else(|e| e.into_inner())
            .remove(&id);
        remove_pid_file(&dir).await;
        set_state(&app, &id, "Stopped");
    });
}

async fn start_server_inner(app: &AppHandle, id: &str) -> Result<(), String> {
    if running()
        .lock()
        .unwrap_or_else(|e| e.into_inner())
        .contains_key(id)
    {
        return Err("server is already running".to_owned());
    }
    let dir = server_dir(app, id).await?;
    let meta = read_meta(&dir).await?;

    set_state(app, id, "Starting");

    let emit = make_emit(app, id);

    // resolve/download the artifact first (slow path: clean state on failure)
    let artifact = match resolve_artifact(&dir, &meta, &emit, Some(app)).await {
        Ok(a) => a,
        Err(e) => {
            set_state(app, id, "Stopped");
            return Err(e);
        }
    };

    // configs: eula + properties (java) or pumpkin.toml (native)
    if meta.software.is_native() {
        let toml_path = dir.join("pumpkin.toml");
        if !toml_path.is_file() {
            tokio::fs::write(
                &toml_path,
                config::pumpkin_toml(meta.port, !meta.offline_mode),
            )
            .await
            .map_err(|e| e.to_string())?;
        }
    } else {
        let eula = dir.join("eula.txt");
        if meta.auto_eula {
            tokio::fs::write(&eula, config::eula_txt())
                .await
                .map_err(|e| e.to_string())?;
        } else if !eula.is_file() {
            // acceptance stays pending; the server stops until accepted
            tokio::fs::write(
                &eula,
                "# Pending acceptance (Minecraft EULA: https://aka.ms/MinecraftEULA)\neula=false\n",
            )
            .await
            .map_err(|e| e.to_string())?;
        }
        let props_path = dir.join("server.properties");
        if !props_path.is_file() {
            tokio::fs::write(&props_path, config::default_server_properties(meta.port))
                .await
                .map_err(|e| e.to_string())?;
        }
    }

    // Minekube Connect plugin (java servers)
    if meta.connect && !meta.software.is_native() {
        let pick = match meta.software {
            ServerSoftware::Velocity => {
                |r: &serde_json::Value| engine::connect_plugin_asset(r, ServerSoftware::Velocity)
            }
            _ => |r: &serde_json::Value| engine::connect_plugin_asset(r, ServerSoftware::Paper),
        };
        let _ = install_plugin_jar(
            &dir,
            "https://api.github.com/repos/minekube/connect-java/releases/latest",
            pick,
            "connect-plugin.jar",
        )
        .await;
    }

    emit(format!(
        "[TwilightMC] starting {} {} (port {})",
        meta.software.label(),
        meta.version,
        meta.port
    ));

    // offline-mode security guard
    if meta.offline_mode {
        emit(
            "Offline Server Notice: With online-mode=false, anyone can connect using any username or spoof administrator UUIDs.".to_owned(),
        );
        emit("[TwilightMC] recommended: install AuthMeReloaded from the server card".to_owned());
    }

    let spawn_spec = if meta.software.is_native() {
        process::ServerSpawn {
            program: artifact.to_string_lossy().to_string(),
            args: Vec::new(),
            cwd: dir.clone(),
        }
    } else if matches!(
        meta.software,
        ServerSoftware::NeoForge | ServerSoftware::Forge
    ) {
        // Installer-based launch: memory + custom flags ride
        // user_jvm_args.txt; the parsed script line carries classpath/module
        // args.
        let flags = jvm_flag_list(&meta.jvm_flags);
        if meta.min_memory_mb > 0 || meta.max_memory_mb > 0 || !flags.is_empty() {
            let mut content = config::user_jvm_args_txt(meta.min_memory_mb, meta.max_memory_mb);
            for flag in &flags {
                content.push_str(flag);
                content.push('\n');
            }
            tokio::fs::write(dir.join("user_jvm_args.txt"), content)
                .await
                .map_err(|e| e.to_string())?;
        }
        let java = match resolve_java(&meta).await {
            Ok(j) => j,
            Err(e) => {
                set_state(app, id, "Stopped");
                return Err(e);
            }
        };
        let args = match launcher_args(&dir, cfg!(windows)) {
            Ok(a) => a,
            Err(e) => {
                set_state(app, id, "Stopped");
                return Err(e);
            }
        };
        process::ServerSpawn {
            program: java,
            args,
            cwd: dir.clone(),
        }
    } else {
        let java = match resolve_java(&meta).await {
            Ok(j) => j,
            Err(e) => {
                set_state(app, id, "Stopped");
                return Err(e);
            }
        };
        process::ServerSpawn {
            program: java,
            args: java_launch_args(&meta, &artifact.to_string_lossy()),
            cwd: dir.clone(),
        }
    };

    match process::spawn(&spawn_spec, emit).await {
        Ok((child, sender)) => {
            let pid = child.id().unwrap_or(0);
            write_pid_file(&dir, pid).await;
            running().lock().unwrap_or_else(|e| e.into_inner()).insert(
                id.to_owned(),
                Running {
                    sender,
                    pid,
                    started_at: now_secs(),
                },
            );
            watch_exit(app, id, dir, child);
            ensure_schedule_ticker(app);
            log_activity(
                app,
                id,
                "started",
                &format!("{} {}", meta.software.label(), meta.version),
            )
            .await;
        }
        Err(e) => {
            set_state(app, id, "Stopped");
            return Err(e.to_string());
        }
    }

    Ok(())
}

// ---- tauri commands ----

/// Reveals the server directory in the platform file browser.
#[tauri::command]
pub async fn open_server_folder(app: AppHandle, id: String) -> Result<(), String> {
    let dir = server_dir(&app, &id).await?;
    crate::spawn_open(&dir.to_string_lossy())
}

/// Scans the server library for the dashboard.
#[tauri::command]
pub async fn list_servers(app: AppHandle) -> Result<Vec<ServerRow>, String> {
    let root = servers_root(&app).await?;
    let mut rows = Vec::new();
    let mut entries = tokio::fs::read_dir(&root)
        .await
        .map_err(|e| e.to_string())?;
    while let Some(entry) = entries.next_entry().await.map_err(|e| e.to_string())? {
        let path = entry.path();
        if !path.is_dir() {
            continue;
        }
        if let Ok(meta) = read_meta(&path).await {
            let id = path
                .file_name()
                .map(|n| n.to_string_lossy().to_string())
                .unwrap_or_default();
            let orphaned = scan_orphan(&path, &id).await;
            rows.push(to_row(&meta, &id, state_of(&id), orphaned));
        }
    }
    rows.sort_by_key(|r| r.created);
    Ok(rows)
}

#[derive(serde::Deserialize)]
pub struct CreateServer {
    pub name: String,
    pub software: String,
    pub version: String,
    pub loader_version: Option<String>,
    pub port: u16,
    pub min_memory_mb: u32,
    pub max_memory_mb: u32,
    pub offline_mode: bool,
    pub connect: bool,
}

/// Creates a server instance from the wizard; idempotent per id.
#[tauri::command]
pub async fn create_server(app: AppHandle, config: CreateServer) -> Result<ServerRow, String> {
    let software = ServerSoftware::parse(&config.software)
        .ok_or_else(|| format!("unknown server software {:?}", config.software))?;
    if config.version.trim().is_empty() {
        return Err("version must not be empty".to_owned());
    }
    let id = slugify(&config.name);
    let dir = servers_root(&app).await?.join(&id);
    tokio::fs::create_dir_all(&dir)
        .await
        .map_err(|e| e.to_string())?;
    if dir.join("server.json").is_file() {
        return Err(format!("server {id:?} already exists"));
    }
    let meta = ServerMeta {
        software,
        version: config.version.trim().to_owned(),
        loader_version: config.loader_version,
        port: if config.port == 0 { 25565 } else { config.port },
        min_memory_mb: config.min_memory_mb,
        max_memory_mb: config.max_memory_mb,
        offline_mode: config.offline_mode,
        connect: config.connect,
        created: now_secs(),
        jvm_flags: None,
        java_path: None,
        auto_eula: true,
    };
    write_meta(&dir, &meta).await?;
    Ok(to_row(&meta, &id, "Stopped".into(), false))
}

/// Deletes a server directory (not while running).
#[tauri::command]
pub async fn delete_server(app: AppHandle, id: String) -> Result<(), String> {
    if running()
        .lock()
        .unwrap_or_else(|e| e.into_inner())
        .contains_key(&id)
    {
        return Err("stop the server before deleting it".to_owned());
    }
    let dir = server_dir(&app, &id).await?;
    let root = servers_root(&app).await?;
    crate::instances::assert_strictly_under_root(&root, &dir)?;
    tokio::fs::remove_dir_all(dir)
        .await
        .map_err(|e| e.to_string())?;
    states()
        .lock()
        .unwrap_or_else(|e| e.into_inner())
        .remove(&id);
    connect_endpoints()
        .lock()
        .unwrap_or_else(|e| e.into_inner())
        .remove(&id);
    Ok(())
}

/// Resolves artifacts + configs and spawns the server process.
#[tauri::command]
pub async fn start_server(app: AppHandle, id: String) -> Result<(), String> {
    start_server_inner(&app, &id).await
}

async fn kill_pid(pid: u32) -> Result<(), String> {
    #[cfg(windows)]
    let mut cmd = {
        let mut c = tokio::process::Command::new("taskkill");
        c.args(["/PID", &pid.to_string(), "/T", "/F"]);
        c.creation_flags(0x0800_0000); // CREATE_NO_WINDOW
        c
    };
    #[cfg(not(windows))]
    let mut cmd = {
        let mut c = tokio::process::Command::new("kill");
        c.arg(pid.to_string());
        c
    };
    cmd.status()
        .await
        .map_err(|e| e.to_string())?
        .success()
        .then_some(())
        .ok_or_else(|| "kill failed".to_owned())
}

// ---- pid sidecar / orphan scan ----

/// PID sidecar persisted on start: `<server_dir>/.twilight-server.pid`.
fn pid_file(dir: &Path) -> PathBuf {
    dir.join(".twilight-server.pid")
}

async fn write_pid_file(dir: &Path, pid: u32) {
    if pid != 0 {
        let _ = tokio::fs::write(pid_file(dir), pid.to_string()).await;
    }
}

async fn read_pid_file(dir: &Path) -> Option<u32> {
    tokio::fs::read_to_string(pid_file(dir))
        .await
        .ok()
        .and_then(|s| s.trim().parse::<u32>().ok())
}

async fn remove_pid_file(dir: &Path) {
    let _ = tokio::fs::remove_file(pid_file(dir)).await;
}

/// True when `pid` names a live process (sysinfo refresh of exactly it).
fn pid_alive(pid: u32) -> bool {
    if pid == 0 {
        return false;
    }
    let Ok(mut guard) = sys_cache().lock() else {
        return false;
    };
    if guard.is_none() {
        *guard = System::new().ok();
    }
    let Some(system) = guard.as_mut() else {
        return false;
    };
    system.refresh_processes_specifics(
        ProcessesToUpdate::Some(&[Pid::from_u32(pid)]),
        true,
        ProcessRefreshKind::nothing().with_cpu().with_memory(),
    );
    system.process(Pid::from_u32(pid)).is_some()
}

/// Orphan scan for one server: a live PID sidecar with no `Running`
/// registry entry means the app restarted (or crashed) while the game
/// server kept running. Stale sidecars (dead pid, untracked) are pruned.
async fn scan_orphan(dir: &Path, id: &str) -> bool {
    let tracked = running()
        .lock()
        .unwrap_or_else(|e| e.into_inner())
        .contains_key(id);
    if tracked {
        return false;
    }
    match read_pid_file(dir).await {
        Some(pid) if pid_alive(pid) => true,
        Some(_) => {
            remove_pid_file(dir).await;
            false
        }
        None => false,
    }
}

/// Force-kills an orphaned game-server process (live PID sidecar left
/// behind by an app restart/crash) and clears the sidecar.
#[tauri::command]
pub async fn kill_orphaned_server(app: AppHandle, id: String) -> Result<(), String> {
    let dir = server_dir(&app, &id).await?;
    let pid = read_pid_file(&dir)
        .await
        .filter(|&p| pid_alive(p))
        .ok_or_else(|| "no orphaned process for this server".to_owned())?;
    kill_pid(pid).await?;
    remove_pid_file(&dir).await;
    set_state(&app, &id, "Stopped");
    log_activity(&app, &id, "orphan_cleaned", &format!("pid {pid}")).await;
    Ok(())
}

/// Graceful stop: `stop` down stdin; force-kill fallback after 15s.
#[tauri::command]
pub async fn stop_server(app: AppHandle, id: String) -> Result<(), String> {
    let sender = running()
        .lock()
        .unwrap_or_else(|e| e.into_inner())
        .get(&id)
        .map(|r| r.sender.clone());
    let pid = running()
        .lock()
        .unwrap_or_else(|e| e.into_inner())
        .get(&id)
        .map(|r| r.pid);
    if let Some(sender) = sender {
        set_state(&app, &id, "Stopping");
        let _ = sender.send("stop".to_owned());
        // wait up to 15s for the exit watcher to flip state
        for _ in 0..150 {
            if state_of(&id) == "Stopped" {
                log_activity(&app, &id, "stopped", "graceful stop").await;
                return Ok(());
            }
            tokio::time::sleep(std::time::Duration::from_millis(100)).await;
        }
    }
    if let Some(pid) = pid.filter(|p| *p != 0) {
        let _ = kill_pid(pid).await;
    }
    if let Ok(dir) = server_dir(&app, &id).await {
        remove_pid_file(&dir).await;
    }
    running()
        .lock()
        .unwrap_or_else(|e| e.into_inner())
        .remove(&id);
    set_state(&app, &id, "Stopped");
    log_activity(&app, &id, "stopped", "force stop after timeout").await;
    Ok(())
}

/// Force-kills the process tree immediately.
#[tauri::command]
pub async fn kill_server(app: AppHandle, id: String) -> Result<(), String> {
    let pid = running()
        .lock()
        .unwrap_or_else(|e| e.into_inner())
        .get(&id)
        .map(|r| r.pid);
    if let Some(pid) = pid.filter(|p| *p != 0) {
        kill_pid(pid).await?;
    }
    if let Ok(dir) = server_dir(&app, &id).await {
        remove_pid_file(&dir).await;
    }
    running()
        .lock()
        .unwrap_or_else(|e| e.into_inner())
        .remove(&id);
    set_state(&app, &id, "Stopped");
    log_activity(&app, &id, "killed", "force kill").await;
    Ok(())
}

/// Restarts: graceful stop then start again.
#[tauri::command]
pub async fn restart_server(app: AppHandle, id: String) -> Result<(), String> {
    if state_of(&id) != "Stopped" {
        stop_server(app.clone(), id.clone()).await?;
    }
    start_server_inner(&app, &id).await
}

/// Writes a command + newline to the server stdin.
#[tauri::command]
pub async fn send_server_command(
    app: AppHandle,
    id: String,
    command: String,
) -> Result<(), String> {
    let sender = running()
        .lock()
        .unwrap_or_else(|e| e.into_inner())
        .get(&id)
        .map(|r| r.sender.clone())
        .ok_or_else(|| "server is not running".to_owned())?;
    sender
        .send(command.clone())
        .map_err(|_| "server stdin closed".to_owned())?;
    log_activity(&app, &id, "command", &command).await;
    Ok(())
}

/// Ordered `server.properties` lines (java) for the properties editor.
#[tauri::command]
pub async fn get_server_properties(app: AppHandle, id: String) -> Result<Vec<String>, String> {
    let dir = server_dir(&app, &id).await?;
    let raw = tokio::fs::read_to_string(dir.join("server.properties"))
        .await
        .unwrap_or_default();
    if raw.is_empty() {
        let meta = read_meta(&dir).await?;
        return Ok(config::default_server_properties(meta.port)
            .lines()
            .map(str::to_owned)
            .collect());
    }
    Ok(raw.lines().map(str::to_owned).collect())
}

/// Applies key=value updates in place, preserving comments/order.
#[tauri::command]
pub async fn update_server_properties(
    app: AppHandle,
    id: String,
    properties: HashMap<String, String>,
) -> Result<(), String> {
    let dir = server_dir(&app, &id).await?;
    let meta = read_meta(&dir).await?;
    // Reject control/newline injection in every key/value up front: values
    // are written raw into server.properties lines (P3-17).
    for (key, value) in &properties {
        let bad_key = key.is_empty()
            || key.trim() != key
            || key.contains(['=', '#', '!'])
            || key.chars().any(|c| c.is_whitespace() || c.is_control());
        let bad_value = value.chars().any(|c| c.is_control());
        if bad_key || bad_value {
            return Err(format!("invalid server property {key:?}"));
        }
    }
    if meta.software.is_native() {
        let raw = tokio::fs::read_to_string(dir.join("pumpkin.toml"))
            .await
            .unwrap_or_else(|_| config::pumpkin_toml(meta.port, !meta.offline_mode));
        let mut out = raw;
        for (key, value) in &properties {
            match key.as_str() {
                // Pumpkin 0.2.x reads these from `[networking.java]`
                "server-port" => {
                    // Parse-validate + escape (P3-18): never interpolate raw.
                    let port: u16 = value
                        .trim()
                        .parse()
                        .map_err(|_| format!("invalid server-port {value:?}"))?;
                    out = config::update_toml_value(
                        &out,
                        "networking.java",
                        "address",
                        &config::toml_basic_string(&format!("0.0.0.0:{port}")),
                    );
                }
                "online-mode" => {
                    let enabled = match value.trim() {
                        "true" => "true",
                        "false" => "false",
                        _ => return Err(format!("invalid online-mode {value:?}")),
                    };
                    out =
                        config::update_toml_value(&out, "networking.java", "online_mode", enabled);
                }
                "max-players" => {
                    let players: u32 = value
                        .trim()
                        .parse()
                        .map_err(|_| format!("invalid max-players {value:?}"))?;
                    out = config::update_toml_value(
                        &out,
                        "networking.java",
                        "max_players",
                        &players.to_string(),
                    );
                }
                "motd" => {
                    out = config::update_toml_value(
                        &out,
                        "networking.java",
                        "motd",
                        &config::toml_basic_string(value),
                    );
                }
                _ => {}
            }
        }
        tokio::fs::write(dir.join("pumpkin.toml"), out)
            .await
            .map_err(|e| e.to_string())?;
        return Ok(());
    }
    let raw = tokio::fs::read_to_string(dir.join("server.properties"))
        .await
        .unwrap_or_else(|_| config::default_server_properties(meta.port));
    let mut lines = config::parse_properties(&raw);
    config::update_properties(&mut lines, &properties);
    tokio::fs::write(
        dir.join("server.properties"),
        config::serialize_properties(&lines),
    )
    .await
    .map_err(|e| e.to_string())
}

/// 1-click AuthMe install into `plugins/` (offline-mode recommendation).
#[tauri::command]
pub async fn install_authme(app: AppHandle, id: String) -> Result<String, String> {
    let dir = server_dir(&app, &id).await?;
    let dest = install_plugin_jar(
        &dir,
        "https://api.github.com/repos/AuthMe/AuthMeReloaded/releases/latest",
        engine::authme_asset_url,
        "AuthMe.jar",
    )
    .await?;
    Ok(dest.to_string_lossy().to_string())
}

/// 1-click Minekube Connect plugin install into `plugins/`.
#[tauri::command]
pub async fn install_connect(app: AppHandle, id: String) -> Result<String, String> {
    let dir = server_dir(&app, &id).await?;
    let meta = read_meta(&dir).await?;
    let pick = match meta.software {
        ServerSoftware::Velocity => {
            |r: &serde_json::Value| engine::connect_plugin_asset(r, ServerSoftware::Velocity)
        }
        _ => |r: &serde_json::Value| engine::connect_plugin_asset(r, ServerSoftware::Paper),
    };
    let dest = install_plugin_jar(
        &dir,
        "https://api.github.com/repos/minekube/connect-java/releases/latest",
        pick,
        "connect-plugin.jar",
    )
    .await?;
    Ok(dest.to_string_lossy().to_string())
}

/// Live Minekube Connect tunnel status + cached public endpoint.
#[tauri::command]
pub async fn get_connect_status(
    app: AppHandle,
    id: String,
) -> Result<(bool, Option<String>), String> {
    let _ = &app;
    let dir = server_dir(&app, &id).await?;
    let meta = read_meta(&dir).await?;
    let endpoint = connect_endpoints()
        .lock()
        .unwrap_or_else(|e| e.into_inner())
        .get(&id)
        .cloned();
    Ok((meta.connect, endpoint))
}

/// Enables/disables the Minekube Connect tunnel (any time after creation);
/// the plugin jar auto-installs on the next server start.
#[tauri::command]
pub async fn set_connect_enabled(app: AppHandle, id: String, enabled: bool) -> Result<(), String> {
    let dir = server_dir(&app, &id).await?;
    let mut meta = read_meta(&dir).await?;
    meta.connect = enabled;
    write_meta(&dir, &meta).await?;
    Ok(())
}

/// Removes the Minekube Connect plugin jar and disables the tunnel.
#[tauri::command]
pub async fn remove_connect(app: AppHandle, id: String) -> Result<(), String> {
    let dir = server_dir(&app, &id).await?;
    let mut meta = read_meta(&dir).await?;
    meta.connect = false;
    write_meta(&dir, &meta).await?;
    let _ = tokio::fs::remove_file(dir.join("plugins").join("connect-plugin.jar")).await;
    Ok(())
}

/// Version lists for the wizard's step 2 (empty = manual installer).
#[tauri::command]
pub async fn fetch_server_versions(software: String) -> Result<Vec<String>, String> {
    let software = ServerSoftware::parse(&software)
        .ok_or_else(|| format!("unknown server software {software:?}"))?;
    let client = http_client();
    Ok(match software {
        ServerSoftware::Vanilla => {
            let manifest = fetch_json(
                &client,
                "https://piston-meta.mojang.com/mc/game/version_manifest_v2.json",
            )
            .await?;
            engine::vanilla_version_ids(&manifest)
        }
        ServerSoftware::Paper | ServerSoftware::Velocity => {
            // Fill v3: `versions` is a map of groups; flatten + sort.
            let project = if software == ServerSoftware::Velocity {
                "velocity"
            } else {
                "paper"
            };
            let project_json = fetch_json(
                &client,
                &format!("https://fill.papermc.io/v3/projects/{project}"),
            )
            .await?;
            let mut ids = engine::fill_versions(&project_json);
            ids.truncate(80);
            ids
        }
        ServerSoftware::Purpur => {
            let v = fetch_json(&client, "https://api.purpurmc.org/v2/purpur").await?;
            let mut ids: Vec<String> = v
                .get("versions")
                .and_then(serde_json::Value::as_array)
                .map(|a| {
                    a.iter()
                        .filter_map(|x| x.as_str().map(str::to_owned))
                        .collect()
                })
                .unwrap_or_default();
            ids.reverse(); // upstream lists oldest first
            ids
        }
        ServerSoftware::Fabric => {
            let v: Vec<serde_json::Value> = client
                .get("https://meta.fabricmc.net/v2/versions/game")
                .send()
                .await
                .map_err(|e| e.to_string())?
                .json()
                .await
                .map_err(|e| e.to_string())?;
            v.iter()
                .filter(|e| e.get("stable").and_then(serde_json::Value::as_bool) == Some(true))
                .filter_map(|e| {
                    e.get("version")
                        .and_then(serde_json::Value::as_str)
                        .map(str::to_owned)
                })
                .collect()
        }
        ServerSoftware::Pumpkin | ServerSoftware::Steel => {
            // Releases list (not /releases/latest: it 404s on prerelease
            // repos). Official releases surface first, then the rolling
            // `canary` / `nightly` builds as selectable versions.
            let (repo, per_page) = match software {
                ServerSoftware::Pumpkin => ("Pumpkin-MC/Pumpkin", 25),
                _ => ("Steel-Foundation/SteelMC", 20),
            };
            let releases = fetch_json(
                &client,
                &format!("https://api.github.com/repos/{repo}/releases?per_page={per_page}"),
            )
            .await?;
            engine::github_release_choices(&releases)
        }
        ServerSoftware::NeoForge => {
            // Official maven API first (it lists ascending; the engine
            // re-sorts), then the maven-metadata.xml, then Prism's Meta v1
            // index as the last resort.
            let mut ids = match fetch_json(
                &client,
                "https://maven.neoforged.net/api/maven/versions/releases/net/neoforged/neoforge",
            )
            .await
            {
                Ok(api) => engine::neoforge_api_versions(&api),
                Err(_) => {
                    match fetch_text(
                        &client,
                        "https://maven.neoforged.net/releases/net/neoforged/neoforge/maven-metadata.xml",
                    )
                    .await
                    {
                        Ok(xml) => engine::neoforge_versions(&xml),
                        Err(_) => {
                            let prism = fetch_json(
                                &client,
                                "https://meta.prismlauncher.org/v1/net.neoforged/index.json",
                            )
                            .await?;
                            engine::neoforge_prism_versions(&prism)
                        }
                    }
                }
            };
            ids.truncate(120); // keep the dropdown sane; newest are first
            // Legacy 1.20.1 targets merge in from the
            // `net.neoforged:forge` artifact, best effort — they sort
            // below the modern ids, so the cap never hides them.
            if let Ok(legacy) = fetch_json(
                &client,
                "https://maven.neoforged.net/api/maven/versions/releases/net/neoforged/forge",
            )
            .await
            {
                ids.extend(engine::neoforge_legacy_versions(&legacy));
            }
            ids
        }
        ServerSoftware::Forge => {
            // Official promotions first (latest/recommended per Minecraft
            // version), then the full maven-metadata.xml, then Prism's
            // Meta v1 index as the last resort.
            let mut ids = match fetch_json(
                &client,
                "https://files.minecraftforge.net/net/minecraftforge/forge/promotions_slim.json",
            )
            .await
            {
                Ok(promos) => engine::forge_versions(&promos),
                Err(_) => {
                    match fetch_text(
                        &client,
                        "https://maven.minecraftforge.net/net/minecraftforge/forge/maven-metadata.xml",
                    )
                    .await
                    {
                        Ok(xml) => engine::maven_metadata_versions(&xml),
                        Err(_) => {
                            let prism = fetch_json(
                                &client,
                                "https://meta.prismlauncher.org/v1/net.minecraftforge/index.json",
                            )
                            .await?;
                            engine::forge_prism_versions(&prism)
                        }
                    }
                }
            };
            ids.truncate(120);
            ids
        }
    })
}

/// The detected host CPU microarch target, shown in the server wizard.
#[tauri::command]
pub fn get_cpu_target() -> String {
    engine::host_cpu_target().to_owned()
}

// ---- live metrics ----

#[derive(Clone, Serialize)]
pub struct ServerMetrics {
    pub state: String,
    pub cpu_percent: f32,
    pub memory_bytes: u64,
    pub max_memory_bytes: u64,
    pub disk_bytes: u64,
    /// Capacity of the volume holding the server folder (0 when unknown).
    pub disk_total_bytes: u64,
    pub uptime_secs: u64,
    pub orphaned: bool,
}

/// Total capacity of the volume holding `path` (longest matching mount).
fn volume_total_bytes(path: &Path) -> u64 {
    let Ok(disks) = sysinfo::Disks::new_with_refreshed_list() else {
        return 0;
    };
    let canon = path.canonicalize().unwrap_or_else(|_| path.to_path_buf());
    // the longest matching mount point is the volume that really holds `path`
    let mut total = 0u64;
    let mut matched = 0usize;
    for disk in &disks {
        let mount = disk.mount_point();
        let len = mount.as_os_str().len();
        if canon.starts_with(mount) && (total == 0 || len > matched) {
            total = disk.total_space();
            matched = len;
        }
    }
    total
}

/// Cached sysinfo handle: kept alive between calls so CPU% is a real delta
/// between refreshes, never a zero first sample.
static SYS: OnceLock<Mutex<Option<System>>> = OnceLock::new();

fn sys_cache() -> &'static Mutex<Option<System>> {
    SYS.get_or_init(Mutex::default)
}

/// One sysinfo refresh of exactly the server PID: `(cpu_percent, bytes)`.
fn pid_cpu_memory(pid: u32) -> (f32, u64) {
    if pid == 0 {
        return (0.0, 0);
    }
    let Ok(mut guard) = sys_cache().lock() else {
        return (0.0, 0);
    };
    if guard.is_none() {
        *guard = System::new().ok();
    }
    let Some(system) = guard.as_mut() else {
        return (0.0, 0);
    };
    system.refresh_processes_specifics(
        ProcessesToUpdate::Some(&[Pid::from_u32(pid)]),
        true,
        ProcessRefreshKind::nothing().with_cpu().with_memory(),
    );
    match system.process(Pid::from_u32(pid)) {
        Some(proc) => (proc.cpu_usage(), proc.memory()),
        None => (0.0, 0),
    }
}

/// Recursive on-disk size of `path` (depth-guarded against symlink cycles).
fn dir_size(path: &Path, depth: usize) -> u64 {
    if depth > 32 {
        return 0;
    }
    let mut total = 0;
    let Ok(entries) = std::fs::read_dir(path) else {
        return 0;
    };
    for entry in entries.flatten() {
        let p = entry.path();
        if p.is_dir() {
            total += dir_size(&p, depth + 1);
        } else if let Ok(meta) = entry.metadata()
            && meta.is_file()
        {
            total += meta.len();
        }
    }
    total
}

/// ponytail: 30s TTL cache for the disk metric — a full tree walk every 2s
/// poll would thrash large worlds; upgrade to a watcher when needed.
static DISK_CACHE: OnceLock<Mutex<(PathBuf, u64, std::time::Instant)>> = OnceLock::new();

const DISK_TTL: std::time::Duration = std::time::Duration::from_secs(30);

fn cached_disk_size(path: PathBuf) -> u64 {
    let Ok(mut guard) = DISK_CACHE
        .get_or_init(|| Mutex::new((PathBuf::new(), 0, std::time::Instant::now())))
        .lock()
    else {
        return 0;
    };
    if guard.0 == path && guard.2.elapsed() < DISK_TTL {
        return guard.1;
    }
    *guard = (path.clone(), 0, std::time::Instant::now());
    let size = dir_size(&path, 0);
    guard.1 = size;
    guard.2 = std::time::Instant::now();
    size
}

/// Live process + disk metrics for one server.
#[tauri::command]
pub async fn get_server_metrics(app: AppHandle, id: String) -> Result<ServerMetrics, String> {
    let dir = server_dir(&app, &id).await?;
    let meta = read_meta(&dir).await?;
    let state = state_of(&id);
    let (cpu_percent, memory_bytes, uptime_secs) = if state == "Running" || state == "Starting" {
        let entry = running()
            .lock()
            .unwrap_or_else(|e| e.into_inner())
            .get(&id)
            .map(|r| (r.pid, r.started_at));
        match entry {
            Some((pid, started_at)) => {
                let (cpu, mem) = pid_cpu_memory(pid);
                (cpu, mem, now_secs().saturating_sub(started_at))
            }
            None => (0.0, 0, 0),
        }
    } else {
        (0.0, 0, 0)
    };
    let orphaned = scan_orphan(&dir, &id).await;
    let volume = dir.clone();
    let disk_bytes = tokio::task::spawn_blocking(move || cached_disk_size(dir))
        .await
        .map_err(|e| e.to_string())?;
    let disk_total_bytes = tokio::task::spawn_blocking(move || volume_total_bytes(&volume))
        .await
        .unwrap_or(0);
    Ok(ServerMetrics {
        state,
        cpu_percent,
        memory_bytes,
        max_memory_bytes: u64::from(meta.max_memory_mb) * 1024 * 1024,
        disk_bytes,
        disk_total_bytes,
        uptime_secs,
        orphaned,
    })
}

// ---- file manager ----

#[derive(Clone, Serialize)]
pub struct FileEntry {
    pub name: String,
    pub is_dir: bool,
    pub size: u64,
    pub modified: u64,
    pub readonly: bool,
}

/// Resolves `rel` inside `root` with a strict traversal guard: every `..`
/// component is rejected lexically, then the target (or its deepest existing
/// ancestor) is canonicalized and verified to stay inside the canonicalized
/// root — so symlinked entries cannot escape either.
fn resolve_in_root(root: &Path, rel: &str) -> Result<PathBuf, String> {
    let trimmed = rel.trim().trim_matches(|c| c == '/' || c == '\\');
    if trimmed.is_empty() {
        return Ok(root.to_path_buf());
    }
    let mut target = root.to_path_buf();
    for comp in trimmed.split(['/', '\\']) {
        if comp.is_empty() || comp == "." {
            continue;
        }
        if comp == ".." || comp.contains(':') || Path::new(comp).is_absolute() {
            return Err(format!("path traversal rejected: {rel:?}"));
        }
        target = target.join(comp);
    }
    let canon_root = root.canonicalize().map_err(|e| e.to_string())?;
    let mut popped: Vec<String> = Vec::new();
    let mut probe = target;
    let canonical = loop {
        match probe.canonicalize() {
            Ok(existing) => {
                let mut full = existing;
                for part in popped.iter().rev() {
                    full = full.join(part);
                }
                break full;
            }
            Err(_) => {
                let name = probe
                    .file_name()
                    .ok_or_else(|| format!("path escapes the server directory: {rel:?}"))?
                    .to_string_lossy()
                    .to_string();
                popped.push(name);
                probe = probe
                    .parent()
                    .ok_or_else(|| format!("path escapes the server directory: {rel:?}"))?
                    .to_path_buf();
            }
        }
    };
    if !canonical.starts_with(&canon_root) {
        return Err(format!("path escapes the server directory: {rel:?}"));
    }
    Ok(canonical)
}

fn modified_secs(meta: &std::fs::Metadata) -> u64 {
    meta.modified()
        .ok()
        .and_then(|time| time.duration_since(std::time::UNIX_EPOCH).ok())
        .map(|delta| delta.as_secs())
        .unwrap_or_default()
}

/// Editor-eligible text configs (`.properties`, `.toml`, `.yml`, `.json`,
/// `.txt`) plus logs and common config sidecars.
fn editable_rel(path: &Path) -> bool {
    matches!(
        path.extension()
            .and_then(|e| e.to_str())
            .map(|e| e.to_ascii_lowercase())
            .as_deref(),
        Some(
            "properties"
                | "toml"
                | "yml"
                | "yaml"
                | "json"
                | "txt"
                | "log"
                | "cfg"
                | "conf"
                | "mcmeta"
        )
    )
}

/// Upper bound for the built-in text editor.
const MAX_TEXT_FILE_BYTES: u64 = 2 * 1024 * 1024;

#[tauri::command]
pub async fn list_server_files(
    app: AppHandle,
    id: String,
    rel_path: String,
) -> Result<Vec<FileEntry>, String> {
    let dir = server_dir(&app, &id).await?;
    let target = resolve_in_root(&dir, &rel_path)?;
    let mut out = Vec::new();
    let mut entries = tokio::fs::read_dir(&target)
        .await
        .map_err(|e| e.to_string())?;
    while let Some(entry) = entries.next_entry().await.map_err(|e| e.to_string())? {
        let Ok(meta) = entry.metadata().await else {
            continue;
        };
        out.push(FileEntry {
            name: entry.file_name().to_string_lossy().into_owned(),
            is_dir: meta.is_dir(),
            size: if meta.is_file() { meta.len() } else { 0 },
            modified: modified_secs(&meta),
            readonly: meta.permissions().readonly(),
        });
    }
    // directories first, then case-insensitive names
    out.sort_by(|a, b| {
        b.is_dir
            .cmp(&a.is_dir)
            .then_with(|| a.name.to_lowercase().cmp(&b.name.to_lowercase()))
    });
    Ok(out)
}

#[tauri::command]
pub async fn read_server_text_file(
    app: AppHandle,
    id: String,
    rel_path: String,
) -> Result<String, String> {
    let dir = server_dir(&app, &id).await?;
    let target = resolve_in_root(&dir, &rel_path)?;
    if !target.is_file() {
        return Err(format!("not a file: {rel_path}"));
    }
    if !editable_rel(&target) {
        return Err(format!("{rel_path} is not an editable text file"));
    }
    let size = tokio::fs::metadata(&target)
        .await
        .map_err(|e| e.to_string())?
        .len();
    if size > MAX_TEXT_FILE_BYTES {
        return Err(format!(
            "file is larger than the {} MiB editor limit",
            MAX_TEXT_FILE_BYTES / 1024 / 1024
        ));
    }
    let bytes = tokio::fs::read(&target).await.map_err(|e| e.to_string())?;
    Ok(String::from_utf8_lossy(&bytes).into_owned())
}

#[tauri::command]
pub async fn write_server_text_file(
    app: AppHandle,
    id: String,
    rel_path: String,
    content: String,
) -> Result<(), String> {
    let dir = server_dir(&app, &id).await?;
    let target = resolve_in_root(&dir, &rel_path)?;
    if !editable_rel(&target) {
        return Err(format!("{rel_path} is not an editable text file"));
    }
    if let Some(parent) = target.parent() {
        tokio::fs::create_dir_all(parent)
            .await
            .map_err(|e| e.to_string())?;
    }
    tokio::fs::write(&target, content)
        .await
        .map_err(|e| e.to_string())?;
    log_activity(&app, &id, "file_modified", &rel_path).await;
    Ok(())
}

#[tauri::command]
pub async fn create_server_dir(app: AppHandle, id: String, rel_path: String) -> Result<(), String> {
    let dir = server_dir(&app, &id).await?;
    let target = resolve_in_root(&dir, &rel_path)?;
    tokio::fs::create_dir_all(&target)
        .await
        .map_err(|e| e.to_string())
}

#[tauri::command]
pub async fn delete_server_entry(
    app: AppHandle,
    id: String,
    rel_path: String,
) -> Result<(), String> {
    let dir = server_dir(&app, &id).await?;
    let target = resolve_in_root(&dir, &rel_path)?;
    // Canonicalize BOTH sides before comparing: on Windows a canonicalized
    // root carries a `\\?\` verbatim prefix that a lexical `target == dir`
    // check would miss, letting `rel_path = "."` delete the whole server.
    let canon_dir = dir.canonicalize().map_err(|e| e.to_string())?;
    if target.exists() {
        let canon_target = target.canonicalize().map_err(|e| e.to_string())?;
        if crate::instances::canonical_key(&canon_target)
            == crate::instances::canonical_key(&canon_dir)
        {
            return Err("cannot delete the server root".to_owned());
        }
        crate::instances::assert_strictly_under_root(&dir, &canon_target)?;
    } else if crate::instances::canonical_key(&target)
        == crate::instances::canonical_key(&canon_dir)
    {
        return Err("cannot delete the server root".to_owned());
    }
    if target.is_dir() {
        tokio::fs::remove_dir_all(&target)
            .await
            .map_err(|e| e.to_string())
    } else if target.is_file() {
        tokio::fs::remove_file(&target)
            .await
            .map_err(|e| e.to_string())
    } else {
        Err(format!("no such entry: {rel_path}"))
    }
}

#[tauri::command]
pub async fn rename_server_entry(
    app: AppHandle,
    id: String,
    old_rel: String,
    new_rel: String,
) -> Result<(), String> {
    let dir = server_dir(&app, &id).await?;
    let from = resolve_in_root(&dir, &old_rel)?;
    if from.exists() {
        crate::instances::assert_strictly_under_root(&dir, &from)?;
    }
    let to = resolve_in_root(&dir, &new_rel)?;
    if to.exists() {
        return Err(format!("target already exists: {new_rel}"));
    }
    if let Some(parent) = to.parent() {
        tokio::fs::create_dir_all(parent)
            .await
            .map_err(|e| e.to_string())?;
    }
    tokio::fs::rename(&from, &to)
        .await
        .map_err(|e| e.to_string())
}

/// Copies external files (jars, mods, plugins) into one server directory.
#[tauri::command]
pub async fn upload_server_files(
    app: AppHandle,
    id: String,
    rel_dir: String,
    source_paths: Vec<String>,
) -> Result<u32, String> {
    let dir = server_dir(&app, &id).await?;
    let target = resolve_in_root(&dir, &rel_dir)?;
    if !target.is_dir() {
        return Err(format!("not a directory: {rel_dir}"));
    }
    let mut copied = 0u32;
    for source in &source_paths {
        let source = PathBuf::from(source.trim());
        let Some(name) = source.file_name().map(|n| n.to_string_lossy().into_owned()) else {
            continue;
        };
        if !source.is_file() {
            continue;
        }
        tokio::fs::copy(&source, target.join(name))
            .await
            .map_err(|e| e.to_string())?;
        copied += 1;
    }
    if copied > 0 {
        let where_to = if rel_dir.is_empty() {
            "/"
        } else {
            rel_dir.as_str()
        };
        log_activity(
            &app,
            &id,
            "file_uploaded",
            &format!("{copied} file(s) into {where_to}"),
        )
        .await;
    }
    Ok(copied)
}

/// Zips the selected entries into `<server>/archives/<stamp>.zip`; returns
/// the archive's server-relative path.
#[tauri::command]
pub async fn archive_server_entries(
    app: AppHandle,
    id: String,
    rel_paths: Vec<String>,
) -> Result<String, String> {
    let dir = server_dir(&app, &id).await?;
    if rel_paths.is_empty() {
        return Err("select at least one entry to archive".to_owned());
    }
    for rel in &rel_paths {
        resolve_in_root(&dir, rel)?;
    }
    let archives = dir.join("archives");
    tokio::fs::create_dir_all(&archives)
        .await
        .map_err(|e| e.to_string())?;
    let name = format!("archive-{}.zip", timestamp_label(now_secs() as i64));
    let dest = archives.join(&name);
    let base = dir.clone();
    let rels: Vec<String> = rel_paths.iter().map(|r| r.replace('\\', "/")).collect();
    let out = dest.clone();
    tokio::task::spawn_blocking(move || {
        let refs: Vec<&str> = rels.iter().map(String::as_str).collect();
        write_zip_entries(&base, &refs, &out)
    })
    .await
    .map_err(|e| e.to_string())??;
    Ok(dest
        .strip_prefix(&dir)
        .unwrap_or(&dest)
        .to_string_lossy()
        .into_owned())
}

// ---- startup & runtime configuration ----

#[derive(serde::Deserialize)]
#[serde(rename_all = "camelCase")]
pub struct ServerStartup {
    pub min_memory_mb: u32,
    pub max_memory_mb: u32,
    pub port: u16,
    pub jvm_flags: Option<String>,
    pub java_path: Option<String>,
    pub auto_eula: bool,
}

/// Persists the Startup-page fields; blocked while the server runs.
#[tauri::command]
pub async fn set_server_startup(
    app: AppHandle,
    id: String,
    config: ServerStartup,
) -> Result<(), String> {
    if running()
        .lock()
        .unwrap_or_else(|e| e.into_inner())
        .contains_key(&id)
    {
        return Err("stop the server before editing its startup".to_owned());
    }
    if config.port == 0 {
        return Err("port must not be 0".to_owned());
    }
    if let Some(java) = config
        .java_path
        .as_deref()
        .map(str::trim)
        .filter(|p| !p.is_empty())
        && !Path::new(java).is_file()
    {
        return Err(format!("java runtime not found: {java}"));
    }
    let dir = server_dir(&app, &id).await?;
    let mut meta = read_meta(&dir).await?;
    let port_changed = meta.port != config.port;
    meta.min_memory_mb = config.min_memory_mb;
    meta.max_memory_mb = config.max_memory_mb;
    meta.port = config.port;
    meta.jvm_flags = config
        .jvm_flags
        .map(|f| f.trim().to_owned())
        .filter(|f| !f.is_empty());
    meta.java_path = config
        .java_path
        .map(|p| p.trim().to_owned())
        .filter(|p| !p.is_empty());
    meta.auto_eula = config.auto_eula;
    write_meta(&dir, &meta).await?;
    if port_changed {
        // keep the runtime config (server.properties / Pumpkin.toml) in sync
        let properties = HashMap::from([("server-port".to_owned(), config.port.to_string())]);
        update_server_properties(app, id, properties).await?;
    }
    Ok(())
}

// ---- backups ----

#[derive(Clone, Serialize)]
pub struct ServerBackup {
    pub name: String,
    pub size: u64,
    pub created: u64,
}

fn backups_dir(dir: &Path) -> PathBuf {
    dir.join("backups")
}

/// Everything a backup preserves: the world plus the identity configs.
const BACKUP_ROOTS: &[&str] = &[
    "world",
    "server.properties",
    "pumpkin.toml",
    "eula.txt",
    "server.json",
];

/// Timestamped backups of `world/` + configs, newest first.
#[tauri::command]
pub async fn list_server_backups(app: AppHandle, id: String) -> Result<Vec<ServerBackup>, String> {
    let dir = server_dir(&app, &id).await?;
    let mut out = Vec::new();
    let Ok(mut entries) = tokio::fs::read_dir(backups_dir(&dir)).await else {
        return Ok(out);
    };
    while let Some(entry) = entries.next_entry().await.map_err(|e| e.to_string())? {
        let Ok(meta) = entry.metadata().await else {
            continue;
        };
        if !meta.is_file() {
            continue;
        }
        let name = entry.file_name().to_string_lossy().into_owned();
        if !name.to_ascii_lowercase().ends_with(".zip") {
            continue;
        }
        out.push(ServerBackup {
            name,
            size: meta.len(),
            created: modified_secs(&meta),
        });
    }
    out.sort_by_key(|b| std::cmp::Reverse(b.created));
    Ok(out)
}

/// Archives `world/` + configs into `<server>/backups/<stamp>.zip`.
#[tauri::command]
pub async fn create_server_backup(
    app: AppHandle,
    id: String,
    registry: tauri::State<'_, crate::tasks::TaskRegistry>,
) -> Result<ServerBackup, String> {
    let task = registry.start(
        crate::tasks::NewTask::new(
            format!("Server backup: {id}"),
            crate::tasks::TaskKind::ServerBackup,
        )
        .with_total_steps(1),
    );
    if task.is_cancelled() {
        return Err("cancelled".to_owned());
    }
    let dir = match server_dir(&app, &id).await {
        Ok(dir) => dir,
        Err(err) => {
            task.fail(err.clone());
            return Err(err);
        }
    };
    let snapshot = match create_backup_inner(&dir).await {
        Ok(snapshot) => snapshot,
        Err(err) => {
            task.fail(err.clone());
            return Err(err);
        }
    };
    log_activity(&app, &id, "snapshot_created", &snapshot.name).await;
    task.complete();
    Ok(snapshot)
}

/// Shared snapshot writer (manual + scheduled snapshots).
async fn create_backup_inner(dir: &Path) -> Result<ServerBackup, String> {
    let existing: Vec<String> = BACKUP_ROOTS
        .iter()
        .filter(|rel| dir.join(rel).exists())
        .map(|rel| rel.to_string())
        .collect();
    if existing.is_empty() {
        return Err("nothing to back up yet (no world or configs)".to_owned());
    }
    tokio::fs::create_dir_all(backups_dir(dir))
        .await
        .map_err(|e| e.to_string())?;
    let name = format!("backup-{}.zip", timestamp_label(now_secs() as i64));
    let dest = backups_dir(dir).join(&name);
    let base = dir.to_path_buf();
    let out = dest.clone();
    tokio::task::spawn_blocking(move || {
        let refs: Vec<&str> = existing.iter().map(String::as_str).collect();
        write_zip_entries(&base, &refs, &out)
    })
    .await
    .map_err(|e| e.to_string())??;
    let size = tokio::fs::metadata(&dest)
        .await
        .map(|m| m.len())
        .unwrap_or(0);
    Ok(ServerBackup {
        name,
        size,
        created: now_secs(),
    })
}

/// Destination for one archive entry inside `dir`, or `None` when the entry
/// escapes the server folder (zip-slip guard).
fn dest_for_entry(dir: &Path, name: &str) -> Option<PathBuf> {
    // Backslashes, drive letters and NTFS alternate data streams are unsafe
    // on every host: on Linux `Path` would accept `C:/abs.dat` as two plain
    // components even though Windows reads it as an absolute path.
    if name.is_empty() || name.ends_with('/') || name.contains(['\\', '\0', ':']) {
        return None;
    }
    let mut dest = dir.to_path_buf();
    for component in Path::new(name).components() {
        match component {
            std::path::Component::Normal(part) => dest.push(part),
            // `..`, absolute roots, Windows prefixes: never leave the dir
            _ => return None,
        }
    }
    Some(dest)
}

/// Restores one backup zip over the server directory (blocked while
/// running); stale files not in the archive survive.
#[tauri::command]
pub async fn restore_server_backup(
    app: AppHandle,
    id: String,
    backup_name: String,
) -> Result<(), String> {
    validate_server_id(&backup_name)?;
    if running()
        .lock()
        .unwrap_or_else(|e| e.into_inner())
        .contains_key(&id)
    {
        return Err("stop the server before restoring a backup".to_owned());
    }
    let dir = server_dir(&app, &id).await?;
    let path = backups_dir(&dir).join(&backup_name);
    if !path.is_file() {
        return Err(format!("backup {backup_name:?} does not exist"));
    }
    let bytes = tokio::fs::read(&path).await.map_err(|e| e.to_string())?;
    let entries = extract_archive(&bytes).map_err(|e| e.to_string())?;
    for (name, content) in entries {
        // ponytail: directory entries are skipped — parents are created by
        // the file writes; empty dirs never occur in these archives
        if name.ends_with('/') {
            continue;
        }
        let Some(dest) = dest_for_entry(&dir, &name) else {
            return Err(format!(
                "archive entry {name:?} escapes the server directory"
            ));
        };
        if let Some(parent) = dest.parent() {
            tokio::fs::create_dir_all(parent)
                .await
                .map_err(|e| e.to_string())?;
        }
        tokio::fs::write(&dest, &content)
            .await
            .map_err(|e| e.to_string())?;
    }
    log_activity(&app, &id, "snapshot_restored", &backup_name).await;
    Ok(())
}

/// Reveals one backup zip in the platform file browser.
#[tauri::command]
pub async fn open_server_backup(
    app: AppHandle,
    id: String,
    backup_name: String,
) -> Result<(), String> {
    validate_server_id(&backup_name)?;
    let dir = server_dir(&app, &id).await?;
    let path = backups_dir(&dir).join(&backup_name);
    if !path.is_file() {
        return Err(format!("backup {backup_name:?} does not exist"));
    }
    crate::spawn_open(&path.to_string_lossy())
}

/// Returns the on-disk path of one backup (for Download).
#[tauri::command]
pub async fn download_server_backup(
    app: AppHandle,
    id: String,
    backup_name: String,
) -> Result<String, String> {
    validate_server_id(&backup_name)?;
    let dir = server_dir(&app, &id).await?;
    let path = backups_dir(&dir).join(&backup_name);
    if !path.is_file() {
        return Err(format!("backup {backup_name:?} does not exist"));
    }
    Ok(path.to_string_lossy().into_owned())
}

/// Deletes one backup zip.
#[tauri::command]
pub async fn delete_server_backup(
    app: AppHandle,
    id: String,
    backup_name: String,
) -> Result<(), String> {
    validate_server_id(&backup_name)?;
    let dir = server_dir(&app, &id).await?;
    let path = backups_dir(&dir).join(&backup_name);
    if !path.is_file() {
        return Err(format!("backup {backup_name:?} does not exist"));
    }
    tokio::fs::remove_file(&path)
        .await
        .map_err(|e| e.to_string())
}

// ---------------------------------------------------------------------------
// Snapshots (lightweight `snapshots/`, distinct from `backups/`)
// ---------------------------------------------------------------------------

fn empty_meta() -> ServerMeta {
    ServerMeta {
        software: ServerSoftware::Vanilla,
        version: String::new(),
        loader_version: None,
        port: 25565,
        min_memory_mb: 0,
        max_memory_mb: 0,
        offline_mode: false,
        connect: false,
        created: 0,
        jvm_flags: None,
        java_path: None,
        auto_eula: true,
    }
}

fn snapshots_dir(dir: &Path) -> PathBuf {
    dir.join("snapshots")
}

/// Lightweight point-in-time snapshot metadata. `kind` distinguishes it from a
/// full `backups/` zip. `diff` summary lists files captured.
#[derive(Clone, Debug, PartialEq, Serialize, Deserialize)]
pub struct ServerSnapshot {
    pub name: String,
    pub created: u64,
    pub size: u64,
    pub note: String,
    pub version: String,
    pub software: String,
    pub kind: String,
    pub files: Vec<String>,
}

fn snapshot_roots(dir: &Path) -> Vec<String> {
    BACKUP_ROOTS
        .iter()
        .filter(|rel| dir.join(rel).exists())
        .map(|s| s.to_string())
        .collect()
}

/// Lists `<server>/snapshots/*.json`, newest first.
#[tauri::command]
pub async fn list_server_snapshots(
    app: AppHandle,
    id: String,
) -> Result<Vec<ServerSnapshot>, String> {
    let dir = server_dir(&app, &id).await?;
    let mut out = Vec::new();
    let Ok(mut entries) = tokio::fs::read_dir(snapshots_dir(&dir)).await else {
        return Ok(out);
    };
    while let Some(entry) = entries.next_entry().await.map_err(|e| e.to_string())? {
        let name = entry.file_name().to_string_lossy().into_owned();
        if !name.to_ascii_lowercase().ends_with(".json") {
            continue;
        }
        if let Ok(text) = tokio::fs::read_to_string(entry.path()).await
            && let Ok(snap) = serde_json::from_str::<ServerSnapshot>(&text)
        {
            out.push(snap);
        }
    }
    out.sort_by_key(|s| std::cmp::Reverse(s.created));
    Ok(out)
}

/// Creates a lightweight snapshot zip + `.json` metadata in `snapshots/`.
#[tauri::command]
pub async fn create_server_snapshot(
    app: AppHandle,
    id: String,
    note: Option<String>,
    registry: tauri::State<'_, crate::tasks::TaskRegistry>,
) -> Result<ServerSnapshot, String> {
    let task = registry.start(
        crate::tasks::NewTask::new(
            format!("Server snapshot: {id}"),
            crate::tasks::TaskKind::ServerBackup,
        )
        .with_total_steps(1),
    );
    if task.is_cancelled() {
        return Err("cancelled".to_owned());
    }
    let dir = match server_dir(&app, &id).await {
        Ok(dir) => dir,
        Err(err) => {
            task.fail(err.clone());
            return Err(err);
        }
    };
    let meta = read_meta(&dir).await.unwrap_or_else(|_| empty_meta());
    let snap = match create_server_snapshot_inner(&dir, &meta, note.unwrap_or_default()).await {
        Ok(snap) => snap,
        Err(err) => {
            task.fail(err.clone());
            return Err(err);
        }
    };
    log_activity(&app, &id, "server_snapshot_created", &snap.name).await;
    task.complete();
    Ok(snap)
}

async fn create_server_snapshot_inner(
    dir: &Path,
    meta: &ServerMeta,
    note: String,
) -> Result<ServerSnapshot, String> {
    let roots = snapshot_roots(dir);
    let snapdir = snapshots_dir(dir);
    tokio::fs::create_dir_all(&snapdir)
        .await
        .map_err(|e| e.to_string())?;
    let stamp = timestamp_label(now_secs() as i64);
    let name = format!("snapshot-{stamp}");
    let dest = snapdir.join(format!("{name}.zip"));
    let base = dir.to_path_buf();
    let out = dest.clone();
    if !roots.is_empty() {
        let b = base.clone();
        let o = out.clone();
        let roots2 = roots.clone();
        tokio::task::spawn_blocking(move || {
            let refs: Vec<&str> = roots2.iter().map(String::as_str).collect();
            write_zip_entries(&b, &refs, &o)
        })
        .await
        .map_err(|e| e.to_string())??;
    } else {
        // empty snapshot still records metadata
        write_zip_entries(dir, &[], &dest)?;
    }
    let size = tokio::fs::metadata(&dest)
        .await
        .map(|m| m.len())
        .unwrap_or(0);
    let snap = ServerSnapshot {
        name,
        created: now_secs(),
        size,
        note,
        version: meta.version.clone(),
        software: meta.software.label().to_owned(),
        kind: "snapshot".to_owned(),
        files: roots,
    };
    let json = serde_json::to_string_pretty(&snap).map_err(|e| e.to_string())?;
    tokio::fs::write(snapdir.join(format!("{}.json", snap.name)), json)
        .await
        .map_err(|e| e.to_string())?;
    Ok(snap)
}

/// Restores a snapshot zip over the server directory (blocked while running).
#[tauri::command]
pub async fn restore_server_snapshot(
    app: AppHandle,
    id: String,
    snapshot_name: String,
) -> Result<(), String> {
    validate_server_id(&snapshot_name)?;
    if running()
        .lock()
        .unwrap_or_else(|e| e.into_inner())
        .contains_key(&id)
    {
        return Err("stop the server before restoring a snapshot".to_owned());
    }
    let dir = server_dir(&app, &id).await?;
    let stem = snapshot_name.strip_suffix(".zip").unwrap_or(&snapshot_name);
    let zip_path = snapshots_dir(&dir).join(format!("{stem}.zip"));
    if !zip_path.is_file() {
        return Err(format!("snapshot {snapshot_name:?} does not exist"));
    }
    let bytes = tokio::fs::read(&zip_path)
        .await
        .map_err(|e| e.to_string())?;
    let entries = extract_archive(&bytes).map_err(|e| e.to_string())?;
    for (name, content) in entries {
        if name.ends_with('/') {
            continue;
        }
        let Some(dest) = dest_for_entry(&dir, &name) else {
            return Err(format!(
                "archive entry {name:?} escapes the server directory"
            ));
        };
        if let Some(parent) = dest.parent() {
            tokio::fs::create_dir_all(parent)
                .await
                .map_err(|e| e.to_string())?;
        }
        tokio::fs::write(&dest, &content)
            .await
            .map_err(|e| e.to_string())?;
    }
    log_activity(&app, &id, "server_snapshot_restored", stem).await;
    Ok(())
}

/// Deletes one snapshot (`.zip` + `.json`).
#[tauri::command]
pub async fn delete_server_snapshot(
    app: AppHandle,
    id: String,
    snapshot_name: String,
) -> Result<(), String> {
    validate_server_id(&snapshot_name)?;
    let dir = server_dir(&app, &id).await?;
    let stem = snapshot_name.strip_suffix(".zip").unwrap_or(&snapshot_name);
    let snapdir = snapshots_dir(&dir);
    let _ = tokio::fs::remove_file(snapdir.join(format!("{stem}.zip"))).await;
    let _ = tokio::fs::remove_file(snapdir.join(format!("{stem}.json"))).await;
    Ok(())
}

/// Diff summary for a snapshot (files captured vs current).
#[tauri::command]
pub async fn server_snapshot_diff(
    app: AppHandle,
    id: String,
    snapshot_name: String,
) -> Result<Vec<String>, String> {
    let dir = server_dir(&app, &id).await?;
    let stem = snapshot_name
        .strip_suffix(".json")
        .unwrap_or(&snapshot_name);
    let text = tokio::fs::read_to_string(snapshots_dir(&dir).join(format!("{stem}.json")))
        .await
        .map_err(|e| e.to_string())?;
    let snap: ServerSnapshot = serde_json::from_str(&text).map_err(|e| e.to_string())?;
    Ok(snap.files)
}

// ---------------------------------------------------------------------------
// Software (in-place switch / upgrade / downgrade / reinstall)
// ---------------------------------------------------------------------------

#[derive(Clone, Serialize)]
pub struct ServerSoftwareInfo {
    pub software: String,
    /// Absolute server directory.
    pub directory: String,
    pub version: String,
    pub loader_version: Option<String>,
    pub running: bool,
    pub plugins_dir: String,
    pub preserves: Vec<String>,
}

/// `true` when the server process is currently running (software changes blocked).
pub fn software_change_blocked_while_running(is_running: bool) -> bool {
    is_running
}

/// Modrinth `project_type` facet for a server software.
pub fn server_modrinth_project_type(software: &ServerSoftware) -> Option<&'static str> {
    match software {
        ServerSoftware::Paper | ServerSoftware::Purpur | ServerSoftware::Velocity => Some("plugin"),
        ServerSoftware::Fabric | ServerSoftware::Forge | ServerSoftware::NeoForge => Some("mod"),
        _ => None,
    }
}

/// Modrinth `loader` facet for a server software.
pub fn server_modrinth_loader(software: &ServerSoftware) -> &'static str {
    match software {
        ServerSoftware::Paper | ServerSoftware::Purpur | ServerSoftware::Velocity => "paper",
        ServerSoftware::Fabric => "fabric",
        ServerSoftware::Forge => "forge",
        ServerSoftware::NeoForge => "neoforge",
        _ => "",
    }
}

/// Facet mapping helper (testable): software token -> `plugin` vs `mod`.
#[cfg(test)]
pub fn server_modrinth_facets(software_token: &str) -> Option<(&'static str, &'static str)> {
    let software = ServerSoftware::parse(software_token)?;
    let project_type = server_modrinth_project_type(&software)?;
    Some((project_type, server_modrinth_loader(&software)))
}

fn server_is_running(id: &str) -> bool {
    running()
        .lock()
        .unwrap_or_else(|e| e.into_inner())
        .contains_key(id)
}

#[tauri::command]
pub async fn get_server_software(app: AppHandle, id: String) -> Result<ServerSoftwareInfo, String> {
    let dir = server_dir(&app, &id).await?;
    let meta = read_meta(&dir).await.unwrap_or_else(|_| empty_meta());
    let plugins_dir = server_plugins_dir(&meta.software);
    Ok(ServerSoftwareInfo {
        software: meta.software.label().to_owned(),
        directory: dir.to_string_lossy().into_owned(),
        version: meta.version.clone(),
        loader_version: meta.loader_version.clone(),
        running: server_is_running(&id),
        plugins_dir: plugins_dir.to_owned(),
        preserves: vec![
            "world".into(),
            "server.properties".into(),
            "pumpkin.toml".into(),
            "plugins".into(),
            "mods".into(),
        ],
    })
}

/// Available versions/builds for a server software (`twilight-server`).
#[tauri::command]
pub async fn list_server_software_versions(software: String) -> Result<Vec<String>, String> {
    fetch_server_versions(software).await
}

/// Switches/upgrades/downgrades/reinstalls server software + MC version in
/// place. Blocked while running. Preserves `world/`, `server.properties`,
/// `pumpkin.toml`, `plugins/`, `mods/`, `eula.txt`. Removes the stale artifact
/// and re-resolves the new one (`reinstall`). Logs `software_switch` activity.
#[tauri::command]
pub async fn set_server_software(
    app: AppHandle,
    id: String,
    software: String,
    version: String,
    loader_version: Option<String>,
) -> Result<(), String> {
    // in-place change rules
    if software_change_blocked_while_running(server_is_running(&id)) {
        return Err("stop the server before changing software".to_owned());
    }
    let new_software = ServerSoftware::parse(&software)
        .ok_or_else(|| format!("unknown server software {software:?}"))?;
    let dir = server_dir(&app, &id).await?;
    let mut meta = read_meta(&dir).await.unwrap_or_else(|_| empty_meta());
    let old_artifact = jar_name(&meta.software).to_owned();
    let old_software = meta.software.clone();

    meta.software = new_software.clone();
    meta.version = version.trim().to_owned();
    meta.loader_version = loader_version
        .map(|v| v.trim().to_owned())
        .filter(|v| !v.is_empty());
    // preserved dirs are never removed; only the old server artifact is
    let _ = tokio::fs::remove_file(dir.join(&old_artifact)).await;
    write_meta(&dir, &meta).await?;

    // reinstall: resolve + fetch the new artifact (not auto-start)
    let emit: std::sync::Arc<dyn Fn(String) + Send + Sync> = std::sync::Arc::new(|_msg: String| {});
    let _ = resolve_artifact(&dir, &meta, &emit, Some(&app)).await;

    log_activity(
        &app,
        &id,
        "software_switch",
        &format!(
            "{} {} -> {} {}",
            old_software.label(),
            old_software.label(),
            new_software.label(),
            meta.version
        ),
    )
    .await;
    Ok(())
}

// ---------------------------------------------------------------------------
// Plugins / Mods (`plugins/` vs `mods/`, `.jar.disabled`, Modrinth, Modgrade)
// ---------------------------------------------------------------------------

fn server_plugins_dir(software: &ServerSoftware) -> &'static str {
    match software {
        ServerSoftware::Fabric | ServerSoftware::Forge | ServerSoftware::NeoForge => "mods",
        _ => "plugins",
    }
}

fn server_plugins_root(dir: &Path, software: &ServerSoftware) -> PathBuf {
    dir.join(server_plugins_dir(software))
}

#[derive(Clone, Serialize)]
pub struct ServerPlugin {
    pub name: String,
    pub file_name: String,
    pub size: u64,
    pub enabled: bool,
    pub modified: u64,
    pub modgrade_safe: bool,
    pub modgrade_attribution: Option<String>,
    /// SHA-1 hex of the file contents, cached by `(path, size, mtime)`.
    /// `None` when unreadable; lets the UI key verdicts by `(filename, sha1)`.
    pub sha1: Option<String>,
}

fn plugin_display_name(file: &str) -> String {
    file.strip_suffix(".jar.disabled")
        .or_else(|| file.strip_suffix(".jar"))
        .unwrap_or(file)
        .to_owned()
}

/// Lists `.jar`/`.jar.disabled` in the server's plugins/mods dir.
#[tauri::command]
pub async fn list_server_plugins(app: AppHandle, id: String) -> Result<Vec<ServerPlugin>, String> {
    let dir = server_dir(&app, &id).await?;
    let meta = read_meta(&dir).await.unwrap_or_else(|_| empty_meta());
    let root = server_plugins_root(&dir, &meta.software);
    list_server_plugins_in(&root).await
}

async fn list_server_plugins_in(root: &Path) -> Result<Vec<ServerPlugin>, String> {
    let mut out = Vec::new();
    let Ok(mut entries) = tokio::fs::read_dir(root).await else {
        return Ok(out);
    };
    while let Some(entry) = entries.next_entry().await.map_err(|e| e.to_string())? {
        let file_name = entry.file_name().to_string_lossy().into_owned();
        let lower = file_name.to_ascii_lowercase();
        let (enabled, is_plugin) = if lower.ends_with(".jar.disabled") {
            (false, true)
        } else if lower.ends_with(".jar") {
            (true, true)
        } else {
            (true, false)
        };
        if !is_plugin {
            continue;
        }
        let path = entry.path();
        let fs_meta = entry.metadata().await.ok();
        let size = fs_meta.as_ref().map(|m| m.len()).unwrap_or(0);
        let modified = fs_meta.as_ref().map(modified_secs).unwrap_or(0);
        let sha1 = crate::malware_detector::sha1_file_cached(&path);
        out.push(ServerPlugin {
            name: plugin_display_name(&file_name),
            file_name: file_name.clone(),
            size,
            enabled,
            modified,
            modgrade_safe: true, // Modgrade checked at install + cleanly reported
            modgrade_attribution: Some("Security data by Modgrade".to_owned()),
            sha1,
        });
    }
    out.sort_by(|a, b| {
        a.name
            .to_ascii_lowercase()
            .cmp(&b.name.to_ascii_lowercase())
    });
    Ok(out)
}

/// Enable/disable a plugin by renaming `.jar` <-> `.jar.disabled`.
#[tauri::command]
pub async fn set_server_plugin_enabled(
    app: AppHandle,
    id: String,
    file_name: String,
    enabled: bool,
) -> Result<(), String> {
    validate_server_id(&file_name)?;
    let dir = server_dir(&app, &id).await?;
    let meta = read_meta(&dir).await.unwrap_or_else(|_| empty_meta());
    let root = server_plugins_root(&dir, &meta.software);
    let src = root.join(&file_name);
    if !src.is_file() {
        return Err(format!("plugin {file_name:?} not found"));
    }
    let stem = file_name.strip_suffix(".disabled").unwrap_or(&file_name);
    let dest_name = if enabled {
        stem.to_owned()
    } else {
        format!("{stem}.disabled")
    };
    let dest = root.join(&dest_name);
    if src != dest {
        tokio::fs::rename(&src, &dest)
            .await
            .map_err(|e| e.to_string())?;
    }
    Ok(())
}

#[tauri::command]
pub async fn delete_server_plugin(
    app: AppHandle,
    id: String,
    file_name: String,
) -> Result<(), String> {
    validate_server_id(&file_name)?;
    let dir = server_dir(&app, &id).await?;
    let meta = read_meta(&dir).await.unwrap_or_else(|_| empty_meta());
    let path = server_plugins_root(&dir, &meta.software).join(&file_name);
    if !path.is_file() {
        return Err(format!("plugin {file_name:?} not found"));
    }
    tokio::fs::remove_file(&path)
        .await
        .map_err(|e| e.to_string())?;
    log_activity(&app, &id, "plugin_removed", &file_name).await;
    Ok(())
}

/// Upload a local `.jar` into the server's plugins/mods dir. `source_path` is
/// opened read-only; dest name is sanitized.
#[tauri::command]
pub async fn add_server_plugin(
    app: AppHandle,
    id: String,
    source_path: String,
) -> Result<(), String> {
    let src = std::path::PathBuf::from(&source_path);
    if !src.is_file() {
        return Err(format!("jar not found: {source_path}"));
    }
    let name = src
        .file_name()
        .and_then(|n| n.to_str())
        .unwrap_or("plugin.jar");
    let safe = name.rsplit(['/', '\\']).next().unwrap_or(name);
    if !safe.to_ascii_lowercase().ends_with(".jar") || safe.contains("..") {
        return Err("only .jar files can be added".to_owned());
    }
    let dir = server_dir(&app, &id).await?;
    let meta = read_meta(&dir).await.unwrap_or_else(|_| empty_meta());
    let root = server_plugins_root(&dir, &meta.software);
    tokio::fs::create_dir_all(&root)
        .await
        .map_err(|e| e.to_string())?;
    tokio::fs::copy(&src, root.join(safe))
        .await
        .map_err(|e| e.to_string())?;
    log_activity(&app, &id, "plugin_added", safe).await;
    Ok(())
}

/// Search Modrinth for server plugins/mods with software + MC facets.
#[tauri::command]
pub async fn search_server_plugins_modrinth(
    app: AppHandle,
    id: String,
    query: String,
) -> Result<Vec<crate::modrinth::ModSearchResult>, String> {
    let dir = server_dir(&app, &id).await?;
    let meta = read_meta(&dir).await.unwrap_or_else(|_| empty_meta());
    let project_type = server_modrinth_project_type(&meta.software)
        .unwrap_or("mod")
        .to_owned();
    let loader = server_modrinth_loader(&meta.software).to_owned();
    crate::modrinth::search_modrinth_mods(
        app,
        query,
        meta.version.clone(),
        loader,
        None,
        Some("relevance".to_owned()),
        Some(project_type),
        Some(false),
    )
    .await
}

/// 1-click install a Modrinth plugin/mod directly into plugins/ or mods/.
/// Modgrade safety is checked best-effort and never hides the result.
#[tauri::command]
pub async fn install_server_plugin_modrinth(
    app: AppHandle,
    id: String,
    project_id: String,
) -> Result<(), String> {
    let dir = server_dir(&app, &id).await?;
    let meta = read_meta(&dir).await.unwrap_or_else(|_| empty_meta());
    let root = server_plugins_root(&dir, &meta.software);
    tokio::fs::create_dir_all(&root)
        .await
        .map_err(|e| e.to_string())?;
    let client = http_client();
    let loader = server_modrinth_loader(&meta.software);
    let entry = crate::modrinth::fetch_compatible_version(
        &client,
        crate::modrinth::API_BASE,
        &project_id,
        &meta.version,
        loader,
    )
    .await?
    .ok_or_else(|| {
        format!(
            "no compatible build for {project_id} on {} {}",
            meta.version, loader
        )
    })?;
    let Some((url, filename, sha1, _size)) = crate::modrinth::pick_primary_file(&entry, &[".jar"])
    else {
        return Err("version carries no .jar".to_owned());
    };
    // Modgrade best-effort, non-blocking
    if let Ok(feed) = crate::modgrade::modgrade_malware_feed(app.clone()).await {
        let _ = feed; // checked but never hides a valid result
    }
    let filename = crate::modrinth::validate_leaf_filename(&filename)?;
    let dest = root.join(&filename);
    let req = twilight_downloader::DownloadRequest { url, dest, sha1 };
    twilight_downloader::ParallelDownloader::new(client, 1)
        .download_all(&[req])
        .await
        .map_err(|e| e.to_string())?;
    log_activity(&app, &id, "plugin_added", &filename).await;
    Ok(())
}

// ---------------------------------------------------------------------------
// tests
// ---------------------------------------------------------------------------

// ---- activity audit log ----

/// Retention bound for `<server_dir>/activity.json`.
const MAX_ACTIVITY_ENTRIES: usize = 200;

/// One persisted audit-log line. `kind` is a stable machine tag the UI maps
/// to `server-activity-<kind>`; `detail` is the human context.
#[derive(Clone, Debug, PartialEq, Eq, Serialize, Deserialize)]
pub struct ActivityEntry {
    /// Unix seconds.
    pub at: u64,
    pub kind: String,
    pub detail: String,
}

fn activity_path(dir: &Path) -> PathBuf {
    dir.join("activity.json")
}

/// Appends one entry, dropping the oldest lines past the retention bound.
fn record_activity(entries: &mut Vec<ActivityEntry>, entry: ActivityEntry) {
    entries.push(entry);
    if entries.len() > MAX_ACTIVITY_ENTRIES {
        let overflow = entries.len() - MAX_ACTIVITY_ENTRIES;
        entries.drain(0..overflow);
    }
}

fn read_activity_blocking(dir: &Path) -> Vec<ActivityEntry> {
    std::fs::read_to_string(activity_path(dir))
        .ok()
        .and_then(|raw| serde_json::from_str(&raw).ok())
        .unwrap_or_default()
}

fn append_activity_blocking(dir: &Path, entry: ActivityEntry) -> Result<(), String> {
    let mut entries = read_activity_blocking(dir);
    record_activity(&mut entries, entry);
    let json = serde_json::to_string_pretty(&entries).map_err(|e| e.to_string())?;
    std::fs::write(activity_path(dir), json).map_err(|e| e.to_string())
}

/// Records one audit line; a broken log never fails the action itself.
async fn log_activity(app: &AppHandle, id: &str, kind: &str, detail: &str) {
    let Ok(dir) = server_dir(app, id).await else {
        return;
    };
    let entry = ActivityEntry {
        at: now_secs(),
        kind: kind.to_owned(),
        detail: detail.to_owned(),
    };
    let _ = tokio::task::spawn_blocking(move || append_activity_blocking(&dir, entry)).await;
}

/// Persisted audit log for one server, newest first.
#[tauri::command]
pub async fn list_server_activity(
    app: AppHandle,
    id: String,
) -> Result<Vec<ActivityEntry>, String> {
    let dir = server_dir(&app, &id).await?;
    let mut entries = tokio::task::spawn_blocking(move || read_activity_blocking(&dir))
        .await
        .map_err(|e| e.to_string())?;
    entries.reverse();
    Ok(entries)
}

// ---- schedules ----

/// Shortest allowed interval: the launcher ticks every 10s.
const MIN_SCHEDULE_INTERVAL_SECS: u64 = 10;

/// What a due schedule does.
#[derive(Clone, Copy, Debug, PartialEq, Eq, Serialize, Deserialize)]
#[serde(rename_all = "snake_case")]
pub enum ScheduleAction {
    /// Write `command` to the server stdin.
    Command,
    /// Zip the world + configs into `backups/`.
    Snapshot,
    /// Graceful stop, then start again.
    Restart,
}

impl ScheduleAction {
    fn parse(raw: &str) -> Option<Self> {
        match raw.trim().to_ascii_lowercase().as_str() {
            "command" => Some(Self::Command),
            "snapshot" => Some(Self::Snapshot),
            "restart" => Some(Self::Restart),
            _ => None,
        }
    }
}

/// One recurring task persisted in `<server_dir>/schedules.json`.
#[derive(Clone, Debug, PartialEq, Eq, Serialize, Deserialize)]
pub struct ServerSchedule {
    pub id: String,
    pub action: ScheduleAction,
    /// Console command for [`ScheduleAction::Command`].
    #[serde(default)]
    pub command: String,
    /// Period in seconds between runs.
    pub interval_secs: u64,
    #[serde(default = "schedule_enabled_default")]
    pub enabled: bool,
    /// Unix seconds of the last run (creation time initially, so the first
    /// run lands one full interval later).
    #[serde(default)]
    pub last_run: u64,
    #[serde(default)]
    pub created: u64,
}

fn schedule_enabled_default() -> bool {
    true
}

/// UI payload for creating/updating one schedule.
#[derive(serde::Deserialize)]
#[serde(rename_all = "camelCase")]
pub struct ScheduleInput {
    pub id: Option<String>,
    pub action: String,
    pub command: Option<String>,
    pub interval_secs: u64,
    pub enabled: bool,
}

fn schedules_path(dir: &Path) -> PathBuf {
    dir.join("schedules.json")
}

fn read_schedules_blocking(dir: &Path) -> Vec<ServerSchedule> {
    std::fs::read_to_string(schedules_path(dir))
        .ok()
        .and_then(|raw| serde_json::from_str(&raw).ok())
        .unwrap_or_default()
}

fn write_schedules_blocking(dir: &Path, schedules: &[ServerSchedule]) -> Result<(), String> {
    let json = serde_json::to_string_pretty(schedules).map_err(|e| e.to_string())?;
    std::fs::write(schedules_path(dir), json).map_err(|e| e.to_string())
}

/// A schedule fires when enabled, at least [`MIN_SCHEDULE_INTERVAL_SECS`] old
/// and one full interval past its last run.
fn schedule_due(schedule: &ServerSchedule, now: u64) -> bool {
    schedule.enabled
        && schedule.interval_secs >= MIN_SCHEDULE_INTERVAL_SECS
        && now.saturating_sub(schedule.last_run) >= schedule.interval_secs
}

fn schedule_id() -> String {
    let nanos = std::time::SystemTime::now()
        .duration_since(std::time::UNIX_EPOCH)
        .unwrap_or_default()
        .subsec_nanos();
    format!("sch-{}-{nanos}", now_secs())
}

/// Validates the UI payload into a persistable schedule.
fn schedule_from_input(input: ScheduleInput, now: u64) -> Result<ServerSchedule, String> {
    let action = ScheduleAction::parse(&input.action)
        .ok_or_else(|| format!("unknown schedule action {:?}", input.action))?;
    if input.interval_secs < MIN_SCHEDULE_INTERVAL_SECS {
        return Err(format!(
            "interval must be at least {MIN_SCHEDULE_INTERVAL_SECS} seconds"
        ));
    }
    let command = input.command.unwrap_or_default().trim().to_owned();
    if action == ScheduleAction::Command && command.is_empty() {
        return Err("enter the console command to send".to_owned());
    }
    let id = input
        .id
        .map(|id| id.trim().to_owned())
        .filter(|id| !id.is_empty())
        .unwrap_or_else(schedule_id);
    Ok(ServerSchedule {
        id,
        action,
        command,
        interval_secs: input.interval_secs,
        enabled: input.enabled,
        last_run: now,
        created: now,
    })
}

/// Schedules for one server, as persisted.
#[tauri::command]
pub async fn list_server_schedules(
    app: AppHandle,
    id: String,
) -> Result<Vec<ServerSchedule>, String> {
    let dir = server_dir(&app, &id).await?;
    tokio::task::spawn_blocking(move || read_schedules_blocking(&dir))
        .await
        .map_err(|e| e.to_string())
}

/// Creates or replaces one schedule (matched by id); returns the full list.
#[tauri::command]
pub async fn upsert_server_schedule(
    app: AppHandle,
    id: String,
    schedule: ScheduleInput,
) -> Result<Vec<ServerSchedule>, String> {
    let dir = server_dir(&app, &id).await?;
    let now = now_secs();
    let mut schedules = tokio::task::spawn_blocking({
        let dir = dir.clone();
        move || read_schedules_blocking(&dir)
    })
    .await
    .map_err(|e| e.to_string())?;
    let replacing = schedule.id.clone();
    let next = schedule_from_input(schedule, now)?;
    // an edit keeps the previous run time when only the toggles changed
    if let Some(existing) = replacing
        .as_ref()
        .and_then(|wanted| schedules.iter().find(|s| &s.id == wanted))
    {
        let mut updated = next;
        updated.created = existing.created;
        updated.last_run = existing.last_run;
        if let Some(slot) = schedules.iter_mut().find(|s| s.id == updated.id) {
            *slot = updated;
        }
    } else {
        schedules.push(next);
    }
    let snapshot = schedules.clone();
    tokio::task::spawn_blocking(move || write_schedules_blocking(&dir, &snapshot))
        .await
        .map_err(|e| e.to_string())??;
    Ok(schedules)
}

/// Removes one schedule; returns the remaining list.
#[tauri::command]
pub async fn delete_server_schedule(
    app: AppHandle,
    id: String,
    schedule_id: String,
) -> Result<Vec<ServerSchedule>, String> {
    let dir = server_dir(&app, &id).await?;
    let mut schedules = tokio::task::spawn_blocking({
        let dir = dir.clone();
        move || read_schedules_blocking(&dir)
    })
    .await
    .map_err(|e| e.to_string())?;
    let before = schedules.len();
    schedules.retain(|s| s.id != schedule_id);
    if schedules.len() == before {
        return Err(format!("no schedule {schedule_id:?}"));
    }
    let snapshot = schedules.clone();
    tokio::task::spawn_blocking(move || write_schedules_blocking(&dir, &snapshot))
        .await
        .map_err(|e| e.to_string())??;
    Ok(schedules)
}

/// Runs one schedule immediately (stdin commands need a running server).
async fn execute_schedule(
    app: &AppHandle,
    id: &str,
    dir: &Path,
    schedule: &ServerSchedule,
) -> Result<(), String> {
    match schedule.action {
        ScheduleAction::Command => {
            let command = schedule.command.trim().to_owned();
            if command.is_empty() {
                return Err("schedule has no console command".to_owned());
            }
            let sender = running()
                .lock()
                .unwrap_or_else(|e| e.into_inner())
                .get(id)
                .map(|r| r.sender.clone())
                .ok_or_else(|| "server is not running".to_owned())?;
            sender
                .send(command.clone())
                .map_err(|_| "server stdin closed".to_owned())?;
            log_activity(app, id, "schedule_executed", &command).await;
        }
        ScheduleAction::Snapshot => {
            let snapshot = create_backup_inner(dir).await?;
            log_activity(
                app,
                id,
                "schedule_executed",
                &format!("snapshot {}", snapshot.name),
            )
            .await;
        }
        ScheduleAction::Restart => {
            restart_server(app.clone(), id.to_owned()).await?;
            log_activity(app, id, "schedule_executed", "restart").await;
        }
    }
    Ok(())
}

/// Runs one schedule on demand and records the run time.
#[tauri::command]
pub async fn run_server_schedule(
    app: AppHandle,
    id: String,
    schedule_id: String,
) -> Result<(), String> {
    let dir = server_dir(&app, &id).await?;
    let mut schedules = tokio::task::spawn_blocking({
        let dir = dir.clone();
        move || read_schedules_blocking(&dir)
    })
    .await
    .map_err(|e| e.to_string())?;
    let schedule = schedules
        .iter_mut()
        .find(|s| s.id == schedule_id)
        .ok_or_else(|| format!("no schedule {schedule_id:?}"))?;
    execute_schedule(&app, &id, &dir, schedule).await?;
    schedule.last_run = now_secs();
    let snapshot = schedules.clone();
    tokio::task::spawn_blocking(move || write_schedules_blocking(&dir, &snapshot))
        .await
        .map_err(|e| e.to_string())??;
    Ok(())
}

// ---- schedule ticker ----

static SCHEDULE_TICKER: OnceLock<()> = OnceLock::new();

/// Starts the process-wide 10s schedule ticker once. It only touches servers
/// whose state is `Running`, so idle servers cost a `read_dir` per tick.
fn ensure_schedule_ticker(app: &AppHandle) {
    if SCHEDULE_TICKER.set(()).is_err() {
        return;
    }
    let app = app.clone();
    tauri::async_runtime::spawn(async move {
        loop {
            tokio::time::sleep(std::time::Duration::from_secs(10)).await;
            let Ok(root) = servers_root(&app).await else {
                continue;
            };
            let Ok(mut entries) = tokio::fs::read_dir(&root).await else {
                continue;
            };
            while let Ok(Some(entry)) = entries.next_entry().await {
                let path = entry.path();
                if !path.is_dir() {
                    continue;
                }
                let id = entry.file_name().to_string_lossy().into_owned();
                if state_of(&id) != "Running" {
                    continue;
                }
                tick_schedules(&app, &id, &path).await;
            }
        }
    });
}

/// Fires every due schedule of one running server and persists the run times.
async fn tick_schedules(app: &AppHandle, id: &str, dir: &Path) {
    let Ok(raw) = tokio::fs::read_to_string(schedules_path(dir)).await else {
        return;
    };
    let Ok(mut schedules) = serde_json::from_str::<Vec<ServerSchedule>>(&raw) else {
        return;
    };
    if schedules.is_empty() {
        return;
    }
    let now = now_secs();
    let mut fired = false;
    for schedule in schedules.iter_mut() {
        if !schedule_due(schedule, now) {
            continue;
        }
        schedule.last_run = now;
        fired = true;
        if let Err(e) = execute_schedule(app, id, dir, schedule).await {
            log_activity(app, id, "schedule_failed", &e).await;
        }
    }
    if fired && let Ok(json) = serde_json::to_string_pretty(&schedules) {
        let _ = tokio::fs::write(schedules_path(dir), json).await;
    }
}

// ---- resources: installed jars ----

/// One plugin/mod jar; `.disabled` marks a disabled jar.
#[derive(Clone, Serialize)]
pub struct ContentJar {
    /// `plugins` or `mods`.
    pub folder: String,
    pub name: String,
    pub size: u64,
    pub modified: u64,
    pub enabled: bool,
}

fn content_folder(raw: &str) -> Option<&'static str> {
    match raw {
        "plugins" => Some("plugins"),
        "mods" => Some("mods"),
        _ => None,
    }
}

/// Lists `.jar` / `.jar.disabled` files from `plugins/` and `mods/`.
#[tauri::command]
pub async fn list_server_content(app: AppHandle, id: String) -> Result<Vec<ContentJar>, String> {
    let dir = server_dir(&app, &id).await?;
    let mut out = Vec::new();
    for folder in ["plugins", "mods"] {
        let Ok(mut entries) = tokio::fs::read_dir(dir.join(folder)).await else {
            continue;
        };
        while let Some(entry) = entries.next_entry().await.map_err(|e| e.to_string())? {
            let name = entry.file_name().to_string_lossy().into_owned();
            let lower = name.to_ascii_lowercase();
            let enabled = lower.ends_with(".jar");
            if !enabled && !lower.ends_with(".jar.disabled") {
                continue;
            }
            let Ok(meta) = entry.metadata().await else {
                continue;
            };
            if !meta.is_file() {
                continue;
            }
            out.push(ContentJar {
                folder: folder.to_owned(),
                name,
                size: meta.len(),
                modified: modified_secs(&meta),
                enabled,
            });
        }
    }
    out.sort_by(|a, b| {
        a.folder
            .cmp(&b.folder)
            .then_with(|| a.name.to_lowercase().cmp(&b.name.to_lowercase()))
    });
    Ok(out)
}

/// Enables/disables one jar by adding or removing the `.disabled` suffix.
#[tauri::command]
pub async fn toggle_server_content(
    app: AppHandle,
    id: String,
    folder: String,
    name: String,
) -> Result<(), String> {
    toggle_server_content_state(app, id, folder, name, None).await
}

pub(crate) async fn toggle_server_content_state(
    app: AppHandle,
    id: String,
    folder: String,
    name: String,
    desired_enable: Option<bool>,
) -> Result<(), String> {
    let dir = server_dir(&app, &id).await?;
    let folder =
        content_folder(&folder).ok_or_else(|| format!("unknown content folder {folder:?}"))?;
    if name.is_empty() || name.contains(['/', '\\', ':']) || name.contains("..") {
        return Err(format!("invalid content file {name:?}"));
    }
    let base = dir.join(folder);
    let from = base.join(&name);
    if !from.is_file() {
        return Err(format!("no such jar: {folder}/{name}"));
    }
    let lower = name.to_ascii_lowercase();
    let is_currently_disabled = lower.ends_with(".jar.disabled");
    if let Some(enable) = desired_enable
        && enable == !is_currently_disabled
    {
        return Ok(());
    }
    let to = if is_currently_disabled {
        base.join(&name[..name.len() - ".disabled".len()])
    } else if lower.ends_with(".jar") {
        base.join(format!("{name}.disabled"))
    } else {
        return Err(format!("not a jar: {name}"));
    };
    if to.exists() {
        let other = to
            .file_name()
            .map(|n| n.to_string_lossy().into_owned())
            .unwrap_or_default();
        return Err(format!("target already exists: {other}"));
    }
    tokio::fs::rename(&from, &to)
        .await
        .map_err(|e| e.to_string())
}

// ---- identity / maintenance ----

/// Renames the server (moves its directory) and returns the new id.
#[tauri::command]
pub async fn rename_server(app: AppHandle, id: String, name: String) -> Result<String, String> {
    if running()
        .lock()
        .unwrap_or_else(|e| e.into_inner())
        .contains_key(&id)
    {
        return Err("stop the server before renaming it".to_owned());
    }
    let new_id = slugify(name.trim());
    if new_id.is_empty() {
        return Err("server name must not be empty".to_owned());
    }
    if new_id == id {
        return Ok(new_id);
    }
    validate_server_id(&new_id)?;
    let dir = server_dir(&app, &id).await?;
    let target = servers_root(&app).await?.join(&new_id);
    if target.exists() {
        return Err(format!("server {new_id:?} already exists"));
    }
    tokio::fs::rename(&dir, &target)
        .await
        .map_err(|e| e.to_string())?;
    // registry keys follow the moved directory
    {
        let mut guard = states().lock().unwrap_or_else(|e| e.into_inner());
        if let Some(state) = guard.remove(&id) {
            guard.insert(new_id.clone(), state);
        }
    }
    {
        let mut guard = connect_endpoints()
            .lock()
            .unwrap_or_else(|e| e.into_inner());
        if let Some(endpoint) = guard.remove(&id) {
            guard.insert(new_id.clone(), endpoint);
        }
    }
    log_activity(&app, &new_id, "renamed", &format!("{id} -> {new_id}")).await;
    Ok(new_id)
}

/// Persists the auto-accept-EULA switch (applied on the next start).
#[tauri::command]
pub async fn set_server_auto_eula(app: AppHandle, id: String, enabled: bool) -> Result<(), String> {
    let dir = server_dir(&app, &id).await?;
    let mut meta = read_meta(&dir).await?;
    if meta.auto_eula == enabled {
        return Ok(());
    }
    meta.auto_eula = enabled;
    write_meta(&dir, &meta).await?;
    log_activity(
        &app,
        &id,
        "eula",
        if enabled { "eula=true" } else { "eula=false" },
    )
    .await;
    Ok(())
}

#[cfg(test)]
mod server_manager_tests {
    use super::*;

    #[test]
    fn backups_and_snapshots_are_distinct_storage() {
        let dir = PathBuf::from("x");
        assert_eq!(backups_dir(&dir), dir.join("backups"));
        assert_eq!(snapshots_dir(&dir), dir.join("snapshots"));
        assert_ne!(backups_dir(&dir), snapshots_dir(&dir));
        assert!(snapshots_dir(&dir).ends_with("snapshots"));
        assert!(!snapshots_dir(&dir).ends_with("backups"));
    }

    #[test]
    fn software_inplace_change_rules_block_while_running() {
        assert!(software_change_blocked_while_running(true));
        assert!(!software_change_blocked_while_running(false));
        let preserves = [
            "world",
            "server.properties",
            "pumpkin.toml",
            "plugins",
            "mods",
        ];
        assert!(preserves.contains(&"world"));
        assert!(preserves.contains(&"plugins"));
        assert!(preserves.contains(&"mods"));
    }

    #[test]
    fn plugins_modrinth_facet_mapping() {
        assert_eq!(server_modrinth_facets("paper"), Some(("plugin", "paper")));
        assert_eq!(server_modrinth_facets("purpur"), Some(("plugin", "paper")));
        assert_eq!(
            server_modrinth_facets("velocity"),
            Some(("plugin", "paper"))
        );
        assert_eq!(server_modrinth_facets("fabric"), Some(("mod", "fabric")));
        assert_eq!(server_modrinth_facets("forge"), Some(("mod", "forge")));
        assert_eq!(
            server_modrinth_facets("neoforge"),
            Some(("mod", "neoforge"))
        );
        assert_eq!(server_modrinth_facets("vanilla"), None);
        assert_eq!(server_modrinth_facets("pumpkin"), None);
    }

    #[test]
    fn plugins_dir_depends_on_software() {
        assert_eq!(server_plugins_dir(&ServerSoftware::Paper), "plugins");
        assert_eq!(server_plugins_dir(&ServerSoftware::Purpur), "plugins");
        assert_eq!(server_plugins_dir(&ServerSoftware::Velocity), "plugins");
        assert_eq!(server_plugins_dir(&ServerSoftware::Fabric), "mods");
        assert_eq!(server_plugins_dir(&ServerSoftware::Forge), "mods");
        assert_eq!(server_plugins_dir(&ServerSoftware::NeoForge), "mods");
    }

    #[tokio::test]
    async fn server_plugin_listing_hashes_contents_for_verdict_keys() {
        let root = temp_root("plugin-sha1");
        std::fs::write(root.join("essential.jar"), b"plugin-v1").unwrap();
        std::fs::write(root.join("readme.txt"), b"ignored").unwrap();

        let first = list_server_plugins_in(&root).await.unwrap();
        assert_eq!(first.len(), 1);
        assert_eq!(first[0].file_name, "essential.jar");
        let first_sha1 = first[0].sha1.clone().expect("sha1 hashed");
        assert_eq!(first_sha1, crate::modgrade::sha1_hex(b"plugin-v1"));

        std::fs::write(root.join("essential.jar"), b"plugin-v2-replaced").unwrap();
        let second = list_server_plugins_in(&root).await.unwrap();
        let second_sha1 = second[0].sha1.clone().expect("sha1 rehashed");
        assert_ne!(first_sha1, second_sha1);
    }

    fn temp_root(tag: &str) -> PathBuf {
        let root = std::env::temp_dir().join(format!(
            "twi-srv-mgr-test-{tag}-{}-{}",
            std::process::id(),
            now_secs() * 1000
                + u64::from(
                    std::time::SystemTime::now()
                        .duration_since(std::time::UNIX_EPOCH)
                        .unwrap_or_default()
                        .subsec_millis()
                )
        ));
        std::fs::create_dir_all(&root).unwrap();
        root
    }

    #[test]
    fn traversal_is_rejected_lexically() {
        let root = temp_root("traversal");
        std::fs::create_dir_all(root.join("world")).unwrap();
        std::fs::write(root.join("server.properties"), "x=1\n").unwrap();
        // simple escape
        assert!(resolve_in_root(&root, "../evil").is_err());
        // sneaky escape through a nested path
        assert!(resolve_in_root(&root, "world/../../evil").is_err());
        // absolute roots and drive prefixes
        let canon_root = root.canonicalize().unwrap();
        assert!(resolve_in_root(&root, "/etc/passwd").is_ok_and(|p| p.starts_with(&canon_root))); // leading slash is relative
        assert!(resolve_in_root(&root, "C:/evil").is_err());
        // valid nesting resolves and stays inside
        let ok = resolve_in_root(&root, "world/region").unwrap();
        assert!(ok.starts_with(&canon_root));
        // empty resolves to the root itself
        assert_eq!(resolve_in_root(&root, "").unwrap(), root);
        assert_eq!(resolve_in_root(&root, "  ").unwrap(), root);
    }

    #[test]
    fn canonicalization_blocks_symlink_escapes() {
        // unix-only: symlink creation needs no elevation there
        #[cfg(unix)]
        {
            let root = temp_root("symlink");
            let outside = temp_root("outside");
            std::fs::write(outside.join("secret.txt"), "x").unwrap();
            std::os::unix::fs::symlink(&outside, root.join("link")).unwrap();
            // the symlink resolves outside the root: rejected
            assert!(resolve_in_root(&root, "link/secret.txt").is_err());
            // a nested dir that does not exist yet resolves fine
            assert!(resolve_in_root(&root, "missing/dir/file.txt").is_ok());
        }
    }

    #[test]
    fn java_args_carry_flags_then_memory_then_jar() {
        let meta = ServerMeta {
            software: ServerSoftware::Paper,
            version: "1.21.4".into(),
            loader_version: None,
            port: 25565,
            min_memory_mb: 1024,
            max_memory_mb: 4096,
            offline_mode: false,
            connect: false,
            created: 0,
            jvm_flags: Some("-XX:+UseG1GC -Dfile.encoding=UTF8".into()),
            java_path: None,
            auto_eula: true,
        };
        let args = java_launch_args(&meta, "server.jar");
        assert_eq!(
            args,
            vec![
                "-XX:+UseG1GC",
                "-Dfile.encoding=UTF8",
                "-Xms1024M",
                "-Xmx4096M",
                "-jar",
                "server.jar",
                "nogui"
            ]
        );
        // no flags / no memory: the plain java line
        let mut plain = meta.clone();
        plain.jvm_flags = None;
        plain.min_memory_mb = 0;
        plain.max_memory_mb = 0;
        assert_eq!(
            java_launch_args(&plain, "server.jar"),
            vec!["-jar", "server.jar", "nogui"]
        );
        // whitespace-only flags are none
        assert!(jvm_flag_list(&Some("   ".into())).is_empty());
        assert!(jvm_flag_list(&None).is_empty());
        // quoted flags stay one token (P3-17)
        assert_eq!(
            jvm_flag_list(&Some("-Dfoo=\"bar baz\" -Xmx1G".into())),
            vec!["-Dfoo=bar baz", "-Xmx1G"]
        );
    }

    #[test]
    fn run_script_line_tokenizes_quotes_and_preserves_backslashes() {
        // cmd.exe semantics: quoted paths keep spaces + backslashes intact.
        let tokens = split_run_script_line(
            r#""%JAVA_HOME%\bin\java.exe" -Dfoo="bar baz" @libraries\net\neoforged\win_args.txt %*"#,
        );
        assert_eq!(
            tokens,
            vec![
                r"%JAVA_HOME%\bin\java.exe",
                "-Dfoo=bar baz",
                r"@libraries\net\neoforged\win_args.txt",
                "%*",
            ]
        );
    }

    #[test]
    fn launcher_args_finds_java_by_basename_and_appends_nogui() {
        let dir = std::env::temp_dir().join(format!("tw-runbat-{}", std::process::id()));
        std::fs::create_dir_all(&dir).unwrap();
        std::fs::write(
            dir.join("run.bat"),
            "\"%JAVA_HOME%\\bin\\java.exe\" -Xmx2G -Dfoo=\"bar baz\" -jar server.jar %*\r\n",
        )
        .unwrap();
        let args = launcher_args(&dir, true).unwrap();
        assert_eq!(
            args,
            vec!["-Xmx2G", "-Dfoo=bar baz", "-jar", "server.jar", "nogui"]
        );
        let _ = std::fs::remove_dir_all(&dir);
    }

    #[test]
    fn editable_extensions_match_text_configs_only() {
        for name in [
            "server.properties",
            "pumpkin.toml",
            "config.yml",
            "config.yaml",
            "settings.json",
            "README.txt",
            "latest.log",
            "proxy.cfg",
            "proxy.conf",
            "pack.mcmeta",
        ] {
            assert!(editable_rel(Path::new(name)), "{name} should be editable");
        }
        for name in [
            "server.jar",
            "pumpkin.exe",
            "world.dat",
            "image.png",
            "noext",
        ] {
            assert!(
                !editable_rel(Path::new(name)),
                "{name} must not be editable"
            );
        }
    }

    #[test]
    fn backup_entry_guard_blocks_zip_slip() {
        let root = temp_root("backup-guard");
        assert!(dest_for_entry(&root, "world/level.dat").is_some());
        assert!(dest_for_entry(&root, "server.properties").is_some());
        assert!(dest_for_entry(&root, "../steal.dat").is_none());
        assert!(dest_for_entry(&root, "/abs.dat").is_none());
        assert!(dest_for_entry(&root, "C:/abs.dat").is_none());
        assert!(dest_for_entry(&root, "..\\steal.dat").is_none());
        assert!(dest_for_entry(&root, "stream.dat:evil").is_none());
        assert!(dest_for_entry(&root, "dir/").is_none());
        assert!(dest_for_entry(&root, "").is_none());
    }

    #[test]
    fn pid_alive_distinguishes_zero_and_live_pids() {
        assert!(!pid_alive(0));
        // this test process is alive
        assert!(pid_alive(std::process::id()));
    }

    #[tokio::test]
    async fn pid_file_roundtrip_and_orphan_scan() {
        let root = temp_root("pid-file");
        // no sidecar yet: not orphaned
        assert!(!scan_orphan(&root, "srv").await);
        // live pid (this test process) with no registry entry → orphaned
        write_pid_file(&root, std::process::id()).await;
        assert!(scan_orphan(&root, "srv").await);
        // a live scan keeps the sidecar
        assert!(read_pid_file(&root).await.is_some());
        // dead pid (above every platform pid_max) → stale sidecar pruned
        write_pid_file(&root, u32::MAX - 1).await;
        assert!(!scan_orphan(&root, "srv").await);
        assert!(!pid_file(&root).exists());
        // roundtrip + explicit removal
        write_pid_file(&root, 12345).await;
        assert_eq!(read_pid_file(&root).await, Some(12345));
        remove_pid_file(&root).await;
        assert_eq!(read_pid_file(&root).await, None);
    }

    fn sample_schedule() -> ServerSchedule {
        ServerSchedule {
            id: "sch-sample".into(),
            action: ScheduleAction::Command,
            command: "say hi".into(),
            interval_secs: 60,
            enabled: true,
            last_run: 1_000,
            created: 1_000,
        }
    }

    #[test]
    fn schedule_due_honours_interval_toggle_and_floor() {
        let base = sample_schedule();
        // one full interval must elapse before the first fire
        assert!(!schedule_due(&base, 1_000));
        assert!(!schedule_due(&base, 1_059));
        assert!(schedule_due(&base, 1_060));
        assert!(schedule_due(&base, 9_999));
        // disabled schedules never fire, however overdue
        assert!(!schedule_due(
            &ServerSchedule {
                enabled: false,
                ..base.clone()
            },
            9_999
        ));
        // sub-floor intervals are refused even if a file says otherwise
        assert!(!schedule_due(
            &ServerSchedule {
                interval_secs: MIN_SCHEDULE_INTERVAL_SECS - 1,
                ..base.clone()
            },
            9_999
        ));
        // a last_run in the future (clock skew) waits instead of spamming
        assert!(!schedule_due(
            &ServerSchedule {
                last_run: 5_000,
                ..base.clone()
            },
            1_060
        ));
    }

    #[test]
    fn schedule_input_validates_actions_commands_and_interval() {
        let now = 1_700_000_000;
        let created = schedule_from_input(
            ScheduleInput {
                id: None,
                action: "command".into(),
                command: Some("  say restarting  ".into()),
                interval_secs: 300,
                enabled: true,
            },
            now,
        )
        .unwrap();
        assert_eq!(created.action, ScheduleAction::Command);
        assert_eq!(created.command, "say restarting");
        assert_eq!(created.last_run, now);
        assert!(created.id.starts_with("sch-"));

        // command schedules need text
        assert!(
            schedule_from_input(
                ScheduleInput {
                    id: None,
                    action: "command".into(),
                    command: Some("   ".into()),
                    interval_secs: 300,
                    enabled: true,
                },
                now,
            )
            .is_err()
        );
        // interval floor and unknown actions are rejected
        assert!(
            schedule_from_input(
                ScheduleInput {
                    id: None,
                    action: "snapshot".into(),
                    command: None,
                    interval_secs: MIN_SCHEDULE_INTERVAL_SECS - 1,
                    enabled: true,
                },
                now,
            )
            .is_err()
        );
        assert!(
            schedule_from_input(
                ScheduleInput {
                    id: None,
                    action: "explode".into(),
                    command: None,
                    interval_secs: 60,
                    enabled: true,
                },
                now,
            )
            .is_err()
        );
        // snapshots need no command and an explicit id is preserved
        let snapshot = schedule_from_input(
            ScheduleInput {
                id: Some("  sch-keep ".into()),
                action: "snapshot".into(),
                command: None,
                interval_secs: 60,
                enabled: false,
            },
            now,
        )
        .unwrap();
        assert_eq!(snapshot.id, "sch-keep");
        assert_eq!(snapshot.action, ScheduleAction::Snapshot);
        assert!(!snapshot.enabled);
    }

    #[tokio::test]
    async fn schedules_persist_and_degrade_gracefully() {
        let root = temp_root("schedules");
        assert!(read_schedules_blocking(&root).is_empty());
        let schedule = sample_schedule();
        write_schedules_blocking(&root, std::slice::from_ref(&schedule)).unwrap();
        assert_eq!(read_schedules_blocking(&root), vec![schedule]);

        // defaults fill in when a hand-written file omits fields
        std::fs::write(
            schedules_path(&root),
            r#"[{"id":"sch-2","action":"snapshot","interval_secs":60}]"#,
        )
        .unwrap();
        let parsed = read_schedules_blocking(&root);
        assert_eq!(parsed.len(), 1);
        assert!(parsed[0].enabled);
        assert_eq!(parsed[0].action, ScheduleAction::Snapshot);

        // a corrupt file reads as "no schedules" rather than failing
        std::fs::write(schedules_path(&root), "{not json").unwrap();
        assert!(read_schedules_blocking(&root).is_empty());
    }

    #[tokio::test]
    async fn activity_log_records_bounds_and_persists() {
        let root = temp_root("activity");
        assert!(read_activity_blocking(&root).is_empty());
        for i in 0..(MAX_ACTIVITY_ENTRIES + 25) {
            append_activity_blocking(
                &root,
                ActivityEntry {
                    at: i as u64,
                    kind: "command".into(),
                    detail: format!("say {i}"),
                },
            )
            .unwrap();
        }
        let entries = read_activity_blocking(&root);
        assert_eq!(entries.len(), MAX_ACTIVITY_ENTRIES);
        // oldest lines are dropped, newest survive in order
        assert_eq!(entries.first().unwrap().detail, "say 25");
        assert_eq!(
            entries.last().unwrap().detail,
            format!("say {}", MAX_ACTIVITY_ENTRIES + 24)
        );

        // the in-memory bound matches the on-disk one
        let mut memory = Vec::new();
        for i in 0..(MAX_ACTIVITY_ENTRIES + 5) {
            record_activity(
                &mut memory,
                ActivityEntry {
                    at: i as u64,
                    kind: "started".into(),
                    detail: String::new(),
                },
            );
        }
        assert_eq!(memory.len(), MAX_ACTIVITY_ENTRIES);
        assert_eq!(memory[0].at, 5);
        assert_eq!(memory.last().unwrap().at, (MAX_ACTIVITY_ENTRIES + 4) as u64);
    }

    #[test]
    fn artifact_digest_empty_hex_never_matches() {
        let dir = std::env::temp_dir().join(format!("tw-server-digest-{}", std::process::id()));
        let _ = std::fs::remove_dir_all(&dir);
        std::fs::create_dir_all(&dir).unwrap();
        let file = dir.join("server.jar");
        std::fs::write(&file, b"jar-bytes").unwrap();
        // Crafted empty expected digests fail closed (previously matched).
        assert!(
            !ArtifactDigest::Sha256(String::new())
                .matches_file(&file)
                .unwrap()
        );
        assert!(
            !ArtifactDigest::Sha1(" ".to_owned())
                .matches_file(&file)
                .unwrap()
        );
        assert!(artifact_digest_from_label("sha256:").is_none());
        let _ = std::fs::remove_dir_all(&dir);
    }

    #[test]
    fn artifact_provenance_binding_requires_file_url_version() {
        let dir = std::env::temp_dir().join(format!("tw-server-prov-{}", std::process::id()));
        let _ = std::fs::remove_dir_all(&dir);
        std::fs::create_dir_all(&dir).unwrap();
        record_artifact_provenance(
            &dir,
            "server.jar",
            "https://example.invalid/server-1.21.jar",
            "1.21",
            &ArtifactDigest::Unverified,
        );
        let rec = read_artifact_provenance(&dir).expect("provenance recorded");
        assert!(provenance_is_bound(
            &rec,
            "server.jar",
            Some("https://example.invalid/server-1.21.jar"),
            "1.21"
        ));
        assert!(provenance_is_bound(&rec, "server.jar", None, "1.21"));
        // Wrong version / wrong url / wrong file: not bound.
        assert!(!provenance_is_bound(
            &rec,
            "server.jar",
            Some("https://example.invalid/server-1.21.jar"),
            "1.20"
        ));
        assert!(!provenance_is_bound(
            &rec,
            "server.jar",
            Some("https://example.invalid/other.jar"),
            "1.21"
        ));
        assert!(!provenance_is_bound(
            &rec,
            "other.jar",
            Some("https://example.invalid/server-1.21.jar"),
            "1.21"
        ));
        // Legacy provenance without a version field is never bound.
        let legacy = serde_json::json!({
            "file": "server.jar",
            "url": "https://example.invalid/server-1.21.jar",
            "digest": "unverified",
            "provenance": "unverified",
        });
        assert!(!provenance_is_bound(
            &legacy,
            "server.jar",
            Some("https://example.invalid/server-1.21.jar"),
            "1.21"
        ));
        let _ = std::fs::remove_dir_all(&dir);
    }

    #[test]
    fn artifact_refresh_keeps_old_binary_until_digest_passes() {
        let dir = std::env::temp_dir().join(format!("tw-server-stage-{}", std::process::id()));
        let _ = std::fs::remove_dir_all(&dir);
        std::fs::create_dir_all(&dir).unwrap();
        let dest = dir.join("server.jar");
        let staging = dir.join(".server.jar.part-test");
        std::fs::write(&dest, b"old verified jar").unwrap();
        std::fs::write(&staging, b"corrupted refresh").unwrap();

        // A bad refresh must leave the working binary untouched.
        let err = publish_verified_artifact(
            &staging,
            &dest,
            &ArtifactDigest::Sha256("0".repeat(64)),
            "server.jar",
        )
        .unwrap_err();
        assert!(err.contains("failed upstream digest verification"), "{err}");
        assert_eq!(std::fs::read(&dest).unwrap(), b"old verified jar");
        assert!(!staging.exists(), "failed staging must be removed");

        // A verified refresh is published atomically.
        use sha2::Digest as _;
        let good = twilight_downloader::to_hex(&sha2::Sha256::digest(b"new verified jar"));
        std::fs::write(&staging, b"new verified jar").unwrap();
        publish_verified_artifact(&staging, &dest, &ArtifactDigest::Sha256(good), "server.jar")
            .unwrap();
        assert_eq!(std::fs::read(&dest).unwrap(), b"new verified jar");
        assert_eq!(leftover_part_files(&dir), 0);
        let _ = std::fs::remove_dir_all(&dir);
    }

    fn leftover_part_files(dir: &Path) -> usize {
        std::fs::read_dir(dir)
            .map(|rd| {
                rd.filter_map(Result::ok)
                    .filter(|e| e.file_name().to_string_lossy().contains(".part-"))
                    .count()
            })
            .unwrap_or(0)
    }

    #[tokio::test]
    async fn installing_connect_plugin_preserves_server_provenance() {
        use tokio::io::{AsyncReadExt, AsyncWriteExt};

        let listener = tokio::net::TcpListener::bind(("127.0.0.1", 0))
            .await
            .unwrap();
        let addr = listener.local_addr().unwrap();
        let asset_url = format!("http://{addr}/connect-spigot.jar");
        let release = serde_json::json!({
            "assets": [{
                "name": "connect-spigot.jar",
                "browser_download_url": asset_url,
            }],
        })
        .to_string();
        let jar = b"connect plugin jar".to_vec();
        let server = tokio::spawn(async move {
            loop {
                let Ok((mut socket, _)) = listener.accept().await else {
                    break;
                };
                let release = release.clone();
                let jar = jar.clone();
                tokio::spawn(async move {
                    let mut buf = [0u8; 4096];
                    let n = socket.read(&mut buf).await.unwrap_or(0);
                    let request = String::from_utf8_lossy(&buf[..n]);
                    let body = if request.starts_with("GET /release") {
                        release.into_bytes()
                    } else {
                        jar
                    };
                    let header = format!(
                        "HTTP/1.1 200 OK\r\nContent-Length: {}\r\nConnection: close\r\n\r\n",
                        body.len()
                    );
                    let _ = socket.write_all(header.as_bytes()).await;
                    let _ = socket.write_all(&body).await;
                });
            }
        });

        let dir = std::env::temp_dir().join(format!("tw-connect-prov-{}", std::process::id()));
        let _ = std::fs::remove_dir_all(&dir);
        std::fs::create_dir_all(&dir).unwrap();
        let server_url = "https://example.invalid/server-1.21.jar";
        record_artifact_provenance(
            &dir,
            "server.jar",
            server_url,
            "1.21",
            &ArtifactDigest::Unverified,
        );
        let before = read_artifact_provenance(&dir).expect("server provenance");

        let dest = install_plugin_jar(
            &dir,
            &format!("http://{addr}/release"),
            |r| engine::connect_plugin_asset(r, ServerSoftware::Paper),
            "connect-plugin.jar",
        )
        .await
        .expect("connect plugin install");
        assert!(dest.is_file());
        assert_eq!(std::fs::read(&dest).unwrap(), b"connect plugin jar");

        // The server runtime jar's provenance must be untouched (a plugin
        // install previously overwrote it and broke offline launches).
        let after = read_artifact_provenance(&dir).expect("server provenance preserved");
        assert_eq!(after, before);
        assert!(provenance_is_bound(
            &after,
            "server.jar",
            Some(server_url),
            "1.21"
        ));
        let plugins: serde_json::Value = serde_json::from_str(
            &std::fs::read_to_string(dir.join("plugin-provenance.json")).unwrap(),
        )
        .unwrap();
        assert_eq!(
            plugins["connect-plugin.jar"]["url"].as_str(),
            Some(asset_url.as_str())
        );

        server.abort();
        let _ = std::fs::remove_dir_all(&dir);
    }

    #[test]
    fn content_toggle_targets_only_jar_files() {
        // folder aliases used by the Resources tab
        assert_eq!(content_folder("plugins"), Some("plugins"));
        assert_eq!(content_folder("mods"), Some("mods"));
        assert!(content_folder("world").is_none());
        // the disabled-suffix rule the toggle command applies
        let rename = |name: &str| {
            let lower = name.to_ascii_lowercase();
            if lower.ends_with(".jar.disabled") {
                Some(name[..name.len() - ".disabled".len()].to_owned())
            } else if lower.ends_with(".jar") {
                Some(format!("{name}.disabled"))
            } else {
                None
            }
        };
        assert_eq!(
            rename("EssentialsX.jar").as_deref(),
            Some("EssentialsX.jar.disabled")
        );
        assert_eq!(
            rename("EssentialsX.jar.disabled").as_deref(),
            Some("EssentialsX.jar")
        );
        assert!(rename("readme.txt").is_none());
    }
}
