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
pub async fn discover_java_installations() -> Result<Vec<JavaRuntime>, String> {
    let installations = discover_java().await.map_err(|e| e.to_string())?;
    Ok(to_sorted_runtimes(installations))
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
