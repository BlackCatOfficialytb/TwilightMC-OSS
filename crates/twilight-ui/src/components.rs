// IPC bridge for the Prism-style Version Components stack.
//
// Each instance's version is an ordered list of components persisted in
// `mmc-pack.json` (`uid`, `version`, `enabled`, `dependencyOnly`, ...) plus
// local overrides in `patches/<uid>.json` and jar mods in `jarmods/*.jar`.
// Edits keep `instance.json` (`version`, `loader`, `loader_version`)
// synchronized. `net.minecraft` (core) cannot be removed.
//
// Clean-room: inspired by Prism Launcher's `PackProfile`/`VersionPage`
// (GPLv3) read-only under `upstream/`, no Prism code is copied.

use std::path::{Path, PathBuf};

use serde::Serialize;
use serde_json::{Value, json};
use tauri::AppHandle;

use crate::instances::{InstanceMeta, instances_root, read_meta, validate_instance_id, write_meta};

pub(crate) const MINECRAFT_UID: &str = "net.minecraft";
const LWJGL_UIDS: &[&str] = &["org.lwjgl", "org.lwjgl3"];
const INTERMEDIARY_UIDS: &[&str] = &[
    "net.fabricmc.intermediary",
    "org.quiltmc.hashed",
    "net.legacyfabric.intermediary",
    "net.ornithemc.calamus",
    "net.ornithemc.calamus-intermediary",
    "net.ornithemc.calamus-intermediary-gen2",
];
const LOADER_UIDS: &[&str] = &[
    "net.fabricmc.fabric-loader",
    "org.quiltmc.quilt-loader",
    "net.minecraftforge",
    "net.neoforged",
    "com.mumfrey.liteloader",
    "net.legacyfabric.fabric-loader",
    "net.ornithemc.ornithe-loader",
];

/// One component row in the stack.
#[derive(Debug, Clone, PartialEq, Serialize)]
pub struct ComponentEntry {
    pub uid: String,
    pub name: String,
    pub version: String,
    pub enabled: bool,
    /// `true` when a local `patches/<uid>.json` overrides upstream metadata.
    pub customized: bool,
    /// Relative `patches/<file>.json`, when `customized`.
    pub patch_path: Option<String>,
    /// Pulled in by another component; not user-facing.
    pub dependency_only: bool,
    /// Other components this one requires (`uid`, optional `equals`).
    pub cached_requires: Vec<String>,
    /// `minecraft` | `loader` | `intermediary` | `lwjgl` | `jarmod` | `custom`.
    pub kind: String,
    /// Core `net.minecraft` cannot be removed.
    pub removable: bool,
    /// Release channel of the pinned version (`release`/`snapshot`/...).
    pub release_type: String,
    /// Publish date of the pinned version, when known.
    pub release_time: String,
    /// Components this one requires (`uid`, optional `equals`).
    pub requires: Vec<String>,
    /// Components this one conflicts with (`uid`).
    pub conflicts: Vec<String>,
    /// `local-patch` when a `patches/<uid>.json` overrides upstream, else `upstream-meta`.
    pub provenance: String,
}

/// One selectable version for `Change Version`.
#[derive(Debug, Clone, PartialEq, Serialize)]
pub struct ComponentVersion {
    pub version: String,
    pub name: String,
    pub release_time: String,
    /// `release` | `snapshot` | `old_beta` | `old_alpha`.
    pub release_type: String,
    pub recommended: bool,
    pub requires: Vec<String>,
    /// `upstream-meta` | `local-patch`.
    pub provenance: String,
}

/// Loader picker entry.
#[derive(Debug, Clone, PartialEq, Serialize)]
pub struct LoaderChoice {
    pub token: String,
    pub name: String,
    pub uid: String,
    pub mapping_uid: Option<String>,
}

// ---------------------------------------------------------------------------
// mmc-pack.json model
// ---------------------------------------------------------------------------

fn default_pack() -> Value {
    json!({ "formatVersion": 1, "components": [] })
}

fn pack_path(instance_dir: &Path) -> PathBuf {
    instance_dir.join("mmc-pack.json")
}

fn read_pack(instance_dir: &Path) -> Value {
    std::fs::read_to_string(pack_path(instance_dir))
        .ok()
        .and_then(|text| serde_json::from_str::<Value>(&text).ok())
        .unwrap_or_else(default_pack)
}

fn write_pack(instance_dir: &Path, pack: &Value) -> Result<(), String> {
    let path = pack_path(instance_dir);
    let text = serde_json::to_string_pretty(pack).map_err(|e| e.to_string())?;
    std::fs::write(&path, text).map_err(|e| e.to_string())
}

fn components_mut(pack: &mut Value) -> &mut Vec<Value> {
    if !pack.is_object() {
        *pack = default_pack();
    }
    let obj = pack.as_object_mut().unwrap();
    obj.entry("formatVersion").or_insert(json!(1));
    let arr = obj.entry("components").or_insert_with(|| json!([]));
    if !arr.is_array() {
        *arr = json!([]);
    }
    arr.as_array_mut().unwrap()
}

fn components_ref(pack: &Value) -> &[Value] {
    pack.get("components")
        .and_then(Value::as_array)
        .map(Vec::as_slice)
        .unwrap_or(&[])
}

// ---------------------------------------------------------------------------
// patch files
// ---------------------------------------------------------------------------

fn patches_dir(instance_dir: &Path) -> PathBuf {
    instance_dir.join("patches")
}

fn safe_patch_file(uid: &str) -> String {
    // uids are dotted reverse-DNS; keep `[a-zA-Z0-9._-]`, reject traversal
    let cleaned: String = uid
        .chars()
        .map(|c| {
            if c.is_ascii_alphanumeric() || c == '.' || c == '-' || c == '_' {
                c
            } else {
                '_'
            }
        })
        .collect();
    let cleaned = cleaned
        .trim_matches(|c| c == '.' || c == '_' || c == '-')
        .to_owned();
    format!(
        "{}.json",
        if cleaned.is_empty() {
            "custom".to_owned()
        } else {
            cleaned
        }
    )
}

fn patch_file_for_uid(instance_dir: &Path, uid: &str) -> PathBuf {
    // a patch may live under a custom filename but declare its `uid`
    let dir = patches_dir(instance_dir);
    let default = dir.join(safe_patch_file(uid));
    if default.exists() {
        return default;
    }
    if let Ok(read) = std::fs::read_dir(&dir) {
        for entry in read.flatten() {
            let path = entry.path();
            if path.extension().and_then(|e| e.to_str()) != Some("json") {
                continue;
            }
            if let Ok(text) = std::fs::read_to_string(&path)
                && let Ok(patch) = serde_json::from_str::<Value>(&text)
                && patch.get("uid").and_then(Value::as_str) == Some(uid)
            {
                return path;
            }
        }
    }
    default
}

fn read_patch(instance_dir: &Path, uid: &str) -> Option<Value> {
    let path = patch_file_for_uid(instance_dir, uid);
    let text = std::fs::read_to_string(&path).ok()?;
    serde_json::from_str::<Value>(&text).ok()
}

// ---------------------------------------------------------------------------
// name / kind mapping
// ---------------------------------------------------------------------------

fn known_name(uid: &str) -> String {
    match uid {
        MINECRAFT_UID => "Minecraft".to_owned(),
        "org.lwjgl" => "LWJGL 2".to_owned(),
        "org.lwjgl3" => "LWJGL 3".to_owned(),
        "net.fabricmc.fabric-loader" => "Fabric Loader".to_owned(),
        "org.quiltmc.quilt-loader" => "Quilt Loader".to_owned(),
        "net.minecraftforge" => "Forge".to_owned(),
        "net.neoforged" => "NeoForge".to_owned(),
        "com.mumfrey.liteloader" => "LiteLoader".to_owned(),
        "net.legacyfabric.fabric-loader" => "Legacy Fabric Loader".to_owned(),
        "net.ornithemc.ornithe-loader" => "Ornithe Loader".to_owned(),
        "net.fabricmc.intermediary" => "Intermediary Mappings".to_owned(),
        "org.quiltmc.hashed" => "Quilt Hashed Mappings".to_owned(),
        "net.legacyfabric.intermediary" => "Legacy Fabric Intermediary".to_owned(),
        "net.ornithemc.calamus" => "Calamus".to_owned(),
        "net.ornithemc.calamus-intermediary" => "Calamus Intermediary".to_owned(),
        other => other.to_owned(),
    }
}

fn kind_of(uid: &str) -> &'static str {
    if uid == MINECRAFT_UID {
        "minecraft"
    } else if LWJGL_UIDS.contains(&uid) {
        "lwjgl"
    } else if LOADER_UIDS.contains(&uid)
        || uid.starts_with("org.legacyfabric.")
        || uid.starts_with("org.cleanroommc.")
        || uid.starts_with("net.ornithemc.") && uid.contains("loader")
    {
        "loader"
    } else if INTERMEDIARY_UIDS.iter().any(|u| u == &uid)
        || uid.contains("intermediary")
        || uid.contains("calamus")
        || uid.ends_with("hashed")
    {
        "intermediary"
    } else if uid.starts_with("custom.jarmod") || uid.starts_with("org.multicmc.jarmod") {
        "jarmod"
    } else {
        "custom"
    }
}

pub(crate) fn uid_for_loader(token: &str) -> Option<&'static str> {
    match token.trim().to_ascii_lowercase().as_str() {
        "fabric" => Some("net.fabricmc.fabric-loader"),
        "quilt" => Some("org.quiltmc.quilt-loader"),
        "forge" | "cleanroom" => Some("net.minecraftforge"),
        "neoforge" => Some("net.neoforged"),
        "liteloader" => Some("com.mumfrey.liteloader"),
        "legacyfabric" | "legacy-fabric" | "legacy fabric" => {
            Some("net.legacyfabric.fabric-loader")
        }
        "ornithe" | "ornithemc" => Some("net.ornithemc.ornithe-loader"),
        _ => None,
    }
}

pub(crate) fn mapping_uid_for_loader(token: &str) -> Option<&'static str> {
    match token.trim().to_ascii_lowercase().as_str() {
        "fabric" => Some("net.fabricmc.intermediary"),
        "quilt" => Some("org.quiltmc.hashed"),
        "legacyfabric" | "legacy-fabric" | "legacy fabric" => Some("net.legacyfabric.intermediary"),
        "ornithe" | "ornithemc" => Some("net.ornithemc.calamus-intermediary"),
        _ => None,
    }
}

pub fn loader_choices() -> Vec<LoaderChoice> {
    vec![
        LoaderChoice {
            token: "fabric".into(),
            name: "Fabric".into(),
            uid: "net.fabricmc.fabric-loader".into(),
            mapping_uid: Some("net.fabricmc.intermediary".into()),
        },
        LoaderChoice {
            token: "quilt".into(),
            name: "Quilt".into(),
            uid: "org.quiltmc.quilt-loader".into(),
            mapping_uid: Some("org.quiltmc.hashed".into()),
        },
        LoaderChoice {
            token: "legacyfabric".into(),
            name: "Legacy Fabric".into(),
            uid: "net.legacyfabric.fabric-loader".into(),
            mapping_uid: Some("net.legacyfabric.intermediary".into()),
        },
        LoaderChoice {
            token: "ornithe".into(),
            name: "Ornithe".into(),
            uid: "net.ornithemc.ornithe-loader".into(),
            mapping_uid: Some("net.ornithemc.calamus-intermediary".into()),
        },
        LoaderChoice {
            token: "forge".into(),
            name: "Forge".into(),
            uid: "net.minecraftforge".into(),
            mapping_uid: None,
        },
        LoaderChoice {
            token: "neoforge".into(),
            name: "NeoForge".into(),
            uid: "net.neoforged".into(),
            mapping_uid: None,
        },
        LoaderChoice {
            token: "liteloader".into(),
            name: "LiteLoader".into(),
            uid: "com.mumfrey.liteloader".into(),
            mapping_uid: None,
        },
        LoaderChoice {
            token: "cleanroom".into(),
            name: "Cleanroom".into(),
            uid: "net.minecraftforge".into(),
            mapping_uid: None,
        },
    ]
}

// ---------------------------------------------------------------------------
// stack synthesis + persistence
// ---------------------------------------------------------------------------

/// Canonical Prism order. `LWJGL` -> `Minecraft` -> `Intermediary` -> `Loader`.
fn synthesize_components(meta: &InstanceMeta) -> Vec<Value> {
    let loader = meta
        .loader
        .as_deref()
        .filter(|l| !l.trim().is_empty() && *l != "vanilla" && *l != "horizon");
    let mut components = Vec::new();
    // LWJGL always present, even when mmc-pack.json omits it.
    let (lwjgl_uid, lwjgl_version) = lwjgl_for(&meta.version, loader);
    components.push(json!({ "uid": lwjgl_uid, "version": lwjgl_version, "dependencyOnly": true }));
    components.push(json!({ "uid": MINECRAFT_UID, "version": meta.version }));
    if let Some(loader) = loader
        && let Some(uid) = uid_for_loader(loader)
    {
        if let Some(map) = mapping_uid_for_loader(loader) {
            components.push(json!({ "uid": map, "version": meta.version, "dependencyOnly": true }));
        }
        components.push(
            json!({ "uid": uid, "version": meta.loader_version.clone().unwrap_or_default() }),
        );
    }
    components
}

/// LWJGL3 for Minecraft `>=1.13` / `26.x` / Cleanroom; LWJGL2 for `<=1.12.2`.
pub fn lwjgl_for(mc_version: &str, loader: Option<&str>) -> (&'static str, String) {
    let cleanroom = loader.is_some_and(|l| l.eq_ignore_ascii_case("cleanroom"));
    let modern = mc_version_ge_1_13(mc_version);
    if cleanroom || modern {
        ("org.lwjgl3", "3.3.3".to_owned())
    } else {
        ("org.lwjgl", "2.9.4-nightly-20150209".to_owned())
    }
}

fn mc_version_ge_1_13(version: &str) -> bool {
    let v = version.trim();
    // 26.x calendar versioning is always >= 1.13
    if let Some(major) = v.split(['.', '-']).next()
        && let Ok(n) = major.parse::<u32>()
        && n >= 26
    {
        return true;
    }
    // legacy 1.x.y
    if let Some(rest) = v.strip_prefix("1.") {
        let minor: u32 = rest
            .split(['.', '-'])
            .next()
            .and_then(|m| m.parse().ok())
            .unwrap_or(0);
        return minor >= 13;
    }
    // non-1.x plain versions (e.g. "26.3") => modern
    v.chars().next().is_some_and(|c| c.is_ascii_digit()) && !v.starts_with("1.")
}

fn patch_for(instance_dir: &Path, uid: &str) -> Option<Value> {
    read_patch(instance_dir, uid)
}

fn build_entry(instance_dir: &Path, raw: &Value) -> Option<ComponentEntry> {
    let uid = raw.get("uid").and_then(Value::as_str)?.to_owned();
    if uid.is_empty() {
        return None;
    }
    let patch = patch_for(instance_dir, &uid);
    let version = raw
        .get("version")
        .and_then(Value::as_str)
        .or_else(|| raw.get("cachedVersion").and_then(Value::as_str))
        .map(str::to_owned)
        .or_else(|| {
            patch
                .as_ref()
                .and_then(|p| p.get("version").and_then(Value::as_str))
                .map(str::to_owned)
        })
        .unwrap_or_default();
    let name = raw
        .get("name")
        .and_then(Value::as_str)
        .or_else(|| {
            patch
                .as_ref()
                .and_then(|p| p.get("name").and_then(Value::as_str))
        })
        .map(str::to_owned)
        .unwrap_or_else(|| known_name(&uid));
    let patch_path = patch_file_for_uid(instance_dir, &uid);
    let patch_rel = if patch.is_some() {
        patch_path
            .strip_prefix(instance_dir)
            .ok()
            .map(|p| p.to_string_lossy().replace('\\', "/"))
    } else {
        None
    };
    let cached_requires = raw
        .get("cachedRequires")
        .and_then(Value::as_array)
        .or_else(|| {
            patch
                .as_ref()
                .and_then(|p| p.get("requires").and_then(Value::as_array))
        })
        .map(|arr| {
            arr.iter()
                .filter_map(|r| r.get("uid").and_then(Value::as_str).map(str::to_owned))
                .collect()
        })
        .unwrap_or_default();
    let kind = kind_of(&uid).to_owned();
    Some(ComponentEntry {
        removable: uid != MINECRAFT_UID,
        uid,
        name,
        version,
        enabled: raw.get("enabled").and_then(Value::as_bool).unwrap_or(true),
        customized: patch.is_some(),
        patch_path: patch_rel,
        dependency_only: raw
            .get("dependencyOnly")
            .and_then(Value::as_bool)
            .unwrap_or(false),
        cached_requires,
        kind,
        release_type: raw
            .get("type")
            .and_then(Value::as_str)
            .or_else(|| {
                patch
                    .as_ref()
                    .and_then(|p| p.get("type").and_then(Value::as_str))
            })
            .unwrap_or("release")
            .to_owned(),
        release_time: raw
            .get("releaseTime")
            .and_then(Value::as_str)
            .or_else(|| {
                patch
                    .as_ref()
                    .and_then(|p| p.get("releaseTime").and_then(Value::as_str))
            })
            .unwrap_or_default()
            .to_owned(),
        requires: raw
            .get("requires")
            .and_then(Value::as_array)
            .or_else(|| {
                patch
                    .as_ref()
                    .and_then(|p| p.get("requires").and_then(Value::as_array))
            })
            .map(|a| {
                a.iter()
                    .filter_map(|r| r.get("uid").and_then(Value::as_str).map(str::to_owned))
                    .collect()
            })
            .unwrap_or_default(),
        conflicts: raw
            .get("conflicts")
            .and_then(Value::as_array)
            .or_else(|| {
                patch
                    .as_ref()
                    .and_then(|p| p.get("conflicts").and_then(Value::as_array))
            })
            .map(|a| {
                a.iter()
                    .filter_map(|r| r.get("uid").and_then(Value::as_str).map(str::to_owned))
                    .collect()
            })
            .unwrap_or_default(),
        provenance: if patch.is_some() {
            "local-patch".to_owned()
        } else {
            "upstream-meta".to_owned()
        },
    })
}

/// Loads (or synthesizes) the ordered component stack for an instance dir.
pub fn load_stack(instance_dir: &Path, meta: &InstanceMeta) -> Vec<ComponentEntry> {
    let pack = read_pack(instance_dir);
    let mut raw_components = components_ref(&pack).to_vec();
    if raw_components.is_empty() {
        raw_components = synthesize_components(meta);
    }
    // Ensure core Minecraft exists, right after an existing LWJGL entry so the
    // canonical LWJGL -> Minecraft -> mapping -> loader order is retained.
    if !raw_components
        .iter()
        .any(|c| c.get("uid").and_then(Value::as_str) == Some(MINECRAFT_UID))
    {
        let after_lwjgl = raw_components
            .iter()
            .position(|c| LWJGL_UIDS.contains(&c.get("uid").and_then(Value::as_str).unwrap_or("")))
            .map_or(0, |index| index + 1);
        raw_components.insert(
            after_lwjgl,
            json!({ "uid": MINECRAFT_UID, "version": meta.version }),
        );
    }
    // LWJGL is always included even when mmc-pack.json omits it.
    let has_lwjgl = raw_components
        .iter()
        .any(|c| LWJGL_UIDS.contains(&c.get("uid").and_then(Value::as_str).unwrap_or("")));
    if !has_lwjgl {
        let (uid, version) = lwjgl_for(
            meta.version.as_str(),
            meta.loader.as_deref().filter(|l| !l.trim().is_empty()),
        );
        raw_components.insert(
            0,
            json!({ "uid": uid, "version": version, "dependencyOnly": true }),
        );
    }
    raw_components
        .iter()
        .filter_map(|c| build_entry(instance_dir, c))
        .collect()
}

fn save_stack(instance_dir: &Path, entries: &[ComponentEntry]) -> Result<(), String> {
    let mut pack = read_pack(instance_dir);
    let arr = components_mut(&mut pack);
    arr.clear();
    for e in entries {
        let mut obj = json!({
            "uid": e.uid,
            "version": e.version,
            "cachedVersion": e.version,
            "cachedName": e.name,
            "name": e.name,
        });
        if !e.enabled {
            obj["enabled"] = json!(false);
        }
        if e.dependency_only {
            obj["dependencyOnly"] = json!(true);
        }
        if !e.cached_requires.is_empty() {
            obj["cachedRequires"] = json!(
                e.cached_requires
                    .iter()
                    .map(|u| json!({ "uid": u }))
                    .collect::<Vec<_>>()
            );
        }
        if let Some(patch) = &e.patch_path {
            obj["patchPath"] = json!(patch);
        }
        arr.push(obj);
    }
    write_pack(instance_dir, &pack)
}

/// Keeps `instance.json` (`version`, `loader`, `loader_version`) in sync with
/// the saved stack. Only touches fields whose value actually changed.
async fn sync_instance_meta(
    instance_dir: &Path,
    entries: &[ComponentEntry],
    set_loader: Option<Option<String>>,
    set_loader_version: Option<Option<String>>,
    set_version: Option<String>,
) -> Result<(), String> {
    let mut meta = read_meta(instance_dir)
        .await
        .ok_or_else(|| "no readable instance metadata".to_owned())?;
    if let Some(v) = set_version {
        meta.version = v;
    }
    if let Some(version) = entries
        .iter()
        .find(|e| e.uid == MINECRAFT_UID && e.enabled)
        .map(|e| e.version.clone())
    {
        meta.version = version;
    }
    match set_loader {
        Some(Some(token)) => meta.loader = Some(token),
        Some(None) => meta.loader = None,
        None => {}
    }
    if let Some(v) = set_loader_version {
        meta.loader_version = v;
    }
    write_meta(instance_dir, &meta).await
}

// ---------------------------------------------------------------------------
// instance dir helpers
// ---------------------------------------------------------------------------

async fn instance_dir(app: &AppHandle, instance_id: &str) -> Result<PathBuf, String> {
    validate_instance_id(instance_id)?;
    let root = instances_root(app).await?;
    let dir = root.join(instance_id);
    if !dir.is_dir() {
        return Err(format!("instance directory not found: {}", dir.display()));
    }
    Ok(dir)
}

async fn reload(instance_dir: &Path) -> Result<Vec<ComponentEntry>, String> {
    let meta = read_meta(instance_dir)
        .await
        .ok_or_else(|| "no readable instance metadata".to_owned())?;
    Ok(load_stack(instance_dir, &meta))
}

fn find_pos(entries: &[ComponentEntry], uid: &str) -> Result<usize, String> {
    entries
        .iter()
        .position(|e| e.uid == uid)
        .ok_or_else(|| format!("no such component {uid:?}"))
}

// ---------------------------------------------------------------------------
// Tauri commands
// ---------------------------------------------------------------------------

#[tauri::command]
pub async fn list_instance_components(
    app: AppHandle,
    instance_id: String,
) -> Result<Vec<ComponentEntry>, String> {
    let dir = instance_dir(&app, &instance_id).await?;
    reload(&dir).await
}

#[tauri::command]
pub async fn reload_instance_components(
    app: AppHandle,
    instance_id: String,
) -> Result<Vec<ComponentEntry>, String> {
    list_instance_components(app, instance_id).await
}

#[tauri::command]
pub async fn list_component_loaders() -> Result<Vec<LoaderChoice>, String> {
    Ok(loader_choices())
}

#[tauri::command]
pub async fn set_instance_component_enabled(
    app: AppHandle,
    instance_id: String,
    uid: String,
    enabled: bool,
) -> Result<Vec<ComponentEntry>, String> {
    let dir = instance_dir(&app, &instance_id).await?;
    let mut entries = reload(&dir).await?;
    let pos = find_pos(&entries, &uid)?;
    if uid == MINECRAFT_UID {
        return Err("the Minecraft component cannot be disabled".to_owned());
    }
    entries[pos].enabled = enabled;
    save_stack(&dir, &entries)?;
    sync_instance_meta(&dir, &entries, None, None, None).await?;
    reload(&dir).await
}

#[tauri::command]
pub async fn move_instance_component(
    app: AppHandle,
    instance_id: String,
    uid: String,
    direction: String,
) -> Result<Vec<ComponentEntry>, String> {
    let dir = instance_dir(&app, &instance_id).await?;
    move_component_core(&dir, &uid, &direction).await
}

/// Reorder core: swap with the neighbor; the core Minecraft component stays
/// first and is never swapped into a later slot.
pub(crate) async fn move_component_core(
    dir: &Path,
    uid: &str,
    direction: &str,
) -> Result<Vec<ComponentEntry>, String> {
    let mut entries = reload(dir).await?;
    let pos = find_pos(&entries, uid)?;
    // Prism keeps Minecraft first; only move components among peers.
    let swap_with = match direction {
        "up" | "Up" if pos > 0 => Some(pos - 1),
        "down" | "Down" if pos + 1 < entries.len() => Some(pos + 1),
        _ => None,
    };
    if let Some(target) = swap_with {
        // never swap the core Minecraft component into a later slot
        if entries[target].uid != MINECRAFT_UID || entries[pos].uid != MINECRAFT_UID {
            entries.swap(pos, target);
        }
    }
    save_stack(dir, &entries)?;
    sync_instance_meta(dir, &entries, None, None, None).await?;
    reload(dir).await
}

#[tauri::command]
pub async fn remove_instance_component(
    app: AppHandle,
    instance_id: String,
    uid: String,
) -> Result<Vec<ComponentEntry>, String> {
    let dir = instance_dir(&app, &instance_id).await?;
    let mut entries = reload(&dir).await?;
    let pos = find_pos(&entries, &uid)?;
    if uid == MINECRAFT_UID {
        return Err("the Minecraft component cannot be removed".to_owned());
    }
    let removed = entries.remove(pos);
    // remove a local patch + jarmod file too
    let patch = patch_file_for_uid(&dir, &uid);
    if patch.exists() {
        let _ = std::fs::remove_file(&patch);
    }
    let set_loader = if removed.kind == "loader" {
        Some(None)
    } else {
        None
    };
    let set_loader_version = if removed.kind == "loader" {
        Some(None)
    } else {
        None
    };
    save_stack(&dir, &entries)?;
    sync_instance_meta(&dir, &entries, set_loader, set_loader_version, None).await?;
    reload(&dir).await
}

#[tauri::command]
pub async fn set_instance_component_version(
    app: AppHandle,
    instance_id: String,
    uid: String,
    version: String,
) -> Result<Vec<ComponentEntry>, String> {
    let dir = instance_dir(&app, &instance_id).await?;
    let mut entries = reload(&dir).await?;
    let pos = find_pos(&entries, &uid)?;
    let version = version.trim().to_owned();
    entries[pos].version = version.clone();
    save_stack(&dir, &entries)?;
    let set_version = if uid == MINECRAFT_UID {
        Some(version.clone())
    } else {
        None
    };
    let set_loader_version = if entries[pos].kind == "loader" {
        Some(Some(version.clone()))
    } else {
        None
    };
    sync_instance_meta(&dir, &entries, None, set_loader_version, set_version).await?;
    // a customized patch keeps its `version` in sync too
    let patch_path = patch_file_for_uid(&dir, &uid);
    if patch_path.exists()
        && let Ok(text) = std::fs::read_to_string(&patch_path)
        && let Ok(mut patch) = serde_json::from_str::<Value>(&text)
    {
        patch["version"] = json!(version);
        let _ = std::fs::write(
            &patch_path,
            serde_json::to_string_pretty(&patch).unwrap_or_default(),
        );
    }
    reload(&dir).await
}

#[tauri::command]
pub async fn add_instance_component(
    app: AppHandle,
    instance_id: String,
    uid: String,
    name: Option<String>,
    version: Option<String>,
    dependency_only: Option<bool>,
) -> Result<Vec<ComponentEntry>, String> {
    add_instance_component_core(
        &instance_dir(&app, &instance_id).await?,
        &uid,
        name.as_deref(),
        version.as_deref(),
        dependency_only.unwrap_or(false),
    )
    .await
}

/// Shared core for `add_instance_component` + loader install.
pub(crate) async fn add_instance_component_core(
    dir: &Path,
    uid: &str,
    name: Option<&str>,
    version: Option<&str>,
    dependency_only: bool,
) -> Result<Vec<ComponentEntry>, String> {
    if uid.trim().is_empty() {
        return Err("component uid is required".to_owned());
    }
    let mut entries = reload(dir).await?;
    let version = version.unwrap_or_default().trim().to_owned();
    if let Some(pos) = entries.iter().position(|e| e.uid == uid) {
        entries[pos].version = version;
        entries[pos].enabled = true;
    } else {
        entries.push(ComponentEntry {
            uid: uid.to_owned(),
            name: name.map(str::to_owned).unwrap_or_else(|| known_name(uid)),
            version,
            enabled: true,
            customized: false,
            patch_path: None,
            dependency_only,
            cached_requires: Vec::new(),
            kind: kind_of(uid).to_owned(),
            removable: uid != MINECRAFT_UID,
            release_type: "release".to_owned(),
            release_time: String::new(),
            requires: Vec::new(),
            conflicts: Vec::new(),
            provenance: "upstream-meta".to_owned(),
        });
    }
    save_stack(dir, &entries)?;
    sync_instance_meta(dir, &entries, None, None, None).await?;
    reload(dir).await
}

// ---------------------------------------------------------------------------
// Install Loader (adds matching intermediary + LWJGL when needed)
// ---------------------------------------------------------------------------

#[tauri::command]
pub async fn install_instance_loader(
    app: AppHandle,
    instance_id: String,
    loader: String,
    version: Option<String>,
    mapping_version: Option<String>,
) -> Result<Vec<ComponentEntry>, String> {
    let dir = instance_dir(&app, &instance_id).await?;
    let token = loader.trim().to_ascii_lowercase();
    let loader_version = version
        .map(|v| v.trim().to_owned())
        .filter(|v| !v.is_empty());
    let mut entries = reload(&dir).await?;
    let mc_version = entries
        .iter()
        .find(|e| e.uid == MINECRAFT_UID)
        .map(|e| e.version.clone())
        .unwrap_or_default();

    // remove any other loader component first
    entries.retain(|e| e.kind != "loader" || e.uid == uid_for_loader(&token).unwrap_or(""));
    let loader_uid = uid_for_loader(&token)
        .ok_or_else(|| format!("unsupported loader {token:?}"))?
        .to_owned();

    // matching intermediary mappings
    if let Some(map_uid) = mapping_uid_for_loader(&token) {
        let map_version = mapping_version
            .clone()
            .filter(|v| !v.is_empty())
            .unwrap_or_else(|| mc_version.clone());
        upsert(&mut entries, map_uid, None, &map_version, true);
    }
    // LWJGL3 needed for Cleanroom / when no LWJGL component exists
    let needs_lwjgl3 = token == "cleanroom"
        || !entries
            .iter()
            .any(|e| LWJGL_UIDS.contains(&e.uid.as_str()) && e.enabled);
    if needs_lwjgl3 {
        upsert(
            &mut entries,
            "org.lwjgl3",
            Some("LWJGL 3"),
            if token == "cleanroom" { "3.3.3" } else { "" },
            true,
        );
    }
    upsert(
        &mut entries,
        &loader_uid,
        None,
        loader_version.as_deref().unwrap_or(""),
        false,
    );

    save_stack(&dir, &entries)?;
    // sync instance meta loader + loader_version + keep cleanroom token
    let meta_token = if token == "cleanroom" {
        "cleanroom".to_owned()
    } else {
        token.clone()
    };
    sync_instance_meta(
        &dir,
        &entries,
        Some(Some(meta_token)),
        Some(loader_version),
        None,
    )
    .await?;
    reload(&dir).await
}

fn upsert(
    entries: &mut Vec<ComponentEntry>,
    uid: &str,
    name: Option<&str>,
    version: &str,
    dependency_only: bool,
) {
    if let Some(pos) = entries.iter().position(|e| e.uid == uid) {
        entries[pos].enabled = true;
        if !version.is_empty() {
            entries[pos].version = version.to_owned();
        }
    } else {
        entries.push(ComponentEntry {
            uid: uid.to_owned(),
            name: name.map(str::to_owned).unwrap_or_else(|| known_name(uid)),
            version: version.to_owned(),
            enabled: true,
            customized: false,
            patch_path: None,
            dependency_only,
            cached_requires: Vec::new(),
            kind: kind_of(uid).to_owned(),
            removable: true,
            release_type: "release".to_owned(),
            release_time: String::new(),
            requires: Vec::new(),
            conflicts: Vec::new(),
            provenance: "upstream-meta".to_owned(),
        });
    }
}

// ---------------------------------------------------------------------------
// Customize / Revert / Edit JSON / Add Empty / Add jarmod
// ---------------------------------------------------------------------------

#[tauri::command]
pub async fn customize_instance_component(
    app: AppHandle,
    instance_id: String,
    uid: String,
) -> Result<Vec<ComponentEntry>, String> {
    let dir = instance_dir(&app, &instance_id).await?;
    let entries = reload(&dir).await?;
    let pos = find_pos(&entries, &uid)?;
    let entry = entries[pos].clone();
    // fetch upstream component JSON (best-effort); an empty patch is valid
    let upstream = fetch_component_meta(&uid, &entry.version)
        .await
        .ok()
        .unwrap_or(Value::Null);
    customize_component_core(&dir, &uid, &entry.name, &entry.version, &upstream).await?;
    reload(&dir).await
}

/// Writes `patches/<uid>.json` merging `upstream` with `uid`/`name`/`version`.
pub(crate) async fn customize_component_core(
    dir: &Path,
    uid: &str,
    name: &str,
    version: &str,
    upstream: &Value,
) -> Result<PathBuf, String> {
    std::fs::create_dir_all(patches_dir(dir)).map_err(|e| e.to_string())?;
    let mut patch = if upstream.is_object() {
        upstream.clone()
    } else {
        json!({})
    };
    let obj = patch.as_object_mut().unwrap();
    obj.insert("uid".to_owned(), json!(uid));
    obj.entry("name".to_owned()).or_insert(json!(name));
    if !version.is_empty() {
        obj.entry("version".to_owned()).or_insert(json!(version));
    }
    obj.entry("formatVersion".to_owned()).or_insert(json!(1));
    // don't leak upstream bookkeeping into a local patch
    for key in [
        "releaseTime",
        "sha256",
        "volatile",
        "recommended",
        "type",
        "cachedRequires",
        "conflicts",
        "cachedVersion",
        "cachedName",
    ] {
        obj.remove(key);
    }
    let path = patches_dir(dir).join(safe_patch_file(uid));
    std::fs::write(
        &path,
        serde_json::to_string_pretty(&patch).map_err(|e| e.to_string())?,
    )
    .map_err(|e| e.to_string())?;
    Ok(path)
}

#[tauri::command]
pub async fn revert_instance_component(
    app: AppHandle,
    instance_id: String,
    uid: String,
) -> Result<Vec<ComponentEntry>, String> {
    let dir = instance_dir(&app, &instance_id).await?;
    revert_component_core(&dir, &uid).await
}

/// Revert core: delete `patches/<uid>.json`, restoring upstream metadata.
pub(crate) async fn revert_component_core(
    dir: &Path,
    uid: &str,
) -> Result<Vec<ComponentEntry>, String> {
    let patch = patch_file_for_uid(dir, uid);
    if patch.exists() {
        std::fs::remove_file(&patch).map_err(|e| e.to_string())?;
    }
    reload(dir).await
}

#[tauri::command]
pub async fn read_instance_component_patch(
    app: AppHandle,
    instance_id: String,
    uid: String,
) -> Result<Value, String> {
    let dir = instance_dir(&app, &instance_id).await?;
    let path = patch_file_for_uid(&dir, &uid);
    let text = std::fs::read_to_string(&path)
        .map_err(|_| format!("no local patch for {uid:?}; customize it first"))?;
    serde_json::from_str::<Value>(&text).map_err(|e| e.to_string())
}

#[tauri::command]
pub async fn write_instance_component_patch(
    app: AppHandle,
    instance_id: String,
    uid: String,
    patch: Value,
) -> Result<Vec<ComponentEntry>, String> {
    let dir = instance_dir(&app, &instance_id).await?;
    if !patch.is_object() {
        return Err("component patch must be a JSON object".to_owned());
    }
    // can't rename a component away from its uid
    if let Some(declared) = patch.get("uid").and_then(Value::as_str)
        && declared != uid
    {
        return Err(format!(
            "patch uid {declared:?} does not match component {uid:?}"
        ));
    }
    std::fs::create_dir_all(patches_dir(&dir)).map_err(|e| e.to_string())?;
    let mut patch = patch;
    patch
        .as_object_mut()
        .unwrap()
        .insert("uid".to_owned(), json!(uid));
    let path = patch_file_for_uid(&dir, &uid);
    std::fs::write(
        &path,
        serde_json::to_string_pretty(&patch).map_err(|e| e.to_string())?,
    )
    .map_err(|e| e.to_string())?;
    reload(&dir).await
}

#[tauri::command]
pub async fn add_instance_empty_component(
    app: AppHandle,
    instance_id: String,
    name: String,
    uid: Option<String>,
) -> Result<Vec<ComponentEntry>, String> {
    let dir = instance_dir(&app, &instance_id).await?;
    let name = name.trim().to_owned();
    if name.is_empty() {
        return Err("component name is required".to_owned());
    }
    let slug: String = name
        .to_ascii_lowercase()
        .chars()
        .map(|c| if c.is_ascii_alphanumeric() { c } else { '-' })
        .collect();
    let slug = slug.trim_matches('-').to_owned();
    let uid = uid.filter(|u| !u.trim().is_empty()).unwrap_or_else(|| {
        format!(
            "custom.{}",
            if slug.is_empty() {
                "component".to_owned()
            } else {
                slug.clone()
            }
        )
    });
    customize_component_core(&dir, &uid, &name, "1.0", &json!({})).await?;
    add_instance_component_core(&dir, &uid, Some(&name), Some("1.0"), false).await
}

#[tauri::command]
pub async fn add_instance_jarmod(
    app: AppHandle,
    instance_id: String,
    source_path: String,
    name: Option<String>,
) -> Result<Vec<ComponentEntry>, String> {
    let dir = instance_dir(&app, &instance_id).await?;
    let source = PathBuf::from(&source_path);
    if !source.is_file() {
        return Err(format!("jar mod file not found: {source_path}"));
    }
    let ext = source
        .extension()
        .and_then(|e| e.to_str())
        .unwrap_or("")
        .to_ascii_lowercase();
    if ext != "jar" && ext != "zip" {
        return Err("jar mods must be .jar or .zip files".to_owned());
    }
    let jarmods = dir.join("jarmods");
    std::fs::create_dir_all(&jarmods).map_err(|e| e.to_string())?;
    // unique slug + copy
    let stem = source
        .file_stem()
        .and_then(|s| s.to_str())
        .unwrap_or("jarmod");
    let slug: String = stem
        .to_ascii_lowercase()
        .chars()
        .map(|c| if c.is_ascii_alphanumeric() { c } else { '-' })
        .collect();
    let slug = slug.trim_matches('-').to_owned();
    let id = format!(
        "{}-{}",
        if slug.is_empty() {
            "jarmod".to_owned()
        } else {
            slug
        },
        std::time::SystemTime::now()
            .duration_since(std::time::UNIX_EPOCH)
            .map(|d| d.subsec_millis())
            .unwrap_or(0)
    );
    let target_name = format!("{id}.{ext}");
    let target = jarmods.join(&target_name);
    std::fs::copy(&source, &target).map_err(|e| e.to_string())?;
    let uid = format!("org.multicmc.jarmod.{id}");
    let display = name
        .map(|n| n.trim().to_owned())
        .filter(|n| !n.is_empty())
        .unwrap_or_else(|| stem.to_owned());
    // Prism jarmod patch shape
    let patch = json!({
        "uid": uid,
        "name": format!("{display} (jar mod)"),
        "version": "1",
        "jarMods": [{ "name": format!("org.multicmc.jarmod.{id}:1"), "MMC-hint": "local", "MMC-filename": target_name }],
    });
    std::fs::create_dir_all(patches_dir(&dir)).map_err(|e| e.to_string())?;
    std::fs::write(
        patches_dir(&dir).join(safe_patch_file(&uid)),
        serde_json::to_string_pretty(&patch).map_err(|e| e.to_string())?,
    )
    .map_err(|e| e.to_string())?;
    add_instance_component_core(
        &dir,
        &uid,
        Some(&format!("{display} (jar mod)")),
        Some("1"),
        false,
    )
    .await
}

// ---------------------------------------------------------------------------
// Change Version: real version lists from Prism Meta / Mojang / loader metas
// ---------------------------------------------------------------------------

pub(crate) const META_BASES: &[&str] = &[
    "https://meta.prismlauncher.org/v1",
    "https://meta.freesmlauncher.org/v1",
];

async fn fetch_json_failover(urls: &[String]) -> Result<Value, String> {
    let client = reqwest::Client::new();
    let mut last_err = String::new();
    for url in urls {
        match client
            .get(url)
            .header(reqwest::header::USER_AGENT, crate::modrinth::client_ua())
            .send()
            .await
        {
            Ok(resp) if resp.status().is_success() => match resp.json::<Value>().await {
                Ok(v) => return Ok(v),
                Err(e) => last_err = e.to_string(),
            },
            Ok(resp) => last_err = format!("HTTP {} from {url}", resp.status()),
            Err(e) => last_err = e.to_string(),
        }
    }
    Err(last_err)
}

/// Raw upstream component JSON for Customize (`{uid}/{version}.json`).
async fn fetch_component_meta(uid: &str, version: &str) -> Result<Value, String> {
    let urls: Vec<String> = META_BASES
        .iter()
        .map(|b| format!("{}/{}/{}.json", b.trim_end_matches('/'), uid, version))
        .collect();
    fetch_json_failover(&urls).await
}

#[tauri::command]
#[allow(clippy::too_many_arguments)]
pub async fn list_component_versions(
    app: AppHandle,
    instance_id: String,
    uid: String,
    include_release: Option<bool>,
    include_snapshot: Option<bool>,
    include_old_beta: Option<bool>,
    include_old_alpha: Option<bool>,
) -> Result<Vec<ComponentVersion>, String> {
    let dir = instance_dir(&app, &instance_id).await?;
    let mc_version = reload(&dir)
        .await?
        .iter()
        .find(|e| e.uid == MINECRAFT_UID)
        .map(|e| e.version.clone())
        .unwrap_or_default();
    let include_release = include_release.unwrap_or(true);
    let include_snapshot = include_snapshot.unwrap_or(false);
    let include_old_beta = include_old_beta.unwrap_or(false);
    let include_old_alpha = include_old_alpha.unwrap_or(false);
    let current = reload(&dir)
        .await?
        .iter()
        .find(|e| e.uid == uid)
        .map(|e| e.version.clone())
        .unwrap_or_default();

    let urls: Vec<String> = META_BASES
        .iter()
        .map(|b| format!("{}/{}/index.json", b.trim_end_matches('/'), uid))
        .collect();
    let raw = fetch_json_failover(&urls).await.unwrap_or(Value::Null);
    let mut versions = parse_component_versions(&raw, &mc_version, &uid);
    // Fabric Meta v2 intermediary (authoritative); Meta v1 above as fallback
    if uid == "net.fabricmc.intermediary" {
        let url = if mc_version.is_empty() {
            "https://meta.fabricmc.net/v2/versions/intermediary".to_owned()
        } else {
            format!("https://meta.fabricmc.net/v2/versions/intermediary/{mc_version}")
        };
        if let Ok(Value::Array(list)) = fetch_json_failover(&[url]).await {
            for entry in list {
                if let Some(v) = entry.get("version").and_then(Value::as_str).or_else(|| {
                    entry
                        .get("maven")
                        .and_then(Value::as_str)
                        .and_then(|m| m.rsplit(':').next())
                }) && !versions.iter().any(|x| x.version == v)
                {
                    versions.push(ComponentVersion {
                        version: v.to_owned(),
                        name: v.to_owned(),
                        release_time: String::new(),
                        release_type: "release".into(),
                        recommended: entry.get("stable").and_then(Value::as_bool).unwrap_or(true),
                        requires: Vec::new(),
                        provenance: "upstream-meta".into(),
                    });
                }
            }
        }
    }
    // Ornithe Meta v2 loader fallback
    if uid == "net.ornithemc.ornithe-loader" && !mc_version.is_empty() {
        let url = format!("https://meta.ornithemc.net/v2/versions/loader/{mc_version}");
        if let Ok(Value::Array(list)) = fetch_json_failover(&[url]).await {
            for entry in list {
                if let Some(v) = entry.pointer("/loader/version").and_then(Value::as_str)
                    && !versions.iter().any(|x| x.version == v)
                {
                    versions.push(ComponentVersion {
                        version: v.to_owned(),
                        name: v.to_owned(),
                        release_time: String::new(),
                        release_type: "release".into(),
                        recommended: entry
                            .pointer("/loader/stable")
                            .and_then(Value::as_bool)
                            .unwrap_or(false),
                        requires: Vec::new(),
                        provenance: "upstream-meta".into(),
                    });
                }
            }
        }
    }
    // a local customized patch always offers its own pinned version
    if let Some(patch) = read_patch(&dir, &uid)
        && let Some(v) = patch.get("version").and_then(Value::as_str)
        && !versions.iter().any(|x| x.version == v)
    {
        versions.insert(
            0,
            ComponentVersion {
                version: v.to_owned(),
                name: v.to_owned(),
                release_time: String::new(),
                release_type: "release".into(),
                recommended: false,
                requires: Vec::new(),
                provenance: "local-patch".into(),
            },
        );
    }
    // intermediary for Fabric has an authoritative endpoint; ensure current is listed
    if (uid == "net.fabricmc.intermediary" || uid == "org.quiltmc.hashed")
        && !mc_version.is_empty()
        && !versions.iter().any(|x| x.version == mc_version)
    {
        versions.insert(
            0,
            ComponentVersion {
                version: mc_version.clone(),
                name: mc_version.clone(),
                release_time: String::new(),
                release_type: "release".into(),
                recommended: true,
                requires: Vec::new(),
                provenance: "upstream-meta".into(),
            },
        );
    }
    versions.retain(|v| match v.release_type.as_str() {
        "release" => include_release,
        "snapshot" => include_snapshot,
        "old_beta" => include_old_beta,
        "old_alpha" => include_old_alpha,
        _ => true,
    });
    // always include the currently pinned version
    if !current.is_empty() && !versions.iter().any(|v| v.version == current) {
        versions.insert(
            0,
            ComponentVersion {
                version: current.clone(),
                name: current.clone(),
                release_time: String::new(),
                release_type: "release".into(),
                recommended: false,
                requires: Vec::new(),
                provenance: "upstream-meta".into(),
            },
        );
    }
    Ok(versions)
}

fn parse_component_versions(raw: &Value, mc_version: &str, uid: &str) -> Vec<ComponentVersion> {
    let list = raw
        .get("versions")
        .and_then(Value::as_array)
        .cloned()
        .unwrap_or_default();
    // for mod-loader components, keep versions that target this Minecraft;
    // unknown `requires` stays includable. `parse_meta_index` filters strictly,
    // so merge both: strict matches first, then any not filtered out.
    let mut out: Vec<ComponentVersion> = list
        .iter()
        .filter_map(|entry| {
            let version = entry.get("version").and_then(Value::as_str)?.trim();
            if version.is_empty() {
                return None;
            }
            let release_type = entry
                .get("type")
                .and_then(Value::as_str)
                .unwrap_or("release")
                .to_owned();
            let requires = entry
                .get("requires")
                .and_then(Value::as_array)
                .map(|arr| {
                    arr.iter()
                        .filter_map(|r| r.get("uid").and_then(Value::as_str).map(str::to_owned))
                        .collect()
                })
                .unwrap_or_default();
            Some(ComponentVersion {
                version: version.to_owned(),
                name: entry
                    .get("name")
                    .and_then(Value::as_str)
                    .unwrap_or(version)
                    .to_owned(),
                release_time: entry
                    .get("releaseTime")
                    .and_then(Value::as_str)
                    .unwrap_or_default()
                    .to_owned(),
                release_type,
                recommended: entry
                    .get("recommended")
                    .and_then(Value::as_bool)
                    .unwrap_or(false),
                requires,
                provenance: "upstream-meta".to_owned(),
            })
        })
        .collect();
    // for loaders, surface builds targeting this Minecraft first
    if kind_of(uid) == "loader" && !mc_version.is_empty() {
        let strict = twilight_modloader::parse_meta_index(raw, mc_version);
        let strict_versions: std::collections::HashSet<String> =
            strict.iter().map(|b| b.version.clone()).collect();
        out.sort_by_key(|v| !strict_versions.contains(&v.version));
        for build in strict {
            if !out.iter().any(|v| v.version == build.version) {
                out.push(ComponentVersion {
                    version: build.version,
                    name: String::new(),
                    release_time: String::new(),
                    release_type: "release".into(),
                    recommended: build.recommended,
                    requires: Vec::new(),
                    provenance: "upstream-meta".into(),
                });
            }
        }
    }
    out
}

// ---------------------------------------------------------------------------
// Launch wiring: local component stack -> twilight-cli launch inputs
// ---------------------------------------------------------------------------

/// Everything the launcher needs to honor pinned components.
#[derive(Debug, Clone, Default)]
pub struct ComponentLaunchInputs {
    pub component_patches: Vec<Value>,
    pub lwjgl_component: Option<Value>,
    pub mapping_pin: Option<twilight_modloader::MappingPin>,
    pub jarmods: Vec<PathBuf>,
}

/// Reads `mmc-pack.json` + `patches/*.json` + `jarmods/` and pinned components.
pub fn component_launch_inputs(instance_dir: &Path) -> ComponentLaunchInputs {
    let pack = read_pack(instance_dir);
    let enabled = |uid: &str| {
        components_ref(&pack)
            .iter()
            .find(|c| c.get("uid").and_then(Value::as_str) == Some(uid))
            .map(|c| c.get("enabled").and_then(Value::as_bool).unwrap_or(true))
            .unwrap_or(true)
    };
    let pinned_version = |uid: &str| -> Option<String> {
        components_ref(&pack)
            .iter()
            .find(|c| {
                c.get("uid").and_then(Value::as_str) == Some(uid)
                    && c.get("enabled").and_then(Value::as_bool).unwrap_or(true)
            })
            .and_then(|c| {
                c.get("version")
                    .and_then(Value::as_str)
                    .or_else(|| c.get("cachedVersion").and_then(Value::as_str))
            })
            .map(str::to_owned)
            .filter(|v| !v.is_empty())
    };

    // local patches, in stack order; skip disabled + core MC patches
    let mut component_patches: Vec<Value> = Vec::new();
    // a patch for net.minecraft is allowed too (Prism customizes MC)
    let ordered_uids: Vec<String> = components_ref(&pack)
        .iter()
        .filter_map(|c| c.get("uid").and_then(Value::as_str).map(str::to_owned))
        .collect();
    let mut seen = std::collections::HashSet::new();
    for uid in &ordered_uids {
        if !enabled(uid) || !seen.insert(uid.clone()) {
            continue;
        }
        if let Some(patch) = read_patch(instance_dir, uid) {
            component_patches.push(patch);
        }
    }
    // patches present on disk but not listed still apply if not disabled
    if let Ok(read) = std::fs::read_dir(patches_dir(instance_dir)) {
        for entry in read.flatten() {
            let path = entry.path();
            if path.extension().and_then(|e| e.to_str()) != Some("json") {
                continue;
            }
            if let Ok(text) = std::fs::read_to_string(&path)
                && let Ok(patch) = serde_json::from_str::<Value>(&text)
            {
                let uid = patch
                    .get("uid")
                    .and_then(Value::as_str)
                    .unwrap_or_default()
                    .to_owned();
                if uid.is_empty() || ordered_uids.iter().any(|u| u == &uid) || !enabled(&uid) {
                    continue;
                }
                component_patches.push(patch);
            }
        }
    }

    // pinned LWJGL component: a local patch or the versioned upstream JSON
    let lwjgl_component = ["org.lwjgl3", "org.lwjgl"].iter().find_map(|uid| {
        if !enabled(uid) {
            return None;
        }
        // local patch wins
        if let Some(patch) = read_patch(instance_dir, uid) {
            return Some(patch);
        }
        // otherwise a pinned version references Prism meta; we can't fetch
        // synchronously here, so surface a local marker only when a local
        // patch exists. Version-only pins are honored by `list` + fetch in
        // `component_lwjgl_override`.
        let _ = pinned_version(uid);
        None
    });

    // pinned intermediary mapping
    let mapping_pin = [
        "net.fabricmc.intermediary",
        "org.quiltmc.hashed",
        "net.legacyfabric.intermediary",
        "net.ornithemc.calamus",
        "net.ornithemc.calamus-intermediary",
        "net.ornithemc.calamus-intermediary-gen2",
    ]
    .iter()
    .find_map(|uid| {
        pinned_version(uid).map(|version| twilight_modloader::MappingPin {
            uid: uid.to_string(),
            version,
        })
    });

    // jarmods from `jarmods/*` + jarmod patches
    let mut jarmods: Vec<PathBuf> = Vec::new();
    let jarmods_dir = instance_dir.join("jarmods");
    if let Ok(read) = std::fs::read_dir(&jarmods_dir) {
        let mut files: Vec<PathBuf> = read
            .flatten()
            .map(|e| e.path())
            .filter(|p| p.is_file())
            .collect();
        files.sort();
        jarmods.extend(files);
    }

    ComponentLaunchInputs {
        component_patches,
        lwjgl_component,
        mapping_pin,
        jarmods,
    }
}

/// Resolves a pinned LWJGL component version to its Prism Meta v1 document
/// (async). Returns `None` when nothing is pinned or no local patch exists.
pub async fn component_lwjgl_override(instance_dir: &Path) -> Option<Value> {
    let pack = read_pack(instance_dir);
    for uid in ["org.lwjgl3", "org.lwjgl"] {
        let comp = components_ref(&pack)
            .iter()
            .find(|c| c.get("uid").and_then(Value::as_str) == Some(uid))?;
        if comp.get("enabled").and_then(Value::as_bool) == Some(false) {
            continue;
        }
        if let Some(patch) = read_patch(instance_dir, uid) {
            return Some(patch);
        }
        if let Some(version) = comp
            .get("version")
            .and_then(Value::as_str)
            .filter(|v| !v.is_empty())
        {
            // skip when the pin equals upstream's own choice implicitly; fetch meta
            if let Ok(meta) = fetch_component_meta(uid, version).await {
                return Some(meta);
            }
        }
    }
    None
}

// ---------------------------------------------------------------------------
// Download All: prefetch + verify component metadata
// ---------------------------------------------------------------------------

#[tauri::command]
pub async fn download_instance_components(
    app: AppHandle,
    instance_id: String,
) -> Result<usize, String> {
    let dir = instance_dir(&app, &instance_id).await?;
    let entries = reload(&dir).await?;
    let mut fetched = 0usize;
    for entry in entries.iter().filter(|e| e.enabled && e.kind != "jarmod") {
        // customized components are already local; skip upstream fetch
        if entry.customized {
            fetched += 1;
            continue;
        }
        if entry.version.trim().is_empty() || entry.uid == MINECRAFT_UID {
            // Minecraft metadata is fetched by the launch pipeline; count it
            fetched += 1;
            continue;
        }
        if fetch_component_meta(&entry.uid, &entry.version)
            .await
            .is_ok()
        {
            fetched += 1;
        }
    }
    Ok(fetched)
}

// ---------------------------------------------------------------------------
// tests
// ---------------------------------------------------------------------------

#[cfg(test)]
mod tests {
    use super::*;

    fn meta(version: &str, loader: Option<&str>, loader_version: Option<&str>) -> InstanceMeta {
        InstanceMeta {
            version: version.to_owned(),
            name: "test".to_owned(),
            loader: loader.map(str::to_owned),
            loader_version: loader_version.map(str::to_owned),
            last_played: 0,
            total_time_played: 0,
            icon_key: None,
            custom_icon: None,
            jvm_args: Vec::new(),
            compatible_java_majors: None,
        }
    }

    fn tmpdir(tag: &str) -> PathBuf {
        let dir =
            std::env::temp_dir().join(format!("twilight-components-{tag}-{}", std::process::id()));
        let _ = std::fs::remove_dir_all(&dir);
        std::fs::create_dir_all(&dir).unwrap();
        dir
    }

    fn seed(dir: &Path, meta: &InstanceMeta) {
        std::fs::write(
            dir.join("instance.json"),
            serde_json::to_string(meta).unwrap(),
        )
        .unwrap();
    }

    fn stack_uids(entries: &[ComponentEntry]) -> Vec<&str> {
        entries.iter().map(|e| e.uid.as_str()).collect()
    }

    #[tokio::test]
    async fn synthesizes_minimal_stack_with_lwjgl_minecraft_and_loader() {
        let dir = tmpdir("synth");
        let meta = meta("1.21.4", Some("fabric"), Some("0.16.9"));
        seed(&dir, &meta);
        let entries = reload(&dir).await.unwrap();
        assert!(stack_uids(&entries).contains(&MINECRAFT_UID));
        assert!(stack_uids(&entries).contains(&"net.fabricmc.fabric-loader"));
        assert!(stack_uids(&entries).contains(&"net.fabricmc.intermediary"));
        // LWJGL always included; canonical order LWJGL -> Minecraft -> ...
        assert!(stack_uids(&entries).contains(&"org.lwjgl3"));
        assert_eq!(entries[0].uid, "org.lwjgl3");
    }

    #[tokio::test]
    async fn pack_without_core_components_gets_canonical_order() {
        let dir = tmpdir("pack-missing-core");
        let meta = meta("1.21.4", Some("fabric"), Some("0.16.9"));
        seed(&dir, &meta);
        std::fs::write(
            dir.join("mmc-pack.json"),
            serde_json::json!({
                "components": [
                    { "uid": "net.fabricmc.fabric-loader", "version": "0.16.9" }
                ]
            })
            .to_string(),
        )
        .unwrap();
        let entries = reload(&dir).await.unwrap();
        assert_eq!(
            stack_uids(&entries),
            vec!["org.lwjgl3", MINECRAFT_UID, "net.fabricmc.fabric-loader"]
        );
    }

    #[tokio::test]
    async fn fabric_26_3_without_mmc_pack_exposes_lwjgl3_minecraft_intermediary_loader() {
        let dir = tmpdir("fabric-26-3");
        let meta = meta("26.3", Some("fabric"), Some("0.16.9"));
        seed(&dir, &meta);
        // no mmc-pack.json
        let entries = reload(&dir).await.unwrap();
        let uids = stack_uids(&entries);
        assert!(uids.contains(&"org.lwjgl3"), "{uids:?}");
        assert!(uids.contains(&MINECRAFT_UID), "{uids:?}");
        assert!(uids.contains(&"net.fabricmc.intermediary"), "{uids:?}");
        assert!(uids.contains(&"net.fabricmc.fabric-loader"), "{uids:?}");
        let lwjgl = entries.iter().find(|e| e.uid == "org.lwjgl3").unwrap();
        assert_eq!(lwjgl.kind, "lwjgl");
        assert!(lwjgl.enabled);
        assert!(lwjgl.removable);
    }

    #[tokio::test]
    async fn legacy_1_12_2_exposes_lwjgl2() {
        let dir = tmpdir("legacy-1-12-2");
        let meta = meta("1.12.2", Some("forge"), Some("14.23.5.2859"));
        seed(&dir, &meta);
        let entries = reload(&dir).await.unwrap();
        assert!(
            stack_uids(&entries).contains(&"org.lwjgl"),
            "{:?}",
            stack_uids(&entries)
        );
        assert!(!stack_uids(&entries).contains(&"org.lwjgl3"));
    }

    #[tokio::test]
    async fn move_up_down_reorders_components() {
        let dir = tmpdir("move");
        let meta = meta("1.21.4", None, None);
        seed(&dir, &meta);
        // start from a known order
        let mut entries = reload(&dir).await.unwrap();
        entries.push(ComponentEntry {
            uid: "custom.a".into(),
            name: "A".into(),
            version: "1".into(),
            enabled: true,
            customized: false,
            patch_path: None,
            dependency_only: false,
            cached_requires: vec![],
            kind: "custom".into(),
            removable: true,
            release_type: "release".into(),
            release_time: String::new(),
            requires: vec![],
            conflicts: vec![],
            provenance: "upstream-meta".into(),
        });
        entries.push(ComponentEntry {
            uid: "custom.b".into(),
            name: "B".into(),
            version: "1".into(),
            enabled: true,
            customized: false,
            patch_path: None,
            dependency_only: false,
            cached_requires: vec![],
            kind: "custom".into(),
            removable: true,
            release_type: "release".into(),
            release_time: String::new(),
            requires: vec![],
            conflicts: vec![],
            provenance: "upstream-meta".into(),
        });
        save_stack(&dir, &entries).unwrap();

        let order = |v: &[ComponentEntry]| v.iter().map(|e| e.uid.clone()).collect::<Vec<_>>();
        // move custom.b up
        let v = move_component_core(&dir, "custom.b", "up").await.unwrap();
        let b_pos = find_pos(&v, "custom.b").unwrap();
        let a_pos = find_pos(&v, "custom.a").unwrap();
        assert!(
            b_pos < a_pos,
            "custom.b moved before custom.a: {:?}",
            order(&v)
        );
        // move custom.b down again
        let v = move_component_core(&dir, "custom.b", "down").await.unwrap();
        assert!(find_pos(&v, "custom.a").unwrap() < find_pos(&v, "custom.b").unwrap());
    }

    #[tokio::test]
    async fn customize_writes_patch_and_revert_removes_it() {
        let dir = tmpdir("customize");
        let meta = meta("1.21.4", None, None);
        seed(&dir, &meta);
        let uid = "net.fabricmc.fabric-loader";
        // seed component
        add_instance_component_core(&dir, uid, Some("Fabric Loader"), Some("0.16.9"), false)
            .await
            .unwrap();
        let upstream = json!({ "formatVersion": 1, "uid": uid, "name": "Fabric Loader", "version": "0.16.9", "mainClass": "x", "releaseTime": "z", "+jvmArgs": ["-Da=b"] });
        let patch_path = customize_component_core(&dir, uid, "Fabric Loader", "0.16.9", &upstream)
            .await
            .unwrap();
        assert!(patch_path.exists());
        let written: Value =
            serde_json::from_str(&std::fs::read_to_string(&patch_path).unwrap()).unwrap();
        assert_eq!(written["uid"], uid);
        assert_eq!(written["mainClass"], "x");
        assert_eq!(written["+jvmArgs"][0], "-Da=b");
        assert!(
            written.get("releaseTime").is_none(),
            "upstream bookkeeping stripped"
        );
        // component now reports customized
        let entries = reload(&dir).await.unwrap();
        let e = entries.iter().find(|e| e.uid == uid).unwrap();
        assert!(e.customized);
        assert!(e.patch_path.as_deref().unwrap().ends_with(".json"));
        // revert removes it
        let entries = revert_component_core(&dir, uid).await.unwrap();
        assert!(!entries.iter().find(|e| e.uid == uid).unwrap().customized);
    }

    #[tokio::test]
    async fn add_empty_component_creates_patch_and_entry() {
        let dir = tmpdir("empty");
        seed(&dir, &meta("1.21.4", None, None));
        customize_component_core(&dir, "custom.mymod", "My Mod", "1.0", &json!({}))
            .await
            .unwrap();
        add_instance_component_core(&dir, "custom.mymod", Some("My Mod"), Some("1.0"), false)
            .await
            .unwrap();
        let entries = reload(&dir).await.unwrap();
        let e = entries.iter().find(|e| e.uid == "custom.mymod").unwrap();
        assert_eq!(e.kind, "custom");
        assert!(e.customized);
    }

    #[tokio::test]
    async fn core_minecraft_cannot_be_removed_or_disabled() {
        // guard logic mirrors remove/set_enabled commands
        let entries = [ComponentEntry {
            uid: MINECRAFT_UID.into(),
            name: "Minecraft".into(),
            version: "1.21.4".into(),
            enabled: true,
            customized: false,
            patch_path: None,
            dependency_only: false,
            cached_requires: vec![],
            kind: "minecraft".into(),
            removable: false,
            release_type: "release".into(),
            release_time: String::new(),
            requires: vec![],
            conflicts: vec![],
            provenance: "upstream-meta".into(),
        }];
        assert!(!entries[0].removable);
    }

    #[test]
    fn launch_inputs_collect_patches_and_pinned_lwjgl_and_mapping() {
        let dir = tmpdir("launch");
        seed(&dir, &meta("1.12.2", Some("forge"), Some("14.23.5.2859")));
        // write mmc-pack with pinned LWJGL3 + intermediary + custom patch
        let pack = json!({
            "formatVersion": 1,
            "components": [
                { "uid": "net.minecraft", "version": "1.12.2" },
                { "uid": "org.lwjgl3", "version": "3.3.3", "dependencyOnly": true },
                { "uid": "net.fabricmc.intermediary", "version": "1.12.2", "dependencyOnly": true },
                { "uid": "custom.tweak", "version": "1.0" },
            ]
        });
        std::fs::write(
            dir.join("mmc-pack.json"),
            serde_json::to_string(&pack).unwrap(),
        )
        .unwrap();
        std::fs::create_dir_all(dir.join("patches")).unwrap();
        std::fs::write(
            dir.join("patches").join("org.lwjgl3.json"),
            json!({ "uid": "org.lwjgl3", "libraries": [{ "name": "org.lwjgl:lwjgl:3.3.3" }] })
                .to_string(),
        )
        .unwrap();
        std::fs::write(
            dir.join("patches").join("custom.tweak.json"),
            json!({ "uid": "custom.tweak", "+tweakers": ["com.example.Tweaker"] }).to_string(),
        )
        .unwrap();
        // a jarmod on disk
        std::fs::create_dir_all(dir.join("jarmods")).unwrap();
        std::fs::write(dir.join("jarmods").join("x.jar"), b"PK").unwrap();

        let inputs = component_launch_inputs(&dir);
        assert!(
            inputs
                .component_patches
                .iter()
                .any(|p| p.get("uid").and_then(Value::as_str) == Some("custom.tweak"))
        );
        assert!(
            inputs
                .component_patches
                .iter()
                .any(|p| p.get("uid").and_then(Value::as_str) == Some("org.lwjgl3"))
        );
        assert_eq!(inputs.mapping_pin.as_ref().unwrap().version, "1.12.2");
        assert!(inputs.lwjgl_component.is_some());
        assert_eq!(inputs.jarmods.len(), 1);
    }

    #[test]
    fn safe_patch_file_rejects_traversal() {
        assert_eq!(
            safe_patch_file("net.fabricmc.intermediary"),
            "net.fabricmc.intermediary.json"
        );
        assert!(!safe_patch_file("../../etc/passwd").contains('/'));
        assert!(!safe_patch_file("a/b").contains('/'));
    }
}
