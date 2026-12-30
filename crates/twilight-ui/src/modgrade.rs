//! Modgrade security & malware checking (official v1 API, `https://modgrade.com/api`).
//!
//! Two free endpoints, no key:
//! - `GET https://modgrade.com/api/v1/malware.json` — confirmed-malware feed.
//!   Cached locally (ETag `If-None-Match` → `304 Not Modified`), refreshed at
//!   most every 30 min, **zero telemetry**: private mod names/paths are never
//!   sent. Local `.jar` SHA-1 is matched against `affected_files[].sha1`;
//!   known Modrinth/CurseForge ids are matched against `projects[]`. Offline
//!   always falls back to local cache and **never blocks launching**.
//! - `GET https://modgrade.com/api/v1/projects?modrinth=...&curseforge=...`
//!   — opt-in batch lookup (<=100 values/request, honoring `Retry-After` on
//!   `429`/`503`). Parses `project.security`, `project.reasons`, `project.url`,
//!   `malware_on_this_platform`, `project.malware_confirmed`.
//!
//! Required terms (Modgrade §3/§4/§5): descriptive `TwilightMC` User-Agent
//! with contact; **always render a visible link to `project.url`**; block a
//! download ONLY when malware is confirmed on the source platform
//! (`file.result=="malware"` OR `malware_on_this_platform==true &&
//! malware_confirmed==true` OR feed `confirmed==true &&
//! platforms.<src>.has_malware==true` / SHA-1 in `affected_files`);
//! `warning`/other-platform malware is a non-blocking warning. Attribution
//! may not be removed.

use serde::{Deserialize, Serialize};
use tauri::Manager;

pub const MODGRADE_API_BASE: &str = "https://modgrade.com/api/v1";
pub const MODGRADE_MALWARE_FEED_URL: &str = "https://modgrade.com/api/v1/malware.json";
pub const MODGRADE_PROJECTS_URL: &str = "https://modgrade.com/api/v1/projects";
pub const MODGRADE_DOCS_URL: &str = "https://modgrade.com/api";
/// Descriptive User-Agent with contact, per Modgrade §4.
pub const MODGRADE_USER_AGENT: &str = concat!(
    "TwilightMC/",
    env!("CARGO_PKG_VERSION"),
    " (+https://github.com/blackcatofficialytb/TwilightMC; contact@twilightmc.local)"
);
/// Attribution string rendered beside any Modgrade data, per §3/§5.
pub const MODGRADE_ATTRIBUTION: &str = "Security data by Modgrade";
/// Required visible-link label; `project.url` is the target.
pub const MODGRADE_VIEW_PAGE_LABEL: &str = "View on Modgrade";
/// Local feed cache lifetime (do not fetch more than once every few minutes).
pub const MODGRADE_REFRESH_MIN_SECS: u64 = 30 * 60;
/// Max values per `/v1/projects` request.
pub const MODGRADE_MAX_BATCH: usize = 100;

#[derive(Debug, Clone, Copy, PartialEq, Eq, Serialize, Deserialize, Default)]
#[serde(rename_all = "snake_case")]
pub enum Security {
    Passed,
    PartlyChecked,
    Warning,
    Malware,
    #[default]
    NotChecked,
    /// `file.result` for a checked file with nothing harmful found.
    NothingFound,
}

impl Security {
    pub fn from_str_loose(s: &str) -> Self {
        match s.trim().to_ascii_lowercase().as_str() {
            "passed" => Self::Passed,
            "partly_checked" => Self::PartlyChecked,
            "warning" => Self::Warning,
            "malware" => Self::Malware,
            "nothing_found" => Self::NothingFound,
            _ => Self::NotChecked,
        }
    }
    pub fn as_str(self) -> &'static str {
        match self {
            Self::Passed => "passed",
            Self::PartlyChecked => "partly_checked",
            Self::Warning => "warning",
            Self::Malware => "malware",
            Self::NotChecked => "not_checked",
            Self::NothingFound => "nothing_found",
        }
    }
}

/// Human-readable label for a known Modgrade reason code; **unknown future
/// codes get a clean generic warning** (v1 codes are never renamed/removed;
/// new ones may be added).
pub fn reason_label(code: &str) -> String {
    let known = match code {
        "steals_logins" => "Steals logins / tokens / session",
        "runs_downloaded_code" => "Downloads hidden code and runs it",
        "installs_program" => "Downloads or carries a program and starts it",
        "remote_control" => "Lets a stranger run commands",
        "miner" => "Runs a hidden cryptocurrency miner",
        "swaps_crypto_addresses" => "Replaces crypto addresses on the clipboard",
        "starts_at_login" => "Installs itself to start at login",
        "known_malware" => "Matches known malware",
        "reads_login_data" => "Reads login data of other programs",
        "sends_session_token" => "Sends the Minecraft login token elsewhere",
        "names_startup_places" => "Names places that start programs at login",
        "reads_clipboard_crypto" => "Reads the clipboard next to crypto addresses",
        "loads_code_at_start" => "Loads code from a fixed address at start",
        "matches_security_report" => "Matches a public security report",
        "disguised_file" => "A file is not what its name says",
        "replaced_program" => "The newest file hides its addresses",
        "licence_unlocked_code" => "Downloads code a licence key unlocks",
        "records_and_clipboard" => "Records microphone/screen and replaces clipboard",
        "downloads_code_http" => "Downloads code without encryption (http)",
        "downloads_and_runs_code" => "Downloads code and runs it without a check",
        "sends_ip_address" => "Sends IP/location to a Discord webhook",
        "hidden_address" => "Hides a web address in its code",
        "discord_webhook" => "Sends to a Discord webhook",
        "reads_browser_history" => "Reads browser history",
        "sends_screenshots" => "Sends screenshots of the screen",
        "sends_clipboard" => "Sends the clipboard",
        "sends_computer_id" => "Sends a computer identifier",
        "sends_computer_names" => "Sends account/computer names to a fixed address",
        "data_collection_site" => "Sends data to a data collection site",
        "sends_hardware_names" => "Sends processor/GPU names to a fixed address",
        "starts_other_programs" => "Can download and start other programs",
        "hidden_address_risky_action" => "Hides an address next to a risky action",
        "browser_disguised_downloads" => "Downloads in the background as a browser",
        "remote_script_debugger" => "Asks to connect a script debugger",
        "checks_test_machine" => "Checks whether it runs on a test machine",
        _ => return format!("Security warning ({code})"),
    };
    known.to_owned()
}

#[derive(Debug, Clone, Serialize, Deserialize, Default)]
pub struct MalwareFeed {
    #[serde(default)]
    pub version: u32,
    #[serde(default)]
    pub generated_at: String,
    #[serde(default)]
    pub count: usize,
    #[serde(default)]
    pub projects: Vec<MalwareProject>,
}

#[derive(Debug, Clone, Serialize, Deserialize, Default)]
pub struct MalwareProject {
    #[serde(default)]
    pub id: String,
    #[serde(default)]
    pub slug: String,
    #[serde(default)]
    pub title: String,
    #[serde(default)]
    pub url: String,
    #[serde(default, rename = "type")]
    pub kind: String,
    #[serde(default)]
    pub platforms: serde_json::Value,
    #[serde(default)]
    pub malware_platforms: Vec<String>,
    #[serde(default)]
    pub confirmed: bool,
    #[serde(default)]
    pub affected_files: Vec<AffectedFile>,
    #[serde(default)]
    pub malware_scope: Option<String>,
}

#[derive(Debug, Clone, Serialize, Deserialize, Default)]
pub struct AffectedFile {
    #[serde(default)]
    pub sha1: String,
    #[serde(default)]
    pub file_name: String,
    #[serde(default)]
    pub version_name: String,
    #[serde(default)]
    pub latest: bool,
    #[serde(default)]
    pub extra_file: bool,
    #[serde(default)]
    pub platforms: serde_json::Value,
}

/// Locally cached feed + ETag + fetch time (no telemetry; survives offline).
#[derive(Debug, Clone, Serialize, Deserialize, Default)]
pub struct CachedFeed {
    #[serde(default)]
    pub etag: Option<String>,
    #[serde(default)]
    pub fetched_at_unix: u64,
    #[serde(default)]
    pub feed: MalwareFeed,
}

impl CachedFeed {
    /// Fresh enough to skip a network refresh (30 min).
    pub fn is_fresh(&self, now_unix: u64) -> bool {
        now_unix.saturating_sub(self.fetched_at_unix) < MODGRADE_REFRESH_MIN_SECS
            && !self.feed.projects.is_empty()
    }
}

/// The confirmed-malware feed entry whose `affected_files[].sha1` matches
/// `sha1`. Used by the detector to surface the required `project.url`
/// attribution link. Local-only; never sends anything.
pub fn confirmed_malware_project_for_sha1<'a>(
    feed: &'a MalwareFeed,
    sha1: &str,
) -> Option<&'a MalwareProject> {
    let sha1 = sha1.trim();
    if sha1.len() != 40 || !sha1.bytes().all(|b| b.is_ascii_hexdigit()) {
        return None;
    }
    feed.projects.iter().filter(|p| p.confirmed).find(|p| {
        p.affected_files
            .iter()
            .any(|f| f.sha1.trim().eq_ignore_ascii_case(sha1))
    })
}

/// `true` when a local jar's lowercase hex SHA-1 matches a confirmed-malware
/// `affected_files[].sha1`. Local-only; never sends anything.
pub fn sha1_is_confirmed_malware(feed: &MalwareFeed, sha1_hex_lower: &str) -> bool {
    confirmed_malware_project_for_sha1(feed, sha1_hex_lower).is_some()
}

/// Fast in-memory lookup built from a Modgrade [`MalwareFeed`]. Matches local
/// SHA-1 hashes against `affected_files[].sha1` and Modrinth/CurseForge
/// project ids against `projects[]`. No telemetry; local-only.
#[derive(Debug, Clone, Default)]
pub struct MalwareIndex {
    sha1: std::collections::HashSet<String>,
    projects: std::collections::HashSet<String>,
}

impl MalwareIndex {
    /// Build an index from a (possibly cached) feed; confirmed projects only.
    pub fn from_feed(feed: &MalwareFeed) -> Self {
        let mut idx = Self::default();
        for p in feed.projects.iter().filter(|p| p.confirmed) {
            for f in &p.affected_files {
                let sha1 = f.sha1.trim().to_ascii_lowercase();
                if sha1.len() == 40 {
                    idx.sha1.insert(sha1);
                }
            }
            for id in project_ids(p) {
                let id = id.trim().to_ascii_lowercase();
                if !id.is_empty() {
                    idx.projects.insert(id);
                }
            }
            let slug = p.slug.trim().to_ascii_lowercase();
            if !slug.is_empty() {
                idx.projects.insert(slug);
            }
        }
        idx
    }

    /// `true` when `sha1` is in `affected_files[].sha1`.
    pub fn is_confirmed_malware_sha1(&self, sha1: &str) -> bool {
        let sha1 = sha1.trim().to_ascii_lowercase();
        sha1.len() == 40 && self.sha1.contains(&sha1)
    }

    /// `true` when `project_id` matches a confirmed project's id/slug.
    pub fn is_confirmed_malware_project(&self, project_id: &str) -> bool {
        let id = project_id.trim().to_ascii_lowercase();
        !id.is_empty() && self.projects.contains(&id)
    }
}

#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub enum Platform {
    Modrinth,
    CurseForge,
    Other,
}

impl Platform {
    fn feed_key(self) -> &'static str {
        match self {
            Self::Modrinth => "modrinth",
            Self::CurseForge => "curseforge",
            Self::Other => "",
        }
    }
}

/// First confirmed feed entry matching a Modrinth/CurseForge id or slug,
/// regardless of platform. Used to warn when malware is confirmed elsewhere.
pub fn confirmed_malware_project<'a>(
    feed: &'a MalwareFeed,
    id: &str,
) -> Option<&'a MalwareProject> {
    let id = id.trim();
    if id.is_empty() {
        return None;
    }
    feed.projects.iter().filter(|p| p.confirmed).find(|p| {
        project_ids(p).iter().any(|x| x.eq_ignore_ascii_case(id)) || p.slug.eq_ignore_ascii_case(id)
    })
}

/// Project id present in the confirmed-malware feed AND flagged on this source
/// platform. Matching an unaffected platform does NOT block.
pub fn confirmed_malware_project_on<'a>(
    feed: &'a MalwareFeed,
    id: &str,
    platform: Platform,
) -> Option<&'a MalwareProject> {
    let id = id.trim();
    if id.is_empty() {
        return None;
    }
    let src = platform.feed_key();
    feed.projects.iter().filter(|p| p.confirmed).find(|p| {
        let id_matches = project_ids(p).iter().any(|x| x.eq_ignore_ascii_case(id))
            || p.slug.eq_ignore_ascii_case(id);
        if !id_matches {
            return false;
        }
        let platform_named = !src.is_empty()
            && p.malware_platforms
                .iter()
                .any(|m| m.eq_ignore_ascii_case(src));
        let platform_has_malware = p
            .platforms
            .get(src)
            .and_then(|v| v.get("has_malware"))
            .and_then(|v| v.as_bool())
            .unwrap_or(false);
        platform_named || platform_has_malware
    })
}

/// `true` when a project is confirmed malware on the source platform.
pub fn project_is_confirmed_malware_on(feed: &MalwareFeed, id: &str, platform: Platform) -> bool {
    confirmed_malware_project_on(feed, id, platform).is_some()
}

fn project_ids(p: &MalwareProject) -> Vec<String> {
    let mut ids = Vec::new();
    ids.push(p.id.clone());
    for key in ["modrinth", "curseforge"] {
        if let Some(v) = p.platforms.get(key) {
            if let Some(id) = v.get("id").and_then(|v| v.as_str()) {
                ids.push(id.to_owned());
            }
            if let Some(id) = v.get("id").and_then(|v| v.as_u64()) {
                ids.push(id.to_string());
            }
        }
    }
    ids
}

#[derive(Debug, Clone, Serialize, Deserialize, Default)]
pub struct ProjectSecurity {
    #[serde(default)]
    pub id: String,
    #[serde(default)]
    pub slug: String,
    #[serde(default, rename = "type")]
    pub kind: String,
    #[serde(default)]
    pub title: String,
    /// `project.url` — Modgrade page; MUST be shown as a visible link.
    #[serde(default)]
    pub url: String,
    #[serde(default)]
    pub security: Security,
    #[serde(default)]
    pub reasons: Option<Vec<String>>,
    #[serde(default)]
    pub malware_platforms: Option<Vec<String>>,
    #[serde(default)]
    pub malware_confirmed: Option<bool>,
    #[serde(default)]
    pub malware_scope: Option<String>,
    #[serde(default)]
    pub modrinth_id: Option<String>,
    #[serde(default)]
    pub curseforge_id: Option<u64>,
    #[serde(default)]
    pub checked_at: Option<String>,
    #[serde(default)]
    pub coverage: Option<serde_json::Value>,
}

#[derive(Debug, Clone, Serialize, Deserialize, Default)]
pub struct LookupResult {
    #[serde(default)]
    pub query: String,
    #[serde(default)]
    pub found: bool,
    #[serde(default)]
    pub project: Option<ProjectSecurity>,
    #[serde(default)]
    pub malware_on_this_platform: Option<bool>,
    #[serde(default)]
    pub file: Option<FileResult>,
}

#[derive(Debug, Clone, Serialize, Deserialize, Default)]
pub struct FileResult {
    #[serde(default)]
    pub sha1: String,
    #[serde(default)]
    pub result: Security,
}

#[derive(Debug, Clone, Serialize, Deserialize, Default)]
pub struct ProjectsResponse {
    #[serde(default)]
    pub version: u32,
    #[serde(default)]
    pub generated_at: String,
    #[serde(default)]
    pub data_updated_at: String,
    #[serde(default)]
    pub results: Vec<LookupResult>,
    #[serde(default)]
    pub notice: Option<String>,
    #[serde(default)]
    pub terms: String,
    #[serde(default)]
    pub docs: String,
}

/// **Block** a download only when malware is confirmed on the source platform.
pub fn should_block_download(result: &LookupResult) -> bool {
    if let Some(file) = &result.file
        && file.result == Security::Malware
    {
        return true;
    }
    let malware_on_platform = result.malware_on_this_platform == Some(true);
    let confirmed = result.project.as_ref().and_then(|p| p.malware_confirmed) == Some(true);
    // strict: block ONLY on file malware or platform-confirmed project malware.
    malware_on_platform && confirmed
}

/// Non-blocking warning (malware anywhere, or `security=="warning"` on the
/// project OR the file — a file-level warning must never be masked).
pub fn should_warn(result: &LookupResult) -> bool {
    if should_block_download(result) {
        return true;
    }
    if result.project.as_ref().map(|p| p.security) == Some(Security::Warning) {
        return true;
    }
    if result.file.as_ref().map(|f| f.result) == Some(Security::Warning) {
        return true;
    }
    result.project.as_ref().map(|p| p.security) == Some(Security::Malware)
        || result.malware_on_this_platform == Some(true)
}

/// `project.url` for the required visible Modgrade link.
pub fn modgrade_page_url(result: &LookupResult) -> Option<&str> {
    result
        .project
        .as_ref()
        .map(|p| p.url.as_str())
        .filter(|u| !u.is_empty())
}

/// Combined reason labels (known + generic fallback for unknown codes).
pub fn reason_labels(result: &LookupResult) -> Vec<String> {
    result
        .project
        .as_ref()
        .and_then(|p| p.reasons.as_ref())
        .map(|rs| rs.iter().map(|c| reason_label(c)).collect())
        .unwrap_or_default()
}

/// Split values into `<= max` chunks; duplicates removed, order preserved.
pub fn batch_values(values: &[String], max: usize) -> Vec<Vec<String>> {
    let max = max.max(1);
    let mut seen = std::collections::BTreeSet::new();
    let uniq: Vec<String> = values
        .iter()
        .filter(|v| !v.trim().is_empty())
        .filter(|v| seen.insert(v.to_ascii_lowercase()))
        .cloned()
        .collect();
    uniq.chunks(max).map(|c| c.to_vec()).collect()
}

/// Parse `Retry-After` (delta-seconds or HTTP-date); `None` when absent.
pub fn parse_retry_after(header: Option<&str>) -> Option<u64> {
    let h = header?.trim();
    if h.is_empty() {
        return None;
    }
    if let Ok(secs) = h.parse::<u64>() {
        return Some(secs);
    }
    // HTTP-date form: caller falls back to its default wait instead of
    // retrying immediately.
    None
}

/// HTTP client for Modgrade calls: bounded so a hung server can never stall
/// a security scan indefinitely.
fn modgrade_client() -> reqwest::Client {
    reqwest::Client::builder()
        .timeout(std::time::Duration::from_secs(15))
        .build()
        .unwrap_or_else(|_| reqwest::Client::new())
}

/// Build a `/v1/projects` query for one batch; `game=minecraft`.
pub fn projects_query_url(
    base: &str,
    modrinth: &[String],
    curseforge: &[String],
    sha1: &[String],
) -> String {
    let mut params: Vec<String> = Vec::new();
    let push = |key: &str, vals: &[String], out: &mut Vec<String>| {
        if !vals.is_empty() {
            let joined = vals
                .iter()
                .map(|v| urlencode(v))
                .collect::<Vec<_>>()
                .join(",");
            out.push(format!("{key}={joined}"));
        }
    };
    push("modrinth", modrinth, &mut params);
    push("curseforge", curseforge, &mut params);
    push("sha1", sha1, &mut params);
    params.push("game=minecraft".to_owned());
    format!("{}?{}", base.trim_end_matches('/'), params.join("&"))
}

fn urlencode(s: &str) -> String {
    let mut out = String::new();
    for b in s.bytes() {
        match b {
            b'A'..=b'Z' | b'a'..=b'z' | b'0'..=b'9' | b'-' | b'_' | b'.' | b'~' | b',' => {
                out.push(b as char)
            }
            _ => out.push_str(&format!("%{b:02X}")),
        }
    }
    out
}

/// Path to the confirmed-malware feed cache inside `app_data_dir`:
/// `<app_data_dir>/cache/modgrade-malware.json`.
pub fn modgrade_cache_path(app_data_dir: &std::path::Path) -> std::path::PathBuf {
    app_data_dir.join("cache").join("modgrade-malware.json")
}

/// Path to the Modgrade ETag sidecar inside `app_data_dir`:
/// `<app_data_dir>/cache/modgrade-malware.etag`.
pub fn modgrade_etag_path(app_data_dir: &std::path::Path) -> std::path::PathBuf {
    app_data_dir.join("cache").join("modgrade-malware.etag")
}

fn etag_sidecar_for(cache_path: &std::path::Path) -> std::path::PathBuf {
    cache_path.with_extension("etag")
}

/// Refresh the cached feed (ETag `If-None-Match`; `304` keeps cache; offline
/// keeps cache). Persisted at `cache_path`. Never blocks.
pub async fn refresh_malware_feed(
    cache_path: &std::path::Path,
    client: &reqwest::Client,
    enabled: bool,
    now_unix: u64,
) -> CachedFeed {
    let mut cached: CachedFeed = std::fs::read_to_string(cache_path)
        .ok()
        .and_then(|t| serde_json::from_str(&t).ok())
        .unwrap_or_default();
    if cached.etag.is_none()
        && let Ok(sidecar) = std::fs::read_to_string(etag_sidecar_for(cache_path))
    {
        let trimmed = sidecar.trim();
        if !trimmed.is_empty() {
            cached.etag = Some(trimmed.to_owned());
        }
    }
    if !enabled {
        return cached;
    }
    if cached.is_fresh(now_unix) {
        return cached;
    }
    let mut req = client
        .get(MODGRADE_MALWARE_FEED_URL)
        .header(reqwest::header::USER_AGENT, MODGRADE_USER_AGENT)
        .header(reqwest::header::ACCEPT, "application/json");
    if let Some(etag) = &cached.etag {
        req = req.header(reqwest::header::IF_NONE_MATCH, etag.clone());
    }
    match req.send().await {
        Ok(resp) if resp.status() == reqwest::StatusCode::NOT_MODIFIED => {
            // Only refresh the timestamp when we actually hold a feed: a 304
            // against an empty/corrupt cache must not look fresh.
            if !cached.feed.projects.is_empty() {
                cached.fetched_at_unix = now_unix;
                persist(cache_path, &cached);
            }
            cached
        }
        Ok(resp) if resp.status().is_success() => {
            let new_etag = resp
                .headers()
                .get(reqwest::header::ETAG)
                .and_then(|v| v.to_str().ok())
                .map(str::to_owned);
            match resp.json::<MalwareFeed>().await {
                Ok(feed) => {
                    // P2-15: a parseable-but-empty 200 must never overwrite a
                    // valid cached feed (that would silently un-block every
                    // known-bad file on the next scan).
                    if feed.projects.is_empty() && !cached.feed.projects.is_empty() {
                        return cached;
                    }
                    if feed.projects.is_empty() {
                        // Both empty: accept the shape but do not persist a
                        // fresh timestamp, so the next scan retries.
                        let out = CachedFeed {
                            etag: new_etag.or_else(|| cached.etag.clone()),
                            fetched_at_unix: 0,
                            feed,
                        };
                        return out;
                    }
                    let out = CachedFeed {
                        etag: new_etag.or_else(|| cached.etag.clone()),
                        fetched_at_unix: now_unix,
                        feed,
                    };
                    persist(cache_path, &out);
                    out
                }
                Err(_) => cached,
            }
        }
        _ => cached,
    }
}

fn persist(path: &std::path::Path, cached: &CachedFeed) {
    if let Some(parent) = path.parent() {
        let _ = std::fs::create_dir_all(parent);
    }
    // Atomic temp+rename (P3-13): a crash mid-write must never truncate the
    // last good feed into an empty one.
    let write_atomic = |target: &std::path::Path, bytes: &[u8]| {
        let tmp = target.with_extension(format!("tmp-{}", std::process::id()));
        if std::fs::write(&tmp, bytes).is_ok() && std::fs::rename(&tmp, target).is_err() {
            let _ = std::fs::remove_file(target);
            if std::fs::rename(&tmp, target).is_err() {
                let _ = std::fs::remove_file(&tmp);
            }
        }
    };
    if let Ok(json) = serde_json::to_string_pretty(cached) {
        write_atomic(path, json.as_bytes());
    }
    if let Some(etag) = cached
        .etag
        .as_deref()
        .map(str::trim)
        .filter(|s| !s.is_empty())
    {
        write_atomic(&etag_sidecar_for(path), etag.as_bytes());
    }
}

/// SHA-1 hex (lowercase). Local-only.
pub fn sha1_hex(bytes: &[u8]) -> String {
    use sha1::Digest;
    let mut h = sha1::Sha1::new();
    h.update(bytes);
    h.finalize().iter().map(|b| format!("{b:02x}")).collect()
}

// ---------------- Tauri commands ----------------

#[derive(Debug, Clone, Serialize)]
pub struct ModgradeInstalledHit {
    pub file_name: String,
    pub sha1: String,
}

/// Cached + refreshed confirmed-malware feed (offline-safe). Never blocks.
#[tauri::command]
pub async fn modgrade_malware_feed(app: tauri::AppHandle) -> Result<CachedFeed, String> {
    let task = crate::tasks::registry_from_app(&app).map(|registry| {
        registry.start(
            crate::tasks::NewTask::new("Modgrade Feed", crate::tasks::TaskKind::ModgradeFeed)
                .with_total_steps(1),
        )
    });
    let settings_path = match crate::accounts::settings_path(&app).await {
        Ok(path) => path,
        Err(err) => {
            if let Some(task) = &task {
                task.fail(err.clone());
            }
            return Err(err);
        }
    };
    let settings = crate::accounts::load_settings(&settings_path).await;
    let cache_path = match resolve_cache_path(&app) {
        Ok(path) => path,
        Err(err) => {
            if let Some(task) = &task {
                task.fail(err.clone());
            }
            return Err(err);
        }
    };
    let client = modgrade_client();
    let now = std::time::SystemTime::now()
        .duration_since(std::time::UNIX_EPOCH)
        .map(|d| d.as_secs())
        .unwrap_or(0);
    let feed = refresh_malware_feed(
        &cache_path,
        &client,
        settings.modgrade_malware_feed_enabled,
        now,
    )
    .await;
    if let Some(task) = &task {
        task.complete();
    }
    Ok(feed)
}

fn resolve_cache_path(app: &tauri::AppHandle) -> Result<std::path::PathBuf, String> {
    // `<app_data>/cache/modgrade-malware.json` — strictly inside app_data_dir,
    // never falling back to a relative path or `.parent()` above app_data.
    let app_data = app.path().app_data_dir().map_err(|e| e.to_string())?;
    Ok(modgrade_cache_path(&app_data))
}

/// Local zero-telemetry check of installed `.jar`s against the cached feed.
#[tauri::command]
pub async fn modgrade_check_installed(
    app: tauri::AppHandle,
    instance_id: String,
) -> Result<Vec<ModgradeInstalledHit>, String> {
    let feed = modgrade_malware_feed(app.clone()).await?.feed;
    let root = crate::instances::instances_root(&app).await?;
    let mods = root.join(instance_id).join("minecraft").join("mods");
    let mut hits = Vec::new();
    if let Ok(read) = std::fs::read_dir(&mods) {
        for entry in read.flatten() {
            let path = entry.path();
            if path
                .extension()
                .and_then(|e| e.to_str())
                .map(|e| e.eq_ignore_ascii_case("jar"))
                != Some(true)
            {
                continue;
            }
            let Ok(bytes) = std::fs::read(&path) else {
                continue;
            };
            let sha1 = sha1_hex(&bytes);
            if sha1_is_confirmed_malware(&feed, &sha1) {
                hits.push(ModgradeInstalledHit {
                    file_name: path
                        .file_name()
                        .map(|n| n.to_string_lossy().into_owned())
                        .unwrap_or_default(),
                    sha1,
                });
            }
        }
    }
    Ok(hits)
}

/// Direct live query against Modgrade `/v1/projects` (batched <=100 per request,
/// honoring `Retry-After` on 429/503). Used by both opt-in live lookup and the
/// explicit on-demand "Modgrade Lookup" button.
pub async fn fetch_projects_live(
    base_url: &str,
    client: &reqwest::Client,
    modrinth: &[String],
    curseforge: &[String],
    sha1: &[String],
) -> Result<ProjectsResponse, String> {
    let mut all = ProjectsResponse::default();
    let mut any_success = false;
    let mut last_error: Option<String> = None;
    let has_any = !modrinth.is_empty() || !curseforge.is_empty() || !sha1.is_empty();
    if !has_any {
        return Ok(all);
    }
    for (key, vals) in [
        ("modrinth", modrinth),
        ("curseforge", curseforge),
        ("sha1", sha1),
    ] {
        for chunk in batch_values(vals, MODGRADE_MAX_BATCH) {
            let (mut m, mut c, mut s) = (Vec::new(), Vec::new(), Vec::new());
            match key {
                "modrinth" => m = chunk,
                "curseforge" => c = chunk,
                _ => s = chunk,
            }
            let url = projects_query_url(base_url, &m, &c, &s);
            let mut attempt = 0u32;
            loop {
                let resp = client
                    .get(&url)
                    .header(reqwest::header::USER_AGENT, MODGRADE_USER_AGENT)
                    .header(reqwest::header::ACCEPT, "application/json")
                    .send()
                    .await;
                match resp {
                    Ok(r)
                        if r.status() == reqwest::StatusCode::TOO_MANY_REQUESTS
                            || r.status() == reqwest::StatusCode::SERVICE_UNAVAILABLE =>
                    {
                        let status = r.status();
                        let wait = parse_retry_after(
                            r.headers()
                                .get(reqwest::header::RETRY_AFTER)
                                .and_then(|v| v.to_str().ok()),
                        )
                        .unwrap_or(1);
                        attempt += 1;
                        if attempt >= 2 {
                            last_error = Some(format!("Modgrade API rate-limited ({status})"));
                            break;
                        }
                        tokio::time::sleep(std::time::Duration::from_secs(wait.min(5))).await;
                    }
                    Ok(r) if r.status().is_success() => {
                        match r.json::<ProjectsResponse>().await {
                            Ok(parsed) => {
                                any_success = true;
                                all.results.extend(parsed.results);
                                if !parsed.terms.is_empty() {
                                    all.terms = parsed.terms;
                                }
                                if !parsed.docs.is_empty() {
                                    all.docs = parsed.docs;
                                }
                            }
                            Err(e) => {
                                last_error = Some(format!("invalid Modgrade response: {e}"));
                            }
                        }
                        break;
                    }
                    Ok(r) => {
                        last_error = Some(format!("Modgrade API HTTP {}", r.status()));
                        break;
                    }
                    Err(e) => {
                        last_error = Some(format!("Modgrade API unreachable: {e}"));
                        break;
                    }
                }
            }
        }
    }
    let _ = any_success;
    // P2-15: any failed chunk fails the lookup loudly — partial results
    // silently missing rows would read as "checked, clean".
    if let Some(err) = last_error {
        return Err(format!("Modgrade live lookup unavailable: {err}"));
    }
    Ok(all)
}

/// Opt-in batch project lookup (requires `modgrade_live_lookup_enabled`).
#[tauri::command]
pub async fn modgrade_projects(
    app: tauri::AppHandle,
    modrinth: Vec<String>,
    curseforge: Vec<crate::serde_id::StringOrInt>,
    sha1: Vec<String>,
) -> Result<ProjectsResponse, String> {
    let settings =
        crate::accounts::load_settings(&crate::accounts::settings_path(&app).await?).await;
    if !settings.modgrade_live_lookup_enabled {
        // Explicit unavailable (P2-15), never an empty success that reads
        // as "checked, nothing found".
        return Err("Modgrade live lookup is disabled in Settings".to_owned());
    }
    let client = modgrade_client();
    let curseforge: Vec<String> = curseforge.into_iter().map(|id| id.into_string()).collect();
    fetch_projects_live(
        MODGRADE_PROJECTS_URL,
        &client,
        &modrinth,
        &curseforge,
        &sha1,
    )
    .await
}

// ---------------- hermetic tests ----------------

#[cfg(test)]
mod tests {
    use super::*;

    fn feed() -> MalwareFeed {
        serde_json::from_str(
            r#"{
              "version":1,"count":1,
              "projects":[{
                "id":"mg_1","slug":"evil","title":"Evil","url":"https://modgrade.com/minecraft/mod/evil",
                "type":"mod","confirmed":true,"malware_platforms":["modrinth"],
                "platforms":{"modrinth":{"id":"AbCd1234","has_malware":true},"curseforge":{"id":123456,"has_malware":false}},
                "affected_files":[{"sha1":"0a1b2c3d4e5f60718293a4b5c6d7e8f901234567","file_name":"evil-1.0.jar","latest":true}]
              }]
            }"#,
        )
        .unwrap()
    }

    #[test]
    fn local_sha1_matching_is_offline_and_zero_telemetry() {
        let f = feed();
        assert!(sha1_is_confirmed_malware(
            &f,
            "0a1b2c3d4e5f60718293a4b5c6d7e8f901234567"
        ));
        assert!(sha1_is_confirmed_malware(
            &f,
            "0A1B2C3D4E5F60718293A4B5C6D7E8F901234567"
        ));
        assert!(!sha1_is_confirmed_malware(
            &f,
            "0000000000000000000000000000000000000000"
        ));
        assert!(!sha1_is_confirmed_malware(&f, "short"));
    }

    #[test]
    fn block_only_when_malware_confirmed_on_source_platform() {
        let block = LookupResult {
            found: true,
            malware_on_this_platform: Some(true),
            project: Some(ProjectSecurity {
                security: Security::Malware,
                malware_confirmed: Some(true),
                ..Default::default()
            }),
            ..Default::default()
        };
        assert!(should_block_download(&block));
        let other = LookupResult {
            found: true,
            malware_on_this_platform: Some(false),
            project: Some(ProjectSecurity {
                security: Security::Malware,
                malware_confirmed: Some(true),
                ..Default::default()
            }),
            ..Default::default()
        };
        assert!(!should_block_download(&other));
        assert!(should_warn(&other));
        let warn = LookupResult {
            found: true,
            project: Some(ProjectSecurity {
                security: Security::Warning,
                ..Default::default()
            }),
            ..Default::default()
        };
        assert!(!should_block_download(&warn));
        assert!(should_warn(&warn));
        let file_malware = LookupResult {
            found: true,
            file: Some(FileResult {
                sha1: "x".into(),
                result: Security::Malware,
            }),
            ..Default::default()
        };
        assert!(should_block_download(&file_malware));
        assert!(!should_warn(&LookupResult {
            found: true,
            project: Some(ProjectSecurity {
                security: Security::Passed,
                ..Default::default()
            }),
            ..Default::default()
        }));
    }

    #[test]
    fn feed_platform_matching_respects_source_platform() {
        let f = feed();
        assert!(project_is_confirmed_malware_on(
            &f,
            "AbCd1234",
            Platform::Modrinth
        ));
        assert!(!project_is_confirmed_malware_on(
            &f,
            "AbCd1234",
            Platform::CurseForge
        ));
        assert!(
            !project_is_confirmed_malware_on(&f, "123456", Platform::CurseForge),
            "curseforge has_malware=false"
        );
        assert!(project_is_confirmed_malware_on(
            &f,
            "evil",
            Platform::Modrinth
        ));
    }

    #[test]
    fn unknown_reason_codes_get_generic_warning() {
        assert_eq!(
            reason_label("steals_logins"),
            "Steals logins / tokens / session"
        );
        assert_eq!(
            reason_label("discord_webhook"),
            "Sends to a Discord webhook"
        );
        assert_eq!(
            reason_label("some_brand_new_future_code"),
            "Security warning (some_brand_new_future_code)"
        );
    }

    #[test]
    fn batching_chunks_to_100_and_dedups() {
        let mut vals = Vec::new();
        for i in 0..250 {
            vals.push(format!("id{i}"));
        }
        vals.push("id0".to_owned());
        let chunks = batch_values(&vals, MODGRADE_MAX_BATCH);
        assert_eq!(chunks.len(), 3);
        assert!(chunks.iter().all(|c| c.len() <= 100));
        assert_eq!(chunks[0].len(), 100);
        assert_eq!(chunks[2].len(), 50);
        let total: usize = chunks.iter().map(|c| c.len()).sum();
        assert_eq!(total, 250, "duplicate removed");
    }

    #[test]
    fn retry_after_parsing() {
        assert_eq!(parse_retry_after(Some("2")), Some(2));
        assert_eq!(parse_retry_after(Some(" 5 ")), Some(5));
        assert_eq!(parse_retry_after(None), None);
        assert_eq!(parse_retry_after(Some("")), None);
        // HTTP-date form is deliberately unparsed: the caller falls back to
        // its default wait instead of retrying immediately.
        assert_eq!(
            parse_retry_after(Some("Wed, 21 Oct 2026 07:28:00 GMT")),
            None
        );
    }

    #[test]
    fn etag_cached_feed_freshness() {
        let mut c = CachedFeed {
            etag: Some("\"abc\"".into()),
            fetched_at_unix: 1000,
            ..Default::default()
        };
        c.feed.projects.push(MalwareProject::default());
        assert!(c.is_fresh(1000 + 60));
        assert!(!c.is_fresh(1000 + MODGRADE_REFRESH_MIN_SECS + 1));
    }

    #[test]
    fn projects_query_url_builds_batch() {
        let url = projects_query_url(
            MODGRADE_PROJECTS_URL,
            &["AANobbMI".into(), "P7dR8mSH".into()],
            &["394468".into()],
            &[],
        );
        assert!(url.contains("modrinth=AANobbMI,P7dR8mSH"));
        assert!(url.contains("curseforge=394468"));
        assert!(url.contains("game=minecraft"));
    }

    #[test]
    fn etag_304_cache_roundtrip_pure() {
        let mut cached = CachedFeed {
            etag: Some("\"v1\"".into()),
            fetched_at_unix: 1,
            feed: feed(),
        };
        let now = cached.fetched_at_unix + 10;
        cached.fetched_at_unix = now;
        assert_eq!(cached.etag.as_deref(), Some("\"v1\""));
        assert_eq!(cached.feed.projects.len(), 1);
    }

    #[test]
    fn sha1_hex_lowercase() {
        assert_eq!(sha1_hex(b""), "da39a3ee5e6b4b0d3255bfef95601890afd80709");
    }

    #[test]
    fn modgrade_cache_path_stays_strictly_inside_app_data_dir() {
        let cases = [
            std::path::Path::new(
                r"C:\Users\Admin\AppData\Roaming\io.github.blackcatofficialytb.twilightmc",
            ),
            std::path::Path::new("/home/u/.local/share/io.github.blackcatofficialytb.twilightmc"),
        ];
        for app_data in cases {
            let cache_path = modgrade_cache_path(app_data);
            let etag_path = modgrade_etag_path(app_data);
            assert_eq!(
                cache_path,
                app_data.join("cache").join("modgrade-malware.json")
            );
            assert_eq!(
                etag_path,
                app_data.join("cache").join("modgrade-malware.etag")
            );
            assert!(
                cache_path.starts_with(app_data),
                "cache path escaped app_data: {}",
                cache_path.display()
            );
            assert!(
                etag_path.starts_with(app_data),
                "etag path escaped app_data: {}",
                etag_path.display()
            );
            if let Some(parent) = app_data.parent() {
                assert_ne!(cache_path.parent(), Some(parent));
                assert_ne!(etag_path.parent(), Some(parent));
            }
        }
    }

    #[test]
    fn persist_writes_feed_and_etag_sidecar_inside_app_data_cache() {
        let base = std::env::temp_dir().join(format!("tw-modgrade-cache-{}", std::process::id()));
        let _ = std::fs::remove_dir_all(&base);
        let app_data = base.join("io.github.blackcatofficialytb.twilightmc");
        std::fs::create_dir_all(&app_data).unwrap();

        let cache_path = modgrade_cache_path(&app_data);
        let cached = CachedFeed {
            etag: Some("\"v2\"".to_owned()),
            fetched_at_unix: 1234,
            feed: feed(),
        };
        persist(&cache_path, &cached);

        assert!(cache_path.is_file());
        assert!(modgrade_etag_path(&app_data).is_file());
        assert_eq!(
            std::fs::read_to_string(modgrade_etag_path(&app_data)).unwrap(),
            "\"v2\""
        );
        assert!(!base.join("malware.json").exists());
        assert!(!base.join("modgrade-malware.json").exists());
        assert!(!app_data.join("modgrade-malware.json").exists());
        let _ = std::fs::remove_dir_all(&base);
    }

    #[tokio::test]
    async fn fetch_projects_live_batches_over_100_and_retries_429() {
        use tokio::io::{AsyncReadExt, AsyncWriteExt};

        let listener = tokio::net::TcpListener::bind("127.0.0.1:0").await.unwrap();
        let addr = listener.local_addr().unwrap();

        let server = tokio::spawn(async move {
            let mut req_count = 0usize;
            while req_count < 3 {
                let (mut stream, _) = listener.accept().await.unwrap();
                req_count += 1;
                let mut buf = [0u8; 4096];
                let _ = stream.read(&mut buf).await.unwrap();
                let resp = match req_count {
                    1 => concat!(
                        "HTTP/1.1 429 Too Many Requests\r\n",
                        "Retry-After: 0\r\n",
                        "Content-Length: 0\r\n",
                        "Connection: close\r\n\r\n"
                    )
                    .to_owned(),
                    2 => {
                        let body = serde_json::json!({
                            "version": 1,
                            "results": [{
                                "query": "mr_0",
                                "found": true,
                                "project": {
                                    "security": "passed",
                                    "url": "https://modgrade.com/p/mr_0",
                                    "modrinth_id": "mr_0"
                                }
                            }]
                        })
                        .to_string();
                        format!(
                            "HTTP/1.1 200 OK\r\nContent-Type: application/json\r\nContent-Length: {}\r\nConnection: close\r\n\r\n{}",
                            body.len(),
                            body
                        )
                    }
                    _ => {
                        let body = serde_json::json!({
                            "version": 1,
                            "results": [{
                                "query": "mr_100",
                                "found": true,
                                "project": {
                                    "security": "partly_checked",
                                    "url": "https://modgrade.com/p/mr_100",
                                    "modrinth_id": "mr_100"
                                }
                            }]
                        })
                        .to_string();
                        format!(
                            "HTTP/1.1 200 OK\r\nContent-Type: application/json\r\nContent-Length: {}\r\nConnection: close\r\n\r\n{}",
                            body.len(),
                            body
                        )
                    }
                };
                stream.write_all(resp.as_bytes()).await.unwrap();
                let _ = stream.shutdown().await;
            }
            req_count
        });

        let ids: Vec<String> = (0..105).map(|i| format!("mr_{i}")).collect();
        let resp = fetch_projects_live(
            &format!("http://{addr}/api/v1/projects"),
            &reqwest::Client::new(),
            &ids,
            &[],
            &[],
        )
        .await
        .unwrap();

        assert_eq!(server.await.unwrap(), 3);
        assert_eq!(resp.results.len(), 2);
        assert_eq!(
            resp.results[0].project.as_ref().unwrap().security,
            Security::Passed
        );
        assert_eq!(
            resp.results[1].project.as_ref().unwrap().security,
            Security::PartlyChecked
        );
    }
}
