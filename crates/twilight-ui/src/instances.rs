// IPC bridge for instance management: each instance is a directory under
// the resolved instances root holding `instance.json` metadata (legacy
// `twilight.json` stays readable/writable in place) and the game work
// dir `minecraft/`.

use std::collections::BTreeMap;
use std::path::{Path, PathBuf};

use serde::{Deserialize, Deserializer, Serialize};
use tauri::{AppHandle, Manager};

use crate::instance::{
    display_loader, normalize_epoch, parse_cfg, parse_mmc_pack, resolved_instances_root,
};

fn is_false(v: &bool) -> bool {
    !*v
}

fn opt_trimmed(raw: Option<&str>) -> Option<String> {
    raw.map(str::trim)
        .filter(|s| !s.is_empty())
        .map(str::to_owned)
}

pub(crate) fn join_jvm_tokens(tokens: &[String]) -> Option<String> {
    let joined = tokens
        .iter()
        .map(|s| s.trim())
        .filter(|s| !s.is_empty())
        .map(|s| {
            if s.contains([' ', '\t', '"']) {
                format!("\"{}\"", s.replace('"', "\\\""))
            } else {
                s.to_owned()
            }
        })
        .collect::<Vec<_>>()
        .join(" ");
    (!joined.is_empty()).then_some(joined)
}

/// Accepts either a raw string or a legacy `Vec<String>` for `jvm_args` so
/// existing `instance.json` files (e.g. OneClient 1.8.9) deserialize cleanly.
fn deserialize_opt_jvm_args<'de, D>(deserializer: D) -> Result<Option<String>, D::Error>
where
    D: Deserializer<'de>,
{
    #[derive(Deserialize)]
    #[serde(untagged)]
    enum JvmArgsField {
        Str(String),
        List(Vec<String>),
    }
    let val = Option::<JvmArgsField>::deserialize(deserializer)?;
    Ok(match val {
        None => None,
        Some(JvmArgsField::Str(s)) => opt_trimmed(Some(&s)),
        Some(JvmArgsField::List(items)) => join_jvm_tokens(&items),
    })
}

/// Instance metadata persisted as `instance.json` (or legacy `twilight.json`)
/// inside the instance dir.
#[derive(Debug, Clone, Default, Serialize, Deserialize)]
pub struct InstanceMeta {
    #[serde(alias = "mc_version")]
    pub version: String,
    /// Display name; defaults to the version id.
    #[serde(default)]
    pub name: String,
    /// `"fabric"` / `"quilt"`; absent/empty means Vanilla.
    #[serde(default, skip_serializing_if = "Option::is_none")]
    pub loader: Option<String>,
    /// Pinned loader version; empty resolves the latest stable release.
    #[serde(default, skip_serializing_if = "Option::is_none")]
    pub loader_version: Option<String>,
    /// Unix seconds of the last play; 0 = never.
    #[serde(default)]
    pub last_played: u64,
    /// Accumulated play time in seconds.
    #[serde(default)]
    pub total_time_played: u64,
    /// Instance icon key: `prism:<name>`, `twemoji:<codepoints>`, or a bare
    /// Prism `iconKey` resolved from the shared `icons/` directory.
    #[serde(default, skip_serializing_if = "Option::is_none")]
    pub icon_key: Option<String>,
    /// Custom icon path set by modpack icon auto-fetch; `None` = default.
    #[serde(default, skip_serializing_if = "Option::is_none")]
    pub custom_icon: Option<String>,

    // ---- Per-instance overrides (all disabled/None by default) ----
    #[serde(default, skip_serializing_if = "is_false")]
    pub override_java: bool,
    #[serde(default, skip_serializing_if = "Option::is_none")]
    pub java_path: Option<String>,
    #[serde(default, skip_serializing_if = "is_false")]
    pub skip_java_compat_check: bool,

    #[serde(default, skip_serializing_if = "is_false")]
    pub override_memory: bool,
    #[serde(default, skip_serializing_if = "Option::is_none")]
    pub min_memory_mb: Option<u32>,
    #[serde(default, skip_serializing_if = "Option::is_none")]
    pub max_memory_mb: Option<u32>,
    #[serde(default, skip_serializing_if = "Option::is_none")]
    pub gc_preset: Option<String>,

    #[serde(default, skip_serializing_if = "is_false")]
    pub override_jvm_args: bool,
    /// Per-instance extra JVM arguments (`instance.json` `jvm_args` or
    /// Prism's `instance.cfg` `JvmArgs=`).
    #[serde(
        default,
        skip_serializing_if = "Option::is_none",
        deserialize_with = "deserialize_opt_jvm_args"
    )]
    pub jvm_args: Option<String>,
    #[serde(default, skip_serializing_if = "is_false")]
    pub append_global_jvm_args: bool,

    #[serde(default, skip_serializing_if = "is_false")]
    pub override_window: bool,
    #[serde(default, skip_serializing_if = "is_false")]
    pub window_maximized: bool,
    #[serde(default, skip_serializing_if = "Option::is_none")]
    pub window_width: Option<u32>,
    #[serde(default, skip_serializing_if = "Option::is_none")]
    pub window_height: Option<u32>,

    #[serde(default, skip_serializing_if = "is_false")]
    pub override_env: bool,
    #[serde(default, skip_serializing_if = "BTreeMap::is_empty")]
    pub env_vars: BTreeMap<String, String>,

    #[serde(default, skip_serializing_if = "is_false")]
    pub override_commands: bool,
    #[serde(default, skip_serializing_if = "Option::is_none")]
    pub wrapper_command: Option<String>,
    #[serde(default, skip_serializing_if = "Option::is_none")]
    pub pre_launch_command: Option<String>,
    #[serde(default, skip_serializing_if = "Option::is_none")]
    pub post_exit_command: Option<String>,

    #[serde(default, skip_serializing_if = "is_false")]
    pub override_misc: bool,
    #[serde(default, skip_serializing_if = "Option::is_none")]
    pub show_console: Option<bool>,
    #[serde(default, skip_serializing_if = "Option::is_none")]
    pub auto_close_console: Option<bool>,
    #[serde(default, skip_serializing_if = "Option::is_none")]
    pub preferred_account_id: Option<String>,
    #[serde(default, skip_serializing_if = "Option::is_none")]
    pub notes: Option<String>,

    /// Per-instance profiler override: `none` | `generic` | `jprofiler` | `visualvm`.
    #[serde(default, skip_serializing_if = "is_false")]
    pub override_profiler: bool,
    #[serde(default, skip_serializing_if = "Option::is_none")]
    pub profiler: Option<String>,

    /// Java majors this instance is compatible with, imported from
    /// `mmc-pack.json` / `patches/*.json` / `instance.cfg`
    /// (`compatibleJavaMajors`) or forced for bundled recipes (OneClient
    /// 1.8.9 Ornithe → `[25]`). When `Some` and non-empty it takes precedence
    /// over the vanilla manifest's `compatibleJavaMajors` at launch.
    /// `None`/empty = fall back to manifest defaults.
    #[serde(default, skip_serializing_if = "Option::is_none")]
    pub compatible_java_majors: Option<Vec<i32>>,
}

/// One row of the instance grid.
#[derive(Debug, Clone, Serialize)]
pub struct InstanceRow {
    pub id: String,
    pub name: String,
    pub version: String,
    /// Display loader: `"Fabric"` / `"Quilt"` / `"Vanilla"`.
    pub loader: String,
    /// Unix seconds of the last play; 0 = never.
    pub last_played: u64,
}

// ---- core operations (isolated from tauri so they can be tested) ----

/// Slugs a display name into a filesystem-safe instance id: lowercase,
/// every non-alphanumeric run becomes one dash, dash-trimmed.
pub(crate) fn slugify(name: &str) -> String {
    let slug: String = name
        .chars()
        .map(|c| c.to_ascii_lowercase())
        .filter_map(|c| match c {
            'a'..='z' | '0'..='9' | '-' | '_' => Some(c),
            ' ' | '.' => Some('-'),
            _ => None,
        })
        .collect();
    let slug = slug.trim_matches('-').to_owned();
    if slug.is_empty() {
        "instance".to_owned()
    } else {
        slug
    }
}

fn parse_meta_json(raw: &str) -> Result<InstanceMeta, serde_json::Error> {
    let mut meta: InstanceMeta = serde_json::from_str(raw)?;
    meta.last_played = normalize_epoch(meta.last_played);
    // Legacy `instance.json` files stored `jvm_args` as a JSON array without an
    // `override_jvm_args` boolean; keep those flags active on launch.
    if !meta.override_jvm_args
        && meta.jvm_args.is_some()
        && let Ok(serde_json::Value::Object(map)) = serde_json::from_str::<serde_json::Value>(raw)
        && !map.contains_key("override_jvm_args")
        && matches!(map.get("jvm_args"), Some(serde_json::Value::Array(_)))
    {
        meta.override_jvm_args = true;
        meta.append_global_jvm_args = true;
    }
    Ok(meta)
}

/// Reads the instance metadata, accepting both the canonical `instance.json`
/// and the legacy `twilight.json`. `last_played` is normalized to seconds on
/// the way in — hand-edited or foreign files may carry a 13-digit
/// millisecond stamp, which would otherwise render as year 58739.
pub(crate) async fn read_meta(instance_dir: &Path) -> Option<InstanceMeta> {
    for file in ["instance.json", "twilight.json"] {
        if let Ok(data) = tokio::fs::read_to_string(instance_dir.join(file)).await
            && let Ok(meta) = parse_meta_json(&data)
        {
            return Some(meta);
        }
    }
    None
}

/// Launch-time metadata: native files first, then foreign Prism/MultiMC
/// metadata — everything the grid can list, the launcher must be able to run.
/// Unlike [`read_meta`] (whose `Option` keeps the scan tolerant) this reports
/// the precise failure so the launch command surfaces a real error instead of
/// an opaque "unknown instance".
pub(crate) async fn read_launch_meta(instance_dir: &Path) -> Result<InstanceMeta, String> {
    if !instance_dir.is_dir() {
        return Err(format!(
            "instance directory not found: {}",
            instance_dir.display()
        ));
    }
    for file in ["instance.json", "twilight.json"] {
        let path = instance_dir.join(file);
        match tokio::fs::read_to_string(&path).await {
            Ok(data) => match parse_meta_json(&data) {
                Ok(meta) => return Ok(meta),
                Err(e) => return Err(format!("{} is malformed: {e}", path.display())),
            },
            Err(e) if e.kind() == std::io::ErrorKind::NotFound => continue,
            Err(e) => return Err(format!("cannot read {}: {e}", path.display())),
        }
    }
    if let Some(meta) = prism_launch_meta(instance_dir) {
        return Ok(meta);
    }
    Err(format!(
        "no readable instance metadata in {} (expected instance.json / twilight.json, \
         or Prism's instance.cfg + mmc-pack.json with a Minecraft version)",
        instance_dir.display()
    ))
}

fn cfg_bool(cfg: &BTreeMap<String, String>, key: &str) -> Option<bool> {
    match cfg.get(key)?.trim().to_ascii_lowercase().as_str() {
        "true" | "1" | "yes" => Some(true),
        "false" | "0" | "no" => Some(false),
        _ => None,
    }
}

fn cfg_u32(cfg: &BTreeMap<String, String>, key: &str) -> Option<u32> {
    cfg.get(key)
        .and_then(|v| v.trim().parse::<u32>().ok())
        .filter(|&v| v > 0)
}

fn cfg_env_map(raw: &str) -> BTreeMap<String, String> {
    let trimmed = raw.trim();
    if trimmed.is_empty() {
        return BTreeMap::new();
    }
    // QSettings / Prism may quote and backslash-escape JSON objects (`"{...}"`).
    let unquoted = if trimmed.starts_with('"') && trimmed.ends_with('"') && trimmed.len() >= 2 {
        serde_json::from_str::<String>(trimmed).unwrap_or_else(|_| trimmed.to_owned())
    } else {
        trimmed.to_owned()
    };
    let Ok(serde_json::Value::Object(map)) = serde_json::from_str::<serde_json::Value>(&unquoted)
    else {
        return BTreeMap::new();
    };
    let mut out = BTreeMap::new();
    for (k, v) in map {
        let key = k.trim().to_owned();
        if key.is_empty() {
            continue;
        }
        let val = match v {
            serde_json::Value::String(s) => s,
            other => other.to_string(),
        };
        out.insert(key, val);
    }
    out
}

/// Applies Prism/MultiMC `instance.cfg` per-instance settings onto `meta`.
/// Existing `meta.jvm_args` (such as patch `+jvmArgs`) are preserved cleanly.
pub(crate) fn apply_prism_cfg_overrides(meta: &mut InstanceMeta, cfg: &BTreeMap<String, String>) {
    if let Some(v) = cfg_bool(cfg, "OverrideJavaLocation") {
        meta.override_java = v;
    }
    if let Some(path) = opt_trimmed(cfg.get("JavaPath").map(String::as_str)) {
        meta.java_path = Some(path);
    }
    if let Some(skip) = cfg_bool(cfg, "IgnoreJavaCompatibility") {
        meta.skip_java_compat_check = skip;
        if skip && cfg_bool(cfg, "OverrideJavaLocation").is_none() {
            meta.override_java = true;
        }
    }

    if let Some(v) = cfg_bool(cfg, "OverrideMemory") {
        meta.override_memory = v;
    }
    if let Some(min) = cfg_u32(cfg, "MinMemAlloc") {
        meta.min_memory_mb = Some(min.min(65536));
    }
    if let Some(max) = cfg_u32(cfg, "MaxMemAlloc") {
        meta.max_memory_mb = Some(max.min(65536));
    }

    let existing_args = meta
        .jvm_args
        .as_deref()
        .map(twilight_launch::split_jvm_args)
        .unwrap_or_default();
    let mut merged_args = cfg
        .get("JvmArgs")
        .map(|raw| twilight_launch::split_jvm_args(raw))
        .unwrap_or_default();
    for arg in existing_args {
        if !merged_args.contains(&arg) {
            merged_args.push(arg);
        }
    }
    if !merged_args.is_empty() {
        meta.jvm_args = join_jvm_tokens(&merged_args);
    }
    if let Some(v) = cfg_bool(cfg, "OverrideJavaArgs") {
        meta.override_jvm_args = v;
    } else if !merged_args.is_empty() {
        meta.override_jvm_args = true;
        meta.append_global_jvm_args = true;
    }

    if let Some(v) = cfg_bool(cfg, "OverrideWindow") {
        meta.override_window = v;
    }
    if let Some(v) = cfg_bool(cfg, "LaunchMaximized") {
        meta.window_maximized = v;
    }
    if let Some(w) = cfg_u32(cfg, "MinecraftWinWidth") {
        meta.window_width = Some(w);
    }
    if let Some(h) = cfg_u32(cfg, "MinecraftWinHeight") {
        meta.window_height = Some(h);
    }

    if let Some(v) = cfg_bool(cfg, "OverrideEnv") {
        meta.override_env = v;
    }
    if let Some(raw_env) = cfg.get("Env") {
        let parsed = cfg_env_map(raw_env);
        if !parsed.is_empty() {
            meta.env_vars = parsed;
        }
    }

    if let Some(v) = cfg_bool(cfg, "OverrideCommands") {
        meta.override_commands = v;
    }
    if let Some(wrapper) = opt_trimmed(cfg.get("WrapperCommand").map(String::as_str)) {
        meta.wrapper_command = Some(wrapper);
        if cfg_bool(cfg, "OverrideCommands").is_none() {
            meta.override_commands = true;
        }
    }
    if let Some(pre) = opt_trimmed(cfg.get("PreLaunchCommand").map(String::as_str)) {
        meta.pre_launch_command = Some(pre);
    }
    if let Some(post) = opt_trimmed(cfg.get("PostExitCommand").map(String::as_str)) {
        meta.post_exit_command = Some(post);
    }

    let override_console = cfg_bool(cfg, "OverrideConsole");
    if override_console == Some(true) {
        meta.override_misc = true;
    }
    if let Some(show) = cfg_bool(cfg, "ShowConsole") {
        meta.show_console = Some(show);
    }
    if let Some(auto_close) = cfg_bool(cfg, "AutoCloseConsole") {
        meta.auto_close_console = Some(auto_close);
    }
    if let Some(notes) = opt_trimmed(cfg.get("notes").map(String::as_str)) {
        meta.notes = Some(notes.replace("\\n", "\n"));
    }
}

/// Launch metadata from foreign Prism/MultiMC files. `None` when the
/// directory carries no `instance.cfg`, or the metadata names no Minecraft
/// version (the one field a launch cannot proceed without).
fn prism_launch_meta(instance_dir: &Path) -> Option<InstanceMeta> {
    let cfg_text = std::fs::read_to_string(instance_dir.join("instance.cfg")).ok()?;
    let cfg = parse_cfg(&cfg_text);
    let pack_raw = std::fs::read_to_string(instance_dir.join("mmc-pack.json")).ok();
    let pack = pack_raw
        .as_deref()
        .and_then(|text| serde_json::from_str::<serde_json::Value>(text).ok());
    let (minecraft, loader) = pack.as_ref().map(parse_mmc_pack).unwrap_or((None, None));
    // Java majors from mmc-pack.json + patches/*.json + instance.cfg.
    let mut compatible_java_majors: Vec<i32> = Vec::new();
    if let Some(pack) = &pack {
        compatible_java_majors.extend(crate::import::java_majors(pack));
    }
    compatible_java_majors.extend(crate::import::cfg_java_majors(&cfg));
    // Prism patches: also harvest `compatibleJavaMajors` + `+jvmArgs`.
    let mut patch_jvm_args: Vec<String> = Vec::new();
    if let Ok(read_dir) = std::fs::read_dir(instance_dir.join("patches")) {
        for entry in read_dir.flatten() {
            let path = entry.path();
            if path.extension().and_then(|e| e.to_str()) != Some("json") {
                continue;
            }
            let Ok(text) = std::fs::read_to_string(&path) else {
                continue;
            };
            let Ok(patch) = serde_json::from_str::<serde_json::Value>(&text) else {
                continue;
            };
            compatible_java_majors.extend(crate::import::java_majors(&patch));
            let extra_args: Vec<String> = match patch.get("+jvmArgs") {
                Some(serde_json::Value::Array(items)) => items
                    .iter()
                    .filter_map(serde_json::Value::as_str)
                    .map(str::trim)
                    .filter(|arg| !arg.is_empty())
                    .map(str::to_owned)
                    .collect(),
                Some(serde_json::Value::String(raw)) => twilight_launch::split_jvm_args(raw),
                _ => Vec::new(),
            };
            for arg in extra_args {
                if !patch_jvm_args.contains(&arg) {
                    patch_jvm_args.push(arg);
                }
            }
        }
    }
    compatible_java_majors.sort_unstable();
    compatible_java_majors.dedup();
    let mut meta = InstanceMeta {
        version: minecraft?,
        name: cfg.get("name").cloned().unwrap_or_default(),
        loader: loader.as_ref().map(|(token, _)| token.clone()),
        loader_version: loader.map(|(_, version)| version),
        icon_key: cfg.get("iconKey").cloned().filter(|k| !k.trim().is_empty()),
        jvm_args: join_jvm_tokens(&patch_jvm_args),
        compatible_java_majors: if compatible_java_majors.is_empty() {
            None
        } else {
            Some(compatible_java_majors)
        },
        ..InstanceMeta::default()
    };
    apply_prism_cfg_overrides(&mut meta, &cfg);
    if !patch_jvm_args.is_empty() && !meta.override_jvm_args {
        meta.override_jvm_args = true;
        meta.append_global_jvm_args = true;
    }
    Some(meta)
}

/// Sets or replaces a compatible mod loader on an existing instance.
///
/// `loader` is a loader token (`fabric`, `quilt`, `forge`, `neoforge`,
/// `ornithe`, `liteloader`, `legacyfabric`, `cleanroom`); `"vanilla"` / empty
/// clears it back to no mod loader. `loader_version` pins a loader build;
/// empty/None = latest stable. Updates `instance.json` (or legacy
/// `twilight.json`); `mmc-pack.json` Prism layouts keep working since launch
/// reads metadata back through `read_meta`. No loader artifacts are copied;
/// `twilight-modloader::resolve_loader_profile` downloads a clean profile at
/// launch. `upstream/` is never modified.
#[tauri::command]
pub async fn set_instance_mod_loader(
    app: tauri::AppHandle,
    instance_id: String,
    loader: String,
    loader_version: Option<String>,
) -> Result<(), String> {
    validate_instance_id(&instance_id)?;
    let root = instances_root(&app).await?;
    let instance_dir = root.join(&instance_id);
    let token = loader.trim().to_ascii_lowercase();
    let token = match token.as_str() {
        "" | "vanilla" | "none" | "no-loader" => None,
        "fabric" | "quilt" | "forge" | "neoforge" | "ornithe" | "ornithemc" | "liteloader"
        | "legacyfabric" | "legacy-fabric" | "cleanroom" => Some(token),
        other => return Err(format!("unsupported mod loader: {other}")),
    };
    let mut meta = read_meta(&instance_dir)
        .await
        .ok_or_else(|| format!("no readable instance metadata for {instance_id}"))?;
    meta.loader = token;
    meta.loader_version = loader_version
        .map(|v| v.trim().to_owned())
        .filter(|v| !v.is_empty());
    write_meta(&instance_dir, &meta).await
}

/// Writes metadata beside wherever it already lives: an instance carrying the
/// legacy `twilight.json` keeps that file, all others use `instance.json`.
pub(crate) async fn write_meta(instance_dir: &Path, meta: &InstanceMeta) -> Result<(), String> {
    let file = if instance_dir.join("instance.json").exists()
        || !instance_dir.join("twilight.json").exists()
    {
        "instance.json"
    } else {
        "twilight.json"
    };
    let json = serde_json::to_string_pretty(meta).map_err(|e| e.to_string())?;
    tokio::fs::write(instance_dir.join(file), json)
        .await
        .map_err(|e| e.to_string())
}

/// Unix seconds now.
fn now_secs() -> u64 {
    std::time::SystemTime::now()
        .duration_since(std::time::UNIX_EPOCH)
        .unwrap_or_default()
        .as_secs()
}

pub(crate) async fn instances_root(app: &AppHandle) -> Result<PathBuf, String> {
    // resolved root: settings override -> Prism/Freesm store -> our library
    let root = resolved_instances_root(app).await?;
    tokio::fs::create_dir_all(&root)
        .await
        .map_err(|e| e.to_string())?;
    Ok(root)
}

async fn get_instances_in(root: &Path) -> Result<Vec<InstanceRow>, String> {
    let mut rows = Vec::new();
    let mut entries = tokio::fs::read_dir(root).await.map_err(|e| e.to_string())?;
    while let Some(entry) = entries.next_entry().await.map_err(|e| e.to_string())? {
        let path = entry.path();
        if !path.is_dir() {
            continue;
        }
        let meta = read_meta(&path).await.unwrap_or(InstanceMeta {
            version: path
                .file_name()
                .map(|n| n.to_string_lossy().to_string())
                .unwrap_or_default(),
            ..InstanceMeta::default()
        });
        let id = path
            .file_name()
            .map(|n| n.to_string_lossy().to_string())
            .unwrap_or_default();
        let name = if meta.name.is_empty() {
            meta.version.clone()
        } else {
            meta.name.clone()
        };
        let loader_type = display_loader(meta.loader.as_deref());
        rows.push(InstanceRow {
            id,
            name,
            version: meta.version,
            loader: loader_type.to_owned(),
            last_played: meta.last_played,
        });
    }
    rows.sort_by(|a, b| a.id.cmp(&b.id));
    Ok(rows)
}

/// Creates (or returns the existing) instance `id` for `version` + `loader`.
/// Idempotent: an existing instance is returned unchanged.
pub(crate) async fn create_instance_in(
    root: &Path,
    name: &str,
    version: &str,
    loader: Option<String>,
    loader_version: Option<String>,
) -> Result<InstanceRow, String> {
    let id = slugify(name);
    if id.is_empty() {
        return Err("instance name must contain letters or digits".into());
    }
    let dir = root.join(&id);
    tokio::fs::create_dir_all(dir.join("minecraft"))
        .await
        .map_err(|e| e.to_string())?;
    let meta = match read_meta(&dir).await {
        Some(existing) => existing,
        None => {
            let meta = InstanceMeta {
                version: version.to_owned(),
                name: name.to_owned(),
                loader: loader
                    .map(|l| l.trim().to_ascii_lowercase())
                    .filter(|l| !l.is_empty() && l != "vanilla"),
                loader_version: loader_version
                    .map(|v| v.trim().to_owned())
                    .filter(|v| !v.is_empty()),
                ..InstanceMeta::default()
            };
            write_meta(&dir, &meta).await?;
            meta
        }
    };
    Ok(InstanceRow {
        name: name.to_owned(),
        loader: display_loader(meta.loader.as_deref()).to_owned(),
        id,
        version: meta.version,
        last_played: meta.last_played,
    })
}

/// Marks `instance` as played now and accrues the session's seconds;
/// best-effort. Only touches our own metadata files (Prism files are left
/// for Prism to manage).
async fn touch_last_played(root: &Path, id: &str, played_secs: u64) {
    let dir = root.join(id);
    let Some(mut meta) = read_meta(&dir).await else {
        return;
    };
    meta.last_played = now_secs();
    meta.total_time_played += played_secs;
    let _ = write_meta(&dir, &meta).await;
}

/// Deletes an instance: either moves it out of the scan root into
/// `trash_dir`, or removes the tree outright.
async fn delete_instance_in_with_trash(
    root: &Path,
    id: &str,
    to_trash: bool,
    trash_dir: &Path,
) -> Result<(), String> {
    validate_instance_id(id)?;
    let dir = root.join(id);
    if !dir.is_dir() {
        return Err(format!("unknown instance {id}"));
    }
    assert_strictly_under_root(root, &dir)?;
    if !to_trash {
        // Link-aware: unlink junctions/symlinks as leaves instead of ever
        // recursing into the shared CAS / assets store behind them.
        return twilight_cas::unlink_or_remove_async(&dir)
            .await
            .map_err(|e| e.to_string());
    }
    // Trash lives outside the scan root so trashed instances never resurface
    // in the grid; a unique stamp keeps repeat trashes from colliding.
    tokio::fs::create_dir_all(trash_dir)
        .await
        .map_err(|e| e.to_string())?;
    let stamp = std::time::SystemTime::now()
        .duration_since(std::time::UNIX_EPOCH)
        .unwrap_or_default()
        .as_millis();
    let dest = trash_dir.join(format!("{id}-{stamp}"));
    match tokio::fs::rename(&dir, &dest).await {
        Ok(()) => Ok(()),
        Err(_) => {
            // cross-volume move: copy the tree, then drop the original
            copy_dir_all(&dir, &dest).await?;
            twilight_cas::unlink_or_remove_async(&dir)
                .await
                .map_err(|e| e.to_string())
        }
    }
}

/// Test/legacy wrapper keeping trash beside `root`.
#[allow(dead_code)]
async fn delete_instance_in(root: &Path, id: &str, to_trash: bool) -> Result<(), String> {
    let parent = root.parent().unwrap_or(root);
    let trash = parent.join(".twilight-trash");
    delete_instance_in_with_trash(root, id, to_trash, &trash).await
}

async fn copy_dir_all(src: &Path, dst: &Path) -> Result<(), String> {
    tokio::fs::create_dir_all(dst)
        .await
        .map_err(|e| e.to_string())?;
    let mut entries = tokio::fs::read_dir(src).await.map_err(|e| e.to_string())?;
    while let Some(entry) = entries.next_entry().await.map_err(|e| e.to_string())? {
        let from = entry.path();
        let to = dst.join(entry.file_name());
        // A junction/symlink points at shared data. Never recurse into it;
        // the trashed copy simply omits that link.
        if twilight_cas::is_link(&from) {
            continue;
        }
        if entry.file_type().await.map_err(|e| e.to_string())?.is_dir() {
            Box::pin(copy_dir_all(&from, &to)).await?;
        } else {
            tokio::fs::copy(&from, &to)
                .await
                .map_err(|e| e.to_string())?;
        }
    }
    Ok(())
}

/// Shared leaf-name validation for instance/server ids: a single directory
/// name that cannot escape its root, cannot be `.`/`..` (or all dots/spaces),
/// cannot end in a dot/space (Windows strips those), and cannot be a Windows
/// reserved device name (`CON`, `COM1`…`LPT9`, optionally with an extension).
pub(crate) fn validate_leaf_id(id: &str, kind: &str) -> Result<(), String> {
    let invalid = || format!("invalid {kind} id {id:?}");
    if id.is_empty()
        || id.trim() != id
        || id.ends_with('.')
        || id.ends_with(' ')
        || id.chars().all(|c| c == '.' || c == ' ')
        || id.contains('/')
        || id.contains('\\')
        || id.contains("..")
        || id.contains(':')
        || id.chars().any(|c| c.is_control())
    {
        return Err(invalid());
    }
    let stem = id.split('.').next().unwrap_or(id).to_ascii_uppercase();
    let reserved = matches!(stem.as_str(), "CON" | "PRN" | "AUX" | "NUL")
        || (1..=9).any(|n| stem == format!("COM{n}") || stem == format!("LPT{n}"));
    if reserved {
        return Err(invalid());
    }
    Ok(())
}

/// Instance ids are directory leaf names; reject anything that could escape.
pub(crate) fn validate_instance_id(id: &str) -> Result<(), String> {
    validate_leaf_id(id, "instance")
}

/// Normalized comparison key for a canonicalized path: strips the Windows
/// `\\?\` verbatim prefix (and `\\?\UNC\`) and lowercases on Windows, where
/// the filesystem is case-insensitive.
pub(crate) fn canonical_key(path: &Path) -> String {
    let text = path.display().to_string();
    let stripped = text
        .strip_prefix(r"\\?\UNC\")
        .map(|rest| format!(r"\\{rest}"))
        .or_else(|| text.strip_prefix(r"\\?\").map(str::to_owned))
        .unwrap_or(text);
    if cfg!(windows) {
        stripped.to_ascii_lowercase()
    } else {
        stripped
    }
}

/// Asserts `target` canonicalizes strictly *under* `root` (never equal to
/// it). Both sides are canonicalized first, so `.` segments and Windows
/// `\\?\` prefixes cannot smuggle the root itself past the check.
pub(crate) fn assert_strictly_under_root(root: &Path, target: &Path) -> Result<(), String> {
    let root_canon = std::fs::canonicalize(root).map_err(|e| e.to_string())?;
    let target_canon = std::fs::canonicalize(target).map_err(|e| e.to_string())?;
    let root_key = canonical_key(&root_canon);
    let target_key = canonical_key(&target_canon);
    // Accept either separator after the root (Windows canonical paths use
    // `\`, Unix `/`); the trailing separator also prevents a sibling like
    // `<root>-evil` from passing as a child.
    let root_trimmed = root_key.trim_end_matches(['\\', '/']);
    let under_root = target_key
        .strip_prefix(root_trimmed)
        .is_some_and(|rest| rest.starts_with('\\') || rest.starts_with('/'));
    if target_key == root_key || !under_root {
        return Err(format!(
            "refusing to act on {} outside {}",
            target.display(),
            root.display()
        ));
    }
    Ok(())
}

// ---- tauri commands ----

/// Scans the shared instance library for the grid.
#[tauri::command]
pub async fn get_instances(app: AppHandle) -> Result<Vec<InstanceRow>, String> {
    let root = instances_root(&app).await?;
    get_instances_in(&root).await
}

/// Creates an instance from the version browser; idempotent.
#[tauri::command]
pub async fn create_instance(
    app: AppHandle,
    name: String,
    version: String,
    loader: Option<String>,
    loader_version: Option<String>,
) -> Result<InstanceRow, String> {
    let root = instances_root(&app).await?;
    create_instance_in(&root, &name, &version, loader, loader_version).await
}

/// Best-effort last-played + play-time stamp, called from the launch path.
pub(crate) async fn stamp_last_played(app: &AppHandle, instance_id: &str, played_secs: u64) {
    if let Ok(root) = instances_root(app).await {
        touch_last_played(&root, instance_id, played_secs).await;
    }
}

/// Deletes an instance: `to_trash` moves it into `<app_data>/.twilight-trash`
/// (never escaping `app_data`); `false` removes it permanently.
#[tauri::command]
pub async fn delete_instance(
    app: AppHandle,
    instance_id: String,
    to_trash: bool,
) -> Result<(), String> {
    let root = instances_root(&app).await?;
    let app_data = app.path().app_data_dir().map_err(|e| e.to_string())?;
    let trash_dir = app_data.join(".twilight-trash");
    delete_instance_in_with_trash(&root, &instance_id, to_trash, &trash_dir).await
}

/// Per-instance override settings exposed to `EditInstancePage -> Settings`.
#[derive(Debug, Clone, Default, PartialEq, Eq, Serialize, Deserialize)]
#[serde(default)]
pub struct InstanceSettings {
    pub override_java: bool,
    pub java_path: Option<String>,
    pub skip_java_compat_check: bool,

    pub override_memory: bool,
    pub min_memory_mb: Option<u32>,
    pub max_memory_mb: Option<u32>,
    pub gc_preset: Option<String>,

    pub override_jvm_args: bool,
    pub jvm_args: Option<String>,
    pub append_global_jvm_args: bool,

    pub override_window: bool,
    pub window_maximized: bool,
    pub window_width: Option<u32>,
    pub window_height: Option<u32>,

    pub override_env: bool,
    pub env_vars: BTreeMap<String, String>,

    pub override_commands: bool,
    pub wrapper_command: Option<String>,
    pub pre_launch_command: Option<String>,
    pub post_exit_command: Option<String>,

    pub override_misc: bool,
    pub show_console: Option<bool>,
    pub auto_close_console: Option<bool>,
    pub preferred_account_id: Option<String>,
    pub notes: Option<String>,

    pub override_profiler: bool,
    pub profiler: Option<String>,
}

impl From<&InstanceMeta> for InstanceSettings {
    fn from(meta: &InstanceMeta) -> Self {
        Self {
            override_java: meta.override_java,
            java_path: meta.java_path.clone(),
            skip_java_compat_check: meta.skip_java_compat_check,
            override_memory: meta.override_memory,
            min_memory_mb: meta.min_memory_mb,
            max_memory_mb: meta.max_memory_mb,
            gc_preset: meta.gc_preset.clone(),
            override_jvm_args: meta.override_jvm_args,
            jvm_args: meta.jvm_args.clone(),
            append_global_jvm_args: meta.append_global_jvm_args,
            override_window: meta.override_window,
            window_maximized: meta.window_maximized,
            window_width: meta.window_width,
            window_height: meta.window_height,
            override_env: meta.override_env,
            env_vars: meta.env_vars.clone(),
            override_commands: meta.override_commands,
            wrapper_command: meta.wrapper_command.clone(),
            pre_launch_command: meta.pre_launch_command.clone(),
            post_exit_command: meta.post_exit_command.clone(),
            override_misc: meta.override_misc,
            show_console: meta.show_console,
            auto_close_console: meta.auto_close_console,
            preferred_account_id: meta.preferred_account_id.clone(),
            notes: meta.notes.clone(),
            override_profiler: meta.override_profiler,
            profiler: meta.profiler.clone(),
        }
    }
}

fn normalize_instance_settings(mut s: InstanceSettings) -> InstanceSettings {
    s.java_path = opt_trimmed(s.java_path.as_deref());
    s.min_memory_mb = s.min_memory_mb.filter(|&v| v > 0).map(|v| v.min(65536));
    s.max_memory_mb = s.max_memory_mb.filter(|&v| v > 0).map(|v| v.min(65536));
    if let (Some(min), Some(max)) = (s.min_memory_mb, s.max_memory_mb)
        && max < min
    {
        s.max_memory_mb = Some(min);
    }
    s.gc_preset = opt_trimmed(s.gc_preset.as_deref());
    s.jvm_args = opt_trimmed(s.jvm_args.as_deref());
    s.window_width = s.window_width.filter(|&v| v > 0);
    s.window_height = s.window_height.filter(|&v| v > 0);
    s.env_vars = s
        .env_vars
        .into_iter()
        .filter_map(|(k, v)| {
            let key = k.trim().to_owned();
            (!key.is_empty()).then_some((key, v))
        })
        .collect();
    s.wrapper_command = opt_trimmed(s.wrapper_command.as_deref());
    s.pre_launch_command = opt_trimmed(s.pre_launch_command.as_deref());
    s.post_exit_command = opt_trimmed(s.post_exit_command.as_deref());
    s.preferred_account_id = opt_trimmed(s.preferred_account_id.as_deref());
    s.notes = s.notes.and_then(|n| (!n.trim().is_empty()).then_some(n));
    s.profiler = opt_trimmed(s.profiler.as_deref());
    s
}

pub(crate) fn apply_settings_to_meta(meta: &mut InstanceMeta, s: InstanceSettings) {
    let s = normalize_instance_settings(s);
    meta.override_java = s.override_java;
    meta.java_path = s.java_path;
    meta.skip_java_compat_check = s.skip_java_compat_check;
    meta.override_memory = s.override_memory;
    meta.min_memory_mb = s.min_memory_mb;
    meta.max_memory_mb = s.max_memory_mb;
    meta.gc_preset = s.gc_preset;
    meta.override_jvm_args = s.override_jvm_args;
    meta.jvm_args = s.jvm_args;
    meta.append_global_jvm_args = s.append_global_jvm_args;
    meta.override_window = s.override_window;
    meta.window_maximized = s.window_maximized;
    meta.window_width = s.window_width;
    meta.window_height = s.window_height;
    meta.override_env = s.override_env;
    meta.env_vars = s.env_vars;
    meta.override_commands = s.override_commands;
    meta.wrapper_command = s.wrapper_command;
    meta.pre_launch_command = s.pre_launch_command;
    meta.post_exit_command = s.post_exit_command;
    meta.override_misc = s.override_misc;
    meta.show_console = s.show_console;
    meta.auto_close_console = s.auto_close_console;
    meta.preferred_account_id = s.preferred_account_id;
    meta.notes = s.notes;
    meta.override_profiler = s.override_profiler;
    meta.profiler = s.profiler;
}

#[tauri::command]
pub async fn get_instance_settings(
    app: AppHandle,
    instance_id: String,
) -> Result<InstanceSettings, String> {
    validate_instance_id(&instance_id)?;
    let dir = instances_root(&app).await?.join(&instance_id);
    let meta = read_launch_meta(&dir).await?;
    Ok(InstanceSettings::from(&meta))
}

pub(crate) async fn set_instance_settings_in(
    root: &Path,
    instance_id: &str,
    settings: InstanceSettings,
) -> Result<InstanceSettings, String> {
    validate_instance_id(instance_id)?;
    let dir = root.join(instance_id);
    if !dir.is_dir() {
        return Err(format!("unknown instance {instance_id}"));
    }
    let mut meta = match read_meta(&dir).await {
        Some(meta) => meta,
        None => read_launch_meta(&dir).await?,
    };
    apply_settings_to_meta(&mut meta, settings);
    write_meta(&dir, &meta).await?;
    Ok(InstanceSettings::from(&meta))
}

#[tauri::command]
pub async fn set_instance_settings(
    app: AppHandle,
    instance_id: String,
    settings: InstanceSettings,
) -> Result<InstanceSettings, String> {
    let root = instances_root(&app).await?;
    set_instance_settings_in(&root, &instance_id, settings).await
}

#[tauri::command]
pub async fn reset_instance_settings(
    app: AppHandle,
    instance_id: String,
) -> Result<InstanceSettings, String> {
    set_instance_settings(app, instance_id, InstanceSettings::default()).await
}

/// First free `<base>-copy[-n]` slug for a duplicate, checked against
/// `exists` (the instances root) so copies never collide.
fn next_copy_id(base: &str, exists: &dyn Fn(&str) -> bool) -> String {
    let mut candidate = format!("{base}-copy");
    let mut n = 2;
    while exists(&candidate) {
        candidate = format!("{base}-copy-{n}");
        n += 1;
    }
    candidate
}

/// Replaces the `name=` line of an `instance.cfg`; every other line stays
/// byte-identical.
fn rewrite_cfg_name(text: &str, new_name: &str) -> String {
    let mut out = String::with_capacity(text.len() + new_name.len());
    for line in text.split_inclusive('\n') {
        if line.trim_start().starts_with("name=") {
            out.push_str("name=");
            out.push_str(new_name);
            out.push('\n');
        } else {
            out.push_str(line);
        }
    }
    out
}

/// Copies an instance directory under a unique `<name>-copy` slug and
/// returns its fresh grid row. Native metadata gets the copy's name and
/// zeroed play counters; foreign Prism `instance.cfg` files only get their
/// `name=` line rewritten — the copied files keep the rest as-is.
#[tauri::command]
pub async fn duplicate_instance(
    app: AppHandle,
    instance_id: String,
) -> Result<crate::instance::InstanceInfo, String> {
    validate_instance_id(&instance_id)?;
    let root = instances_root(&app).await?;
    let src = root.join(&instance_id);
    if !src.is_dir() {
        return Err(format!("unknown instance {instance_id}"));
    }

    // display name: our metadata first, then Prism's cfg, then the id
    let display = read_meta(&src)
        .await
        .map(|meta| {
            if meta.name.is_empty() {
                meta.version
            } else {
                meta.name
            }
        })
        .or_else(|| {
            parse_cfg(&std::fs::read_to_string(src.join("instance.cfg")).unwrap_or_default())
                .get("name")
                .cloned()
                .filter(|n| !n.is_empty())
        })
        .filter(|d| !d.is_empty())
        .unwrap_or_else(|| instance_id.clone());
    let new_name = format!("{display} Copy");

    let id = next_copy_id(&slugify(&display), &|c| root.join(c).exists());
    let dest = root.join(&id);
    copy_dir_all(&src, &dest).await?;

    if let Some(mut meta) = read_meta(&dest).await {
        meta.name = new_name.clone();
        meta.last_played = 0;
        meta.total_time_played = 0;
        write_meta(&dest, &meta).await?;
    } else if dest.join("instance.cfg").is_file() {
        let path = dest.join("instance.cfg");
        let text = tokio::fs::read_to_string(&path)
            .await
            .map_err(|e| e.to_string())?;
        tokio::fs::write(&path, rewrite_cfg_name(&text, &new_name))
            .await
            .map_err(|e| e.to_string())?;
    }

    // the fresh row straight from the scan engine (icon, group, meta)
    crate::instance::scan_instances_in(&root)
        .await?
        .into_iter()
        .find(|row| row.id == id)
        .ok_or_else(|| "copy vanished after staging".to_owned())
}

/// Stores a bundled icon key (`prism:<name>` / `twemoji:<cp>`) on the
/// instance, clearing any custom `icon.*` artwork so the key wins. Passing an
/// empty key clears the selection and restores the brand fallback.
#[tauri::command]
pub async fn set_instance_icon_key(
    app: AppHandle,
    instance_id: String,
    icon_key: String,
) -> Result<String, String> {
    validate_instance_id(&instance_id)?;
    let dir = instances_root(&app).await?.join(&instance_id);
    if !dir.is_dir() {
        return Err(format!("unknown instance {instance_id}"));
    }
    let key = icon_key.trim().to_owned();
    let mut meta = read_meta(&dir)
        .await
        .ok_or_else(|| format!("no instance metadata in {instance_id}"))?;
    meta.icon_key = if key.is_empty() {
        None
    } else {
        Some(key.clone())
    };
    // An explicit icon selection replaces any auto-fetched modpack icon.
    meta.custom_icon = None;
    write_meta(&dir, &meta).await?;
    for stale in [
        "icon.png",
        "icon.jpg",
        "icon.jpeg",
        "icon.ico",
        "icon.webp",
        "icon.svg",
    ] {
        let _ = tokio::fs::remove_file(dir.join(stale)).await;
    }
    Ok(key)
}

/// Updates the display name of an instance in place: `instance.json`'s `name`
/// and, for foreign Prism layouts, the `name=` line of `instance.cfg`. The
/// directory id, shortcuts, `instgroups.json` membership and running paths
/// stay untouched — renaming is a metadata edit, never a directory move.
#[tauri::command]
pub async fn rename_instance(
    app: AppHandle,
    instance_id: String,
    new_name: String,
) -> Result<crate::instance::InstanceInfo, String> {
    let root = instances_root(&app).await?;
    rename_instance_in(&root, &instance_id, &new_name).await
}

/// Core of [`rename_instance`], rooted at an explicit instances directory so
/// tests can drive it without an app handle.
pub(crate) async fn rename_instance_in(
    root: &Path,
    instance_id: &str,
    new_name: &str,
) -> Result<crate::instance::InstanceInfo, String> {
    validate_instance_id(instance_id)?;
    let name = new_name.trim().to_owned();
    if name.is_empty() {
        return Err("instance name must not be empty".into());
    }
    if name.len() > 128 {
        return Err("instance name must be at most 128 characters".into());
    }
    let dir = root.join(instance_id);
    if !dir.is_dir() {
        return Err(format!("unknown instance {instance_id}"));
    }

    if let Some(mut meta) = read_meta(&dir).await {
        meta.name = name.clone();
        write_meta(&dir, &meta).await?;
    } else if dir.join("instance.cfg").is_file() {
        // foreign Prism layout without our metadata: rewrite only the cfg
        let path = dir.join("instance.cfg");
        let text = tokio::fs::read_to_string(&path)
            .await
            .map_err(|e| e.to_string())?;
        tokio::fs::write(&path, rewrite_cfg_name(&text, &name))
            .await
            .map_err(|e| e.to_string())?;
    } else {
        return Err(format!("no instance metadata in {instance_id}"));
    }

    // the fresh row straight from the scan engine (icon, group, meta)
    crate::instance::scan_instances_in(root)
        .await?
        .into_iter()
        .find(|row| row.id == instance_id)
        .ok_or_else(|| "instance vanished after rename".to_owned())
}

/// Copies an image file into the instance directory as `icon.<ext>` and
/// removes the other recognized icon variants, so the scan resolves
/// exactly one artwork file afterwards.
#[tauri::command]
pub async fn set_instance_icon(
    app: AppHandle,
    instance_id: String,
    image_path: String,
) -> Result<String, String> {
    validate_instance_id(&instance_id)?;
    let src = PathBuf::from(image_path.trim());
    if !src.is_file() {
        return Err(format!("image not found: {image_path}"));
    }
    let ext = src
        .extension()
        .and_then(|e| e.to_str())
        .map(|e| e.to_ascii_lowercase())
        .unwrap_or_default();
    if !matches!(ext.as_str(), "png" | "jpg" | "jpeg" | "webp" | "ico") {
        return Err("icons must be png, jpg, jpeg, webp or ico files".into());
    }
    let size = tokio::fs::metadata(&src)
        .await
        .map_err(|e| e.to_string())?
        .len();
    if size > 16 * 1024 * 1024 {
        return Err("icon files larger than 16 MiB are rejected".into());
    }
    let dir = instances_root(&app).await?.join(&instance_id);
    if !dir.is_dir() {
        return Err(format!("unknown instance {instance_id}"));
    }
    // An explicit upload replaces any auto-fetched modpack icon; foreign Prism
    // instances have no `instance.json`, so clearing is best-effort there.
    if let Some(mut meta) = read_meta(&dir).await
        && meta.custom_icon.is_some()
    {
        meta.custom_icon = None;
        write_meta(&dir, &meta).await?;
    }
    for stale in [
        "icon.png",
        "icon.jpg",
        "icon.jpeg",
        "icon.ico",
        "icon.webp",
        "icon.svg",
    ] {
        let _ = tokio::fs::remove_file(dir.join(stale)).await;
    }
    let dest = dir.join(format!("icon.{ext}"));
    tokio::fs::copy(&src, &dest)
        .await
        .map_err(|e| e.to_string())?;
    Ok(dest.display().to_string())
}

/// One file of a browsable instance directory (screenshots, logs).
#[derive(Debug, Clone, Serialize)]
pub struct FileEntry {
    /// File name inside the directory.
    pub name: String,
    /// Byte size.
    pub size: u64,
    /// Unix seconds of last modification.
    pub modified: u64,
    /// Sub-directory the file came from (`logs`, `crash-reports`,
    /// `screenshots`). Lets the UI route reads to the right place.
    #[serde(default)]
    pub source: String,
    /// SHA-1 hex when the listing needs content identity (pack archives).
    /// `None` for screenshots/logs so browsing large folders stays cheap.
    #[serde(default, skip_serializing_if = "Option::is_none")]
    pub sha1: Option<String>,
}

/// Resolves an instance's real game directory. Prism layouts use `minecraft/`,
/// legacy MultiMC layouts use `.minecraft/`, and bare layouts put folders
/// directly under the instance root. Returns the first existing candidate, or
/// the instance root itself when none exist yet (fresh instances).
pub(crate) fn instance_game_dir(root: &Path, instance_id: &str) -> PathBuf {
    let instance = root.join(instance_id);
    for candidate in ["minecraft", ".minecraft"] {
        let dir = instance.join(candidate);
        if dir.is_dir() {
            return dir;
        }
    }
    instance
}

/// Resolves one game sub-folder (logs, crash-reports, screenshots) through the
/// canonical game dir, with a clean fallback to the bare instance layout.
pub(crate) fn instance_subdir(root: &Path, instance_id: &str, sub: &str) -> PathBuf {
    let dir = instance_game_dir(root, instance_id).join(sub);
    if dir.is_dir() {
        return dir;
    }
    let bare = root.join(instance_id).join(sub);
    if bare.is_dir() {
        return bare;
    }
    dir
}

/// Lists image/log files of one directory newest-first. A missing directory is
/// an empty list, not an error (fresh instances have neither yet).
pub(crate) async fn list_dir_files(
    dir: &Path,
    extensions: &[&str],
) -> Result<Vec<FileEntry>, String> {
    list_dir_files_with_hash(dir, extensions, false).await
}

/// Same as [`list_dir_files`] but also computes each file's SHA-1 so callers
/// (resource/shader packs) can key security verdicts by `(filename, sha1)`.
pub(crate) async fn list_dir_files_with_sha1(
    dir: &Path,
    extensions: &[&str],
) -> Result<Vec<FileEntry>, String> {
    list_dir_files_with_hash(dir, extensions, true).await
}

async fn list_dir_files_with_hash(
    dir: &Path,
    extensions: &[&str],
    hash: bool,
) -> Result<Vec<FileEntry>, String> {
    let mut files = Vec::new();
    let Ok(mut entries) = tokio::fs::read_dir(dir).await else {
        return Ok(files);
    };
    while let Some(entry) = entries.next_entry().await.map_err(|e| e.to_string())? {
        let path = entry.path();
        let Some(ext) = path.extension().and_then(|e| e.to_str()) else {
            continue;
        };
        if !extensions.contains(&ext.to_ascii_lowercase().as_str()) || !path.is_file() {
            continue;
        }
        let meta = entry.metadata().await.map_err(|e| e.to_string())?;
        let modified = meta
            .modified()
            .ok()
            .and_then(|time| time.duration_since(std::time::UNIX_EPOCH).ok())
            .map(|delta| delta.as_secs())
            .unwrap_or_default();
        let sha1 = if hash {
            crate::malware_detector::sha1_file_cached(&path)
        } else {
            None
        };
        files.push(FileEntry {
            name: entry.file_name().to_string_lossy().to_string(),
            size: meta.len(),
            modified,
            source: String::new(),
            sha1,
        });
    }
    files.sort_by(|a, b| {
        b.modified
            .cmp(&a.modified)
            .then_with(|| a.name.cmp(&b.name))
    });
    Ok(files)
}

/// Rejects traversal / absolute paths for file-name-only IPC arguments.
fn validate_leaf_name(name: &str) -> Result<(), String> {
    if name.is_empty()
        || name.contains('/')
        || name.contains('\\')
        || name.contains("..")
        || name.contains(':')
        || Path::new(name).is_absolute()
    {
        return Err("invalid file name".into());
    }
    Ok(())
}

async fn list_screenshots_for(root: &Path, instance_id: &str) -> Result<Vec<FileEntry>, String> {
    let dir = instance_subdir(root, instance_id, "screenshots");
    let mut files = list_dir_files(&dir, &["png"]).await?;
    for file in &mut files {
        file.source = "screenshots".to_owned();
    }
    Ok(files)
}

/// Screenshot browser data: every PNG in the instance's screenshots folder
/// (canonical `minecraft/`, legacy `.minecraft/` or bare layout).
#[tauri::command]
pub async fn list_screenshots(
    app: AppHandle,
    instance_id: String,
) -> Result<Vec<FileEntry>, String> {
    validate_instance_id(&instance_id)?;
    list_screenshots_for(&instances_root(&app).await?, &instance_id).await
}

/// Reads one screenshot and wraps the PNG bytes in a data URI. Tauri v2's
/// `convertFileSrc` depends on the asset-protocol scope; this IPC proxy always
/// works, including for instances on drives outside the configured scope.
#[tauri::command]
pub async fn read_instance_screenshot(
    app: AppHandle,
    instance_id: String,
    file_name: String,
) -> Result<String, String> {
    validate_instance_id(&instance_id)?;
    read_screenshot_data_uri(&instances_root(&app).await?, &instance_id, &file_name).await
}

async fn read_screenshot_data_uri(
    root: &Path,
    instance_id: &str,
    file_name: &str,
) -> Result<String, String> {
    validate_leaf_name(file_name)?;
    if !file_name.to_ascii_lowercase().ends_with(".png") {
        return Err("only PNG screenshots are supported".into());
    }
    let file = instance_subdir(root, instance_id, "screenshots").join(file_name);
    if !file.is_file() {
        return Err(format!("screenshot {file_name} is not present"));
    }
    let bytes = tokio::fs::read(&file).await.map_err(|e| e.to_string())?;
    Ok(crate::accounts::png_data_uri(&bytes))
}

/// Removes a screenshot from the instance's screenshots folder for good (the
/// UI confirms first).
#[tauri::command]
pub async fn delete_screenshot(
    app: AppHandle,
    instance_id: String,
    file_name: String,
) -> Result<(), String> {
    validate_instance_id(&instance_id)?;
    delete_screenshot_file(&instances_root(&app).await?, &instance_id, &file_name).await
}

async fn delete_screenshot_file(
    root: &Path,
    instance_id: &str,
    file_name: &str,
) -> Result<(), String> {
    validate_leaf_name(file_name)?;
    if !file_name.to_ascii_lowercase().ends_with(".png") {
        return Err("invalid screenshot name".into());
    }
    let file = instance_subdir(root, instance_id, "screenshots").join(file_name);
    if !file.is_file() {
        return Err(format!("screenshot {file_name} is not present"));
    }
    tokio::fs::remove_file(file)
        .await
        .map_err(|e| e.to_string())
}

/// Log browser data: `.log`, `.txt` and rotated `.log.gz` files from both
/// `<game_dir>/logs/` and `<game_dir>/crash-reports/`, newest-first.
#[tauri::command]
pub async fn list_logs(app: AppHandle, instance_id: String) -> Result<Vec<FileEntry>, String> {
    validate_instance_id(&instance_id)?;
    let root = instances_root(&app).await?;
    let mut files = gather_log_dir(&root, &instance_id, "logs").await?;
    files.extend(gather_log_dir(&root, &instance_id, "crash-reports").await?);
    files.sort_by(|a, b| {
        b.modified
            .cmp(&a.modified)
            .then_with(|| a.name.cmp(&b.name))
    });
    Ok(files)
}

async fn gather_log_dir(
    root: &Path,
    instance_id: &str,
    source: &str,
) -> Result<Vec<FileEntry>, String> {
    let dir = instance_subdir(root, instance_id, source);
    let mut files = list_dir_files(&dir, &["log", "txt", "gz"]).await?;
    // only ".log.gz" rotations belong here, not arbitrary gzip archives
    files.retain(|f| {
        let lower = f.name.to_ascii_lowercase();
        !lower.ends_with(".gz") || lower.ends_with(".log.gz")
    });
    for file in &mut files {
        file.source = source.to_owned();
    }
    Ok(files)
}

/// Reads one log/crash file. Rotated `.log.gz` files are decompressed with the
/// crate's pure-Rust DEFLATE engine; plain logs are decoded lossily as UTF-8.
#[tauri::command]
pub async fn read_instance_log(
    app: AppHandle,
    instance_id: String,
    file_name: String,
    source: String,
) -> Result<String, String> {
    validate_instance_id(&instance_id)?;
    validate_leaf_name(&file_name)?;
    let source = match source.trim() {
        "crash-reports" => "crash-reports",
        _ => "logs",
    };
    let file = instance_subdir(&instances_root(&app).await?, &instance_id, source).join(&file_name);
    if !file.is_file() {
        return Err(format!("log {file_name} is not present"));
    }
    let bytes = tokio::fs::read(&file).await.map_err(|e| e.to_string())?;
    decode_log_bytes(&file_name, &bytes)
}

/// Decodes one log file's bytes: rotated `.log.gz` files go through the pure-
/// Rust DEFLATE engine, plain files are lossy UTF-8.
fn decode_log_bytes(file_name: &str, bytes: &[u8]) -> Result<String, String> {
    if file_name.to_ascii_lowercase().ends_with(".gz") {
        let decoded = twilight_modrinth::gzip_inflate(bytes).map_err(|e| e.to_string())?;
        Ok(String::from_utf8_lossy(&decoded).into_owned())
    } else {
        Ok(String::from_utf8_lossy(bytes).into_owned())
    }
}

/// Returns the canonical absolute path of an instance game folder (or one file
/// inside it) for Copy Path actions. No existence check — the user may copy a
/// path before the folder exists.
#[tauri::command]
pub async fn instance_game_path(
    app: AppHandle,
    instance_id: String,
    sub: String,
    file_name: Option<String>,
) -> Result<String, String> {
    validate_instance_id(&instance_id)?;
    let root = instances_root(&app).await?;
    let mut target = if sub.trim().is_empty() {
        instance_game_dir(&root, &instance_id)
    } else {
        instance_subdir(&root, &instance_id, sub.trim())
    };
    if let Some(name) = file_name.filter(|n| !n.trim().is_empty()) {
        validate_leaf_name(&name)?;
        target = target.join(name);
    }
    Ok(target.to_string_lossy().into_owned())
}

/// Reveals an instance game folder (or one file inside it) in the platform
/// file browser, resolving the canonical game dir on the backend. `sub` is
/// one of `logs`, `crash-reports`, `screenshots` or empty for the game dir.
#[tauri::command]
pub async fn open_instance_game_folder(
    app: AppHandle,
    instance_id: String,
    sub: String,
    file_name: Option<String>,
) -> Result<(), String> {
    validate_instance_id(&instance_id)?;
    let root = instances_root(&app).await?;
    let mut target = if sub.trim().is_empty() {
        instance_game_dir(&root, &instance_id)
    } else {
        instance_subdir(&root, &instance_id, sub.trim())
    };
    if let Some(name) = file_name.filter(|n| !n.trim().is_empty()) {
        validate_leaf_name(&name)?;
        target = target.join(name);
    }
    if !target.exists() {
        return Err(format!("path not found: {}", target.display()));
    }
    crate::spawn_open(&target.to_string_lossy())
}

#[cfg(test)]
mod tests {
    use super::*;

    pub(crate) fn temp_root() -> PathBuf {
        static NEXT_TEMP: std::sync::atomic::AtomicU64 = std::sync::atomic::AtomicU64::new(0);
        let seq = NEXT_TEMP.fetch_add(1, std::sync::atomic::Ordering::Relaxed);
        let dir = std::env::temp_dir().join(format!(
            "twi-instances-test-{}-{seq}-{}",
            std::process::id(),
            std::time::SystemTime::now()
                .duration_since(std::time::UNIX_EPOCH)
                .unwrap_or_default()
                .subsec_nanos()
        ));
        std::fs::create_dir_all(&dir).unwrap();
        dir
    }

    #[tokio::test]
    async fn slugify_shapes() {
        assert_eq!(slugify("My Cool Instance!"), "my-cool-instance");
        assert_eq!(slugify("1.21.4 Fabric"), "1-21-4-fabric");
        assert_eq!(slugify("///"), "instance");
    }

    #[test]
    fn copy_ids_never_collide() {
        let taken = |candidate: &str| candidate == "modded-copy" || candidate == "modded-copy-2";
        assert_eq!(next_copy_id("modded", &taken), "modded-copy-3");
        assert_eq!(next_copy_id("fresh", &|_| false), "fresh-copy");
    }

    #[test]
    fn cfg_name_rewrite_touches_only_the_name_line() {
        let cfg = "InstanceType=OneSix\nname=Old Name\niconKey=chickens\n";
        assert_eq!(
            rewrite_cfg_name(cfg, "Old Name Copy"),
            "InstanceType=OneSix\nname=Old Name Copy\niconKey=chickens\n"
        );
        // a trailing name line without a newline still gets replaced
        assert_eq!(rewrite_cfg_name("name=Old", "New"), "name=New\n");
        // files without a name line stay byte-identical
        assert_eq!(
            rewrite_cfg_name("InstanceType=OneSix\n", "x"),
            "InstanceType=OneSix\n"
        );
    }

    #[tokio::test]
    async fn create_get_launch_round_trip() {
        let root = temp_root();

        let row = create_instance_in(&root, "Sky Factory", "1.21.4", Some("FABRIC".into()), None)
            .await
            .unwrap();
        assert_eq!(row.id, "sky-factory");
        assert_eq!(row.loader, "Fabric");
        // new instances carry the canonical instance.json
        assert!(root.join("sky-factory/instance.json").exists());
        assert!(root.join("sky-factory/minecraft").is_dir());

        // idempotent: second create returns the same instance
        let again = create_instance_in(&root, "Sky Factory", "9.9.9", Some("quilt".into()), None)
            .await
            .unwrap();
        assert_eq!(again.version, "1.21.4");
        assert_eq!(again.loader, "Fabric");

        let rows = get_instances_in(&root).await.unwrap();
        assert_eq!(rows.len(), 1);
        assert_eq!(rows[0].name, "Sky Factory");

        touch_last_played(&root, "sky-factory", 0).await;
        let rows = get_instances_in(&root).await.unwrap();
        assert!(rows[0].last_played > 0);
    }

    #[tokio::test]
    async fn read_meta_normalizes_millisecond_last_played() {
        let root = temp_root();
        let dir = root.join("hand-edited");
        tokio::fs::create_dir_all(&dir).await.unwrap();
        // a hand-edited (or foreign) metadata file with a 13-digit ms stamp
        tokio::fs::write(
            dir.join("instance.json"),
            r#"{"version":"1.21.4","name":"Hand Edited","last_played":1794642000000,"total_time_played":300}"#,
        )
        .await
        .unwrap();
        let meta = read_meta(&dir).await.unwrap();
        assert_eq!(meta.last_played, 1_794_642_000, "ms stamp read as seconds");
        assert_eq!(meta.total_time_played, 300);
        // plain seconds values stay untouched
        let legacy = root.join("legacy-secs");
        tokio::fs::create_dir_all(&legacy).await.unwrap();
        tokio::fs::write(
            legacy.join("twilight.json"),
            r#"{"version":"1.21.4","last_played":1699999999}"#,
        )
        .await
        .unwrap();
        assert_eq!(read_meta(&legacy).await.unwrap().last_played, 1_699_999_999);
    }

    #[tokio::test]
    async fn delete_guards_remove_the_whole_tree() {
        let root = temp_root();
        let inst = create_instance_in(&root, "Modded", "1.21.4", None, None)
            .await
            .unwrap();
        // pinned loader version survives the round trip through the meta file
        create_instance_in(
            &root,
            "Pinned Fabric",
            "1.21.4",
            Some("fabric".into()),
            Some("0.16.9".into()),
        )
        .await
        .unwrap();
        let pinned = read_meta(&root.join("pinned-fabric")).await.unwrap();
        assert_eq!(pinned.loader_version.as_deref(), Some("0.16.9"));

        // traversal guards on the instance id
        assert!(validate_instance_id("../escape").is_err());
        assert!(validate_instance_id("fine-id").is_ok());
        // P1-2 regression: dot-only names, trailing dot/space (Windows strips
        // them, collapsing `foo.` onto `foo`/`.`), and reserved devices.
        for bad in [
            ".", "..", "...", "   ", " .", "foo.", "foo ", "CON", "con.txt", "PRN", "AUX", "NUL",
            "COM1", "com9", "LPT1", "lpt9.log",
        ] {
            assert!(
                validate_instance_id(bad).is_err(),
                "{bad:?} must be rejected"
            );
            assert!(validate_leaf_id(bad, "server").is_err(), "{bad:?} (server)");
        }
        for good in ["fine-id", "my pack 1", "1.21.4", "COM10", "console"] {
            assert!(validate_instance_id(good).is_ok(), "{good:?} must pass");
        }
        // delete_instance(".") can never reach the root itself.
        assert!(delete_instance_in(&root, ".", false).await.is_err());
        assert!(delete_instance_in(&root, "..", false).await.is_err());
        assert!(root.is_dir());

        // P1-3 regression: canonical keys collapse `\\?\` prefixes and `.`
        // segments, and the root itself is never "strictly under" itself.
        let canon_root = root.canonicalize().unwrap();
        let canon_dot = root.join(".").canonicalize().unwrap();
        assert_eq!(canonical_key(&canon_root), canonical_key(&canon_dot));
        assert!(assert_strictly_under_root(&root, &root).is_err());
        assert!(assert_strictly_under_root(&root, &root.join(".")).is_err());
        assert!(assert_strictly_under_root(&root, &root.join(&inst.id)).is_ok());

        // delete instance removes the whole tree (the slug id, like the grid sends)
        delete_instance_in(&root, &inst.id, false).await.unwrap();
        assert!(!root.join(&inst.id).exists());
        assert!(delete_instance_in(&root, "Nope", true).await.is_err());
    }

    #[tokio::test]
    async fn rename_updates_native_metadata_and_prism_cfg() {
        let root = temp_root();

        // native metadata path: instance.json's name flips, the file stays
        let inst = create_instance_in(&root, "Sky Factory", "1.21.4", None, None)
            .await
            .unwrap();
        let renamed = rename_instance_in(&root, &inst.id, "  Sky Renamed  ")
            .await
            .unwrap();
        assert_eq!(renamed.name, "Sky Renamed");
        let meta: serde_json::Value = serde_json::from_str(
            &std::fs::read_to_string(root.join("sky-factory/instance.json")).unwrap(),
        )
        .unwrap();
        assert_eq!(meta["name"], "Sky Renamed");
        assert_eq!(meta["version"], "1.21.4", "other fields intact");

        // foreign Prism path: only the `name=` line of instance.cfg flips
        let prism = root.join("foreign-prism");
        tokio::fs::create_dir_all(&prism).await.unwrap();
        std::fs::write(
            prism.join("instance.cfg"),
            "InstanceType=OneSix\niconKey=chickens\nname=Old Prism Name\n",
        )
        .unwrap();
        std::fs::write(
            prism.join("mmc-pack.json"),
            r#"{"components":[{"uid":"net.minecraft","version":"1.12.2"}]}"#,
        )
        .unwrap();
        let renamed = rename_instance_in(&root, "foreign-prism", "Renamed Prism")
            .await
            .unwrap();
        assert_eq!(renamed.name, "Renamed Prism");
        let cfg = std::fs::read_to_string(prism.join("instance.cfg")).unwrap();
        assert!(cfg.contains("name=Renamed Prism\n"), "{cfg}");
        assert!(cfg.contains("InstanceType=OneSix\n"), "{cfg}");
        assert!(cfg.contains("iconKey=chickens\n"), "{cfg}");
        assert!(!cfg.contains("Old Prism Name"), "{cfg}");

        // guards: unknown id, empty and whitespace-only names
        assert!(rename_instance_in(&root, "missing", "X").await.is_err());
        assert!(
            rename_instance_in(&root, "sky-factory", "   ")
                .await
                .is_err()
        );
        assert!(rename_instance_in(&root, "sky-factory", "").await.is_err());
    }

    #[tokio::test]
    async fn delete_to_trash_keeps_metadata_outside_the_scan_root() {
        // the instances root is nested so the sibling trash lands inside the
        // per-run temp store instead of the shared %TEMP%
        let store = temp_root();
        let root = store.join("instances");
        std::fs::create_dir_all(&root).unwrap();
        let inst = create_instance_in(&root, "Trashables", "1.21.4", None, None)
            .await
            .unwrap();

        delete_instance_in(&root, &inst.id, true).await.unwrap();
        assert!(!root.join(&inst.id).exists(), "gone from the grid root");

        let trash = store.join(".twilight-trash");
        let mut kept: Vec<std::path::PathBuf> = std::fs::read_dir(&trash)
            .map(|entries| entries.flatten().map(|e| e.path()).collect())
            .unwrap_or_default();
        assert_eq!(kept.len(), 1, "exactly one trashed instance");
        let trashed = kept.remove(0);
        let stamp_prefix = format!("{}-", inst.id);
        assert!(
            trashed
                .file_name()
                .unwrap()
                .to_string_lossy()
                .starts_with(&stamp_prefix),
            "trashed dir keeps the id + stamp: {:?}",
            trashed
        );
        let meta = read_meta(&trashed).await.unwrap();
        assert_eq!(meta.version, "1.21.4", "metadata survives the move");
    }

    #[tokio::test]
    async fn legacy_twilight_json_reads_and_stays_put() {
        let root = temp_root();
        let dir = root.join("legacy");
        std::fs::create_dir_all(&dir).unwrap();
        std::fs::write(
            dir.join("twilight.json"),
            r#"{"version":"1.21.4","name":"Legacy","loader":"quilt"}"#,
        )
        .unwrap();

        // read through the alias-aware reader
        let meta = read_meta(&dir).await.unwrap();
        assert_eq!(meta.version, "1.21.4");

        // a play stamp keeps writing the legacy file in place
        touch_last_played(&root, "legacy", 120).await;
        assert!(dir.join("twilight.json").exists(), "legacy file preserved");
        assert!(!dir.join("instance.json").exists(), "no new file spawned");
        let stamped = read_meta(&dir).await.unwrap();
        assert!(stamped.last_played > 0);
        assert_eq!(stamped.total_time_played, 120);

        // and the legacy-less create writes the canonical instance.json
        let fresh = root.join("fresh");
        std::fs::create_dir_all(&fresh).unwrap();
        std::fs::write(
            fresh.join("instance.json"),
            r#"{"version":"26.3","name":"Fresh"}"#,
        )
        .unwrap();
        touch_last_played(&root, "fresh", 0).await;
        assert!(fresh.join("instance.json").exists());
    }

    #[tokio::test]
    async fn launch_meta_reports_native_prism_and_failures() {
        let root = temp_root();

        // native instance.json
        std::fs::create_dir_all(root.join("native")).unwrap();
        std::fs::write(
            root.join("native").join("instance.json"),
            r#"{"version":"1.21.4","name":"Native"}"#,
        )
        .unwrap();
        let meta = read_launch_meta(&root.join("native")).await.unwrap();
        assert_eq!(meta.version, "1.21.4");

        // foreign Prism instance (instance.cfg + mmc-pack.json)
        std::fs::create_dir_all(root.join("prism-pack")).unwrap();
        std::fs::write(
            root.join("prism-pack").join("instance.cfg"),
            "name=Prism Pack\n",
        )
        .unwrap();
        std::fs::write(
            root.join("prism-pack").join("mmc-pack.json"),
            r#"{"components":[
                {"uid":"net.minecraft","version":"1.20.1"},
                {"uid":"net.minecraftforge","version":"47.2.0"}
            ]}"#,
        )
        .unwrap();
        let meta = read_launch_meta(&root.join("prism-pack")).await.unwrap();
        assert_eq!(meta.version, "1.20.1");
        assert_eq!(meta.name, "Prism Pack");
        assert_eq!(meta.loader.as_deref(), Some("forge"));
        assert_eq!(meta.loader_version.as_deref(), Some("47.2.0"));

        // a missing directory names the path it looked for
        let err = read_launch_meta(&root.join("ghost")).await.unwrap_err();
        assert!(err.contains("not found") && err.contains("ghost"), "{err}");

        // malformed native metadata is reported verbatim, not swallowed
        std::fs::create_dir_all(root.join("broken")).unwrap();
        std::fs::write(root.join("broken").join("instance.json"), "{nope").unwrap();
        let err = read_launch_meta(&root.join("broken")).await.unwrap_err();
        assert!(
            err.contains("malformed") && err.contains("instance.json"),
            "{err}"
        );

        // a directory with nothing readable says what it expected
        std::fs::create_dir_all(root.join("empty")).unwrap();
        let err = read_launch_meta(&root.join("empty")).await.unwrap_err();
        assert!(err.contains("no readable instance metadata"), "{err}");
    }

    #[tokio::test]
    async fn screenshot_and_log_listing_filters_and_sorts() {
        let root = temp_root();
        let shots = root.join("inst").join("minecraft").join("screenshots");
        std::fs::create_dir_all(&shots).unwrap();
        std::fs::write(shots.join("2026-01-01_1.png"), b"x").unwrap();
        std::fs::write(shots.join("note.txt"), b"y").unwrap();
        let logs = root.join("inst").join("minecraft").join("logs");
        std::fs::create_dir_all(&logs).unwrap();
        std::fs::write(logs.join("latest.log"), b"abc").unwrap();
        std::fs::write(logs.join("debug.txt"), b"de").unwrap();

        let listed = list_dir_files(&shots, &["png"]).await.unwrap();
        assert_eq!(listed.len(), 1);
        assert_eq!(listed[0].name, "2026-01-01_1.png");
        assert_eq!(listed[0].size, 1);
        assert!(listed[0].sha1.is_none(), "screenshots stay unhashed");

        let listed = list_dir_files(&logs, &["log", "txt"]).await.unwrap();
        assert_eq!(listed.len(), 2);
        assert!(listed.iter().any(|f| f.name == "latest.log" && f.size == 3));
        assert!(
            listed.iter().all(|f| f.sha1.is_none()),
            "logs stay unhashed"
        );

        // a missing directory lists empty instead of erroring
        let ghost = list_dir_files(&root.join("inst/minecraft/crash-reports"), &["txt"])
            .await
            .unwrap();
        assert!(ghost.is_empty());
    }

    #[tokio::test]
    async fn hashed_file_listing_tracks_pack_content_changes() {
        let root = temp_root();
        let packs = root.join("inst").join("minecraft").join("resourcepacks");
        std::fs::create_dir_all(&packs).unwrap();
        std::fs::write(packs.join("faithful.zip"), b"pack-v1").unwrap();

        let first = list_dir_files_with_sha1(&packs, &["zip"]).await.unwrap();
        assert_eq!(first.len(), 1);
        let first_sha1 = first[0].sha1.clone().expect("sha1 hashed");
        assert_eq!(
            first_sha1,
            crate::modgrade::sha1_hex(b"pack-v1"),
            "pack listing exposes content sha1"
        );

        std::fs::write(packs.join("faithful.zip"), b"pack-v2-replaced").unwrap();
        let second = list_dir_files_with_sha1(&packs, &["zip"]).await.unwrap();
        let second_sha1 = second[0].sha1.clone().expect("sha1 rehashed");
        assert_ne!(first_sha1, second_sha1);
    }

    #[tokio::test]
    async fn display_loader_tokens() {
        assert_eq!(display_loader(None), "Vanilla");
        assert_eq!(display_loader(Some("")), "Vanilla");
        assert_eq!(display_loader(Some("VANILLA")), "Vanilla");
        assert_eq!(display_loader(Some("fabric")), "Fabric");
        assert_eq!(display_loader(Some("Quilt")), "Quilt");
        assert_eq!(display_loader(Some("horizon")), "Horizon");
        assert_eq!(display_loader(Some("Horizon-Rust")), "Horizon");
        assert_eq!(display_loader(Some("forge")), "Forge");
        assert_eq!(display_loader(Some("neoforge")), "NeoForge");
    }

    #[test]
    fn game_dir_resolution_covers_all_three_layouts() {
        let root = temp_root();
        std::fs::create_dir_all(root.join("modern").join("minecraft").join("logs")).unwrap();
        std::fs::create_dir_all(root.join("legacy").join(".minecraft").join("logs")).unwrap();
        std::fs::create_dir_all(root.join("bare").join("logs")).unwrap();
        assert_eq!(
            instance_game_dir(&root, "modern"),
            root.join("modern").join("minecraft")
        );
        assert_eq!(
            instance_game_dir(&root, "legacy"),
            root.join("legacy").join(".minecraft")
        );
        assert_eq!(instance_game_dir(&root, "bare"), root.join("bare"));
        assert_eq!(
            instance_subdir(&root, "modern", "logs"),
            root.join("modern").join("minecraft").join("logs")
        );
        assert_eq!(
            instance_subdir(&root, "bare", "logs"),
            root.join("bare").join("logs")
        );
    }

    /// gzip around a DEFLATE stored block (BTYPE=00) for a hermetic fixture.
    fn gzip_fixture(payload: &[u8]) -> Vec<u8> {
        let mut out = vec![0x1f, 0x8b, 8, 0, 0, 0, 0, 0, 0, 3];
        out.push(0x01);
        let len = payload.len() as u16;
        out.extend_from_slice(&len.to_le_bytes());
        out.extend_from_slice(&(!len).to_le_bytes());
        out.extend_from_slice(payload);
        out.extend_from_slice(&[0; 8]);
        out
    }

    #[tokio::test]
    async fn logs_scan_minecraft_and_crash_reports_and_decode_gzip() {
        let root = temp_root();
        let logs = root.join("inst").join("minecraft").join("logs");
        let crashes = root.join("inst").join("minecraft").join("crash-reports");
        std::fs::create_dir_all(&logs).unwrap();
        std::fs::create_dir_all(&crashes).unwrap();
        std::fs::write(logs.join("latest.log"), b"latest\n").unwrap();
        std::fs::write(crashes.join("crash-2026.txt"), b"crash\n").unwrap();
        let rotated = gzip_fixture(b"rotated log line\n");
        std::fs::write(logs.join("2026-01-01.log.gz"), &rotated).unwrap();

        let a = gather_log_dir(&root, "inst", "logs").await.unwrap();
        let b = gather_log_dir(&root, "inst", "crash-reports")
            .await
            .unwrap();
        assert_eq!(a.len(), 2); // .log + .log.gz, not the arbitrary gzip
        assert!(a.iter().all(|f| f.source == "logs"));
        assert_eq!(b.len(), 1);
        assert_eq!(b[0].source, "crash-reports");

        let text = decode_log_bytes("2026-01-01.log.gz", &rotated).unwrap();
        assert_eq!(text, "rotated log line\n");
        assert_eq!(decode_log_bytes("latest.log", b"plain").unwrap(), "plain");
    }

    #[tokio::test]
    async fn screenshot_listing_uses_canonical_dir_and_rejects_traversal() {
        let root = temp_root();
        let shots = root.join("inst").join("minecraft").join("screenshots");
        std::fs::create_dir_all(&shots).unwrap();
        std::fs::write(shots.join("shot.png"), b"png").unwrap();
        let listed = list_screenshots_for(&root, "inst").await.unwrap();
        assert_eq!(listed.len(), 1);
        assert_eq!(listed[0].name, "shot.png");
        assert_eq!(listed[0].source, "screenshots");
        assert!(validate_leaf_name("../shot.png").is_err());
        assert!(validate_leaf_name("sub/shot.png").is_err());
    }

    #[tokio::test]
    async fn screenshot_read_proxies_png_and_delete_resolves_canonical_dir() {
        let root = temp_root();
        let shots = root.join("inst").join("minecraft").join("screenshots");
        std::fs::create_dir_all(&shots).unwrap();
        let png = b"\x89PNG\r\n\x1a\nfixture";
        std::fs::write(shots.join("shot.png"), png).unwrap();

        let uri = read_screenshot_data_uri(&root, "inst", "shot.png")
            .await
            .unwrap();
        assert!(uri.starts_with("data:image/png;base64,"));
        assert!(
            read_screenshot_data_uri(&root, "inst", "../shot.png")
                .await
                .is_err()
        );
        assert!(
            read_screenshot_data_uri(&root, "inst", "shot.jpg")
                .await
                .is_err()
        );

        delete_screenshot_file(&root, "inst", "shot.png")
            .await
            .unwrap();
        assert!(!shots.join("shot.png").exists());
        // a second delete reports the missing file instead of succeeding silently
        assert!(
            delete_screenshot_file(&root, "inst", "shot.png")
                .await
                .is_err()
        );
    }

    #[tokio::test]
    async fn delete_to_trash_with_app_data_trash_never_escapes_to_root_parent() {
        let base = temp_root();
        let app_data = base.join("io.github.blackcatofficialytb.twilightmc");
        let root = app_data.join("instances");
        std::fs::create_dir_all(&root).unwrap();
        let inst = create_instance_in(&root, "KeepInside", "1.21.4", None, None)
            .await
            .unwrap();
        let trash_dir = app_data.join(".twilight-trash");

        delete_instance_in_with_trash(&root, &inst.id, true, &trash_dir)
            .await
            .unwrap();
        assert!(!root.join(&inst.id).exists());
        assert!(trash_dir.is_dir());
        assert!(!base.join(".twilight-trash").exists());
    }

    #[test]
    fn instance_meta_serde_roundtrip_and_legacy_jvm_args_migration() {
        let minimal = InstanceMeta {
            version: "1.21.4".to_owned(),
            name: "Clean".to_owned(),
            ..InstanceMeta::default()
        };
        let json = serde_json::to_string(&minimal).unwrap();
        assert!(!json.contains("override_java"));
        assert!(!json.contains("env_vars"));

        let legacy_json =
            r#"{"version":"1.8.9","name":"OneClient","jvm_args":["-Dfoo=1","-Dbar=a b"]}"#;
        let legacy = parse_meta_json(legacy_json).unwrap();
        assert!(legacy.override_jvm_args);
        assert!(legacy.append_global_jvm_args);
        assert_eq!(
            twilight_launch::split_jvm_args(legacy.jvm_args.as_deref().unwrap()),
            vec!["-Dfoo=1", "-Dbar=a b"]
        );

        let explicit_off =
            r#"{"version":"1.8.9","name":"Off","override_jvm_args":false,"jvm_args":["-Dfoo=1"]}"#;
        let off = parse_meta_json(explicit_off).unwrap();
        assert!(!off.override_jvm_args);
    }

    #[test]
    fn apply_prism_cfg_overrides_parses_all_prism_keys() {
        let cfg = parse_cfg(
            "name=Prism Box\n\
             OverrideJavaLocation=true\n\
             JavaPath=/opt/jdk-21/bin/java\n\
             IgnoreJavaCompatibility=true\n\
             OverrideMemory=true\n\
             MinMemAlloc=1024\n\
             MaxMemAlloc=6144\n\
             OverrideJavaArgs=true\n\
             JvmArgs=-XX:+UseG1GC -Dprism=1\n\
             OverrideWindow=true\n\
             LaunchMaximized=true\n\
             MinecraftWinWidth=1600\n\
             MinecraftWinHeight=900\n\
             OverrideEnv=true\n\
             Env={\"MESA_GL_VERSION_OVERRIDE\":\"4.6\",\"FOO\":\"bar\"}\n\
             OverrideCommands=true\n\
             WrapperCommand=gamemoderun\n\
             PreLaunchCommand=echo pre\n\
             PostExitCommand=echo post\n\
             OverrideConsole=true\n\
             ShowConsole=false\n\
             AutoCloseConsole=true\n\
             notes=Line 1\\nLine 2\n",
        );
        let mut meta = InstanceMeta {
            version: "1.21.4".to_owned(),
            ..InstanceMeta::default()
        };
        apply_prism_cfg_overrides(&mut meta, &cfg);

        assert!(meta.override_java);
        assert_eq!(meta.java_path.as_deref(), Some("/opt/jdk-21/bin/java"));
        assert!(meta.skip_java_compat_check);
        assert!(meta.override_memory);
        assert_eq!(meta.min_memory_mb, Some(1024));
        assert_eq!(meta.max_memory_mb, Some(6144));
        assert!(meta.override_jvm_args);
        assert_eq!(meta.jvm_args.as_deref(), Some("-XX:+UseG1GC -Dprism=1"));
        assert!(meta.override_window);
        assert!(meta.window_maximized);
        assert_eq!(meta.window_width, Some(1600));
        assert_eq!(meta.window_height, Some(900));
        assert!(meta.override_env);
        assert_eq!(
            meta.env_vars
                .get("MESA_GL_VERSION_OVERRIDE")
                .map(String::as_str),
            Some("4.6")
        );
        assert_eq!(meta.env_vars.get("FOO").map(String::as_str), Some("bar"));
        assert!(meta.override_commands);
        assert_eq!(meta.wrapper_command.as_deref(), Some("gamemoderun"));
        assert_eq!(meta.pre_launch_command.as_deref(), Some("echo pre"));
        assert_eq!(meta.post_exit_command.as_deref(), Some("echo post"));
        assert!(meta.override_misc);
        assert_eq!(meta.show_console, Some(false));
        assert_eq!(meta.auto_close_console, Some(true));
        assert_eq!(meta.notes.as_deref(), Some("Line 1\nLine 2"));
    }
}
