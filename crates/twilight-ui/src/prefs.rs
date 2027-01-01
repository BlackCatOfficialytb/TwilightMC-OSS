// IPC bridge for launcher preferences: theme selection, java override and
// the -Xms/-Xmx memory allocation, all persisted in `settings.json`.

use serde::{Deserialize, Serialize};
use sysinfo::{Pid, ProcessRefreshKind, ProcessesToUpdate, System};
use tauri::AppHandle;

use crate::accounts::{Settings, load_settings, save_settings, settings_path};
use crate::devmode::{LaunchTimings, last_timings, redact_settings_json};

/// Persisted java/memory allocation shown in the Settings modal.
#[derive(Debug, Clone, Serialize)]
pub struct JavaPrefs {
    /// Explicit java executable; `None` = auto-discovery.
    pub java_path: Option<String>,
    /// Custom Java executables added through the picker.
    pub custom_java_paths: Vec<String>,
    /// The runtime explicitly applied to launches.
    pub selected_java_path: Option<String>,
    /// `-Xms` in MiB; 0 = launcher default.
    pub min_memory_mb: u32,
    /// `-Xmx` in MiB; 0 = launcher default (no override).
    pub max_memory_mb: u32,
    /// Show a separate OS terminal window for the game process on launch.
    pub show_terminal_on_launch: bool,
}

#[tauri::command]
pub async fn get_java_prefs(app: AppHandle) -> Result<JavaPrefs, String> {
    let settings = load_settings(&settings_path(&app).await?).await;
    Ok(JavaPrefs {
        java_path: settings.java_path,
        custom_java_paths: settings.custom_java_paths,
        selected_java_path: settings.selected_java_path,
        min_memory_mb: settings.min_memory_mb,
        max_memory_mb: settings.max_memory_mb,
        show_terminal_on_launch: settings.show_terminal_on_launch,
    })
}

/// Persists the java override and memory allocation (`0` = no override).
#[tauri::command]
pub async fn set_java_prefs(
    app: AppHandle,
    java_path: Option<String>,
    min_memory_mb: u32,
    max_memory_mb: u32,
    show_terminal_on_launch: Option<bool>,
) -> Result<(), String> {
    let mut settings = load_settings(&settings_path(&app).await?).await;
    settings.java_path = java_path
        .map(|p| p.trim().to_owned())
        .filter(|p| !p.is_empty());
    // a min above max would make the JVM reject its flags
    settings.min_memory_mb = min_memory_mb.min(65536);
    settings.max_memory_mb = max_memory_mb.max(min_memory_mb).min(65536);
    if let Some(show) = show_terminal_on_launch {
        settings.show_terminal_on_launch = show;
    }
    save_settings(&settings_path(&app).await?, &settings).await
}

/// Adds a probed Java executable to the saved custom list (idempotent).
#[tauri::command]
pub async fn add_custom_java(app: AppHandle, path: String) -> Result<Vec<String>, String> {
    let trimmed = path.trim().to_owned();
    if trimmed.is_empty() {
        return Err("no Java path given".into());
    }
    let mut settings = load_settings(&settings_path(&app).await?).await;
    if !settings
        .custom_java_paths
        .iter()
        .any(|saved| saved.eq_ignore_ascii_case(&trimmed))
    {
        settings.custom_java_paths.push(trimmed);
    }
    save_settings(&settings_path(&app).await?, &settings).await?;
    Ok(settings.custom_java_paths)
}

/// Forgets a saved custom Java executable.
#[tauri::command]
pub async fn remove_custom_java(app: AppHandle, path: String) -> Result<Vec<String>, String> {
    let target = path.trim();
    let mut settings = load_settings(&settings_path(&app).await?).await;
    settings
        .custom_java_paths
        .retain(|saved| !saved.eq_ignore_ascii_case(target));
    // a removed runtime cannot stay applied
    if settings
        .selected_java_path
        .as_deref()
        .is_some_and(|selected| selected.eq_ignore_ascii_case(target))
    {
        settings.selected_java_path = None;
    }
    save_settings(&settings_path(&app).await?, &settings).await?;
    Ok(settings.custom_java_paths)
}

/// Applies (or clears, with an empty path) the Java runtime launches use, and
/// mirrors it into `java_path` so the launch pipeline needs no second lookup.
#[tauri::command]
pub async fn apply_java_runtime(app: AppHandle, path: Option<String>) -> Result<(), String> {
    let mut settings = load_settings(&settings_path(&app).await?).await;
    let selected = path.map(|p| p.trim().to_owned()).filter(|p| !p.is_empty());
    settings.java_path = selected.clone();
    settings.selected_java_path = selected;
    save_settings(&settings_path(&app).await?, &settings).await
}

#[tauri::command]
pub async fn get_theme_config(app: AppHandle) -> Result<String, String> {
    let settings = load_settings(&settings_path(&app).await?).await;
    Ok(settings.theme.unwrap_or_else(|| "dark".to_owned()))
}

#[tauri::command]
pub async fn set_theme_config(app: AppHandle, theme: String) -> Result<(), String> {
    if theme != "light" && theme != "dark" {
        return Err("theme must be 'light' or 'dark'".into());
    }
    let mut settings = load_settings(&settings_path(&app).await?).await;
    settings.theme = Some(theme);
    save_settings(&settings_path(&app).await?, &settings).await
}

/// Only the catalogs bundled with the UI can be selected from Settings.
pub(crate) fn valid_locale(locale: &str) -> bool {
    matches!(locale, "en-US" | "vi-VN")
}

/// The accepted update streams; `bolide` is the default channel.
fn valid_update_channel(channel: &str) -> bool {
    matches!(channel, "bolide" | "star" | "stable" | "snapshot")
}

/// Read-side fallback: a legacy or hand-edited settings file cannot select an
/// unsupported catalog or channel. Kept separate from the command so it can be
/// tested without an `AppHandle`.
pub(crate) fn resolved_locale(settings: &Settings) -> String {
    settings
        .locale
        .as_deref()
        .filter(|locale| valid_locale(locale))
        .unwrap_or("en-US")
        .to_owned()
}

pub(crate) fn resolved_update_channel(settings: &Settings) -> String {
    settings
        .update_channel
        .as_deref()
        .filter(|channel| valid_update_channel(channel))
        .unwrap_or("bolide")
        .to_owned()
}

#[tauri::command]
pub async fn get_locale_config(app: AppHandle) -> Result<String, String> {
    let settings = load_settings(&settings_path(&app).await?).await;
    Ok(resolved_locale(&settings))
}

#[tauri::command]
pub async fn set_locale_config(app: AppHandle, locale: String) -> Result<(), String> {
    if !valid_locale(&locale) {
        return Err("locale must be 'en-US' or 'vi-VN'".into());
    }
    let mut settings = load_settings(&settings_path(&app).await?).await;
    settings.locale = Some(locale);
    save_settings(&settings_path(&app).await?, &settings).await
}

#[tauri::command]
pub async fn get_curseforge_enabled(app: AppHandle) -> Result<bool, String> {
    let settings = load_settings(&settings_path(&app).await?).await;
    Ok(settings.curseforge_enabled)
}

#[tauri::command]
pub async fn set_curseforge_enabled(app: AppHandle, enabled: bool) -> Result<(), String> {
    let mut settings = load_settings(&settings_path(&app).await?).await;
    settings.curseforge_enabled = enabled;
    save_settings(&settings_path(&app).await?, &settings).await
}

#[tauri::command]
pub async fn get_modgrade_settings(app: AppHandle) -> Result<serde_json::Value, String> {
    let s = load_settings(&settings_path(&app).await?).await;
    Ok(serde_json::json!({
        "modgrade_malware_feed_enabled": s.modgrade_malware_feed_enabled,
        "modgrade_live_lookup_enabled": s.modgrade_live_lookup_enabled,
        "modrinth_hash_check_enabled": s.modrinth_hash_check_enabled,
    }))
}

#[tauri::command]
pub async fn set_modgrade_malware_feed_enabled(
    app: AppHandle,
    enabled: bool,
) -> Result<(), String> {
    let mut s = load_settings(&settings_path(&app).await?).await;
    s.modgrade_malware_feed_enabled = enabled;
    save_settings(&settings_path(&app).await?, &s).await
}

#[tauri::command]
pub async fn set_modgrade_live_lookup_enabled(app: AppHandle, enabled: bool) -> Result<(), String> {
    let mut s = load_settings(&settings_path(&app).await?).await;
    s.modgrade_live_lookup_enabled = enabled;
    save_settings(&settings_path(&app).await?, &s).await
}

#[tauri::command]
pub async fn set_modrinth_hash_check_enabled(app: AppHandle, enabled: bool) -> Result<(), String> {
    let mut s = load_settings(&settings_path(&app).await?).await;
    s.modrinth_hash_check_enabled = enabled;
    save_settings(&settings_path(&app).await?, &s).await
}

#[tauri::command]
pub async fn get_update_channel(app: AppHandle) -> Result<String, String> {
    let settings = load_settings(&settings_path(&app).await?).await;
    Ok(resolved_update_channel(&settings))
}

#[tauri::command]
pub async fn set_update_channel(app: AppHandle, channel: String) -> Result<(), String> {
    if !valid_update_channel(&channel) {
        return Err("update channel must be 'bolide', 'star', 'stable' or 'snapshot'".into());
    }
    let mut settings = load_settings(&settings_path(&app).await?).await;
    settings.update_channel = Some(channel);
    save_settings(&settings_path(&app).await?, &settings).await
}

/// Crash-report preferences exposed to Settings. The endpoint is not secret
/// (it is configured by the user), but no request is ever made from this
/// module: sending only happens on an explicit click in the preview dialog.
#[derive(Debug, Clone, PartialEq, serde::Serialize)]
#[serde(rename_all = "camelCase")]
pub struct CrashReportConfig {
    pub enabled: bool,
    pub endpoint: String,
    pub prompt_enabled: bool,
}

#[tauri::command]
pub async fn get_crash_report_config(app: AppHandle) -> Result<CrashReportConfig, String> {
    let settings = load_settings(&settings_path(&app).await?).await;
    Ok(CrashReportConfig {
        enabled: settings.crash_reporter_enabled,
        endpoint: settings.crash_endpoint.unwrap_or_default(),
        prompt_enabled: settings.crash_prompt_enabled,
    })
}

#[tauri::command]
pub async fn set_crash_report_config(
    app: AppHandle,
    enabled: bool,
    endpoint: String,
    prompt_enabled: bool,
) -> Result<(), String> {
    let endpoint = endpoint.trim().to_owned();
    // https-only (loopback http allowed for dev), no userinfo — same rule
    // enforced again at send time (P3-22).
    let normalized = if endpoint.is_empty() {
        None
    } else {
        Some(crate::crash_report::validate_crash_endpoint(&endpoint)?.to_string())
    };
    let mut settings = load_settings(&settings_path(&app).await?).await;
    settings.crash_reporter_enabled = enabled;
    settings.crash_endpoint = normalized;
    settings.crash_prompt_enabled = prompt_enabled;
    save_settings(&settings_path(&app).await?, &settings).await
}

#[tauri::command]
pub async fn get_mode_config(app: AppHandle) -> Result<String, String> {
    let settings = load_settings(&settings_path(&app).await?).await;
    Ok(settings.mode.unwrap_or_else(|| "launcher".to_owned()))
}

/// Persists the Launcher/Client mode toggle (`launcher` | `client`).
#[tauri::command]
pub async fn set_mode_config(app: AppHandle, mode: String) -> Result<(), String> {
    if mode != "launcher" && mode != "client" {
        return Err("mode must be 'launcher' or 'client'".into());
    }
    let mut settings = load_settings(&settings_path(&app).await?).await;
    settings.mode = Some(mode);
    save_settings(&settings_path(&app).await?, &settings).await
}

/// The optional CurseForge API key (`None` = the zero-key FOSS flow).
#[derive(Debug, Clone, Serialize)]
pub struct CurseForgeKey {
    pub configured: bool,
}

#[tauri::command]
pub async fn get_curseforge_api_key(app: AppHandle) -> Result<CurseForgeKey, String> {
    let settings = load_settings(&settings_path(&app).await?).await;
    Ok(CurseForgeKey {
        configured: settings
            .curseforge_api_key
            .as_deref()
            .is_some_and(|k| !k.trim().is_empty()),
    })
}

/// Persists (or clears, with an empty key) the CurseForge API key. The key is
/// user-supplied through Settings — never bundled with the launcher.
#[tauri::command]
pub async fn set_curseforge_api_key(app: AppHandle, api_key: String) -> Result<(), String> {
    let mut settings = load_settings(&settings_path(&app).await?).await;
    settings.curseforge_api_key = Some(api_key.trim().to_owned()).filter(|k| !k.is_empty());
    save_settings(&settings_path(&app).await?, &settings).await
}

/// "Services" settings tab: optional third-party API keys + service base-URL
/// overrides. Secret tokens are never returned to the webview — only
/// `*_configured` flags; setters accept new values and blank clears. Safe
/// defaults are used when fields are blank. All secrets are redacted in Dev
/// Mode, debug protocol, and crash reports.
#[derive(Debug, Clone, Default, Serialize, serde::Deserialize)]
#[serde(rename_all = "camelCase", default)]
pub struct ServicesSettings {
    /// Microsoft authentication app id; blank = built-in default.
    pub msa_client_id: String,
    /// Modrinth personal token configured (never returns the token).
    pub modrinth_token_configured: bool,
    /// CurseForge API key configured (never returns the key).
    pub curseforge_api_key_configured: bool,
    pub curseforge_enabled: bool,
    /// Technic API / Platform key configured (never returns the key).
    pub technic_api_key_configured: bool,
    pub technic_api_base_url: String,
    /// Pastebin service type: `0x0.st`, `paste.ee`, `mclo.gs`, `hastebin`, `custom`.
    pub pastebin_type: String,
    pub pastebin_base_url: String,
    /// Pastebin API token configured (never returns the token).
    pub pastebin_api_token_configured: bool,
    /// Custom Meta v1 base URL override; blank = default failover chain.
    pub meta_base_url: String,
    /// Custom Minecraft assets base URL override; blank = default.
    pub assets_base_url: String,
    /// Custom Legacy Forge/FML libraries base URL override; blank = default.
    pub legacy_fml_libraries_base_url: String,
    /// Custom `com.mumfrey:liteloader` Maven mirror URL override; blank = default.
    pub liteloader_mirror_url: String,
    /// Custom HTTP `User-Agent` override; blank = default.
    pub user_agent: String,
    /// Custom PolyPlus service base URL; blank = default.
    pub polyplus_base_url: String,
}

fn configured(value: &Option<String>) -> bool {
    value.as_deref().is_some_and(|v| !v.trim().is_empty())
}

#[tauri::command]
pub async fn get_services_settings(app: AppHandle) -> Result<ServicesSettings, String> {
    let s = load_settings(&settings_path(&app).await?).await;
    Ok(ServicesSettings {
        msa_client_id: s.msa_client_id.clone().unwrap_or_default(),
        modrinth_token_configured: configured(&s.modrinth_token),
        curseforge_api_key_configured: configured(&s.curseforge_api_key),
        curseforge_enabled: s.curseforge_enabled,
        technic_api_key_configured: configured(&s.technic_api_key),
        technic_api_base_url: s.technic_api_base_url.clone().unwrap_or_default(),
        pastebin_type: if s.pastebin_type.trim().is_empty() {
            "mclo.gs".to_owned()
        } else {
            s.pastebin_type.clone()
        },
        pastebin_base_url: s.pastebin_base_url.clone().unwrap_or_default(),
        pastebin_api_token_configured: configured(&s.pastebin_api_token),
        meta_base_url: s.meta_base_url.clone().unwrap_or_default(),
        assets_base_url: s.assets_base_url.clone().unwrap_or_default(),
        // Blank means Prism's clean default; a custom Services override wins.
        legacy_fml_libraries_base_url: twilight_modloader::legacy_fml_libraries_base(
            s.legacy_fml_libraries_base_url.as_deref(),
        ),
        liteloader_mirror_url: s.liteloader_mirror_url.clone().unwrap_or_default(),
        user_agent: s.user_agent.clone().unwrap_or_default(),
        polyplus_base_url: s.polyplus_base_url.clone().unwrap_or_default(),
    })
}

fn opt(value: String) -> Option<String> {
    let t = value.trim().to_owned();
    if t.is_empty() { None } else { Some(t) }
}

/// Persists the non-secret Services fields. Blank string = clear override.
#[tauri::command]
pub async fn set_services_settings(
    app: AppHandle,
    services: ServicesSettings,
) -> Result<(), String> {
    const PASTEBIN_TYPES: &[&str] = &["0x0.st", "paste.ee", "mclo.gs", "hastebin", "custom"];
    let pastebin_type = services.pastebin_type.trim().to_ascii_lowercase();
    let pastebin_type = if pastebin_type.is_empty() {
        "mclo.gs".to_owned()
    } else if PASTEBIN_TYPES.contains(&pastebin_type.as_str()) {
        pastebin_type
    } else {
        return Err(format!(
            "pastebin type must be one of {}",
            PASTEBIN_TYPES.join(", ")
        ));
    };
    // validate optional base URLs when non-empty
    for (label, url) in [
        ("technic base URL", &services.technic_api_base_url),
        ("pastebin base URL", &services.pastebin_base_url),
        ("metadata base URL", &services.meta_base_url),
        ("assets base URL", &services.assets_base_url),
        (
            "legacy FML libraries base URL",
            &services.legacy_fml_libraries_base_url,
        ),
        ("LiteLoader mirror URL", &services.liteloader_mirror_url),
        ("PolyPlus base URL", &services.polyplus_base_url),
    ] {
        let url = url.trim();
        if !url.is_empty() {
            let parsed = reqwest::Url::parse(url).map_err(|e| format!("invalid {label}: {e}"))?;
            if !matches!(parsed.scheme(), "http" | "https") {
                return Err(format!("{label} must use http:// or https://"));
            }
        }
    }
    let liteloader_mirror = services.liteloader_mirror_url.trim();
    if !liteloader_mirror.is_empty() {
        twilight_downloader::validate_download_url(liteloader_mirror)
            .map_err(|e| format!("invalid LiteLoader mirror URL: {e}"))?;
    }
    let path = settings_path(&app).await?;
    let mut s = load_settings(&path).await;
    s.msa_client_id = opt(services.msa_client_id);
    s.technic_api_base_url = opt(services.technic_api_base_url);
    s.pastebin_type = pastebin_type;
    s.pastebin_base_url = opt(services.pastebin_base_url);
    s.meta_base_url = opt(services.meta_base_url);
    s.assets_base_url = opt(services.assets_base_url);
    s.legacy_fml_libraries_base_url = opt(services.legacy_fml_libraries_base_url);
    s.liteloader_mirror_url = opt(services.liteloader_mirror_url);
    s.user_agent = opt(services.user_agent);
    s.polyplus_base_url = opt(services.polyplus_base_url);
    // re-apply overrides process-wide
    apply_user_agent_override(s.user_agent.clone());
    twilight_modloader::set_liteloader_mirror_override(s.liteloader_mirror_url.clone());
    save_settings(&path, &s).await
}

/// Persists or clears the Modrinth personal token. Never echoed back.
#[tauri::command]
pub async fn set_modrinth_token(app: AppHandle, token: String) -> Result<(), String> {
    let mut s = load_settings(&settings_path(&app).await?).await;
    s.modrinth_token = opt(token);
    save_settings(&settings_path(&app).await?, &s).await
}

/// Persists or clears the Technic API / Platform key. Never echoed back.
#[tauri::command]
pub async fn set_technic_api_key(app: AppHandle, api_key: String) -> Result<(), String> {
    let mut s = load_settings(&settings_path(&app).await?).await;
    s.technic_api_key = opt(api_key);
    save_settings(&settings_path(&app).await?, &s).await
}

/// Persists or clears the pastebin API token. Never echoed back.
#[tauri::command]
pub async fn set_pastebin_api_token(app: AppHandle, token: String) -> Result<(), String> {
    let mut s = load_settings(&settings_path(&app).await?).await;
    s.pastebin_api_token = opt(token);
    save_settings(&settings_path(&app).await?, &s).await
}

/// Default `Product/Version` User-Agent when no override is configured.
///
/// No parenthesized project URL: some download CDNs/WAFs reject UAs that
/// embed URLs with HTTP 403.
pub fn default_user_agent() -> String {
    twilight_downloader::DEFAULT_USER_AGENT.to_owned()
}

/// Applies a custom `User-Agent` override process-wide; blank applies the
/// default `TwilightMC/<version>`. Note: some mirrors reject UAs containing a
/// URL, so keep overrides to a plain product/version token.
pub fn apply_user_agent_override(user_agent: Option<String>) {
    let cleaned = user_agent
        .map(|ua| ua.trim().to_owned())
        .filter(|ua| !ua.is_empty());
    let effective = Some(cleaned.unwrap_or_else(default_user_agent));
    twilight_downloader::set_user_agent_override(effective.clone());
    twilightmc_packwiz::set_user_agent_override(effective);
}

/// Persisted Horizon (native Rust engine) location shown in Settings.
#[derive(Debug, Clone, Serialize)]
pub struct HorizonPrefs {
    /// Explicit Horizon binary; `None` = not configured.
    pub horizon_path: Option<String>,
    /// True when the configured path points at an existing file.
    pub configured: bool,
    /// Optional `HORIZON_SDK_BASE` URL override forwarded at launch.
    pub horizon_sdk_base: Option<String>,
}

#[tauri::command]
pub async fn get_horizon_prefs(app: AppHandle) -> Result<HorizonPrefs, String> {
    let settings = load_settings(&settings_path(&app).await?).await;
    let path = settings.horizon_path.filter(|p| !p.trim().is_empty());
    let configured = path
        .as_deref()
        .is_some_and(|p| std::path::Path::new(p).is_file());
    let horizon_sdk_base = settings
        .horizon_sdk_base
        .map(|s| s.trim().to_owned())
        .filter(|s| !s.is_empty());
    Ok(HorizonPrefs {
        horizon_path: path,
        configured,
        horizon_sdk_base,
    })
}

/// Persists (or clears, with an empty path) the Horizon binary location.
/// A non-empty path must point at an existing file so a typo cannot silently
/// break every Horizon launch later.
#[tauri::command]
pub async fn set_horizon_prefs(app: AppHandle, horizon_path: Option<String>) -> Result<(), String> {
    let cleaned = horizon_path
        .map(|p| p.trim().to_owned())
        .filter(|p| !p.is_empty());
    if let Some(path) = &cleaned
        && !std::path::Path::new(path).is_file()
    {
        return Err(format!("Horizon binary not found: {path}"));
    }
    let mut settings = load_settings(&settings_path(&app).await?).await;
    settings.horizon_path = cleaned;
    save_settings(&settings_path(&app).await?, &settings).await
}

/// Persists (or clears) the optional `HORIZON_SDK_BASE` URL override.
#[tauri::command]
pub async fn set_horizon_sdk_base(app: AppHandle, sdk_base: Option<String>) -> Result<(), String> {
    let cleaned = sdk_base
        .map(|s| s.trim().trim_end_matches('/').to_owned())
        .filter(|s| !s.is_empty());
    if let Some(url) = &cleaned {
        let parsed = reqwest::Url::parse(url).map_err(|e| format!("Invalid URL: {e}"))?;
        if !matches!(parsed.scheme(), "http" | "https") {
            return Err("HORIZON_SDK_BASE must start with http:// or https://".to_owned());
        }
    }
    let mut settings = load_settings(&settings_path(&app).await?).await;
    settings.horizon_sdk_base = cleaned;
    save_settings(&settings_path(&app).await?, &settings).await
}

/// App Developer Mode preferences (Settings → Developer).
#[derive(Debug, Clone, PartialEq, Eq, Serialize, Deserialize)]
#[serde(rename_all = "camelCase")]
pub struct DevSettings {
    pub dev_mode: bool,
    pub horizon_dev_offline: bool,
    pub horizon_dev_single_player: bool,
    pub horizon_allow_unsigned_local: bool,
    pub jdwp_enabled: bool,
    pub jdwp_port: u16,
    pub mixin_debug: bool,
    #[serde(default)]
    pub debug_http_enabled: bool,
    #[serde(default = "default_debug_http_port")]
    pub debug_http_port: u16,
    #[serde(default = "default_true")]
    pub debug_http_tls: bool,
    #[serde(default)]
    pub debug_mcp_enabled: bool,
    #[serde(default = "default_debug_mcp_port")]
    pub debug_mcp_port: u16,
    #[serde(default)]
    pub debug_api_key: Option<String>,
    #[serde(default = "default_true")]
    pub debug_require_api_key: bool,
    #[serde(default)]
    pub debug_permissions: DebugPermissionsDto,
}

#[derive(Debug, Clone, Copy, PartialEq, Eq, Serialize, Deserialize)]
#[serde(rename_all = "camelCase")]
pub struct DebugPermissionsDto {
    #[serde(default = "default_true")]
    pub read_state: bool,
    #[serde(default = "default_true")]
    pub read_events: bool,
    #[serde(default = "default_true")]
    pub read_logs: bool,
    #[serde(default)]
    pub read_instances: bool,
    #[serde(default)]
    pub read_config: bool,
    #[serde(default)]
    pub write_settings: bool,
    #[serde(default)]
    pub write_instances: bool,
    #[serde(default)]
    pub write_servers: bool,
    #[serde(default)]
    pub control_gui: bool,
}

impl Default for DebugPermissionsDto {
    fn default() -> Self {
        Self {
            read_state: true,
            read_events: true,
            read_logs: true,
            read_instances: false,
            read_config: false,
            write_settings: false,
            write_instances: false,
            write_servers: false,
            control_gui: false,
        }
    }
}

impl From<crate::accounts::DebugPermissions> for DebugPermissionsDto {
    fn from(p: crate::accounts::DebugPermissions) -> Self {
        Self {
            read_state: p.read_state,
            read_events: p.read_events,
            read_logs: p.read_logs,
            read_instances: p.read_instances,
            read_config: p.read_config,
            write_settings: p.write_settings,
            write_instances: p.write_instances,
            write_servers: p.write_servers,
            control_gui: p.control_gui,
        }
    }
}

impl From<DebugPermissionsDto> for crate::accounts::DebugPermissions {
    fn from(p: DebugPermissionsDto) -> Self {
        Self {
            read_state: p.read_state,
            read_events: p.read_events,
            read_logs: p.read_logs,
            read_instances: p.read_instances,
            read_config: p.read_config,
            write_settings: p.write_settings,
            write_instances: p.write_instances,
            write_servers: p.write_servers,
            control_gui: p.control_gui,
        }
    }
}

fn default_debug_http_port() -> u16 {
    28445
}
fn default_debug_mcp_port() -> u16 {
    28446
}
fn default_true() -> bool {
    true
}

#[tauri::command]
pub async fn get_dev_settings(app: AppHandle) -> Result<DevSettings, String> {
    let settings = load_settings(&settings_path(&app).await?).await;
    Ok(DevSettings {
        dev_mode: settings.dev_mode,
        horizon_dev_offline: settings.horizon_dev_offline,
        horizon_dev_single_player: settings.horizon_dev_single_player,
        horizon_allow_unsigned_local: settings.horizon_allow_unsigned_local,
        jdwp_enabled: settings.jdwp_enabled,
        jdwp_port: if settings.jdwp_port == 0 {
            5005
        } else {
            settings.jdwp_port
        },
        mixin_debug: settings.mixin_debug,
        debug_http_enabled: settings.debug_http_enabled || settings.debug_protocol_enabled,
        debug_http_port: if settings.debug_http_port == 0 {
            if settings.debug_protocol_port == 0 {
                default_debug_http_port()
            } else {
                settings.debug_protocol_port
            }
        } else {
            settings.debug_http_port
        },
        debug_http_tls: settings.debug_http_tls,
        debug_mcp_enabled: settings.debug_mcp_enabled,
        debug_mcp_port: if settings.debug_mcp_port == 0 {
            default_debug_mcp_port()
        } else {
            settings.debug_mcp_port
        },
        // Masked on the way to the UI (P3-2); see set_dev_settings guard.
        debug_api_key: settings
            .debug_api_key
            .as_deref()
            .map(crate::debug_protocol::mask_debug_api_key),
        debug_require_api_key: settings.debug_require_api_key,
        debug_permissions: settings.debug_permissions.into(),
    })
}

#[tauri::command]
pub async fn set_dev_settings(app: AppHandle, settings: DevSettings) -> Result<(), String> {
    let mut stored = load_settings(&settings_path(&app).await?).await;
    stored.dev_mode = settings.dev_mode;
    stored.horizon_dev_offline = settings.horizon_dev_offline;
    stored.horizon_dev_single_player = settings.horizon_dev_single_player;
    stored.horizon_allow_unsigned_local = settings.horizon_allow_unsigned_local;
    stored.jdwp_enabled = settings.jdwp_enabled;
    stored.jdwp_port = if settings.jdwp_port == 0 {
        5005
    } else {
        settings.jdwp_port
    };
    stored.mixin_debug = settings.mixin_debug;
    stored.debug_http_enabled = settings.dev_mode && settings.debug_http_enabled;
    stored.debug_http_port = if settings.debug_http_port == 0 {
        default_debug_http_port()
    } else {
        settings.debug_http_port
    };
    stored.debug_http_tls = settings.debug_http_tls;
    stored.debug_mcp_enabled = settings.dev_mode && settings.debug_mcp_enabled;
    stored.debug_mcp_port = if settings.debug_mcp_port == 0 {
        default_debug_mcp_port()
    } else {
        settings.debug_mcp_port
    };
    // The UI only ever receives the masked form (P3-2): a masked or absent
    // value means "keep the stored key" (clearing happens exclusively via
    // the dedicated clear command), so an auto-save can never overwrite the
    // real secret with its mask.
    stored.debug_api_key = match settings
        .debug_api_key
        .as_deref()
        .map(str::trim)
        .filter(|s| !s.is_empty() && !s.contains("****"))
    {
        Some(fresh) => Some(fresh.to_owned()),
        None => stored.debug_api_key.clone(),
    };
    stored.debug_require_api_key = settings.debug_require_api_key;
    stored.debug_permissions = settings.debug_permissions.into();
    // legacy sync
    stored.debug_protocol_enabled = stored.debug_http_enabled;
    stored.debug_protocol_port = stored.debug_http_port;
    save_settings(&settings_path(&app).await?, &stored).await?;
    crate::debug_protocol::sync_server(&app).await;
    Ok(())
}

/// Raw `twilight_config.json` (`settings.json`) contents for the Developer tab.
#[tauri::command]
pub async fn get_raw_config_json(app: AppHandle) -> Result<String, String> {
    let path = settings_path(&app).await?;
    let bytes = tokio::fs::read(&path).await.map_err(|e| e.to_string())?;
    Ok(redact_settings_json(&String::from_utf8_lossy(&bytes)))
}

/// Filesystem facts the Developer tab shows alongside the CAS stats.
#[derive(Debug, Clone, Serialize)]
#[serde(rename_all = "camelCase")]
pub struct DevDiagnostics {
    /// `Some(true)` when an unprivileged symlink could be created. On Unix
    /// this is always `Some(true)`: POSIX symlinks need no privilege.
    pub unprivileged_symlinks: Option<bool>,
    /// True on Unix, where symlinks are always available without elevation.
    /// The UI uses this to say "Supported (POSIX symlinks always enabled)"
    /// instead of the Windows-only "not applicable" fallback.
    pub posix_symlinks: bool,
    pub cas_root: String,
    /// Strategy cascade used for a file link.
    pub link_strategy: &'static str,
    /// Resident set size of the launcher process itself.
    pub launcher_rss_bytes: u64,
    pub cas_blob_count: usize,
    pub cas_total_size_bytes: u64,
    /// Real strategy breakdown for the last CAS link activity.
    pub link_kinds: twilight_cas::LinkKindCounts,
    /// Phase timings from the most recent launch (in-memory).
    pub last_launch: Option<LaunchTimings>,
}

#[tauri::command]
pub async fn get_dev_diagnostics(app: AppHandle) -> Result<DevDiagnostics, String> {
    let cas_path = crate::storage::shared_root(&app).await?.join("cas");
    let stats = twilight_cas::cas_stats(&cas_path).ok();
    Ok(DevDiagnostics {
        unprivileged_symlinks: probe_unprivileged_symlinks(),
        posix_symlinks: cfg!(unix),
        cas_root: cas_path.to_string_lossy().into_owned(),
        link_strategy: "reflink → hardlink → NTFS junction → symlink → copy",
        launcher_rss_bytes: launcher_rss_bytes(),
        cas_blob_count: stats.as_ref().map_or(0, |stats| stats.blob_count),
        cas_total_size_bytes: stats.as_ref().map_or(0, |stats| stats.total_size_bytes),
        link_kinds: twilight_cas::link_kind_counts(&cas_path),
        last_launch: last_timings(),
    })
}

/// One sysinfo refresh of the launcher's own PID: RSS in bytes.
fn launcher_rss_bytes() -> u64 {
    let pid = Pid::from_u32(std::process::id());
    let Ok(mut system) = System::new() else {
        return 0;
    };
    system.refresh_processes_specifics(
        ProcessesToUpdate::Some(&[pid]),
        true,
        ProcessRefreshKind::nothing().with_memory(),
    );
    system.process(pid).map_or(0, |process| process.memory())
}

#[cfg(windows)]
fn probe_unprivileged_symlinks() -> Option<bool> {
    use std::os::windows::fs::symlink_file;
    let dir = std::env::temp_dir().join(format!("twilight-symlink-probe-{}", std::process::id()));
    let target = dir.join("target");
    let link = dir.join("link");
    let _ = std::fs::create_dir_all(&dir);
    let _ = std::fs::write(&target, b"probe");
    let ok = symlink_file(&target, &link).is_ok();
    let _ = std::fs::remove_file(&link);
    let _ = std::fs::remove_file(&target);
    let _ = std::fs::remove_dir(&dir);
    Some(ok)
}

#[cfg(not(windows))]
fn probe_unprivileged_symlinks() -> Option<bool> {
    // POSIX symlinks are created by ordinary users with no elevation and no
    // Developer Mode, so `None` ("not applicable") would be misleading.
    Some(true)
}

/// Persisted zero-copy linking preference (Settings → Folders).
#[tauri::command]
pub async fn set_cas_links(app: AppHandle, enabled: bool) -> Result<(), String> {
    let mut settings = load_settings(&settings_path(&app).await?).await;
    settings.use_cas_links = enabled;
    save_settings(&settings_path(&app).await?, &settings).await
}

/// Persisted background auto-deduplicate CAS preference (Settings → Folders).
#[tauri::command]
pub async fn set_auto_deduplicate_cas(app: AppHandle, enabled: bool) -> Result<(), String> {
    let mut settings = load_settings(&settings_path(&app).await?).await;
    settings.auto_deduplicate_cas = enabled;
    save_settings(&settings_path(&app).await?, &settings).await
}

// ---- global CAS (uv-style hardlinks / symlinks / NTFS junctions) ----

/// Live CAS stats: how many blobs are stored and how many bytes they use.
#[derive(Debug, Clone, Serialize)]
pub struct CasStats {
    pub blob_count: usize,
    pub total_size_bytes: u64,
    pub use_cas_links: bool,
    pub auto_deduplicate_cas: bool,
    pub link_kinds: twilight_cas::LinkKindCounts,
}

#[tauri::command]
pub async fn get_cas_stats(app: AppHandle) -> Result<CasStats, String> {
    let settings = load_settings(&settings_path(&app).await?).await;
    let shared = crate::storage::shared_root(&app).await?;
    let cas_root = shared.join("cas");
    let stats = twilight_cas::cas_stats(&cas_root).map_err(|e| e.to_string())?;
    Ok(CasStats {
        blob_count: stats.blob_count,
        total_size_bytes: stats.total_size_bytes,
        use_cas_links: settings.use_cas_links,
        auto_deduplicate_cas: settings.auto_deduplicate_cas,
        link_kinds: twilight_cas::link_kind_counts(&cas_root),
    })
}

#[tauri::command]
pub async fn run_cas_deduplicate(
    app: AppHandle,
    registry: tauri::State<'_, crate::tasks::TaskRegistry>,
) -> Result<twilight_cas::DedupeReport, String> {
    let task = registry.start(
        crate::tasks::NewTask::new("Deduplicate CAS", crate::tasks::TaskKind::CasDedupe)
            .with_total_steps(1),
    );
    let instances_dir = match crate::instances::instances_root(&app).await {
        Ok(dir) => dir,
        Err(err) => {
            task.fail(err.clone());
            return Err(err);
        }
    };
    let cas_root = match crate::storage::shared_root(&app).await {
        Ok(root) => root.join("cas"),
        Err(err) => {
            task.fail(err.clone());
            return Err(err);
        }
    };
    match crate::cas::deduplicate_instances(&instances_dir, &cas_root).await {
        Ok(report) => {
            let reclaimed = report.bytes_reclaimed;
            task.progress(1, 1, reclaimed, (reclaimed > 0).then_some(reclaimed));
            task.complete();
            Ok(report)
        }
        Err(err) => {
            let message = err.to_string();
            task.fail(message.clone());
            Err(message)
        }
    }
}

#[tauri::command]
pub async fn run_cas_gc(app: AppHandle) -> Result<twilight_cas::GcReport, String> {
    let instances_dir = crate::instances::instances_root(&app).await?;
    let cas_root = crate::storage::shared_root(&app).await?.join("cas");
    crate::cas::cas_garbage_collect(&cas_root, &instances_dir)
        .await
        .map_err(|e| e.to_string())
}

/// Persisted accessibility flags shown in the Settings page.
#[derive(Debug, Clone, Serialize)]
pub struct AccessibilityConfig {
    /// Blind Mode: screen-reader & audio navigation profile.
    pub blind_mode: bool,
    /// Deaf Mode: closed-captions & visual sound-cues profile.
    pub deaf_mode: bool,
}

#[tauri::command]
pub async fn get_accessibility_config(app: AppHandle) -> Result<AccessibilityConfig, String> {
    let settings = load_settings(&settings_path(&app).await?).await;
    Ok(AccessibilityConfig {
        blind_mode: settings.blind_mode,
        deaf_mode: settings.deaf_mode,
    })
}

/// Persists the Blind/Deaf accessibility profile flags.
#[tauri::command]
pub async fn set_accessibility_config(
    app: AppHandle,
    blind_mode: bool,
    deaf_mode: bool,
) -> Result<(), String> {
    let mut settings = load_settings(&settings_path(&app).await?).await;
    settings.blind_mode = blind_mode;
    settings.deaf_mode = deaf_mode;
    save_settings(&settings_path(&app).await?, &settings).await
}

/// Persisted garbage-collector preferences shown in Settings.
#[derive(Debug, Clone, Serialize)]
pub struct GcPrefs {
    pub gc_preset: String,
    pub custom_gc_flags: Vec<String>,
    pub extra_jvm_args: String,
}

#[tauri::command]
pub async fn get_gc_prefs(app: AppHandle) -> Result<GcPrefs, String> {
    let settings = load_settings(&settings_path(&app).await?).await;
    Ok(GcPrefs {
        gc_preset: settings
            .gc_preset
            .clone()
            .unwrap_or_else(|| "Default".to_owned()),
        custom_gc_flags: settings.custom_gc_flags.clone(),
        extra_jvm_args: settings.extra_jvm_args.clone().unwrap_or_default(),
    })
}

#[tauri::command]
pub async fn set_gc_prefs(
    app: AppHandle,
    gc_preset: String,
    custom_gc_flags: Vec<String>,
    extra_jvm_args: String,
) -> Result<(), String> {
    let mut settings = load_settings(&settings_path(&app).await?).await;
    settings.gc_preset = Some(gc_preset.trim().to_owned()).filter(|s| !s.is_empty());
    settings.custom_gc_flags = custom_gc_flags;
    settings.extra_jvm_args = Some(extra_jvm_args.trim().to_owned()).filter(|s| !s.is_empty());
    save_settings(&settings_path(&app).await?, &settings).await
}

/// Accepted profiler names (Settings → Java & Memory / Developer and the
/// launch split-button dropdown).
pub(crate) fn valid_profiler(profiler: &str) -> bool {
    matches!(profiler, "none" | "generic" | "jprofiler" | "visualvm")
}

/// Accepted launch modes.
pub(crate) fn valid_launch_mode(mode: &str) -> bool {
    matches!(mode, "normal" | "offline" | "demo")
}

const DEFAULT_JPROFILER_PORT: u16 = 8849;
const DEFAULT_VISUALVM_JMX_PORT: u16 = 9010;

/// Persisted profiler + launch-mode preferences shown in Settings and the
/// launch dropdown. The VisualVM/JMX endpoint is always loopback-only.
#[derive(Debug, Clone, PartialEq, Eq, Serialize, Deserialize)]
#[serde(rename_all = "camelCase", default)]
pub struct ProfilerPrefs {
    pub launch_mode: String,
    pub profiler: String,
    pub generic_args: String,
    pub jprofiler_lib_path: String,
    pub jprofiler_port: u16,
    pub jprofiler_config: String,
    pub visualvm_jmx_port: u16,
    pub visualvm_path: String,
}

impl Default for ProfilerPrefs {
    fn default() -> Self {
        Self {
            launch_mode: "normal".to_owned(),
            profiler: "none".to_owned(),
            generic_args: String::new(),
            jprofiler_lib_path: String::new(),
            jprofiler_port: DEFAULT_JPROFILER_PORT,
            jprofiler_config: String::new(),
            visualvm_jmx_port: DEFAULT_VISUALVM_JMX_PORT,
            visualvm_path: String::new(),
        }
    }
}

fn resolved_profiler(settings: &Settings) -> String {
    settings
        .profiler
        .as_deref()
        .filter(|p| valid_profiler(p))
        .unwrap_or("none")
        .to_owned()
}

fn resolved_launch_mode(settings: &Settings) -> String {
    settings
        .launch_mode
        .as_deref()
        .filter(|m| valid_launch_mode(m))
        .unwrap_or("normal")
        .to_owned()
}

#[tauri::command]
pub async fn get_profiler_prefs(app: AppHandle) -> Result<ProfilerPrefs, String> {
    let settings = load_settings(&settings_path(&app).await?).await;
    let defaults = ProfilerPrefs::default();
    Ok(ProfilerPrefs {
        launch_mode: resolved_launch_mode(&settings),
        profiler: resolved_profiler(&settings),
        generic_args: settings.profiler_generic_args.clone().unwrap_or_default(),
        jprofiler_lib_path: settings.jprofiler_lib_path.clone().unwrap_or_default(),
        jprofiler_port: settings.jprofiler_port.unwrap_or(defaults.jprofiler_port),
        jprofiler_config: settings.jprofiler_config.clone().unwrap_or_default(),
        visualvm_jmx_port: settings
            .visualvm_jmx_port
            .unwrap_or(defaults.visualvm_jmx_port),
        visualvm_path: settings.visualvm_path.clone().unwrap_or_default(),
    })
}

#[tauri::command]
pub async fn set_profiler_prefs(app: AppHandle, prefs: ProfilerPrefs) -> Result<(), String> {
    if !valid_profiler(&prefs.profiler) {
        return Err("profiler must be 'none', 'generic', 'jprofiler' or 'visualvm'".into());
    }
    if !valid_launch_mode(&prefs.launch_mode) {
        return Err("launch mode must be 'normal', 'offline' or 'demo'".into());
    }
    let opt = |value: String| {
        let trimmed = value.trim().to_owned();
        (!trimmed.is_empty()).then_some(trimmed)
    };
    let mut settings = load_settings(&settings_path(&app).await?).await;
    settings.launch_mode = Some(prefs.launch_mode.trim().to_owned());
    settings.profiler = Some(prefs.profiler.trim().to_owned());
    settings.profiler_generic_args = opt(prefs.generic_args);
    settings.jprofiler_lib_path = opt(prefs.jprofiler_lib_path);
    settings.jprofiler_port = Some(prefs.jprofiler_port.max(1));
    settings.jprofiler_config = opt(prefs.jprofiler_config);
    settings.visualvm_jmx_port = Some(prefs.visualvm_jmx_port.max(1));
    settings.visualvm_path = opt(prefs.visualvm_path);
    save_settings(&settings_path(&app).await?, &settings).await
}

/// Switches the active profiler from the launch dropdown without rewriting
/// the other profiler fields.
#[tauri::command]
pub async fn set_launch_profiler(app: AppHandle, profiler: String) -> Result<(), String> {
    if !valid_profiler(&profiler) {
        return Err("profiler must be 'none', 'generic', 'jprofiler' or 'visualvm'".into());
    }
    let mut settings = load_settings(&settings_path(&app).await?).await;
    settings.profiler = Some(profiler);
    save_settings(&settings_path(&app).await?, &settings).await
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn profiler_names_and_launch_modes_validate() {
        for name in ["none", "generic", "jprofiler", "visualvm"] {
            assert!(valid_profiler(name));
        }
        assert!(!valid_profiler("async-profiler"));
        for mode in ["normal", "offline", "demo"] {
            assert!(valid_launch_mode(mode));
        }
        assert!(!valid_launch_mode("spectator"));
        let defaults = ProfilerPrefs::default();
        assert_eq!(defaults.profiler, "none");
        assert_eq!(defaults.launch_mode, "normal");
        assert_eq!(defaults.jprofiler_port, DEFAULT_JPROFILER_PORT);
        assert_eq!(defaults.visualvm_jmx_port, DEFAULT_VISUALVM_JMX_PORT);
    }

    async fn test_settings_path() -> std::path::PathBuf {
        // tests run in parallel: a per-process counter keeps the dirs distinct
        // even when two land in the same nanosecond
        static COUNTER: std::sync::atomic::AtomicU64 = std::sync::atomic::AtomicU64::new(0);
        let seq = COUNTER.fetch_add(1, std::sync::atomic::Ordering::Relaxed);
        let dir = std::env::temp_dir().join(format!(
            "twi-prefs-test-{}-{}-{seq}",
            std::process::id(),
            std::time::SystemTime::now()
                .duration_since(std::time::UNIX_EPOCH)
                .unwrap_or_default()
                .subsec_nanos()
        ));
        tokio::fs::create_dir_all(&dir).await.unwrap();
        dir.join("settings.json")
    }

    #[test]
    fn locale_and_channel_validation() {
        assert!(valid_locale("en-US"));
        assert!(valid_locale("vi-VN"));
        assert!(!valid_locale("en"));
        assert!(!valid_locale("fr-FR"));
        for channel in ["bolide", "star", "stable", "snapshot"] {
            assert!(valid_update_channel(channel), "{channel}");
        }
        assert!(!valid_update_channel("beta"));
        assert!(!valid_update_channel(""));
    }

    #[test]
    fn invalid_stored_values_fall_back() {
        let settings = Settings {
            locale: Some("fr-FR".into()),
            update_channel: Some("beta".into()),
            ..Settings::default()
        };
        assert_eq!(resolved_locale(&settings), "en-US");
        assert_eq!(resolved_update_channel(&settings), "bolide");
        // valid values survive unchanged
        let settings = Settings {
            locale: Some("vi-VN".into()),
            update_channel: Some("star".into()),
            ..Settings::default()
        };
        assert_eq!(resolved_locale(&settings), "vi-VN");
        assert_eq!(resolved_update_channel(&settings), "star");
    }

    #[tokio::test]
    async fn locale_channel_and_curseforge_round_trip() {
        let path = test_settings_path().await;
        // empty settings file: CurseForge on, default channel, no forced locale
        let settings = load_settings(&path).await;
        assert_eq!(settings.locale, None);
        assert_eq!(settings.update_channel.as_deref(), Some("bolide"));
        assert!(settings.curseforge_enabled);

        let mut settings = settings;
        settings.locale = Some("vi-VN".into());
        settings.update_channel = Some("snapshot".into());
        settings.curseforge_enabled = false;
        save_settings(&path, &settings).await.unwrap();

        let loaded = load_settings(&path).await;
        assert_eq!(resolved_locale(&loaded), "vi-VN");
        assert_eq!(resolved_update_channel(&loaded), "snapshot");
        assert!(!loaded.curseforge_enabled);
    }

    #[tokio::test]
    async fn update_auto_check_prefs_default_off_and_persist() {
        let path = test_settings_path().await;
        let mut settings = load_settings(&path).await;
        assert!(!settings.auto_check_updates);
        assert_eq!(settings.last_update_check_ts, None);
        assert_eq!(settings.dismissed_update_tag, None);

        settings.auto_check_updates = true;
        settings.last_update_check_ts = Some("2027-01-01T12:00:00Z".into());
        settings.dismissed_update_tag = Some("alpha-v0.8.0".into());
        save_settings(&path, &settings).await.unwrap();

        let loaded = load_settings(&path).await;
        assert!(loaded.auto_check_updates);
        assert_eq!(
            loaded.last_update_check_ts.as_deref(),
            Some("2027-01-01T12:00:00Z")
        );
        assert_eq!(loaded.dismissed_update_tag.as_deref(), Some("alpha-v0.8.0"));

        if let Some(dir) = path.parent() {
            let _ = tokio::fs::remove_dir_all(dir).await;
        }
    }

    #[tokio::test]
    async fn show_terminal_on_launch_defaults_false_and_persists() {
        let path = test_settings_path().await;
        let mut settings = load_settings(&path).await;
        assert!(!settings.show_terminal_on_launch);

        settings.show_terminal_on_launch = true;
        save_settings(&path, &settings).await.unwrap();
        assert!(load_settings(&path).await.show_terminal_on_launch);

        settings.show_terminal_on_launch = false;
        save_settings(&path, &settings).await.unwrap();
        assert!(!load_settings(&path).await.show_terminal_on_launch);

        if let Some(dir) = path.parent() {
            let _ = tokio::fs::remove_dir_all(dir).await;
        }
    }

    #[tokio::test]
    async fn auto_deduplicate_cas_persists_in_settings() {
        let path = test_settings_path().await;
        let mut settings = load_settings(&path).await;
        assert!(!settings.auto_deduplicate_cas);

        settings.auto_deduplicate_cas = true;
        save_settings(&path, &settings).await.unwrap();
        assert!(load_settings(&path).await.auto_deduplicate_cas);

        settings.auto_deduplicate_cas = false;
        save_settings(&path, &settings).await.unwrap();
        assert!(!load_settings(&path).await.auto_deduplicate_cas);

        if let Some(dir) = path.parent() {
            let _ = tokio::fs::remove_dir_all(dir).await;
        }
    }

    #[test]
    fn legacy_fml_libraries_server_defaults_and_preserves_override() {
        assert_eq!(
            twilight_modloader::legacy_fml_libraries_base(None),
            "https://files.prismlauncher.org/fmllibs/"
        );
        assert_eq!(
            twilight_modloader::legacy_fml_libraries_base(Some("   ")),
            "https://files.prismlauncher.org/fmllibs/"
        );
        assert_eq!(
            twilight_modloader::legacy_fml_libraries_base(Some("https://mirror.example/fmllibs")),
            "https://mirror.example/fmllibs/"
        );
        assert_eq!(
            twilight_modloader::legacy_fml_library_url(None, "argo-small-3.2.jar"),
            "https://files.prismlauncher.org/fmllibs/argo-small-3.2.jar"
        );
    }

    #[test]
    fn symlink_probe_never_reports_not_applicable_off_windows() {
        // Linux/macOS: POSIX symlinks need no privilege, so the probe must
        // say Some(true) — never None, which the UI used to render as
        // "Not applicable on this platform". Windows keeps its real probe.
        #[cfg(not(windows))]
        {
            assert_eq!(probe_unprivileged_symlinks(), Some(true));
        }
        #[cfg(windows)]
        {
            assert!(probe_unprivileged_symlinks().is_some());
        }
    }
}
