//! Channel-aware update check against the project's GitHub releases.
//!
//! Manual checks run on click through [`check_for_updates`]. Automatic checks
//! are strictly opt-in ([`UpdatePrefs::auto_check_updates`], default off),
//! run at most once per 24 h, only read release metadata from the GitHub API,
//! and never download or install anything. There are no background loops or
//! timers: the UI asks once on startup and the backend enforces the cooldown.

use std::cmp::Ordering;

/// Minimum delay between two automatic update checks (24 hours).
pub(crate) const AUTO_CHECK_INTERVAL_SECS: i64 = 24 * 60 * 60;

/// GitHub API repository root; the UI opens `html_url`, never a guessed URL.
const API_BASE: &str = "https://api.github.com/repos/BlackCatOfficialytb/TwilightMC-OSS";

/// Every published build is unsigned, so the published digest is the only
/// integrity check the user has before running an archive.
const CHECKSUMS_NOTE: &str = "Binaries are unsigned. Verify the downloaded archive against checksums.sha256 before running (sha256sum -c or Get-FileHash).";

/// What the Settings → About & Updates panel shows for one channel.
#[derive(Debug, Clone, PartialEq, serde::Serialize)]
#[serde(rename_all = "camelCase")]
pub struct UpdateInfo {
    pub channel: String,
    pub current_version: String,
    pub latest_tag: String,
    /// Human-readable version without the channel prefix (`0.7.2`, `0.8.0a1`).
    pub latest_version: String,
    pub is_newer: bool,
    pub release_notes: String,
    pub release_url: String,
    pub checksums_note: String,
}

/// Persisted update preferences exposed to the UI.
#[derive(Debug, Clone, PartialEq, serde::Serialize)]
#[serde(rename_all = "camelCase")]
pub struct UpdatePrefs {
    pub channel: String,
    pub auto_check_updates: bool,
    pub last_update_check_ts: Option<String>,
    pub dismissed_update_tag: Option<String>,
}

/// The subset of a GitHub release payload the updater needs.
#[derive(serde::Deserialize)]
struct GitHubRelease {
    tag_name: String,
    #[serde(default)]
    name: Option<String>,
    #[serde(default)]
    body: Option<String>,
    #[serde(default)]
    html_url: String,
    #[serde(default)]
    draft: bool,
}

/// Channel → accepted release-tag families (VERSION.md §2).
#[derive(Clone, Copy, PartialEq, Eq)]
enum UpdateChannel {
    Stable,
    Star,
    Bolide,
    Snapshot,
}

impl UpdateChannel {
    fn parse(channel: &str) -> Result<Self, String> {
        match channel {
            "stable" => Ok(Self::Stable),
            "star" => Ok(Self::Star),
            "bolide" => Ok(Self::Bolide),
            "snapshot" => Ok(Self::Snapshot),
            other => Err(format!(
                "unsupported update channel {other:?}; expected stable, star, bolide or snapshot"
            )),
        }
    }
}

/// PEP 440-style stage ranking for the same `X.Y.Z` milestone. Snapshots are
/// built from the in-development milestone, so they rank below its alphas.
/// Feature-frozen pre-releases (`preN`, VERSION.md §2) rank above betas,
/// release candidates (`rcN`) rank above pre-releases, and both rank below
/// Stable: `aN < bN < preN < rcN < stable`.
#[derive(Debug, Clone, Copy, PartialEq, Eq, PartialOrd, Ord)]
enum ReleaseStage {
    Snapshot,
    Alpha,
    Beta,
    PreRelease,
    ReleaseCandidate,
    Stable,
}

/// One parsed release identity. Ordering mirrors VERSION.md §3:
/// `X.Y.Z` first, then stage (Stable > ReleaseCandidate > PreRelease > Star >
/// Bolide > Snapshot), then the build number, patch suffix, or snapshot
/// date/commit.
#[derive(Debug, Clone, PartialEq, Eq)]
struct ReleaseVersion {
    nums: [u64; 3],
    stage: ReleaseStage,
    build: u64,
    patch: u64,
    snapshot_date: Option<u32>,
    snapshot_commit: String,
}

impl ReleaseVersion {
    fn new(nums: [u64; 3], stage: ReleaseStage, build: u64) -> Self {
        Self {
            nums,
            stage,
            build,
            patch: 0,
            snapshot_date: None,
            snapshot_commit: String::new(),
        }
    }

    fn with_patch(nums: [u64; 3], stage: ReleaseStage, build: u64, patch: u64) -> Self {
        Self {
            patch,
            ..Self::new(nums, stage, build)
        }
    }
}

impl Ord for ReleaseVersion {
    fn cmp(&self, other: &Self) -> Ordering {
        self.nums
            .cmp(&other.nums)
            .then_with(|| self.stage.cmp(&other.stage))
            .then_with(|| self.build.cmp(&other.build))
            .then_with(|| self.patch.cmp(&other.patch))
            .then_with(|| self.snapshot_date.cmp(&other.snapshot_date))
            .then_with(|| self.snapshot_commit.cmp(&other.snapshot_commit))
    }
}

impl PartialOrd for ReleaseVersion {
    fn partial_cmp(&self, other: &Self) -> Option<Ordering> {
        Some(self.cmp(other))
    }
}

/// Splits `X.Y.Z` from an arbitrary suffix. Returns `None` unless all three
/// numeric components are present.
fn split_triple(text: &str) -> Option<([u64; 3], &str)> {
    let mut nums = [0u64; 3];
    let mut rest = text;
    for (index, slot) in nums.iter_mut().enumerate() {
        let end = rest
            .find(|c: char| !c.is_ascii_digit())
            .unwrap_or(rest.len());
        if end == 0 {
            return None;
        }
        *slot = rest[..end].parse().ok()?;
        rest = &rest[end..];
        if index < 2 {
            rest = rest.strip_prefix('.')?;
        }
    }
    Some((nums, rest))
}

/// `vX.Y.ZaN` (Bolide), `vX.Y.ZbN` (Star), `vX.Y.ZpreN` (Star
/// pre-release), or `vX.Y.ZrcN` (Star release candidate), each with an
/// optional `.P` patch suffix (`v0.8.0b7.2`, `v0.8.0pre1.1`,
/// `v0.1.0rc1.2`).
fn parse_compact(tag: &str, marker: &str, stage: ReleaseStage) -> Option<ReleaseVersion> {
    let text = tag.strip_prefix('v')?;
    let (nums, rest) = split_triple(text)?;
    let build = rest.strip_prefix(marker)?;
    let (build_digits, patch) = match build.split_once('.') {
        Some((n, p)) => {
            if p.is_empty() || !p.bytes().all(|b| b.is_ascii_digit()) {
                return None;
            }
            (n, p.parse().ok()?)
        }
        None => (build, 0),
    };
    if build_digits.is_empty() || !build_digits.bytes().all(|b| b.is_ascii_digit()) {
        return None;
    }
    Some(ReleaseVersion::with_patch(
        nums,
        stage,
        build_digits.parse().ok()?,
        patch,
    ))
}

/// Legacy `alpha-vX.Y.Z[-bN]` / `beta-vX.Y.Z[-bN]`.
fn parse_legacy(tag: &str, prefix: &str, stage: ReleaseStage) -> Option<ReleaseVersion> {
    let text = tag.strip_prefix(prefix)?;
    let (nums, rest) = split_triple(text)?;
    let build = if rest.is_empty() {
        0
    } else {
        let digits = rest.strip_prefix("-b")?;
        if digits.is_empty() || !digits.bytes().all(|b| b.is_ascii_digit()) {
            return None;
        }
        digits.parse().ok()?
    };
    Some(ReleaseVersion::new(nums, stage, build))
}

/// Plain `vX.Y.Z` Stable tag; snapshot/alpha/beta suffixes are rejected.
fn parse_stable(tag: &str) -> Option<ReleaseVersion> {
    let text = tag.strip_prefix('v')?;
    let (nums, rest) = split_triple(text)?;
    rest.is_empty()
        .then(|| ReleaseVersion::new(nums, ReleaseStage::Stable, 0))
}

/// Snapshot identity `vX.Y.Z-ddmmyyyy-<commit>` (the leading `v` is optional
/// because release titles spell the version without it).
fn parse_snapshot(text: &str) -> Option<ReleaseVersion> {
    let text = text.strip_prefix('v').unwrap_or(text);
    let (nums, rest) = split_triple(text)?;
    let rest = rest.strip_prefix('-')?;
    let (date, commit) = rest.split_once('-')?;
    if date.len() != 8
        || !date.bytes().all(|b| b.is_ascii_digit())
        || commit.len() < 7
        || !commit.bytes().all(|b| b.is_ascii_hexdigit())
    {
        return None;
    }
    let mut version = ReleaseVersion::new(nums, ReleaseStage::Snapshot, 0);
    version.snapshot_date = Some(date.parse().ok()?);
    version.snapshot_commit = commit.to_owned();
    Some(version)
}

/// Recovers the version carried in a release title, used only for the rolling
/// `snapshot` tag (the tag itself holds no version information). Titles wrap
/// the version in punctuation: `TwilightMC Bolide (v1.2.3a1)`.
fn version_from_title(title: &str) -> Option<String> {
    for word in title.split_whitespace() {
        let token = word.trim_matches(|c: char| !c.is_ascii_alphanumeric() && c != '.' && c != '-');
        let version = token
            .strip_prefix("beta-v")
            .or_else(|| token.strip_prefix("alpha-v"))
            .or_else(|| token.strip_prefix('v'));
        if let Some(version) = version
            && version.starts_with(|c: char| c.is_ascii_digit())
        {
            return Some(version.to_owned());
        }
    }
    None
}

/// Channel-specific tag acceptance. Other channels' tags are rejected so a
/// Stable release never masquerades as a Bolide update.
fn release_version(
    channel: UpdateChannel,
    tag: &str,
    name: Option<&str>,
) -> Option<ReleaseVersion> {
    match channel {
        UpdateChannel::Stable => parse_stable(tag),
        UpdateChannel::Star => parse_compact(tag, "rc", ReleaseStage::ReleaseCandidate)
            .or_else(|| parse_compact(tag, "pre", ReleaseStage::PreRelease))
            .or_else(|| parse_compact(tag, "b", ReleaseStage::Beta))
            .or_else(|| parse_legacy(tag, "beta-v", ReleaseStage::Beta)),
        UpdateChannel::Bolide => parse_compact(tag, "a", ReleaseStage::Alpha)
            .or_else(|| parse_legacy(tag, "alpha-v", ReleaseStage::Alpha)),
        UpdateChannel::Snapshot => {
            if tag == "snapshot" {
                name.and_then(version_from_title)
                    .and_then(|v| parse_snapshot(&v))
            } else {
                parse_snapshot(tag)
            }
        }
    }
}

/// Interprets the running `CARGO_PKG_VERSION` (plain `X.Y.Z`, possibly with a
/// compact suffix during development) for comparison with release tags.
fn parse_current_version(text: &str) -> ReleaseVersion {
    let text = text.strip_prefix('v').unwrap_or(text);
    let (nums, rest) = split_triple(text).unwrap_or(([0, 0, 0], ""));
    let parse_build_patch = |digits: &str| -> (u64, u64) {
        match digits.split_once('.') {
            Some((n, p)) => (n.parse().unwrap_or(0), p.parse().unwrap_or(0)),
            None => (digits.parse().unwrap_or(0), 0),
        }
    };
    let (stage, build, patch) = if let Some(rest_rc) = rest.strip_prefix("rc") {
        let (build, patch) = parse_build_patch(rest_rc);
        (ReleaseStage::ReleaseCandidate, build, patch)
    } else if let Some(rest_pre) = rest.strip_prefix("pre") {
        let (build, patch) = parse_build_patch(rest_pre);
        (ReleaseStage::PreRelease, build, patch)
    } else if let Some(build) = rest.strip_prefix('a') {
        let (build, patch) = parse_build_patch(build);
        (ReleaseStage::Alpha, build, patch)
    } else if let Some(build) = rest.strip_prefix('b') {
        let (build, patch) = parse_build_patch(build);
        (ReleaseStage::Beta, build, patch)
    } else if let Some(build) = rest.strip_prefix("-b") {
        let (build, patch) = parse_build_patch(build);
        (ReleaseStage::Beta, build, patch)
    } else {
        (ReleaseStage::Stable, 0, 0)
    };
    ReleaseVersion::with_patch(nums, stage, build, patch)
}

/// Newline-normalized, bounded release-notes excerpt (characters, not bytes).
fn notes_summary(body: &str) -> String {
    body.replace("\r\n", "\n")
        .replace('\r', "\n")
        .chars()
        .take(600)
        .collect()
}

/// Fetches and selects the newest release for `channel`, comparing versions
/// ourselves instead of trusting the API's ordering. `api_base` is the GitHub
/// API repository root, so tests can point this at a loopback server.
pub(crate) async fn check_for_updates_core(
    client: &reqwest::Client,
    api_base: &str,
    channel: &str,
    current: &str,
) -> Result<UpdateInfo, String> {
    let channel = UpdateChannel::parse(channel)?;
    let current_version = parse_current_version(current);
    let url = format!("{}/releases?per_page=30", api_base.trim_end_matches('/'));

    let response = client
        .get(&url)
        .header(reqwest::header::ACCEPT, "application/vnd.github+json")
        .send()
        .await
        .map_err(|e| format!("failed to query GitHub releases: {e}"))?;
    let status = response.status();
    let raw = response
        .text()
        .await
        .map_err(|e| format!("failed to read GitHub releases response: {e}"))?;
    if !status.is_success() {
        let excerpt: String = raw.chars().take(200).collect();
        return Err(format!("GitHub returned {status} for {url}: {excerpt}"));
    }
    let releases: Vec<GitHubRelease> = serde_json::from_str(&raw)
        .map_err(|e| format!("invalid GitHub releases response from {url}: {e}"))?;

    let mut best: Option<(&GitHubRelease, ReleaseVersion)> = None;
    for release in &releases {
        if release.draft {
            continue;
        }
        let version = match release_version(channel, &release.tag_name, release.name.as_deref()) {
            Some(version) => version,
            // A rolling snapshot tag is rebuilt in place; if neither tag nor
            // title carries a version, we cannot claim an update.
            None if release.tag_name == "snapshot" => current_version.clone(),
            None => continue,
        };
        let replace = match &best {
            Some((_, best_version)) => version.cmp(best_version) == Ordering::Greater,
            None => true,
        };
        if replace {
            best = Some((release, version));
        }
    }
    let (release, latest_version) = best.ok_or_else(|| {
        format!(
            "no {} release found in the 30 most recent GitHub releases",
            channel_name(channel)
        )
    })?;

    Ok(UpdateInfo {
        channel: channel_name(channel).to_owned(),
        current_version: current.to_owned(),
        latest_tag: release.tag_name.clone(),
        latest_version: display_version(&release.tag_name, release.name.as_deref()),
        is_newer: latest_version.cmp(&current_version) == Ordering::Greater,
        release_notes: notes_summary(release.body.as_deref().unwrap_or_default()),
        release_url: release.html_url.clone(),
        checksums_note: CHECKSUMS_NOTE.to_owned(),
    })
}

/// Human version for banners: strips the channel prefix from tags, or reads
/// the rolling snapshot version from the release title.
fn display_version(tag: &str, name: Option<&str>) -> String {
    if tag == "snapshot" {
        return version_from_title(name.unwrap_or_default()).unwrap_or_else(|| tag.to_owned());
    }
    let trimmed = tag
        .strip_prefix("beta-v")
        .or_else(|| tag.strip_prefix("alpha-v"))
        .or_else(|| tag.strip_prefix('v'))
        .unwrap_or(tag);
    if trimmed.is_empty() {
        tag.to_owned()
    } else {
        trimmed.to_owned()
    }
}

fn channel_name(channel: UpdateChannel) -> &'static str {
    match channel {
        UpdateChannel::Stable => "stable",
        UpdateChannel::Star => "star",
        UpdateChannel::Bolide => "bolide",
        UpdateChannel::Snapshot => "snapshot",
    }
}

// ---- RFC 3339 timestamp helpers + auto-check cooldown ----------------------

pub(crate) fn now_unix_secs() -> i64 {
    std::time::SystemTime::now()
        .duration_since(std::time::UNIX_EPOCH)
        .map(|d| d.as_secs() as i64)
        .unwrap_or(0)
}

fn civil_from_days(days: i64) -> (i64, u32, u32) {
    let z = days + 719_468;
    let era = if z >= 0 { z } else { z - 146_096 } / 146_097;
    let doe = z - era * 146_097;
    let yoe = (doe - doe / 1_460 + doe / 36_524 - doe / 146_096) / 365;
    let year = yoe + era * 400;
    let doy = doe - (365 * yoe + yoe / 4 - yoe / 100);
    let mp = (5 * doy + 2) / 153;
    let day = doy - (153 * mp + 2) / 5 + 1;
    let month = if mp < 10 { mp + 3 } else { mp - 9 };
    (year + i64::from(month <= 2), month as u32, day as u32)
}

fn days_from_civil(year: i64, month: u32, day: u32) -> i64 {
    let year = if month <= 2 { year - 1 } else { year };
    let era = if year >= 0 { year } else { year - 399 } / 400;
    let yoe = year - era * 400;
    let mp = if month > 2 { month - 3 } else { month + 9 } as i64;
    let doy = (153 * mp + 2) / 5 + i64::from(day) - 1;
    let doe = yoe * 365 + yoe / 4 - yoe / 100 + doy;
    era * 146_097 + doe - 719_468
}

fn days_in_month(year: i64, month: u32) -> u32 {
    match month {
        1 | 3 | 5 | 7 | 8 | 10 | 12 => 31,
        4 | 6 | 9 | 11 => 30,
        2 => {
            if (year % 4 == 0 && year % 100 != 0) || year % 400 == 0 {
                29
            } else {
                28
            }
        }
        _ => 0,
    }
}

/// Formats Unix seconds as an RFC 3339 UTC timestamp (`YYYY-MM-DDTHH:MM:SSZ`).
pub(crate) fn format_rfc3339(epoch_secs: i64) -> String {
    let days = epoch_secs.div_euclid(86_400);
    let secs = epoch_secs.rem_euclid(86_400);
    let (year, month, day) = civil_from_days(days);
    let hour = secs / 3_600;
    let minute = (secs % 3_600) / 60;
    let second = secs % 60;
    format!("{year:04}-{month:02}-{day:02}T{hour:02}:{minute:02}:{second:02}Z")
}

/// Parses RFC 3339 timestamps (fractional seconds and numeric offsets
/// allowed) into Unix seconds. Returns `None` for malformed input.
pub(crate) fn parse_rfc3339(text: &str) -> Option<i64> {
    let text = text.trim();
    if text.len() < 20 || !text.is_ascii() {
        return None;
    }
    let bytes = text.as_bytes();
    if bytes[4] != b'-'
        || bytes[7] != b'-'
        || !matches!(bytes[10], b'T' | b't' | b' ')
        || bytes[13] != b':'
        || bytes[16] != b':'
    {
        return None;
    }
    let year: i64 = text[0..4].parse().ok()?;
    let month: u32 = text[5..7].parse().ok()?;
    let day: u32 = text[8..10].parse().ok()?;
    let hour: u32 = text[11..13].parse().ok()?;
    let minute: u32 = text[14..16].parse().ok()?;
    let second: u32 = text[17..19].parse().ok()?;
    if !(1..=12).contains(&month)
        || day == 0
        || day > days_in_month(year, month)
        || hour > 23
        || minute > 59
        || second > 59
    {
        return None;
    }
    let mut rest = &text[19..];
    if let Some(frac) = rest.strip_prefix('.') {
        let digits = frac.bytes().take_while(|b| b.is_ascii_digit()).count();
        if digits == 0 || digits > 9 {
            return None;
        }
        rest = &frac[digits..];
    }
    let offset_secs = if rest.eq_ignore_ascii_case("Z") {
        0
    } else if rest.len() == 6
        && (rest.starts_with('+') || rest.starts_with('-'))
        && rest.as_bytes()[3] == b':'
    {
        let sign = if rest.starts_with('-') { -1 } else { 1 };
        let oh: i64 = rest[1..3].parse().ok()?;
        let om: i64 = rest[4..6].parse().ok()?;
        if oh > 23 || om > 59 {
            return None;
        }
        sign * (oh * 3600 + om * 60)
    } else {
        return None;
    };
    let days = days_from_civil(year, month, day);
    Some(
        days * 86_400 + i64::from(hour) * 3_600 + i64::from(minute) * 60 + i64::from(second)
            - offset_secs,
    )
}

/// True when an automatic check is allowed: absent/malformed timestamps count
/// as due, otherwise at least 24 h must have elapsed (future timestamps wait).
pub(crate) fn auto_check_due(last_ts: Option<&str>, now_secs: i64) -> bool {
    match last_ts {
        None => true,
        Some(text) => match parse_rfc3339(text) {
            Some(last) => now_secs.saturating_sub(last) >= AUTO_CHECK_INTERVAL_SECS,
            None => true,
        },
    }
}

/// Whether the top update banner should be shown: opt-in enabled, a newer
/// release exists for the selected channel, and that tag was not dismissed.
pub(crate) fn should_show_update_banner(
    auto_check_enabled: bool,
    info: &UpdateInfo,
    dismissed_tag: Option<&str>,
) -> bool {
    auto_check_enabled && info.is_newer && dismissed_tag != Some(info.latest_tag.as_str())
}

/// Invoked by the Settings → Check for updates button. The shared client
/// supplies the RFC-compliant `TwilightMC/…` User-Agent; the API `Accept`
/// header is set per request in [`check_for_updates_core`].
#[tauri::command]
pub async fn check_for_updates(channel: String) -> Result<UpdateInfo, String> {
    let client = twilight_server::headers::api_client();
    check_for_updates_core(&client, API_BASE, &channel, env!("CARGO_PKG_VERSION")).await
}

/// Persisted update preferences for Settings and the startup banner.
#[tauri::command]
pub async fn get_update_prefs(app: tauri::AppHandle) -> Result<UpdatePrefs, String> {
    let settings =
        crate::accounts::load_settings(&crate::accounts::settings_path(&app).await?).await;
    Ok(UpdatePrefs {
        channel: crate::prefs::resolved_update_channel(&settings),
        auto_check_updates: settings.auto_check_updates,
        last_update_check_ts: settings.last_update_check_ts,
        dismissed_update_tag: settings.dismissed_update_tag,
    })
}

/// Persists the opt-in automatic update check toggle (default off).
#[tauri::command]
pub async fn set_auto_check_updates(app: tauri::AppHandle, enabled: bool) -> Result<(), String> {
    let path = crate::accounts::settings_path(&app).await?;
    let mut settings = crate::accounts::load_settings(&path).await;
    settings.auto_check_updates = enabled;
    crate::accounts::save_settings(&path, &settings).await
}

/// Persists the release tag dismissed from the update banner. The banner comes
/// back only when a newer tag is published.
#[tauri::command]
pub async fn dismiss_update_banner(app: tauri::AppHandle, tag: String) -> Result<(), String> {
    let tag = tag.trim();
    if tag.is_empty() {
        return Err("dismissed update tag cannot be empty".into());
    }
    let path = crate::accounts::settings_path(&app).await?;
    let mut settings = crate::accounts::load_settings(&path).await;
    settings.dismissed_update_tag = Some(tag.to_owned());
    crate::accounts::save_settings(&path, &settings).await
}

/// Startup opt-in check. Does nothing unless `auto_check_updates` is enabled,
/// enforces at most one check per 24 h (persisting `last_update_check_ts` even
/// when the request fails), and returns the update only when its banner should
/// be shown (newer release, not dismissed). It never downloads or installs.
#[tauri::command]
pub async fn auto_check_for_updates(app: tauri::AppHandle) -> Result<Option<UpdateInfo>, String> {
    use crate::accounts::{load_settings, save_settings, settings_path};

    let path = settings_path(&app).await?;
    let settings = load_settings(&path).await;
    if !settings.auto_check_updates {
        return Ok(None);
    }
    let now = now_unix_secs();
    if !auto_check_due(settings.last_update_check_ts.as_deref(), now) {
        return Ok(None);
    }
    let channel = crate::prefs::resolved_update_channel(&settings);
    let client = twilight_server::headers::api_client();
    let result =
        check_for_updates_core(&client, API_BASE, &channel, env!("CARGO_PKG_VERSION")).await;

    // Reload before writing so a concurrent settings edit (e.g. toggling the
    // opt-in off while the request was in flight) is preserved.
    let mut fresh = load_settings(&path).await;
    fresh.last_update_check_ts = Some(format_rfc3339(now));
    save_settings(&path, &fresh).await?;

    let info = result?;
    if should_show_update_banner(
        fresh.auto_check_updates,
        &info,
        fresh.dismissed_update_tag.as_deref(),
    ) {
        Ok(Some(info))
    } else {
        Ok(None)
    }
}

#[cfg(test)]
mod tests {
    use serde_json::Value;
    use std::io::{Read, Write};
    use std::net::TcpListener;
    use std::sync::mpsc::{Receiver, Sender, channel};

    use super::*;

    /// One-shot loopback GitHub API: answers `/releases?...` with the canned
    /// body, 404 for any other path, and forwards the raw request so the
    /// caller can assert headers. No real network is touched.
    fn loopback(body: String) -> (String, Receiver<String>) {
        let listener = TcpListener::bind("127.0.0.1:0").unwrap();
        let base = format!("http://{}", listener.local_addr().unwrap());
        let (tx, rx) = channel();
        std::thread::spawn(move || serve_one(listener, tx, body));
        (base, rx)
    }

    fn serve_one(listener: TcpListener, tx: Sender<String>, body: String) {
        let (mut stream, _) = listener.accept().unwrap();
        let mut buf = [0u8; 8192];
        let n = stream.read(&mut buf).unwrap_or(0);
        let request = String::from_utf8_lossy(&buf[..n]).into_owned();
        let path = request
            .split_whitespace()
            .nth(1)
            .unwrap_or_default()
            .split('?')
            .next()
            .unwrap_or_default()
            .to_owned();
        let _ = tx.send(request);
        let (status, payload) = if path == "/releases" {
            ("200 OK", body)
        } else {
            ("404 Not Found", "{\"message\":\"Not Found\"}".to_owned())
        };
        let response = format!(
            "HTTP/1.1 {status}\r\nContent-Type: application/json\r\nContent-Length: {}\r\nConnection: close\r\n\r\n{payload}",
            payload.len()
        );
        let _ = stream.write_all(response.as_bytes());
        let _ = stream.flush();
    }

    fn release(tag: &str, body: &str, html_url: &str) -> Value {
        serde_json::json!({
            "tag_name": tag,
            "name": format!("TwilightMC {tag}"),
            "body": body,
            "html_url": html_url,
            "draft": false,
            "prerelease": true,
        })
    }

    fn releases_json(releases: &[Value]) -> String {
        Value::Array(releases.to_vec()).to_string()
    }

    #[tokio::test]
    async fn newer_bolide_tag_is_reported() {
        let (api, rx) = loopback(releases_json(&[release(
            "alpha-v0.7.2",
            "Fixed the thing.\r\nSecond line.",
            "https://github.com/BlackCatOfficialytb/TwilightMC-OSS/releases/tag/alpha-v0.7.2",
        )]));
        let info = check_for_updates_core(&reqwest::Client::new(), &api, "bolide", "0.7.1")
            .await
            .unwrap();
        assert_eq!(info.channel, "bolide");
        assert_eq!(info.current_version, "0.7.1");
        assert_eq!(info.latest_tag, "alpha-v0.7.2");
        assert!(info.is_newer);
        assert_eq!(info.release_notes, "Fixed the thing.\nSecond line.");
        assert!(info.release_url.ends_with("/alpha-v0.7.2"));
        assert!(info.checksums_note.contains("checksums.sha256"));

        let req = rx.recv_timeout(std::time::Duration::from_secs(5)).unwrap();
        assert!(req.starts_with("GET /releases?per_page=30 "), "{req}");
        assert!(
            req.to_ascii_lowercase()
                .contains("accept: application/vnd.github+json"),
            "{req}"
        );
    }

    #[tokio::test]
    async fn equal_and_older_tags_are_not_newer() {
        let client = reqwest::Client::new();
        // A newer Stable release must not count as a Bolide update.
        let (api, _rx) = loopback(releases_json(&[
            release("v0.9.0", "wrong channel", "https://x/v0.9.0"),
            release("alpha-v0.7.1", "same milestone", "https://x/equal"),
            release("alpha-v0.6.9", "older", "https://x/older"),
        ]));
        let info = check_for_updates_core(&client, &api, "bolide", "0.7.1")
            .await
            .unwrap();
        assert_eq!(info.latest_tag, "alpha-v0.7.1");
        assert!(!info.is_newer);

        let (api, _rx) = loopback(releases_json(&[release(
            "alpha-v0.6.9",
            "older",
            "https://x/older",
        )]));
        let info = check_for_updates_core(&client, &api, "bolide", "0.7.1")
            .await
            .unwrap();
        assert_eq!(info.latest_tag, "alpha-v0.6.9");
        assert!(!info.is_newer);
    }

    #[tokio::test]
    async fn prerelease_of_the_current_version_is_not_newer() {
        let (api, _rx) = loopback(releases_json(&[release(
            "beta-v0.7.1-b1",
            "beta polish",
            "https://x/beta-v0.7.1-b1",
        )]));
        let info = check_for_updates_core(&reqwest::Client::new(), &api, "star", "0.7.1")
            .await
            .unwrap();
        assert_eq!(info.latest_tag, "beta-v0.7.1-b1");
        assert!(!info.is_newer);
    }

    #[tokio::test]
    async fn compact_pep440_tags_are_parsed_per_channel() {
        let client = reqwest::Client::new();

        let (api, _rx) = loopback(releases_json(&[release(
            "v0.7.2a1",
            "compact bolide",
            "https://x/v0.7.2a1",
        )]));
        let info = check_for_updates_core(&client, &api, "bolide", "0.7.1")
            .await
            .unwrap();
        assert_eq!(info.latest_tag, "v0.7.2a1");
        assert!(info.is_newer);

        // Bolide builds of the current milestone still rank below the release.
        let (api, _rx) = loopback(releases_json(&[release(
            "v0.7.1a9",
            "same milestone",
            "https://x/v0.7.1a9",
        )]));
        let info = check_for_updates_core(&client, &api, "bolide", "0.7.1")
            .await
            .unwrap();
        assert!(!info.is_newer);

        let (api, _rx) = loopback(releases_json(&[release(
            "v0.7.1b1",
            "compact star",
            "https://x/v0.7.1b1",
        )]));
        let info = check_for_updates_core(&client, &api, "star", "0.7.1")
            .await
            .unwrap();
        assert_eq!(info.latest_tag, "v0.7.1b1");
        assert!(!info.is_newer);

        // Compact alpha/beta tags are not Stable releases.
        let (api, _rx) = loopback(releases_json(&[
            release("v0.8.0a1", "wrong channel", "https://x/v0.8.0a1"),
            release("v0.8.0b1", "wrong channel", "https://x/v0.8.0b1"),
            release("v0.7.2", "stable", "https://x/v0.7.2"),
        ]));
        let info = check_for_updates_core(&client, &api, "stable", "0.7.1")
            .await
            .unwrap();
        assert_eq!(info.latest_tag, "v0.7.2");
        assert!(info.is_newer);
    }

    #[test]
    fn compact_build_numbers_sort_numerically() {
        let alpha9 = parse_compact("v0.7.2a9", "a", ReleaseStage::Alpha).unwrap();
        let alpha10 = parse_compact("v0.7.2a10", "a", ReleaseStage::Alpha).unwrap();
        let beta1 = parse_compact("v0.7.2b1", "b", ReleaseStage::Beta).unwrap();
        let stable = parse_stable("v0.7.2").unwrap();
        assert!(alpha9 < alpha10);
        assert!(alpha10 < beta1);
        assert!(beta1 < stable);
        assert_eq!(
            parse_compact("v0.7.2", "a", ReleaseStage::Alpha),
            None,
            "a compact tag must carry its build number"
        );
    }

    #[test]
    fn star_pre_tags_sort_between_beta_and_stable() {
        // VERSION.md §3: aN < bN(.P) < preN(.P) < rcN(.P) < stable (PEP 440 slot).
        let beta72 = release_version(UpdateChannel::Star, "v0.8.0b7.2", None).unwrap();
        let pre1 = release_version(UpdateChannel::Star, "v0.8.0pre1", None).unwrap();
        let pre11 = release_version(UpdateChannel::Star, "v0.8.0pre1.1", None).unwrap();
        let stable = parse_stable("v0.8.0").unwrap();
        assert!(beta72 < pre1, "{beta72:?} < {pre1:?}");
        assert!(pre1 < pre11);
        assert!(pre11 < stable);
        // Star accepts pre tags; other channels reject them.
        assert!(release_version(UpdateChannel::Stable, "v0.8.0pre1", None).is_none());
        assert!(release_version(UpdateChannel::Bolide, "v0.8.0pre1", None).is_none());
        // Running-build parsing agrees.
        assert_eq!(
            parse_current_version("0.8.0pre1").stage,
            ReleaseStage::PreRelease
        );
        assert!(parse_current_version("0.8.0pre1") < parse_current_version("0.8.0"));
        assert!(parse_current_version("0.8.0pre1") > parse_current_version("0.8.0b7.2"));
    }

    #[test]
    fn star_rc_tags_sort_between_pre_and_stable() {
        // VERSION.md §3: v0.1.0pre2 < v0.1.0rc1 < v0.1.0, including .P patches.
        let pre2 = release_version(UpdateChannel::Star, "v0.1.0pre2", None).unwrap();
        let rc1 = release_version(UpdateChannel::Star, "v0.1.0rc1", None).unwrap();
        let rc12 = release_version(UpdateChannel::Star, "v0.1.0rc1.2", None).unwrap();
        let stable = parse_stable("v0.1.0").unwrap();
        assert!(pre2 < rc1, "{pre2:?} < {rc1:?}");
        assert!(rc1 < rc12, "{rc1:?} < {rc12:?}");
        assert!(rc12 < stable, "{rc12:?} < {stable:?}");
        assert!(release_version(UpdateChannel::Star, "v0.1.0rc1.2", None).is_some());
        // Stable and Bolide reject RC tags; only Star accepts them.
        assert!(release_version(UpdateChannel::Stable, "v0.1.0rc1", None).is_none());
        assert!(release_version(UpdateChannel::Bolide, "v0.1.0rc1", None).is_none());
        // Running-build parsing agrees.
        assert_eq!(
            parse_current_version("0.1.0rc1").stage,
            ReleaseStage::ReleaseCandidate
        );
        assert!(parse_current_version("0.1.0pre2") < parse_current_version("0.1.0rc1"));
        assert!(parse_current_version("0.1.0rc1") < parse_current_version("0.1.0"));
    }

    #[tokio::test]
    async fn snapshot_style_tag_is_accepted_without_the_rolling_tag() {
        let (api, _rx) = loopback(releases_json(&[release(
            "v0.7.2-25112026-6c2d471",
            "tagged snapshot",
            "https://x/snapshot",
        )]));
        let info = check_for_updates_core(&reqwest::Client::new(), &api, "snapshot", "0.7.1")
            .await
            .unwrap();
        assert_eq!(info.latest_tag, "v0.7.2-25112026-6c2d471");
        assert!(info.is_newer);
    }

    #[tokio::test]
    async fn rolling_snapshot_tag_reads_version_from_title() {
        let body = serde_json::json!([{
            "tag_name": "snapshot",
            "name": "TwilightMC Snapshot v0.7.2-25112026-6c2d471",
            "body": "Nightly build.",
            "html_url": "https://github.com/BlackCatOfficialytb/TwilightMC-OSS/releases/tag/snapshot",
            "draft": false,
        }])
        .to_string();
        let (api, _rx) = loopback(body);
        let info = check_for_updates_core(&reqwest::Client::new(), &api, "snapshot", "0.7.1")
            .await
            .unwrap();
        assert_eq!(info.latest_tag, "snapshot");
        assert!(info.is_newer);
    }

    #[tokio::test]
    async fn invalid_channel_errors_before_any_request() {
        let err = check_for_updates_core(
            &reqwest::Client::new(),
            "http://127.0.0.1:1",
            "nightly",
            "0.7.1",
        )
        .await
        .unwrap_err();
        assert!(err.contains("nightly"), "{err}");
        assert!(err.contains("stable, star, bolide or snapshot"), "{err}");
    }

    #[tokio::test]
    async fn malformed_responses_error_clearly() {
        let client = reqwest::Client::new();
        let (api, _rx) = loopback("{\"message\":\"Not Found\"}".to_owned());
        let err = check_for_updates_core(&client, &api, "bolide", "0.7.1")
            .await
            .unwrap_err();
        assert!(err.contains("invalid GitHub releases response"), "{err}");

        let (api, _rx) = loopback("{".to_owned());
        let err = check_for_updates_core(&client, &api, "bolide", "0.7.1")
            .await
            .unwrap_err();
        assert!(err.contains("invalid GitHub releases response"), "{err}");

        let (api, _rx) = loopback("[]".to_owned());
        let err = check_for_updates_core(&client, &api, "bolide", "0.7.1")
            .await
            .unwrap_err();
        assert!(err.contains("no bolide release found"), "{err}");
    }

    fn update_info(tag: &str, latest_version: &str, is_newer: bool) -> UpdateInfo {
        UpdateInfo {
            channel: "bolide".to_owned(),
            current_version: "0.7.1".to_owned(),
            latest_tag: tag.to_owned(),
            latest_version: latest_version.to_owned(),
            is_newer,
            release_notes: String::new(),
            release_url: format!("https://github.com/example/releases/tag/{tag}"),
            checksums_note: CHECKSUMS_NOTE.to_owned(),
        }
    }

    #[test]
    fn rfc3339_format_and_parse_round_trip() {
        // 2024-02-29T12:34:56Z (leap day) and the Unix epoch.
        assert_eq!(format_rfc3339(0), "1970-01-01T00:00:00Z");
        let leap = parse_rfc3339("2024-02-29T12:34:56Z").unwrap();
        assert_eq!(format_rfc3339(leap), "2024-02-29T12:34:56Z");
        assert_eq!(parse_rfc3339("1970-01-01T00:00:00Z"), Some(0));
        // Fractional seconds and numeric offsets normalize to UTC.
        assert_eq!(parse_rfc3339("2024-02-29T13:34:56.250+01:00"), Some(leap));
        assert_eq!(parse_rfc3339("2024-02-29T07:34:56-05:00"), Some(leap));
        assert!(parse_rfc3339("2023-02-29T00:00:00Z").is_none());
        assert!(parse_rfc3339("not-a-timestamp").is_none());
    }

    #[test]
    fn auto_check_enforces_24h_cooldown() {
        let last = "2027-01-01T12:00:00Z";
        let last_secs = parse_rfc3339(last).unwrap();
        // Absent or malformed timestamps are immediately due.
        assert!(auto_check_due(None, last_secs));
        assert!(auto_check_due(Some("garbage"), last_secs));
        // 23:59:59 later is still inside the cooldown window.
        assert!(!auto_check_due(
            Some(last),
            last_secs + AUTO_CHECK_INTERVAL_SECS - 1
        ));
        // Exactly 24 h later is due, and a future timestamp is not.
        assert!(auto_check_due(
            Some(last),
            last_secs + AUTO_CHECK_INTERVAL_SECS
        ));
        assert!(auto_check_due(
            Some(last),
            last_secs + AUTO_CHECK_INTERVAL_SECS * 2
        ));
        assert!(!auto_check_due(Some(last), last_secs - 60));
    }

    #[test]
    fn dismiss_hides_banner_until_a_newer_tag_exists() {
        let newer = update_info("v0.8.0", "0.8.0", true);
        // Opt-in off: no banner even when a newer release exists.
        assert!(!should_show_update_banner(false, &newer, None));
        // Opt-in on + newer + not dismissed: banner visible.
        assert!(should_show_update_banner(true, &newer, None));
        // Not newer: never visible.
        let current = update_info("v0.7.1", "0.7.1", false);
        assert!(!should_show_update_banner(true, &current, None));
        // Dismissed tag hides the banner; a different newer tag shows it again.
        assert!(!should_show_update_banner(true, &newer, Some("v0.8.0")));
        let later = update_info("v0.8.1", "0.8.1", true);
        assert!(should_show_update_banner(true, &later, Some("v0.8.0")));
    }

    #[test]
    fn display_version_strips_channel_prefixes() {
        assert_eq!(display_version("alpha-v0.7.2", None), "0.7.2");
        assert_eq!(display_version("v0.8.0b7", None), "0.8.0b7");
        assert_eq!(display_version("beta-v0.7.1-b1", None), "0.7.1-b1");
        assert_eq!(
            display_version(
                "snapshot",
                Some("TwilightMC Snapshot v0.7.2-25112026-6c2d471")
            ),
            "0.7.2-25112026-6c2d471"
        );
    }

    #[tokio::test]
    async fn newer_bolide_reports_human_version_for_banner() {
        let (api, _rx) = loopback(releases_json(&[release(
            "alpha-v0.7.2",
            "notes",
            "https://x/alpha-v0.7.2",
        )]));
        let info = check_for_updates_core(&reqwest::Client::new(), &api, "bolide", "0.7.1")
            .await
            .unwrap();
        assert_eq!(info.latest_version, "0.7.2");
    }
}
