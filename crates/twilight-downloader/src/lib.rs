//! Network layer for TwilightMC: failover metadata hosts (Mojang piston-meta,
//! meta.prismlauncher.org, meta.freesmlauncher.org), asset index parsing and
//! parallel SHA-1 verified downloads.

mod asset_index;
mod download;
mod error;
mod manifest;
mod meta;
mod url_policy;

#[cfg(test)]
mod test_server;

pub use asset_index::{AssetIndex, AssetObject};
pub use download::{
    DownloadProgress, DownloadRequest, DownloadedFile, ParallelDownloader,
    fetch_bytes_following_redirects, sha1_of_file, to_hex,
};
pub use error::DownloadError;
pub use manifest::{FetchedVersionManifest, ManifestOrigin, fetch_version_manifest};
pub use meta::{
    FREESM_META_BASE, MOJANG_MANIFEST_V2, MOJANG_RESOURCES_BASE, PRISM_LEGACY_FMLLIBS_BASE,
    PRISM_META_BASE,
};
pub use meta::{
    SourceKind, VanillaMetaVersion, VanillaVersionList, fetch_json_failover, list_vanilla_versions,
    resolve_vanilla_version, vanilla_sources, vanilla_sources_with,
};
pub use url_policy::{
    host_is_domain_or_subdomain, is_loopback_host, safe_redirect_policy, validate_download_url,
};

/// Default RFC-compliant User-Agent used when no override is configured.
///
/// Intentionally omits a parenthesized project URL: the BMCLAPI redirect
/// mirrors serve LiteLoader artifacts behind a WAF that rejects UAs embedding
/// URLs (HTTP 403), which breaks 1.12.2 LiteLoader launches. A plain
/// `Product/Version` token is accepted everywhere we fetch from.
pub const DEFAULT_USER_AGENT: &str = concat!("TwilightMC/", env!("CARGO_PKG_VERSION"));

static USER_AGENT_OVERRIDE: std::sync::RwLock<Option<String>> = std::sync::RwLock::new(None);

/// Sets a process-wide `User-Agent` override; `None`/blank restores the
/// default. Honored by [`http_client`]; callers that build their own
/// `reqwest::Client` should read [`user_agent`].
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

/// Builds a `reqwest::Client` with the effective `User-Agent` and the strict
/// redirect policy (every hop re-validated against the download URL policy).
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

/// Applies the configured `User-Agent` header to a request.
pub fn apply_user_agent(req: reqwest::RequestBuilder) -> reqwest::RequestBuilder {
    req.header(reqwest::header::USER_AGENT, user_agent())
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn default_user_agent_is_a_plain_product_token() {
        let ua = DEFAULT_USER_AGENT;
        assert!(ua.starts_with("TwilightMC/"), "{ua}");
        assert!(
            !ua.contains('(') && !ua.contains("http"),
            "BMCLAPI mirror WAF rejects URL-bearing UAs: {ua}"
        );
    }
}
