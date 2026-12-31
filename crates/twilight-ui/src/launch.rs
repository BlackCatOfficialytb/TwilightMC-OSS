// IPC bridge to the launch pipeline. Game output streams into the webview as
// `launch-log` events; the command resolves when the game process exits.

use std::collections::HashMap;
use std::path::{Path, PathBuf};
use std::sync::atomic::{AtomicBool, AtomicU32, Ordering};

use serde::Serialize;
use tauri::{AppHandle, Emitter};
use tokio::io::AsyncBufReadExt;
use tokio::sync::mpsc;
use twilight_auth::AccountType;
use twilight_cli::{LaunchConfig, run_launch_with};
use twilight_downloader::{ManifestOrigin, fetch_version_manifest, vanilla_sources};
use twilight_horizon::{
    InstallRequest, LaunchOptions, client_command, describe, ensure_resources, probe_launch_api,
    session_json,
};
use twilight_launch::{GcPreset, GcSettings, LaunchEvent};

use crate::accounts::{Settings, account_by_id, active_account, load_settings, settings_path};
use crate::devmode::{self, DevLaunchRecord};
use crate::instance::resolved_instances_root;
use crate::instances;

/// One game output line. `stream` is `"stdout"` or `"stderr"`.
#[derive(Clone, Serialize)]
struct LaunchLine {
    stream: &'static str,
    line: String,
}

#[derive(Clone, Serialize)]
#[serde(rename_all = "camelCase")]
struct LaunchExit {
    instance_id: String,
    exit_code: i32,
    killed_by_user: bool,
}

/// One game per app run: the pipeline stages artifacts in shared scratch dirs.
static RUNNING: AtomicBool = AtomicBool::new(false);
/// Live game pid (0 = none); set from the pipeline's `Started` event so
/// `kill_instance` can stop the process tree.
static GAME_PID: AtomicU32 = AtomicU32::new(0);
/// Set when the user explicitly requested a kill so non-zero exits from the
/// resulting signal are not reported as crashes.
static KILLED_BY_USER: AtomicBool = AtomicBool::new(false);
/// Most recent assembled command per instance, captured from the pipeline's
/// `Command` event for Developer Mode's "Copy Raw Launch Command" action.
static LAST_COMMAND: std::sync::Mutex<Option<(String, String)>> = std::sync::Mutex::new(None);

/// Exact command line of the last launch of `instance_id` (Developer Mode).
/// The unredacted form (which carries the real `--accessToken`) is gated
/// server-side on `settings.dev_mode` — a webview-supplied flag alone never
/// suffices.
#[tauri::command]
pub async fn get_raw_launch_command(
    app: AppHandle,
    instance_id: String,
    unredacted: Option<bool>,
) -> Result<String, String> {
    instances::validate_instance_id(&instance_id)?;
    if unredacted.unwrap_or(false) {
        let settings = load_settings(&settings_path(&app).await?).await;
        if !settings.dev_mode {
            return Err("unredacted launch command requires Developer Mode".to_owned());
        }
    }
    let cached = LAST_COMMAND.lock().map_err(|e| e.to_string())?;
    match cached.as_ref() {
        Some((id, command)) if id == &instance_id => Ok(if unredacted.unwrap_or(false) {
            command.clone()
        } else {
            devmode::redact_launch_command(command)
        }),
        _ => Err("launch this instance once to capture its raw command".to_owned()),
    }
}

/// Launches the instance `instance_id` from the shared instance library with
/// the UI storage layout: shared artifacts live under the app data dir,
/// staging stays in the OS temp. `server` quick-joins an address (`--server`);
/// `world` launches straight into a singleplayer world folder
/// (`--quickPlaySingleplayer`, 1.20+).
#[tauri::command]
pub async fn launch_instance(
    app: AppHandle,
    instance_id: String,
    server: Option<String>,
    world: Option<String>,
    launch_mode: Option<String>,
) -> Result<i32, String> {
    if RUNNING
        .compare_exchange(false, true, Ordering::SeqCst, Ordering::SeqCst)
        .is_err()
    {
        return Err("a game is already running".to_owned());
    }

    KILLED_BY_USER.store(false, Ordering::SeqCst);
    let result = run(&app, &instance_id, server, world, launch_mode).await;
    GAME_PID.store(0, Ordering::SeqCst);
    RUNNING.store(false, Ordering::SeqCst);
    result
}

/// Stops the running game by pid (Windows: process-tree kill).
#[tauri::command]
pub async fn kill_instance() -> Result<(), String> {
    let pid = GAME_PID.swap(0, Ordering::SeqCst);
    if pid == 0 {
        return Err("no game is running".to_owned());
    }
    KILLED_BY_USER.store(true, Ordering::SeqCst);
    kill_pid(pid).await
}

/// Deaf Mode pre-launch hook: flips `showSubtitles:true` in
/// `<game_dir>/options.txt` non-destructively — every other line (keybinds,
/// FOV, …) is preserved verbatim, CRLF/LF style included. Returns what
/// happened for the console diagnostic:
/// `created` | `updated` | `appended` | `already-set`.
pub(crate) fn ensure_deaf_subtitles(game_dir: &Path) -> Result<&'static str, String> {
    let path = game_dir.join("options.txt");
    if !path.exists() {
        // the pipeline creates the work dir anyway; doing it here too keeps
        // this helper self-sufficient for a fresh instance
        std::fs::create_dir_all(game_dir).map_err(|e| e.to_string())?;
        std::fs::write(&path, "showSubtitles:true\n").map_err(|e| e.to_string())?;
        return Ok("created");
    }
    let raw = std::fs::read_to_string(&path).map_err(|e| e.to_string())?;
    // `lines()` eats both \n and \r\n; the detected dominant style rebuilds
    // the file so every other line stays byte-identical
    let newline = if raw.contains("\r\n") { "\r\n" } else { "\n" };
    let trailing = raw.ends_with('\n');
    let mut updated = false;
    let mut lines = Vec::new();
    for line in raw.lines() {
        if line.starts_with("showSubtitles:") {
            if line == "showSubtitles:true" {
                return Ok("already-set");
            }
            lines.push("showSubtitles:true".to_owned());
            updated = true;
        } else {
            lines.push(line.to_owned());
        }
    }
    if updated {
        let mut out = lines.join(newline);
        if trailing {
            out.push_str(newline);
        }
        std::fs::write(&path, out).map_err(|e| e.to_string())?;
        return Ok("updated");
    }
    // no showSubtitles line at all: append one (newline before it when the
    // file does not end on its own)
    let mut out = raw;
    if !trailing && !out.is_empty() {
        out.push_str(newline);
    }
    out.push_str("showSubtitles:true\n");
    std::fs::write(&path, out).map_err(|e| e.to_string())?;
    Ok("appended")
}

async fn kill_pid(pid: u32) -> Result<(), String> {
    #[cfg(windows)]
    let mut cmd = {
        let mut c = tokio::process::Command::new("taskkill");
        c.args(["/PID", &pid.to_string(), "/T", "/F"]);
        c.creation_flags(twilight_launch::creation_flags(false));
        c
    };
    #[cfg(not(windows))]
    let mut cmd = {
        let mut c = tokio::process::Command::new("kill");
        c.arg(pid.to_string());
        c
    };
    let status = cmd.status().await.map_err(|e| e.to_string())?;
    if status.success() {
        Ok(())
    } else {
        Err(format!("failed to kill pid {pid} (exit {status})"))
    }
}

/// Streams one child pipe line-by-line into the console drawer.
async fn pump_lines<R: tokio::io::AsyncRead + Unpin>(
    reader: R,
    app: AppHandle,
    stream: &'static str,
) {
    let mut lines = tokio::io::BufReader::new(reader).lines();
    while let Ok(Some(line)) = lines.next_line().await {
        let _ = app.emit("launch-log", LaunchLine { stream, line });
    }
}

/// Horizon (native Rust engine) launch path.
///
/// The real contract is `horizon-client --resources <dir> --game-dir <dir>
/// --home <dir>` with the signed-in Microsoft session on stdin. Resources are
/// prepared from the player's own Mojang jar/asset objects on demand (never
/// bundled), and the prepared folder is shared across Horizon instances by
/// version. No JVM, no classpath, no Java loader tokens.
/// JVM debug flags for one launch. Returns an empty vector unless Developer
/// Mode is enabled, so a persisted JDWP/Mixin preference is inert by itself.
fn java_dev_flags(settings: &Settings) -> Vec<String> {
    if !settings.dev_mode {
        return Vec::new();
    }
    twilight_launch::dev_jvm_args(twilight_launch::DevDebugOptions {
        jdwp_enabled: settings.jdwp_enabled,
        jdwp_port: settings.jdwp_port,
        mixin_debug: settings.mixin_debug,
    })
}

/// Normalizes a launch mode (`normal` | `offline` | `demo`); anything else
/// falls back to `normal`.
pub(crate) fn resolve_launch_mode(raw: Option<&str>) -> &'static str {
    match raw.map(str::trim).unwrap_or("") {
        "offline" => "offline",
        "demo" => "demo",
        _ => "normal",
    }
}

/// Offline launch bypasses remote token refresh by swapping the active account
/// for an offline `Account::offline` profile. Other modes keep the account.
pub(crate) fn apply_launch_mode_account(
    mode: &str,
    active: Option<twilight_auth::Account>,
) -> Option<twilight_auth::Account> {
    if mode == "offline" {
        let username = active
            .as_ref()
            .map(|a| a.username.clone())
            .unwrap_or_else(|| "Player".to_owned());
        Some(twilight_auth::Account::offline(username))
    } else {
        active
    }
}

/// Profiler configuration (global settings; per-instance override only picks
/// the profiler name).
#[derive(Debug, Clone, PartialEq, Eq)]
pub(crate) struct ProfilerConfig {
    pub generic_args: String,
    pub jprofiler_lib: String,
    pub jprofiler_port: u16,
    pub jprofiler_config: String,
    pub visualvm_jmx_port: u16,
    pub visualvm_path: String,
}

impl Default for ProfilerConfig {
    fn default() -> Self {
        Self {
            generic_args: String::new(),
            jprofiler_lib: String::new(),
            jprofiler_port: 8849,
            jprofiler_config: String::new(),
            visualvm_jmx_port: 9010,
            visualvm_path: String::new(),
        }
    }
}

impl ProfilerConfig {
    fn from_settings(settings: &Settings) -> Self {
        let defaults = Self::default();
        Self {
            generic_args: settings.profiler_generic_args.clone().unwrap_or_default(),
            jprofiler_lib: settings.jprofiler_lib_path.clone().unwrap_or_default(),
            jprofiler_port: settings.jprofiler_port.unwrap_or(defaults.jprofiler_port),
            jprofiler_config: settings.jprofiler_config.clone().unwrap_or_default(),
            visualvm_jmx_port: settings
                .visualvm_jmx_port
                .unwrap_or(defaults.visualvm_jmx_port),
            visualvm_path: settings.visualvm_path.clone().unwrap_or_default(),
        }
    }
}

/// Resolves the active profiler: per-instance override wins over the global
/// setting; unknown values fall back to `none`.
pub(crate) fn resolve_profiler(meta: &instances::InstanceMeta, settings: &Settings) -> String {
    let raw = if meta.override_profiler {
        non_empty(meta.profiler.as_deref()).unwrap_or_else(|| "none".to_owned())
    } else {
        non_empty(settings.profiler.as_deref()).unwrap_or_else(|| "none".to_owned())
    };
    match raw.to_ascii_lowercase().as_str() {
        "generic" => "generic".to_owned(),
        "jprofiler" => "jprofiler".to_owned(),
        "visualvm" => "visualvm".to_owned(),
        _ => "none".to_owned(),
    }
}

/// Pure JVM-arg builders for each profiler. VisualVM/JMX flags are strictly
/// loopback-bound (`127.0.0.1`) and never listened on all interfaces.
pub(crate) fn profiler_jvm_args(profiler: &str, config: &ProfilerConfig) -> Vec<String> {
    match profiler {
        "generic" => config
            .generic_args
            .split_whitespace()
            .map(str::to_owned)
            .collect(),
        "jprofiler" => {
            let lib = config.jprofiler_lib.trim();
            if lib.is_empty() {
                return Vec::new();
            }
            let mut agent = format!("-agentpath:{lib}=port={}", config.jprofiler_port.max(1));
            let cfg = config.jprofiler_config.trim();
            if !cfg.is_empty() {
                agent.push_str(&format!(",config={cfg}"));
            }
            vec![agent]
        }
        "visualvm" => {
            let port = config.visualvm_jmx_port.max(1);
            vec![
                "-Dcom.sun.management.jmxremote".to_owned(),
                format!("-Dcom.sun.management.jmxremote.port={port}"),
                format!("-Dcom.sun.management.jmxremote.rmi.port={port}"),
                "-Dcom.sun.management.jmxremote.authenticate=false".to_owned(),
                "-Dcom.sun.management.jmxremote.ssl=false".to_owned(),
                "-Djava.rmi.server.hostname=127.0.0.1".to_owned(),
                "-Dcom.sun.management.jmxremote.local.only=true".to_owned(),
            ]
        }
        _ => Vec::new(),
    }
}

/// VisualVM connect arguments — loopback only.
pub(crate) fn visualvm_connect_args(port: u16) -> Vec<String> {
    vec!["--openjmx".to_owned(), format!("127.0.0.1:{}", port.max(1))]
}

/// Best-effort spawn of the configured VisualVM executable against loopback.
fn launch_visualvm(config: &ProfilerConfig) {
    let path = config.visualvm_path.trim();
    if path.is_empty() || !Path::new(path).is_file() {
        return;
    }
    let mut cmd = std::process::Command::new(path);
    cmd.args(visualvm_connect_args(config.visualvm_jmx_port));
    cmd.stdout(std::process::Stdio::null());
    cmd.stderr(std::process::Stdio::null());
    let _ = cmd.spawn();
}

/// The launcher-managed release store. A binary outside it is a local build
/// or an unsigned artifact, which needs an explicit opt-in in Dev Mode.
fn horizon_is_official(binary: &Path, shared_dir: &Path) -> bool {
    binary.starts_with(shared_dir.join("horizon-releases"))
}

#[derive(Debug, Clone, PartialEq, Eq)]
struct HorizonDevPlan {
    developer_offline: bool,
    developer_single_player: bool,
    provenance: &'static str,
    flags_used: Vec<String>,
    blocked: bool,
}

/// Maps persisted Developer settings to Horizon's documented developer
/// switches. Every switch is double-gated on `dev_mode`; outside Dev Mode the
/// plan is empty even if old settings still carry `true` values.
fn horizon_dev_plan(settings: &Settings, official: bool) -> HorizonDevPlan {
    if !settings.dev_mode {
        return HorizonDevPlan {
            developer_offline: false,
            developer_single_player: false,
            provenance: "official",
            flags_used: Vec::new(),
            blocked: false,
        };
    }
    let developer_offline = settings.horizon_dev_offline;
    let developer_single_player = settings.horizon_dev_single_player;
    let mut flags_used = Vec::new();
    if developer_offline {
        flags_used.push("HORIZON_LAUNCHER_DEVELOPER_OFFLINE=1".to_owned());
    }
    if developer_single_player {
        flags_used.push("--developer-single-player".to_owned());
    }
    HorizonDevPlan {
        developer_offline,
        developer_single_player,
        provenance: if developer_offline {
            "build-from-source"
        } else if official {
            "official-with-dev-flags"
        } else {
            "unsigned-local"
        },
        flags_used,
        blocked: !official && !settings.horizon_allow_unsigned_local,
    }
}

#[allow(clippy::too_many_arguments)]
async fn run_horizon(
    app: &AppHandle,
    instance_id: &str,
    instance_dir: &Path,
    meta: &instances::InstanceMeta,
    settings: &Settings,
    account: Option<twilight_auth::Account>,
    extra_env: &HashMap<String, String>,
    server: Option<String>,
    world: Option<String>,
) -> Result<i32, String> {
    let log = |stream: &'static str, line: String| {
        let _ = app.emit("launch-log", LaunchLine { stream, line });
    };

    // Explicit setting wins; otherwise accept a binary discovered on PATH /
    // beside this executable (a bundled Horizon is never shipped by us).
    let binary = settings
        .horizon_path
        .as_deref()
        .map(str::trim)
        .filter(|path| !path.is_empty())
        .map(PathBuf::from)
        .or_else(|| {
            twilight_horizon::discover_client_binaries()
                .into_iter()
                .next()
        })
        .ok_or_else(|| {
            "Horizon (Rust) is not configured. Open Settings -> Horizon Engine and set the \
             native client path, then launch again."
                .to_owned()
        })?;
    if !binary.is_file() {
        return Err(format!(
            "Horizon binary not found at {}. Update Settings -> Horizon Engine.",
            binary.display()
        ));
    }
    let shared_dir = crate::storage::shared_root(app).await?;
    let official = horizon_is_official(&binary, &shared_dir);
    let dev_plan = horizon_dev_plan(settings, official);
    if dev_plan.blocked {
        return Err(format!(
            "Developer Mode: {} is outside the launcher-managed Horizon release store. \
             Enable \"Allow unsigned or local build-from-source Horizon binaries\" in \
             Settings -> Developer to launch it.",
            binary.display()
        ));
    }
    if settings.dev_mode {
        log(
            "stderr",
            "[DEV] Unsupported / Developer Mode: unsigned Horizon builds and developer flags \
             may corrupt worlds or break saves."
                .to_owned(),
        );
        log(
            "stdout",
            format!("[DEV] Horizon provenance: {}", dev_plan.provenance),
        );
        for flag in &dev_plan.flags_used {
            log("stdout", format!("[DEV] {flag}"));
        }
    }
    log(
        "stdout",
        format!(
            "Horizon native client: {} (Launch API {})",
            binary.display(),
            twilight_horizon::LAUNCH_API_VERSION
        ),
    );
    // Best-effort probe: an older build may not answer, but the documented
    // command line still applies. Diagnostics only, never a launch blocker.
    match probe_launch_api(&binary).await {
        Ok(info) => log(
            "stdout",
            format!(
                "Horizon build {} targets Minecraft {} (Launch API {}, {} options)",
                info.horizon.as_deref().unwrap_or("unknown"),
                info.minecraft.as_deref().unwrap_or("unknown"),
                info.launch_api,
                info.options.len()
            ),
        ),
        Err(error) => log("stderr", format!("Horizon: Launch API probe: {error}")),
    }
    if settings.blind_mode {
        log(
            "stderr",
            "Accessibility: Blind Mode - Horizon is a Vanilla engine without the deep \
             screen-reader hooks of modded clients; screen-reader navigation may be limited."
                .to_owned(),
        );
    }

    // ---- version manifest -> client jar + asset index (fresh-first chain;
    //      the disk cache only covers offline launches)
    let preflight_started = std::time::Instant::now();
    let client = reqwest::Client::new();
    let manifest = fetch_version_manifest(
        &client,
        &vanilla_sources(),
        &meta.version,
        Some(&shared_dir.join("meta")),
    )
    .await
    .map_err(|e| e.to_string())?;
    if manifest.origin == ManifestOrigin::DiskCache {
        log(
            "stderr",
            format!(
                "[SECURITY WARN] {}: using the cached manifest for {} because every remote \
                 metadata source failed.",
                twilight_launch::MINECRAFT2SHELL_ADVISORY,
                manifest.id
            ),
        );
    }
    let version = twilight_manifest::parse_version_file(&manifest.raw.to_string())
        .map_err(|e| format!("cannot parse the {} manifest: {e}", manifest.id))?;
    let client_jar = version
        .client()
        .ok_or_else(|| format!("{} declares no client jar download", manifest.id))?;
    let index_info = version
        .effective_asset_index()
        .ok_or_else(|| format!("{} declares no asset index", manifest.id))?;
    devmode::record_phase(
        instance_id,
        "preflight",
        preflight_started.elapsed().as_millis() as u64,
    );

    // ---- prepare the exact layout `horizon-client --resources` reads
    let assets_started = std::time::Instant::now();
    log(
        "stdout",
        format!(
            "Horizon: verifying prepared resources for Minecraft {} (asset index {})…",
            manifest.id, index_info.id
        ),
    );
    let prepared = ensure_resources(
        &client,
        &InstallRequest {
            version: &manifest.id,
            shared_root: &shared_dir,
            client: client_jar,
            asset_index: &index_info,
        },
    )
    .await
    .map_err(|e| e.to_string())?;
    devmode::record_phase(
        instance_id,
        "assets",
        assets_started.elapsed().as_millis() as u64,
    );
    log("stdout", describe(&prepared));

    // ---- session hand-over: Microsoft MSA only, never on the command line
    let developer_offline = dev_plan.developer_offline;
    let session = match account.as_ref() {
        Some(account) if account.account_type == AccountType::Microsoft => {
            let mut account = account.clone();
            if account
                .access_token
                .as_deref()
                .is_none_or(|token| token.trim().is_empty())
                && account.refresh_token.is_some()
            {
                log(
                    "stdout",
                    "Horizon: renewing the Microsoft session before launch…".to_owned(),
                );
                account = crate::accounts::refresh_microsoft_account_core(
                    app.clone(),
                    account.id.clone(),
                )
                .await?;
            }
            let token = account
                .access_token
                .as_deref()
                .filter(|token| !token.trim().is_empty())
                .ok_or_else(|| {
                    "the active Microsoft account has no Minecraft access token; sign in again"
                        .to_owned()
                })?;
            Some(
                session_json(&account.username, &account.uuid.to_string(), token)
                    .map_err(|e| e.to_string())?,
            )
        }
        Some(account) if developer_offline => {
            log(
                "stderr",
                format!(
                    "Horizon: developer offline start as {:?}; released builds require a \
                     Microsoft account that owns Minecraft",
                    account.username
                ),
            );
            None
        }
        Some(other) => {
            return Err(format!(
                "Horizon runs only with a Microsoft account that owns Minecraft; {:?} is {:?}. \
                 Sign in with Microsoft in Accounts.",
                other.username, other.account_type
            ));
        }
        None if developer_offline => None,
        None => {
            return Err(
                "Horizon requires a Microsoft account that owns Minecraft. Sign in with \
                 Microsoft in Accounts, then launch again."
                    .to_owned(),
            );
        }
    };

    // ---- assemble and spawn the native client
    let game_dir = instance_dir.join("minecraft");
    let home = instance_dir.join("horizon");
    tokio::fs::create_dir_all(&game_dir)
        .await
        .map_err(|e| e.to_string())?;
    tokio::fs::create_dir_all(&home)
        .await
        .map_err(|e| e.to_string())?;
    let mut options = LaunchOptions::new(&prepared.dir, &game_dir, &home);
    options.session_stdin = session.is_some();
    options.developer_offline = dev_plan.developer_offline;
    options.developer_single_player = dev_plan.developer_single_player;
    options.quick_play_singleplayer = world.filter(|_| server.is_none());
    options.quick_play_multiplayer = server;
    let command = client_command(&binary, &options).map_err(|e| e.to_string())?;
    log("stdout", format!("Horizon: {}", command.display()));

    let mut process = tokio::process::Command::new(&command.program);
    process.args(&command.args);
    if !extra_env.contains_key("HORIZON_SDK_BASE")
        && let Some(sdk_base) = settings
            .horizon_sdk_base
            .as_deref()
            .map(str::trim)
            .filter(|s| !s.is_empty())
    {
        process.env("HORIZON_SDK_BASE", sdk_base);
        log("stdout", format!("Horizon SDK base override: {sdk_base}"));
    }
    for (key, value) in extra_env {
        process.env(key, value);
    }
    for (key, value) in &command.environment {
        process.env(key, value);
    }
    for key in &command.remove_environment {
        process.env_remove(key);
    }
    let show_terminal = settings.show_terminal_on_launch && cfg!(windows);
    process.stdin(std::process::Stdio::piped());
    if show_terminal {
        process
            .stdout(std::process::Stdio::inherit())
            .stderr(std::process::Stdio::inherit());
    } else {
        process
            .stdout(std::process::Stdio::piped())
            .stderr(std::process::Stdio::piped());
    }
    #[cfg(windows)]
    process.creation_flags(twilight_launch::creation_flags(
        settings.show_terminal_on_launch,
    ));
    let spawn_started = std::time::Instant::now();
    let mut child = process
        .spawn()
        .map_err(|e| format!("cannot start Horizon ({}): {e}", binary.display()))?;
    devmode::record_phase(
        instance_id,
        "spawn",
        spawn_started.elapsed().as_millis() as u64,
    );
    let pid = child.id().unwrap_or(0);
    GAME_PID.store(pid, Ordering::SeqCst);
    log("stdout", format!("Horizon process ID: {pid}"));

    if settings.dev_mode {
        let record = DevLaunchRecord {
            timestamp: devmode::now_unix(),
            instance_id: instance_id.to_owned(),
            engine_or_loader: "horizon".to_owned(),
            binary_or_version: binary.display().to_string(),
            flags_used: dev_plan.flags_used.clone(),
            provenance: dev_plan.provenance.to_owned(),
        };
        if let Err(error) = devmode::record_launch(app, record).await {
            log(
                "stderr",
                format!("[DEV] could not persist the launch record: {error}"),
            );
        }
    }

    if let Some(session) = session {
        use tokio::io::AsyncWriteExt;
        let mut stdin = child
            .stdin
            .take()
            .ok_or_else(|| "Horizon stdin pipe unavailable".to_owned())?;
        stdin
            .write_all(session.as_bytes())
            .await
            .map_err(|e| format!("cannot hand over the Horizon session: {e}"))?;
        // Closing stdin makes --session-stdin read exactly one JSON value.
        drop(stdin);
    }

    let (out, err) = if show_terminal {
        (None, None)
    } else {
        let stdout = child
            .stdout
            .take()
            .ok_or_else(|| "Horizon stdout pipe unavailable".to_owned())?;
        let stderr = child
            .stderr
            .take()
            .ok_or_else(|| "Horizon stderr pipe unavailable".to_owned())?;
        (
            Some(tokio::spawn(pump_lines(stdout, app.clone(), "stdout"))),
            Some(tokio::spawn(pump_lines(stderr, app.clone(), "stderr"))),
        )
    };
    let status = child.wait().await.map_err(|e| e.to_string())?;
    if let Some(out) = out {
        let _ = out.await;
    }
    if let Some(err) = err {
        let _ = err.await;
    }
    Ok(status.code().unwrap_or(-1))
}

#[derive(Debug, Clone, PartialEq, Eq)]
pub(crate) struct ResolvedInstanceLaunch {
    pub java_path: Option<PathBuf>,
    pub skip_java_compat_check: bool,
    pub min_memory_mb: u32,
    pub max_memory_mb: u32,
    pub gc: GcSettings,
    pub memory_jvm_args: Vec<String>,
    pub window_maximized: bool,
    pub window_width: Option<u32>,
    pub window_height: Option<u32>,
    pub env: HashMap<String, String>,
    pub wrapper_command: Option<String>,
    pub pre_launch_command: Option<String>,
    pub post_exit_command: Option<String>,
    pub preferred_account_id: Option<String>,
}

fn non_empty(raw: Option<&str>) -> Option<String> {
    raw.map(str::trim)
        .filter(|s| !s.is_empty())
        .map(str::to_owned)
}

/// Resolves `effective = instance_override ?? global_setting` for every
/// per-instance launch knob. Pure so unit tests can assert both disabled
/// (`override_* = false`) and enabled (`override_* = true`) behavior.
pub(crate) fn resolve_instance_launch(
    meta: &instances::InstanceMeta,
    settings: &Settings,
) -> ResolvedInstanceLaunch {
    let java_path = if meta.override_java {
        non_empty(meta.java_path.as_deref())
            .or_else(|| non_empty(settings.java_path.as_deref()))
            .map(PathBuf::from)
    } else {
        non_empty(settings.java_path.as_deref()).map(PathBuf::from)
    };
    let skip_java_compat_check = meta.override_java && meta.skip_java_compat_check;

    let (min_memory_mb, max_memory_mb, gc_preset_name) = if meta.override_memory {
        let min = meta.min_memory_mb.unwrap_or(settings.min_memory_mb);
        let mut max = meta.max_memory_mb.unwrap_or(settings.max_memory_mb);
        if max > 0 && min > max {
            max = min;
        }
        let preset = non_empty(meta.gc_preset.as_deref())
            .or_else(|| non_empty(settings.gc_preset.as_deref()))
            .unwrap_or_else(|| "Default".to_owned());
        (min, max, preset)
    } else {
        (
            settings.min_memory_mb,
            settings.max_memory_mb,
            non_empty(settings.gc_preset.as_deref()).unwrap_or_else(|| "Default".to_owned()),
        )
    };

    let mut memory_jvm_args = Vec::new();
    if max_memory_mb > 0 {
        memory_jvm_args.push(format!("-Xmx{max_memory_mb}M"));
    }
    if min_memory_mb > 0 {
        memory_jvm_args.push(format!("-Xms{min_memory_mb}M"));
    }

    let extra_args = if meta.override_jvm_args {
        let inst_args = non_empty(meta.jvm_args.as_deref()).unwrap_or_default();
        if meta.append_global_jvm_args {
            let global_args = non_empty(settings.extra_jvm_args.as_deref()).unwrap_or_default();
            match (global_args.is_empty(), inst_args.is_empty()) {
                (true, true) => String::new(),
                (false, true) => global_args,
                (true, false) => inst_args,
                (false, false) => format!("{global_args} {inst_args}"),
            }
        } else {
            inst_args
        }
    } else {
        non_empty(settings.extra_jvm_args.as_deref()).unwrap_or_default()
    };

    let gc = GcSettings {
        preset: GcPreset::from_str_loose(&gc_preset_name),
        max_memory_mib: max_memory_mb,
        custom_flags: settings.custom_gc_flags.clone(),
        extra_args,
    };

    let (window_maximized, window_width, window_height) = if meta.override_window {
        (
            meta.window_maximized,
            meta.window_width.filter(|&w| w > 0),
            meta.window_height.filter(|&h| h > 0),
        )
    } else {
        (false, None, None)
    };

    let env = if meta.override_env {
        meta.env_vars
            .iter()
            .filter_map(|(k, v)| {
                let key = k.trim().to_owned();
                (!key.is_empty()).then_some((key, v.clone()))
            })
            .collect()
    } else {
        HashMap::new()
    };

    let (wrapper_command, pre_launch_command, post_exit_command) = if meta.override_commands {
        (
            non_empty(meta.wrapper_command.as_deref()),
            non_empty(meta.pre_launch_command.as_deref()),
            non_empty(meta.post_exit_command.as_deref()),
        )
    } else {
        (None, None, None)
    };

    let preferred_account_id = if meta.override_misc {
        non_empty(meta.preferred_account_id.as_deref())
    } else {
        None
    };

    ResolvedInstanceLaunch {
        java_path,
        skip_java_compat_check,
        min_memory_mb,
        max_memory_mb,
        gc,
        memory_jvm_args,
        window_maximized,
        window_width,
        window_height,
        env,
        wrapper_command,
        pre_launch_command,
        post_exit_command,
        preferred_account_id,
    }
}

fn expand_hook_vars(cmd: &str, hook_vars: &[(&str, &str)]) -> String {
    let mut out = cmd.to_owned();
    for (name, val) in hook_vars {
        out = out.replace(&format!("${{{name}}}"), val);
        out = out.replace(&format!("${name}"), val);
    }
    out
}

async fn run_hook_command(
    app: &AppHandle,
    label: &str,
    raw_cmd: &str,
    work_dir: &Path,
    extra_env: &HashMap<String, String>,
    hook_vars: &[(&str, &str)],
) -> Result<(), String> {
    let expanded = expand_hook_vars(raw_cmd, hook_vars);
    let _ = app.emit(
        "launch-log",
        LaunchLine {
            stream: "stdout",
            line: format!("[{label}] Running: {expanded}"),
        },
    );
    #[cfg(windows)]
    let mut cmd = {
        let mut c = tokio::process::Command::new("cmd");
        c.args(["/C", &expanded]);
        c.creation_flags(twilight_launch::creation_flags(false));
        c
    };
    #[cfg(not(windows))]
    let mut cmd = {
        let mut c = tokio::process::Command::new("sh");
        c.args(["-c", &expanded]);
        c
    };
    cmd.current_dir(work_dir);
    for (k, v) in extra_env {
        cmd.env(k, v);
    }
    for (k, v) in hook_vars {
        cmd.env(k, v);
    }
    let output = cmd
        .output()
        .await
        .map_err(|e| format!("{label} command failed to start: {e}"))?;
    for line in String::from_utf8_lossy(&output.stdout).lines() {
        let _ = app.emit(
            "launch-log",
            LaunchLine {
                stream: "stdout",
                line: format!("[{label}] {line}"),
            },
        );
    }
    for line in String::from_utf8_lossy(&output.stderr).lines() {
        let _ = app.emit(
            "launch-log",
            LaunchLine {
                stream: "stderr",
                line: format!("[{label}] {line}"),
            },
        );
    }
    if !output.status.success() {
        return Err(format!(
            "{label} command exited with {}",
            output.status.code().unwrap_or(-1)
        ));
    }
    Ok(())
}

async fn run(
    app: &AppHandle,
    instance_id: &str,
    server: Option<String>,
    world: Option<String>,
    launch_mode: Option<String>,
) -> Result<i32, String> {
    // Prism/Freesm-style diagnostic header: the console drawer starts with the
    // launcher identity line, exactly like "Prism Launcher 8.0 (official)".
    // This is the single authoritative emission; the pipeline's header never
    // repeats it.
    let _ = app.emit(
        "launch-log",
        LaunchLine {
            stream: "stdout",
            line: twilight_launch::VERSION_BANNER.to_owned(),
        },
    );
    // the grid scans the resolved root (instances_dir override -> Prism
    // default -> shared library); launch MUST resolve the very same root or
    // every instance living outside the shared library is "unknown"
    instances::validate_instance_id(instance_id)?;
    let root = resolved_instances_root(app).await?;
    let instance_dir = root.join(instance_id);
    let meta = instances::read_launch_meta(&instance_dir)
        .await
        .map_err(|e| format!("cannot launch {instance_id}: {e}"))?;
    let settings = load_settings(&settings_path(app).await?).await;
    let resolved = resolve_instance_launch(&meta, &settings);
    let launch_mode =
        resolve_launch_mode(launch_mode.as_deref().or(settings.launch_mode.as_deref()));

    // Preferred account override -> fallback to global active account
    let account = match resolved.preferred_account_id.as_deref() {
        Some(pref_id) => match account_by_id(app, pref_id).await {
            Some(acc) => {
                let _ = app.emit(
                    "launch-log",
                    LaunchLine {
                        stream: "stdout",
                        line: format!("Using instance preferred account: {}", acc.username),
                    },
                );
                Some(acc)
            }
            None => {
                let _ = app.emit(
                    "launch-log",
                    LaunchLine {
                        stream: "stderr",
                        line: format!(
                            "Preferred instance account {pref_id:?} was not found; falling back to active account."
                        ),
                    },
                );
                active_account(app).await
            }
        },
        None => active_account(app).await,
    };
    let account = apply_launch_mode_account(launch_mode, account);
    let username = account
        .as_ref()
        .map(|a| a.username.clone())
        .unwrap_or_else(|| "Player".to_owned());
    devmode::reset_timings(instance_id);

    let mc_dir = instance_dir.join("minecraft");
    let inst_name = if meta.name.trim().is_empty() {
        instance_id.to_owned()
    } else {
        meta.name.clone()
    };
    let inst_dir_str = instance_dir.display().to_string();
    let mc_dir_str = mc_dir.display().to_string();
    let java_str = resolved
        .java_path
        .as_ref()
        .map(|p| p.display().to_string())
        .unwrap_or_default();
    let hook_vars = [
        ("INST_NAME", inst_name.as_str()),
        ("INST_ID", instance_id),
        ("INST_DIR", inst_dir_str.as_str()),
        ("INST_MC_DIR", mc_dir_str.as_str()),
        ("INST_JAVA", java_str.as_str()),
    ];

    if let Some(pre_cmd) = resolved.pre_launch_command.as_deref() {
        let _ = tokio::fs::create_dir_all(&mc_dir).await;
        run_hook_command(
            app,
            "Pre-Launch",
            pre_cmd,
            &mc_dir,
            &resolved.env,
            &hook_vars,
        )
        .await?;
    }

    let mut jvm_args = resolved.memory_jvm_args.clone();
    let gc = resolved.gc.clone();

    // App Developer Mode: debuggers never leak into a normal profile. The
    // settings are checked again here at launch time, not just in the UI.
    // Advisories are forwarded to the pipeline and printed *after* the
    // diagnostic header, so the console stays banner -> header -> notices.
    let dev_flags = java_dev_flags(&settings);
    let mut advisories = Vec::new();
    if settings.dev_mode {
        advisories.push(
            "[DEV] Unsupported / Developer Mode: debug flags are for development \
             only and may corrupt worlds or break saves."
                .to_owned(),
        );
        if settings.jdwp_enabled {
            advisories.push(format!(
                "[DEV] JDWP Debugger listening on port {}",
                settings.jdwp_port
            ));
        }
        if settings.mixin_debug {
            advisories.push("[DEV] Mixin debug export and verbose logging enabled".to_owned());
        }
        jvm_args.extend(dev_flags.iter().cloned());
    }

    // Profiler injection: per-instance override wins over the global setting.
    let profiler = resolve_profiler(&meta, &settings);
    let profiler_config = ProfilerConfig::from_settings(&settings);
    let profiler_args = profiler_jvm_args(&profiler, &profiler_config);
    if !profiler_args.is_empty() {
        advisories.push(format!("[PROFILER] {profiler} attached"));
        jvm_args.extend(profiler_args);
    }
    if profiler == "visualvm" {
        launch_visualvm(&profiler_config);
    }

    // Deaf Mode: closed captions must be on before the game boots (Horizon
    // and JVM launches share the same options.txt)
    if settings.deaf_mode {
        match ensure_deaf_subtitles(&instance_dir.join("minecraft")) {
            Ok(_) => {
                let _ = app.emit(
                    "launch-log",
                    LaunchLine {
                        stream: "stdout",
                        line:
                            "Accessibility: Enforced showSubtitles:true in options.txt (Deaf Mode)"
                                .to_owned(),
                    },
                );
            }
            Err(e) => {
                let _ = app.emit(
                    "launch-log",
                    LaunchLine {
                        stream: "stderr",
                        line: format!("Accessibility: could not enforce Deaf Mode subtitles: {e}"),
                    },
                );
            }
        }
    }

    // Horizon is a native engine: no JVM, no classpath, no loader composition.
    // It installs the verified asset store and runs its own binary.
    if meta.loader.as_deref() == Some("horizon") {
        let started = std::time::Instant::now();
        let code = run_horizon(
            app,
            instance_id,
            &instance_dir,
            &meta,
            &settings,
            account,
            &resolved.env,
            server,
            world,
        )
        .await?;
        if let Some(post_cmd) = resolved.post_exit_command.as_deref()
            && let Err(err) = run_hook_command(
                app,
                "Post-Exit",
                post_cmd,
                &mc_dir,
                &resolved.env,
                &hook_vars,
            )
            .await
        {
            let _ = app.emit(
                "launch-log",
                LaunchLine {
                    stream: "stderr",
                    line: format!("[Post-Exit] {err}"),
                },
            );
        }
        instances::stamp_last_played(app, instance_id, started.elapsed().as_secs()).await;
        // The webview renders the localized termination line from this event.
        let _ = app.emit(
            "launch-exit",
            LaunchExit {
                instance_id: instance_id.to_owned(),
                exit_code: code,
                killed_by_user: KILLED_BY_USER.load(Ordering::SeqCst),
            },
        );
        return Ok(code);
    }

    // Pump pipeline events into the webview console drawer.
    let (sink_tx, mut sink_rx) = mpsc::channel::<LaunchEvent>(512);
    let forwarder = {
        let emitters = app.clone();
        let instance_id = instance_id.to_owned();
        tokio::spawn(async move {
            while let Some(event) = sink_rx.recv().await {
                match event {
                    LaunchEvent::Command(line) => {
                        if let Ok(mut cached) = LAST_COMMAND.lock() {
                            *cached = Some((instance_id.clone(), line));
                        }
                    }
                    LaunchEvent::Started(pid) => {
                        GAME_PID.store(pid, Ordering::SeqCst);
                        let _ = emitters.emit(
                            "launch-log",
                            LaunchLine {
                                stream: "stdout",
                                line: format!("Minecraft process ID: {pid}"),
                            },
                        );
                    }
                    LaunchEvent::Stdout(line) => {
                        let _ = emitters.emit(
                            "launch-log",
                            LaunchLine {
                                stream: "stdout",
                                line,
                            },
                        );
                    }
                    LaunchEvent::Stderr(line) => {
                        let _ = emitters.emit(
                            "launch-log",
                            LaunchLine {
                                stream: "stderr",
                                line,
                            },
                        );
                    }
                    LaunchEvent::Phase(name, ms) => {
                        devmode::record_phase(&instance_id, name, ms);
                    }
                    LaunchEvent::Download(p) => {
                        let payload = crate::downloads::DownloadProgressPayload {
                            task_id: p.task_id,
                            label: p.label,
                            stage: p.stage,
                            completed_files: p.completed_files,
                            total_files: p.total_files,
                            downloaded_bytes: p.downloaded_bytes,
                            total_bytes: p.total_bytes,
                            percent: p.percent.map(|v| v as f32),
                            indeterminate: p.indeterminate,
                        };
                        crate::debug_protocol::trace(&emitters).record(
                            "download",
                            "launch",
                            format!(
                                "{} {}%",
                                payload.label,
                                payload.percent.map(|v| v.round() as i32).unwrap_or(-1)
                            ),
                            None,
                        );
                        let _ = emitters.emit("download-progress", payload);
                    }
                }
            }
        })
    };

    // artifacts (libraries/assets) always live in the shared library store,
    // wherever the instance itself is scanned from
    let shared_dir = crate::storage::shared_root(app).await?;
    if settings.dev_mode {
        let record = DevLaunchRecord {
            timestamp: devmode::now_unix(),
            instance_id: instance_id.to_owned(),
            engine_or_loader: meta.loader.clone().unwrap_or_else(|| "vanilla".to_owned()),
            binary_or_version: format!("Minecraft {}", meta.version),
            flags_used: dev_flags.clone(),
            provenance: "official-with-dev-flags".to_owned(),
        };
        if let Err(error) = devmode::record_launch(app, record).await {
            let _ = app.emit(
                "launch-log",
                LaunchLine {
                    stream: "stderr",
                    line: format!("[DEV] could not persist the launch record: {error}"),
                },
            );
        }
    }
    // ---- CAS zero-copy staging: when enabled, dedupe launch artifacts
    //      (libraries / downloaded client jars) into the CAS before the game
    //      reads them, so repeated launches link instead of copying.
    if settings.use_cas_links {
        let cas_root = crate::storage::shared_root(app).await?.join("cas");
        crate::cas::link_launch_artifacts(&instance_dir, &shared_dir, &cas_root)
            .await
            .map_err(|e| e.to_string())?;
    }

    // local component-stack overrides from mmc-pack.json + patches/ + jarmods/
    let mut component_inputs = crate::components::component_launch_inputs(&instance_dir);
    if component_inputs.lwjgl_component.is_none() {
        component_inputs.lwjgl_component =
            crate::components::component_lwjgl_override(&instance_dir).await;
    }

    let cfg = LaunchConfig {
        version_or_id: meta.version,
        username,
        instance_dir: Some(instance_dir),
        shared_dir,
        // the Folders page's Downloads entry overrides the staging/temp root
        temp_dir: settings
            .downloads_dir
            .as_deref()
            .map(str::trim)
            .filter(|d| !d.is_empty())
            .map(PathBuf::from),
        java: resolved.java_path,
        loader: meta.loader,
        loader_version: meta.loader_version,
        horizon: None,
        horizon_session: None,
        jvm_args,
        advisories,
        gc,
        account,
        server,
        world,
        meta_base_url: settings
            .meta_base_url
            .clone()
            .filter(|s| !s.trim().is_empty()),
        assets_base_url: settings
            .assets_base_url
            .clone()
            .filter(|s| !s.trim().is_empty()),
        legacy_fml_libraries_base_url: settings
            .legacy_fml_libraries_base_url
            .clone()
            .filter(|s| !s.trim().is_empty()),
        liteloader_mirror_url: settings
            .liteloader_mirror_url
            .clone()
            .filter(|s| !s.trim().is_empty()),
        user_agent: settings.user_agent.clone().filter(|s| !s.trim().is_empty()),
        dry_run: false,
        // imported instance Java requirements win over the vanilla manifest
        compatible_java_majors: meta.compatible_java_majors.clone(),
        // Prism-style local component stack: patches, pinned LWJGL, pinned
        // intermediary mapping, jarmods
        component_patches: component_inputs.component_patches.clone(),
        lwjgl_component: component_inputs.lwjgl_component.clone(),
        mapping_pin: component_inputs.mapping_pin.clone(),
        jarmods: component_inputs.jarmods.clone(),
        skip_java_compat_check: resolved.skip_java_compat_check,
        window_maximized: resolved.window_maximized,
        window_width: resolved.window_width,
        window_height: resolved.window_height,
        env: resolved.env.clone(),
        wrapper_command: resolved.wrapper_command.clone(),
        show_terminal_on_launch: settings.show_terminal_on_launch,
        demo: launch_mode == "demo",
    };

    let started = std::time::Instant::now();
    let code = run_launch_with(cfg, Some(sink_tx))
        .await
        .map_err(|e| e.to_string())?;
    let killed_by_user = KILLED_BY_USER.load(Ordering::SeqCst);

    if let Some(post_cmd) = resolved.post_exit_command.as_deref()
        && let Err(err) = run_hook_command(
            app,
            "Post-Exit",
            post_cmd,
            &mc_dir,
            &resolved.env,
            &hook_vars,
        )
        .await
    {
        let _ = app.emit(
            "launch-log",
            LaunchLine {
                stream: "stderr",
                line: format!("[Post-Exit] {err}"),
            },
        );
    }

    // session duration accrues into the instance's total play time
    instances::stamp_last_played(app, instance_id, started.elapsed().as_secs()).await;

    // the pipeline dropped its sender; the pump drains and closes
    let _ = forwarder.await;
    // The webview renders the localized termination line from this event.
    let _ = app.emit(
        "launch-exit",
        LaunchExit {
            instance_id: instance_id.to_owned(),
            exit_code: code,
            killed_by_user,
        },
    );
    Ok(code)
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn offline_launch_mode_bypasses_remote_account() {
        let ms: twilight_auth::Account = serde_json::from_str(
            r#"{ "id": "x", "username": "Alex", "uuid": "5627dd98-e6be-3c21-b8a8-e92344183641",
                 "account_type": { "type": "microsoft" }, "access_token": "t",
                 "refresh_token": "r" }"#,
        )
        .unwrap();
        let offline = apply_launch_mode_account("offline", Some(ms.clone())).unwrap();
        assert_eq!(offline.account_type, twilight_auth::AccountType::Offline);
        assert_eq!(offline.username, "Alex");
        assert!(offline.access_token.is_none());
        assert!(
            offline.refresh_token.is_none(),
            "no remote token refresh in offline mode"
        );
        // demo/normal keep the active account unchanged
        let kept = apply_launch_mode_account("demo", Some(ms.clone())).unwrap();
        assert_eq!(kept.account_type, ms.account_type);
        assert!(kept.refresh_token.is_some());
        // offline works without any signed-in account
        assert!(apply_launch_mode_account("offline", None).is_some());
        assert_eq!(resolve_launch_mode(Some("offline")), "offline");
        assert_eq!(resolve_launch_mode(Some("demo")), "demo");
        assert_eq!(resolve_launch_mode(Some("bogus")), "normal");
        assert_eq!(resolve_launch_mode(None), "normal");
    }

    #[test]
    fn profiler_generic_and_none_helpers() {
        let mut cfg = ProfilerConfig::default();
        assert!(profiler_jvm_args("none", &cfg).is_empty());
        cfg.generic_args = "-Xss4m -XX:+FlightRecorder".to_owned();
        assert_eq!(
            profiler_jvm_args("generic", &cfg),
            vec!["-Xss4m".to_owned(), "-XX:+FlightRecorder".to_owned()]
        );
    }

    #[test]
    fn jprofiler_agent_flags_are_built() {
        let cfg = ProfilerConfig {
            jprofiler_lib: "/opt/jprofiler/lib/libjprofilerti.so".to_owned(),
            jprofiler_port: 8849,
            jprofiler_config: "mca".to_owned(),
            ..ProfilerConfig::default()
        };
        assert_eq!(
            profiler_jvm_args("jprofiler", &cfg),
            vec!["-agentpath:/opt/jprofiler/lib/libjprofilerti.so=port=8849,config=mca".to_owned()]
        );
        // no library configured: no invalid agent flag is injected
        assert!(profiler_jvm_args("jprofiler", &ProfilerConfig::default()).is_empty());
    }

    #[test]
    fn visualvm_jmx_is_bound_to_loopback_only() {
        let cfg = ProfilerConfig::default();
        let args = profiler_jvm_args("visualvm", &cfg);
        assert!(
            args.iter()
                .any(|a| a == "-Djava.rmi.server.hostname=127.0.0.1")
        );
        assert!(
            args.iter()
                .any(|a| a == "-Dcom.sun.management.jmxremote.local.only=true")
        );
        assert!(
            args.iter()
                .any(|a| a == "-Dcom.sun.management.jmxremote.port=9010")
        );
        assert!(
            args.iter()
                .any(|a| a == "-Dcom.sun.management.jmxremote.rmi.port=9010")
        );
        assert!(
            !args.iter().any(|a| a.contains("0.0.0.0")),
            "JMX must never bind all interfaces: {args:?}"
        );
        assert_eq!(
            visualvm_connect_args(9010),
            vec!["--openjmx".to_owned(), "127.0.0.1:9010".to_owned()]
        );
    }

    #[test]
    fn per_instance_profiler_override_wins() {
        let settings = Settings {
            profiler: Some("jprofiler".to_owned()),
            ..Settings::default()
        };
        let meta = instances::InstanceMeta::default();
        assert_eq!(resolve_profiler(&meta, &settings), "jprofiler");
        let meta = instances::InstanceMeta {
            override_profiler: true,
            profiler: Some("visualvm".to_owned()),
            ..instances::InstanceMeta::default()
        };
        assert_eq!(resolve_profiler(&meta, &settings), "visualvm");
    }

    fn read(game_dir: &Path) -> String {
        std::fs::read_to_string(game_dir.join("options.txt")).unwrap()
    }

    #[test]
    fn deaf_subtitles_create_missing_options_txt() {
        let dir = std::env::temp_dir().join(format!("tw-deaf-create-{}", std::process::id()));
        let game_dir = dir.join("minecraft");
        let _ = std::fs::remove_dir_all(&dir);

        assert_eq!(ensure_deaf_subtitles(&game_dir).unwrap(), "created");
        assert_eq!(read(&game_dir), "showSubtitles:true\n");
        std::fs::remove_dir_all(&dir).unwrap();
    }

    #[test]
    fn deaf_subtitles_flip_false_to_true_and_touch_nothing_else() {
        let dir = std::env::temp_dir().join(format!("tw-deaf-flip-{}", std::process::id()));
        let game_dir = dir.join("minecraft");
        std::fs::create_dir_all(&game_dir).unwrap();
        std::fs::write(
            game_dir.join("options.txt"),
            "fov:0.625\nshowSubtitles:false\nkey_key.jump:key.keyboard.space\nversion:3955\n",
        )
        .unwrap();

        assert_eq!(ensure_deaf_subtitles(&game_dir).unwrap(), "updated");
        assert_eq!(
            read(&game_dir),
            "fov:0.625\nshowSubtitles:true\nkey_key.jump:key.keyboard.space\nversion:3955\n"
        );
        std::fs::remove_dir_all(&dir).unwrap();
    }

    #[test]
    fn deaf_subtitles_append_when_absent_and_preserve_crlf() {
        let dir = std::env::temp_dir().join(format!("tw-deaf-append-{}", std::process::id()));
        let game_dir = dir.join("minecraft");
        std::fs::create_dir_all(&game_dir).unwrap();
        std::fs::write(
            game_dir.join("options.txt"),
            "fov:0.625\r\nkey_key.jump:key.keyboard.space\r\n",
        )
        .unwrap();

        assert_eq!(ensure_deaf_subtitles(&game_dir).unwrap(), "appended");
        assert_eq!(
            read(&game_dir),
            "fov:0.625\r\nkey_key.jump:key.keyboard.space\r\nshowSubtitles:true\n"
        );

        // a bare-LF file without a trailing newline gets one clean separator
        std::fs::write(game_dir.join("options.txt"), "fov:0.625").unwrap();
        assert_eq!(ensure_deaf_subtitles(&game_dir).unwrap(), "appended");
        assert_eq!(read(&game_dir), "fov:0.625\nshowSubtitles:true\n");
        std::fs::remove_dir_all(&dir).unwrap();
    }

    #[test]
    fn deaf_subtitles_already_set_is_a_noop() {
        let dir = std::env::temp_dir().join(format!("tw-deaf-set-{}", std::process::id()));
        let game_dir = dir.join("minecraft");
        std::fs::create_dir_all(&game_dir).unwrap();
        std::fs::write(
            game_dir.join("options.txt"),
            "fov:0.625\nshowSubtitles:true\n",
        )
        .unwrap();
        let before = read(&game_dir);

        assert_eq!(ensure_deaf_subtitles(&game_dir).unwrap(), "already-set");
        assert_eq!(read(&game_dir), before);
        std::fs::remove_dir_all(&dir).unwrap();
    }

    fn dev_settings() -> Settings {
        Settings {
            dev_mode: true,
            horizon_dev_offline: true,
            horizon_dev_single_player: true,
            horizon_allow_unsigned_local: true,
            jdwp_enabled: true,
            jdwp_port: 5005,
            mixin_debug: true,
            ..Settings::default()
        }
    }

    #[test]
    fn horizon_developer_flags_are_never_injected_without_dev_mode() {
        let settings = Settings {
            dev_mode: false,
            ..dev_settings()
        };
        let plan = horizon_dev_plan(&settings, false);
        assert!(!plan.developer_offline);
        assert!(!plan.developer_single_player);
        assert!(plan.flags_used.is_empty());
        assert!(!plan.blocked);
    }

    #[test]
    fn horizon_developer_flags_are_recorded_and_provenance_is_explicit() {
        let plan = horizon_dev_plan(&dev_settings(), true);
        assert!(plan.developer_offline);
        assert!(plan.developer_single_player);
        assert_eq!(
            plan.flags_used,
            [
                "HORIZON_LAUNCHER_DEVELOPER_OFFLINE=1",
                "--developer-single-player"
            ]
        );
        assert_eq!(plan.provenance, "build-from-source");
        assert!(!plan.blocked);

        let single_player_only = Settings {
            horizon_dev_offline: false,
            ..dev_settings()
        };
        let plan = horizon_dev_plan(&single_player_only, false);
        assert!(!plan.developer_offline);
        assert!(plan.developer_single_player);
        assert_eq!(plan.provenance, "unsigned-local");
    }

    #[test]
    fn unsigned_horizon_requires_an_explicit_allow_flag() {
        let settings = Settings {
            horizon_dev_offline: false,
            horizon_dev_single_player: false,
            horizon_allow_unsigned_local: false,
            ..dev_settings()
        };
        assert!(horizon_dev_plan(&settings, false).blocked);
        assert!(!horizon_dev_plan(&settings, true).blocked);
        // Relative components keep this assertion valid on every platform.
        assert!(!horizon_is_official(
            std::path::Path::new("dev/horizon-client"),
            std::path::Path::new("shared")
        ));
        assert!(horizon_is_official(
            std::path::Path::new("shared/horizon-releases/v1/horizon-client"),
            std::path::Path::new("shared")
        ));
    }

    #[test]
    fn java_debug_flags_obey_the_dev_mode_gate() {
        let settings = Settings {
            dev_mode: false,
            ..dev_settings()
        };
        assert!(java_dev_flags(&settings).is_empty());
        assert_eq!(
            java_dev_flags(&dev_settings()),
            [
                "-agentlib:jdwp=transport=dt_socket,server=y,suspend=n,address=127.0.0.1:5005",
                "-Dmixin.debug.export=true",
                "-Dmixin.debug.verbose=true",
            ]
        );
    }

    fn base_global_settings() -> Settings {
        Settings {
            java_path: Some("/global/jdk-21/bin/java".to_owned()),
            min_memory_mb: 1024,
            max_memory_mb: 4096,
            gc_preset: Some("AikarG1".to_owned()),
            extra_jvm_args: Some("-Dglobal=1".to_owned()),
            ..Settings::default()
        }
    }

    #[test]
    fn instance_overrides_disabled_preserves_global_settings() {
        let settings = base_global_settings();
        // Even with stale override values stored, `override_* = false` ignores them.
        let meta = instances::InstanceMeta {
            version: "1.21.4".to_owned(),
            override_java: false,
            java_path: Some("/inst/jdk-17/bin/java".to_owned()),
            skip_java_compat_check: true,
            override_memory: false,
            min_memory_mb: Some(512),
            max_memory_mb: Some(8192),
            gc_preset: Some("Shenandoah".to_owned()),
            override_jvm_args: false,
            jvm_args: Some("-Dinst=1".to_owned()),
            append_global_jvm_args: false,
            override_window: false,
            window_maximized: true,
            window_width: Some(1920),
            window_height: Some(1080),
            override_env: false,
            env_vars: std::collections::BTreeMap::from([("FOO".to_owned(), "BAR".to_owned())]),
            override_commands: false,
            wrapper_command: Some("gamemoderun".to_owned()),
            pre_launch_command: Some("echo pre".to_owned()),
            post_exit_command: Some("echo post".to_owned()),
            override_misc: false,
            preferred_account_id: Some("acc-2".to_owned()),
            ..instances::InstanceMeta::default()
        };

        let resolved = resolve_instance_launch(&meta, &settings);
        assert_eq!(
            resolved.java_path,
            Some(PathBuf::from("/global/jdk-21/bin/java"))
        );
        assert!(!resolved.skip_java_compat_check);
        assert_eq!(resolved.min_memory_mb, 1024);
        assert_eq!(resolved.max_memory_mb, 4096);
        assert_eq!(resolved.gc.preset, GcPreset::AikarG1);
        assert_eq!(resolved.gc.extra_args, "-Dglobal=1");
        assert_eq!(resolved.memory_jvm_args, vec!["-Xmx4096M", "-Xms1024M"]);
        assert!(!resolved.window_maximized);
        assert_eq!(resolved.window_width, None);
        assert_eq!(resolved.window_height, None);
        assert!(resolved.env.is_empty());
        assert_eq!(resolved.wrapper_command, None);
        assert_eq!(resolved.pre_launch_command, None);
        assert_eq!(resolved.post_exit_command, None);
        assert_eq!(resolved.preferred_account_id, None);
    }

    #[test]
    fn instance_overrides_enabled_apply_to_assembled_launch_plan() {
        let settings = base_global_settings();
        let mut meta = instances::InstanceMeta {
            version: "1.21.4".to_owned(),
            override_java: true,
            java_path: Some("/inst/jdk-25/bin/java".to_owned()),
            skip_java_compat_check: true,
            override_memory: true,
            min_memory_mb: Some(2048),
            max_memory_mb: Some(6144),
            gc_preset: Some("GenerationalZgc".to_owned()),
            override_jvm_args: true,
            jvm_args: Some("-Dinst=2".to_owned()),
            append_global_jvm_args: false,
            override_window: true,
            window_maximized: false,
            window_width: Some(1600),
            window_height: Some(900),
            override_env: true,
            env_vars: std::collections::BTreeMap::from([(
                "MESA_GL_VERSION_OVERRIDE".to_owned(),
                "4.6".to_owned(),
            )]),
            override_commands: true,
            wrapper_command: Some("mangohud --dlsym".to_owned()),
            pre_launch_command: Some("echo pre".to_owned()),
            post_exit_command: Some("echo post".to_owned()),
            override_misc: true,
            preferred_account_id: Some("acc-custom".to_owned()),
            ..instances::InstanceMeta::default()
        };

        // 1. Replace mode for JVM args + Window dimensions + Env + Wrapper
        let resolved = resolve_instance_launch(&meta, &settings);
        assert_eq!(
            resolved.java_path,
            Some(PathBuf::from("/inst/jdk-25/bin/java"))
        );
        assert!(resolved.skip_java_compat_check);
        assert_eq!(resolved.memory_jvm_args, vec!["-Xmx6144M", "-Xms2048M"]);
        assert_eq!(resolved.gc.preset, GcPreset::GenerationalZgc);
        assert_eq!(resolved.gc.extra_args, "-Dinst=2");
        assert_eq!(resolved.window_width, Some(1600));
        assert_eq!(resolved.window_height, Some(900));
        assert_eq!(
            resolved
                .env
                .get("MESA_GL_VERSION_OVERRIDE")
                .map(String::as_str),
            Some("4.6")
        );
        assert_eq!(
            resolved.wrapper_command.as_deref(),
            Some("mangohud --dlsym")
        );
        assert_eq!(resolved.preferred_account_id.as_deref(), Some("acc-custom"));

        // Assemble a real LaunchPlan + Command via twilight_cli + twilight_launch
        let version = twilight_manifest::parse_version_file(
            r#"{
                "id": "1.21.4",
                "mainClass": "net.minecraft.client.main.Main",
                "arguments": {
                    "game": ["--username", "${auth_player_name}"],
                    "jvm": ["-cp", "${classpath}"]
                },
                "libraries": []
            }"#,
        )
        .unwrap();
        let cli_cfg = LaunchConfig {
            version_or_id: "1.21.4".into(),
            username: "Player".into(),
            instance_dir: Some(PathBuf::from("inst")),
            shared_dir: PathBuf::from("shared"),
            temp_dir: None,
            java: resolved.java_path.clone(),
            loader: None,
            loader_version: None,
            horizon: None,
            horizon_session: None,
            jvm_args: resolved.memory_jvm_args.clone(),
            advisories: Vec::new(),
            gc: resolved.gc.clone(),
            server: None,
            world: None,
            account: None,
            meta_base_url: None,
            assets_base_url: None,
            legacy_fml_libraries_base_url: None,
            liteloader_mirror_url: None,
            user_agent: None,
            dry_run: true,
            compatible_java_majors: None,
            component_patches: Vec::new(),
            lwjgl_component: None,
            mapping_pin: None,
            jarmods: Vec::new(),
            skip_java_compat_check: resolved.skip_java_compat_check,
            window_maximized: resolved.window_maximized,
            window_width: resolved.window_width,
            window_height: resolved.window_height,
            env: resolved.env.clone(),
            wrapper_command: resolved.wrapper_command.clone(),
            show_terminal_on_launch: false,
            demo: false,
        };
        let paths = twilight_cli::launch::resolve_paths(&cli_cfg, &version);
        let java_sel = twilight_cli::launch::JavaSelection {
            executable: resolved.java_path.clone().unwrap(),
            version: Some(twilight_runtime::JavaVersion {
                major: 21,
                full: "21.0.5".into(),
            }),
        };
        let game_opts = twilight_launch::GameOptions {
            window_maximized: resolved.window_maximized,
            window_width: resolved.window_width,
            window_height: resolved.window_height,
            ..Default::default()
        };
        let mut plan = twilight_cli::launch::assemble_command(
            &java_sel,
            &twilight_manifest::RuntimeContext::new("linux", "x86_64"),
            &version,
            &paths,
            &twilight_auth::Account::offline("Player"),
            None,
            &game_opts,
        )
        .unwrap();
        let (gc_flags, _) = twilight_launch::resolve_gc_flags(
            resolved.gc.preset,
            21,
            resolved.gc.max_memory_mib,
            &resolved.gc.custom_flags,
            &resolved.gc.extra_args,
        );
        plan.jvm_args.extend(resolved.memory_jvm_args.clone());
        plan.jvm_args.extend(gc_flags);
        plan.env.extend(resolved.env.clone());
        plan.wrapper_command = resolved.wrapper_command.clone();

        let cmd = twilight_launch::build_command(&plan);
        let std_cmd = cmd.as_std();
        assert_eq!(std_cmd.get_program(), "mangohud");
        let argv: Vec<String> = std_cmd
            .get_args()
            .map(|a| a.to_string_lossy().into_owned())
            .collect();
        assert!(argv.contains(&"/inst/jdk-25/bin/java".to_owned()));
        assert!(argv.contains(&"-Xmx6144M".to_owned()));
        assert!(argv.contains(&"-Xms2048M".to_owned()));
        assert!(argv.contains(&"-Dinst=2".to_owned()));
        assert!(!argv.contains(&"-Dglobal=1".to_owned()));
        assert!(argv.windows(2).any(|w| w == ["--width", "1600"]));
        assert!(argv.windows(2).any(|w| w == ["--height", "900"]));
        assert_eq!(
            std_cmd
                .get_envs()
                .find(|(k, _)| *k == "MESA_GL_VERSION_OVERRIDE")
                .and_then(|(_, v)| v)
                .and_then(|v| v.to_str()),
            Some("4.6")
        );

        // 2. Append mode keeps both global and per-instance JVM args
        meta.append_global_jvm_args = true;
        let appended = resolve_instance_launch(&meta, &settings);
        assert_eq!(appended.gc.extra_args, "-Dglobal=1 -Dinst=2");
    }
}
