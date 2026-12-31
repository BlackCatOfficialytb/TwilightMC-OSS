//! Horizon release discovery and installation from Horizon releases.
//!
//! The game is never bundled: the player picks a build, TwilightMC downloads
//! the platform archive from the project's published releases and unpacks it into
//! the shared folder. Horizon's own launcher uses the same asset names
//! (docs/release-flow.md): `horizon-windows-x64.zip`, `horizon-linux-x86_64.tar.gz`,
//! and so on.
//!
//! Releases are fetched from the canonical GitHub project
//! (`github.com/horizon-rust/horizon`) first — the same source the official
//! `horizon-launcher` uses (its `PLATFORMS` table and signed `SHA256SUMS`
//! assets, verified against `upstream/horizon` at `4613547e`) — then fall
//! back to the GitLab project and the `rdbtCVS/horizon` GitHub mirror when
//! the primary source is unavailable. Horizon's signed distribution lists
//! live on the official dist CDN ([`DIST_BASE`]); the mod registry index is
//! [`MOD_REGISTRY_INDEX_URL`].

use std::path::{Path, PathBuf};

use serde::{Deserialize, Serialize};

use crate::error::HorizonError;
use crate::store::safe_relative;

/// The only Horizon release tag TwilightMC fetches: rolling game builds live
/// on the `nightly` tag. Launcher (`launcher@*`) and SDK releases are never
/// scanned.
pub const HORIZON_RELEASE_TAG: &str = "nightly";
/// Canonical Horizon release feed on GitHub (primary). Queries the `nightly`
/// tag directly instead of scanning the repository release list.
pub const GITHUB_RELEASES_URL: &str =
    "https://api.github.com/repos/horizon-rust/horizon/releases/tags/nightly";
/// Public web releases page shown when no prebuilt asset matches this host.
pub const GITHUB_RELEASES_PAGE_URL: &str = "https://github.com/horizon-rust/horizon/releases";
/// Where release metadata comes from (primary feed).
pub const RELEASES_URL: &str = GITHUB_RELEASES_URL;
/// GitLab fallback feed (kept only as a secondary source).
pub const GITLAB_RELEASES_URL: &str =
    "https://gitlab.com/api/v4/projects/horizon-rust%2Fhorizon/releases?per_page=30";
/// GitLab web releases page (fallback link only).
pub const GITLAB_RELEASES_PAGE_URL: &str = "https://gitlab.com/horizon-rust/horizon/-/releases";
/// Mirror used when the primary Horizon repository is unavailable. It also
/// queries the `nightly` tag only.
pub const MIRROR_RELEASES_URL: &str =
    "https://api.github.com/repos/rdbtCVS/horizon/releases/tags/nightly";

/// Official signed-distribution base (`horizon-addresses::DIST_BASES` in
/// `upstream/horizon`): URL template `{tag}/{file}` for the signed lists
/// (`releases.json`, `registry.json`) and the files they pin.
pub const DIST_BASE: &str = "https://dl.playhorizon.dev/{tag}/{file}";

/// Where each game build's mod SDK (`sdk-<build id>`) is published
/// (`horizon-addresses::SDK_RELEASES`); `HORIZON_SDK_BASE` overrides it at
/// launch time in TwilightMC settings.
pub const SDK_RELEASES_BASE: &str = "https://github.com/horizon-rust/horizon/releases/download";

/// The Horizon mod registry's generated index (schema 1), published by
/// `horizon-rust/horizon-mods` on GitHub Pages. The signed registry list on
/// [`DIST_BASE`] (`registry.json`) pins this index by SHA-256 and size; the
/// index's file URLs point at `horizon-mods` GitHub release assets.
pub const MOD_REGISTRY_INDEX_URL: &str = "https://horizon-rust.github.io/horizon-mods/index.json";

const RELEASE_URLS: [&str; 3] = [RELEASES_URL, GITLAB_RELEASES_URL, MIRROR_RELEASES_URL];

/// The game archive for the host, or `None` when Horizon ships no build for it.
pub fn platform_asset_name() -> Option<&'static str> {
    platform_asset_name_for(std::env::consts::OS, std::env::consts::ARCH)
}

fn platform_asset_name_for(os: &str, arch: &str) -> Option<&'static str> {
    // Exactly upstream's `PLATFORMS` game assets (launcher/src/backend/
    // release_assets.rs): five builds, no linux-aarch64.
    match (os, arch) {
        ("windows", "x86_64") => Some("horizon-windows-x64.zip"),
        ("windows", "aarch64") => Some("horizon-windows-arm64.zip"),
        ("macos", "x86_64") => Some("horizon-macos-x64.zip"),
        ("macos", "aarch64") => Some("horizon-macos-arm64.zip"),
        ("linux", "x86_64") => Some("horizon-linux-x86_64.tar.gz"),
        _ => None,
    }
}

/// One downloadable archive.
#[derive(Debug, Clone, PartialEq, Eq, Serialize, Deserialize)]
pub struct ReleaseAsset {
    pub name: String,
    pub url: String,
    pub size: u64,
    /// Upstream-published digest (`sha256:<hex>` from GitHub's asset
    /// `digest`, or a bare checksum when a feed provides one). `None` means
    /// upstream published no digest: the download is recorded as
    /// `"unverified"` provenance instead of being silently trusted.
    #[serde(default)]
    pub digest: Option<String>,
}

impl ReleaseAsset {
    /// Provenance label for this asset: the published digest, or the exact
    /// string `"unverified"` when upstream provides none.
    pub fn provenance(&self) -> String {
        match self
            .digest
            .as_deref()
            .map(str::trim)
            .filter(|d| !d.is_empty())
        {
            Some(digest) => digest.to_owned(),
            None => "unverified".to_owned(),
        }
    }
}

/// One published release reduced to what the launcher shows.
#[derive(Debug, Clone, PartialEq, Eq, Serialize, Deserialize)]
pub struct Release {
    pub tag: String,
    pub name: String,
    pub prerelease: bool,
    #[serde(default)]
    pub released_at: Option<String>,
    #[serde(default)]
    pub has_platform_asset: bool,
    #[serde(default)]
    pub html_url: Option<String>,
    pub assets: Vec<ReleaseAsset>,
}

/// What an installed release provides.
#[derive(Debug, Clone, PartialEq, Eq, Serialize)]
pub struct InstalledRelease {
    pub tag: String,
    pub directory: PathBuf,
    pub client: PathBuf,
    pub prepare: Option<PathBuf>,
    /// Digest provenance of the executed client binary's archive: the
    /// verified upstream digest, or `"unverified"` when upstream published
    /// none (surfaced in the UI/console rather than hidden).
    pub provenance: String,
}

#[derive(Deserialize)]
struct GitHubRelease {
    tag_name: String,
    #[serde(default)]
    name: Option<String>,
    #[serde(default)]
    prerelease: bool,
    #[serde(default)]
    draft: bool,
    #[serde(default)]
    published_at: Option<String>,
    #[serde(default)]
    html_url: Option<String>,
    #[serde(default)]
    assets: Vec<GitHubAsset>,
}

#[derive(Deserialize)]
struct GitHubAsset {
    name: String,
    browser_download_url: String,
    #[serde(default)]
    size: u64,
    /// GitHub publishes `sha256:<hex>` here when available.
    #[serde(default)]
    digest: Option<String>,
}

/// One entry of a GitLab release's `assets.links` array.
#[derive(Deserialize)]
struct GitLabLink {
    name: String,
    #[serde(default)]
    url: String,
    #[serde(default)]
    direct_asset_url: Option<String>,
    #[serde(default)]
    size: Option<u64>,
    /// Present only on feeds that publish one; honored when provided.
    #[serde(default)]
    checksum: Option<String>,
    #[serde(default)]
    sha256: Option<String>,
    #[serde(default)]
    digest: Option<String>,
}

#[derive(Default, Deserialize)]
struct GitLabAssets {
    #[serde(default)]
    links: Vec<GitLabLink>,
}

#[derive(Default, Deserialize)]
struct GitLabReleaseLinks {
    #[serde(default, rename = "self")]
    self_url: Option<String>,
}

#[derive(Deserialize)]
struct GitLabRelease {
    tag_name: String,
    #[serde(default)]
    name: Option<String>,
    #[serde(default)]
    released_at: Option<String>,
    /// GitLab calls a scheduled-but-unpublished release "upcoming"; treat it
    /// like a GitHub draft so the launcher never offers it.
    #[serde(default)]
    upcoming_release: bool,
    #[serde(default)]
    _links: GitLabReleaseLinks,
    #[serde(default)]
    assets: GitLabAssets,
}

/// GitLab and GitHub return different release schemas; detect which one a
/// payload uses so both the canonical GitLab feed and the legacy mirror work.
/// `GET /releases/tags/nightly` returns one release object; list feeds return
/// an array. Both shapes are accepted.
#[derive(Deserialize)]
#[serde(untagged)]
#[allow(clippy::enum_variant_names)]
enum ReleasePayload {
    GitHub(Vec<GitHubRelease>),
    GitLab(Vec<GitLabRelease>),
    GitHubSingle(GitHubRelease),
    GitLabSingle(GitLabRelease),
}

fn non_empty(value: Option<String>) -> Option<String> {
    value.map(|s| s.trim().to_owned()).filter(|s| !s.is_empty())
}

/// Launcher releases (`launcher@X.Y.Z`) are not game builds.
fn is_launcher_tag(tag: &str) -> bool {
    tag.trim().to_ascii_lowercase().starts_with("launcher@")
}

/// Launcher archives (`horizon-launcher-*`) are never game builds.
fn is_launcher_asset_name(name: &str) -> bool {
    name.trim()
        .to_ascii_lowercase()
        .starts_with("horizon-launcher-")
}

fn github_release_to_release(release: GitHubRelease) -> Release {
    let assets: Vec<ReleaseAsset> = release
        .assets
        .into_iter()
        .map(|asset| ReleaseAsset {
            name: asset.name,
            url: asset.browser_download_url,
            size: asset.size,
            digest: asset.digest,
        })
        .collect();
    let has_platform_asset = find_platform_asset(&assets).is_some();
    let html_url =
        non_empty(release.html_url).or_else(|| Some(GITHUB_RELEASES_PAGE_URL.to_owned()));
    Release {
        name: non_empty(release.name).unwrap_or_else(|| release.tag_name.clone()),
        tag: release.tag_name,
        prerelease: release.prerelease,
        released_at: non_empty(release.published_at),
        has_platform_asset,
        html_url,
        assets,
    }
}

fn gitlab_release_to_release(release: GitLabRelease) -> Release {
    let assets: Vec<ReleaseAsset> = release
        .assets
        .links
        .into_iter()
        .filter_map(|link| {
            let url = link
                .direct_asset_url
                .filter(|url| !url.trim().is_empty())
                .unwrap_or(link.url);
            if url.trim().is_empty() {
                return None;
            }
            let digest = link
                .digest
                .or(link.sha256.map(|hex| format!("sha256:{hex}")))
                .or(link.checksum);
            Some(ReleaseAsset {
                name: link.name,
                url,
                size: link.size.unwrap_or(0),
                digest,
            })
        })
        .collect();
    let has_platform_asset = find_platform_asset(&assets).is_some();
    let html_url =
        non_empty(release._links.self_url).or_else(|| Some(GITLAB_RELEASES_PAGE_URL.to_owned()));
    Release {
        name: non_empty(release.name).unwrap_or_else(|| release.tag_name.clone()),
        tag: release.tag_name,
        // GitLab releases carry no prerelease flag; Horizon only cuts
        // release objects for published builds.
        prerelease: false,
        released_at: non_empty(release.released_at),
        has_platform_asset,
        html_url,
        assets,
    }
}

fn parse_releases(raw: &str) -> Result<Vec<Release>, HorizonError> {
    let payload: ReleasePayload = serde_json::from_str(raw)
        .map_err(|e| HorizonError::Release(format!("invalid release payload: {e}")))?;
    Ok(match payload {
        ReleasePayload::GitHub(releases) => releases
            .into_iter()
            .filter(|release| !release.draft && !is_launcher_tag(&release.tag_name))
            .map(github_release_to_release)
            .collect(),
        ReleasePayload::GitHubSingle(release) => {
            if release.draft || is_launcher_tag(&release.tag_name) {
                Vec::new()
            } else {
                vec![github_release_to_release(release)]
            }
        }
        ReleasePayload::GitLab(releases) => releases
            .into_iter()
            .filter(|release| !release.upcoming_release && !is_launcher_tag(&release.tag_name))
            .map(gitlab_release_to_release)
            .collect(),
        ReleasePayload::GitLabSingle(release) => {
            if release.upcoming_release || is_launcher_tag(&release.tag_name) {
                Vec::new()
            } else {
                vec![gitlab_release_to_release(release)]
            }
        }
    })
}

/// Fetches the published `nightly` release from the primary Horizon
/// repository, then falls back to the mirror and GitLab sources.
pub async fn fetch_releases(client: &reqwest::Client) -> Result<Vec<Release>, HorizonError> {
    fetch_releases_from_urls(client, &RELEASE_URLS).await
}

/// Fetches releases across an ordered list of feed URLs, keeping only the
/// `nightly` tag, and returns the first non-empty result or a combined error
/// if every source fails.
pub async fn fetch_releases_from_urls(
    client: &reqwest::Client,
    urls: &[&str],
) -> Result<Vec<Release>, HorizonError> {
    let mut errors = Vec::new();
    for url in urls {
        match fetch_releases_from(client, url).await {
            Ok(releases) => {
                let nightly: Vec<Release> = releases
                    .into_iter()
                    .filter(|release| release.tag.trim().eq_ignore_ascii_case(HORIZON_RELEASE_TAG))
                    .collect();
                if !nightly.is_empty() {
                    return Ok(nightly);
                }
                errors.push(format!("{url}: no published {HORIZON_RELEASE_TAG} release"));
            }
            Err(error) => errors.push(format!("{url}: {error}")),
        }
    }
    Err(HorizonError::Release(errors.join("; ")))
}

async fn fetch_releases_from(
    client: &reqwest::Client,
    url: &str,
) -> Result<Vec<Release>, HorizonError> {
    let response = client
        .get(url)
        .header(reqwest::header::USER_AGENT, user_agent())
        .header(reqwest::header::ACCEPT, "application/json")
        .send()
        .await
        .map_err(|e| HorizonError::Release(e.to_string()))?;
    if !response.status().is_success() {
        return Err(HorizonError::Release(format!(
            "release API returned {}",
            response.status()
        )));
    }
    let raw = response
        .text()
        .await
        .map_err(|e| HorizonError::Release(e.to_string()))?;
    parse_releases(&raw)
}

#[cfg(test)]
fn sample_gitlab_releases() -> &'static str {
    r#"[
      {
        "name": "Horizon 0.1.3",
        "tag_name": "nightly",
        "upcoming_release": false,
        "assets": {
          "links": [
            {
              "name": "horizon-windows-x64.zip",
              "url": "https://gitlab.com/horizon-rust/horizon/-/releases/launcher-v0.1.3/downloads/horizon-windows-x64.zip",
              "direct_asset_url": "https://gitlab.com/horizon-rust/horizon/-/releases/launcher-v0.1.3/downloads/horizon-windows-x64.zip",
              "size": 42
            }
          ]
        }
      },
      {
        "name": "Future",
        "tag_name": "nightly",
        "upcoming_release": true,
        "assets": { "links": [] }
      }
    ]"#
}

/// The archive a release provides for this platform.
pub fn release_asset(release: &Release) -> Option<&ReleaseAsset> {
    release_asset_for(release, std::env::consts::OS, std::env::consts::ARCH)
}

fn release_asset_for<'a>(release: &'a Release, os: &str, arch: &str) -> Option<&'a ReleaseAsset> {
    if is_launcher_tag(&release.tag) {
        return None;
    }
    find_platform_asset_for(&release.assets, os, arch)
}

fn find_platform_asset(assets: &[ReleaseAsset]) -> Option<&ReleaseAsset> {
    find_platform_asset_for(assets, std::env::consts::OS, std::env::consts::ARCH)
}

fn find_platform_asset_for<'a>(
    assets: &'a [ReleaseAsset],
    os: &str,
    arch: &str,
) -> Option<&'a ReleaseAsset> {
    if let Some(exact) = platform_asset_name_for(os, arch)
        && let Some(found) = assets.iter().find(|asset| {
            !is_launcher_asset_name(&asset.name) && asset.name.eq_ignore_ascii_case(exact)
        })
    {
        return Some(found);
    }

    assets
        .iter()
        .filter(|asset| !is_launcher_asset_name(&asset.name))
        .find(|asset| {
            let lower = asset.name.to_ascii_lowercase();
            // Only Horizon-named archives: SDK/companion releases attach
            // copies named `game-<hash>-horizon-...` that are not the release's
            // own platform archive.
            if !lower.starts_with("horizon-")
                || lower.contains("source")
                || lower.contains("-src")
                || lower.ends_with(".sha256")
                || lower.ends_with(".sig")
                || lower.ends_with(".asc")
            {
                return false;
            }
            let supported_ext = lower.ends_with(".zip")
                || lower.ends_with(".tar.gz")
                || lower.ends_with(".tgz")
                || lower == "horizon-client"
                || lower == "horizon-client.exe";
            if !supported_ext {
                return false;
            }
            let os_match = match os {
                "windows" => {
                    lower.contains("windows") || lower.contains("win64") || lower.ends_with(".exe")
                }
                "linux" => lower.contains("linux"),
                "macos" => {
                    lower.contains("macos") || lower.contains("darwin") || lower.contains("apple")
                }
                _ => false,
            };
            if !os_match {
                return false;
            }
            match arch {
                "x86_64" => {
                    lower.contains("x86_64")
                        || lower.contains("x64")
                        || lower.contains("amd64")
                        || lower.contains("win64")
                }
                "aarch64" => lower.contains("aarch64") || lower.contains("arm64"),
                _ => false,
            }
        })
}

/// The newest stable release with a build for this platform, else the newest
/// pre-release with one (nightlies are what early adopters run).
pub fn preferred_release(releases: &[Release]) -> Option<&Release> {
    preferred_release_for(releases, std::env::consts::OS, std::env::consts::ARCH)
}

fn preferred_release_for<'a>(releases: &'a [Release], os: &str, arch: &str) -> Option<&'a Release> {
    releases
        .iter()
        .find(|release| !release.prerelease && release_asset_for(release, os, arch).is_some())
        .or_else(|| {
            releases
                .iter()
                .find(|release| release_asset_for(release, os, arch).is_some())
        })
}

/// Verifies `bytes` against an asset's published digest when one exists.
/// A present-but-malformed digest (anything that is not `sha256:<64-hex>` or
/// a bare 64-hex digest) is a hard verification error — never a silent skip,
/// which would execute an unverified archive while provenance still claims
/// a digest was checked.
fn verify_asset_digest(name: &str, digest: Option<&str>, bytes: &[u8]) -> Result<(), HorizonError> {
    let Some(expected) = digest.map(str::trim).filter(|d| !d.is_empty()) else {
        return Ok(());
    };
    let hex = expected.strip_prefix("sha256:").unwrap_or(expected);
    if hex.len() != 64 || !hex.bytes().all(|b| b.is_ascii_hexdigit()) {
        return Err(HorizonError::Release(format!(
            "malformed sha256 digest for {name}: {expected:?} (expected sha256:<64 hex>)"
        )));
    }
    use sha2::Digest as _;
    let actual = twilight_downloader::to_hex(&sha2::Sha256::digest(bytes));
    if !actual.eq_ignore_ascii_case(hex) {
        return Err(HorizonError::Release(format!(
            "digest mismatch for {name}: expected sha256:{hex}, got sha256:{actual}"
        )));
    }
    Ok(())
}

/// Downloads one archive.
pub async fn download_asset(
    client: &reqwest::Client,
    asset: &ReleaseAsset,
) -> Result<Vec<u8>, HorizonError> {
    download_asset_with_progress(client, asset, |_, _| {}).await
}

/// Caps a single release download held in memory. Horizon archives are far
/// below this; an untrusted or oversized response must fail instead of OOMing.
const MAX_DOWNLOAD_BYTES: u64 = 1024 * 1024 * 1024;

/// Downloads one archive while reporting `(downloaded_bytes, total_bytes)` progress.
pub async fn download_asset_with_progress<F>(
    client: &reqwest::Client,
    asset: &ReleaseAsset,
    on_progress: F,
) -> Result<Vec<u8>, HorizonError>
where
    F: FnMut(u64, Option<u64>),
{
    download_asset_with_progress_capped(client, asset, MAX_DOWNLOAD_BYTES, on_progress).await
}

async fn download_asset_with_progress_capped<F>(
    client: &reqwest::Client,
    asset: &ReleaseAsset,
    max_bytes: u64,
    mut on_progress: F,
) -> Result<Vec<u8>, HorizonError>
where
    F: FnMut(u64, Option<u64>),
{
    let mut response = client
        .get(&asset.url)
        .header(reqwest::header::USER_AGENT, user_agent())
        .send()
        .await
        .map_err(|e| HorizonError::Release(e.to_string()))?;
    if !response.status().is_success() {
        return Err(HorizonError::Release(format!(
            "download of {} returned {}",
            asset.name,
            response.status()
        )));
    }
    let total = response
        .content_length()
        .or((asset.size > 0).then_some(asset.size));
    if let Some(expected) = total
        && expected > max_bytes
    {
        return Err(HorizonError::Release(format!(
            "download of {} exceeds size limit {max_bytes}",
            asset.name
        )));
    }
    let mut bytes = Vec::with_capacity(total.unwrap_or(0).min(64 * 1024 * 1024) as usize);
    on_progress(0, total);
    while let Some(chunk) = response
        .chunk()
        .await
        .map_err(|e| HorizonError::Release(e.to_string()))?
    {
        let next_len = (bytes.len() as u64).saturating_add(chunk.len() as u64);
        if next_len > max_bytes {
            return Err(HorizonError::Release(format!(
                "download of {} exceeds size limit {max_bytes}",
                asset.name
            )));
        }
        bytes.extend_from_slice(&chunk);
        on_progress(bytes.len() as u64, total);
    }
    // Verify the upstream-published digest (`sha256:<hex>` or bare 64-hex)
    // before this archive is ever unpacked or executed.
    verify_asset_digest(&asset.name, asset.digest.as_deref(), &bytes)?;
    Ok(bytes)
}

/// Verifies `bytes` against the release's own `SHA256SUMS` asset when the
/// release publishes one (every GitHub game/launcher release does; the
/// official launcher additionally checks its minisign signature against the
/// signed dist list). Returns `Ok(true)` when a sums line for `asset_name`
/// was present and matched, `Ok(false)` when the release publishes no
/// `SHA256SUMS` asset, and an error on a malformed/mismatching line or when a
/// published `SHA256SUMS` has no entry for `asset_name` (fail closed).
pub async fn verify_release_sha256sums(
    client: &reqwest::Client,
    release: &Release,
    asset_name: &str,
    bytes: &[u8],
) -> Result<bool, HorizonError> {
    let Some(sums_asset) = release
        .assets
        .iter()
        .find(|a| a.name.eq_ignore_ascii_case("SHA256SUMS"))
    else {
        return Ok(false);
    };
    let sums = download_asset(client, sums_asset).await?;
    let text = String::from_utf8_lossy(&sums);
    for line in text.lines() {
        let mut fields = line.split_whitespace();
        let (Some(expected), Some(name)) = (fields.next(), fields.next()) else {
            continue;
        };
        if !name.trim_matches('*').eq_ignore_ascii_case(asset_name) {
            continue;
        }
        if expected.len() != 64 || !expected.bytes().all(|b| b.is_ascii_hexdigit()) {
            return Err(HorizonError::Release(format!(
                "malformed SHA256SUMS entry for {asset_name}: {expected:?}"
            )));
        }
        use sha2::Digest as _;
        let actual = twilight_downloader::to_hex(&sha2::Sha256::digest(bytes));
        if !actual.eq_ignore_ascii_case(expected) {
            return Err(HorizonError::Release(format!(
                "SHA256SUMS mismatch for {asset_name}: expected {expected}, got {actual}"
            )));
        }
        return Ok(true);
    }
    Err(HorizonError::Release(format!(
        "release {} publishes SHA256SUMS without an entry for {asset_name}",
        release.tag
    )))
}

/// Downloads and unpacks the newest build for this host under `root/<tag>`.
pub async fn install_latest_client(
    client: &reqwest::Client,
    root: &Path,
) -> Result<InstalledRelease, HorizonError> {
    let releases = fetch_releases(client).await?;
    let release = preferred_release(&releases).cloned().ok_or_else(|| {
        HorizonError::Release(format!(
            "no published Horizon release has a build for {}/{}",
            std::env::consts::OS,
            std::env::consts::ARCH
        ))
    })?;
    let asset = release_asset(&release)
        .cloned()
        .ok_or_else(|| HorizonError::Release("the release has no platform archive".to_owned()))?;
    let bytes = download_asset(client, &asset).await?;
    verify_release_sha256sums(client, &release, &asset.name, &bytes).await?;
    let directory = root.join(sanitize_tag(&release.tag));
    let files = extract_archive(&bytes, &asset.name, &directory)?;
    let client_name = if cfg!(windows) {
        "horizon-client.exe"
    } else {
        "horizon-client"
    };
    let prepare_name = if cfg!(windows) {
        "horizon-prepare.exe"
    } else {
        "horizon-prepare"
    };
    let client = files
        .iter()
        .find(|path| path.file_name().is_some_and(|name| name == client_name))
        .cloned()
        .ok_or_else(|| {
            HorizonError::Release(format!("{} contains no {client_name}", asset.name))
        })?;
    let prepare = files
        .iter()
        .find(|path| path.file_name().is_some_and(|name| name == prepare_name))
        .cloned();
    Ok(InstalledRelease {
        tag: release.tag,
        directory,
        provenance: asset.provenance(),
        client,
        prepare,
    })
}

/// Extracts a Horizon release archive (`.zip` on Windows/macOS, `.tar.gz`/`.tgz`
/// on Linux) or writes a standalone prebuilt `horizon-client` binary. Both
/// archive formats enforce zip-slip guards; only regular files are written.
pub fn extract_archive(
    bytes: &[u8],
    archive_name: &str,
    directory: &Path,
) -> Result<Vec<PathBuf>, HorizonError> {
    let lower = archive_name.to_ascii_lowercase();
    if lower.ends_with(".zip") {
        extract_zip(bytes, directory)
    } else if lower.ends_with(".tar.gz") || lower.ends_with(".tgz") {
        extract_tar_gz(bytes, directory)
    } else if lower.ends_with(".exe") || lower == "horizon-client" || !lower.contains('.') {
        let bin_name = if cfg!(windows) || lower.ends_with(".exe") {
            "horizon-client.exe"
        } else {
            "horizon-client"
        };
        write_files(directory, vec![(bin_name.to_owned(), bytes.to_vec())])
    } else {
        Err(HorizonError::Release(format!(
            "{archive_name} is not a supported Horizon archive or binary"
        )))
    }
}

fn extract_zip(bytes: &[u8], directory: &Path) -> Result<Vec<PathBuf>, HorizonError> {
    let entries = twilight_modrinth::extract_archive(bytes)?;
    write_files(directory, entries)
}

/// USTAR entries are 512-byte headers followed by padded file data. Only the
/// fields a release archive needs (name, prefix, size, type) are decoded.
/// Bounded decompression for release archives (zip path is capped in
/// `twilight-modrinth`): a gzip bomb must fail instead of OOMing.
const MAX_ARCHIVE_BYTES: u64 = 1024 * 1024 * 1024;

fn extract_tar_gz(bytes: &[u8], directory: &Path) -> Result<Vec<PathBuf>, HorizonError> {
    use flate2::read::GzDecoder;
    use std::io::Read;
    let decoder = GzDecoder::new(bytes);
    let mut tar = Vec::new();
    let read = decoder
        .take(MAX_ARCHIVE_BYTES + 1)
        .read_to_end(&mut tar)
        .map_err(|e| HorizonError::Archive(format!("corrupt gzip archive: {e}")))?;
    if read as u64 > MAX_ARCHIVE_BYTES {
        return Err(HorizonError::Archive(format!(
            "decompressed archive exceeds size limit {MAX_ARCHIVE_BYTES}"
        )));
    }
    let mut files = Vec::new();
    let mut offset = 0usize;
    while offset + 512 <= tar.len() {
        let header = &tar[offset..offset + 512];
        if header.iter().all(|byte| *byte == 0) {
            break;
        }
        let name = header_string(&header[0..100]);
        let prefix = header_string(&header[345..500]);
        let full = if prefix.is_empty() {
            name
        } else {
            format!("{prefix}/{name}")
        };
        let size = parse_octal(&header[124..136])?;
        let kind = header[156];
        offset += 512;
        let end = offset
            .checked_add(size)
            .ok_or_else(|| HorizonError::Archive("tar entry size overflow".to_owned()))?;
        if end > tar.len() {
            return Err(HorizonError::Archive("truncated tar entry".to_owned()));
        }
        let data = tar[offset..end].to_vec();
        offset += size.div_ceil(512) * 512;
        // Only regular files (and directory markers) are written; links,
        // devices, FIFOs and PAX/GNU extensions are rejected outright rather
        // than materialized as misleading plain files.
        match kind {
            b'5' => {}
            b'0' | 0 => {
                if !full.ends_with('/') {
                    files.push((full, data));
                }
            }
            other => {
                return Err(HorizonError::Archive(format!(
                    "unsupported tar entry type {} for {full}",
                    other as char
                )));
            }
        }
    }
    write_files(directory, files)
}

fn header_string(bytes: &[u8]) -> String {
    let end = bytes
        .iter()
        .position(|byte| *byte == 0)
        .unwrap_or(bytes.len());
    String::from_utf8_lossy(&bytes[..end]).into_owned()
}

fn parse_octal(bytes: &[u8]) -> Result<usize, HorizonError> {
    let text = String::from_utf8_lossy(bytes);
    let text = text.trim_matches(['\0', ' ']);
    if text.is_empty() {
        return Ok(0);
    }
    usize::from_str_radix(text, 8)
        .map_err(|e| HorizonError::Archive(format!("bad tar entry size: {e}")))
}

fn write_files(
    directory: &Path,
    entries: Vec<(String, Vec<u8>)>,
) -> Result<Vec<PathBuf>, HorizonError> {
    std::fs::create_dir_all(directory)?;
    let mut written = Vec::new();
    for (name, data) in entries {
        let Some(relative) = safe_relative(&name) else {
            return Err(HorizonError::UnsafeArchivePath(name));
        };
        let target = directory.join(relative);
        if let Some(parent) = target.parent() {
            std::fs::create_dir_all(parent)?;
        }
        std::fs::write(&target, data)?;
        #[cfg(unix)]
        if target
            .file_name()
            .and_then(|n| n.to_str())
            .is_some_and(|n| matches!(n, "horizon-client" | "horizon-prepare"))
        {
            use std::os::unix::fs::PermissionsExt;
            let mut perms = std::fs::metadata(&target)?.permissions();
            perms.set_mode(0o755);
            std::fs::set_permissions(&target, perms)?;
        }
        written.push(target);
    }
    Ok(written)
}

/// Sanitizes a release tag so it is safe to use as a single directory name.
pub fn sanitize_tag(tag: &str) -> String {
    let cleaned: String = tag
        .chars()
        .map(|c| {
            if c.is_ascii_alphanumeric() || matches!(c, '.' | '-' | '_') {
                c
            } else {
                '-'
            }
        })
        .collect();
    // Pure dot names (`.`/`..`) would escape the release store root.
    if cleaned.is_empty() || cleaned.chars().all(|c| c == '.') {
        "latest".to_owned()
    } else {
        cleaned
    }
}

fn user_agent() -> String {
    twilight_downloader::user_agent()
}

#[cfg(test)]
mod tests {
    use super::*;

    fn unique_temp_dir(label: &str) -> PathBuf {
        static NEXT_TEMP: std::sync::atomic::AtomicU64 = std::sync::atomic::AtomicU64::new(0);
        let seq = NEXT_TEMP.fetch_add(1, std::sync::atomic::Ordering::Relaxed);
        let nanos = std::time::SystemTime::now()
            .duration_since(std::time::UNIX_EPOCH)
            .map(|d| d.subsec_nanos())
            .unwrap_or(0);
        std::env::temp_dir().join(format!(
            "twilight-horizon-{label}-{}-{seq}-{nanos}",
            std::process::id()
        ))
    }

    fn release(tag: &str, prerelease: bool, asset: &str) -> Release {
        let assets = vec![ReleaseAsset {
            name: asset.to_owned(),
            url: format!("https://example.invalid/{asset}"),
            size: 1,
            digest: None,
        }];
        let has_platform_asset = find_platform_asset(&assets).is_some();
        Release {
            tag: tag.to_owned(),
            name: tag.to_owned(),
            prerelease,
            released_at: None,
            has_platform_asset,
            html_url: Some(GITLAB_RELEASES_PAGE_URL.to_owned()),
            assets,
        }
    }

    #[test]
    fn malformed_asset_digest_fails_closed() {
        let bytes = b"payload";
        // Well-formed digests verify (prefixed and bare, either case).
        use sha2::Digest as _;
        let good = twilight_downloader::to_hex(&sha2::Sha256::digest(bytes));
        assert!(verify_asset_digest("a.zip", Some(&format!("sha256:{good}")), bytes).is_ok());
        assert!(verify_asset_digest("a.zip", Some(&good), bytes).is_ok());
        assert!(verify_asset_digest("a.zip", Some(&good.to_uppercase()), bytes).is_ok());
        // No digest published: nothing to verify.
        assert!(verify_asset_digest("a.zip", None, bytes).is_ok());
        assert!(verify_asset_digest("a.zip", Some("  "), bytes).is_ok());
        // Mismatched (but well-formed) digest: hard error.
        let wrong = "0".repeat(64);
        assert!(verify_asset_digest("a.zip", Some(&wrong), bytes).is_err());
        // Malformed digests must fail closed, never silently skip.
        for bad in [
            "sha256:xyz",
            "sha256:",
            "md5:0123456789abcdef0123456789abcdef",
            "0123abcd",
            "not-a-digest-at-all",
        ] {
            let err = verify_asset_digest("a.zip", Some(bad), bytes).unwrap_err();
            assert!(
                err.to_string().contains("malformed sha256 digest"),
                "{bad}: {err}"
            );
        }
    }

    #[test]
    fn stable_builds_are_preferred_over_nightlies() {
        let wanted = platform_asset_name().unwrap_or("horizon-windows-x64.zip");
        let releases = vec![
            release("nightly", true, wanted),
            release("stable", false, wanted),
        ];
        assert_eq!(
            preferred_release(&releases).map(|release| release.tag.as_str()),
            Some("stable")
        );
        // A stable release without this platform's archive is skipped.
        let releases = vec![
            release("stable-other", false, "horizon-other.zip"),
            release("nightly", true, wanted),
        ];
        assert_eq!(
            preferred_release(&releases).map(|release| release.tag.as_str()),
            Some("nightly")
        );
    }

    #[test]
    fn launcher_assets_are_never_selected_as_game_builds() {
        let mut both = release(
            "nightly-2026-12-29-abc1234",
            true,
            "horizon-launcher-windows-x64.zip",
        );
        both.assets.push(ReleaseAsset {
            name: "horizon-windows-x64.zip".to_owned(),
            url: "https://example.invalid/horizon-windows-x64.zip".to_owned(),
            size: 1,
            digest: None,
        });
        let asset = release_asset_for(&both, "windows", "x86_64").unwrap();
        assert_eq!(asset.name, "horizon-windows-x64.zip");

        let launcher_only = release(
            "nightly-2026-12-29-abc1234",
            true,
            "horizon-launcher-windows-x64.zip",
        );
        assert!(release_asset_for(&launcher_only, "windows", "x86_64").is_none());

        let launcher_tag = release("launcher@0.2.163", false, "horizon-windows-x64.zip");
        assert!(release_asset_for(&launcher_tag, "windows", "x86_64").is_none());
        assert!(release_asset(&launcher_tag).is_none());

        // Companion SDK releases embed prefixed copies of game archives;
        // they are not this release's own platform build.
        let sdk = release(
            "sdk-fbf1ec3bd1fa6b7749fb4e9c66f58f94a2e6c5b6",
            true,
            "game-b485bfb5b8cc60ed08fb0fea25b73107ba441b1c8bd22e7240d26ca2b8a713ea-horizon-windows-x64.zip",
        );
        assert!(release_asset_for(&sdk, "windows", "x86_64").is_none());
    }

    #[test]
    fn gitlab_releases_parse_links_and_skip_upcoming() {
        let releases = parse_releases(sample_gitlab_releases()).unwrap();
        assert_eq!(releases.len(), 1);
        let release = &releases[0];
        assert_eq!(release.tag, "nightly");
        assert_eq!(release.name, "Horizon 0.1.3");
        assert!(!release.prerelease);
        assert_eq!(release.assets.len(), 1);
        assert_eq!(release.assets[0].name, "horizon-windows-x64.zip");
        assert_eq!(release.assets[0].size, 42);
        assert!(release.assets[0].url.starts_with("https://gitlab.com/"));
    }

    #[test]
    fn github_release_payload_still_parses_for_the_mirror() {
        let raw = r#"[{
          "tag_name": "launcher-v0.1.2",
          "name": "Horizon 0.1.2",
          "prerelease": true,
          "draft": false,
          "assets": [{
            "name": "horizon-linux-x86_64.tar.gz",
            "browser_download_url": "https://example.invalid/horizon.tar.gz",
            "size": 7
          }]
        }]"#;
        let releases = parse_releases(raw).unwrap();
        assert_eq!(releases.len(), 1);
        assert!(releases[0].prerelease);
        assert_eq!(releases[0].assets[0].size, 7);
    }

    #[test]
    fn github_primary_feed_parses_horizon_rust_layout() {
        // Live layout of github.com/horizon-rust/horizon releases (game
        // nightly verified 2026-12: digest-published assets + SHA256SUMS).
        assert_eq!(HORIZON_RELEASE_TAG, "nightly");
        assert_eq!(
            RELEASE_URLS[0],
            "https://api.github.com/repos/horizon-rust/horizon/releases/tags/nightly"
        );
        assert_eq!(
            MIRROR_RELEASES_URL,
            "https://api.github.com/repos/rdbtCVS/horizon/releases/tags/nightly"
        );
        assert_eq!(RELEASE_URLS[0], RELEASES_URL);
        assert_eq!(DIST_BASE, "https://dl.playhorizon.dev/{tag}/{file}");
        // `GET /releases/tags/nightly` returns a single release object.
        let raw = r#"{
          "tag_name": "nightly",
          "name": "Nightly 2026-12-13",
          "prerelease": true,
          "draft": false,
          "assets": [
            {"name": "horizon-windows-x64.zip",
             "browser_download_url": "https://github.com/horizon-rust/horizon/releases/download/nightly/horizon-windows-x64.zip",
             "size": 42,
             "digest": "sha256:479c3b70c2a7f2b83b86489d6686d6ce5a9dad7334ac3349eb383c6d637adfe5"},
            {"name": "SHA256SUMS",
             "browser_download_url": "https://github.com/horizon-rust/horizon/releases/download/nightly/SHA256SUMS",
             "size": 10,
             "digest": "sha256:96bcc79f820b24793a07600f10da9a4f62421845d7800114143b6e02fad196ae"}
          ]
        }"#;
        let releases = parse_releases(raw).unwrap();
        assert_eq!(releases.len(), 1);
        assert!(releases[0].prerelease);
        // `has_platform_asset` is host-dependent: the fixture ships only the
        // Windows x64 archive, so it is true exactly on that platform (Linux
        // and macOS CI hosts must not fail this parse test).
        assert_eq!(
            releases[0].has_platform_asset,
            platform_asset_name() == Some("horizon-windows-x64.zip")
        );
        assert_eq!(releases[0].assets[0].name, "horizon-windows-x64.zip");
        assert_eq!(
            releases[0].assets[0].digest.as_deref(),
            Some("sha256:479c3b70c2a7f2b83b86489d6686d6ce5a9dad7334ac3349eb383c6d637adfe5")
        );
        assert_eq!(
            releases[0].assets[0].provenance(),
            "sha256:479c3b70c2a7f2b83b86489d6686d6ce5a9dad7334ac3349eb383c6d637adfe5"
        );
    }

    #[test]
    fn platform_names_match_the_release_flow() {
        let name = platform_asset_name();
        if cfg!(all(windows, target_arch = "x86_64")) {
            assert_eq!(name, Some("horizon-windows-x64.zip"));
        }
        if cfg!(all(windows, target_arch = "aarch64")) {
            assert_eq!(name, Some("horizon-windows-arm64.zip"));
        }
    }

    #[test]
    fn linux_tar_gz_extracts_with_a_zip_slip_guard() {
        use flate2::{Compression, write::GzEncoder};
        use std::io::Write;

        fn header(name: &str, size: usize) -> [u8; 512] {
            let mut block = [0u8; 512];
            block[..name.len()].copy_from_slice(name.as_bytes());
            let octal = format!("{:011o}\0", size);
            block[124..136].copy_from_slice(octal.as_bytes());
            block[156] = b'0';
            block[257..263].copy_from_slice(b"ustar\0");
            block
        }

        let mut tar = Vec::new();
        tar.extend_from_slice(&header("bin/horizon-client", 3));
        tar.extend_from_slice(b"bin");
        tar.resize(tar.len() + 509, 0);
        tar.extend_from_slice(&header("../escape", 1));
        tar.extend_from_slice(b"x");
        tar.resize(tar.len() + 511, 0);
        tar.extend_from_slice(&[0u8; 1024]);

        let mut encoder = GzEncoder::new(Vec::new(), Compression::default());
        encoder.write_all(&tar).unwrap();
        let archive = encoder.finish().unwrap();
        let dir = unique_temp_dir("targz");
        let _ = std::fs::remove_dir_all(&dir);
        let error = extract_archive(&archive, "horizon-linux-x86_64.tar.gz", &dir).unwrap_err();
        assert!(matches!(error, HorizonError::UnsafeArchivePath(_)));
        assert_eq!(
            std::fs::read(dir.join("bin/horizon-client")).unwrap(),
            b"bin"
        );
        assert!(!dir.join("../escape").exists());
        let _ = std::fs::remove_dir_all(&dir);
    }

    #[test]
    fn tags_never_escape_the_install_root() {
        assert_eq!(sanitize_tag("v2026.10.13"), "v2026.10.13");
        assert_eq!(sanitize_tag("../../etc"), "..-..-etc");
        assert_eq!(sanitize_tag(""), "latest");
    }

    #[test]
    fn zip_extraction_rejects_traversal() {
        // A stored entry named `../escape` must be refused before writing.
        let mut zip = Vec::new();
        let name = b"../escape";
        let data = b"x";
        let crc = crc32(data);
        let offset = 0u32;
        zip.extend_from_slice(&0x0403_4b50u32.to_le_bytes());
        zip.extend_from_slice(&20u16.to_le_bytes());
        zip.extend_from_slice(&[0u8; 8]);
        zip.extend_from_slice(&crc.to_le_bytes());
        zip.extend_from_slice(&1u32.to_le_bytes());
        zip.extend_from_slice(&1u32.to_le_bytes());
        zip.extend_from_slice(&(name.len() as u16).to_le_bytes());
        zip.extend_from_slice(&0u16.to_le_bytes());
        zip.extend_from_slice(name);
        zip.extend_from_slice(data);
        let central_offset = zip.len() as u32;
        zip.extend_from_slice(&0x0201_4b50u32.to_le_bytes());
        zip.extend_from_slice(&20u16.to_le_bytes());
        zip.extend_from_slice(&20u16.to_le_bytes());
        zip.extend_from_slice(&[0u8; 8]);
        zip.extend_from_slice(&crc.to_le_bytes());
        zip.extend_from_slice(&1u32.to_le_bytes());
        zip.extend_from_slice(&1u32.to_le_bytes());
        zip.extend_from_slice(&(name.len() as u16).to_le_bytes());
        zip.extend_from_slice(&[0u8; 12]);
        zip.extend_from_slice(&offset.to_le_bytes());
        zip.extend_from_slice(name);
        let cd_size = zip.len() as u32 - central_offset;
        zip.extend_from_slice(&0x0605_4b50u32.to_le_bytes());
        zip.extend_from_slice(&[0u8; 4]);
        zip.extend_from_slice(&1u16.to_le_bytes());
        zip.extend_from_slice(&1u16.to_le_bytes());
        zip.extend_from_slice(&cd_size.to_le_bytes());
        zip.extend_from_slice(&central_offset.to_le_bytes());
        zip.extend_from_slice(&0u16.to_le_bytes());

        let dir = unique_temp_dir("zip-slip");
        let _ = std::fs::remove_dir_all(&dir);
        let error = extract_archive(&zip, "test.zip", &dir).unwrap_err();
        assert!(matches!(error, HorizonError::UnsafeArchivePath(_)));
        let _ = std::fs::remove_dir_all(&dir);
    }

    fn crc32(data: &[u8]) -> u32 {
        let mut crc = 0xFFFF_FFFFu32;
        for &byte in data {
            crc ^= u32::from(byte);
            for _ in 0..8 {
                crc = if crc & 1 != 0 {
                    0xEDB8_8320 ^ (crc >> 1)
                } else {
                    crc >> 1
                };
            }
        }
        crc ^ 0xFFFF_FFFF
    }

    fn stored_zip(name: &str, data: &[u8]) -> Vec<u8> {
        let name = name.as_bytes();
        let crc = crc32(data);
        let size = data.len() as u32;
        let mut zip = Vec::new();
        zip.extend_from_slice(&0x0403_4b50u32.to_le_bytes());
        zip.extend_from_slice(&20u16.to_le_bytes());
        zip.extend_from_slice(&[0u8; 8]);
        zip.extend_from_slice(&crc.to_le_bytes());
        zip.extend_from_slice(&size.to_le_bytes());
        zip.extend_from_slice(&size.to_le_bytes());
        zip.extend_from_slice(&(name.len() as u16).to_le_bytes());
        zip.extend_from_slice(&0u16.to_le_bytes());
        zip.extend_from_slice(name);
        zip.extend_from_slice(data);
        let central_offset = zip.len() as u32;
        zip.extend_from_slice(&0x0201_4b50u32.to_le_bytes());
        zip.extend_from_slice(&20u16.to_le_bytes());
        zip.extend_from_slice(&20u16.to_le_bytes());
        zip.extend_from_slice(&[0u8; 8]);
        zip.extend_from_slice(&crc.to_le_bytes());
        zip.extend_from_slice(&size.to_le_bytes());
        zip.extend_from_slice(&size.to_le_bytes());
        zip.extend_from_slice(&(name.len() as u16).to_le_bytes());
        zip.extend_from_slice(&[0u8; 12]);
        zip.extend_from_slice(&0u32.to_le_bytes());
        zip.extend_from_slice(name);
        let cd_size = zip.len() as u32 - central_offset;
        zip.extend_from_slice(&0x0605_4b50u32.to_le_bytes());
        zip.extend_from_slice(&[0u8; 4]);
        zip.extend_from_slice(&1u16.to_le_bytes());
        zip.extend_from_slice(&1u16.to_le_bytes());
        zip.extend_from_slice(&cd_size.to_le_bytes());
        zip.extend_from_slice(&central_offset.to_le_bytes());
        zip.extend_from_slice(&0u16.to_le_bytes());
        zip
    }

    async fn spawn_one_shot_http(
        status_line: &str,
        content_type: &str,
        body: Vec<u8>,
    ) -> (
        String,
        tokio::sync::oneshot::Receiver<String>,
        tokio::task::JoinHandle<()>,
    ) {
        use tokio::io::{AsyncReadExt, AsyncWriteExt};
        let listener = tokio::net::TcpListener::bind("127.0.0.1:0").await.unwrap();
        let addr = listener.local_addr().unwrap();
        let (tx, rx) = tokio::sync::oneshot::channel();
        let status_line = status_line.to_owned();
        let content_type = content_type.to_owned();
        let handle = tokio::spawn(async move {
            let (mut stream, _) = listener.accept().await.unwrap();
            let mut req_buf = [0u8; 4096];
            let n = stream.read(&mut req_buf).await.unwrap_or(0);
            let _ = tx.send(String::from_utf8_lossy(&req_buf[..n]).into_owned());
            let head = format!(
                "HTTP/1.1 {status_line}\r\nContent-Type: {content_type}\r\nContent-Length: {}\r\nConnection: close\r\n\r\n",
                body.len()
            );
            let _ = stream.write_all(head.as_bytes()).await;
            let _ = stream.write_all(&body).await;
            let _ = stream.shutdown().await;
        });
        (format!("http://{addr}"), rx, handle)
    }

    #[tokio::test]
    async fn loopback_gitlab_api_parses_metadata_aliases_and_user_agent() {
        let payload = serde_json::json!([
            {
                "name": "Horizon 0.2.0",
                "tag_name": "nightly",
                "released_at": "2026-10-01T12:00:00Z",
                "upcoming_release": false,
                "_links": { "self": "https://gitlab.com/horizon-rust/horizon/-/releases/nightly" },
                "assets": {
                    "links": [
                        {
                            "name": "horizon-windows-x86_64.zip",
                            "direct_asset_url": "https://gitlab.com/horizon-rust/horizon/-/releases/v0.2.0/downloads/horizon-windows-x86_64.zip",
                            "size": 100
                        },
                        {
                            "name": "horizon-linux-x86_64.tar.gz",
                            "direct_asset_url": "https://gitlab.com/horizon-rust/horizon/-/releases/v0.2.0/downloads/horizon-linux-x86_64.tar.gz",
                            "size": 200
                        },
                        {
                            "name": "horizon-linux-arm64.tar.gz",
                            "direct_asset_url": "https://gitlab.com/horizon-rust/horizon/-/releases/v0.2.0/downloads/horizon-linux-arm64.tar.gz",
                            "size": 210
                        },
                        {
                            "name": "horizon-macos-aarch64.zip",
                            "direct_asset_url": "https://gitlab.com/horizon-rust/horizon/-/releases/v0.2.0/downloads/horizon-macos-aarch64.zip",
                            "size": 300
                        }
                    ]
                }
            },
            {
                "name": "Source Only",
                "tag_name": "v0.1.9-src",
                "released_at": "2026-09-01T00:00:00Z",
                "upcoming_release": false,
                "assets": { "links": [] }
            }
        ])
        .to_string();

        let (base, req_rx, handle) =
            spawn_one_shot_http("200 OK", "application/json", payload.into_bytes()).await;
        let feed = format!("{base}/api/v4/projects/horizon-rust%2Fhorizon/releases?per_page=10");
        let client = reqwest::Client::new();
        let releases = fetch_releases_from_urls(&client, &[feed.as_str()])
            .await
            .unwrap();
        let raw_req = req_rx.await.unwrap();
        handle.await.unwrap();

        assert!(raw_req.contains("GET /api/v4/projects/horizon-rust%2Fhorizon/releases"));
        assert!(
            raw_req
                .to_ascii_lowercase()
                .contains("user-agent: twilightmc")
        );
        assert_eq!(releases.len(), 1, "only the nightly tag is kept");
        assert_eq!(releases[0].tag, "nightly");
        assert_eq!(
            releases[0].released_at.as_deref(),
            Some("2026-10-01T12:00:00Z")
        );
        assert_eq!(
            releases[0].html_url.as_deref(),
            Some("https://gitlab.com/horizon-rust/horizon/-/releases/nightly")
        );
        assert!(find_platform_asset_for(&releases[0].assets, "windows", "x86_64").is_some());
        assert!(find_platform_asset_for(&releases[0].assets, "linux", "x86_64").is_some());
        assert!(find_platform_asset_for(&releases[0].assets, "linux", "aarch64").is_some());
        assert!(find_platform_asset_for(&releases[0].assets, "macos", "aarch64").is_some());

        // Non-nightly releases in the same payload are filtered out.
        assert!(!releases.iter().any(|release| release.tag != "nightly"));
    }

    #[tokio::test]
    async fn loopback_falls_back_when_primary_feed_errors() {
        let (bad_base, _rx1, h1) =
            spawn_one_shot_http("500 Internal Server Error", "text/plain", b"oops".to_vec()).await;
        let (ok_base, _rx2, h2) = spawn_one_shot_http(
            "200 OK",
            "application/json",
            sample_gitlab_releases().as_bytes().to_vec(),
        )
        .await;
        let urls = [
            format!("{bad_base}/api/v4/projects/horizon-rust%2Fhorizon/releases"),
            format!("{ok_base}/repos/rdbtCVS/horizon/releases"),
        ];
        let refs: Vec<&str> = urls.iter().map(String::as_str).collect();
        let releases = fetch_releases_from_urls(&reqwest::Client::new(), &refs)
            .await
            .unwrap();
        h1.await.unwrap();
        h2.await.unwrap();
        assert_eq!(releases.len(), 1);
        assert_eq!(releases[0].tag, "nightly");
    }

    #[tokio::test]
    async fn launcher_releases_do_not_shadow_nightly_game_assets() {
        let zip = stored_zip("horizon-client.exe", b"MZ-game-client");
        use sha2::Digest as _;
        let zip_sha = twilight_downloader::to_hex(&sha2::Sha256::digest(&zip));
        let sums = format!("{zip_sha}  horizon-windows-x64.zip\n");
        let sums_sha = twilight_downloader::to_hex(&sha2::Sha256::digest(sums.as_bytes()));

        let (zip_base, _zip_req, h_zip) =
            spawn_one_shot_http("200 OK", "application/zip", zip.clone()).await;
        let (sums_base, _sums_req, h_sums) =
            spawn_one_shot_http("200 OK", "text/plain", sums.clone().into_bytes()).await;
        let payload = serde_json::json!([
            {
                "tag_name": "launcher@0.2.163",
                "name": "Horizon Launcher 0.2.163",
                "prerelease": false,
                "draft": false,
                "assets": [{
                    "name": "horizon-launcher-windows-x64.zip",
                    "browser_download_url": "https://example.invalid/horizon-launcher-windows-x64.zip",
                    "size": 1
                }]
            },
            {
                "tag_name": "nightly",
                "name": "Nightly 2026-12-29",
                "prerelease": true,
                "draft": false,
                "assets": [
                    {
                        "name": "horizon-windows-x64.zip",
                        "browser_download_url": format!("{zip_base}/horizon-windows-x64.zip"),
                        "size": zip.len(),
                        "digest": format!("sha256:{zip_sha}")
                    },
                    {
                        "name": "SHA256SUMS",
                        "browser_download_url": format!("{sums_base}/SHA256SUMS"),
                        "size": sums.len(),
                        "digest": format!("sha256:{sums_sha}")
                    }
                ]
            }
        ])
        .to_string();
        let (feed_base, _feed_req, h_feed) =
            spawn_one_shot_http("200 OK", "application/json", payload.into_bytes()).await;
        let feed = format!("{feed_base}/releases/tags/nightly");
        let client = reqwest::Client::new();
        let releases = fetch_releases_from_urls(&client, &[feed.as_str()])
            .await
            .unwrap();
        h_feed.await.unwrap();

        assert_eq!(
            releases.len(),
            1,
            "launcher@ release must be skipped: {releases:?}"
        );
        assert_eq!(releases[0].tag, "nightly");
        assert!(!releases.iter().any(|release| is_launcher_tag(&release.tag)));
        let selected = preferred_release_for(&releases, "windows", "x86_64").unwrap();
        assert_eq!(selected.tag, "nightly");
        let asset = release_asset_for(selected, "windows", "x86_64").unwrap();
        assert_eq!(asset.name, "horizon-windows-x64.zip");

        let downloaded = download_asset(&client, asset).await.unwrap();
        h_zip.await.unwrap();
        assert_eq!(downloaded, zip);
        assert!(
            verify_release_sha256sums(&client, selected, &asset.name, &downloaded)
                .await
                .unwrap()
        );
        h_sums.await.unwrap();

        let dir = unique_temp_dir("mixed-release");
        let _ = std::fs::remove_dir_all(&dir);
        let files = extract_archive(&downloaded, &asset.name, &dir).unwrap();
        assert!(files.iter().any(|path| {
            path.file_name()
                .is_some_and(|name| name == "horizon-client.exe")
        }));
        let _ = std::fs::remove_dir_all(&dir);
    }

    #[tokio::test]
    async fn published_sha256sums_without_asset_entry_fails_closed() {
        let sums = format!("{}  other.zip\n", "0".repeat(64));
        let (base, _req, h) =
            spawn_one_shot_http("200 OK", "text/plain", sums.clone().into_bytes()).await;
        let release = Release {
            tag: "nightly-2026-12-29-abc1234".to_owned(),
            name: "Nightly 2026-12-29".to_owned(),
            prerelease: true,
            released_at: None,
            has_platform_asset: true,
            html_url: None,
            assets: vec![ReleaseAsset {
                name: "SHA256SUMS".to_owned(),
                url: format!("{base}/SHA256SUMS"),
                size: sums.len() as u64,
                digest: None,
            }],
        };
        let error = verify_release_sha256sums(
            &reqwest::Client::new(),
            &release,
            "horizon-windows-x64.zip",
            b"payload",
        )
        .await
        .unwrap_err();
        h.await.unwrap();
        assert!(
            error
                .to_string()
                .contains("without an entry for horizon-windows-x64.zip"),
            "{error}"
        );

        // With no SHA256SUMS asset at all there is nothing published to verify.
        let mut no_sums = release;
        no_sums.assets.clear();
        assert!(
            !verify_release_sha256sums(
                &reqwest::Client::new(),
                &no_sums,
                "horizon-windows-x64.zip",
                b"payload"
            )
            .await
            .unwrap()
        );
    }

    async fn spawn_chunked_http(body: Vec<u8>) -> (String, tokio::task::JoinHandle<()>) {
        use tokio::io::{AsyncReadExt, AsyncWriteExt};
        let listener = tokio::net::TcpListener::bind("127.0.0.1:0").await.unwrap();
        let addr = listener.local_addr().unwrap();
        let handle = tokio::spawn(async move {
            let (mut stream, _) = listener.accept().await.unwrap();
            let mut req_buf = [0u8; 4096];
            let _ = stream.read(&mut req_buf).await;
            let head = "HTTP/1.1 200 OK\r\nContent-Type: application/octet-stream\r\nTransfer-Encoding: chunked\r\nConnection: close\r\n\r\n";
            let _ = stream.write_all(head.as_bytes()).await;
            for chunk in body.chunks(16) {
                let _ = stream
                    .write_all(format!("{:x}\r\n", chunk.len()).as_bytes())
                    .await;
                let _ = stream.write_all(chunk).await;
                let _ = stream.write_all(b"\r\n").await;
            }
            let _ = stream.write_all(b"0\r\n\r\n").await;
            let _ = stream.shutdown().await;
        });
        (format!("http://{addr}"), handle)
    }

    #[tokio::test]
    async fn download_byte_cap_rejects_oversized_content_length_and_streams() {
        let payload = vec![b'x'; 64];

        // Content-Length/asset size above the cap is rejected before reading.
        let (base, _rx, h) =
            spawn_one_shot_http("200 OK", "application/octet-stream", payload.clone()).await;
        let asset = ReleaseAsset {
            name: "big.zip".to_owned(),
            url: format!("{base}/big.zip"),
            size: payload.len() as u64,
            digest: None,
        };
        let err =
            download_asset_with_progress_capped(&reqwest::Client::new(), &asset, 32, |_, _| {})
                .await
                .unwrap_err();
        h.await.unwrap();
        assert!(
            matches!(err, HorizonError::Release(ref message) if message.contains("exceeds size limit")),
            "{err}"
        );

        // A lengthless/chunked response is still stopped while streaming.
        let (base, h) = spawn_chunked_http(payload).await;
        let asset = ReleaseAsset {
            name: "chunked.zip".to_owned(),
            url: format!("{base}/chunked.zip"),
            size: 0,
            digest: None,
        };
        let err =
            download_asset_with_progress_capped(&reqwest::Client::new(), &asset, 32, |_, _| {})
                .await
                .unwrap_err();
        h.await.unwrap();
        assert!(
            matches!(err, HorizonError::Release(ref message) if message.contains("exceeds size limit")),
            "{err}"
        );
    }

    #[tokio::test]
    async fn streaming_download_reports_byte_progress_and_raw_binary_extracts() {
        let payload = b"horizon-client-binary-bytes".to_vec();
        let (base, _rx, h) =
            spawn_one_shot_http("200 OK", "application/octet-stream", payload.clone()).await;
        let asset = ReleaseAsset {
            name: if cfg!(windows) {
                "horizon-client.exe".to_owned()
            } else {
                "horizon-client".to_owned()
            },
            url: format!(
                "{base}/{}",
                if cfg!(windows) {
                    "horizon-client.exe"
                } else {
                    "horizon-client"
                }
            ),
            size: payload.len() as u64,
            digest: None,
        };
        let mut updates = Vec::new();
        let downloaded =
            download_asset_with_progress(&reqwest::Client::new(), &asset, |done, total| {
                updates.push((done, total));
            })
            .await
            .unwrap();
        h.await.unwrap();
        assert_eq!(downloaded, payload);
        assert!(updates.len() >= 2);
        assert_eq!(
            updates.last().copied(),
            Some((payload.len() as u64, Some(payload.len() as u64)))
        );

        let dir = unique_temp_dir("raw");
        let _ = std::fs::remove_dir_all(&dir);
        let written = extract_archive(&downloaded, &asset.name, &dir).unwrap();
        assert_eq!(written.len(), 1);
        assert_eq!(std::fs::read(&written[0]).unwrap(), payload);
        #[cfg(unix)]
        {
            use std::os::unix::fs::PermissionsExt;
            let mode = std::fs::metadata(&written[0]).unwrap().permissions().mode();
            assert_ne!(mode & 0o111, 0);
        }
        let _ = std::fs::remove_dir_all(&dir);
    }
}
