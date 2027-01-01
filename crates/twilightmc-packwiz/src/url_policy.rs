//! Self-contained download URL policy and bounded redirect-following fetch.
//!
//! Kept inside `twilightmc-packwiz` so the crate has no unpublished internal
//! path dependencies and can be packaged or published to crates.io on its own.
//!
//! Rules: `https://` only, except explicit loopback hosts over `http://`
//! (the hermetic loopback test servers); userinfo (`user:pass@`) is refused;
//! IP-literal hosts in private / loopback (over https) / link-local / CGNAT /
//! multicast / metadata ranges are refused; well-known internal hostname
//! suffixes (`.local`, `.internal`, ...) are refused. Redirects are followed
//! manually and re-validated at every hop, so a redirect cannot smuggle a
//! download to a private address.

use std::net::{IpAddr, Ipv4Addr, Ipv6Addr};
use std::sync::RwLock;

use futures::StreamExt;

/// Default RFC-compliant User-Agent used when no override is configured.
///
/// Intentionally omits a parenthesized project URL: some download CDNs and
/// WAFs reject User-Agents embedding URLs with HTTP 403. A plain
/// `Product/Version` token is accepted everywhere we fetch from.
pub const DEFAULT_USER_AGENT: &str = concat!("TwilightMC/", env!("CARGO_PKG_VERSION"));

static USER_AGENT_OVERRIDE: RwLock<Option<String>> = RwLock::new(None);

/// Sets a process-wide `User-Agent` override; `None`/blank restores the
/// default.
pub fn set_user_agent_override(user_agent: Option<String>) {
    let cleaned = user_agent
        .map(|ua| ua.trim().to_owned())
        .filter(|ua| !ua.is_empty());
    *USER_AGENT_OVERRIDE
        .write()
        .unwrap_or_else(std::sync::PoisonError::into_inner) = cleaned;
}

/// Effective `User-Agent`: configured override or [`DEFAULT_USER_AGENT`].
pub fn user_agent() -> String {
    USER_AGENT_OVERRIDE
        .read()
        .unwrap_or_else(std::sync::PoisonError::into_inner)
        .clone()
        .unwrap_or_else(|| DEFAULT_USER_AGENT.to_owned())
}

/// True for `localhost`, `127.0.0.0/8` loopback literals and `::1`.
fn is_loopback_host(host: &str) -> bool {
    let host = host.trim_matches(['[', ']']).to_ascii_lowercase();
    if host == "localhost" || host.ends_with(".localhost") {
        return true;
    }
    match host.parse::<IpAddr>() {
        Ok(IpAddr::V4(v4)) => v4.is_loopback(),
        // `::ffff:127.0.0.1` is loopback in IPv4 clothing: `Ipv6Addr`
        // `is_loopback` alone misses the mapped form.
        Ok(IpAddr::V6(v6)) => {
            v6.is_loopback() || v6.to_ipv4_mapped().is_some_and(|v4| v4.is_loopback())
        }
        Err(_) => false,
    }
}

fn ipv4_is_forbidden(v4: &Ipv4Addr) -> bool {
    // 100.64.0.0/10 (CGNAT, incl. the 100.100.100.200 cloud-metadata address)
    // is not covered by `is_private`.
    let cgnat = v4.octets()[0] == 100 && (v4.octets()[1] & 0xC0) == 0x40;
    v4.is_private()
        || v4.is_loopback()
        || v4.is_link_local() // 169.254.0.0/16, incl. 169.254.169.254 metadata
        || v4.is_multicast()
        || v4.is_unspecified()
        || v4.is_broadcast()
        || v4.is_documentation()
        || cgnat
}

fn ipv6_is_forbidden(v6: &Ipv6Addr) -> bool {
    // IPv4-mapped forms (`::ffff:169.254.169.254`) inherit the IPv4 verdict:
    // segment checks alone would wave mapped private/metadata ranges through.
    if let Some(v4) = v6.to_ipv4_mapped() {
        return ipv4_is_forbidden(&v4);
    }
    let seg = v6.segments();
    let link_local = seg[0] & 0xffc0 == 0xfe80; // fe80::/10
    let unique_local = seg[0] & 0xfe00 == 0xfc00; // fc00::/7 (incl. fd00:ec2::254)
    v6.is_loopback() || v6.is_multicast() || v6.is_unspecified() || link_local || unique_local
}

fn host_is_internal(host: &str) -> bool {
    let host = host.to_ascii_lowercase();
    host == "metadata.google.internal"
        || host.ends_with(".local")
        || host.ends_with(".internal")
        || host.ends_with(".lan")
        || host.ends_with(".home")
        || host.ends_with(".corp")
}

/// Validates one download URL against the strict policy. Returns the parsed
/// URL on success.
pub fn validate_download_url(raw: &str) -> Result<reqwest::Url, String> {
    let url = reqwest::Url::parse(raw).map_err(|e| format!("invalid URL {raw:?}: {e}"))?;
    if !url.username().is_empty() || url.password().is_some() {
        return Err(format!("URL must not contain userinfo: {raw:?}"));
    }
    let Some(host) = url.host_str().map(str::to_owned) else {
        return Err(format!("URL has no host: {raw:?}"));
    };
    let loopback = is_loopback_host(&host);
    match url.scheme() {
        "https" => {
            if loopback {
                return Err(format!("loopback host not allowed for downloads: {raw:?}"));
            }
        }
        "http" => {
            // Plain http is tolerated only for explicit loopback hosts (the
            // hermetic test servers); every other http download is refused.
            if !loopback {
                return Err(format!("download URL must use https://: {raw:?}"));
            }
        }
        other => return Err(format!("unsupported URL scheme {other:?}: {raw:?}")),
    }
    if host_is_internal(&host) {
        return Err(format!(
            "internal hostname not allowed for downloads: {raw:?}"
        ));
    }
    if let Ok(ip) = host.trim_matches(['[', ']']).parse::<IpAddr>() {
        // Loopback literals already passed the scheme gate above (http only);
        // every other forbidden range is refused outright.
        let forbidden = match ip {
            IpAddr::V4(v4) => ipv4_is_forbidden(&v4),
            IpAddr::V6(v6) => ipv6_is_forbidden(&v6),
        } && !loopback;
        if forbidden {
            return Err(format!(
                "private/loopback/link-local/metadata IP not allowed for downloads: {raw:?}"
            ));
        }
    }
    Ok(url)
}

/// Redirect policy that re-validates every hop against
/// [`validate_download_url`].
pub fn safe_redirect_policy() -> reqwest::redirect::Policy {
    reqwest::redirect::Policy::custom(|attempt| {
        if attempt.previous().len() >= 10 {
            return attempt.error(std::io::Error::new(
                std::io::ErrorKind::InvalidInput,
                "too many redirects",
            ));
        }
        match validate_download_url(attempt.url().as_str()) {
            Ok(_) => attempt.follow(),
            Err(reason) => attempt.error(std::io::Error::new(
                std::io::ErrorKind::InvalidInput,
                reason,
            )),
        }
    })
}

/// Builds a `reqwest::Client` with the effective `User-Agent` and the strict
/// redirect policy.
pub fn http_client() -> reqwest::Client {
    reqwest::Client::builder()
        .user_agent(user_agent())
        .redirect(safe_redirect_policy())
        .build()
        // Fallback keeps the redirect policy; a bare default client would
        // silently follow redirects without re-validation.
        .unwrap_or_else(|_| {
            reqwest::Client::builder()
                .redirect(safe_redirect_policy())
                .build()
                .unwrap_or_default()
        })
}

/// GETs `url` following redirects manually (bounded, policy-validated at
/// every hop): headers named in `sensitive_headers` (case-insensitive, e.g.
/// CurseForge's `x-api-key`) are stripped as soon as a redirect crosses to a
/// different host, so a secret can never leak to a redirect target. Fails
/// past `max_bytes` instead of buffering an unbounded body.
pub async fn fetch_bytes_following_redirects(
    url: &str,
    headers: &[(String, String)],
    sensitive_headers: &[&str],
    max_bytes: usize,
) -> Result<Vec<u8>, String> {
    let client = reqwest::Client::builder()
        .redirect(reqwest::redirect::Policy::none())
        .user_agent(user_agent())
        .build()
        // Fallback must keep manual redirect handling: the loop below
        // re-validates every hop itself and expects raw 3xx responses.
        .unwrap_or_else(|_| {
            reqwest::Client::builder()
                .redirect(reqwest::redirect::Policy::none())
                .build()
                .unwrap_or_default()
        });
    let mut current = validate_download_url(url)?;
    let original_host = current.host_str().unwrap_or_default().to_owned();
    for _ in 0..=10 {
        let cross_host = current.host_str().unwrap_or_default() != original_host;
        let mut req = client.get(current.clone());
        for (name, value) in headers {
            if cross_host
                && sensitive_headers
                    .iter()
                    .any(|s| s.eq_ignore_ascii_case(name.as_str()))
            {
                continue;
            }
            req = req.header(name.as_str(), value.as_str());
        }
        let resp = req
            .send()
            .await
            .map_err(|e| format!("HTTP request failed for {}: {e}", current.as_str()))?;
        let status = resp.status();
        if status.is_redirection()
            && let Some(location) = resp.headers().get(reqwest::header::LOCATION)
        {
            let location = location.to_str().unwrap_or_default();
            let next = current
                .join(location)
                .map_err(|e| format!("invalid redirect from {}: {e}", current.as_str()))?;
            validate_download_url(next.as_str())?;
            current = next;
            continue;
        }
        if !status.is_success() {
            return Err(format!("HTTP status {status} from {}", current.as_str()));
        }
        let mut bytes = Vec::new();
        let mut stream = resp.bytes_stream();
        while let Some(chunk) = stream.next().await {
            let chunk =
                chunk.map_err(|e| format!("HTTP body error from {}: {e}", current.as_str()))?;
            if bytes.len() + chunk.len() > max_bytes {
                return Err(format!(
                    "download from {} exceeds the {max_bytes} byte limit",
                    current.as_str()
                ));
            }
            bytes.extend_from_slice(&chunk);
        }
        return Ok(bytes);
    }
    Err(format!("too many redirects for {url}"))
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn https_public_urls_pass() {
        assert!(validate_download_url("https://cdn.modrinth.com/data/x.jar").is_ok());
        assert!(validate_download_url("https://edge.forgecdn.net/files/x.jar").is_ok());
        assert!(validate_download_url("https://libraries.minecraft.net/a/b.jar").is_ok());
    }

    #[test]
    fn plain_http_only_passes_for_loopback() {
        assert!(validate_download_url("http://127.0.0.1:1234/a.jar").is_ok());
        assert!(validate_download_url("http://localhost:1234/a.jar").is_ok());
        assert!(validate_download_url("http://[::1]:1234/a.jar").is_ok());
        assert!(validate_download_url("http://cdn.example.com/a.jar").is_err());
        assert!(validate_download_url("https://127.0.0.1/a.jar").is_err());
    }

    #[test]
    fn private_and_metadata_ips_are_rejected() {
        for url in [
            "https://192.168.1.10/a.jar",
            "https://10.0.0.5/a.jar",
            "https://172.16.0.5/a.jar",
            "https://169.254.169.254/latest/meta-data/",
            "https://100.100.100.200/a.jar",
            "https://[fd00:ec2::254]/a.jar",
            "https://[fe80::1]/a.jar",
            "https://0.0.0.0/a.jar",
            "http://192.168.1.10/a.jar",
        ] {
            assert!(validate_download_url(url).is_err(), "{url}");
        }
    }

    #[test]
    fn ipv4_mapped_ipv6_hosts_follow_ipv4_rules() {
        // Mapped loopback behaves exactly like 127.0.0.1.
        assert!(is_loopback_host("[::ffff:127.0.0.1]"));
        assert!(validate_download_url("http://[::ffff:127.0.0.1]:8080/a.jar").is_ok());
        assert!(validate_download_url("https://[::ffff:127.0.0.1]/a.jar").is_err());
        // Mapped private / link-local / metadata ranges are rejected.
        for url in [
            "https://[::ffff:10.0.0.1]/a.jar",
            "https://[::ffff:192.168.1.10]/a.jar",
            "https://[::ffff:169.254.169.254]/latest/meta-data/",
            "http://[::ffff:169.254.169.254]/a.jar",
        ] {
            assert!(validate_download_url(url).is_err(), "{url}");
        }
        // A mapped public address is still a public address.
        assert!(validate_download_url("https://[::ffff:808:808]/a.jar").is_ok());
    }

    #[test]
    fn userinfo_and_internal_hosts_are_rejected() {
        assert!(validate_download_url("https://user:pass@cdn.example.com/a.jar").is_err());
        assert!(validate_download_url("https://metadata.google.internal/a").is_err());
        assert!(validate_download_url("https://printer.local/a.jar").is_err());
        assert!(validate_download_url("ftp://cdn.example.com/a.jar").is_err());
    }

    #[test]
    fn default_user_agent_is_a_plain_product_token() {
        let ua = DEFAULT_USER_AGENT;
        assert!(ua.starts_with("TwilightMC/"), "{ua}");
        assert!(
            !ua.contains('(') && !ua.contains("http"),
            "download WAFs reject URL-bearing UAs: {ua}"
        );
    }
}
