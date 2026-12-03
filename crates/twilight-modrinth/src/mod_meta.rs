//! Best-effort read-only extraction of human-readable mod metadata from JAR
//! archives, so the launcher can show real mod names (Prism/Freesm-style)
//! instead of raw filenames.
//!
//! Pure-Rust: reuses [`crate::extract_archive`]; no JVM, no `unzip`, no GPL
//! reference code. Priority order for `name`/`version`/`description`:
//!
//! 1. **Fabric** `fabric.mod.json` → `name` (fallback `id`), `version`, `description`
//! 2. **Quilt** `quilt.mod.json` → `quilt_loader.metadata.name` (fallback `quilt_loader.id`), `quilt_loader.version`, `quilt_loader.metadata.description`
//! 3. **NeoForge / Forge (modern)** `META-INF/mods.toml` → `[[mods]]` `displayName` (fallback `modId`), `version`, `description`; `version = "${file.jarVersion}"` resolves from `META-INF/MANIFEST.MF` `Implementation-Version`
//! 4. **Forge (legacy 1.7–1.12)** `mcmod.info` → `name` (fallback `modid`), `version`, `description`
//!
//! Missing/invalid metadata returns `None` fields; callers fall back to a
//! cleaned filename. Nothing is ever a hard error: a weird JAR still lists.

use serde::Deserialize;

/// Human-readable mod metadata extracted from a JAR. Empty/missing strings are
/// normalized to `None`; `name`/`version`/`description` are already trimmed.
#[derive(Debug, Clone, Default, PartialEq, Eq)]
pub struct ModMetadata {
    /// Real title, e.g. `"Fabric API"`. `None` → caller falls back to filename.
    pub name: Option<String>,
    /// Mod version, e.g. `"0.168.0+26.3"`.
    pub version: Option<String>,
    /// Short description, when the metadata provides one.
    pub description: Option<String>,
    /// Minecraft version requirement when cleanly extractable (e.g. Fabric
    /// `depends.minecraft`, `mcmod.info` `mcversion`); `None` = unknown.
    pub mc_version: Option<String>,
}

/// Extracts [`ModMetadata`] from an in-memory JAR. Returns a default
/// (all-`None`) value on any malformed/unknown archive; never panics.
pub fn extract_mod_metadata(jar: &[u8]) -> ModMetadata {
    let Ok(entries) = crate::extract_archive(jar) else {
        return ModMetadata::default();
    };
    let find = |name: &str| {
        entries
            .iter()
            .find(|(entry_name, _)| entry_name.eq_ignore_ascii_case(name))
            .map(|(_, bytes)| bytes.as_slice())
    };

    // 1. Fabric
    if let Some(bytes) = find("fabric.mod.json")
        && let Some(meta) = parse_fabric(bytes)
    {
        return meta;
    }
    // 2. Quilt
    if let Some(bytes) = find("quilt.mod.json")
        && let Some(meta) = parse_quilt(bytes)
    {
        return meta;
    }
    // 3. NeoForge / Forge modern
    if let Some(bytes) = find("META-INF/mods.toml") {
        let manifest = find("META-INF/MANIFEST.MF");
        if let Some(meta) = parse_mods_toml(bytes, manifest) {
            return meta;
        }
    }
    // 4. Legacy Forge
    if let Some(bytes) = find("mcmod.info")
        && let Some(meta) = parse_mcmod_info(bytes)
    {
        return meta;
    }
    ModMetadata::default()
}

fn non_empty(s: Option<String>) -> Option<String> {
    s.and_then(|s| {
        let t = s.trim().to_owned();
        if t.is_empty() { None } else { Some(t) }
    })
}

fn str_field(v: &serde_json::Value, key: &str) -> Option<String> {
    non_empty(v.get(key).and_then(|x| x.as_str()).map(str::to_owned))
}

fn parse_fabric(bytes: &[u8]) -> Option<ModMetadata> {
    let v: serde_json::Value = serde_json::from_slice(bytes).ok()?;
    let name = str_field(&v, "name").or_else(|| str_field(&v, "id"));
    Some(ModMetadata {
        name,
        version: str_field(&v, "version"),
        description: str_field(&v, "description"),
        mc_version: v.get("depends").and_then(|d| str_field(d, "minecraft")),
    })
}

fn parse_quilt(bytes: &[u8]) -> Option<ModMetadata> {
    let v: serde_json::Value = serde_json::from_slice(bytes).ok()?;
    let loader = v.get("quilt_loader")?;
    let metadata = loader.get("metadata");
    let name = metadata
        .and_then(|m| str_field(m, "name"))
        .or_else(|| str_field(loader, "id"));
    let version =
        str_field(loader, "version").or_else(|| metadata.and_then(|m| str_field(m, "version")));
    let description = metadata.and_then(|m| str_field(m, "description"));
    Some(ModMetadata {
        name,
        version,
        description,
        mc_version: None,
    })
}

#[derive(Deserialize, Default)]
struct ModsToml {
    #[serde(default)]
    mods: Vec<TomlMod>,
}

#[derive(Deserialize, Default)]
struct TomlMod {
    #[serde(default, rename = "displayName")]
    display_name: Option<String>,
    #[serde(default, rename = "modId")]
    mod_id: Option<String>,
    #[serde(default)]
    version: Option<String>,
    #[serde(default)]
    description: Option<String>,
}

fn parse_mods_toml(bytes: &[u8], manifest: Option<&[u8]>) -> Option<ModMetadata> {
    let text = std::str::from_utf8(bytes).ok()?;
    let doc: ModsToml = toml::from_str(text).ok()?;
    let entry = doc.mods.into_iter().next()?;
    let name = non_empty(entry.display_name).or_else(|| non_empty(entry.mod_id));
    let mut version = non_empty(entry.version);
    if version.as_deref() == Some("${file.jarVersion}") {
        version = manifest.and_then(manifest_implementation_version);
    }
    Some(ModMetadata {
        name,
        version,
        description: non_empty(entry.description),
        mc_version: None,
    })
}

/// `META-INF/MANIFEST.MF` `Implementation-Version` (or `Specification-Version`),
/// case-insensitive key, trimmed value.
fn manifest_implementation_version(bytes: &[u8]) -> Option<String> {
    let text = String::from_utf8_lossy(bytes);
    let mut result = None;
    for line in text.lines() {
        let line = line.trim_end_matches('\r');
        if let Some((key, value)) = line.split_once(':') {
            let key = key.trim();
            if key.eq_ignore_ascii_case("Implementation-Version")
                || key.eq_ignore_ascii_case("Specification-Version")
            {
                // Implementation-Version wins over Specification-Version
                if key.eq_ignore_ascii_case("Implementation-Version") {
                    return non_empty(Some(value.trim().to_owned()));
                }
                result = non_empty(Some(value.trim().to_owned()));
            }
        }
    }
    result
}

fn parse_mcmod_info(bytes: &[u8]) -> Option<ModMetadata> {
    let v: serde_json::Value = serde_json::from_slice(bytes).ok()?;
    let list = if v.is_array() {
        v.as_array()?
    } else if let Some(mods) = v.get("mods").and_then(|m| m.as_array()) {
        mods
    } else {
        // old `{ "modinfo": {...}, "mods": [...] }` form
        return v
            .get("modinfo")
            .and_then(|mi| parse_mcmod_info(mi.to_string().as_bytes()));
    };
    let first = list.first()?;
    let name = str_field(first, "name").or_else(|| str_field(first, "modid"));
    Some(ModMetadata {
        name,
        version: str_field(first, "version"),
        description: str_field(first, "description"),
        mc_version: str_field(first, "mcversion"),
    })
}

#[cfg(test)]
mod tests {
    use super::*;

    fn zip_stored(entries: &[(&str, &[u8])]) -> Vec<u8> {
        // minimal stored ZIP builder for hermetic tests
        let mut out = Vec::new();
        let mut central = Vec::new();
        for (name, data) in entries {
            let name = name.as_bytes();
            let crc = crc32(data);
            let local_offset = out.len() as u32;
            // local file header
            out.extend_from_slice(&0x04034b50u32.to_le_bytes());
            out.extend_from_slice(&20u16.to_le_bytes()); // version
            out.extend_from_slice(&0u16.to_le_bytes()); // flags
            out.extend_from_slice(&0u16.to_le_bytes()); // method stored
            out.extend_from_slice(&0u16.to_le_bytes()); // time
            out.extend_from_slice(&0u16.to_le_bytes()); // date
            out.extend_from_slice(&crc.to_le_bytes());
            out.extend_from_slice(&(data.len() as u32).to_le_bytes());
            out.extend_from_slice(&(data.len() as u32).to_le_bytes());
            out.extend_from_slice(&(name.len() as u16).to_le_bytes());
            out.extend_from_slice(&0u16.to_le_bytes()); // extra len
            out.extend_from_slice(name);
            out.extend_from_slice(data);
            // central directory entry
            central.extend_from_slice(&0x02014b50u32.to_le_bytes());
            central.extend_from_slice(&20u16.to_le_bytes()); // version made by
            central.extend_from_slice(&20u16.to_le_bytes()); // version needed
            central.extend_from_slice(&0u16.to_le_bytes()); // flags
            central.extend_from_slice(&0u16.to_le_bytes()); // method
            central.extend_from_slice(&0u16.to_le_bytes()); // time
            central.extend_from_slice(&0u16.to_le_bytes()); // date
            central.extend_from_slice(&crc.to_le_bytes());
            central.extend_from_slice(&(data.len() as u32).to_le_bytes());
            central.extend_from_slice(&(data.len() as u32).to_le_bytes());
            central.extend_from_slice(&(name.len() as u16).to_le_bytes());
            central.extend_from_slice(&0u16.to_le_bytes()); // extra
            central.extend_from_slice(&0u16.to_le_bytes()); // comment
            central.extend_from_slice(&0u16.to_le_bytes()); // disk
            central.extend_from_slice(&0u16.to_le_bytes()); // internal attrs
            central.extend_from_slice(&0u32.to_le_bytes()); // external attrs
            central.extend_from_slice(&local_offset.to_le_bytes());
            central.extend_from_slice(name);
        }
        let cd_offset = out.len() as u32;
        let cd_size = central.len() as u32;
        out.extend_from_slice(&central);
        // end of central directory
        out.extend_from_slice(&0x06054b50u32.to_le_bytes());
        out.extend_from_slice(&0u16.to_le_bytes()); // disk num
        out.extend_from_slice(&0u16.to_le_bytes()); // disk w/ cd
        out.extend_from_slice(&(entries.len() as u16).to_le_bytes());
        out.extend_from_slice(&(entries.len() as u16).to_le_bytes());
        out.extend_from_slice(&cd_size.to_le_bytes());
        out.extend_from_slice(&cd_offset.to_le_bytes());
        out.extend_from_slice(&0u16.to_le_bytes()); // comment len
        out
    }

    fn crc32(data: &[u8]) -> u32 {
        let mut crc = 0xFFFFFFFFu32;
        for &b in data {
            crc ^= b as u32;
            for _ in 0..8 {
                crc = if crc & 1 != 0 {
                    (crc >> 1) ^ 0xEDB88320
                } else {
                    crc >> 1
                };
            }
        }
        !crc
    }

    #[test]
    fn fabric_mod_json_name_version_description() {
        let jar = zip_stored(&[(
            "fabric.mod.json",
            br#"{"id":"fabric-api","name":"Fabric API","version":"0.168.0+26.3","description":"APIs."}"#,
        )]);
        let m = extract_mod_metadata(&jar);
        assert_eq!(m.name.as_deref(), Some("Fabric API"));
        assert_eq!(m.version.as_deref(), Some("0.168.0+26.3"));
        assert_eq!(m.description.as_deref(), Some("APIs."));
    }

    #[test]
    fn fabric_falls_back_to_id_when_name_missing() {
        let jar = zip_stored(&[("fabric.mod.json", br#"{"id":"hotwire","version":"1.0"}"#)]);
        let m = extract_mod_metadata(&jar);
        assert_eq!(m.name.as_deref(), Some("hotwire"));
        assert_eq!(m.version.as_deref(), Some("1.0"));
    }

    #[test]
    fn quilt_mod_json_metadata_name_and_version() {
        let jar = zip_stored(&[(
            "quilt.mod.json",
            br#"{"schema_version":1,"quilt_loader":{"id":"quilt_example","version":"2.3.4","metadata":{"name":"Quilt Example","description":"hi"}}}"#,
        )]);
        let m = extract_mod_metadata(&jar);
        assert_eq!(m.name.as_deref(), Some("Quilt Example"));
        assert_eq!(m.version.as_deref(), Some("2.3.4"));
        assert_eq!(m.description.as_deref(), Some("hi"));
    }

    #[test]
    fn neoforge_mods_toml_display_name_version_description() {
        let toml = br#"
modLoader="javafml"
loaderVersion="[1,)"

[[mods]]
modId="examplemod"
displayName="Example Mod"
version="1.2.3"
description="A test mod."
"#;
        let jar = zip_stored(&[("META-INF/mods.toml", toml)]);
        let m = extract_mod_metadata(&jar);
        assert_eq!(m.name.as_deref(), Some("Example Mod"));
        assert_eq!(m.version.as_deref(), Some("1.2.3"));
        assert_eq!(m.description.as_deref(), Some("A test mod."));
    }

    #[test]
    fn forge_mods_toml_jarversion_resolves_from_manifest() {
        let toml = br#"[[mods]]
modId="x"
displayName="X"
version="${file.jarVersion}"
"#;
        let manifest = b"Manifest-Version: 1.0\r\nImplementation-Version: 4.5.6\r\n\r\n";
        let jar = zip_stored(&[
            ("META-INF/mods.toml", toml),
            ("META-INF/MANIFEST.MF", manifest),
        ]);
        let m = extract_mod_metadata(&jar);
        assert_eq!(m.name.as_deref(), Some("X"));
        assert_eq!(m.version.as_deref(), Some("4.5.6"));
    }

    #[test]
    fn legacy_mcmod_info_name_version() {
        let info =
            br#"[{"modid":"legacy","name":"Legacy Mod","version":"1.7.10","description":"old"}]"#;
        let jar = zip_stored(&[("mcmod.info", info)]);
        let m = extract_mod_metadata(&jar);
        assert_eq!(m.name.as_deref(), Some("Legacy Mod"));
        assert_eq!(m.version.as_deref(), Some("1.7.10"));
        assert_eq!(m.description.as_deref(), Some("old"));
    }

    #[test]
    fn unknown_or_invalid_jar_is_default() {
        assert_eq!(extract_mod_metadata(b"not a zip"), ModMetadata::default());
        let jar = zip_stored(&[("fabric.mod.json", b"not json")]);
        assert_eq!(extract_mod_metadata(&jar), ModMetadata::default());
    }
}
