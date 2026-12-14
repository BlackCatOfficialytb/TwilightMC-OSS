//! Opt-in, zero-PII crash reporting. Preparation is entirely local; sending
//! happens only after the user has reviewed and explicitly submitted the text.

use std::path::Path;
use std::time::Duration;

use tauri::AppHandle;
use tokio::io::{AsyncReadExt, AsyncSeekExt};

use crate::scrubber::{CrashReportInput, scrub_crash_report};

/// The reviewed report plus whether a prompt should be shown for future exits.
#[derive(Debug, Clone, serde::Serialize)]
#[serde(rename_all = "camelCase")]
pub struct CrashReport {
    pub report: String,
    pub prompted: bool,
}

/// Non-zero exits that were not user-killed are reportable crashes.
pub fn should_prompt_crash_report(exit_code: i32, killed_by_user: bool) -> bool {
    exit_code != 0 && !killed_by_user
}

const MAX_LOG_BYTES: u64 = 4 * 1024 * 1024;
const MAX_MODS: usize = 512;

/// Reads at most the tail of `latest.log`, so a huge or hand-edited log can
/// never make report preparation unbounded.
async fn read_tail_text(path: &Path) -> Option<String> {
    let mut file = tokio::fs::File::open(path).await.ok()?;
    let length = file.metadata().await.ok()?.len();
    file.seek(std::io::SeekFrom::Start(
        length.saturating_sub(MAX_LOG_BYTES),
    ))
    .await
    .ok()?;
    let mut bytes = Vec::new();
    file.take(MAX_LOG_BYTES)
        .read_to_end(&mut bytes)
        .await
        .ok()?;
    Some(String::from_utf8_lossy(&bytes).into_owned())
}

/// Enumerates jar filenames only; the scrubber decides which of them may be
/// named in the report.
async fn list_mod_names(dir: &Path) -> Vec<String> {
    let mut names = Vec::new();
    let Ok(mut entries) = tokio::fs::read_dir(dir).await else {
        return names;
    };
    while let Ok(Some(entry)) = entries.next_entry().await {
        let name = entry.file_name().to_string_lossy().into_owned();
        let lower = name.to_ascii_lowercase();
        if lower.ends_with(".jar") || lower.ends_with(".jar.disabled") {
            names.push(name);
            if names.len() >= MAX_MODS {
                break;
            }
        }
    }
    names.sort();
    names
}

/// Builds a scrubbed, reviewable report. Nothing here touches the network.
/// `tail_lines` is an optional fallback from the live console drawer when
/// `logs/latest.log` is missing or unreadable.
#[tauri::command]
pub async fn prepare_crash_report(
    app: AppHandle,
    instance_id: String,
    exit_code: i32,
    killed_by_user: Option<bool>,
    tail_lines: Option<Vec<String>>,
) -> Result<Option<CrashReport>, String> {
    let killed_by_user = killed_by_user.unwrap_or(false);
    if !should_prompt_crash_report(exit_code, killed_by_user) {
        return Ok(None);
    }
    crate::instances::validate_instance_id(&instance_id)?;

    let settings =
        crate::accounts::load_settings(&crate::accounts::settings_path(&app).await?).await;
    let prompted = settings.crash_prompt_enabled;
    let root = crate::instances::instances_root(&app).await?;
    let instance_dir = root.join(&instance_id);
    let meta = crate::instances::read_meta(&instance_dir).await;

    let logs = crate::instances::instance_subdir(&root, &instance_id, "logs");
    let mut tail_log = read_tail_text(&logs.join("latest.log"))
        .await
        .unwrap_or_default();
    if tail_log.trim().is_empty()
        && let Some(lines) = tail_lines
    {
        tail_log = lines.join("\n");
        if tail_log.len() as u64 > MAX_LOG_BYTES {
            let start = tail_log.len().saturating_sub(MAX_LOG_BYTES as usize);
            tail_log = tail_log[start..].to_owned();
        }
    }
    let mods = crate::instances::instance_subdir(&root, &instance_id, "mods");
    let mod_filenames = list_mod_names(&mods).await;
    // Display summaries drop the `@<sha1>` binding suffix (detector-only).
    let public_mods: std::collections::HashMap<String, String> =
        crate::provenance::public_mods(&instance_dir)
            .into_iter()
            .map(|(k, v)| (k, v.split('@').next().unwrap_or(&v).to_owned()))
            .collect();

    let input = CrashReportInput {
        launcher_version: env!("CARGO_PKG_VERSION").to_owned(),
        channel: settings
            .update_channel
            .filter(|channel| !channel.trim().is_empty())
            .unwrap_or_else(|| "unknown".to_owned()),
        os: std::env::consts::OS.to_owned(),
        arch: std::env::consts::ARCH.to_owned(),
        minecraft_version: meta
            .as_ref()
            .map(|meta| meta.version.clone())
            .unwrap_or_else(|| "unknown".to_owned()),
        loader: meta
            .as_ref()
            .and_then(|meta| meta.loader.clone())
            .filter(|loader| !loader.is_empty())
            .unwrap_or_else(|| "vanilla".to_owned()),
        loader_version: meta
            .as_ref()
            .and_then(|meta| meta.loader_version.clone())
            .filter(|version| !version.is_empty())
            .unwrap_or_else(|| "unknown".to_owned()),
        // Settings do not persist a parsed Java major and probing one here
        // would spawn a process, so the field stays unknown.
        java_major: None,
        gc_preset: settings
            .gc_preset
            .filter(|preset| !preset.trim().is_empty())
            .unwrap_or_else(|| "Default".to_owned()),
        tail_log,
        mod_filenames,
        public_mods,
    };

    Ok(Some(CrashReport {
        // Defense in depth: strip any Modrinth/CurseForge/Pastebin/Technic
        // secrets that could have slipped into free text, after scrubbing.
        report: redact_known_secrets(scrub_crash_report(&input)),
        prompted,
    }))
}

/// Secret key=value / key: value pairs (Modrinth, CurseForge, Pastebin,
/// Technic) replaced with `<REDACTED_TOKEN>`.
fn redact_known_secrets(text: String) -> String {
    const KEYS: &[&str] = &[
        "modrinth_token",
        "curseforge_api_key",
        "pastebin_api_token",
        "technic_api_key",
    ];
    let mut out = text;
    for key in KEYS {
        // separators: `key=value`, `key: value`, `key = value`, `key: value`
        for sep in ["=", ":", " = ", ": "] {
            let needle = format!("{key}{sep}").to_ascii_lowercase();
            loop {
                let lower = out.to_ascii_lowercase();
                let Some(rel) = lower.find(needle.as_str()) else {
                    break;
                };
                let start = rel + needle.len();
                let end = out[start..]
                    .find(|c: char| {
                        c.is_whitespace() || matches!(c, ',' | '"' | '\'' | '}' | ']' | '&')
                    })
                    .map(|e| start + e)
                    .unwrap_or(out.len());
                if end > start {
                    out.replace_range(start..end, "<REDACTED_TOKEN>");
                } else {
                    break;
                }
            }
        }
    }
    out
}

/// Validates a custom crash-report endpoint (P3-22): `https://` required
/// (plain http only for loopback dev endpoints), no userinfo credentials, a
/// real host. Error strings are static and never echo the URL. Returns the
/// normalized URL to store/send.
pub(crate) fn validate_crash_endpoint(endpoint: &str) -> Result<reqwest::Url, String> {
    let url = reqwest::Url::parse(endpoint.trim())
        .map_err(|_| "invalid crash endpoint URL".to_owned())?;
    if !url.username().is_empty() || url.password().is_some() {
        return Err("crash endpoint must not contain credentials".to_owned());
    }
    let Some(host) = url.host_str() else {
        return Err("crash endpoint has no host".to_owned());
    };
    let loopback = twilight_downloader::is_loopback_host(host);
    let scheme_ok = url.scheme() == "https" || (url.scheme() == "http" && loopback);
    if !scheme_ok {
        return Err("crash endpoint must use https:// (http:// only for loopback)".to_owned());
    }
    Ok(url)
}

/// Uploads the exact user-reviewed report. Refuses to run unless reporting is
/// both enabled and configured with an https endpoint; no retries, no
/// background work and no additional fields are sent.
#[tauri::command]
pub async fn send_crash_report(app: AppHandle, report: String) -> Result<(), String> {
    let settings =
        crate::accounts::load_settings(&crate::accounts::settings_path(&app).await?).await;
    if !settings.crash_reporter_enabled {
        return Err("crash reporting is disabled".to_owned());
    }
    let Some(endpoint) = settings.crash_endpoint else {
        return Err("no crash report endpoint configured".to_owned());
    };
    let endpoint = endpoint.trim().to_owned();
    if endpoint.is_empty() {
        return Err("no crash report endpoint configured".to_owned());
    }
    let endpoint_url = validate_crash_endpoint(&endpoint)?;

    let version = env!("CARGO_PKG_VERSION");
    let user_agent = format!("TwilightMC/{version}");
    let client = reqwest::Client::builder()
        .user_agent(user_agent)
        .timeout(Duration::from_secs(10))
        .redirect(twilight_downloader::safe_redirect_policy())
        .build()
        .map_err(|_| "crash report upload failed".to_owned())?;
    let response = client
        .post(endpoint_url)
        .json(&serde_json::json!({ "report": report }))
        .send()
        .await
        // Static message (P3-22): reqwest errors embed the request URL.
        .map_err(|_| "crash report upload failed".to_owned())?;
    if !response.status().is_success() {
        let status = response.status().as_u16();
        return Err(format!("crash report upload failed with HTTP {status}"));
    }
    Ok(())
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn crash_classification_skips_clean_and_user_killed_exits() {
        assert!(!should_prompt_crash_report(0, false));
        assert!(!should_prompt_crash_report(0, true));
        assert!(!should_prompt_crash_report(1, true));
    }

    #[test]
    fn crash_endpoint_requires_https_except_loopback() {
        assert!(validate_crash_endpoint("https://collect.example.com/report").is_ok());
        assert!(validate_crash_endpoint("http://collect.example.com/report").is_err());
        assert!(validate_crash_endpoint("http://127.0.0.1:8080/report").is_ok());
        assert!(validate_crash_endpoint("http://localhost:8080/report").is_ok());
        assert!(validate_crash_endpoint("https://user:pass@collect.example.com/").is_err());
        assert!(validate_crash_endpoint("ftp://collect.example.com/").is_err());
        assert!(validate_crash_endpoint("not a url").is_err());
        // Errors never echo the URL (credentials/query secrets).
        let err = validate_crash_endpoint("https://user:pass@collect.example.com/?token=secret")
            .unwrap_err();
        assert!(!err.contains("secret") && !err.contains("pass"), "{err}");
    }

    #[test]
    fn crash_classification_reports_nonzero_unexpected_exit() {
        assert!(should_prompt_crash_report(1, false));
        assert!(should_prompt_crash_report(-1, false));
    }
}
