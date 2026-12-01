use serde::{Deserialize, Serialize};
use thiserror::Error;

pub const ONECLIENT_PROJECT: &str = "oneclient-modpack";
pub const ONECLIENT_MODRINTH_PROJECT_URL: &str = "https://modrinth.com/modpack/oneclient-modpack";
pub const ONECLIENT_MODRINTH_API: &str =
    "https://api.modrinth.com/v2/project/oneclient-modpack/version";
pub const ONECLIENT_189_POLYFROST_URL: &str =
    "https://data-v2.polyfrost.org/oneclient/bundles/generated/oneclient-1.8.9-ornithe-multimc.zip";

/// OneClient's Polyfrost attribution must be shown wherever this layer is used.
pub const ONECLIENT_ATTRIBUTION: &str = "OneClient by Polyfrost";

#[derive(Debug, Error)]
pub enum OneClientError {
    #[error("http request failed: {0}")]
    Http(#[from] reqwest::Error),
    #[error("invalid Modrinth response: {0}")]
    Json(#[from] serde_json::Error),
    #[error("no compatible OneClient version found for {loader} {mc_version}")]
    NotFound { loader: String, mc_version: String },
    #[error("OneClient version {version_id} has no .mrpack file")]
    MissingMrpack { version_id: String },
}

#[derive(Debug, Clone, Copy, PartialEq, Eq, Serialize, Deserialize)]
#[serde(rename_all = "lowercase")]
pub enum OneClientLoader {
    Fabric,
    Ornithe,
}

impl OneClientLoader {
    pub const fn as_str(self) -> &'static str {
        match self {
            Self::Fabric => "fabric",
            Self::Ornithe => "ornithe",
        }
    }

    pub fn from_token(token: &str) -> Option<Self> {
        match token.trim().to_ascii_lowercase().as_str() {
            "fabric" => Some(Self::Fabric),
            "ornithe" | "ornithemc" => Some(Self::Ornithe),
            _ => None,
        }
    }
}

#[derive(Debug, Clone, PartialEq, Eq, Serialize, Deserialize)]
pub struct OneClientVersion {
    pub id: String,
    pub version_number: String,
    pub name: String,
    pub loader: OneClientLoader,
    pub mc_version: String,
    pub package_url: String,
    pub package_format: String,
    pub sha1: Option<String>,
    pub size: u64,
    pub java_major: Option<u8>,
}

#[derive(Debug, Clone, Deserialize)]
struct RawVersion {
    id: String,
    #[serde(default)]
    version_number: String,
    #[serde(default)]
    name: String,
    #[serde(default)]
    loaders: Vec<String>,
    #[serde(default)]
    game_versions: Vec<String>,
    #[serde(default)]
    files: Vec<RawFile>,
}

#[derive(Debug, Clone, Deserialize)]
struct RawFile {
    url: String,
    #[serde(default)]
    filename: String,
    #[serde(default)]
    primary: bool,
    #[serde(default)]
    hashes: RawHashes,
    #[serde(default)]
    size: u64,
}

#[derive(Debug, Clone, Default, Deserialize)]
struct RawHashes {
    sha1: Option<String>,
}

pub fn recommended_java_major(mc_version: &str) -> Option<u8> {
    let mut parts = mc_version.split('.');
    let major = parts.next()?.parse::<u32>().ok()?;
    let minor = parts.next()?.parse::<u32>().ok()?;
    let patch = parts
        .next()
        .and_then(|p| p.parse::<u32>().ok())
        .unwrap_or(0);
    match (major, minor, patch) {
        // Polyfrost's generated 1.8.9 Ornithe bundle declares Java 25 in its
        // `net.minecraft` patch (`compatibleJavaMajors`) and ships the
        // log4j-patch needed to run on it. This is not the vanilla 1.8.9
        // requirement: the bundle would crash on Java 8.
        (1, 8, 9) => Some(25),
        (1, 21, _) => Some(21),
        (26, _, _) => Some(25),
        _ => None,
    }
}

pub fn profile_id(loader: OneClientLoader, mc_version: &str) -> String {
    format!("oneclient-{}-{}", mc_version, loader.as_str())
}

fn supported_pair(loader: OneClientLoader, mc_version: &str) -> bool {
    match loader {
        OneClientLoader::Fabric => true, // any Fabric Minecraft version published
        OneClientLoader::Ornithe => mc_version == "1.8.9",
    }
}

/// Numeric sort key for one dot-separated version: up to three numeric
/// components; non-numeric parts sort as zero.
fn parse_triple(s: &str) -> (u64, u64, u64) {
    let mut key = [0u64; 3];
    let numeric: Vec<u64> = s
        .split('.')
        .filter_map(|part| part.trim().parse::<u64>().ok())
        .collect();
    for (slot, value) in numeric.iter().take(3).enumerate() {
        key[slot] = *value;
    }
    (key[0], key[1], key[2])
}

/// Numeric sort key for (mc_version, version_number): Minecraft versions
/// first, then release numbers — used to order the catalog newest-first and
/// keep the latest release per (loader, mc_version) pair.
fn version_sort(mc_version: &str, version_number: &str) -> ((u64, u64, u64), (u64, u64, u64)) {
    (parse_triple(mc_version), parse_triple(version_number))
}

pub fn parse_versions(raw: &str) -> Result<Vec<OneClientVersion>, OneClientError> {
    let versions: Vec<RawVersion> = serde_json::from_str(raw)?;
    let mut out = Vec::new();
    for version in versions {
        let Some(loader) = version
            .loaders
            .iter()
            .find_map(|l| OneClientLoader::from_token(l))
        else {
            continue;
        };
        let Some(mc_version) = version.game_versions.first().cloned() else {
            continue;
        };
        if !supported_pair(loader, &mc_version) {
            continue;
        }
        let file = version
            .files
            .iter()
            .find(|f| f.primary && f.filename.ends_with(".mrpack"))
            .or_else(|| {
                version
                    .files
                    .iter()
                    .find(|f| f.filename.ends_with(".mrpack"))
            });
        let Some(file) = file else {
            continue;
        };
        let (package_url, package_format) =
            if loader == OneClientLoader::Ornithe && mc_version == "1.8.9" {
                (
                    ONECLIENT_189_POLYFROST_URL.to_owned(),
                    "multimc-zip".to_owned(),
                )
            } else {
                (file.url.clone(), "mrpack".to_owned())
            };
        let sha1 = if package_format == "mrpack" {
            file.hashes.sha1.clone()
        } else {
            None
        };
        let size = if package_format == "mrpack" {
            file.size
        } else {
            0
        };
        out.push(OneClientVersion {
            id: version.id,
            version_number: version.version_number,
            name: version.name,
            loader,
            mc_version: mc_version.clone(),
            package_url,
            package_format,
            sha1,
            size,
            java_major: recommended_java_major(&mc_version),
        });
    }

    // Newest Minecraft version first, then newest release number per pair.
    out.sort_by(|a, b| {
        version_sort(&b.mc_version, &b.version_number)
            .cmp(&version_sort(&a.mc_version, &a.version_number))
    });
    // Keep the latest release per (loader, mc_version) pair.
    out.dedup_by(|prev, cur| prev.loader == cur.loader && prev.mc_version == cur.mc_version);

    Ok(out)
}

/// Modrinth does not publish the Ornithe 1.8.9 bundle, so it is shipped as a
/// first-class static entry resolved directly from Polyfrost's CDN.
pub fn oneclient_189_ornithe_version() -> OneClientVersion {
    OneClientVersion {
        id: "oneclient-1.8.9-ornithe-static".to_owned(),
        version_number: "1.8.9".to_owned(),
        name: "OneClient 1.8.9 Ornithe".to_owned(),
        loader: OneClientLoader::Ornithe,
        mc_version: "1.8.9".to_owned(),
        package_url: ONECLIENT_189_POLYFROST_URL.to_owned(),
        package_format: "multimc-zip".to_owned(),
        sha1: None,
        size: 0,
        java_major: recommended_java_major("1.8.9"),
    }
}

fn merge_static_entry(mut versions: Vec<OneClientVersion>) -> Vec<OneClientVersion> {
    versions.retain(|v| !(v.loader == OneClientLoader::Ornithe && v.mc_version == "1.8.9"));
    versions.push(oneclient_189_ornithe_version());
    versions
}

pub async fn fetch_versions(
    client: &reqwest::Client,
) -> Result<Vec<OneClientVersion>, OneClientError> {
    fetch_versions_with_base(client, ONECLIENT_MODRINTH_API).await
}

pub async fn fetch_versions_with_base(
    client: &reqwest::Client,
    api_base: &str,
) -> Result<Vec<OneClientVersion>, OneClientError> {
    let result = async {
        let raw = client
            .get(api_base)
            .header("User-Agent", "TwilightMC/oneclient-compatible-layer")
            .send()
            .await?
            .error_for_status()?
            .text()
            .await?;
        parse_versions(&raw)
    }
    .await;
    match result {
        Ok(versions) => Ok(merge_static_entry(versions)),
        // Modrinth is optional for the catalog: the static Ornithe entry must
        // remain visible even when the API is unreachable.
        Err(_) => Ok(vec![oneclient_189_ornithe_version()]),
    }
}

pub async fn resolve_latest(
    client: &reqwest::Client,
    loader: OneClientLoader,
    mc_version: &str,
) -> Result<OneClientVersion, OneClientError> {
    // This pair bypasses Modrinth entirely: no network call is made.
    if loader == OneClientLoader::Ornithe && mc_version == "1.8.9" {
        return Ok(oneclient_189_ornithe_version());
    }
    let versions = fetch_versions(client).await?;
    versions
        .into_iter()
        .find(|v| v.loader == loader && v.mc_version == mc_version)
        .ok_or_else(|| OneClientError::NotFound {
            loader: loader.as_str().to_owned(),
            mc_version: mc_version.to_owned(),
        })
}
