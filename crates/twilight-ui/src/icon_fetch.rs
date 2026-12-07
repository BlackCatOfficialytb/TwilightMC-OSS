//! Auto-fetch a modpack project icon into instance icon storage, silently
//! falling back to the default. Never fails modpack installation.

use std::path::{Path, PathBuf};
use std::time::{Duration, SystemTime, UNIX_EPOCH};

use tauri::{AppHandle, Manager};

/// Max icon size we accept (2 MiB).
pub const MAX_ICON_BYTES: u64 = 2 * 1024 * 1024;

const ICON_EXTS: &[&str] = &["png", "jpg", "jpeg", "webp", "svg", "ico"];

/// Validates image magic bytes, never trusting an extension or HTML body.
/// Returns the canonical extension for the accepted formats.
pub fn image_kind(bytes: &[u8]) -> Option<&'static str> {
    if bytes.is_empty() || bytes.len() as u64 > MAX_ICON_BYTES {
        return None;
    }
    // PNG
    if bytes.len() >= 8 && bytes.starts_with(&[0x89, b'P', b'N', b'G', 0x0D, 0x0A, 0x1A, 0x0A]) {
        return Some("png");
    }
    // JPEG
    if bytes.len() >= 3 && bytes[0] == 0xFF && bytes[1] == 0xD8 && bytes[2] == 0xFF {
        return Some("jpg");
    }
    // ICO
    if bytes.len() >= 4
        && bytes[0] == 0x00
        && bytes[1] == 0x00
        && bytes[2] == 0x01
        && bytes[3] == 0x00
    {
        return Some("ico");
    }
    // WEBP (RIFF....WEBP)
    if bytes.len() >= 12 && &bytes[0..4] == b"RIFF" && &bytes[8..12] == b"WEBP" {
        return Some("webp");
    }
    // SVG (XML) — only a real `<svg` root, never an HTML document.
    let head = String::from_utf8_lossy(&bytes[..bytes.len().min(512)]).to_ascii_lowercase();
    if head.contains("<svg")
        && !head.contains("<html")
        && !head.contains("<!doctype html")
        && !head.contains("<script")
    {
        return Some("svg");
    }
    None
}

/// Safe base name for an instance id.
fn safe_id(id: &str) -> String {
    let cleaned: String = id
        .chars()
        .map(|c| {
            if c.is_ascii_alphanumeric() || c == '-' || c == '_' {
                c
            } else {
                '_'
            }
        })
        .collect();
    let cleaned = cleaned.trim_matches(['_', '.']).to_owned();
    if cleaned.is_empty() {
        "instance".to_owned()
    } else {
        cleaned
    }
}

/// Saves icon bytes into `<instance_dir>/icon.<ext>` and the shared
/// `<app_data>/icons/<id>.<ext>` store. Returns the local path plus the
/// portable `custom:<file>` key. Best-effort.
pub fn persist_icon_bytes(
    app_data: &Path,
    instance_dir: &Path,
    instance_id: &str,
    bytes: &[u8],
    ext: &str,
) -> Option<(PathBuf, String)> {
    if bytes.len() as u64 > MAX_ICON_BYTES {
        return None;
    }
    let id = safe_id(instance_id);
    let icons_dir = app_data.join("icons");
    std::fs::create_dir_all(instance_dir).ok()?;
    std::fs::create_dir_all(&icons_dir).ok()?;
    // Drop a previous icon in another format so `icon_for` never shows a stale
    // file with higher lookup priority than the one just fetched.
    for old in ICON_EXTS.iter().filter(|old| **old != ext) {
        let _ = std::fs::remove_file(instance_dir.join(format!("icon.{old}")));
        let _ = std::fs::remove_file(icons_dir.join(format!("{id}.{old}")));
    }
    let local = instance_dir.join(format!("icon.{ext}"));
    std::fs::write(&local, bytes).ok()?;
    std::fs::write(icons_dir.join(format!("{id}.{ext}")), bytes).ok()?;
    Some((local, format!("custom:{id}.{ext}")))
}

/// Core: persist validated icon bytes. `None` = nothing saved.
pub fn persist_icon_validated(
    app_data: &Path,
    instance_dir: &Path,
    instance_id: &str,
    bytes: &[u8],
) -> Option<(PathBuf, String)> {
    let ext = image_kind(bytes)?;
    persist_icon_bytes(app_data, instance_dir, instance_id, bytes, ext)
}

/// Register a saved icon key on `InstanceMeta`, writing meta. Best-effort,
/// silent on any failure; `None` = default icon retained.
pub async fn register_instance_icon_key(instance_dir: &Path, key: &str) -> Option<()> {
    let mut meta = crate::instances::read_meta(instance_dir).await?;
    meta.custom_icon = Some(key.to_owned());
    crate::instances::write_meta(instance_dir, &meta).await.ok()
}

/// Find a bundled icon inside an extracted pack dir (`icon.png`, `icon.jpg`,
/// ...), also looking one level down into the flattened `minecraft/` game dir
/// where `.mrpack`/CurseForge overrides land.
pub fn find_bundled_icon(dir: &Path) -> Option<PathBuf> {
    let bases = [
        dir.to_path_buf(),
        dir.join("minecraft"),
        dir.join(".minecraft"),
    ];
    for base in bases {
        for ext in ICON_EXTS {
            for name in [
                format!("icon.{ext}"),
                format!("pack.{ext}"),
                format!("logo.{ext}"),
            ] {
                let path = base.join(&name);
                if path.is_file() {
                    return Some(path);
                }
            }
        }
        // Root-level files whose name mentions an icon/logo.
        let Ok(entries) = std::fs::read_dir(&base) else {
            continue;
        };
        if let Some(found) = entries.flatten().find_map(|entry| {
            let path = entry.path();
            if !path.is_file() {
                return None;
            }
            let name = path.file_name()?.to_str()?.to_ascii_lowercase();
            let is_icon = name.contains("icon") || name.contains("logo");
            let is_image = ICON_EXTS
                .iter()
                .any(|ext| name.ends_with(&format!(".{ext}")));
            (is_icon && is_image).then_some(path)
        }) {
            return Some(found);
        }
    }
    None
}

/// Download an icon through `twilight-downloader`, capped at [`MAX_ICON_BYTES`].
async fn download_icon_bytes(app_data: &Path, url: &str) -> Option<Vec<u8>> {
    if !url.starts_with("https://") && !url.starts_with("http://") {
        return None;
    }
    let tmp_dir = app_data.join("icons").join(".tmp");
    std::fs::create_dir_all(&tmp_dir).ok()?;
    let stamp = SystemTime::now()
        .duration_since(UNIX_EPOCH)
        .ok()
        .map(|d| d.as_nanos())
        .unwrap_or(0);
    let tmp = tmp_dir.join(format!("{}-{stamp}.icon", std::process::id()));
    let client = reqwest::Client::builder()
        .timeout(Duration::from_secs(10))
        .user_agent(twilight_downloader::user_agent())
        .build()
        .ok()?;
    let request = twilight_downloader::DownloadRequest {
        url: url.to_owned(),
        dest: tmp.clone(),
        sha1: None,
    };
    let downloaded = twilight_downloader::ParallelDownloader::new(client, 1)
        .download_all(&[request])
        .await
        .is_ok();
    let bytes = if downloaded {
        tokio::fs::read(&tmp).await.ok()
    } else {
        None
    };
    let _ = tokio::fs::remove_file(&tmp).await;
    bytes.filter(|b| b.len() as u64 <= MAX_ICON_BYTES)
}

/// Core helper taking an explicit app-data dir so tests need no Tauri handle.
/// Tries the project icon URL first, then a bundled local icon. Persists and
/// registers the first accepted image; silent `None` keeps the default icon.
pub(crate) async fn fetch_instance_icon_at(
    app_data: &Path,
    instance_dir: &Path,
    instance_id: &str,
    icon_url: Option<&str>,
    bundled_dir: Option<&Path>,
) -> Option<(PathBuf, String)> {
    if let Some(url) = icon_url.map(str::trim).filter(|url| !url.is_empty())
        && let Some(bytes) = download_icon_bytes(app_data, url).await
        && let Some(saved) = persist_icon_validated(app_data, instance_dir, instance_id, &bytes)
    {
        register_instance_icon_key(instance_dir, &saved.1).await;
        return Some(saved);
    }
    if let Some(dir) = bundled_dir
        && let Some(local) = find_bundled_icon(dir)
        && let Ok(bytes) = std::fs::read(&local)
        && let Some(saved) = persist_icon_validated(app_data, instance_dir, instance_id, &bytes)
    {
        register_instance_icon_key(instance_dir, &saved.1).await;
        return Some(saved);
    }
    None
}

/// High-level Tauri entry point. Never fails the install that called it.
pub async fn fetch_instance_icon(
    app: &AppHandle,
    instance_dir: &Path,
    instance_id: &str,
    icon_url: Option<&str>,
    bundled_dir: Option<&Path>,
) -> Option<(PathBuf, String)> {
    let app_data = app.path().app_data_dir().ok()?;
    fetch_instance_icon_at(&app_data, instance_dir, instance_id, icon_url, bundled_dir).await
}

#[cfg(test)]
mod tests {
    use super::*;

    fn tmpdir(tag: &str) -> PathBuf {
        let dir = std::env::temp_dir().join(format!(
            "twilight-icon-{tag}-{}-{stamp}",
            std::process::id(),
            stamp = SystemTime::now()
                .duration_since(UNIX_EPOCH)
                .map(|d| d.as_nanos())
                .unwrap_or(0)
        ));
        let _ = std::fs::remove_dir_all(&dir);
        std::fs::create_dir_all(&dir).unwrap();
        dir
    }

    // 1x1 transparent PNG header + IHDR chunk.
    const PNG_1X1: &[u8] = &[
        0x89, b'P', b'N', b'G', 0x0D, 0x0A, 0x1A, 0x0A, 0x00, 0x00, 0x00, 0x0D, b'I', b'H', b'D',
        b'R', 0x00, 0x00, 0x00, 0x01, 0x00, 0x00, 0x00, 0x01, 0x08, 0x06, 0x00, 0x00, 0x00, 0x1F,
        0x15, 0xC4, 0x89,
    ];

    fn make_meta(dir: &Path, id: &str) {
        let meta = crate::instances::InstanceMeta {
            version: "1.21.1".to_owned(),
            name: id.to_owned(),
            loader: None,
            loader_version: None,
            last_played: 0,
            total_time_played: 0,
            icon_key: None,
            custom_icon: None,
            jvm_args: Vec::new(),
            compatible_java_majors: None,
        };
        std::fs::write(
            dir.join("instance.json"),
            serde_json::to_vec_pretty(&meta).unwrap(),
        )
        .unwrap();
    }

    #[test]
    fn valid_png_persists() {
        let app_data = tmpdir("appdata");
        let inst = tmpdir("inst");
        let (path, key) =
            persist_icon_validated(&app_data, &inst, "my-pack", PNG_1X1).expect("valid png saved");
        assert!(path.is_file());
        assert!(path.ends_with("icon.png"));
        assert!(app_data.join("icons").join("my-pack.png").is_file());
        assert_eq!(key, "custom:my-pack.png");
    }

    #[test]
    fn new_format_removes_stale_icon() {
        let app_data = tmpdir("appdata-stale");
        let inst = tmpdir("inst-stale");
        persist_icon_validated(&app_data, &inst, "pack", PNG_1X1).unwrap();
        assert!(inst.join("icon.png").is_file());
        let jpeg = [0xFF, 0xD8, 0xFF, 0xE0, 0x00, 0x10];
        persist_icon_validated(&app_data, &inst, "pack", &jpeg).unwrap();
        assert!(!inst.join("icon.png").exists());
        assert!(inst.join("icon.jpg").is_file());
        assert!(!app_data.join("icons").join("pack.png").exists());
    }

    #[test]
    fn html_and_unknown_bytes_are_rejected() {
        let app_data = tmpdir("appdata2");
        let inst = tmpdir("inst2");
        assert!(
            persist_icon_validated(
                &app_data,
                &inst,
                "x",
                b"<!DOCTYPE html><html><head></head></html>"
            )
            .is_none()
        );
        assert!(
            persist_icon_validated(
                &app_data,
                &inst,
                "x",
                b"<html><body>not an image</body></html>"
            )
            .is_none()
        );
        assert!(persist_icon_validated(&app_data, &inst, "x", b"plain text").is_none());
        assert_eq!(image_kind(b"<!DOCTYPE html><html>"), None);
    }

    #[test]
    fn oversize_rejected() {
        let big = vec![0u8; (MAX_ICON_BYTES + 1) as usize];
        assert_eq!(image_kind(&big), None);
    }

    #[tokio::test]
    async fn valid_png_sets_custom_icon_on_meta() {
        let app_data = tmpdir("appdata3");
        let inst = tmpdir("inst3");
        make_meta(&inst, "pack");
        std::fs::write(inst.join("icon.png"), PNG_1X1).unwrap();
        let saved = fetch_instance_icon_at(&app_data, &inst, "pack", None, Some(&inst))
            .await
            .expect("bundled icon saved");
        assert!(saved.1.starts_with("custom:"));
        let meta = crate::instances::read_meta(&inst).await.unwrap();
        assert_eq!(meta.custom_icon.as_deref(), Some(saved.1.as_str()));
        assert_eq!(meta.icon_key, None);
    }

    #[tokio::test]
    async fn missing_icon_keeps_default_silently() {
        let app_data = tmpdir("appdata4");
        let inst = tmpdir("inst4");
        make_meta(&inst, "pack");
        let saved = fetch_instance_icon_at(&app_data, &inst, "pack", None, Some(&inst)).await;
        assert!(saved.is_none());
        let meta = crate::instances::read_meta(&inst).await.unwrap();
        assert_eq!(meta.custom_icon, None);
        assert_eq!(meta.icon_key, None);
    }

    #[tokio::test]
    async fn http_404_keeps_default_silently() {
        let app_data = tmpdir("appdata5");
        let inst = tmpdir("inst5");
        make_meta(&inst, "pack");
        let listener = std::net::TcpListener::bind("127.0.0.1:0").unwrap();
        let addr = listener.local_addr().unwrap();
        let server = std::thread::spawn(move || {
            use std::io::{Read, Write};
            if let Ok((mut stream, _)) = listener.accept() {
                let mut buf = [0u8; 1024];
                let _ = stream.read(&mut buf);
                let _ = stream.write_all(
                    b"HTTP/1.1 404 Not Found\r\nContent-Length: 0\r\nConnection: close\r\n\r\n",
                );
            }
        });
        let url = format!("http://{addr}/missing.png");
        let saved = fetch_instance_icon_at(&app_data, &inst, "pack", Some(&url), None).await;
        server.join().unwrap();
        assert!(saved.is_none());
        let meta = crate::instances::read_meta(&inst).await.unwrap();
        assert_eq!(meta.custom_icon, None);
    }

    #[test]
    fn bundled_icon_found() {
        let dir = tmpdir("pack");
        std::fs::write(dir.join("icon.png"), PNG_1X1).unwrap();
        assert_eq!(
            find_bundled_icon(&dir).unwrap().file_name().unwrap(),
            "icon.png"
        );
    }
}
