//! Clean-room Packwiz support: `pack.toml`, `index.toml`,
//! `mods/*.pw.toml`, `resourcepacks/*.pw.toml` and `shaderpacks/*.pw.toml`.
//!
//! Export writes a Git-friendly directory. Import runs fully in Rust with the
//! shared download URL policy, exact hash verification and an optional safety
//! gate (wired to Modgrade by the desktop app). No Java installer jar is used.

mod error;
mod model;

pub use error::PackwizError;
pub use model::{
    CurseForgeUpdate, IndexEntry, IndexToml, ModrinthUpdate, PACK_FORMAT, PackIndexRef, PackToml,
    PackwizCategory, PackwizDownload, PackwizExportEntry, PackwizExportOptions,
    PackwizExportSummary, PackwizMetafile, PackwizSide, PackwizUpdate,
};

use std::collections::HashSet;
use std::path::{Path, PathBuf};

use sha1::Sha1;
use sha2::{Digest, Sha256, Sha512};

const DEFAULT_MAX_BYTES: usize = 512 * 1024 * 1024;

/// One downloaded file evaluated by the optional safety gate.
#[derive(Debug, Clone, PartialEq, Eq)]
pub struct PackwizSafetyCandidate {
    pub name: String,
    pub filename: String,
    pub sha1: String,
    pub sha256: String,
    pub url: String,
    pub project_id: Option<String>,
    pub version_id: Option<String>,
    pub source: String,
}

/// Optional safety gate callback (wired to Modgrade by the desktop app).
pub type PackwizSafetyGate = dyn Fn(&PackwizSafetyCandidate) -> Result<(), String> + Send + Sync;

/// Import tuning.
#[derive(Debug, Clone, PartialEq, Eq)]
pub struct PackwizImportOptions {
    pub max_file_bytes: usize,
}

impl Default for PackwizImportOptions {
    fn default() -> Self {
        Self {
            max_file_bytes: DEFAULT_MAX_BYTES,
        }
    }
}

/// One installed import row.
#[derive(Debug, Clone, PartialEq, Eq)]
pub struct PackwizImportedFile {
    pub path: String,
    pub name: String,
    pub sha256: String,
    pub source: String,
    pub project_id: Option<String>,
    pub version_id: Option<String>,
}

/// Result of a Packwiz import.
#[derive(Debug, Clone, PartialEq, Eq)]
pub struct PackwizImportReport {
    pub pack: PackToml,
    pub files: Vec<PackwizImportedFile>,
    pub skipped_server_only: usize,
}

/// Rejects absolute paths, drive/UNC prefixes, backslashes, NUL and `..`.
pub fn validate_relative_path(raw: &str) -> Result<PathBuf, PackwizError> {
    let value = raw.trim();
    if value.is_empty()
        || value.contains('\\')
        || value.contains('\0')
        || value.starts_with('/')
        || value.chars().any(char::is_control)
    {
        return Err(PackwizError::UnsafePath(raw.to_owned()));
    }
    let bytes = value.as_bytes();
    if bytes.len() >= 2 && bytes[1] == b':' && bytes[0].is_ascii_alphabetic() {
        return Err(PackwizError::UnsafePath(raw.to_owned()));
    }
    let mut out = PathBuf::new();
    for part in value.split('/') {
        if part.is_empty() || part == "." || part == ".." {
            return Err(PackwizError::UnsafePath(raw.to_owned()));
        }
        if part.contains(':') || part.ends_with('.') || part.ends_with(' ') {
            return Err(PackwizError::UnsafePath(raw.to_owned()));
        }
        out.push(part);
    }
    if out.as_os_str().is_empty() {
        return Err(PackwizError::UnsafePath(raw.to_owned()));
    }
    Ok(out)
}

/// A single filename leaf cannot contain a directory separator.
pub fn validate_leaf_filename(raw: &str) -> Result<String, PackwizError> {
    if raw.is_empty()
        || raw.trim() != raw
        || raw == "."
        || raw == ".."
        || raw.contains(['/', '\\', ':', '\0'])
        || raw.chars().any(char::is_control)
        || raw.ends_with('.')
    {
        return Err(PackwizError::UnsafePath(raw.to_owned()));
    }
    Ok(raw.to_owned())
}

pub fn hash_bytes(format: &str, bytes: &[u8]) -> Result<String, PackwizError> {
    match format.trim().to_ascii_lowercase().as_str() {
        "sha1" => Ok(hex(&Sha1::digest(bytes))),
        "sha256" => Ok(hex(&Sha256::digest(bytes))),
        "sha512" => Ok(hex(&Sha512::digest(bytes))),
        other => Err(PackwizError::Format(format!(
            "unsupported Packwiz hash-format {other:?}"
        ))),
    }
}

fn hex(bytes: &[u8]) -> String {
    const HEX: &[u8; 16] = b"0123456789abcdef";
    let mut out = String::with_capacity(bytes.len() * 2);
    for b in bytes {
        out.push(HEX[(b >> 4) as usize] as char);
        out.push(HEX[(b & 0x0f) as usize] as char);
    }
    out
}

fn verify_hash(
    path: &str,
    format: &str,
    expected: &str,
    bytes: &[u8],
) -> Result<String, PackwizError> {
    let actual = hash_bytes(format, bytes)?;
    if !actual.eq_ignore_ascii_case(expected.trim()) {
        return Err(PackwizError::HashMismatch {
            path: path.to_owned(),
            expected: expected.trim().to_owned(),
            actual,
        });
    }
    Ok(actual)
}

fn sanitize_stem(raw: &str) -> String {
    let mut out = String::new();
    for ch in raw.chars() {
        if ch.is_ascii_alphanumeric() {
            out.push(ch.to_ascii_lowercase());
        } else if !out.ends_with('-') && !out.is_empty() {
            out.push('-');
        }
    }
    let out = out.trim_matches('-').to_owned();
    if out.is_empty() {
        "pack-file".to_owned()
    } else {
        out
    }
}

fn metafile_stem(entry: &PackwizExportEntry) -> String {
    if let Some(update) = &entry.update {
        if let Some(mr) = &update.modrinth
            && !mr.mod_id.trim().is_empty()
        {
            return sanitize_stem(&mr.mod_id);
        }
        if let Some(cf) = &update.curseforge {
            return format!("cf-{}-{}", cf.project_id, cf.file_id);
        }
    }
    let lower = entry.filename.to_ascii_lowercase();
    let trimmed = lower
        .strip_suffix(".disabled")
        .unwrap_or(&lower)
        .strip_suffix(".jar")
        .or_else(|| lower.strip_suffix(".litemod"))
        .or_else(|| lower.strip_suffix(".zip"))
        .unwrap_or(&entry.filename);
    sanitize_stem(trimmed)
}

fn copy_tree(
    base: &Path,
    current: &Path,
    depth: usize,
    out: &mut Vec<(String, PathBuf)>,
) -> Result<(), PackwizError> {
    if depth > 32 {
        return Err(PackwizError::format(
            "override directory is nested too deeply",
        ));
    }
    let mut children: Vec<_> = std::fs::read_dir(current)?
        .collect::<Result<Vec<_>, _>>()?
        .into_iter()
        .map(|entry| entry.path())
        .collect();
    children.sort();
    for path in children {
        let rel = path
            .strip_prefix(base)
            .map_err(|e| PackwizError::format(e.to_string()))?
            .to_string_lossy()
            .replace('\\', "/");
        validate_relative_path(&rel)?;
        if path.is_dir() {
            copy_tree(base, &path, depth + 1, out)?;
        } else if path.is_file() {
            out.push((rel, path));
        }
    }
    Ok(())
}

/// Writes a complete Packwiz directory. `overrides_dir` contents are copied
/// below `overrides/` and listed as plain local files in `index.toml`.
pub fn export_packwiz_directory(
    options: &PackwizExportOptions,
    entries: &[PackwizExportEntry],
    overrides_dir: Option<&Path>,
    out_dir: &Path,
) -> Result<PackwizExportSummary, PackwizError> {
    if options.name.trim().is_empty() {
        return Err(PackwizError::Missing("pack name".into()));
    }
    if options.mc_version.trim().is_empty() {
        return Err(PackwizError::Missing("minecraft version".into()));
    }
    std::fs::create_dir_all(out_dir)?;
    let mut used = HashSet::new();
    let mut index = IndexToml::default();
    let mut metafiles = 0usize;

    for entry in entries {
        let filename = validate_leaf_filename(&entry.filename)?;
        let mut metafile = PackwizMetafile {
            name: if entry.name.trim().is_empty() {
                filename.clone()
            } else {
                entry.name.trim().to_owned()
            },
            filename,
            side: entry.side,
            download: Some(entry.download.clone()),
            update: entry.update.clone(),
        };
        if let Some(download) = &mut metafile.download {
            // Validate URL policy on export too: a generated pack must not
            // carry `file:`/private-network download links.
            twilight_downloader::validate_download_url(&download.url)
                .map_err(PackwizError::format)?;
            download.hash_format = download.hash_format.to_ascii_lowercase();
        }
        let dir = entry.category.dir();
        let stem = metafile_stem(entry);
        let mut leaf = format!("{stem}.pw.toml");
        let mut n = 2;
        while !used.insert(format!("{dir}/{leaf}")) {
            leaf = format!("{stem}-{n}.pw.toml");
            n += 1;
        }
        let rel = format!("{dir}/{leaf}");
        let toml_text = toml::to_string(&metafile)
            .map_err(|e| PackwizError::format(format!("serialize {rel}: {e}")))?;
        let bytes = toml_text.as_bytes();
        let file_path = out_dir.join(&rel);
        if let Some(parent) = file_path.parent() {
            std::fs::create_dir_all(parent)?;
        }
        std::fs::write(&file_path, bytes)?;
        index.files.push(IndexEntry {
            file: rel,
            hash: hash_bytes("sha256", bytes)?,
            metafile: true,
        });
        metafiles += 1;
    }

    let mut override_files = 0usize;
    if let Some(source) = overrides_dir.filter(|path| path.is_dir()) {
        let mut files = Vec::new();
        copy_tree(source, source, 0, &mut files)?;
        for (rel, src) in files {
            let target_rel = format!("overrides/{rel}");
            validate_relative_path(&target_rel)?;
            let dest = out_dir.join(&target_rel);
            if let Some(parent) = dest.parent() {
                std::fs::create_dir_all(parent)?;
            }
            std::fs::copy(&src, &dest)?;
            let bytes = std::fs::read(&dest)?;
            index.files.push(IndexEntry {
                file: target_rel,
                hash: hash_bytes("sha256", &bytes)?,
                metafile: false,
            });
            override_files += 1;
        }
    }

    index.files.sort_by(|a, b| a.file.cmp(&b.file));
    let index_bytes = toml::to_string(&index)
        .map_err(|e| PackwizError::format(format!("serialize index.toml: {e}")))?
        .into_bytes();
    std::fs::write(out_dir.join("index.toml"), &index_bytes)?;
    let index_hash = hash_bytes("sha256", &index_bytes)?;

    let mut pack = PackToml::new(
        options.name.trim(),
        if options.version.trim().is_empty() {
            "1.0.0"
        } else {
            options.version.trim()
        },
        options.mc_version.trim(),
    );
    pack.author = options
        .author
        .as_deref()
        .map(str::trim)
        .filter(|s| !s.is_empty())
        .map(str::to_owned);
    if let Some((loader, version)) = &options.loader {
        let normalized = loader.trim().to_ascii_lowercase();
        let key = match normalized.as_str() {
            "fabric" => "fabric",
            "quilt" => "quilt",
            "forge" => "forge",
            "neoforge" => "neoforge",
            "legacyfabric" | "legacy-fabric" => "legacy-fabric",
            "ornithe" => "ornithe-loader",
            "cleanroom" | "cleanroommc" => "cleanroom",
            "liteloader" => "liteloader",
            other if !other.is_empty() => other,
            _ => "",
        };
        if !key.is_empty() && !version.trim().is_empty() {
            pack.versions
                .insert(key.to_owned(), version.trim().to_owned());
        }
    }
    pack.index.hash = Some(index_hash.clone());
    let pack_text = toml::to_string(&pack)
        .map_err(|e| PackwizError::format(format!("serialize pack.toml: {e}")))?;
    std::fs::write(out_dir.join("pack.toml"), pack_text)?;

    Ok(PackwizExportSummary {
        metafiles,
        override_files,
        index_hash,
    })
}

#[derive(Clone)]
enum PackSource {
    Local(PathBuf),
    Remote(reqwest::Url),
}

impl PackSource {
    fn from_input(input: &str) -> Result<(Self, String, Option<reqwest::Url>), PackwizError> {
        let trimmed = input.trim();
        if trimmed.starts_with("http://") || trimmed.starts_with("https://") {
            twilight_downloader::validate_download_url(trimmed).map_err(|reason| {
                PackwizError::Download {
                    url: trimmed.to_owned(),
                    reason,
                }
            })?;
            let url = reqwest::Url::parse(trimmed)
                .map_err(|e| PackwizError::format(format!("invalid pack URL: {e}")))?;
            let mut base = url.clone();
            let parent_path = url
                .path()
                .rsplit_once('/')
                .map(|(dir, _)| format!("{dir}/"))
                .unwrap_or_else(|| "/".to_owned());
            base.set_path(&parent_path);
            base.set_query(None);
            base.set_fragment(None);
            Ok((Self::Remote(base.clone()), trimmed.to_owned(), Some(base)))
        } else {
            let path = PathBuf::from(trimmed);
            if path.file_name().is_none() {
                return Err(PackwizError::Missing("pack.toml path".into()));
            }
            let parent = path
                .parent()
                .filter(|p| !p.as_os_str().is_empty())
                .unwrap_or_else(|| Path::new("."))
                .to_path_buf();
            Ok((
                Self::Local(parent.canonicalize().unwrap_or(parent)),
                path.to_string_lossy().into_owned(),
                None,
            ))
        }
    }

    fn child(&self, relative: &str) -> Result<ChildSource, PackwizError> {
        let rel = validate_relative_path(relative)?;
        match self {
            Self::Local(base) => Ok(ChildSource::Local(base.join(&rel))),
            Self::Remote(base) => {
                let joined = base
                    .join(relative)
                    .map_err(|e| PackwizError::format(format!("invalid pack URL: {e}")))?;
                twilight_downloader::validate_download_url(joined.as_str()).map_err(|reason| {
                    PackwizError::Download {
                        url: joined.as_str().to_owned(),
                        reason,
                    }
                })?;
                Ok(ChildSource::Remote(joined))
            }
        }
    }
}

enum ChildSource {
    Local(PathBuf),
    Remote(reqwest::Url),
}

impl ChildSource {
    async fn fetch(&self, label: &str, max_bytes: usize) -> Result<Vec<u8>, PackwizError> {
        match self {
            Self::Local(path) => {
                let meta = tokio::fs::metadata(path)
                    .await
                    .map_err(|e| PackwizError::format(format!("cannot read {label}: {e}")))?;
                if meta.len() > max_bytes as u64 {
                    return Err(PackwizError::format(format!(
                        "{label} exceeds the {max_bytes} byte limit"
                    )));
                }
                Ok(tokio::fs::read(path).await?)
            }
            Self::Remote(url) => twilight_downloader::fetch_bytes_following_redirects(
                url.as_str(),
                &[],
                &[],
                max_bytes,
            )
            .await
            .map_err(|e| PackwizError::Download {
                url: url.as_str().to_owned(),
                reason: e.to_string(),
            }),
        }
    }
}

async fn read_root(input: &str, max_bytes: usize) -> Result<(PackSource, Vec<u8>), PackwizError> {
    let (base, label, _) = PackSource::from_input(input)?;
    let bytes = if label.starts_with("http://") || label.starts_with("https://") {
        let url = reqwest::Url::parse(&label)
            .map_err(|e| PackwizError::format(format!("invalid pack URL: {e}")))?;
        ChildSource::Remote(url)
            .fetch("pack.toml", max_bytes)
            .await?
    } else {
        ChildSource::Local(PathBuf::from(&label))
            .fetch("pack.toml", max_bytes)
            .await?
    };
    Ok((base, bytes))
}

/// Imports a local or HTTPS Packwiz pack into `game_dir` (the `minecraft/`
/// directory of the instance). Relative index files and override files are
/// read from the pack directory/source URL.
pub async fn import_packwiz(
    source: &str,
    game_dir: &Path,
    options: &PackwizImportOptions,
    safety: Option<&PackwizSafetyGate>,
) -> Result<PackwizImportReport, PackwizError> {
    let (base, pack_bytes) = read_root(source, 64 * 1024).await?;
    let pack: PackToml = toml::from_str(
        std::str::from_utf8(&pack_bytes)
            .map_err(|e| PackwizError::format(format!("pack.toml is not UTF-8: {e}")))?,
    )
    .map_err(|e| PackwizError::format(format!("invalid pack.toml: {e}")))?;
    if !pack.pack_format.trim().starts_with("packwiz:") {
        return Err(PackwizError::Format(format!(
            "unsupported pack-format {:?}",
            pack.pack_format
        )));
    }
    let index_child = base.child(&pack.index.file)?;
    let index_bytes = index_child
        .fetch("index.toml", options.max_file_bytes)
        .await?;
    if let Some(expected) = pack.index.hash.as_deref().filter(|h| !h.trim().is_empty()) {
        verify_hash(
            &pack.index.file,
            &pack.index.hash_format,
            expected,
            &index_bytes,
        )?;
    }
    let index: IndexToml = toml::from_str(
        std::str::from_utf8(&index_bytes)
            .map_err(|e| PackwizError::format(format!("index.toml is not UTF-8: {e}")))?,
    )
    .map_err(|e| PackwizError::format(format!("invalid index.toml: {e}")))?;

    tokio::fs::create_dir_all(game_dir).await?;
    let mut files = Vec::new();
    let mut skipped_server_only = 0usize;

    for entry in &index.files {
        let entry_rel = validate_relative_path(&entry.file)?;
        let child = base.child(&entry.file)?;
        let bytes = child.fetch(&entry.file, options.max_file_bytes).await?;
        verify_hash(&entry.file, &index.hash_format, &entry.hash, &bytes)?;

        if entry.metafile {
            let meta: PackwizMetafile =
                toml::from_str(std::str::from_utf8(&bytes).map_err(|e| {
                    PackwizError::format(format!("{} is not UTF-8: {e}", entry.file))
                })?)
                .map_err(|e| PackwizError::format(format!("invalid {}: {e}", entry.file)))?;
            if meta.side == PackwizSide::Server {
                skipped_server_only += 1;
                continue;
            }
            let filename = validate_leaf_filename(&meta.filename)?;
            let download = meta.download.as_ref().ok_or_else(|| {
                PackwizError::Missing(format!("download block in {}", entry.file))
            })?;
            twilight_downloader::validate_download_url(&download.url).map_err(|reason| {
                PackwizError::Download {
                    url: download.url.clone(),
                    reason,
                }
            })?;
            let artifact = twilight_downloader::fetch_bytes_following_redirects(
                &download.url,
                &[],
                &[],
                options.max_file_bytes,
            )
            .await
            .map_err(|e| PackwizError::Download {
                url: download.url.clone(),
                reason: e.to_string(),
            })?;
            let actual = verify_hash(
                &meta.filename,
                &download.hash_format,
                &download.hash,
                &artifact,
            )?;
            if let Some(limit) = download.size
                && limit > 0
                && artifact.len() as u64 != limit
            {
                return Err(PackwizError::format(format!(
                    "{} size mismatch: expected {limit}, got {}",
                    meta.filename,
                    artifact.len()
                )));
            }
            let sha1 = hex(&Sha1::digest(&artifact));
            let sha256 = hex(&Sha256::digest(&artifact));
            let (project_id, version_id, source_name) = update_identity(&meta.update);
            let candidate = PackwizSafetyCandidate {
                name: meta.name.clone(),
                filename: meta.filename.clone(),
                sha1,
                sha256: sha256.clone(),
                url: download.url.clone(),
                project_id: project_id.clone(),
                version_id: version_id.clone(),
                source: source_name.clone(),
            };
            if let Some(gate) = safety {
                gate(&candidate).map_err(PackwizError::SafetyBlocked)?;
            }
            let parent_rel = entry_rel
                .parent()
                .map(Path::to_path_buf)
                .unwrap_or_default();
            let target = game_dir.join(parent_rel).join(&filename);
            write_atomic(&target, &artifact).await?;
            files.push(PackwizImportedFile {
                path: format!(
                    "{}/{}",
                    entry_rel
                        .parent()
                        .map(|p| p.to_string_lossy().replace('\\', "/"))
                        .unwrap_or_default(),
                    filename
                )
                .trim_start_matches('/')
                .to_owned(),
                name: meta.name,
                sha256: hash_bytes("sha256", &artifact)
                    .unwrap_or_else(|_| actual.trim().to_owned()),
                source: source_name,
                project_id,
                version_id,
            });
        } else {
            let target_rel = if let Some(rest) = entry
                .file
                .strip_prefix("overrides/minecraft/")
                .or_else(|| entry.file.strip_prefix("overrides/"))
            {
                validate_relative_path(rest)?
            } else {
                validate_relative_path(&entry.file)?
            };
            let sha1 = hex(&Sha1::digest(&bytes));
            let sha256 = hex(&Sha256::digest(&bytes));
            let filename = target_rel
                .file_name()
                .map(|n| n.to_string_lossy().into_owned())
                .unwrap_or_default();
            let candidate = PackwizSafetyCandidate {
                name: filename.clone(),
                filename: filename.clone(),
                sha1,
                sha256: sha256.clone(),
                url: entry.file.clone(),
                project_id: None,
                version_id: None,
                source: "local".to_owned(),
            };
            if let Some(gate) = safety {
                gate(&candidate).map_err(PackwizError::SafetyBlocked)?;
            }
            let target = game_dir.join(&target_rel);
            write_atomic(&target, &bytes).await?;
            files.push(PackwizImportedFile {
                path: target_rel.to_string_lossy().replace('\\', "/"),
                name: filename,
                sha256,
                source: "local".to_owned(),
                project_id: None,
                version_id: None,
            });
        }
    }

    Ok(PackwizImportReport {
        pack,
        files,
        skipped_server_only,
    })
}

fn update_identity(update: &Option<PackwizUpdate>) -> (Option<String>, Option<String>, String) {
    if let Some(update) = update {
        if let Some(mr) = &update.modrinth {
            return (
                Some(mr.mod_id.clone()),
                Some(mr.version.clone()),
                "modrinth".to_owned(),
            );
        }
        if let Some(cf) = &update.curseforge {
            return (
                Some(cf.project_id.to_string()),
                Some(cf.file_id.to_string()),
                "curseforge".to_owned(),
            );
        }
    }
    (None, None, "packwiz".to_owned())
}

async fn write_atomic(target: &Path, bytes: &[u8]) -> Result<(), PackwizError> {
    if let Some(parent) = target.parent() {
        tokio::fs::create_dir_all(parent).await?;
    }
    let tmp = target.with_extension(format!(
        "tw-packwiz-tmp-{}-{}",
        std::process::id(),
        std::time::SystemTime::now()
            .duration_since(std::time::UNIX_EPOCH)
            .unwrap_or_default()
            .as_nanos()
    ));
    tokio::fs::write(&tmp, bytes).await?;
    if tokio::fs::rename(&tmp, target).await.is_err() {
        let _ = tokio::fs::remove_file(target).await;
        if let Err(e) = tokio::fs::rename(&tmp, target).await {
            let _ = tokio::fs::remove_file(&tmp).await;
            return Err(PackwizError::Io(e));
        }
    }
    Ok(())
}

#[cfg(test)]
mod tests {
    use super::*;

    fn temp_dir(tag: &str) -> PathBuf {
        static SEQ: std::sync::atomic::AtomicU64 = std::sync::atomic::AtomicU64::new(0);
        let dir = std::env::temp_dir().join(format!(
            "tw-packwiz-{tag}-{}-{}-{}",
            std::process::id(),
            SEQ.fetch_add(1, std::sync::atomic::Ordering::Relaxed),
            std::time::SystemTime::now()
                .duration_since(std::time::UNIX_EPOCH)
                .unwrap_or_default()
                .subsec_nanos()
        ));
        std::fs::create_dir_all(&dir).unwrap();
        dir
    }

    fn sample_entry() -> PackwizExportEntry {
        PackwizExportEntry {
            category: PackwizCategory::Mods,
            name: "Sodium".into(),
            filename: "sodium.jar".into(),
            side: PackwizSide::Client,
            download: PackwizDownload {
                hash_format: "sha256".into(),
                hash: "a".repeat(64),
                url: "https://cdn.modrinth.com/data/demo/sodium.jar".into(),
                size: Some(42),
            },
            update: Some(PackwizUpdate {
                modrinth: Some(ModrinthUpdate {
                    mod_id: "AANobbMI".into(),
                    version: "abc".into(),
                }),
                curseforge: None,
            }),
        }
    }

    #[test]
    fn pack_index_and_metafile_round_trip() {
        let root = temp_dir("roundtrip");
        let out = root.join("pack");
        let summary = export_packwiz_directory(
            &PackwizExportOptions {
                name: "Demo".into(),
                author: Some("Tester".into()),
                version: "1.2.3".into(),
                mc_version: "1.21.1".into(),
                loader: Some(("fabric".into(), "0.16.9".into())),
            },
            &[sample_entry()],
            None,
            &out,
        )
        .unwrap();
        assert_eq!(summary.metafiles, 1);

        let pack: PackToml =
            toml::from_str(&std::fs::read_to_string(out.join("pack.toml")).unwrap()).unwrap();
        assert_eq!(pack.name, "Demo");
        assert_eq!(
            pack.versions.get("minecraft").map(String::as_str),
            Some("1.21.1")
        );
        assert_eq!(
            pack.versions.get("fabric").map(String::as_str),
            Some("0.16.9")
        );
        assert_eq!(
            pack.index.hash.as_deref(),
            Some(summary.index_hash.as_str())
        );

        let index_bytes = std::fs::read(out.join("index.toml")).unwrap();
        verify_hash(
            "index.toml",
            &pack.index.hash_format,
            pack.index.hash.as_deref().unwrap(),
            &index_bytes,
        )
        .unwrap();
        let index: IndexToml = toml::from_str(std::str::from_utf8(&index_bytes).unwrap()).unwrap();
        assert_eq!(index.files.len(), 1);
        assert_eq!(index.files[0].file, "mods/aanobbmi.pw.toml");
        assert!(index.files[0].metafile);

        let meta: PackwizMetafile =
            toml::from_str(&std::fs::read_to_string(out.join(&index.files[0].file)).unwrap())
                .unwrap();
        assert_eq!(meta.name, "Sodium");
        assert_eq!(meta.filename, "sodium.jar");
        assert_eq!(meta.side, PackwizSide::Client);
        assert_eq!(
            meta.update
                .as_ref()
                .and_then(|u| u.modrinth.as_ref())
                .map(|m| m.mod_id.as_str()),
            Some("AANobbMI")
        );
        let _ = std::fs::remove_dir_all(root);
    }

    #[tokio::test]
    async fn local_pack_import_verifies_hashes_and_override_file() {
        let root = temp_dir("local-import");
        let pack_dir = root.join("pack");
        let overrides_src = root.join("src-overrides");
        std::fs::create_dir_all(overrides_src.join("minecraft/config")).unwrap();
        std::fs::write(overrides_src.join("minecraft/config/options.txt"), b"fov:1").unwrap();
        export_packwiz_directory(
            &PackwizExportOptions {
                name: "Local".into(),
                author: None,
                version: "1.0.0".into(),
                mc_version: "1.20.1".into(),
                loader: None,
            },
            &[],
            Some(&overrides_src),
            &pack_dir,
        )
        .unwrap();

        let game = root.join("game");
        let report = import_packwiz(
            &pack_dir.join("pack.toml").to_string_lossy(),
            &game,
            &PackwizImportOptions::default(),
            None,
        )
        .await
        .unwrap();
        assert_eq!(report.files.len(), 1);
        assert_eq!(
            std::fs::read(game.join("config/options.txt")).unwrap(),
            b"fov:1"
        );
        let _ = std::fs::remove_dir_all(root);
    }

    #[test]
    fn traversal_paths_are_rejected() {
        for bad in [
            "../evil.jar",
            "mods/../../evil.jar",
            "/etc/passwd",
            "C:/Windows/evil.jar",
            "mods\\evil.jar",
            "mods//evil.jar",
            "",
        ] {
            assert!(validate_relative_path(bad).is_err(), "{bad:?}");
            assert!(validate_leaf_filename(bad).is_err(), "{bad:?}");
        }
        assert!(validate_relative_path("mods/sodium.jar").is_ok());
        assert!(validate_leaf_filename("sodium-1.0.jar").is_ok());

        let root = temp_dir("traversal");
        let mut entry = sample_entry();
        entry.filename = "../evil.jar".into();
        let err = export_packwiz_directory(
            &PackwizExportOptions {
                name: "Evil".into(),
                author: None,
                version: "1.0.0".into(),
                mc_version: "1.20.1".into(),
                loader: None,
            },
            &[entry],
            None,
            &root.join("out"),
        )
        .unwrap_err();
        assert!(matches!(err, PackwizError::UnsafePath(_)), "{err:?}");
        let _ = std::fs::remove_dir_all(root);
    }

    #[tokio::test]
    async fn remote_loopback_import_and_safety_gate() {
        const ARTIFACT: &[u8] = b"sodium-jar-payload";
        let root = temp_dir("remote-gate");
        let pack_dir = root.join("pack");
        // Bind first so the metafile carries a reachable loopback artifact URL.
        let listener = tokio::net::TcpListener::bind("127.0.0.1:0").await.unwrap();
        let addr = listener.local_addr().unwrap();
        let artifact_url = format!("http://{addr}/sodium.jar");
        let mut entry = sample_entry();
        entry.download.url = artifact_url.clone();
        entry.download.hash = hash_bytes("sha256", ARTIFACT).unwrap();
        entry.download.size = Some(ARTIFACT.len() as u64);
        export_packwiz_directory(
            &PackwizExportOptions {
                name: "Remote".into(),
                author: None,
                version: "1.0.0".into(),
                mc_version: "1.21.1".into(),
                loader: Some(("fabric".into(), "0.16.9".into())),
            },
            &[entry],
            None,
            &pack_dir,
        )
        .unwrap();
        // Serve the exported directory plus the artifact from the bound port.
        let served = serve_directory_on(listener, &pack_dir, ARTIFACT).await;
        assert_eq!(served, addr);

        let source = format!("http://{addr}/pack.toml");
        let game_blocked = root.join("game-blocked");
        let blocked = import_packwiz(
            &source,
            &game_blocked,
            &PackwizImportOptions::default(),
            Some(&|candidate: &PackwizSafetyCandidate| {
                if candidate.filename == "sodium.jar" {
                    Err("Modgrade blocked this file".to_owned())
                } else {
                    Ok(())
                }
            }),
        )
        .await;
        match blocked {
            Err(PackwizError::SafetyBlocked(reason)) => {
                assert!(reason.contains("Modgrade"), "{reason}")
            }
            other => panic!("expected SafetyBlocked, got {other:?}"),
        }
        assert!(!game_blocked.join("mods/sodium.jar").exists());

        let game = root.join("game");
        let report = import_packwiz(&source, &game, &PackwizImportOptions::default(), None)
            .await
            .unwrap();
        assert_eq!(report.files.len(), 1);
        assert_eq!(report.files[0].source, "modrinth");
        assert_eq!(
            report.files[0].sha256,
            hash_bytes("sha256", ARTIFACT).unwrap()
        );
        assert_eq!(
            std::fs::read(game.join("mods/sodium.jar")).unwrap(),
            ARTIFACT
        );
        let _ = std::fs::remove_dir_all(root);
    }

    async fn serve_directory_on(
        listener: tokio::net::TcpListener,
        dir: &Path,
        artifact: &'static [u8],
    ) -> std::net::SocketAddr {
        use tokio::io::{AsyncReadExt, AsyncWriteExt};
        let addr = listener.local_addr().unwrap();
        let mut routes: std::collections::HashMap<String, Vec<u8>> =
            std::collections::HashMap::new();
        fn collect(
            base: &Path,
            current: &Path,
            routes: &mut std::collections::HashMap<String, Vec<u8>>,
        ) {
            for entry in std::fs::read_dir(current).unwrap() {
                let path = entry.unwrap().path();
                if path.is_dir() {
                    collect(base, &path, routes);
                } else if path.is_file() {
                    let rel = path
                        .strip_prefix(base)
                        .unwrap()
                        .to_string_lossy()
                        .replace('\\', "/");
                    routes.insert(format!("/{rel}"), std::fs::read(&path).unwrap());
                }
            }
        }
        collect(dir, dir, &mut routes);
        routes.insert("/sodium.jar".to_owned(), artifact.to_vec());
        tokio::spawn(async move {
            while let Ok((mut sock, _)) = listener.accept().await {
                let routes = routes.clone();
                tokio::spawn(async move {
                    let mut buf = Vec::new();
                    let mut chunk = [0u8; 4096];
                    let header_end;
                    loop {
                        let n = match sock.read(&mut chunk).await {
                            Ok(0) | Err(_) => return,
                            Ok(n) => n,
                        };
                        buf.extend_from_slice(&chunk[..n]);
                        if let Some(pos) = buf.windows(4).position(|w| w == b"\r\n\r\n") {
                            header_end = pos + 4;
                            break;
                        }
                    }
                    let head = String::from_utf8_lossy(&buf[..header_end]).to_string();
                    let target = head
                        .lines()
                        .next()
                        .unwrap_or_default()
                        .split_whitespace()
                        .nth(1)
                        .unwrap_or_default()
                        .split('?')
                        .next()
                        .unwrap_or_default()
                        .to_owned();
                    let (status, body) = match routes.get(&target) {
                        Some(body) => (200, body.clone()),
                        None => (404, b"not found".to_vec()),
                    };
                    let response = format!(
                        "HTTP/1.1 {status} OK\r\nContent-Length: {}\r\nConnection: close\r\n\r\n",
                        body.len()
                    );
                    let mut full = response.into_bytes();
                    full.extend_from_slice(&body);
                    let _ = sock.write_all(&full).await;
                    let _ = sock.flush().await;
                });
            }
        });
        addr
    }
}
