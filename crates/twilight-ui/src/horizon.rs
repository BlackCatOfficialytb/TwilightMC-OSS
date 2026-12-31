//! IPC for the Settings → Horizon Engine surface: discover local native
//! clients, browse the Horizon `nightly` release (GitHub
//! `horizon-rust/horizon/releases/tags/nightly` primary, GitLab/mirror
//! fallbacks, still filtered to the `nightly` tag) and install it on request.
//! Horizon is never bundled; only a build the player chooses is downloaded and
//! stored.

use serde::Serialize;
use tauri::AppHandle;

use twilight_horizon::{
    GITHUB_RELEASES_PAGE_URL, InstalledRelease, Release, discover_client_binaries,
    download_asset_with_progress, extract_archive, fetch_releases, platform_asset_name,
    preferred_release, probe_launch_api, release_asset, sanitize_tag, verify_release_sha256sums,
};

/// One `horizon-client` found on this machine, with its best-effort probe.
#[derive(Debug, Clone, Serialize)]
pub struct DetectedHorizon {
    pub path: String,
    pub horizon: Option<String>,
    pub minecraft: Option<String>,
    pub launch_api: Option<String>,
}

/// Probes every discovered binary. Failures are reported as empty metadata,
/// because an older build is still usable with the documented flags.
#[tauri::command]
pub async fn detect_horizon() -> Result<Vec<DetectedHorizon>, String> {
    let mut found = Vec::new();
    for path in discover_client_binaries().into_iter().take(4) {
        let mut row = DetectedHorizon {
            path: path.to_string_lossy().into_owned(),
            horizon: None,
            minecraft: None,
            launch_api: None,
        };
        if let Ok(info) = probe_launch_api(&path).await {
            row.horizon = info.horizon;
            row.minecraft = info.minecraft;
            row.launch_api = Some(info.launch_api);
        }
        found.push(row);
    }
    Ok(found)
}

/// Structured release discovery response returned to Settings and the wizard.
#[derive(Debug, Clone, Serialize)]
pub struct HorizonReleasesResponse {
    pub releases: Vec<Release>,
    pub platform: String,
    pub has_compatible_release: bool,
    pub releases_url: String,
}

fn host_platform_label() -> String {
    format!("{}/{}", std::env::consts::OS, std::env::consts::ARCH)
}

fn no_prebuilt_error(tag: Option<&str>, html_url: Option<&str>) -> String {
    let target = html_url.unwrap_or(GITHUB_RELEASES_PAGE_URL);
    match tag {
        Some(tag) => format!(
            "NO_PREBUILT_FOR_PLATFORM: Horizon {tag} has no prebuilt binary for {}. Download or build from source at {target} or choose Browse Local Binary.",
            host_platform_label(),
        ),
        None => format!(
            "NO_PREBUILT_FOR_PLATFORM: No published Horizon release has a prebuilt binary for {}. Download or build from source at {target} or choose Browse Local Binary.",
            host_platform_label(),
        ),
    }
}

/// Published releases with the asset for this platform flagged by its name.
#[tauri::command]
pub async fn list_horizon_releases() -> Result<Vec<Release>, String> {
    let client = twilight_downloader::http_client();
    fetch_releases(&client).await.map_err(|e| e.to_string())
}

/// Published releases plus platform compatibility status and web releases link.
#[tauri::command]
pub async fn fetch_horizon_releases() -> Result<HorizonReleasesResponse, String> {
    let client = twilight_downloader::http_client();
    let releases = fetch_releases(&client).await.map_err(|e| e.to_string())?;
    let has_compatible_release = preferred_release(&releases).is_some();
    Ok(HorizonReleasesResponse {
        releases,
        platform: host_platform_label(),
        has_compatible_release,
        releases_url: GITHUB_RELEASES_PAGE_URL.to_owned(),
    })
}

/// Downloads the `nightly` release's platform archive, unpacks it under the
/// shared root and points Settings at the extracted client. `latest` and
/// `nightly` both select the `nightly` tag.
#[tauri::command]
pub async fn install_horizon_release(
    app: AppHandle,
    tag: String,
) -> Result<InstalledRelease, String> {
    let client = twilight_downloader::http_client();
    let releases = fetch_releases(&client).await.map_err(|e| e.to_string())?;
    let release = if tag.eq_ignore_ascii_case("latest")
        || tag.eq_ignore_ascii_case(twilight_horizon::HORIZON_RELEASE_TAG)
    {
        preferred_release(&releases).ok_or_else(|| no_prebuilt_error(None, None))?
    } else {
        releases
            .iter()
            .find(|release| release.tag.eq_ignore_ascii_case(&tag))
            .ok_or_else(|| format!("Horizon release {tag:?} was not found"))?
    };
    let asset = release_asset(release).ok_or_else(|| {
        let hint_url = release.html_url.as_deref();
        let _ = platform_asset_name();
        no_prebuilt_error(Some(&release.tag), hint_url)
    })?;
    let emitter = crate::downloads::ProgressEmitter::new(
        &app,
        format!("horizon-{}", release.tag),
        asset.name.clone(),
    );
    emitter.set_stage("downloading".to_owned());
    emitter.emit(0, 1, 0, (asset.size > 0).then_some(asset.size), true);
    let bytes = download_asset_with_progress(&client, asset, |downloaded, total| {
        emitter.emit(0, 1, downloaded, total, false);
    })
    .await
    .map_err(|e| e.to_string())?;
    // Second published source: the release's own SHA256SUMS (when present).
    // A published checksum without an entry for this archive fails closed.
    let verified_by_sums = verify_release_sha256sums(&client, release, &asset.name, &bytes)
        .await
        .map_err(|e| e.to_string())?;
    let digest_published = asset
        .digest
        .as_deref()
        .is_some_and(|digest| !digest.trim().is_empty());
    if !digest_published && !verified_by_sums {
        // Neither upstream digest nor SHA256SUMS entry published: surface the
        // unverified provenance in the console/trace instead of silently
        // trusting the archive.
        crate::debug_protocol::trace(&app).record(
            "horizon",
            "install_unverified",
            format!(
                "{} {} installed WITHOUT an upstream digest or SHA256SUMS entry (unverified provenance)",
                release.tag, asset.name
            ),
            None,
        );
    }
    let downloaded_len = bytes.len() as u64;
    emitter.set_stage("extracting".to_owned());
    emitter.emit(0, 1, downloaded_len, Some(downloaded_len), true);
    let root = crate::storage::shared_root(&app)
        .await?
        .join("horizon-releases")
        .join(sanitize_tag(&release.tag));
    let files = tokio::task::spawn_blocking({
        let name = asset.name.clone();
        let root = root.clone();
        move || extract_archive(&bytes, &name, &root)
    })
    .await
    .map_err(|e| e.to_string())?
    .map_err(|e| e.to_string())?;
    emitter.emit_complete(1, 1, downloaded_len, Some(downloaded_len));
    let client_name = if cfg!(windows) {
        "horizon-client.exe"
    } else {
        "horizon-client"
    };
    let binary = files
        .iter()
        .find(|path| path.file_name().is_some_and(|name| name == client_name))
        .ok_or_else(|| format!("{} contains no {client_name}", asset.name))?;
    crate::prefs::set_horizon_prefs(app, Some(binary.to_string_lossy().into_owned())).await?;
    Ok(InstalledRelease {
        tag: release.tag.clone(),
        directory: root,
        provenance: asset.provenance(),
        client: binary.clone(),
        prepare: files
            .iter()
            .find(|path| {
                path.file_name()
                    .is_some_and(|name| name == "horizon-prepare" || name == "horizon-prepare.exe")
            })
            .cloned(),
    })
}
