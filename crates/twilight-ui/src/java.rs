// IPC bridge to twilight-runtime's JVM discovery, feeding the Settings page a
// preview of every auto-detected Java runtime with parsed versions.

use twilight_runtime::{ChecksumPolicy, JavaInstallation, discover_java};

/// Frontend-facing runtime view. `JavaInstallation` itself is not serde and
/// paths arrive pre-stringified so the webview never manipulates PathBufs.
#[derive(Clone, serde::Serialize)]
pub struct JavaRuntime {
    /// Parsed major (`8`, `17`, `21`, ...).
    pub major: i32,
    /// Original version string, e.g. `21.0.5`.
    pub version: String,
    /// JVM home directory (holds `bin/java`).
    pub home: String,
    /// Executable used for probes and for spawning the game.
    pub executable: String,
}

/// Newest first; ties keep a stable full-string order so the preview never
/// reshuffles between rescans.
fn to_sorted_runtimes(installations: Vec<JavaInstallation>) -> Vec<JavaRuntime> {
    let mut runtimes: Vec<JavaRuntime> = installations
        .into_iter()
        .map(|inst| JavaRuntime {
            major: inst.version.major,
            version: inst.version.full.clone(),
            home: inst.jvm_home.display().to_string(),
            executable: inst.executable.display().to_string(),
        })
        .collect();
    runtimes.sort_by(|a, b| {
        let key_a = (&a.major, &a.version);
        let key_b = (&b.major, &b.version);
        key_b.cmp(&key_a)
    });
    runtimes
}

#[tauri::command]
pub async fn discover_java_installations(
    app: tauri::AppHandle,
) -> Result<Vec<JavaRuntime>, String> {
    discover_and_prune(app).await
}

/// `list_java` alias for [`discover_java_installations`].
#[tauri::command]
pub async fn list_java(app: tauri::AppHandle) -> Result<Vec<JavaRuntime>, String> {
    discover_and_prune(app).await
}

/// Shared scan + cleanup. Replaces the caller's JRE list cleanly and prunes
/// stale state from `settings.json`:
///
/// - every `custom_java_paths` entry is validated with `Path::is_file()`
///   **and** [`twilight_runtime::probe_java_installation`]; broken symlinks,
///   empty folders and non-runnable paths are removed (not just hidden);
/// - `selected_java_path` is cleared when it no longer resolves to a valid
///   runtime (or isn't in the surviving discovered/custom set);
/// - the cleaned `settings.json` is persisted;
/// - the returned list is rebuilt from scratch (no stale merge with any
///   previous result), merging still-valid custom runtimes.
async fn discover_and_prune(app: tauri::AppHandle) -> Result<Vec<JavaRuntime>, String> {
    // ---- scan system first; `discover_java` already skips broken symlinks,
    // empty folders and homes without a runnable `bin/java`. ----
    let discovered = discover_java().await.map_err(|e| e.to_string())?;

    // ---- validate + prune custom paths ----
    let settings_path = crate::accounts::settings_path(&app).await?;
    let mut settings = crate::accounts::load_settings(&settings_path).await;
    let original_custom = settings.custom_java_paths.clone();
    let original_selected = settings.selected_java_path.clone();

    let mut kept_custom: Vec<String> = Vec::new();
    let mut custom_installations: Vec<JavaInstallation> = Vec::new();
    // `retain_existing_custom_java` first drops empties + non-files
    // (broken symlinks / empty folders / missing); then probe the runtime.
    for trimmed in retain_existing_custom_java(&settings.custom_java_paths) {
        let path = std::path::Path::new(&trimmed);
        match twilight_runtime::probe_java_installation(path).await {
            Ok(inst) => {
                kept_custom.push(trimmed);
                custom_installations.push(inst);
            }
            Err(_) => { /* drop broken runtime */ }
        }
    }

    // combine discovered + custom, dedup by executable key
    let mut combined: Vec<JavaInstallation> = discovered.clone();
    for inst in custom_installations {
        let k = java_key(&inst.executable.to_string_lossy());
        if !combined
            .iter()
            .any(|d| java_key(&d.executable.to_string_lossy()) == k)
        {
            combined.push(inst);
        }
    }

    let valid_keys: std::collections::BTreeSet<String> = combined
        .iter()
        .map(|d| java_key(&d.executable.to_string_lossy()))
        .collect();
    // also accept a custom path string itself as a still-valid selection
    let mut selection_keys = valid_keys.clone();
    for p in &kept_custom {
        selection_keys.insert(java_key(p));
    }

    // ---- clear stale selected_java_path ----
    let mut selected_changed = false;
    if let Some(sel) = &original_selected
        && !selected_java_still_valid(sel, &selection_keys, |p| std::path::Path::new(p).is_file())
    {
        settings.selected_java_path = None;
        selected_changed = true;
    }
    // ---- persist cleaned settings if anything changed ----
    let custom_changed = kept_custom != original_custom;
    if custom_changed || selected_changed {
        settings.custom_java_paths = kept_custom;
        let _ = crate::accounts::save_settings(&settings_path, &settings).await;
    }

    Ok(to_sorted_runtimes(combined))
}

/// `key` canonicalization used to match a `selected_java_path` against the
/// surviving runtime set (case-folded, `\`→`/`, canonicalized when possible).
pub(crate) fn java_key(p: &str) -> String {
    let path = std::path::Path::new(p.trim());
    path.canonicalize()
        .unwrap_or_else(|_| path.to_path_buf())
        .to_string_lossy()
        .replace('\\', "/")
        .to_ascii_lowercase()
}

/// A `selected_java_path` survives rescan only when it still points at a real
/// file (`Path::is_file()`, not a broken symlink/empty folder) *and* resolves
/// to a runtime in the surviving set.
pub(crate) fn selected_java_still_valid(
    selected: &str,
    selection_keys: &std::collections::BTreeSet<String>,
    is_file: impl Fn(&str) -> bool,
) -> bool {
    let trimmed = selected.trim();
    !trimmed.is_empty() && is_file(trimmed) && selection_keys.contains(&java_key(trimmed))
}

/// Keeps only non-empty custom paths that are real files; broken symlinks and
/// empty folders are pruned. (Probing happens separately.)
pub(crate) fn retain_existing_custom_java(paths: &[String]) -> Vec<String> {
    paths
        .iter()
        .map(|p| p.trim().to_owned())
        .filter(|p| !p.is_empty() && std::path::Path::new(p).is_file())
        .collect()
}
/// Validates a user-picked Java executable and reports its version, the
/// Prism "Browse to java" step. Accepts a `bin/java[.exe]`, a `javaw.exe`, or
/// a JVM home directory, and rejects anything that does not answer a version
/// probe.
#[tauri::command]
pub async fn probe_java_path(path: String) -> Result<JavaRuntime, String> {
    let raw = path.trim();
    if raw.is_empty() {
        return Err("no Java path given".into());
    }
    let installation = twilight_runtime::probe_java_installation(std::path::Path::new(raw))
        .await
        .map_err(|e| format!("not a usable Java runtime ({raw}): {e}"))?;
    Ok(JavaRuntime {
        major: installation.version.major,
        version: installation.version.full,
        home: installation.jvm_home.display().to_string(),
        executable: installation.executable.display().to_string(),
    })
}

fn parse_vendor(vendor: &str) -> Result<twilight_runtime::JavaVendor, String> {
    match vendor.trim().to_ascii_lowercase().as_str() {
        "adoptium" | "temurin" | "eclipse_temurin" => Ok(twilight_runtime::JavaVendor::Adoptium),
        "mojang" => Ok(twilight_runtime::JavaVendor::Mojang),
        "azul" | "zulu" => Ok(twilight_runtime::JavaVendor::Azul),
        "liberica" | "bellsoft" => Ok(twilight_runtime::JavaVendor::Liberica),
        "corretto" | "amazon" => Ok(twilight_runtime::JavaVendor::Corretto),
        "microsoft" | "ms" => Ok(twilight_runtime::JavaVendor::Microsoft),
        "graalvm" | "oracle_graalvm" => Ok(twilight_runtime::JavaVendor::Graalvm),
        "openlogic" => Ok(twilight_runtime::JavaVendor::Openlogic),
        other => Err(format!("unsupported Java vendor: {other}")),
    }
}

fn parse_image_type(image_type: &str) -> Result<twilight_runtime::JavaImageType, String> {
    match image_type.trim().to_ascii_lowercase().as_str() {
        "jre" => Ok(twilight_runtime::JavaImageType::Jre),
        "jdk" => Ok(twilight_runtime::JavaImageType::Jdk),
        other => Err(format!("unsupported Java image type: {other}")),
    }
}

/// Downloads a Java runtime from a supported vendor, verifies published
/// checksums, extracts it into the configured Java runtimes folder, probes it,
/// registers it as a custom runtime and selects it. Strictly user-triggered.
/// Developer Mode allows an unpublished checksum to be computed locally.
#[tauri::command]
pub async fn download_java_runtime(
    app: tauri::AppHandle,
    vendor: String,
    major: i32,
    image_type: Option<String>,
) -> Result<JavaRuntime, String> {
    let vendor = parse_vendor(&vendor)?;
    let image_type = parse_image_type(image_type.as_deref().unwrap_or("jre"))?;
    if !vendor.supported_majors().contains(&major) {
        return Err(format!(
            "{} does not support Java {major}",
            vendor.display_name()
        ));
    }
    if !vendor.supports_image_type(image_type) {
        return Err(format!(
            "{} does not provide {}",
            vendor.display_name(),
            image_type.as_str().to_uppercase()
        ));
    }
    let root = std::path::PathBuf::from(crate::storage::get_storage(app.clone()).await?.java_dir);
    let dev_mode = crate::accounts::load_settings(&crate::accounts::settings_path(&app).await?)
        .await
        .dev_mode;
    let policy = if dev_mode {
        ChecksumPolicy::AllowMissing
    } else {
        ChecksumPolicy::Require
    };
    let client = reqwest::Client::new();
    let task_id = format!(
        "java-download-{}-{major}-{}",
        vendor.slug(),
        image_type.as_str()
    );
    let emitter = crate::downloads::ProgressEmitter::new(
        &app,
        task_id,
        format!("Java {major} ({})", vendor.display_name()),
    );
    let emitter_cb = emitter.clone();
    let installed = twilight_runtime::install_java_runtime_with_progress_and_policy(
        &client,
        &root,
        vendor,
        major,
        image_type,
        policy,
        move |downloaded, total, stage| {
            emitter_cb.set_stage(stage.to_owned());
            let indeterminate = matches!(stage, "verifying" | "extracting");
            let done = if stage == "done" { 1 } else { 0 };
            emitter_cb.emit(done, 1, downloaded, total, indeterminate || stage == "done");
        },
    )
    .await
    .map_err(|e| e.to_string())?;
    emitter.emit_complete(1, 1, 1, Some(1));
    let executable = installed.executable.display().to_string();
    crate::prefs::add_custom_java(app.clone(), executable.clone()).await?;
    crate::prefs::apply_java_runtime(app, Some(executable.clone())).await?;
    Ok(JavaRuntime {
        major: installed.version.major,
        version: installed.version.full,
        home: installed.jvm_home.display().to_string(),
        executable,
    })
}

/// Backward-compatible Adoptium-only command.
#[tauri::command]
pub async fn download_adoptium_java(
    app: tauri::AppHandle,
    major: i32,
) -> Result<JavaRuntime, String> {
    download_java_runtime(app, "adoptium".to_owned(), major, Some("jre".to_owned())).await
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn rescan_prunes_deleted_custom_paths_and_clears_stale_selection() {
        let dir = std::env::temp_dir().join(format!("tw-java-prune-{}", std::process::id()));
        std::fs::create_dir_all(&dir).unwrap();
        let real = dir.join("java");
        std::fs::write(&real, b"#!/bin/sh\necho ok\n").unwrap();
        let deleted = dir.join("deleted-java");
        let empty_folder = dir.join("empty");
        std::fs::create_dir_all(&empty_folder).unwrap();

        let input = vec![
            real.to_string_lossy().into_owned(),
            deleted.to_string_lossy().into_owned(),
            empty_folder.to_string_lossy().into_owned(),
            String::new(),
        ];
        let kept = retain_existing_custom_java(&input);
        assert_eq!(kept, vec![real.to_string_lossy().into_owned()]);
        assert!(!kept.contains(&deleted.to_string_lossy().into_owned()));

        let mut keys = std::collections::BTreeSet::new();
        keys.insert(java_key(&real.to_string_lossy()));
        assert!(!selected_java_still_valid(
            &deleted.to_string_lossy(),
            &keys,
            |p| std::path::Path::new(p).is_file()
        ));
        assert!(selected_java_still_valid(
            &real.to_string_lossy(),
            &keys,
            |p| std::path::Path::new(p).is_file()
        ));
        std::fs::remove_dir_all(&dir).ok();
    }

    #[test]
    fn sorting_puts_newest_major_first() {
        let make = |major: i32, full: &str| JavaInstallation {
            executable: std::path::PathBuf::from(format!("C:/jdk-{full}/bin/java.exe")),
            jvm_home: std::path::PathBuf::from(format!("C:/jdk-{full}")),
            version: twilight_runtime::JavaVersion {
                major,
                full: full.to_owned(),
            },
        };

        let runtimes = to_sorted_runtimes(vec![
            make(17, "17.0.9"),
            make(21, "21.0.5"),
            make(8, "1.8.0_392"),
        ]);
        let majors: Vec<i32> = runtimes.iter().map(|r| r.major).collect();
        assert_eq!(
            majors,
            vec![21, 17, 8],
            "newest major first regardless of input order"
        );
        assert_eq!(runtimes[0].version, "21.0.5");
        assert_eq!(runtimes[0].home, "C:/jdk-21.0.5");
        assert!(runtimes[0].executable.ends_with("bin/java.exe"));
    }
}
