//! Optional log / crash **pastebin** share.
//!
//! Persisted "Services" settings choose a service type, base URL override and
//! optional API token. `upload_to_pastebin` posts reviewed text; nothing is
//! sent automatically. Secrets are redacted in Dev Mode / debug / crash
//! reports. Blank base URL uses the service default.

use tauri::AppHandle;

const DEFAULT_0X0: &str = "https://0x0.st";
const DEFAULT_PASTE_EE: &str = "https://api.paste.ee/v1/pastes";
const DEFAULT_MCLO_GS: &str = "https://api.mclo.gs/1/log";
const DEFAULT_HASTEBIN: &str = "https://hastebin.com/documents";

/// Resolves the upload URL for the configured pastebin service + optional
/// base-URL override. Blank = service default. `custom` requires a base URL.
pub(crate) fn pastebin_upload_url(
    service_type: &str,
    base_url: Option<&str>,
) -> Result<String, String> {
    let custom = base_url.map(str::trim).filter(|s| !s.is_empty());
    match service_type.trim().to_ascii_lowercase().as_str() {
        "0x0.st" | "" => Ok(custom.unwrap_or(DEFAULT_0X0).to_owned()),
        "paste.ee" => Ok(custom.unwrap_or(DEFAULT_PASTE_EE).to_owned()),
        "mclo.gs" => Ok(custom.unwrap_or(DEFAULT_MCLO_GS).to_owned()),
        "hastebin" => Ok(custom.unwrap_or(DEFAULT_HASTEBIN).to_owned()),
        "custom" => custom
            .map(str::to_owned)
            .ok_or_else(|| "custom pastebin requires a base URL".to_owned()),
        other => Err(format!("unknown pastebin type {other:?}")),
    }
}

/// Uploads `content` to the configured pastebin; returns the paste URL.
#[tauri::command]
pub async fn upload_to_pastebin(app: AppHandle, content: String) -> Result<String, String> {
    let s = crate::accounts::load_settings(
        &crate::accounts::settings_path(&app)
            .await
            .unwrap_or_default(),
    )
    .await;
    let kind = if s.pastebin_type.trim().is_empty() {
        "mclo.gs".to_owned()
    } else {
        s.pastebin_type.clone()
    };
    let url = pastebin_upload_url(&kind, s.pastebin_base_url.as_deref())?;
    let token = s
        .pastebin_api_token
        .clone()
        .map(|t| t.trim().to_owned())
        .filter(|t| !t.is_empty());
    upload_to_pastebin_core(
        &url,
        &kind,
        token.as_deref(),
        &content,
        &twilight_downloader::user_agent(),
    )
    .await
}

/// Hermetic core. `kind` selects the request shape.
pub(crate) async fn upload_to_pastebin_core(
    url: &str,
    kind: &str,
    token: Option<&str>,
    content: &str,
    user_agent: &str,
) -> Result<String, String> {
    // Defense in depth: never upload raw text — scrub tokens/secrets/home
    // paths at the upload boundary, whatever the caller passed in.
    let scrubbed = crate::scrubber::scrub_text(content);
    let content = scrubbed.as_str();
    let client = reqwest::Client::builder()
        .user_agent(user_agent.to_owned())
        .build()
        .unwrap_or_else(|_| reqwest::Client::new());
    let kind = kind.to_ascii_lowercase();
    let mut req = match kind.as_str() {
        "0x0.st" | "" => {
            // 0x0.st: multipart `file`
            let form = reqwest::multipart::Form::new().text("file", content.to_owned());
            client.post(url).multipart(form)
        }
        "mclo.gs" => client.post(url).form(&[("content", content)]),
        "hastebin" => client
            .post(url)
            .body(content.to_owned())
            .header(reqwest::header::CONTENT_TYPE, "text/plain"),
        "paste.ee" => client
            .post(url)
            .json(&serde_json::json!({ "sections": [{ "contents": content }] })),
        // custom: raw body
        _ => client
            .post(url)
            .body(content.to_owned())
            .header(reqwest::header::CONTENT_TYPE, "text/plain"),
    };
    if let Some(token) = token.map(str::trim).filter(|t| !t.is_empty()) {
        // paste.ee uses `X-Auth-Token`; others accept `Authorization`.
        req = if kind == "paste.ee" {
            req.header("X-Auth-Token", token)
        } else {
            req.header(reqwest::header::AUTHORIZATION, token)
        };
    }
    let resp = req.send().await.map_err(|e| e.to_string())?;
    let status = resp.status();
    let body = resp.text().await.map_err(|e| e.to_string())?;
    if !status.is_success() {
        return Err(format!(
            "pastebin upload failed ({status}): {}",
            crate::scrubber::scrub_text(&body)
                .chars()
                .take(200)
                .collect::<String>()
        ));
    }
    // extract a URL from common response shapes
    let trimmed = body.trim();
    if let Ok(json) = serde_json::from_str::<serde_json::Value>(trimmed) {
        for key in ["url", "link", "raw_url", "key"] {
            if let Some(u) = json
                .get(key)
                .and_then(|v| v.as_str())
                .filter(|s| !s.is_empty())
            {
                return Ok(u.to_owned());
            }
        }
        // paste.ee nested
        if let Some(u) = json.pointer("/paste/link").and_then(|v| v.as_str()) {
            return Ok(u.to_owned());
        }
        // mclo.gs returns {"id":..,"url":..}
    }
    Ok(trimmed.to_owned())
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn url_resolution_with_overrides_and_defaults() {
        assert_eq!(pastebin_upload_url("0x0.st", None).unwrap(), DEFAULT_0X0);
        assert_eq!(pastebin_upload_url("", None).unwrap(), DEFAULT_0X0);
        assert_eq!(
            pastebin_upload_url("paste.ee", None).unwrap(),
            DEFAULT_PASTE_EE
        );
        assert_eq!(
            pastebin_upload_url("mclo.gs", None).unwrap(),
            DEFAULT_MCLO_GS
        );
        assert_eq!(
            pastebin_upload_url("hastebin", None).unwrap(),
            DEFAULT_HASTEBIN
        );
        assert_eq!(
            pastebin_upload_url("hastebin", Some("https://hb.example.com/documents")).unwrap(),
            "https://hb.example.com/documents"
        );
        assert!(pastebin_upload_url("custom", None).is_err());
        assert_eq!(
            pastebin_upload_url("custom", Some("https://pb.example.com/upload")).unwrap(),
            "https://pb.example.com/upload"
        );
        assert!(pastebin_upload_url("bogus", None).is_err());
    }

    #[tokio::test]
    async fn hermetic_mclo_gs_upload_returns_url() {
        use std::io::{Read, Write};
        use std::net::TcpListener;
        let listener = TcpListener::bind("127.0.0.1:0").unwrap();
        let base = format!("http://{}", listener.local_addr().unwrap());
        let (tx, rx) = std::sync::mpsc::channel();
        std::thread::spawn(move || {
            let (mut stream, _) = listener.accept().unwrap();
            let mut buf = [0u8; 8192];
            let n = stream.read(&mut buf).unwrap_or(0);
            let req = String::from_utf8_lossy(&buf[..n]).into_owned();
            let _ = tx.send(req);
            let body = r#"{"success":true,"id":"abc","url":"https://mclo.gs/abc"}"#;
            let resp = format!(
                "HTTP/1.1 200 TW\r\nContent-Type: application/json\r\nContent-Length: {}\r\nConnection: close\r\n\r\n{body}",
                body.len()
            );
            let _ = stream.write_all(resp.as_bytes());
        });
        let url = upload_to_pastebin_core(&base, "mclo.gs", None, "hello log", "test-agent")
            .await
            .unwrap();
        assert_eq!(url, "https://mclo.gs/abc");
        let req = rx.recv_timeout(std::time::Duration::from_secs(5)).unwrap();
        assert!(req.contains("POST"), "{req}");
        assert!(req.contains("content=hello"), "{req}");
    }
}
