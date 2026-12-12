//! Multi-vendor Java JDK/JRE downloader.
//!
//! Supports Adoptium, Mojang, Azul Zulu, BellSoft Liberica, Amazon Corretto,
//! Microsoft Build of OpenJDK, Oracle GraalVM, and OpenLogic OpenJDK.
//! Every download verifies a published checksum before unpacking.

use std::io::Read;
use std::path::{Path, PathBuf};

use serde::{Deserialize, Serialize};
use sha1::Sha1;
use sha2::{Digest, Sha256};

use crate::error::RuntimeError;
use crate::version::{
    JavaInstallation, java_executable_relative, probe_java_installation, release_file_version,
};

pub const MOJANG_JAVA_ALL_URL: &str = "https://launchermeta.mojang.com/v1/products/java-runtime/2ec0cc96c44e5a76b9c8b7c39df7210883d12871/all.json";
pub const AZUL_META_BASE: &str = "https://api.azul.com/metadata/v1/zulu/packages/";
pub const LIBERICA_API_BASE: &str = "https://api.bell-sw.com/v1/liberica/releases";
pub const CORRETTO_INDEX_URL: &str =
    "https://corretto.github.io/corretto-downloads/latest_links/indexmap_with_checksum.json";
pub const CORRETTO_DOWNLOAD_BASE: &str = "https://downloads.corretto.aws";
pub const MICROSOFT_AKA_BASE: &str = "https://aka.ms/download-jdk";
pub const GRAALVM_DOWNLOAD_BASE: &str = "https://download.oracle.com/graalvm";
pub const GRAALVM_RELEASES_API: &str =
    "https://api.github.com/repos/graalvm/graalvm-ce-builds/releases?per_page=100";
pub const OPENLOGIC_BASE: &str = "https://builds.openlogic.com/downloadJDK/openlogic-openjdk";
pub const OPENLOGIC_DOWNLOADS_PAGE: &str = "https://www.openlogic.com/openjdk-downloads";

const USER_AGENT: &str = concat!(
    "TwilightMC/",
    env!("CARGO_PKG_VERSION"),
    " (Java runtime installer)"
);

#[derive(Debug, Clone, Copy, PartialEq, Eq, Serialize, Deserialize)]
#[serde(rename_all = "snake_case")]
pub enum JavaVendor {
    Adoptium,
    Mojang,
    Azul,
    Liberica,
    Corretto,
    Microsoft,
    Graalvm,
    Openlogic,
}

impl JavaVendor {
    pub fn slug(self) -> &'static str {
        match self {
            Self::Adoptium => "adoptium",
            Self::Mojang => "mojang",
            Self::Azul => "azul",
            Self::Liberica => "liberica",
            Self::Corretto => "corretto",
            Self::Microsoft => "microsoft",
            Self::Graalvm => "graalvm",
            Self::Openlogic => "openlogic",
        }
    }

    pub fn display_name(self) -> &'static str {
        match self {
            Self::Adoptium => "Eclipse Temurin",
            Self::Mojang => "Mojang Official",
            Self::Azul => "Azul Zulu",
            Self::Liberica => "BellSoft Liberica",
            Self::Corretto => "Amazon Corretto",
            Self::Microsoft => "Microsoft OpenJDK",
            Self::Graalvm => "Oracle GraalVM",
            Self::Openlogic => "OpenLogic OpenJDK",
        }
    }

    pub fn supported_majors(self) -> &'static [i32] {
        match self {
            Self::Adoptium => &[8, 11, 17, 21, 25],
            Self::Mojang => &[8, 17, 21, 25],
            Self::Azul => &[8, 11, 17, 21, 25],
            Self::Liberica => &[8, 11, 17, 21, 25],
            Self::Corretto => &[8, 11, 17, 21, 25],
            Self::Microsoft => &[11, 17, 21, 25],
            Self::Graalvm => &[17, 21, 25],
            Self::Openlogic => &[8, 11, 17, 21, 25],
        }
    }

    pub fn supports_image_type(self, image_type: JavaImageType) -> bool {
        !matches!((self, image_type), (Self::Mojang, JavaImageType::Jdk))
    }
}

#[derive(Debug, Clone, Copy, PartialEq, Eq, Serialize, Deserialize)]
#[serde(rename_all = "snake_case")]
pub enum JavaImageType {
    Jre,
    Jdk,
}

impl JavaImageType {
    pub fn as_str(self) -> &'static str {
        match self {
            Self::Jre => "jre",
            Self::Jdk => "jdk",
        }
    }
}

#[derive(Debug, Clone, PartialEq, Eq)]
pub enum Checksum {
    Sha256(String),
    Sha1(String),
    /// No published checksum was reachable, so the hash is computed locally
    /// while the archive is downloaded. Only produced in Developer Mode.
    Unverified {
        vendor: &'static str,
        major: i32,
    },
}

impl Checksum {
    pub fn verify(&self, bytes: &[u8]) -> Result<(), RuntimeError> {
        match self {
            Self::Unverified { vendor, major } => {
                let mut hasher = Sha256::new();
                hasher.update(bytes);
                let computed = hex_encode(&hasher.finalize());
                eprintln!(
                    "[WARNING] Checksum URL unavailable for {vendor} Java {major}; computed local SHA-256: {computed}"
                );
                Ok(())
            }
            Self::Sha256(expected) => {
                let mut hasher = Sha256::new();
                hasher.update(bytes);
                let computed = hex_encode(&hasher.finalize());
                if computed == expected.to_ascii_lowercase() {
                    Ok(())
                } else {
                    Err(RuntimeError::Sha256Mismatch {
                        expected: expected.clone(),
                        computed,
                    })
                }
            }
            Self::Sha1(expected) => {
                let mut hasher = Sha1::new();
                hasher.update(bytes);
                let computed = hex_encode(&hasher.finalize());
                if computed == expected.to_ascii_lowercase() {
                    Ok(())
                } else {
                    Err(RuntimeError::Sha1Mismatch {
                        expected: expected.clone(),
                        computed,
                    })
                }
            }
        }
    }
}

/// Controls what happens when a vendor has not published a checksum for the
/// requested major version. Normal installs stay strict; Developer Mode may
/// compute the hash locally and continue.
#[derive(Debug, Clone, Copy, PartialEq, Eq, Default)]
pub enum ChecksumPolicy {
    #[default]
    Require,
    AllowMissing,
}

#[derive(Debug, Clone, PartialEq, Eq)]
pub struct ResolvedJavaAsset {
    pub vendor: JavaVendor,
    pub major: i32,
    pub image_type: JavaImageType,
    pub version_label: String,
    pub download_url: String,
    pub checksum: Checksum,
    pub archive_type: String,
    pub file_name: String,
}

#[derive(Debug, Clone, PartialEq, Eq)]
pub struct ResolvedMojangRuntime {
    pub component: String,
    pub major: i32,
    pub manifest_url: String,
    pub manifest_sha1: Option<String>,
    pub files: Vec<MojangRuntimeFile>,
}

#[derive(Debug, Clone, PartialEq, Eq)]
pub struct MojangRuntimeFile {
    pub path: String,
    pub url: String,
    pub sha1: String,
    pub executable: bool,
    pub raw_size: u64,
}

#[derive(Debug, Clone)]
pub enum ResolvedJavaDownload {
    Archive(ResolvedJavaAsset),
    Mojang(ResolvedMojangRuntime),
}

pub fn hex_encode(bytes: &[u8]) -> String {
    use std::fmt::Write as _;
    let mut out = String::with_capacity(bytes.len() * 2);
    for b in bytes {
        let _ = write!(out, "{b:02x}");
    }
    out
}

pub fn normalize_os() -> &'static str {
    if cfg!(target_os = "windows") {
        "windows"
    } else if cfg!(target_os = "macos") {
        "macos"
    } else {
        "linux"
    }
}

pub fn normalize_arch() -> &'static str {
    match std::env::consts::ARCH {
        "x86_64" => "x64",
        "aarch64" | "arm64" => "aarch64",
        other => other,
    }
}

fn archive_ext() -> &'static str {
    if cfg!(target_os = "windows") {
        "zip"
    } else {
        "tar.gz"
    }
}

fn http_error(url: &str, source: reqwest::Error) -> RuntimeError {
    RuntimeError::Http {
        url: url.to_owned(),
        source: Box::new(source),
    }
}

async fn get_bytes(
    client: &reqwest::Client,
    url: &str,
    accept: &str,
) -> Result<Vec<u8>, RuntimeError> {
    let resp = client
        .get(url)
        .header("User-Agent", USER_AGENT)
        .header("Accept", accept)
        .send()
        .await
        .map_err(|e| http_error(url, e))?;
    if !resp.status().is_success() {
        return Err(RuntimeError::HttpStatus {
            url: url.to_owned(),
            status: resp.status().as_u16(),
        });
    }
    Ok(resp.bytes().await.map_err(|e| http_error(url, e))?.to_vec())
}

async fn get_text(
    client: &reqwest::Client,
    url: &str,
    accept: &str,
) -> Result<String, RuntimeError> {
    let bytes = get_bytes(client, url, accept).await?;
    String::from_utf8(bytes)
        .map_err(|e| RuntimeError::BadMetadata(format!("non-utf8 response from {url}: {e}")))
}

fn is_hex(text: &str, len: usize) -> bool {
    text.len() == len && text.bytes().all(|b| b.is_ascii_hexdigit())
}

pub fn parse_sha256_text(text: &str) -> Option<String> {
    let token = text.split_whitespace().next()?.trim().to_ascii_lowercase();
    is_hex(&token, 64).then_some(token)
}

pub fn parse_sha1_text(text: &str) -> Option<String> {
    let token = text.split_whitespace().next()?.trim().to_ascii_lowercase();
    is_hex(&token, 40).then_some(token)
}

fn mojang_component_for_major(major: i32) -> Option<&'static str> {
    match major {
        8 => Some("jre-legacy"),
        17 => Some("java-runtime-gamma"),
        21 => Some("java-runtime-delta"),
        25 => Some("java-runtime-epsilon"),
        _ => None,
    }
}

fn mojang_os_key() -> &'static str {
    if cfg!(target_os = "windows") {
        "windows-x64"
    } else if cfg!(target_os = "macos") {
        if cfg!(target_arch = "aarch64") {
            "mac-os-arm64"
        } else {
            "mac-os"
        }
    } else {
        if cfg!(target_arch = "aarch64") {
            "linux-arm64"
        } else {
            "linux"
        }
    }
}

pub fn parse_mojang_all_json(
    raw: &serde_json::Value,
    major: i32,
) -> Result<(String, String, Option<String>), RuntimeError> {
    let component = mojang_component_for_major(major).ok_or_else(|| {
        RuntimeError::Unsupported(format!("Mojang runtime does not provide Java {major}"))
    })?;
    let os = mojang_os_key();
    let entries = raw
        .get(os)
        .and_then(|v| v.get(component))
        .and_then(|v| v.as_array())
        .ok_or_else(|| RuntimeError::AssetNotFound {
            major,
            detail: format!("Mojang component {component} missing for {os}"),
        })?;
    let first = entries.first().ok_or_else(|| RuntimeError::AssetNotFound {
        major,
        detail: format!("Mojang component {component} empty for {os}"),
    })?;
    let manifest = first
        .get("manifest")
        .ok_or_else(|| RuntimeError::BadMetadata("Mojang manifest missing".into()))?;
    let url = manifest
        .get("url")
        .and_then(|v| v.as_str())
        .ok_or_else(|| RuntimeError::BadMetadata("Mojang manifest.url missing".into()))?;
    let sha1 = manifest
        .get("sha1")
        .and_then(|v| v.as_str())
        .map(|s| s.to_ascii_lowercase());
    Ok((component.to_owned(), url.to_owned(), sha1))
}

pub fn parse_mojang_runtime_manifest(
    raw: &serde_json::Value,
    component: &str,
    major: i32,
) -> Result<ResolvedMojangRuntime, RuntimeError> {
    let files = raw
        .get("files")
        .and_then(|v| v.as_object())
        .ok_or_else(|| RuntimeError::BadMetadata("Mojang runtime manifest missing files".into()))?;
    let mut out = Vec::new();
    for (path, info) in files {
        if info.get("type").and_then(|v| v.as_str()) != Some("file") {
            continue;
        }
        let downloads = info
            .get("downloads")
            .and_then(|v| v.as_object())
            .ok_or_else(|| {
                RuntimeError::BadMetadata(format!("Mojang file {path} missing downloads"))
            })?;
        let raw_dl = downloads
            .get("raw")
            .and_then(|v| v.as_object())
            .ok_or_else(|| {
                RuntimeError::BadMetadata(format!("Mojang file {path} missing raw download"))
            })?;
        let url = raw_dl
            .get("url")
            .and_then(|v| v.as_str())
            .ok_or_else(|| RuntimeError::BadMetadata(format!("Mojang file {path} missing url")))?;
        let sha1 = raw_dl
            .get("sha1")
            .and_then(|v| v.as_str())
            .ok_or_else(|| RuntimeError::BadMetadata(format!("Mojang file {path} missing sha1")))?;
        let raw_size = raw_dl.get("size").and_then(|v| v.as_u64()).unwrap_or(0);
        let executable = info
            .get("executable")
            .and_then(|v| v.as_bool())
            .unwrap_or(false);
        if !is_hex(&sha1.to_ascii_lowercase(), 40) {
            return Err(RuntimeError::BadMetadata(format!(
                "Mojang file {path} has invalid sha1"
            )));
        }
        out.push(MojangRuntimeFile {
            path: path.clone(),
            url: url.to_owned(),
            sha1: sha1.to_ascii_lowercase(),
            executable,
            raw_size,
        });
    }
    if out.is_empty() {
        return Err(RuntimeError::BadMetadata(
            "Mojang runtime manifest had no files".into(),
        ));
    }
    Ok(ResolvedMojangRuntime {
        component: component.to_owned(),
        major,
        manifest_url: String::new(),
        manifest_sha1: None,
        files: out,
    })
}

fn checksum_from_json(item: &serde_json::Value) -> Option<Checksum> {
    item.as_object().and_then(checksum_from_map)
}

fn checksum_from_map(item: &serde_json::Map<String, serde_json::Value>) -> Option<Checksum> {
    for key in ["sha256_hash", "sha256", "checksum_sha256", "checksum"] {
        if let Some(value) = item.get(key).and_then(|v| v.as_str()) {
            let value = value.to_ascii_lowercase();
            if is_hex(&value, 64) {
                return Some(Checksum::Sha256(value));
            }
        }
    }
    if let Some(value) = item.get("sha1").and_then(|v| v.as_str()) {
        let value = value.to_ascii_lowercase();
        if is_hex(&value, 40) {
            return Some(Checksum::Sha1(value));
        }
    }
    None
}

fn unverified(vendor: JavaVendor, major: i32) -> Checksum {
    Checksum::Unverified {
        vendor: vendor.display_name(),
        major,
    }
}

fn version_label_from_json(item: &serde_json::Value, major: i32) -> String {
    item.get("java_version")
        .and_then(|v| v.as_array())
        .map(|a| {
            a.iter()
                .filter_map(|n| n.as_i64())
                .map(|n| n.to_string())
                .collect::<Vec<_>>()
                .join(".")
        })
        .filter(|s| !s.is_empty())
        .or_else(|| {
            item.get("version")
                .and_then(|v| v.as_str())
                .map(str::to_owned)
        })
        .unwrap_or_else(|| format!("{major}"))
}

pub fn parse_azul_packages(
    raw: &serde_json::Value,
    major: i32,
    image_type: JavaImageType,
) -> Result<ResolvedJavaAsset, RuntimeError> {
    let arr = raw
        .as_array()
        .ok_or_else(|| RuntimeError::BadMetadata("Azul metadata is not an array".into()))?;
    let ext = archive_ext();
    let suffix = format!(".{ext}");
    // Azul's current API no longer echoes `archive_type`/`java_package_type`;
    // infer both from the artifact name/URL instead of dropping every item.
    let mut musl_fallback: Option<(String, String, String, Checksum)> = None;
    for item in arr {
        let name = item.get("name").and_then(|v| v.as_str()).unwrap_or("");
        let download_url = item
            .get("download_url")
            .and_then(|v| v.as_str())
            .unwrap_or("");
        let declared_pkg = item.get("java_package_type").and_then(|v| v.as_str());
        let declared_archive = item.get("archive_type").and_then(|v| v.as_str());
        if download_url.is_empty() {
            continue;
        }
        if let Some(pkg_type) = declared_pkg
            && !pkg_type.eq_ignore_ascii_case(image_type.as_str())
        {
            continue;
        }
        if let Some(archive_type) = declared_archive
            && !archive_type.eq_ignore_ascii_case(ext)
        {
            continue;
        }
        // Current Azul metadata omits these fields; infer them from the name.
        if declared_pkg.is_none()
            && declared_archive.is_none()
            && (!name.ends_with(&suffix) || !name.contains(image_type.as_str()))
        {
            continue;
        }
        let checksum =
            checksum_from_json(item).unwrap_or_else(|| unverified(JavaVendor::Azul, major));
        let asset = ResolvedJavaAsset {
            vendor: JavaVendor::Azul,
            major,
            image_type,
            version_label: version_label_from_json(item, major),
            download_url: download_url.to_owned(),
            checksum,
            archive_type: ext.to_owned(),
            file_name: name.to_owned(),
        };
        // Prefer the glibc build on Linux, but keep a musl build as a fallback.
        if name.contains("musl") {
            musl_fallback = Some((
                asset.download_url,
                asset.file_name,
                asset.version_label,
                asset.checksum,
            ));
            continue;
        }
        return Ok(asset);
    }
    if let Some((download_url, file_name, version_label, checksum)) = musl_fallback {
        return Ok(ResolvedJavaAsset {
            vendor: JavaVendor::Azul,
            major,
            image_type,
            version_label,
            download_url,
            checksum,
            archive_type: ext.to_owned(),
            file_name,
        });
    }
    Err(RuntimeError::AssetNotFound {
        major,
        detail: format!("Azul {image_type:?} {ext} not found"),
    })
}

pub fn parse_liberica_releases(
    raw: &serde_json::Value,
    major: i32,
    image_type: JavaImageType,
) -> Result<ResolvedJavaAsset, RuntimeError> {
    let arr = raw
        .as_array()
        .ok_or_else(|| RuntimeError::BadMetadata("Liberica response is not an array".into()))?;
    let ext = archive_ext();
    let mut fallback: Option<ResolvedJavaAsset> = None;
    for item in arr {
        let bundle = item
            .get("bundleType")
            .and_then(|v| v.as_str())
            .unwrap_or("");
        let pkg = item
            .get("packageType")
            .and_then(|v| v.as_str())
            .unwrap_or("");
        let download_url = item
            .get("downloadUrl")
            .and_then(|v| v.as_str())
            .unwrap_or("");
        let filename = item.get("filename").and_then(|v| v.as_str()).unwrap_or("");
        if !bundle.eq_ignore_ascii_case(image_type.as_str()) {
            continue;
        }
        if !pkg.eq_ignore_ascii_case(if ext == "zip" { "zip" } else { "tar.gz" }) {
            continue;
        }
        if download_url.is_empty() {
            continue;
        }
        // BellSoft no longer publishes sha256 for every release; sha1 is still
        // verified when present, otherwise Developer Mode computes it locally.
        let checksum =
            checksum_from_json(item).unwrap_or_else(|| unverified(JavaVendor::Liberica, major));
        let asset = ResolvedJavaAsset {
            vendor: JavaVendor::Liberica,
            major,
            image_type,
            version_label: version_label_from_json(item, major),
            download_url: download_url.to_owned(),
            checksum,
            archive_type: ext.to_owned(),
            file_name: filename.to_owned(),
        };
        let latest = item
            .get("latestInFeatureVersion")
            .and_then(|v| v.as_bool())
            .unwrap_or(false)
            || item
                .get("latest")
                .and_then(|v| v.as_bool())
                .unwrap_or(false);
        if latest {
            return Ok(asset);
        }
        if fallback.is_none() {
            fallback = Some(asset);
        }
    }
    fallback.ok_or_else(|| RuntimeError::AssetNotFound {
        major,
        detail: format!("Liberica {image_type:?} {ext} not found"),
    })
}

pub fn parse_corretto_index(
    raw: &serde_json::Value,
    major: i32,
) -> Result<ResolvedJavaAsset, RuntimeError> {
    let os = normalize_os();
    let arch = normalize_arch();
    let ext = archive_ext();
    let os_key = os;
    let arch_key = arch;
    let key = format!("{os_key}-{arch_key}-{ext}");
    let major_key = major.to_string();
    // The published index nests assets under os/arch/image/major/ext.
    // Older snapshots used os/arch/major/ext, so accept both layouts.
    let mut entry = None;
    for image in ["jdk", "jre"] {
        if let Some(value) = raw
            .get(os_key)
            .and_then(|v| v.get(arch_key))
            .and_then(|v| v.get(image))
            .and_then(|v| v.get(&major_key))
            .and_then(|v| v.get(ext))
        {
            entry = Some(value);
            break;
        }
    }
    let entry = entry
        .or_else(|| {
            raw.get(os_key)
                .and_then(|v| v.get(arch_key))
                .and_then(|v| v.get(&major_key))
                .and_then(|v| v.get(ext))
        })
        .or_else(|| {
            raw.get(&key)
                .and_then(|v| v.get(&major_key))
                .and_then(|v| v.get(ext))
        });
    let obj = entry
        .and_then(|v| v.as_object())
        .ok_or_else(|| RuntimeError::AssetNotFound {
            major,
            detail: format!("Corretto {os_key}/{arch_key}/{ext} not found in index"),
        })?;
    let resource = obj
        .get("resource")
        .and_then(|v| v.as_str())
        .or_else(|| obj.get("download_url").and_then(|v| v.as_str()))
        .ok_or_else(|| RuntimeError::BadMetadata("Corretto entry missing resource".into()))?;
    let download_url = if resource.starts_with("http://") || resource.starts_with("https://") {
        resource.to_owned()
    } else {
        format!(
            "{}/{}",
            CORRETTO_DOWNLOAD_BASE.trim_end_matches('/'),
            resource.trim_start_matches('/')
        )
    };
    let checksum =
        checksum_from_map(obj).unwrap_or_else(|| unverified(JavaVendor::Corretto, major));
    let file_name = download_url
        .rsplit('/')
        .next()
        .unwrap_or("corretto.tar.gz")
        .to_owned();
    Ok(ResolvedJavaAsset {
        vendor: JavaVendor::Corretto,
        major,
        image_type: JavaImageType::Jdk,
        version_label: format!("{major}"),
        download_url,
        checksum,
        archive_type: ext.to_owned(),
        file_name,
    })
}

pub fn microsoft_download_url_with_base(
    base: &str,
    major: i32,
) -> Result<(String, String), RuntimeError> {
    let os = normalize_os();
    let arch = normalize_arch();
    let ext = archive_ext();
    let os_seg = match os {
        "windows" => "windows",
        "macos" => "macos",
        "linux" => "linux",
        _ => {
            return Err(RuntimeError::Unsupported(format!(
                "Microsoft OpenJDK unsupported OS {os}"
            )));
        }
    };
    let arch_seg = match arch {
        "x64" => "x64",
        "aarch64" => "aarch64",
        _ => {
            return Err(RuntimeError::Unsupported(format!(
                "Microsoft OpenJDK unsupported arch {arch}"
            )));
        }
    };
    let base = format!(
        "{}/microsoft-jdk-{major}-{os_seg}-{arch_seg}.{ext}",
        base.trim_end_matches('/')
    );
    Ok((base.clone(), format!("{base}.sha256sum.txt")))
}

pub fn graalvm_download_url_with_base(
    base: &str,
    major: i32,
) -> Result<(String, String), RuntimeError> {
    let os = normalize_os();
    let arch = normalize_arch();
    let ext = archive_ext();
    let os_seg = match os {
        "windows" => "windows",
        "macos" => "macos",
        "linux" => "linux",
        _ => {
            return Err(RuntimeError::Unsupported(format!(
                "GraalVM unsupported OS {os}"
            )));
        }
    };
    let arch_seg = match arch {
        "x64" => "x64",
        "aarch64" => "aarch64",
        _ => {
            return Err(RuntimeError::Unsupported(format!(
                "GraalVM unsupported arch {arch}"
            )));
        }
    };
    let base = format!(
        "{}/{major}/latest/graalvm-jdk-{major}_{os_seg}-{arch_seg}_bin.{ext}",
        base.trim_end_matches('/')
    );
    Ok((base.clone(), format!("{base}.sha256")))
}

/// Oracle only publishes some GraalVM majors through the stable
/// `download.oracle.com/graalvm/<major>/latest` path. When that alias (or its
/// checksum) is missing, discover the matching GraalVM Community build from
/// the published GitHub release catalogue instead.
pub fn parse_graalvm_github_releases(
    raw: &serde_json::Value,
    major: i32,
    image_type: JavaImageType,
) -> Result<ResolvedJavaAsset, RuntimeError> {
    let releases = raw
        .as_array()
        .ok_or_else(|| RuntimeError::BadMetadata("GraalVM releases are not an array".into()))?;
    let ext = archive_ext();
    let os_seg = normalize_os();
    let arch_seg = normalize_arch();
    let prefix = format!("graalvm-community-{}-{major}", image_type.as_str());
    let suffix = format!("_{os_seg}-{arch_seg}_bin.{ext}");
    for release in releases {
        let Some(assets) = release.get("assets").and_then(|v| v.as_array()) else {
            continue;
        };
        for asset in assets {
            let Some(name) = asset.get("name").and_then(|v| v.as_str()) else {
                continue;
            };
            if !name.starts_with(&prefix) || !name.ends_with(&suffix) {
                continue;
            }
            let Some(download_url) = asset.get("browser_download_url").and_then(|v| v.as_str())
            else {
                continue;
            };
            let checksum = asset
                .get("digest")
                .and_then(|v| v.as_str())
                .and_then(|digest| digest.strip_prefix("sha256:"))
                .filter(|digest| is_hex(&digest.to_ascii_lowercase(), 64))
                .map(|digest| Checksum::Sha256(digest.to_ascii_lowercase()))
                .unwrap_or_else(|| unverified(JavaVendor::Graalvm, major));
            let type_prefix = format!("graalvm-community-{}-", image_type.as_str());
            let version_label = name
                .strip_prefix(&type_prefix)
                .and_then(|rest| rest.split('_').next())
                .map(str::to_owned)
                .unwrap_or_else(|| format!("{major}"));
            return Ok(ResolvedJavaAsset {
                vendor: JavaVendor::Graalvm,
                major,
                image_type,
                version_label,
                download_url: download_url.to_owned(),
                checksum,
                archive_type: ext.to_owned(),
                file_name: name.to_owned(),
            });
        }
    }
    Err(RuntimeError::AssetNotFound {
        major,
        detail: format!(
            "GraalVM Community {image_type:?} {os_seg}-{arch_seg} asset not found in GitHub releases"
        ),
    })
}

pub fn openlogic_download_url_with_base(
    base: &str,
    major: i32,
    image_type: JavaImageType,
) -> Result<String, RuntimeError> {
    let os = normalize_os();
    let arch = normalize_arch();
    let ext = archive_ext();
    let os_seg = match os {
        "windows" => "windows",
        "macos" => "mac",
        "linux" => "linux",
        _ => {
            return Err(RuntimeError::Unsupported(format!(
                "OpenLogic unsupported OS {os}"
            )));
        }
    };
    let arch_seg = match arch {
        "x64" => "x64",
        "aarch64" => "aarch64",
        _ => {
            return Err(RuntimeError::Unsupported(format!(
                "OpenLogic unsupported arch {arch}"
            )));
        }
    };
    let image = image_type.as_str();
    Ok(format!(
        "{}/{major}/latest/openlogic-openjdk-{major}-{image}.{arch_seg}.{os_seg}.{ext}",
        base.trim_end_matches('/')
    ))
}

/// OpenLogic only hosts fully versioned paths (for example
/// `/openlogic-openjdk/17.0.21.1+2/openlogic-openjdk-17.0.21.1+2-linux-x64.tar.gz`),
/// so the download catalogue has to be matched instead of guessing a `latest`
/// alias. The returned URL is copied verbatim from the published page.
pub fn parse_openlogic_downloads_page(
    raw: &str,
    major: i32,
    image_type: JavaImageType,
) -> Result<String, RuntimeError> {
    let ext = archive_ext();
    let os_seg = match normalize_os() {
        "windows" => "windows",
        "macos" => "mac",
        os => os,
    };
    let arch_seg = normalize_arch();
    let file_prefix = match image_type {
        JavaImageType::Jdk => "openlogic-openjdk-",
        JavaImageType::Jre => "openlogic-openjdk-jre-",
    };
    for fragment in raw.split("href=\"").skip(1) {
        let Some(end) = fragment.find('"') else {
            continue;
        };
        let url = fragment[..end].replace("&amp;", "&");
        let Some(file) = url.rsplit('/').next() else {
            continue;
        };
        let Some(artifact) = file.strip_prefix(file_prefix) else {
            continue;
        };
        let mut parts = artifact.rsplitn(3, '-');
        let (Some(arch_ext), Some(os_part), Some(version)) =
            (parts.next(), parts.next(), parts.next())
        else {
            continue;
        };
        if os_part != os_seg
            || !arch_ext.starts_with(&format!("{arch_seg}."))
            || !arch_ext.ends_with(&format!(".{ext}"))
        {
            continue;
        }
        let matches_major = if major == 8 {
            version.starts_with("8u")
        } else {
            version.starts_with(&format!("{major}."))
        };
        if matches_major {
            return Ok(url);
        }
    }
    Err(RuntimeError::AssetNotFound {
        major,
        detail: format!(
            "OpenLogic {} {} archive not listed for {os_seg}-{arch_seg}",
            image_type.as_str(),
            ext
        ),
    })
}

pub async fn resolve_java_download(
    client: &reqwest::Client,
    vendor: JavaVendor,
    major: i32,
    image_type: JavaImageType,
) -> Result<ResolvedJavaDownload, RuntimeError> {
    resolve_java_download_with_policy(client, vendor, major, image_type, ChecksumPolicy::Require)
        .await
}

pub async fn resolve_java_download_with_policy(
    client: &reqwest::Client,
    vendor: JavaVendor,
    major: i32,
    image_type: JavaImageType,
    policy: ChecksumPolicy,
) -> Result<ResolvedJavaDownload, RuntimeError> {
    resolve_java_download_with_bases_and_policy(
        client,
        vendor,
        major,
        image_type,
        JavaDownloadBases::default(),
        policy,
    )
    .await
}

#[derive(Debug, Clone)]
pub struct JavaDownloadBases {
    pub adoptium_api_base: String,
    pub mojang_all_url: String,
    pub azul_meta_base: String,
    pub liberica_api_base: String,
    pub corretto_index_url: String,
    pub microsoft_aka_base: String,
    pub graalvm_download_base: String,
    pub graalvm_releases_api: String,
    pub openlogic_base: String,
    pub openlogic_page_url: String,
}
impl Default for JavaDownloadBases {
    fn default() -> Self {
        Self {
            adoptium_api_base: crate::adoptium::ADOPTIUM_API_BASE.to_owned(),
            mojang_all_url: MOJANG_JAVA_ALL_URL.to_owned(),
            azul_meta_base: AZUL_META_BASE.to_owned(),
            liberica_api_base: LIBERICA_API_BASE.to_owned(),
            corretto_index_url: CORRETTO_INDEX_URL.to_owned(),
            microsoft_aka_base: MICROSOFT_AKA_BASE.to_owned(),
            graalvm_download_base: GRAALVM_DOWNLOAD_BASE.to_owned(),
            graalvm_releases_api: GRAALVM_RELEASES_API.to_owned(),
            openlogic_base: OPENLOGIC_BASE.to_owned(),
            openlogic_page_url: OPENLOGIC_DOWNLOADS_PAGE.to_owned(),
        }
    }
}

pub async fn resolve_java_download_with_bases(
    client: &reqwest::Client,
    vendor: JavaVendor,
    major: i32,
    image_type: JavaImageType,
    bases: JavaDownloadBases,
) -> Result<ResolvedJavaDownload, RuntimeError> {
    resolve_java_download_with_bases_and_policy(
        client,
        vendor,
        major,
        image_type,
        bases,
        ChecksumPolicy::Require,
    )
    .await
}

pub async fn resolve_java_download_with_bases_and_policy(
    client: &reqwest::Client,
    vendor: JavaVendor,
    major: i32,
    image_type: JavaImageType,
    bases: JavaDownloadBases,
    policy: ChecksumPolicy,
) -> Result<ResolvedJavaDownload, RuntimeError> {
    if !vendor.supported_majors().contains(&major) {
        return Err(RuntimeError::Unsupported(format!(
            "{} does not support Java {major}",
            vendor.display_name()
        )));
    }
    if !vendor.supports_image_type(image_type) {
        return Err(RuntimeError::Unsupported(format!(
            "{} does not provide {}",
            vendor.display_name(),
            image_type.as_str().to_uppercase()
        )));
    }
    let resolved = (match vendor {
        JavaVendor::Adoptium => {
            let asset = crate::adoptium::fetch_adoptium_asset_for(
                client,
                &bases.adoptium_api_base,
                major,
                image_type.as_str(),
            )
            .await?;
            let file_name = asset_name_from_url(&asset.url);
            Ok::<ResolvedJavaDownload, RuntimeError>(ResolvedJavaDownload::Archive(
                ResolvedJavaAsset {
                    vendor,
                    major,
                    image_type,
                    version_label: asset.release_name,
                    download_url: asset.url,
                    checksum: Checksum::Sha256(asset.sha256),
                    archive_type: asset.package_type,
                    file_name,
                },
            ))
        }
        JavaVendor::Mojang => {
            let (component, manifest_url, manifest_sha1) = {
                let bytes = get_bytes(client, &bases.mojang_all_url, "application/json").await?;
                let raw: serde_json::Value =
                    serde_json::from_slice(&bytes).map_err(RuntimeError::BadJson)?;
                parse_mojang_all_json(&raw, major)?
            };
            let manifest_bytes = get_bytes(client, &manifest_url, "application/json").await?;
            if let Some(expected) = &manifest_sha1 {
                let mut h = Sha1::new();
                h.update(&manifest_bytes);
                let got = hex_encode(&h.finalize());
                if got != expected.to_ascii_lowercase() {
                    return Err(RuntimeError::Sha1Mismatch {
                        expected: expected.clone(),
                        computed: got,
                    });
                }
            }
            let raw: serde_json::Value =
                serde_json::from_slice(&manifest_bytes).map_err(RuntimeError::BadJson)?;
            let mut rt = parse_mojang_runtime_manifest(&raw, &component, major)?;
            rt.manifest_url = manifest_url;
            rt.manifest_sha1 = manifest_sha1;
            Ok(ResolvedJavaDownload::Mojang(rt))
        }
        JavaVendor::Azul => {
            let os = normalize_os();
            let arch = match normalize_arch() {
                "x64" => "x86",
                "aarch64" => "arm",
                a => a,
            };
            let ext = archive_ext();
            let url = format!(
                "{}?java_version={major}&os={os}&arch={arch}&hw_bitness=64&archive_type={ext}&java_package_type={}&release_status=ga&latest=true&page_size=5",
                bases.azul_meta_base.trim_end_matches('/'),
                image_type.as_str()
            );
            let bytes = get_bytes(client, &url, "application/json").await?;
            let raw: serde_json::Value =
                serde_json::from_slice(&bytes).map_err(RuntimeError::BadJson)?;
            Ok(ResolvedJavaDownload::Archive(parse_azul_packages(
                &raw, major, image_type,
            )?))
        }
        JavaVendor::Liberica => {
            let os = normalize_os();
            let arch = match normalize_arch() {
                "x64" => "x86",
                "aarch64" => "arm",
                a => a,
            };
            let ext = archive_ext();
            let url = format!(
                "{}?version-feature={major}&os={os}&arch={arch}&bitness=64&package-type={ext}&bundle-type={}",
                bases.liberica_api_base.trim_end_matches('/'),
                image_type.as_str()
            );
            let bytes = get_bytes(client, &url, "application/json").await?;
            let raw: serde_json::Value =
                serde_json::from_slice(&bytes).map_err(RuntimeError::BadJson)?;
            Ok(ResolvedJavaDownload::Archive(parse_liberica_releases(
                &raw, major, image_type,
            )?))
        }
        JavaVendor::Corretto => {
            let bytes = get_bytes(client, &bases.corretto_index_url, "application/json").await?;
            let raw: serde_json::Value =
                serde_json::from_slice(&bytes).map_err(RuntimeError::BadJson)?;
            Ok(ResolvedJavaDownload::Archive(parse_corretto_index(
                &raw, major,
            )?))
        }
        JavaVendor::Microsoft => {
            let (dl, sha_url) = microsoft_download_url_with_base(&bases.microsoft_aka_base, major)?;
            let checksum = fetch_first_checksum(client, &[&sha_url, &format!("{dl}.sha256")])
                .await
                .unwrap_or_else(|| unverified(vendor, major));
            Ok(ResolvedJavaDownload::Archive(ResolvedJavaAsset {
                vendor,
                major,
                image_type: JavaImageType::Jdk,
                version_label: format!("{major}"),
                download_url: dl.clone(),
                checksum,
                archive_type: archive_ext().to_owned(),
                file_name: asset_name_from_url(&dl),
            }))
        }
        JavaVendor::Graalvm => {
            let (dl, sha_url) =
                graalvm_download_url_with_base(&bases.graalvm_download_base, major)?;
            if let Some(checksum) =
                fetch_first_checksum(client, &[&sha_url, &format!("{dl}.sha256.txt")]).await
            {
                let file_name = asset_name_from_url(&dl);
                Ok(ResolvedJavaDownload::Archive(ResolvedJavaAsset {
                    vendor,
                    major,
                    image_type: JavaImageType::Jdk,
                    version_label: format!("{major}"),
                    download_url: dl,
                    checksum,
                    archive_type: archive_ext().to_owned(),
                    file_name,
                }))
            } else {
                // Java 17 (and other majors without a stable Oracle alias) is
                // published through the GraalVM Community GitHub releases.
                let bytes =
                    get_bytes(client, &bases.graalvm_releases_api, "application/json").await?;
                let raw: serde_json::Value =
                    serde_json::from_slice(&bytes).map_err(RuntimeError::BadJson)?;
                Ok(ResolvedJavaDownload::Archive(
                    parse_graalvm_github_releases(&raw, major, image_type)?,
                ))
            }
        }
        JavaVendor::Openlogic => {
            let page = get_text(client, &bases.openlogic_page_url, "text/html").await?;
            let dl = parse_openlogic_downloads_page(&page, major, image_type)?;
            let sha = fetch_first_checksum(
                client,
                &[&format!("{dl}.sha256"), &format!("{dl}.sha256.txt")],
            )
            .await
            .unwrap_or_else(|| unverified(vendor, major));
            Ok(ResolvedJavaDownload::Archive(ResolvedJavaAsset {
                vendor,
                major,
                image_type,
                version_label: format!("{major}"),
                download_url: dl.clone(),
                checksum: sha,
                archive_type: archive_ext().to_owned(),
                file_name: asset_name_from_url(&dl),
            }))
        }
    })?;
    enforce_checksum_policy(&resolved, policy)?;
    Ok(resolved)
}

fn enforce_checksum_policy(
    resolved: &ResolvedJavaDownload,
    policy: ChecksumPolicy,
) -> Result<(), RuntimeError> {
    if policy == ChecksumPolicy::AllowMissing {
        return Ok(());
    }
    if let ResolvedJavaDownload::Archive(asset) = resolved
        && let Checksum::Unverified { vendor, major } = &asset.checksum
    {
        return Err(RuntimeError::Unsupported(format!(
            "{vendor} has not published a SHA-256 checksum for Java {major} yet ({}). Enable Developer Mode to install without a published checksum.",
            asset.download_url
        )));
    }
    Ok(())
}

fn asset_name_from_url(url: &str) -> String {
    url.rsplit('/')
        .next()
        .filter(|s| !s.is_empty())
        .unwrap_or("java-archive")
        .to_owned()
}

async fn fetch_optional_sha256(client: &reqwest::Client, url: &str) -> Option<Checksum> {
    let text = get_text(client, url, "text/plain,*/*;q=0.8").await.ok()?;
    parse_sha256_text(&text).map(Checksum::Sha256)
}

async fn fetch_first_checksum(client: &reqwest::Client, urls: &[&str]) -> Option<Checksum> {
    for url in urls {
        if let Some(checksum) = fetch_optional_sha256(client, url).await {
            return Some(checksum);
        }
    }
    None
}

pub async fn download_verified_bytes(
    client: &reqwest::Client,
    url: &str,
    checksum: &Checksum,
    mut on_progress: impl FnMut(u64, Option<u64>),
) -> Result<Vec<u8>, RuntimeError> {
    let mut resp = client
        .get(url)
        .header("User-Agent", USER_AGENT)
        .send()
        .await
        .map_err(|e| http_error(url, e))?;
    if !resp.status().is_success() {
        return Err(RuntimeError::HttpStatus {
            url: url.to_owned(),
            status: resp.status().as_u16(),
        });
    }
    let total = resp.content_length();
    let mut out = Vec::with_capacity(total.unwrap_or(0) as usize);
    let mut downloaded = 0u64;
    on_progress(0, total);
    while let Some(chunk) = resp.chunk().await.map_err(|e| http_error(url, e))? {
        out.extend_from_slice(&chunk);
        downloaded += chunk.len() as u64;
        on_progress(downloaded, total);
    }
    checksum.verify(&out)?;
    Ok(out)
}

fn safe_join(root: &Path, rel: &str) -> Result<PathBuf, RuntimeError> {
    if rel.contains('\0') || rel.starts_with('/') || rel.starts_with('\\') {
        return Err(RuntimeError::UnsafePath {
            path: rel.to_owned(),
        });
    }
    let mut out = root.to_path_buf();
    for comp in Path::new(rel).components() {
        match comp {
            std::path::Component::Normal(c) => out.push(c),
            std::path::Component::CurDir => {}
            std::path::Component::ParentDir
            | std::path::Component::RootDir
            | std::path::Component::Prefix(_) => {
                return Err(RuntimeError::UnsafePath {
                    path: rel.to_owned(),
                });
            }
        }
    }
    let canon_root = root.canonicalize().unwrap_or_else(|_| root.to_path_buf());
    if let Ok(canon_out) = out.canonicalize()
        && !canon_out.starts_with(&canon_root)
    {
        return Err(RuntimeError::UnsafePath {
            path: rel.to_owned(),
        });
    }
    Ok(out)
}

fn extract_zip(bytes: &[u8], dest: &Path) -> Result<(), RuntimeError> {
    std::fs::create_dir_all(dest)?;
    let reader = std::io::Cursor::new(bytes);
    let mut zip = zip::ZipArchive::new(reader)
        .map_err(|e| RuntimeError::BadArchive(format!("zip open failed: {e}")))?;
    for i in 0..zip.len() {
        let mut entry = zip
            .by_index(i)
            .map_err(|e| RuntimeError::BadArchive(format!("zip entry failed: {e}")))?;
        let Some(name) = entry
            .enclosed_name()
            .map(|p| p.to_string_lossy().replace('\\', "/"))
        else {
            continue;
        };
        if name.is_empty() {
            continue;
        }
        let path = safe_join(dest, &name)?;
        if entry.is_dir() {
            std::fs::create_dir_all(&path)?;
            continue;
        }
        if let Some(parent) = path.parent() {
            std::fs::create_dir_all(parent)?;
        }
        let mut buf = Vec::new();
        entry
            .read_to_end(&mut buf)
            .map_err(|e| RuntimeError::BadArchive(format!("zip read failed: {e}")))?;
        std::fs::write(&path, &buf)?;
        #[cfg(unix)]
        if let Some(mode) = entry.unix_mode() {
            use std::os::unix::fs::PermissionsExt;
            std::fs::set_permissions(&path, std::fs::Permissions::from_mode(mode))?;
        }
    }
    Ok(())
}

fn extract_tar_gz(bytes: &[u8], dest: &Path) -> Result<(), RuntimeError> {
    std::fs::create_dir_all(dest)?;
    let gz = flate2::read::GzDecoder::new(std::io::Cursor::new(bytes));
    let mut ar = tar::Archive::new(gz);
    for entry in ar
        .entries()
        .map_err(|e| RuntimeError::BadArchive(format!("tar entries failed: {e}")))?
    {
        let mut entry =
            entry.map_err(|e| RuntimeError::BadArchive(format!("tar entry failed: {e}")))?;
        let path_rel = entry
            .path()
            .map_err(|e| RuntimeError::BadArchive(format!("tar path failed: {e}")))?
            .to_string_lossy()
            .replace('\\', "/");
        let path = safe_join(dest, &path_rel)?;
        let kind = entry.header().entry_type();
        if kind.is_dir() {
            std::fs::create_dir_all(&path)?;
            continue;
        }
        if kind.is_symlink()
            || kind.is_hard_link()
            || kind.is_pax_global_extensions()
            || kind.is_pax_local_extensions()
            || kind.is_gnu_longname()
            || kind.is_gnu_longlink()
        {
            // skip metadata/symlink entries for safety
            continue;
        }
        if !kind.is_file() {
            continue;
        }
        if let Some(parent) = path.parent() {
            std::fs::create_dir_all(parent)?;
        }
        let mut buf = Vec::new();
        entry
            .read_to_end(&mut buf)
            .map_err(|e| RuntimeError::BadArchive(format!("tar read failed: {e}")))?;
        std::fs::write(&path, &buf)?;
        #[cfg(unix)]
        if let Ok(mode) = entry.header().mode() {
            use std::os::unix::fs::PermissionsExt;
            std::fs::set_permissions(&path, std::fs::Permissions::from_mode(mode))?;
        }
    }
    Ok(())
}

pub fn extract_archive(bytes: &[u8], archive_type: &str, dest: &Path) -> Result<(), RuntimeError> {
    match archive_type {
        "zip" => extract_zip(bytes, dest),
        "tar.gz" | "tgz" => extract_tar_gz(bytes, dest),
        other => Err(RuntimeError::BadArchive(format!(
            "unsupported archive type: {other}"
        ))),
    }
}

fn find_java_bin(root: &Path) -> Option<PathBuf> {
    let rel = java_executable_relative();
    let direct = root.join(rel);
    if direct.is_file() {
        return Some(direct);
    }
    // macOS layout: Contents/Home/bin/java
    let mac = root.join("Contents/Home").join(rel);
    if mac.is_file() {
        return Some(mac);
    }
    // One-level wrapped dir common in archives
    let entries = std::fs::read_dir(root).ok()?;
    for e in entries.flatten() {
        let p = e.path();
        if !p.is_dir() {
            continue;
        }
        let c1 = p.join(rel);
        if c1.is_file() {
            return Some(c1);
        }
        let c2 = p.join("Contents/Home").join(rel);
        if c2.is_file() {
            return Some(c2);
        }
        // two levels deep
        if let Ok(sub) = std::fs::read_dir(&p) {
            for s in sub.flatten() {
                let sp = s.path();
                if !sp.is_dir() {
                    continue;
                }
                let c3 = sp.join(rel);
                if c3.is_file() {
                    return Some(c3);
                }
                let c4 = sp.join("Contents/Home").join(rel);
                if c4.is_file() {
                    return Some(c4);
                }
            }
        }
    }
    None
}

fn install_dest(root: &Path, vendor: JavaVendor, major: i32, image_type: JavaImageType) -> PathBuf {
    root.join(format!(
        "{}-{}-{}",
        vendor.slug(),
        major,
        image_type.as_str()
    ))
}

pub async fn install_resolved_java_runtime_with_progress<F>(
    client: &reqwest::Client,
    root: &Path,
    resolved: ResolvedJavaDownload,
    mut on_progress: F,
) -> Result<JavaInstallation, RuntimeError>
where
    F: FnMut(u64, Option<u64>, &str),
{
    std::fs::create_dir_all(root)?;
    let (vendor, major, image_type) = match &resolved {
        ResolvedJavaDownload::Archive(a) => (a.vendor, a.major, a.image_type),
        ResolvedJavaDownload::Mojang(r) => (JavaVendor::Mojang, r.major, JavaImageType::Jre),
    };
    let dest = install_dest(root, vendor, major, image_type);
    if dest.exists() {
        let _ = std::fs::remove_dir_all(&dest);
    }
    std::fs::create_dir_all(&dest)?;

    match resolved {
        ResolvedJavaDownload::Archive(asset) => {
            on_progress(0, None, "downloading");
            let bytes =
                download_verified_bytes(client, &asset.download_url, &asset.checksum, |d, t| {
                    on_progress(d, t, "downloading")
                })
                .await?;
            on_progress(1, Some(1), "extracting");
            let extract_root = dest.join("_extract");
            if extract_root.exists() {
                let _ = std::fs::remove_dir_all(&extract_root);
            }
            extract_archive(&bytes, &asset.archive_type, &extract_root)?;
            flatten_extract(&extract_root, &dest)?;
            let _ = std::fs::remove_dir_all(&extract_root);
            on_progress(1, Some(1), "verifying");
            let java = find_java_bin(&dest).ok_or_else(|| RuntimeError::MissingExecutable {
                path: dest.join(java_executable_relative()),
            })?;
            let installation = probe_java_installation(&java)
                .await
                .or_else(|_| probe_fallback(&dest, &java))?;
            on_progress(1, Some(1), "done");
            Ok(installation)
        }
        ResolvedJavaDownload::Mojang(rt) => {
            on_progress(0, Some(rt.files.len() as u64), "downloading");
            let mut done = 0u64;
            let total_files = rt.files.len() as u64;
            for file in &rt.files {
                let target = safe_join(&dest, &file.path)?;
                if let Some(parent) = target.parent() {
                    std::fs::create_dir_all(parent)?;
                }
                let bytes = download_verified_bytes(
                    client,
                    &file.url,
                    &Checksum::Sha1(file.sha1.clone()),
                    |_d, _t| {},
                )
                .await?;
                std::fs::write(&target, &bytes)?;
                #[cfg(unix)]
                if file.executable {
                    use std::os::unix::fs::PermissionsExt;
                    let _ =
                        std::fs::set_permissions(&target, std::fs::Permissions::from_mode(0o755));
                }
                done += 1;
                on_progress(done, Some(total_files), "downloading");
            }
            on_progress(1, Some(1), "verifying");
            let java = find_java_bin(&dest).ok_or_else(|| RuntimeError::MissingExecutable {
                path: dest.join(java_executable_relative()),
            })?;
            let installation = probe_java_installation(&java)
                .await
                .or_else(|_| probe_fallback(&dest, &java))?;
            on_progress(1, Some(1), "done");
            Ok(installation)
        }
    }
}

pub async fn install_java_runtime_with_progress<F>(
    client: &reqwest::Client,
    root: &Path,
    vendor: JavaVendor,
    major: i32,
    image_type: JavaImageType,
    on_progress: F,
) -> Result<JavaInstallation, RuntimeError>
where
    F: FnMut(u64, Option<u64>, &str),
{
    install_java_runtime_with_progress_and_policy(
        client,
        root,
        vendor,
        major,
        image_type,
        ChecksumPolicy::Require,
        on_progress,
    )
    .await
}

pub async fn install_java_runtime_with_progress_and_policy<F>(
    client: &reqwest::Client,
    root: &Path,
    vendor: JavaVendor,
    major: i32,
    image_type: JavaImageType,
    policy: ChecksumPolicy,
    on_progress: F,
) -> Result<JavaInstallation, RuntimeError>
where
    F: FnMut(u64, Option<u64>, &str),
{
    let resolved =
        resolve_java_download_with_policy(client, vendor, major, image_type, policy).await?;
    install_resolved_java_runtime_with_progress(client, root, resolved, on_progress).await
}

fn probe_fallback(dest: &Path, java: &Path) -> Result<JavaInstallation, RuntimeError> {
    let jvm_home = java
        .parent()
        .and_then(|p| p.parent())
        .unwrap_or(dest)
        .to_path_buf();
    let version =
        release_file_version(&jvm_home).ok_or_else(|| RuntimeError::MissingExecutable {
            path: java.to_path_buf(),
        })?;
    Ok(JavaInstallation {
        executable: java.to_path_buf(),
        jvm_home,
        version,
    })
}

fn flatten_extract(extract_root: &Path, dest: &Path) -> Result<(), RuntimeError> {
    let entries: Vec<_> = std::fs::read_dir(extract_root)?
        .filter_map(|e| e.ok())
        .collect();
    if entries.len() == 1 && entries[0].path().is_dir() {
        let inner = entries[0].path();
        for e in std::fs::read_dir(&inner)? {
            let e = e?;
            let from = e.path();
            let to = dest.join(e.file_name());
            if to.exists() {
                if to.is_dir() {
                    std::fs::remove_dir_all(&to)?;
                } else {
                    std::fs::remove_file(&to)?;
                }
            }
            std::fs::rename(&from, &to).or_else(|_| copy_recursively(&from, &to))?;
        }
    } else {
        for e in entries {
            let from = e.path();
            let to = dest.join(e.file_name());
            if to.exists() {
                if to.is_dir() {
                    std::fs::remove_dir_all(&to)?;
                } else {
                    std::fs::remove_file(&to)?;
                }
            }
            std::fs::rename(&from, &to).or_else(|_| copy_recursively(&from, &to))?;
        }
    }
    Ok(())
}

fn copy_recursively(src: &Path, dst: &Path) -> std::io::Result<()> {
    if src.is_dir() {
        std::fs::create_dir_all(dst)?;
        for e in std::fs::read_dir(src)? {
            let e = e?;
            copy_recursively(&e.path(), &dst.join(e.file_name()))?;
        }
    } else {
        if let Some(p) = dst.parent() {
            std::fs::create_dir_all(p)?;
        }
        std::fs::copy(src, dst)?;
    }
    Ok(())
}

#[cfg(test)]
mod tests {
    use super::*;
    use crate::test_server::spawn;
    use std::collections::HashMap;
    use std::io::Write;

    #[test]
    fn parse_sha_text_helpers() {
        assert_eq!(parse_sha256_text("abc\n"), None);
        let s = "0123456789abcdef0123456789abcdef0123456789abcdef0123456789abcdef  file";
        assert_eq!(
            parse_sha256_text(s).as_deref(),
            Some("0123456789abcdef0123456789abcdef0123456789abcdef0123456789abcdef")
        );
        let s1 = "0123456789abcdef0123456789abcdef01234567  file";
        assert_eq!(
            parse_sha1_text(s1).as_deref(),
            Some("0123456789abcdef0123456789abcdef01234567")
        );
    }

    #[test]
    fn parse_mojang_all_and_manifest() {
        let os = if cfg!(target_os = "windows") {
            "windows-x64"
        } else if cfg!(target_os = "macos") {
            if cfg!(target_arch = "aarch64") {
                "mac-os-arm64"
            } else {
                "mac-os"
            }
        } else {
            if cfg!(target_arch = "aarch64") {
                "linux-arm64"
            } else {
                "linux"
            }
        };
        let all = serde_json::json!({
            os: {"java-runtime-delta": [{"manifest":{"url":"https://example.test/manifest.json","sha1":"aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa"}}]}
        });
        let (component, url, sha1) = parse_mojang_all_json(&all, 21).expect("mojang all");
        assert_eq!(component, "java-runtime-delta");
        assert_eq!(url, "https://example.test/manifest.json");
        assert_eq!(
            sha1.as_deref(),
            Some("aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa")
        );
        let manifest = serde_json::json!({"files":{
            "bin/java": {"type":"file","executable":true,"downloads":{"raw":{"url":"https://example.test/java","sha1":"bbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbb","size":3}}},
            "lib": {"type":"directory"}
        }});
        let rt = parse_mojang_runtime_manifest(&manifest, &component, 21).expect("manifest");
        assert_eq!(rt.files.len(), 1);
        assert_eq!(rt.files[0].path, "bin/java");
        assert!(rt.files[0].executable);
    }

    #[test]
    fn parse_azul_liberica_corretto() {
        let ext = if cfg!(target_os = "windows") {
            "zip"
        } else {
            "tar.gz"
        };
        let azul = serde_json::json!([{ "name":"zulu.tar.gz", "download_url":"https://example.test/zulu", "sha256_hash":"0123456789abcdef0123456789abcdef0123456789abcdef0123456789abcdef", "java_package_type":"jre", "archive_type":ext, "java_version":[21,0,1]}]);
        let a = parse_azul_packages(&azul, 21, JavaImageType::Jre).expect("azul");
        assert_eq!(a.vendor, JavaVendor::Azul);
        let lib = serde_json::json!([{ "bundleType":"jdk", "packageType":ext, "downloadUrl":"https://example.test/lib", "filename":"lib.tar.gz", "sha256":"0123456789abcdef0123456789abcdef0123456789abcdef0123456789abcdef", "version":"21.0.1"}]);
        let l = parse_liberica_releases(&lib, 21, JavaImageType::Jdk).expect("liberica");
        assert_eq!(l.vendor, JavaVendor::Liberica);
        let os = if cfg!(target_os = "windows") {
            "windows"
        } else if cfg!(target_os = "macos") {
            "macos"
        } else {
            "linux"
        };
        let arch = if cfg!(target_arch = "aarch64") {
            "aarch64"
        } else {
            "x64"
        };
        let corr = serde_json::json!({ os: { arch: { "21": { ext: {"resource":"https://example.test/corretto", "checksum":"0123456789abcdef0123456789abcdef0123456789abcdef0123456789abcdef" } } } } });
        let c = parse_corretto_index(&corr, 21).expect("corretto");
        assert_eq!(c.vendor, JavaVendor::Corretto);
    }

    fn temp_java_root(name: &str) -> PathBuf {
        let mut p = std::env::temp_dir();
        p.push(format!(
            "twilight-java-dl-{name}-{}-{}",
            std::process::id(),
            std::time::SystemTime::now()
                .duration_since(std::time::UNIX_EPOCH)
                .unwrap()
                .as_nanos()
        ));
        p
    }

    fn make_zip(entries: &[(&str, &[u8])]) -> Vec<u8> {
        let mut buf = std::io::Cursor::new(Vec::new());
        {
            let mut w = zip::ZipWriter::new(&mut buf);
            let opts = zip::write::SimpleFileOptions::default();
            for (name, data) in entries {
                w.start_file(*name, opts).unwrap();
                w.write_all(data).unwrap();
            }
            w.finish().unwrap();
        }
        buf.into_inner()
    }

    fn make_tar_gz(entries: &[(&str, &[u8], bool)]) -> Vec<u8> {
        let mut tar_buf = Vec::new();
        {
            let mut tar = tar::Builder::new(&mut tar_buf);
            for (name, data, exec) in entries {
                let mut h = tar::Header::new_gnu();
                h.set_size(data.len() as u64);
                h.set_mode(if *exec { 0o755 } else { 0o644 });
                h.set_cksum();
                tar.append_data(&mut h, name, &data[..]).unwrap();
            }
            tar.finish().unwrap();
        }
        let mut gz = flate2::write::GzEncoder::new(Vec::new(), flate2::Compression::default());
        gz.write_all(&tar_buf).unwrap();
        gz.finish().unwrap()
    }

    fn sha256_hex(bytes: &[u8]) -> String {
        let mut h = Sha256::new();
        h.update(bytes);
        hex_encode(&h.finalize())
    }
    fn sha1_hex(bytes: &[u8]) -> String {
        let mut h = Sha1::new();
        h.update(bytes);
        hex_encode(&h.finalize())
    }

    fn java_bytes() -> Vec<u8> {
        #[cfg(windows)]
        {
            b"JAVA-MOCK".to_vec()
        }
        #[cfg(not(windows))]
        {
            b"#!/bin/sh\necho java\n".to_vec()
        }
    }

    fn java_archive(ext: &str, root: &str) -> Vec<u8> {
        let java_rel = if cfg!(target_os = "windows") {
            format!("{root}/bin/java.exe")
        } else {
            format!("{root}/bin/java")
        };
        let rel = format!("{root}/release");
        if ext == "zip" {
            make_zip(&[
                (&rel, b"JAVA_VERSION=\"21.0.1\""),
                (&java_rel, &java_bytes()),
            ])
        } else {
            make_tar_gz(&[
                (&rel, b"JAVA_VERSION=\"21.0.1\"", false),
                (&java_rel, &java_bytes(), true),
            ])
        }
    }

    fn bases_for(base: &str) -> JavaDownloadBases {
        JavaDownloadBases {
            adoptium_api_base: format!("{base}/adoptium/v3"),
            mojang_all_url: format!("{base}/mojang/all.json"),
            azul_meta_base: format!("{base}/azul/packages/"),
            liberica_api_base: format!("{base}/liberica/releases"),
            corretto_index_url: format!("{base}/corretto/index.json"),
            microsoft_aka_base: format!("{base}/ms"),
            graalvm_download_base: format!("{base}/graalvm"),
            graalvm_releases_api: format!("{base}/graalvm/releases"),
            openlogic_base: format!("{base}/openlogic"),
            openlogic_page_url: format!("{base}/openlogic/downloads.html"),
        }
    }

    async fn resolve_and_install(
        base_vendor: JavaVendor,
        major: i32,
        image_type: JavaImageType,
        routes: HashMap<String, (u16, Vec<u8>)>,
    ) -> JavaInstallation {
        // We need base for bases_for before knowing routes? No, spawn gives addr; routes can contain {{BASE}}.
        let addr = spawn(routes).await;
        let base = format!("http://{addr}");
        let client = reqwest::Client::new();
        let bases = bases_for(&base);
        let resolved =
            resolve_java_download_with_bases(&client, base_vendor, major, image_type, bases)
                .await
                .expect("resolve");
        let root = temp_java_root(base_vendor.slug());
        let inst =
            install_resolved_java_runtime_with_progress(&client, &root, resolved, |_, _, _| {})
                .await
                .expect("install");
        assert!(inst.executable.exists());
        let _ = std::fs::remove_dir_all(root);
        inst
    }

    #[tokio::test]
    async fn install_adoptium_via_loopback() {
        let ext = if cfg!(target_os = "windows") {
            "zip"
        } else {
            "tar.gz"
        };
        let archive = java_archive(ext, "jdk");
        let sha = sha256_hex(&archive);
        let os = normalize_os();
        let arch = normalize_arch();
        let archive_path = format!("/archive.{ext}");
        let assets = serde_json::json!([{"binary":{"os":os,"architecture":arch,"image_type":"jre","package":{"name":format!("OpenJDK.{ext}"),"link":format!("{{{{BASE}}}}{archive_path}"),"checksum":sha}},"release_name":"jdk-21"}]).to_string();
        let routes = HashMap::from([
            (
                format!(
                    "/adoptium/v3/assets/latest/21/hotspot?os={os}&architecture={arch}&image_type=jre"
                ),
                (200u16, assets.clone().into_bytes()),
            ),
            (
                format!(
                    "/adoptium/v3/assets/latest/21/hotspot?os={os}&architecture={arch}&image_type=jdk"
                ),
                (200u16, assets.into_bytes()),
            ),
            (archive_path, (200u16, archive)),
        ]);
        resolve_and_install(JavaVendor::Adoptium, 21, JavaImageType::Jre, routes).await;
    }

    #[tokio::test]
    async fn install_mojang_via_loopback() {
        let java_path = if cfg!(target_os = "windows") {
            "bin/java.exe"
        } else {
            "bin/java"
        };
        let java = java_bytes();
        let java_sha1 = sha1_hex(&java);
        let release = b"JAVA_VERSION=\"21.0.1\"".to_vec();
        let release_sha1 = sha1_hex(&release);
        let os = mojang_os_key();
        // no manifest sha1 in all.json -> skip manifest sha verification; file sha1s still verified
        let manifest = serde_json::json!({"files": {
            java_path: {"type":"file","executable":true,"downloads":{"raw":{"url":"{{BASE}}/java","sha1":java_sha1,"size":java.len()}}},
            "release": {"type":"file","executable":false,"downloads":{"raw":{"url":"{{BASE}}/release","sha1":release_sha1,"size":release.len()}}}
        }}).to_string();
        let all = serde_json::json!({ os: {"java-runtime-delta":[{"manifest":{"url":"{{BASE}}/manifest.json"}}]} }).to_string();
        let routes = HashMap::from([
            ("/mojang/all.json".to_owned(), (200u16, all.into_bytes())),
            ("/manifest.json".to_owned(), (200u16, manifest.into_bytes())),
            ("/java".to_owned(), (200u16, java)),
            ("/release".to_owned(), (200u16, release)),
        ]);
        resolve_and_install(JavaVendor::Mojang, 21, JavaImageType::Jre, routes).await;
    }

    #[tokio::test]
    async fn install_azul_liberica_corretto_microsoft_graalvm_openlogic_via_loopback() {
        let ext = if cfg!(target_os = "windows") {
            "zip"
        } else {
            "tar.gz"
        };
        let archive = java_archive(ext, "jdk");
        let sha = sha256_hex(&archive);
        let os = normalize_os();
        let arch = normalize_arch();
        let azul_arch = if arch == "x64" { "x86" } else { "arm" };
        let lib_arch = azul_arch;
        let azul = serde_json::json!([{ "name":format!("zulu-jre.{ext}"), "download_url":"{{BASE}}/archive", "sha256_hash":sha, "java_package_type":"jre", "archive_type":ext, "java_version":[21,0,1]}]).to_string();
        let lib = serde_json::json!([{ "bundleType":"jdk", "packageType":ext, "downloadUrl":"{{BASE}}/archive", "filename":format!("lib.{ext}"), "sha256":sha, "version":"21.0.1"}]).to_string();
        let corr = serde_json::json!({ os: { arch: { "21": { ext: {"resource":"{{BASE}}/archive", "checksum":sha } } } } }).to_string();
        let ms_url = format!("/ms/microsoft-jdk-21-{os}-{arch}.{ext}");
        let gv_url = format!("/graalvm/21/latest/graalvm-jdk-21_{os}-{arch}_bin.{ext}");
        let ol_os = if os == "macos" { "mac" } else { os };
        let ol_arch = if arch == "x64" { "x64" } else { "aarch64" };
        let ol_url =
            format!("/openlogic/21.0.1+2/openlogic-openjdk-21.0.1+2-{ol_os}-{ol_arch}.{ext}");
        let ol_page = format!("<a href=\"{{{{BASE}}}}{ol_url}\">.{ext}</a>");
        let routes = HashMap::from([
            (
                format!(
                    "/azul/packages?java_version=21&os={os}&arch={azul_arch}&hw_bitness=64&archive_type={ext}&java_package_type=jre&release_status=ga&latest=true&page_size=5"
                ),
                (200u16, azul.into_bytes()),
            ),
            (
                format!(
                    "/liberica/releases?version-feature=21&os={os}&arch={lib_arch}&bitness=64&package-type={ext}&bundle-type=jdk"
                ),
                (200u16, lib.into_bytes()),
            ),
            (
                "/corretto/index.json".to_owned(),
                (200u16, corr.into_bytes()),
            ),
            (ms_url.clone(), (200u16, archive.clone())),
            (
                format!("{ms_url}.sha256sum.txt"),
                (200u16, format!("{sha}  file\n").into_bytes()),
            ),
            (gv_url.clone(), (200u16, archive.clone())),
            (
                format!("{gv_url}.sha256"),
                (200u16, format!("{sha}\n").into_bytes()),
            ),
            (
                "/openlogic/downloads.html".to_owned(),
                (200u16, ol_page.into_bytes()),
            ),
            (ol_url.clone(), (200u16, archive.clone())),
            (
                format!("{ol_url}.sha256"),
                (200u16, format!("{sha}\n").into_bytes()),
            ),
            ("/archive".to_owned(), (200u16, archive)),
        ]);
        let base = format!("http://{}", spawn(routes).await);
        let client = reqwest::Client::new();
        let bases = bases_for(&base);
        for (vendor, major, image) in [
            (JavaVendor::Azul, 21, JavaImageType::Jre),
            (JavaVendor::Liberica, 21, JavaImageType::Jdk),
            (JavaVendor::Corretto, 21, JavaImageType::Jdk),
            (JavaVendor::Microsoft, 21, JavaImageType::Jdk),
            (JavaVendor::Graalvm, 21, JavaImageType::Jdk),
            (JavaVendor::Openlogic, 21, JavaImageType::Jdk),
        ] {
            let resolved =
                resolve_java_download_with_bases(&client, vendor, major, image, bases.clone())
                    .await
                    .unwrap_or_else(|e| panic!("{vendor:?} resolve: {e}"));
            let root = temp_java_root(vendor.slug());
            let inst =
                install_resolved_java_runtime_with_progress(&client, &root, resolved, |_, _, _| {})
                    .await
                    .unwrap_or_else(|e| panic!("{vendor:?} install: {e}"));
            assert!(inst.executable.exists());
            let _ = std::fs::remove_dir_all(root);
        }
    }

    #[test]
    fn graalvm_github_release_without_digest_is_unverified() {
        let ext = archive_ext();
        let os = normalize_os();
        let arch = normalize_arch();
        let name = format!("graalvm-community-jdk-17.0.9_{os}-{arch}_bin.{ext}");
        let raw = serde_json::json!([{
            "tag_name": "jdk-17.0.9",
            "assets": [{
                "name": name,
                "browser_download_url": "https://example.test/graalvm-community-jdk-17.0.9.tar.gz",
                "digest": null
            }]
        }]);
        let asset = parse_graalvm_github_releases(&raw, 17, JavaImageType::Jdk)
            .expect("graalvm community asset");
        assert!(matches!(
            asset.checksum,
            Checksum::Unverified {
                vendor: "Oracle GraalVM",
                major: 17
            }
        ));
        assert_eq!(asset.version_label, "17.0.9");
    }

    #[test]
    fn missing_vendor_checksum_is_recorded_as_unverified() {
        let ext = archive_ext();
        let raw = serde_json::json!([{
            "name": format!("zulu-jdk.{ext}"),
            "download_url": "https://example.test/zulu.tar.gz",
            "java_version": [25, 0, 1]
        }]);
        let asset = parse_azul_packages(&raw, 25, JavaImageType::Jdk).expect("azul");
        assert!(matches!(
            asset.checksum,
            Checksum::Unverified {
                vendor: "Azul Zulu",
                major: 25
            }
        ));
    }

    #[tokio::test]
    async fn strict_policy_rejects_missing_checksum_but_dev_mode_allows_it() {
        let ext = archive_ext();
        let archive = java_archive(ext, "jdk");
        let os = normalize_os();
        let arch = normalize_arch();
        let ol_os = if os == "macos" { "mac" } else { os };
        let ol_arch = if arch == "x64" { "x64" } else { "aarch64" };
        let ol_url =
            format!("/openlogic/25.0.1+2/openlogic-openjdk-25.0.1+2-{ol_os}-{ol_arch}.{ext}");
        let page = format!("<a href=\"{{{{BASE}}}}{ol_url}\">.{ext}</a>");
        let routes = HashMap::from([
            (
                "/openlogic/downloads.html".to_owned(),
                (200u16, page.into_bytes()),
            ),
            (ol_url, (200u16, archive)),
        ]);
        let client = reqwest::Client::new();
        let bases = bases_for(&format!("http://{}", spawn(routes).await));

        let err = resolve_java_download_with_bases_and_policy(
            &client,
            JavaVendor::Openlogic,
            25,
            JavaImageType::Jdk,
            bases.clone(),
            ChecksumPolicy::Require,
        )
        .await
        .expect_err("strict mode rejects an unpublished checksum");
        assert!(
            err.to_string()
                .contains("has not published a SHA-256 checksum"),
            "unexpected error: {err}"
        );

        let resolved = resolve_java_download_with_bases_and_policy(
            &client,
            JavaVendor::Openlogic,
            25,
            JavaImageType::Jdk,
            bases,
            ChecksumPolicy::AllowMissing,
        )
        .await
        .expect("developer mode allows local hashing");
        assert!(matches!(
            &resolved,
            ResolvedJavaDownload::Archive(asset)
                if matches!(asset.checksum, Checksum::Unverified { .. })
        ));
        let root = temp_java_root("openlogic-fallback");
        let inst =
            install_resolved_java_runtime_with_progress(&client, &root, resolved, |_, _, _| {})
                .await
                .expect("install");
        assert!(inst.executable.exists());
        let _ = std::fs::remove_dir_all(root);
    }
}
