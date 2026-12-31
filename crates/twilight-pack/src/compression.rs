use std::io::Cursor;

use serde::{Deserialize, Serialize};

use crate::PackError;

/// Outer 7z compression methods supported by `.twpack` v2.
#[derive(Debug, Clone, Copy, PartialEq, Eq, Hash, Serialize, Deserialize, Default)]
pub enum CompressionMethod {
    #[default]
    #[serde(rename = "LZMA2")]
    Lzma2,
    #[serde(rename = "LZMA")]
    Lzma,
    #[serde(rename = "PPMd")]
    Ppmd,
    #[serde(rename = "BZip2")]
    BZip2,
    #[serde(rename = "Deflate")]
    Deflate,
    #[serde(rename = "Copy")]
    Copy,
}

impl CompressionMethod {
    pub const fn as_7z(self) -> &'static str {
        match self {
            Self::Lzma2 => "LZMA2",
            Self::Lzma => "LZMA",
            Self::Ppmd => "PPMd",
            Self::BZip2 => "BZip2",
            Self::Deflate => "Deflate",
            Self::Copy => "Copy",
        }
    }

    pub fn parse(value: &str) -> Result<Self, PackError> {
        match value.trim().to_ascii_lowercase().as_str() {
            "lzma2" => Ok(Self::Lzma2),
            "lzma" => Ok(Self::Lzma),
            "ppmd" => Ok(Self::Ppmd),
            "bzip2" => Ok(Self::BZip2),
            "deflate" => Ok(Self::Deflate),
            "copy" | "store" => Ok(Self::Copy),
            other => Err(PackError::other(format!(
                "unsupported 7z compression method {other:?}"
            ))),
        }
    }
}

/// Full outer 7z compression settings. Defaults match the milestone spec:
/// LZMA2, level 5 (Normal), automatic dictionary/word/threads, solid on.
#[derive(Debug, Clone, PartialEq, Eq, Serialize, Deserialize)]
#[serde(rename_all = "snake_case", default)]
pub struct TwpackCompressionOptions {
    pub method: CompressionMethod,
    pub level: u8,
    pub dict_size: Option<String>,
    pub word_size: Option<u32>,
    pub solid: bool,
    pub threads: Option<u32>,
}

impl Default for TwpackCompressionOptions {
    fn default() -> Self {
        Self {
            method: CompressionMethod::Lzma2,
            level: 5,
            dict_size: None,
            word_size: None,
            solid: true,
            threads: None,
        }
    }
}

impl TwpackCompressionOptions {
    pub fn validate(&self) -> Result<(), PackError> {
        if self.level > 9 {
            return Err(PackError::other(format!(
                "compression level {} is outside 0..=9",
                self.level
            )));
        }
        if let Some(dict) = self.dict_size.as_deref().map(str::trim)
            && (dict.is_empty() || !dict.chars().all(|c| c.is_ascii_alphanumeric() || c == '.'))
        {
            return Err(PackError::other(format!(
                "invalid 7z dictionary size {dict:?}"
            )));
        }
        if self.word_size == Some(0) {
            return Err(PackError::other("word size must be non-zero"));
        }
        Ok(())
    }

    /// Exact flags handed to the `7z` CLI. `method` selects `-m0=...`,
    /// `level` `-mx=...`, optional dictionary/word `-md=`/`-mfb=`, solid
    /// `-ms=on|off`, and threads `-mmt=<n>` (Auto = `on`).
    pub fn cli_flags(&self) -> Vec<String> {
        let mut flags = vec![
            "-t7z".to_owned(),
            format!("-m0={}", self.method.as_7z()),
            format!("-mx={}", self.level),
        ];
        if let Some(dict) = self
            .dict_size
            .as_deref()
            .map(str::trim)
            .filter(|d| !d.is_empty())
        {
            flags.push(format!("-md={dict}"));
        }
        if let Some(word) = self.word_size {
            flags.push(format!("-mfb={word}"));
        }
        flags.push(if self.solid {
            "-ms=on".to_owned()
        } else {
            "-ms=off".to_owned()
        });
        flags.push(match self.threads {
            Some(0) | None => "-mmt=on".to_owned(),
            Some(n) => format!("-mmt={n}"),
        });
        flags
    }

    pub fn info(&self) -> TwpackCompressionInfo {
        TwpackCompressionInfo {
            method: self.method.as_7z().to_owned(),
            level: self.level,
            dict_size: self.dict_size.clone(),
            word_size: self.word_size,
            solid: self.solid,
            threads: self.threads,
        }
    }
}

/// Serializable compression block stored in root `metadata.json`.
#[derive(Debug, Clone, PartialEq, Eq, Serialize, Deserialize)]
pub struct TwpackCompressionInfo {
    pub method: String,
    pub level: u8,
    pub dict_size: Option<String>,
    pub word_size: Option<u32>,
    pub solid: bool,
    pub threads: Option<u32>,
}

/// Encodes a JSON manifest as `.json.zst` only when compression makes it
/// smaller; otherwise the plain `.json` bytes are returned untouched.
pub fn encode_json_manifest(stem: &str, raw_json: &[u8]) -> Result<(String, Vec<u8>), PackError> {
    let stem = stem
        .trim()
        .trim_end_matches(".json")
        .trim_end_matches(".zst");
    if stem.is_empty()
        || stem.contains('/')
        || stem.contains('\\')
        || stem.contains("..")
        || stem.contains(':')
    {
        return Err(PackError::UnsafeEntry(stem.to_owned()));
    }
    let compressed = zstd::stream::encode_all(Cursor::new(raw_json), 3);
    if let Ok(bytes) = compressed
        && bytes.len() < raw_json.len()
    {
        return Ok((format!("{stem}.json.zst"), bytes));
    }
    Ok((format!("{stem}.json"), raw_json.to_vec()))
}

/// Reads a plain `.json` or a zstd `.json.zst` manifest.
pub fn decode_json_manifest(filename: &str, bytes: &[u8]) -> Result<Vec<u8>, PackError> {
    if filename.to_ascii_lowercase().ends_with(".json.zst") {
        zstd::stream::decode_all(Cursor::new(bytes))
            .map_err(|e| PackError::Manifest(format!("cannot decompress {filename}: {e}")))
    } else {
        Ok(bytes.to_vec())
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn zstd_json_round_trip() {
        let raw = br#"{
          "entries": [
            {"name":"Sodium","filename":"sodium-0.6.0.jar","sha1":"aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa"},
            {"name":"Lithium","filename":"lithium-0.12.0.jar","sha1":"bbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbb"}
          ]
        }"#;
        let (name, bytes) = encode_json_manifest("modrinth-mods", raw).unwrap();
        assert_eq!(name, "modrinth-mods.json.zst");
        assert!(bytes.len() < raw.len());
        let decoded = decode_json_manifest(&name, &bytes).unwrap();
        assert_eq!(decoded, raw);
    }

    #[test]
    fn incompressible_tiny_json_stays_plain() {
        let raw = br#"{"a":1}"#;
        let (name, bytes) = encode_json_manifest("tiny", raw).unwrap();
        assert_eq!(name, "tiny.json");
        assert_eq!(bytes, raw);
    }

    #[test]
    fn compression_cli_flags_cover_methods_levels_solid_and_threads() {
        for (method, token) in [
            (CompressionMethod::Lzma2, "LZMA2"),
            (CompressionMethod::Lzma, "LZMA"),
            (CompressionMethod::Ppmd, "PPMd"),
            (CompressionMethod::BZip2, "BZip2"),
            (CompressionMethod::Deflate, "Deflate"),
            (CompressionMethod::Copy, "Copy"),
        ] {
            let opts = TwpackCompressionOptions {
                method,
                level: 9,
                dict_size: Some("64m".into()),
                word_size: Some(64),
                solid: true,
                threads: Some(4),
            };
            let flags = opts.cli_flags();
            assert!(flags.contains(&"-t7z".to_owned()));
            assert!(flags.contains(&format!("-m0={token}")), "{flags:?}");
            assert!(flags.contains(&"-mx=9".to_owned()));
            assert!(flags.contains(&"-md=64m".to_owned()));
            assert!(flags.contains(&"-mfb=64".to_owned()));
            assert!(flags.contains(&"-ms=on".to_owned()));
            assert!(flags.contains(&"-mmt=4".to_owned()));
        }
        for level in 0..=9u8 {
            let opts = TwpackCompressionOptions {
                level,
                solid: false,
                threads: None,
                ..Default::default()
            };
            let flags = opts.cli_flags();
            assert!(flags.contains(&format!("-mx={level}")));
            assert!(flags.contains(&"-ms=off".to_owned()));
            assert!(flags.contains(&"-mmt=on".to_owned()));
        }
        let defaults = TwpackCompressionOptions::default();
        assert_eq!(defaults.method, CompressionMethod::Lzma2);
        assert_eq!(defaults.level, 5);
        assert!(defaults.solid);
        assert!(defaults.dict_size.is_none());
        assert!(defaults.word_size.is_none());
        assert!(defaults.threads.is_none());
    }
}
