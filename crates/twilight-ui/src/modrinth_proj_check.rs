//! Modrinth project-file verification.
//!
//! Verifies that a local file's SHA-1 still belongs to a live Modrinth
//! version file. The version-file hash API is the only Modrinth lookup used
//! by the security detector: a `200 OK` proves the file is still published
//! by its project, while `404`/`410` and explicit revoked/purged markers mean
//! the file is no longer verifiable on the platform.
//!
//! This module owns every Modrinth HTTP detail. `modgrade.rs` stays limited
//! to the Modgrade v1 feed and `malware_detector.rs` only coordinates the two
//! independent checks.

use std::fmt;

/// Modrinth v2 API base (hash lookup lives under `/version_file`).
const API_BASE: &str = crate::modrinth::API_BASE;

/// Clean result of a Modrinth version-file hash lookup.
#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub enum ModrinthFileCheckResult {
    /// The hash belongs to a live version file.
    Live,
    /// Modrinth explicitly revoked or withheld the version file.
    Revoked,
    /// Modrinth removed, deleted, or purged the version file.
    Purged,
    /// Modrinth has no version file with this hash (`404`/`410`).
    NotFound,
}

/// Why a Modrinth hash lookup could not produce a verdict.
#[derive(Debug, Clone, PartialEq, Eq)]
pub enum ModrinthCheckError {
    /// The supplied SHA-1 is not 40 hexadecimal characters.
    InvalidHash,
    /// The request could not reach Modrinth.
    Unavailable(String),
    /// Modrinth answered with an unexpected HTTP status.
    Http(u16),
    /// Modrinth answered with a body that is not a version-file object.
    InvalidResponse,
}

impl fmt::Display for ModrinthCheckError {
    fn fmt(&self, f: &mut fmt::Formatter<'_>) -> fmt::Result {
        match self {
            Self::InvalidHash => f.write_str("invalid SHA-1 hash"),
            Self::Unavailable(detail) => write!(
                f,
                "Modrinth verification is unavailable; the file remains unverified ({detail})"
            ),
            Self::Http(status) => {
                write!(f, "Modrinth verification is unavailable (HTTP {status})")
            }
            Self::InvalidResponse => {
                f.write_str("Modrinth returned an unreadable verification response")
            }
        }
    }
}

impl std::error::Error for ModrinthCheckError {}

/// Verify `sha1` against Modrinth's version-file hash API.
pub async fn verify_modrinth_file_hash(
    sha1: &str,
) -> Result<ModrinthFileCheckResult, ModrinthCheckError> {
    let client = reqwest::Client::new();
    verify_with_client(&client, API_BASE, sha1).await
}

async fn verify_with_client(
    client: &reqwest::Client,
    api_base: &str,
    sha1: &str,
) -> Result<ModrinthFileCheckResult, ModrinthCheckError> {
    let sha1 = sha1.trim().to_ascii_lowercase();
    if sha1.len() != 40 || !sha1.bytes().all(|b| b.is_ascii_hexdigit()) {
        return Err(ModrinthCheckError::InvalidHash);
    }
    let url = format!(
        "{}/version_file/{}?algorithm=sha1",
        api_base.trim_end_matches('/'),
        sha1
    );
    let response = client
        .get(url)
        .header(reqwest::header::USER_AGENT, crate::modrinth::client_ua())
        .header(reqwest::header::ACCEPT, "application/json")
        .send()
        .await
        .map_err(|err| ModrinthCheckError::Unavailable(err.to_string()))?;
    match response.status() {
        reqwest::StatusCode::OK => {
            let value = response
                .json::<serde_json::Value>()
                .await
                .map_err(|_| ModrinthCheckError::InvalidResponse)?;
            Ok(classify_version_file(&value))
        }
        reqwest::StatusCode::NOT_FOUND | reqwest::StatusCode::GONE => {
            Ok(ModrinthFileCheckResult::NotFound)
        }
        status => Err(ModrinthCheckError::Http(status.as_u16())),
    }
}

fn classify_version_file(value: &serde_json::Value) -> ModrinthFileCheckResult {
    if let Some(status) = value.get("status").and_then(serde_json::Value::as_str)
        && let Some(result) = classify_status(status)
    {
        return result;
    }
    if flag_is_true(value, &["revoked", "withheld"]) {
        return ModrinthFileCheckResult::Revoked;
    }
    if flag_is_true(value, &["purged", "removed", "deleted"]) {
        return ModrinthFileCheckResult::Purged;
    }
    let moderation = value.get("moderation_status");
    let kind = moderation
        .and_then(|m| m.get("kind"))
        .and_then(serde_json::Value::as_str)
        .or_else(|| moderation.and_then(serde_json::Value::as_str));
    if let Some(kind) = kind
        && let Some(result) = classify_status(kind)
    {
        return result;
    }
    ModrinthFileCheckResult::Live
}

fn flag_is_true(value: &serde_json::Value, keys: &[&str]) -> bool {
    keys.iter().any(|key| {
        value
            .get(*key)
            .and_then(serde_json::Value::as_bool)
            .is_some_and(|flag| flag)
    })
}

fn classify_status(status: &str) -> Option<ModrinthFileCheckResult> {
    match status.trim().to_ascii_lowercase().as_str() {
        "revoked" | "withheld" | "takedown" | "rejected" => Some(ModrinthFileCheckResult::Revoked),
        "purged" | "removed" | "deleted" => Some(ModrinthFileCheckResult::Purged),
        _ => None,
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    const CLEAN_SHA1: &str = "da39a3ee5e6b4b0d3255bfef95601890afd80709";

    /// One-shot loopback Modrinth stand-in: answers with `status`/`body` and
    /// returns the raw request it received.
    fn loopback(status: u16, body: &'static str) -> (String, std::thread::JoinHandle<String>) {
        use std::io::{Read, Write};
        use std::net::TcpListener;

        let listener = TcpListener::bind("127.0.0.1:0").unwrap();
        let base = format!("http://{}", listener.local_addr().unwrap());
        let handle = std::thread::spawn(move || {
            let (mut stream, _) = listener.accept().unwrap();
            let mut buf = [0u8; 4096];
            let read = stream.read(&mut buf).unwrap_or(0);
            let request = String::from_utf8_lossy(&buf[..read]).into_owned();
            let response = format!(
                "HTTP/1.1 {status} X\r\nContent-Type: application/json\r\nContent-Length: {}\r\nConnection: close\r\n\r\n{body}",
                body.len()
            );
            let _ = stream.write_all(response.as_bytes());
            request
        });
        (base, handle)
    }

    async fn verify_at(
        base: &str,
        sha1: &str,
    ) -> Result<ModrinthFileCheckResult, ModrinthCheckError> {
        verify_with_client(&reqwest::Client::new(), base, sha1).await
    }

    #[tokio::test]
    async fn live_hash_is_verified_with_the_standard_user_agent() {
        let (base, server) = loopback(
            200,
            r#"{"id":"ver_1","project_id":"proj_1","status":"listed"}"#,
        );
        let result = verify_at(&base, CLEAN_SHA1).await.unwrap();
        assert_eq!(result, ModrinthFileCheckResult::Live);

        let request = server.join().unwrap();
        assert!(request.contains(&format!("/version_file/{CLEAN_SHA1}?algorithm=sha1")));
        assert!(
            request
                .to_ascii_lowercase()
                .contains("user-agent: twilightmc"),
            "unexpected request: {request}"
        );
    }

    #[tokio::test]
    async fn missing_hash_is_purged_from_the_platform() {
        let (base, server) = loopback(404, r#"{"error":"not_found"}"#);
        let result = verify_at(&base, CLEAN_SHA1).await.unwrap();
        assert_eq!(result, ModrinthFileCheckResult::NotFound);
        server.join().unwrap();
    }

    #[tokio::test]
    async fn gone_hash_is_purged_from_the_platform() {
        let (base, server) = loopback(410, r#"{"error":"gone"}"#);
        let result = verify_at(&base, CLEAN_SHA1).await.unwrap();
        assert_eq!(result, ModrinthFileCheckResult::NotFound);
        server.join().unwrap();
    }

    #[test]
    fn revoked_and_purged_markers_are_distinct() {
        assert_eq!(
            classify_version_file(&serde_json::json!({"status": "revoked"})),
            ModrinthFileCheckResult::Revoked
        );
        assert_eq!(
            classify_version_file(&serde_json::json!({"revoked": true})),
            ModrinthFileCheckResult::Revoked
        );
        assert_eq!(
            classify_version_file(&serde_json::json!({"withheld": true})),
            ModrinthFileCheckResult::Revoked
        );
        assert_eq!(
            classify_version_file(&serde_json::json!({"moderation_status": {"kind": "withheld"}})),
            ModrinthFileCheckResult::Revoked
        );
        assert_eq!(
            classify_version_file(&serde_json::json!({"status": "purged"})),
            ModrinthFileCheckResult::Purged
        );
        assert_eq!(
            classify_version_file(&serde_json::json!({"purged": true})),
            ModrinthFileCheckResult::Purged
        );
        assert_eq!(
            classify_version_file(&serde_json::json!({"deleted": true})),
            ModrinthFileCheckResult::Purged
        );
        assert_eq!(
            classify_version_file(&serde_json::json!({"status": "listed"})),
            ModrinthFileCheckResult::Live
        );
    }

    #[tokio::test]
    async fn outage_is_an_error_not_a_purge() {
        let (base, server) = loopback(503, r#"{"error":"unavailable"}"#);
        let result = verify_at(&base, CLEAN_SHA1).await;
        assert_eq!(result, Err(ModrinthCheckError::Http(503)));
        server.join().unwrap();
    }

    #[tokio::test]
    async fn invalid_hash_is_rejected_before_any_request() {
        let result = verify_at("http://127.0.0.1:1", "short").await;
        assert_eq!(result, Err(ModrinthCheckError::InvalidHash));
    }
}
