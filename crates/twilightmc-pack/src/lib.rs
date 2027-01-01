//! `.twpack` — TwilightMC's instance archive format.
//!
//! v2 is a hybrid Packwiz-style archive: an **uncompressed** root
//! `metadata.json` (`format_version: 2`) carries metadata, compression options
//! and the list of root content indexes (`modrinth-*.json.zst` /
//! `curseforge-*.json.zst`, or plain `.json` when zstd would not shrink them).
//! Matched Modrinth/CurseForge artifacts are downloaded and hash-verified on
//! import; unmatched local files and configs travel under
//! `overrides/minecraft/`. Legacy v1 archives (`twilight-pack.json`, no
//! `metadata.json`) stay supported through explicit format dispatch.

mod compression;
mod content;
mod error;

pub use compression::{
    CompressionMethod, TwpackCompressionInfo, TwpackCompressionOptions, decode_json_manifest,
    encode_json_manifest,
};
pub use content::{
    CURSEFORGE_API_BASE, ContentIndexBuild, ContentServiceConfig, CurseMissingEntry,
    DEFAULT_MAX_ARTIFACT_BYTES, MODRINTH_API_BASE, PackContentEntry, PackContentIndex,
    PackJsonManifest, ScannedContentFile, TwpackV2ImportReport, build_content_indexes,
    content_target_path, curseforge_fingerprint, import_twpack_v2, import_twpack_v2_with_safety,
    resolve_v2_indexes, scan_instance_content,
};
pub use error::PackError;
pub use twilightmc_packwiz::{PackwizSafetyCandidate, PackwizSafetyGate};

use std::collections::HashSet;
use std::path::{Path, PathBuf};
use std::process::Command;

use serde::{Deserialize, Serialize};
use sevenz_rust2::encoder_options::{EncoderOptions, Lzma2Options};
use sevenz_rust2::{
    ArchiveEntry, ArchiveReader, ArchiveWriter, EncoderConfiguration, EncoderMethod, Password,
};

/// Legacy v1 manifest file name at the archive root.
pub const MANIFEST_FILE: &str = "twilight-pack.json";
/// Uncompressed v2 root metadata file. Named `metadata.json` so it never
/// collides with CurseForge's root `manifest.json` during auto-detection.
pub const METADATA_JSON: &str = "metadata.json";
/// Current v2 schema tag kept for callers of the legacy manifest builder.
pub const SCHEMA: &str = "twilight-pack-v2";
/// Legacy v1 schema tag.
pub const SCHEMA_V1: &str = "twilight-pack-v1";
/// Current `.twpack` format version.
pub const CURRENT_FORMAT_VERSION: u32 = 2;
/// Payload subdirectory inside a v1 instance.
const PAYLOAD_DIR: &str = "minecraft";
/// v2 overrides prefix.
pub const OVERRIDES_PREFIX: &str = "overrides/minecraft";

const EXCLUDED_DIRS: &[&str] = &[
    "logs",
    "crash-reports",
    "natives",
    "cache",
    ".cache",
    "webcache",
    ".mixin.out",
    "local",
];

const MAX_DEPTH: usize = 32;

/// Legacy v1 manifest / builder input.
#[derive(Debug, Clone, PartialEq, Serialize, Deserialize)]
#[serde(rename_all = "camelCase")]
pub struct PackManifest {
    pub schema: String,
    pub name: String,
    pub minecraft_version: String,
    #[serde(default, skip_serializing_if = "Option::is_none")]
    pub loader: Option<String>,
    #[serde(default, skip_serializing_if = "Option::is_none")]
    pub loader_version: Option<String>,
    #[serde(default)]
    pub files: Vec<String>,
    #[serde(default)]
    pub created: u64,
    #[serde(default, skip_serializing_if = "Option::is_none")]
    pub version: Option<String>,
    #[serde(default, skip_serializing_if = "Option::is_none")]
    pub summary: Option<String>,
    #[serde(default, skip_serializing_if = "Option::is_none")]
    pub author: Option<String>,
    #[serde(default, skip_serializing_if = "Vec::is_empty")]
    pub compatible_java_majors: Vec<i32>,
}

impl PackManifest {
    pub fn new(name: impl Into<String>, minecraft_version: impl Into<String>) -> Self {
        Self {
            schema: SCHEMA.to_owned(),
            name: name.into(),
            minecraft_version: minecraft_version.into(),
            loader: None,
            loader_version: None,
            files: Vec::new(),
            created: unix_now(),
            version: None,
            summary: None,
            author: None,
            compatible_java_majors: Vec::new(),
        }
    }

    fn validate(&self) -> Result<(), PackError> {
        if self.schema != SCHEMA && self.schema != SCHEMA_V1 {
            return Err(PackError::Manifest(format!(
                "unsupported pack schema {:?}",
                self.schema
            )));
        }
        if self.name.trim().is_empty() {
            return Err(PackError::Manifest("pack name is empty".into()));
        }
        Ok(())
    }
}

/// Uncompressed root `metadata.json` in v2 `.twpack` archives (snake_case).
/// `created_at` is an RFC 3339 UTC string (for example `2026-12-30T16:25:30Z`).
#[derive(Debug, Clone, PartialEq, Eq, Serialize, Deserialize)]
pub struct TwpackManifestV2 {
    pub format_version: u32,
    pub name: String,
    pub version: String,
    pub summary: String,
    pub author: String,
    pub created_at: String,
    pub mc_version: String,
    #[serde(default)]
    pub loader: String,
    #[serde(default)]
    pub loader_version: String,
    #[serde(default, skip_serializing_if = "Vec::is_empty")]
    pub compatible_java_majors: Vec<i32>,
    pub created_by: String,
    #[serde(default)]
    pub indexes: Vec<String>,
    /// Optional Packwiz integration. Default `false` (content indexes only).
    /// When `true`, the archive embeds `pack.toml`, `index.toml` and
    /// `*.pw.toml` manifests and imports resolve through `twilightmc-packwiz`.
    #[serde(default)]
    pub packwiz_integration: bool,
    pub compression: TwpackCompressionInfo,
}

impl TwpackManifestV2 {
    fn validate(&self) -> Result<(), PackError> {
        if self.format_version != CURRENT_FORMAT_VERSION {
            return Err(PackError::UnsupportedFormatVersion(
                self.format_version.to_string(),
            ));
        }
        if self.name.trim().is_empty() {
            return Err(PackError::Manifest("pack name is empty".into()));
        }
        for index in &self.indexes {
            validate_entry_path(index)?;
            if index.contains('/') || index.contains('\\') {
                return Err(PackError::UnsafeEntry(index.clone()));
            }
        }
        Ok(())
    }
}

/// Format version dispatch result.
#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub enum TwpackFormat {
    V1,
    V2,
}

/// Envelope returned by version-dispatched manifest reads.
#[derive(Debug, Clone, PartialEq)]
pub enum TwpackArchiveManifest {
    V1(PackManifest),
    V2(TwpackManifestV2),
}

/// Output of v2 extraction (before network index resolution).
#[derive(Debug, Clone, PartialEq)]
pub struct ExtractedTwpackV2 {
    pub manifest: TwpackManifestV2,
    pub indexes: Vec<PackContentIndex>,
    pub overrides: usize,
    /// Embedded Packwiz manifests (`pack.toml`, `index.toml`, `*.pw.toml`) as
    /// `(relative path, bytes)` when `packwiz_integration` is enabled.
    pub packwiz_files: Vec<(String, Vec<u8>)>,
}

fn unix_now() -> u64 {
    std::time::SystemTime::now()
        .duration_since(std::time::UNIX_EPOCH)
        .unwrap_or_default()
        .as_secs()
}

/// Formats Unix seconds as an RFC 3339 UTC timestamp (`YYYY-MM-DDTHH:MM:SSZ`).
pub fn format_rfc3339_utc(secs: i64) -> String {
    let days = secs.div_euclid(86_400);
    let sod = secs.rem_euclid(86_400);
    let z = days + 719_468;
    let era = if z >= 0 { z } else { z - 146_096 } / 146_097;
    let doe = z - era * 146_097;
    let yoe = (doe - doe / 1_460 + doe / 36_524 - doe / 146_096) / 365;
    let mut year = yoe + era * 400;
    let doy = doe - (365 * yoe + yoe / 4 - yoe / 100);
    let mp = (5 * doy + 2) / 153;
    let day = doy - (153 * mp + 2) / 5 + 1;
    let month = mp + if mp < 10 { 3 } else { -9 };
    if month <= 2 {
        year += 1;
    }
    format!(
        "{year:04}-{month:02}-{day:02}T{:02}:{:02}:{:02}Z",
        sod / 3_600,
        (sod % 3_600) / 60,
        sod % 60
    )
}

/// Formats a `SystemTime` as an RFC 3339 UTC string.
pub fn format_system_time_rfc3339(time: std::time::SystemTime) -> String {
    match time.duration_since(std::time::UNIX_EPOCH) {
        Ok(d) => format_rfc3339_utc(d.as_secs() as i64),
        Err(e) => format_rfc3339_utc(-(e.duration().as_secs() as i64)),
    }
}

/// Current UTC time as an RFC 3339 string.
pub fn rfc3339_utc_now() -> String {
    format_system_time_rfc3339(std::time::SystemTime::now())
}

fn command(program: &Path) -> Command {
    #[cfg(windows)]
    {
        use std::os::windows::process::CommandExt as _;
        let mut cmd = Command::new(program);
        cmd.creation_flags(0x0800_0000); // CREATE_NO_WINDOW
        cmd
    }
    #[cfg(not(windows))]
    {
        Command::new(program)
    }
}

/// The `7z` executable to use, when one is installed (`7z`, then `7za`).
pub fn sevenz_cli() -> Option<PathBuf> {
    let names: &[&str] = if cfg!(windows) {
        &["7z.exe", "7za.exe", "7z", "7za"]
    } else {
        &["7z", "7za"]
    };
    let path = std::env::var_os("PATH")?;
    for dir in std::env::split_paths(&path) {
        for name in names {
            let candidate = dir.join(name);
            if candidate.is_file() {
                return Some(candidate);
            }
        }
    }
    if cfg!(windows) {
        for root in ["C:\\Program Files\\7-Zip", "C:\\Program Files (x86)\\7-Zip"] {
            let candidate = Path::new(root).join("7z.exe");
            if candidate.is_file() {
                return Some(candidate);
            }
        }
    }
    None
}

/// Rejects any archive entry that could escape the extraction root.
pub fn validate_entry_path(name: &str) -> Result<(), PackError> {
    let normalized = name.replace('\\', "/");
    if normalized.trim().is_empty() || normalized.contains('\0') {
        return Err(PackError::UnsafeEntry(name.to_owned()));
    }
    if normalized.starts_with('/') {
        return Err(PackError::UnsafeEntry(name.to_owned()));
    }
    let bytes = normalized.as_bytes();
    if bytes.len() >= 2 && bytes[1] == b':' && bytes[0].is_ascii_alphabetic() {
        return Err(PackError::UnsafeEntry(name.to_owned()));
    }
    for segment in normalized.split('/') {
        if segment == ".." {
            return Err(PackError::UnsafeEntry(name.to_owned()));
        }
    }
    Ok(())
}

fn collect_payload(instance_dir: &Path) -> Result<Vec<(PathBuf, String)>, PackError> {
    let mut out = Vec::new();
    let payload = instance_dir.join(PAYLOAD_DIR);
    if payload.is_dir() {
        collect(&payload, PAYLOAD_DIR, 0, &mut out)?;
    }
    out.sort_by(|a, b| a.1.cmp(&b.1));
    Ok(out)
}

/// Logical payload paths (e.g. `minecraft/mods/`, `minecraft/mods/x.jar`)
/// for an instance directory, in payload order. Logs, caches and other
/// excluded folders never appear.
pub fn payload_logical_paths(instance_dir: &Path) -> Result<Vec<String>, PackError> {
    let payload = collect_payload(instance_dir)?;
    Ok(payload.into_iter().map(|(_, logical)| logical).collect())
}

/// Applies the user override include/exclude rules to one logical payload
/// path. Excludes match the path itself or anything beneath it; a non-empty
/// include allow-list keeps listed paths, their children and their ancestor
/// directories so an empty folder tree still survives the export.
pub fn override_path_selected(logical: &str, include: &[String], exclude: &[String]) -> bool {
    let path = logical.trim().trim_end_matches('/');
    let is_under = |candidate: &str, base: &str| {
        let base = base.trim().trim_end_matches('/');
        !base.is_empty() && (candidate == base || candidate.starts_with(&format!("{base}/")))
    };
    if exclude.iter().any(|excluded| is_under(path, excluded)) {
        return false;
    }
    if include.is_empty() {
        return true;
    }
    include.iter().any(|included| {
        let inc = included.trim().trim_end_matches('/');
        is_under(path, inc) || (!path.is_empty() && inc.starts_with(&format!("{path}/")))
    })
}

fn collect(
    dir: &Path,
    prefix: &str,
    depth: usize,
    out: &mut Vec<(PathBuf, String)>,
) -> Result<(), PackError> {
    if depth > MAX_DEPTH {
        return Err(PackError::other("instance tree is nested too deeply"));
    }
    let mut entries: Vec<_> = std::fs::read_dir(dir)?
        .collect::<Result<Vec<_>, _>>()?
        .into_iter()
        .map(|e| e.path())
        .collect();
    entries.sort();
    for path in entries {
        let Some(leaf) = path.file_name().map(|n| n.to_string_lossy().to_string()) else {
            continue;
        };
        let rel = format!("{prefix}/{leaf}");
        if path.is_dir() {
            if EXCLUDED_DIRS.iter().any(|d| d.eq_ignore_ascii_case(&leaf)) {
                continue;
            }
            out.push((path.clone(), format!("{rel}/")));
            collect(&path, &rel, depth + 1, out)?;
        } else if path.is_file() {
            out.push((path, rel));
        }
    }
    Ok(())
}

pub(crate) fn stage_dir() -> PathBuf {
    static SEQ: std::sync::atomic::AtomicU64 = std::sync::atomic::AtomicU64::new(0);
    std::env::temp_dir().join(format!(
        "twpack-stage-{}-{}-{}",
        std::process::id(),
        SEQ.fetch_add(1, std::sync::atomic::Ordering::Relaxed),
        std::time::SystemTime::now()
            .duration_since(std::time::UNIX_EPOCH)
            .unwrap_or_default()
            .subsec_nanos()
    ))
}

/// Builds the root `metadata.json` manifest for a v2 export.
pub fn build_v2_manifest(
    manifest: &PackManifest,
    options: &TwpackCompressionOptions,
) -> TwpackManifestV2 {
    TwpackManifestV2 {
        format_version: CURRENT_FORMAT_VERSION,
        name: manifest.name.trim().to_owned(),
        version: manifest
            .version
            .as_deref()
            .map(str::trim)
            .filter(|v| !v.is_empty())
            .unwrap_or("1.0.0")
            .to_owned(),
        summary: manifest
            .summary
            .as_deref()
            .map(str::trim)
            .filter(|s| !s.is_empty())
            .unwrap_or("Exported by TwilightMC")
            .to_owned(),
        author: manifest.author.clone().unwrap_or_default(),
        created_at: rfc3339_utc_now(),
        mc_version: manifest.minecraft_version.trim().to_owned(),
        loader: manifest.loader.clone().unwrap_or_default(),
        loader_version: manifest.loader_version.clone().unwrap_or_default(),
        compatible_java_majors: manifest.compatible_java_majors.clone(),
        created_by: format!("TwilightMC/{}", env!("CARGO_PKG_VERSION")),
        indexes: Vec::new(),
        packwiz_integration: false,
        compression: options.info(),
    }
}

fn copy_or_link(src: &Path, dst: &Path) -> Result<(), PackError> {
    if let Some(parent) = dst.parent() {
        std::fs::create_dir_all(parent)?;
    }
    if std::fs::hard_link(src, dst).is_err() {
        std::fs::copy(src, dst)?;
    }
    Ok(())
}

/// Maps v2 content-index entries to lightweight Packwiz export entries.
pub fn packwiz_entries_from_indexes(
    index_manifests: &[PackJsonManifest],
) -> Result<Vec<twilightmc_packwiz::PackwizExportEntry>, PackError> {
    use twilightmc_packwiz::{
        CurseForgeUpdate, ModrinthUpdate, PackwizCategory, PackwizDownload, PackwizExportEntry,
        PackwizSide, PackwizUpdate,
    };
    let mut entries = Vec::new();
    for manifest in index_manifests {
        let index = PackContentIndex::from_json_bytes(&manifest.stem, &manifest.json)?;
        let category = match index.kind.as_str() {
            "mods" => PackwizCategory::Mods,
            "resourcepacks" => PackwizCategory::Resourcepacks,
            "shaderpacks" => PackwizCategory::Shaderpacks,
            other => {
                return Err(PackError::Manifest(format!(
                    "unsupported Packwiz category {other:?}"
                )));
            }
        };
        for entry in &index.entries {
            let filename = entry.filename.trim();
            if filename.is_empty() {
                return Err(PackError::Manifest(
                    "Packwiz integration: entry has no filename".into(),
                ));
            }
            let (url, update) = if index.source.eq_ignore_ascii_case("modrinth") {
                if entry.cdn_url.trim().is_empty() {
                    return Err(PackError::Manifest(format!(
                        "Packwiz integration: Modrinth entry {filename} has no cdn_url"
                    )));
                }
                let update = (!entry.project_id.trim().is_empty()
                    && !entry.version_id.trim().is_empty())
                .then(|| PackwizUpdate {
                    modrinth: Some(ModrinthUpdate {
                        mod_id: entry.project_id.trim().to_owned(),
                        version: entry.version_id.trim().to_owned(),
                    }),
                    curseforge: None,
                });
                (entry.cdn_url.trim().to_owned(), update)
            } else if index.source.eq_ignore_ascii_case("curseforge") {
                let project_id: u64 = entry.project_id.trim().parse().unwrap_or(0);
                let file_id: u64 = entry
                    .file_id
                    .or_else(|| entry.version_id.trim().parse().ok())
                    .unwrap_or(0);
                if file_id == 0 {
                    return Err(PackError::Manifest(format!(
                        "Packwiz integration: CurseForge entry {filename} has no numeric file_id"
                    )));
                }
                // Standard Packwiz CurseForge CDN layout derived from the
                // numeric file id (no stored download URL is exported).
                let url = format!(
                    "https://edge.forgecdn.net/files/{}/{}/{filename}",
                    file_id / 1000,
                    file_id % 1000
                );
                let update = (project_id != 0).then_some(PackwizUpdate {
                    modrinth: None,
                    curseforge: Some(CurseForgeUpdate {
                        project_id,
                        file_id,
                    }),
                });
                (url, update)
            } else {
                return Err(PackError::Manifest(format!(
                    "unsupported Packwiz index source {:?}",
                    index.source
                )));
            };
            let (hash_format, hash) = if let Some(value) = entry
                .sha512
                .as_deref()
                .map(str::trim)
                .filter(|s| !s.is_empty())
            {
                ("sha512", value.to_owned())
            } else if let Some(value) = entry
                .sha256
                .as_deref()
                .map(str::trim)
                .filter(|s| !s.is_empty())
            {
                ("sha256", value.to_owned())
            } else if !entry.sha1.trim().is_empty() {
                ("sha1", entry.sha1.trim().to_owned())
            } else {
                return Err(PackError::Manifest(format!(
                    "Packwiz integration: entry {filename} has no checksum"
                )));
            };
            entries.push(PackwizExportEntry {
                category,
                name: if entry.name.trim().is_empty() {
                    filename.to_owned()
                } else {
                    entry.name.trim().to_owned()
                },
                filename: filename.to_owned(),
                side: PackwizSide::Both,
                download: PackwizDownload {
                    hash_format: hash_format.to_owned(),
                    hash,
                    url,
                    size: (entry.file_size > 0).then_some(entry.file_size),
                },
                update,
            });
        }
    }
    Ok(entries)
}

/// Embeds lightweight Packwiz manifests at the archive root when the v2
/// manifest enables `packwiz_integration`.
fn embed_packwiz_manifests(
    index_manifests: &[PackJsonManifest],
    manifest: &TwpackManifestV2,
    stage: &Path,
) -> Result<(), PackError> {
    if !manifest.packwiz_integration {
        return Ok(());
    }
    let entries = packwiz_entries_from_indexes(index_manifests)?;
    let options = twilightmc_packwiz::PackwizExportOptions {
        name: manifest.name.clone(),
        author: (!manifest.author.trim().is_empty()).then(|| manifest.author.clone()),
        version: manifest.version.clone(),
        mc_version: manifest.mc_version.clone(),
        loader: (!manifest.loader.trim().is_empty() && !manifest.loader_version.trim().is_empty())
            .then(|| (manifest.loader.clone(), manifest.loader_version.clone())),
    };
    let pack_dir = stage_dir();
    std::fs::create_dir_all(&pack_dir)?;
    let result = (|| -> Result<(), PackError> {
        twilightmc_packwiz::export_packwiz_directory(&options, &entries, None, &pack_dir)
            .map_err(|e| PackError::Manifest(format!("Packwiz export failed: {e}")))?;
        let mut copied = 0usize;
        copy_directory_files(&pack_dir, stage, 0, &mut copied)?;
        Ok(())
    })();
    let _ = std::fs::remove_dir_all(&pack_dir);
    result
}

/// Exports an instance as `.twpack` v2 using default compression options.
/// Matched content may be supplied as index manifests; listed `excluded`
/// logical payload paths are omitted from `overrides/`.
pub fn export_twpack_v2(
    instance_dir: &Path,
    dest: &Path,
    mut manifest: TwpackManifestV2,
    index_manifests: &[PackJsonManifest],
    excluded_payload: &[String],
    options: &TwpackCompressionOptions,
) -> Result<TwpackManifestV2, PackError> {
    if !instance_dir.is_dir() {
        return Err(PackError::other(format!(
            "unknown instance directory {}",
            instance_dir.display()
        )));
    }
    options.validate()?;
    let payload = collect_payload(instance_dir)?;
    let excluded: HashSet<&str> = excluded_payload.iter().map(String::as_str).collect();
    let stage = stage_dir();
    std::fs::create_dir_all(&stage)?;
    let result = (|| -> Result<TwpackManifestV2, PackError> {
        let mut indexes = Vec::new();
        for index in index_manifests {
            let (actual, bytes) = encode_json_manifest(&index.stem, &index.json)?;
            validate_entry_path(&actual)?;
            std::fs::write(stage.join(&actual), bytes)?;
            indexes.push(actual);
        }
        embed_packwiz_manifests(index_manifests, &manifest, &stage)?;
        manifest.format_version = CURRENT_FORMAT_VERSION;
        manifest.indexes = indexes;
        manifest.compression = options.info();
        manifest.validate()?;
        let manifest_bytes =
            serde_json::to_vec_pretty(&manifest).map_err(|e| PackError::Manifest(e.to_string()))?;
        std::fs::write(stage.join(METADATA_JSON), &manifest_bytes)?;

        for (abs, logical) in &payload {
            if excluded.contains(logical.as_str())
                || excluded.contains(logical.trim_end_matches('/'))
            {
                continue;
            }
            let target_rel = format!("overrides/{logical}");
            validate_entry_path(&target_rel)?;
            let target = stage.join(target_rel.trim_end_matches('/'));
            if logical.ends_with('/') {
                std::fs::create_dir_all(&target)?;
            } else {
                copy_or_link(abs, &target)?;
            }
        }
        std::fs::create_dir_all(stage.join(OVERRIDES_PREFIX))?;
        write_archive_from_stage(&stage, dest, options)?;
        Ok(manifest)
    })();
    let _ = std::fs::remove_dir_all(&stage);
    if result.is_err() {
        let _ = std::fs::remove_file(dest);
    }
    result
}

fn export_common(
    instance_dir: &Path,
    dest: &Path,
    manifest: &PackManifest,
    options: &TwpackCompressionOptions,
) -> Result<TwpackManifestV2, PackError> {
    if !instance_dir.is_dir() {
        return Err(PackError::other(format!(
            "unknown instance directory {}",
            instance_dir.display()
        )));
    }
    let v2 = build_v2_manifest(manifest, options);
    export_twpack_v2(instance_dir, dest, v2, &[], &[], options)
}

/// Exports an instance into `dest` as a `.twpack` v2 archive with default
/// compression, returning the legacy-shaped manifest view.
pub fn export_twpack(
    instance_dir: &Path,
    dest: &Path,
    mut manifest: PackManifest,
) -> Result<PackManifest, PackError> {
    export_twpack_with_options(
        instance_dir,
        dest,
        &mut manifest,
        &TwpackCompressionOptions::default(),
    )
}

/// Same as [`export_twpack`] with custom 7z compression settings.
pub fn export_twpack_with_options(
    instance_dir: &Path,
    dest: &Path,
    manifest: &mut PackManifest,
    options: &TwpackCompressionOptions,
) -> Result<PackManifest, PackError> {
    let payload = collect_payload(instance_dir)?;
    manifest.schema = SCHEMA.to_owned();
    manifest.files = payload.iter().map(|(_, rel)| rel.clone()).collect();
    manifest.validate()?;
    let _ = export_common(instance_dir, dest, manifest, options)?;
    Ok(manifest.clone())
}

fn walk_stage(
    current: &Path,
    prefix: &str,
    out: &mut Vec<(PathBuf, String)>,
) -> Result<(), PackError> {
    let mut children: Vec<_> = std::fs::read_dir(current)?
        .collect::<Result<Vec<_>, _>>()?
        .into_iter()
        .map(|e| e.path())
        .collect();
    children.sort();
    for path in children {
        let leaf = path
            .file_name()
            .map(|n| n.to_string_lossy().to_string())
            .unwrap_or_default();
        let rel = if prefix.is_empty() {
            leaf
        } else {
            format!("{prefix}/{leaf}")
        };
        if path.is_dir() {
            out.push((path.clone(), format!("{rel}/")));
            walk_stage(&path, &rel, out)?;
        } else if path.is_file() {
            out.push((path, rel));
        }
    }
    Ok(())
}

fn write_archive_from_stage(
    stage: &Path,
    dest: &Path,
    options: &TwpackCompressionOptions,
) -> Result<(), PackError> {
    if dest.exists() {
        std::fs::remove_file(dest)?;
    }
    let mut top_level: Vec<String> = std::fs::read_dir(stage)?
        .collect::<Result<Vec<_>, _>>()?
        .into_iter()
        .filter_map(|e| e.file_name().to_str().map(str::to_owned))
        .filter(|name| name != METADATA_JSON)
        .collect();
    top_level.sort();

    if let Some(cli) = sevenz_cli() {
        // Store metadata.json uncompressed (Copy, -mx0) so tools can inspect
        // pack metadata without decompressing the solid payload.
        let out = command(&cli)
            .current_dir(stage)
            .arg("a")
            .arg("-t7z")
            .arg("-mx=0")
            .arg("-m0=Copy")
            .arg("-y")
            .arg(dest)
            .arg(METADATA_JSON)
            .output()
            .map_err(|e| PackError::CliFailed(e.to_string()))?;
        if !out.status.success() {
            return Err(PackError::CliFailed(
                String::from_utf8_lossy(&out.stderr).trim().to_owned(),
            ));
        }
        if !top_level.is_empty() {
            let mut cmd = command(&cli);
            cmd.current_dir(stage)
                .arg("a")
                .args(options.cli_flags())
                .arg("-y")
                .arg("-r")
                .arg(dest);
            for name in &top_level {
                cmd.arg(name);
            }
            let out = cmd
                .output()
                .map_err(|e| PackError::CliFailed(e.to_string()))?;
            if !out.status.success() {
                return Err(PackError::CliFailed(
                    String::from_utf8_lossy(&out.stderr).trim().to_owned(),
                ));
            }
        }
        return Ok(());
    }

    // Graceful pure-Rust fallback: metadata.json is stored with Copy so it
    // stays inspectable without decompression; the payload always uses LZMA2
    // (other method options are CLI-only; level maps via Lzma2Options).
    let mut writer = ArchiveWriter::create(dest)?;
    writer.set_content_methods(vec![EncoderConfiguration::new(EncoderMethod::COPY)]);
    let manifest_bytes = std::fs::read(stage.join(METADATA_JSON))?;
    writer.push_archive_entry(
        ArchiveEntry::new_file(METADATA_JSON),
        Some(manifest_bytes.as_slice()),
    )?;
    writer.set_content_methods(vec![
        EncoderConfiguration::new(EncoderMethod::LZMA2).with_options(EncoderOptions::Lzma2(
            Lzma2Options::from_level(u32::from(options.level.min(9))),
        )),
    ]);
    let mut entries = Vec::new();
    walk_stage(stage, "", &mut entries)?;
    entries.sort_by(|a, b| a.1.cmp(&b.1));
    for (abs, rel) in entries {
        if rel == METADATA_JSON {
            continue;
        }
        if rel.ends_with('/') {
            writer.push_archive_entry(ArchiveEntry::new_directory(&rel), None::<&[u8]>)?;
        } else {
            let mut file = std::fs::File::open(&abs)?;
            writer
                .push_archive_entry(ArchiveEntry::from_path(&abs, rel.clone()), Some(&mut file))?;
        }
    }
    writer.finish()?;
    Ok(())
}

fn read_entry_pure_rust(archive: &Path, name: &str) -> Result<Option<Vec<u8>>, PackError> {
    let mut reader = ArchiveReader::open(archive, Password::empty())?;
    let mut found: Option<Vec<u8>> = None;
    reader.for_each_entries(|entry, data| {
        if entry.name().replace('\\', "/") == name {
            let mut buf = Vec::new();
            data.read_to_end(&mut buf)?;
            found = Some(buf);
            return Ok(false);
        }
        Ok(true)
    })?;
    Ok(found)
}

fn read_entry_bytes(archive: &Path, name: &str) -> Result<Option<Vec<u8>>, PackError> {
    if let Some(cli) = sevenz_cli() {
        let out = command(&cli)
            .arg("x")
            .arg("-so")
            .arg(archive)
            .arg(name)
            .output()
            .map_err(|e| PackError::CliFailed(e.to_string()))?;
        if out.status.success() && !out.stdout.is_empty() {
            return Ok(Some(out.stdout));
        }
    }
    read_entry_pure_rust(archive, name)
}

fn parse_format_version(value: &serde_json::Value) -> Result<u32, PackError> {
    let Some(raw) = value.get("format_version") else {
        return Err(PackError::UnsupportedFormatVersion("missing".into()));
    };
    match raw.as_u64() {
        Some(1) => Ok(1),
        Some(2) => Ok(2),
        Some(other) => Err(PackError::UnsupportedFormatVersion(other.to_string())),
        None => Err(PackError::UnsupportedFormatVersion(
            raw.to_string().trim_matches('"').to_owned(),
        )),
    }
}

/// Reads root `metadata.json` first (when present) and dispatches format
/// versions: missing metadata/1 → v1, 2 → v2, other/invalid → loud error.
pub fn detect_twpack_format(archive: &Path) -> Result<TwpackFormat, PackError> {
    if !archive.is_file() {
        return Err(PackError::other(format!(
            "pack not found: {}",
            archive.display()
        )));
    }
    let Some(bytes) = read_entry_bytes(archive, METADATA_JSON)? else {
        return Ok(TwpackFormat::V1);
    };
    let value: serde_json::Value = serde_json::from_slice(&bytes)
        .map_err(|e| PackError::Manifest(format!("{METADATA_JSON}: {e}")))?;
    match parse_format_version(&value)? {
        1 => Ok(TwpackFormat::V1),
        2 => Ok(TwpackFormat::V2),
        other => Err(PackError::UnsupportedFormatVersion(other.to_string())),
    }
}

fn parse_legacy_manifest(bytes: &[u8]) -> Result<PackManifest, PackError> {
    let manifest: PackManifest = serde_json::from_slice(bytes)
        .map_err(|e| PackError::Manifest(format!("{MANIFEST_FILE}: {e}")))?;
    manifest.validate()?;
    Ok(manifest)
}

fn parse_v2_manifest(bytes: &[u8]) -> Result<TwpackManifestV2, PackError> {
    let value: serde_json::Value = serde_json::from_slice(bytes)
        .map_err(|e| PackError::Manifest(format!("{METADATA_JSON}: {e}")))?;
    let version = parse_format_version(&value)?;
    if version != CURRENT_FORMAT_VERSION {
        return Err(PackError::UnsupportedFormatVersion(version.to_string()));
    }
    let manifest: TwpackManifestV2 = serde_json::from_value(value)
        .map_err(|e| PackError::Manifest(format!("{METADATA_JSON}: {e}")))?;
    manifest.validate()?;
    Ok(manifest)
}

/// Reads the version-dispatched manifest (`metadata.json` or legacy
/// `twilight-pack.json`).
pub fn read_twpack_manifest(archive: &Path) -> Result<TwpackArchiveManifest, PackError> {
    match detect_twpack_format(archive)? {
        TwpackFormat::V1 => {
            let bytes = read_entry_bytes(archive, MANIFEST_FILE)?
                .ok_or(PackError::MissingManifest(MANIFEST_FILE))?;
            Ok(TwpackArchiveManifest::V1(parse_legacy_manifest(&bytes)?))
        }
        TwpackFormat::V2 => {
            let bytes = read_entry_bytes(archive, METADATA_JSON)?
                .ok_or(PackError::MissingManifest(METADATA_JSON))?;
            Ok(TwpackArchiveManifest::V2(parse_v2_manifest(&bytes)?))
        }
    }
}

fn v2_to_legacy_view(manifest: TwpackManifestV2) -> PackManifest {
    PackManifest {
        schema: SCHEMA.to_owned(),
        name: manifest.name,
        minecraft_version: manifest.mc_version,
        loader: (!manifest.loader.is_empty()).then_some(manifest.loader),
        loader_version: (!manifest.loader_version.is_empty()).then_some(manifest.loader_version),
        files: Vec::new(),
        created: unix_now(),
        version: Some(manifest.version),
        summary: Some(manifest.summary),
        author: Some(manifest.author),
        compatible_java_majors: manifest.compatible_java_majors,
    }
}

/// Legacy-compatible manifest read: returns the v1 manifest or a v2 view.
pub fn read_manifest(archive: &Path) -> Result<PackManifest, PackError> {
    match read_twpack_manifest(archive)? {
        TwpackArchiveManifest::V1(manifest) => Ok(manifest),
        TwpackArchiveManifest::V2(manifest) => Ok(v2_to_legacy_view(manifest)),
    }
}

fn list_entries_with_cli(cli: &Path, archive: &Path) -> Result<Vec<String>, PackError> {
    let out = command(cli)
        .arg("l")
        .arg("-slt")
        .arg(archive)
        .output()
        .map_err(|e| PackError::CliFailed(e.to_string()))?;
    if !out.status.success() {
        return Err(PackError::CliFailed(
            String::from_utf8_lossy(&out.stderr).trim().to_owned(),
        ));
    }
    let text = String::from_utf8_lossy(&out.stdout);
    let mut names = Vec::new();
    let mut in_entries = false;
    for line in text.lines() {
        let line = line.trim();
        if line.starts_with("----------") {
            in_entries = true;
            continue;
        }
        if in_entries && let Some(path) = line.strip_prefix("Path = ") {
            names.push(path.trim().to_owned());
        }
    }
    Ok(names)
}

fn extract_pure_rust(archive: &Path, dest: &Path) -> Result<(), PackError> {
    let mut reader = ArchiveReader::open(archive, Password::empty())?;
    let mut refused: Option<PackError> = None;
    reader.for_each_entries(|entry, data| {
        let name = entry.name().replace('\\', "/");
        if let Err(e) = validate_entry_path(&name) {
            refused = Some(e);
            return Ok(false);
        }
        let target = dest.join(&name);
        if entry.is_directory() {
            std::fs::create_dir_all(&target)?;
            return Ok(true);
        }
        if let Some(parent) = target.parent() {
            std::fs::create_dir_all(parent)?;
        }
        let mut file = std::fs::File::create(&target)?;
        std::io::copy(data, &mut file)?;
        Ok(true)
    })?;
    if let Some(err) = refused {
        return Err(err);
    }
    Ok(())
}

fn extract_validated(archive: &Path, dest: &Path) -> Result<(), PackError> {
    if !archive.is_file() {
        return Err(PackError::other(format!(
            "pack not found: {}",
            archive.display()
        )));
    }
    std::fs::create_dir_all(dest)?;
    if let Some(cli) = sevenz_cli() {
        for name in list_entries_with_cli(&cli, archive)? {
            validate_entry_path(&name)?;
        }
        let out = command(&cli)
            .arg("x")
            .arg("-y")
            .arg(format!("-o{}", dest.display()))
            .arg(archive)
            .output()
            .map_err(|e| PackError::CliFailed(e.to_string()))?;
        if !out.status.success() {
            return Err(PackError::CliFailed(
                String::from_utf8_lossy(&out.stderr).trim().to_owned(),
            ));
        }
        return Ok(());
    }
    extract_pure_rust(archive, dest)
}

fn copy_directory_files(
    src: &Path,
    dst: &Path,
    depth: usize,
    count: &mut usize,
) -> Result<(), PackError> {
    if depth > MAX_DEPTH {
        return Err(PackError::other("pack tree is nested too deeply"));
    }
    if !src.is_dir() {
        return Ok(());
    }
    std::fs::create_dir_all(dst)?;
    let mut entries: Vec<_> = std::fs::read_dir(src)?
        .collect::<Result<Vec<_>, _>>()?
        .into_iter()
        .map(|e| e.path())
        .collect();
    entries.sort();
    for path in entries {
        let Some(name) = path.file_name() else {
            continue;
        };
        let target = dst.join(name);
        if path.is_dir() {
            copy_directory_files(&path, &target, depth + 1, count)?;
        } else if path.is_file() {
            if let Some(parent) = target.parent() {
                std::fs::create_dir_all(parent)?;
            }
            std::fs::copy(&path, &target)?;
            *count += 1;
        }
    }
    Ok(())
}

/// Extracts a v2 archive to a staging directory, reads/decodes the listed
/// root indexes, copies `overrides/minecraft/` to `dest/minecraft/`, and
/// returns the manifest + indexes for download resolution.
pub fn extract_twpack_v2_for_import(
    archive: &Path,
    dest: &Path,
) -> Result<ExtractedTwpackV2, PackError> {
    match detect_twpack_format(archive)? {
        TwpackFormat::V2 => {}
        TwpackFormat::V1 => {
            return Err(PackError::Manifest(
                "expected a v2 .twpack archive, got v1".into(),
            ));
        }
    }
    std::fs::create_dir_all(dest)?;
    let stage = stage_dir();
    std::fs::create_dir_all(&stage)?;
    let result = (|| -> Result<ExtractedTwpackV2, PackError> {
        extract_validated(archive, &stage)?;
        let manifest_bytes = std::fs::read(stage.join(METADATA_JSON))
            .map_err(|_| PackError::MissingManifest(METADATA_JSON))?;
        let manifest = parse_v2_manifest(&manifest_bytes)?;
        let mut indexes = Vec::new();
        for index_name in &manifest.indexes {
            validate_entry_path(index_name)?;
            if index_name.contains('/') || index_name.contains('\\') {
                return Err(PackError::UnsafeEntry(index_name.clone()));
            }
            let index_path = stage.join(index_name);
            let bytes = std::fs::read(&index_path).map_err(|_| {
                PackError::MissingManifest(Box::leak(index_name.clone().into_boxed_str()))
            })?;
            let decoded = decode_json_manifest(index_name, &bytes)?;
            indexes.push(PackContentIndex::from_json_bytes(index_name, &decoded)?);
        }
        let mut packwiz_files = Vec::new();
        if manifest.packwiz_integration {
            for required in ["pack.toml", "index.toml"] {
                if !stage.join(required).is_file() {
                    return Err(PackError::MissingManifest(required));
                }
                packwiz_files.push((required.to_owned(), std::fs::read(stage.join(required))?));
            }
            for folder in ["mods", "resourcepacks", "shaderpacks"] {
                let dir = stage.join(folder);
                if !dir.is_dir() {
                    continue;
                }
                let mut children: Vec<_> = std::fs::read_dir(&dir)?
                    .collect::<Result<Vec<_>, _>>()?
                    .into_iter()
                    .map(|entry| entry.path())
                    .collect();
                children.sort();
                for path in children {
                    let Some(leaf) = path.file_name().map(|n| n.to_string_lossy().to_string())
                    else {
                        continue;
                    };
                    if path.is_file() && leaf.ends_with(".pw.toml") {
                        let rel = format!("{folder}/{leaf}");
                        validate_entry_path(&rel)?;
                        packwiz_files.push((rel, std::fs::read(&path)?));
                    }
                }
            }
        }
        let mut overrides = 0usize;
        copy_directory_files(
            &stage.join(OVERRIDES_PREFIX),
            &dest.join(PAYLOAD_DIR),
            0,
            &mut overrides,
        )?;
        std::fs::create_dir_all(dest.join(PAYLOAD_DIR))?;
        Ok(ExtractedTwpackV2 {
            manifest,
            indexes,
            overrides,
            packwiz_files,
        })
    })();
    let _ = std::fs::remove_dir_all(&stage);
    result
}

/// Extracts an archive with version dispatch. v1 extracts directly as before;
/// v2 restores `overrides/minecraft` and returns the v2 manifest view (use
/// [`import_twpack_v2`] for async index resolution).
pub fn import_twpack(archive: &Path, dest: &Path) -> Result<PackManifest, PackError> {
    match detect_twpack_format(archive)? {
        TwpackFormat::V1 => {
            extract_validated(archive, dest)?;
            let path = dest.join(MANIFEST_FILE);
            if !path.is_file() {
                return Err(PackError::MissingManifest(MANIFEST_FILE));
            }
            let bytes = std::fs::read(&path)?;
            parse_legacy_manifest(&bytes)
        }
        TwpackFormat::V2 => {
            let extracted = extract_twpack_v2_for_import(archive, dest)?;
            Ok(v2_to_legacy_view(extracted.manifest))
        }
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    fn assert_rfc3339_utc(value: &str) {
        assert_eq!(value.len(), 20, "{value}");
        assert!(value.ends_with('Z'), "{value}");
        assert_eq!(&value[4..5], "-");
        assert_eq!(&value[7..8], "-");
        assert_eq!(&value[10..11], "T");
        assert_eq!(&value[13..14], ":");
        assert_eq!(&value[16..17], ":");
        assert!(value.as_bytes()[..4].iter().all(u8::is_ascii_digit));
    }

    fn temp_dir(tag: &str) -> PathBuf {
        static NEXT_TEMP: std::sync::atomic::AtomicU64 = std::sync::atomic::AtomicU64::new(0);
        let seq = NEXT_TEMP.fetch_add(1, std::sync::atomic::Ordering::Relaxed);
        let dir = std::env::temp_dir().join(format!(
            "twpack-{tag}-{}-{seq}-{}",
            std::process::id(),
            std::time::SystemTime::now()
                .duration_since(std::time::UNIX_EPOCH)
                .unwrap_or_default()
                .subsec_nanos()
        ));
        std::fs::create_dir_all(&dir).unwrap();
        dir
    }

    fn fixture_instance(root: &Path) -> PathBuf {
        let instance = root.join("demo");
        for dir in [
            "minecraft/mods",
            "minecraft/config",
            "minecraft/resourcepacks",
            "minecraft/shaderpacks",
            "minecraft/logs",
            "minecraft/crash-reports",
            "minecraft/natives",
            "minecraft/saves",
        ] {
            std::fs::create_dir_all(instance.join(dir)).unwrap();
        }
        std::fs::create_dir_all(instance.join("minecraft/saves/world")).unwrap();
        std::fs::write(instance.join("instance.json"), b"{\"version\":\"26.3\"}").unwrap();
        std::fs::write(instance.join("minecraft/mods/sodium.jar"), b"jar-bytes").unwrap();
        std::fs::write(instance.join("minecraft/config/options.txt"), b"fov:0.5").unwrap();
        std::fs::write(instance.join("minecraft/resourcepacks/pack.zip"), b"rp").unwrap();
        std::fs::write(instance.join("minecraft/shaderpacks/s.zip"), b"sp").unwrap();
        std::fs::write(instance.join("minecraft/saves/world/level.dat"), b"world").unwrap();
        std::fs::write(instance.join("minecraft/logs/latest.log"), b"noise").unwrap();
        std::fs::write(instance.join("minecraft/crash-reports/crash.txt"), b"boom").unwrap();
        std::fs::write(instance.join("minecraft/natives/native.dll"), b"bin").unwrap();
        instance
    }

    #[test]
    fn entry_paths_are_validated_against_traversal() {
        for safe in [
            "metadata.json",
            "twilight-pack.json",
            "overrides/minecraft/mods/sodium.jar",
            "minecraft/",
            "a/b/c.txt",
        ] {
            assert!(validate_entry_path(safe).is_ok(), "{safe} must pass");
        }
        for unsafe_name in [
            "../evil.txt",
            "minecraft/../../evil.txt",
            "/etc/passwd",
            "..\\evil.txt",
            "minecraft\\..\\..\\evil.txt",
            "C:/Windows/system32/evil.dll",
            "C:\\Windows\\evil.dll",
            "",
        ] {
            assert!(
                matches!(
                    validate_entry_path(unsafe_name),
                    Err(PackError::UnsafeEntry(_))
                ),
                "{unsafe_name:?} must be refused"
            );
        }
    }

    #[test]
    fn export_v2_has_plain_uncompressed_metadata_and_indexes() {
        let root = temp_dir("v2-manifest");
        let instance = fixture_instance(&root);
        let dest = root.join("out.twpack");
        let mut manifest = PackManifest::new("Demo Pack", "26.3");
        manifest.loader = Some("fabric".into());
        manifest.loader_version = Some("0.16.9".into());
        manifest.version = Some("1.2.0".into());
        manifest.author = Some("Tester".into());
        manifest.summary = Some("A demo export".into());
        manifest.compatible_java_majors = vec![21];
        let index_json =
            br#"{"schema":"twilight-pack-index-v1","source":"modrinth","kind":"mods","entries":[{"name":"Sodium","filename":"sodium.jar","sha1":"aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa","date_installed":"2026-12-30T16:25:30Z","date_modified":"2026-12-30T16:25:30Z","cdn_url":"https://cdn.modrinth.com/data/x/sodium.jar"}]}"#;
        let v2 = export_twpack_v2(
            &instance,
            &dest,
            build_v2_manifest(&manifest, &TwpackCompressionOptions::default()),
            &[PackJsonManifest {
                stem: "modrinth-mods".into(),
                json: index_json.to_vec(),
            }],
            &["minecraft/mods/sodium.jar".to_owned()],
            &TwpackCompressionOptions::default(),
        )
        .unwrap();
        assert_eq!(v2.format_version, 2);
        assert_eq!(v2.name, "Demo Pack");
        assert_eq!(v2.version, "1.2.0");
        assert_eq!(v2.mc_version, "26.3");
        assert_eq!(v2.loader, "fabric");
        assert_eq!(v2.indexes, vec!["modrinth-mods.json.zst".to_owned()]);
        assert_eq!(v2.compression.method, "LZMA2");
        assert_eq!(v2.compression.level, 5);

        let bytes = read_entry_bytes(&dest, METADATA_JSON).unwrap().unwrap();
        let root_manifest: TwpackManifestV2 = serde_json::from_slice(&bytes).unwrap();
        assert_eq!(root_manifest.format_version, 2);
        assert_eq!(
            root_manifest.created_by,
            format!("TwilightMC/{}", env!("CARGO_PKG_VERSION"))
        );
        assert_eq!(root_manifest.created_at, v2.created_at);
        assert_rfc3339_utc(&root_manifest.created_at);
        let raw_value: serde_json::Value = serde_json::from_slice(&bytes).unwrap();
        assert!(
            raw_value["created_at"].is_string(),
            "created_at must not be a Unix number"
        );
        assert_eq!(root_manifest.indexes, v2.indexes);
        assert_eq!(root_manifest.compatible_java_majors, vec![21]);

        // 7z CLI keeps metadata.json in its own Copy folder, outside the
        // solid LZMA2 payload.
        if let Some(cli) = sevenz_cli() {
            let out = command(&cli)
                .arg("l")
                .arg("-slt")
                .arg(&dest)
                .output()
                .unwrap();
            let text = String::from_utf8_lossy(&out.stdout);
            let block = text
                .split("\n\n")
                .find(|b| b.contains("Path = metadata.json"))
                .expect("metadata block");
            assert!(
                block.contains("Method = Copy") || block.contains("Method = Store"),
                "metadata.json must be uncompressed: {block}"
            );
        }

        // v2 extraction maps overrides and decodes the index.
        let extracted = root.join("extracted");
        let parsed = extract_twpack_v2_for_import(&dest, &extracted).unwrap();
        assert_eq!(parsed.manifest.format_version, 2);
        assert_eq!(parsed.indexes.len(), 1);
        assert_eq!(parsed.indexes[0].entries[0].name, "Sodium");
        assert_rfc3339_utc(&parsed.indexes[0].entries[0].date_installed);
        assert_rfc3339_utc(&parsed.indexes[0].entries[0].date_modified);
        assert_eq!(
            std::fs::read(extracted.join("minecraft/config/options.txt")).unwrap(),
            b"fov:0.5"
        );
        assert!(!extracted.join("minecraft/mods/sodium.jar").exists());
        assert!(!extracted.join("minecraft/logs").exists());
        let _ = std::fs::remove_dir_all(&root);
    }

    #[test]
    fn version_dispatch_routes_v1_v2_and_rejects_unsupported() {
        let root = temp_dir("dispatch");
        // Legacy v1 archive: twilight-pack.json only, no metadata.json.
        let v1 = root.join("legacy.twpack");
        {
            let mut writer = ArchiveWriter::create(&v1).unwrap();
            writer
                .push_archive_entry(
                    ArchiveEntry::new_file(MANIFEST_FILE),
                    Some(
                        serde_json::to_string(&PackManifest::new("Legacy", "1.12.2"))
                            .unwrap()
                            .as_bytes(),
                    ),
                )
                .unwrap();
            writer
                .push_archive_entry(
                    ArchiveEntry::new_file("minecraft/mods/legacy.jar"),
                    Some(b"legacy".as_slice()),
                )
                .unwrap();
            writer.finish().unwrap();
        }
        assert_eq!(detect_twpack_format(&v1).unwrap(), TwpackFormat::V1);
        let v1_out = root.join("v1-out");
        let manifest = import_twpack(&v1, &v1_out).unwrap();
        assert_eq!(manifest.name, "Legacy");
        assert_eq!(
            std::fs::read(v1_out.join("minecraft/mods/legacy.jar")).unwrap(),
            b"legacy"
        );

        // v2 archive.
        let instance = fixture_instance(&root);
        let v2 = root.join("v2.twpack");
        export_twpack(&instance, &v2, PackManifest::new("Modern", "1.21.1")).unwrap();
        assert_eq!(detect_twpack_format(&v2).unwrap(), TwpackFormat::V2);
        match read_twpack_manifest(&v2).unwrap() {
            TwpackArchiveManifest::V2(m) => assert_eq!(m.format_version, 2),
            other => panic!("expected v2 manifest, got {other:?}"),
        }
        let v2_out = root.join("v2-out");
        import_twpack(&v2, &v2_out).unwrap();
        assert!(v2_out.join("minecraft/mods/sodium.jar").is_file());

        // Unsupported format version fails loudly.
        let future = root.join("future.twpack");
        {
            let mut writer = ArchiveWriter::create(&future).unwrap();
            writer
                .push_archive_entry(
                    ArchiveEntry::new_file(METADATA_JSON),
                    Some(br#"{"format_version":99,"name":"Future"}"#.as_slice()),
                )
                .unwrap();
            writer.finish().unwrap();
        }
        let err = detect_twpack_format(&future).unwrap_err();
        assert_eq!(
            err.to_string(),
            "Unsupported .twpack format_version 99; please update TwilightMC."
        );
        let zero = root.join("zero.twpack");
        {
            let mut writer = ArchiveWriter::create(&zero).unwrap();
            writer
                .push_archive_entry(
                    ArchiveEntry::new_file(METADATA_JSON),
                    Some(br#"{"format_version":0}"#.as_slice()),
                )
                .unwrap();
            writer.finish().unwrap();
        }
        assert_eq!(
            detect_twpack_format(&zero).unwrap_err().to_string(),
            "Unsupported .twpack format_version 0; please update TwilightMC."
        );
        let _ = std::fs::remove_dir_all(&root);
    }

    #[test]
    fn import_refuses_a_traversal_entry() {
        let root = temp_dir("slip");
        let evil = root.join("evil.twpack");
        {
            let mut writer = ArchiveWriter::create(&evil).unwrap();
            writer
                .push_archive_entry(
                    ArchiveEntry::new_file(MANIFEST_FILE),
                    Some(
                        serde_json::to_string(&PackManifest::new("Evil", "26.3"))
                            .unwrap()
                            .as_bytes(),
                    ),
                )
                .unwrap();
            writer
                .push_archive_entry(
                    ArchiveEntry::new_file("../pwned.txt"),
                    Some(b"gotcha".as_slice()),
                )
                .unwrap();
            writer.finish().unwrap();
        }
        let out = root.join("extracted");
        let err = import_twpack(&evil, &out).unwrap_err();
        assert!(
            matches!(err, PackError::UnsafeEntry(ref n) if n.contains("pwned.txt")),
            "{err:?}"
        );
        assert!(!root.join("pwned.txt").exists(), "nothing may escape dest");
        let _ = std::fs::remove_dir_all(&root);
    }

    #[test]
    fn round_trip_through_the_7z_cli_when_installed() {
        let Some(_) = sevenz_cli() else {
            return;
        };
        let root = temp_dir("cli-roundtrip");
        let instance = fixture_instance(&root);
        let dest = root.join("out.twpack");
        let mut manifest = PackManifest::new("Demo Pack", "26.3");
        manifest.loader = Some("fabric".into());
        let written = export_twpack_with_options(
            &instance,
            &dest,
            &mut manifest,
            &TwpackCompressionOptions {
                method: CompressionMethod::Lzma2,
                level: 5,
                solid: true,
                ..Default::default()
            },
        )
        .unwrap();
        assert!(!instance.join(METADATA_JSON).exists());
        let read_back = read_manifest(&dest).unwrap();
        assert_eq!(read_back.name, written.name);
        assert_eq!(read_back.minecraft_version, written.minecraft_version);

        let out = root.join("cli-extracted");
        let imported = import_twpack(&dest, &out).unwrap();
        assert_eq!(imported.name, written.name);
        assert_eq!(
            std::fs::read(out.join("minecraft/mods/sodium.jar")).unwrap(),
            b"jar-bytes"
        );
        assert!(!out.join("minecraft/logs").exists());
        let _ = std::fs::remove_dir_all(&root);
    }

    #[test]
    fn cli_import_refuses_a_traversal_entry_when_installed() {
        let Some(_) = sevenz_cli() else {
            return;
        };
        let root = temp_dir("cli-slip");
        let evil = root.join("evil.twpack");
        {
            let mut writer = ArchiveWriter::create(&evil).unwrap();
            writer
                .push_archive_entry(
                    ArchiveEntry::new_file(MANIFEST_FILE),
                    Some(
                        serde_json::to_string(&PackManifest::new("Evil", "26.3"))
                            .unwrap()
                            .as_bytes(),
                    ),
                )
                .unwrap();
            writer
                .push_archive_entry(
                    ArchiveEntry::new_file("../pwned.txt"),
                    Some(b"gotcha".as_slice()),
                )
                .unwrap();
            writer.finish().unwrap();
        }
        let out = root.join("cli-extracted");
        let err = import_twpack(&evil, &out).unwrap_err();
        assert!(matches!(err, PackError::UnsafeEntry(_)), "{err:?}");
        assert!(!root.join("pwned.txt").exists());
        let _ = std::fs::remove_dir_all(&root);
    }

    #[test]
    fn rfc3339_formatter_uses_explicit_utc() {
        assert_eq!(format_rfc3339_utc(0), "1970-01-01T00:00:00Z");
        assert_eq!(format_rfc3339_utc(1_795_178_096), "2026-11-20T12:34:56Z");
        assert_rfc3339_utc(&rfc3339_utc_now());
    }

    #[test]
    fn manifest_schema_and_name_are_enforced() {
        let mut manifest = PackManifest::new("", "26.3");
        assert!(matches!(manifest.validate(), Err(PackError::Manifest(_))));
        manifest.name = "Ok".into();
        manifest.schema = "twilight-pack-v9".into();
        assert!(matches!(manifest.validate(), Err(PackError::Manifest(_))));
        manifest.schema = SCHEMA_V1.into();
        assert!(manifest.validate().is_ok());
        manifest.schema = SCHEMA.into();
        assert!(manifest.validate().is_ok());
    }
}
