//! Classpath and natives path assembly for a resolved library profile.
use std::collections::{BTreeSet, HashSet};
use std::path::{Path, PathBuf};

use twilight_manifest::{Library, RuntimeContext};

/// Host classpath separator (`;` on Windows, `:` elsewhere).
pub fn separator() -> &'static str {
    if std::env::consts::OS == "windows" {
        ";"
    } else {
        ":"
    }
}

/// Active libraries for the context, split by kind. Storage paths are rooted
/// at `library_root` (usually the shared `libraries/` store).
pub fn active_paths(
    libraries: &[Library],
    ctx: &RuntimeContext,
    library_root: &Path,
    features: &BTreeSet<String>,
) -> (Vec<PathBuf>, Vec<PathBuf>) {
    let mut classpath = Vec::new();
    let mut natives = Vec::new();
    for library in libraries {
        if !library.is_active(ctx, features) {
            continue;
        }
        // local libraries live flat by filename under the instance's own
        // `libraries/` dir, exactly as Prism resolves them
        let storages: Vec<String> = if library.is_local() {
            let local = library.local_storage(ctx);
            if local.is_empty() {
                continue;
            }
            vec![local]
        } else {
            let Some(spec) = library.storage_spec(ctx) else {
                continue;
            };
            // `${arch}` natives (1.8's twitch) download and extract as both
            // word-size variants, mirroring `resolve_downloads`
            if spec.storage.contains("${arch}") {
                ["32", "64"]
                    .iter()
                    .map(|arch| spec.storage.replace("${arch}", arch))
                    .collect()
            } else {
                vec![spec.storage]
            }
        };
        for storage in storages {
            // Untrusted manifest storage paths must stay under the store.
            let Some(path) = twilight_manifest::safe_join(library_root, &storage) else {
                continue;
            };
            if library.is_native() {
                natives.push(path);
            } else {
                classpath.push(path);
            }
        }
    }
    (classpath, natives)
}

/// Joins library paths plus the game jar into a `-cp` string, deduplicating.
pub fn classpath_string(paths: &[PathBuf], main_jar: Option<&Path>) -> String {
    let mut all: Vec<&Path> = paths.iter().map(PathBuf::as_path).collect();
    if let Some(jar) = main_jar {
        all.push(jar);
    }
    let mut seen: HashSet<String> = HashSet::new();
    let mut joined = String::new();
    for path in all {
        let display = path.display().to_string();
        if display.is_empty() || !seen.insert(display.clone()) {
            continue;
        }
        if !joined.is_empty() {
            joined.push_str(separator());
        }
        joined.push_str(&display);
    }
    joined
}

/// Convenience: full profile-wide `-cp`.
pub fn profile_classpath(
    libraries: &[Library],
    ctx: &RuntimeContext,
    library_root: &Path,
    main_jar: Option<&Path>,
    features: &BTreeSet<String>,
) -> String {
    let (paths, _) = active_paths(libraries, ctx, library_root, features);
    classpath_string(&paths, main_jar)
}

#[cfg(test)]
mod tests {
    use super::*;

    fn ctx() -> RuntimeContext {
        RuntimeContext::new("linux", "x86_64")
    }

    fn lib(json: &str) -> Library {
        serde_json::from_str(json).expect("library json")
    }

    fn no_features() -> BTreeSet<String> {
        BTreeSet::new()
    }

    /// Displays a path with `/` separators on every host, so assertions are
    /// platform-portable (Windows hosts join with `\`).
    fn slash(path: &Path) -> String {
        path.display().to_string().replace('\\', "/")
    }

    const GUAVA: &str = r#"{ "name": "com.google.guava:guava:33.0.0-jre", "url": "https://e/" }"#;
    const LWJGL: &str = r#"{ "name": "org.lwjgl:lwjgl:3.3.3", "natives": { "linux": "natives-linux" },
        "downloads": { "classifiers": { "natives-linux": { "url": "https://e/l", "sha1": "a", "size": 1 } } } }"#;
    const INACTIVE: &str = r#"{ "name": "t:inactive:1", "rules": [{ "action": "disallow" }] }"#;

    #[test]
    fn splits_active_libraries_into_classpath_and_natives() {
        let libs = vec![lib(GUAVA), lib(LWJGL), lib(INACTIVE)];
        let root = Path::new("/store");
        let (classpath, natives) = active_paths(&libs, &ctx(), root, &no_features());
        assert_eq!(
            classpath.iter().map(|p| slash(p)).collect::<Vec<_>>(),
            vec!["/store/com/google/guava/guava/33.0.0-jre/guava-33.0.0-jre.jar"]
        );
        assert_eq!(
            natives.iter().map(|p| slash(p)).collect::<Vec<_>>(),
            vec!["/store/org/lwjgl/lwjgl/3.3.3/lwjgl-3.3.3-natives-linux.jar"]
        );

        let cp = classpath_string(&classpath, Some(Path::new("/store/game.jar")));
        let expected = format!(
            "/store/com/google/guava/guava/33.0.0-jre/guava-33.0.0-jre.jar{}/store/game.jar",
            separator()
        );
        assert_eq!(cp.replace('\\', "/"), expected);
    }

    #[test]
    fn traversal_storage_paths_are_skipped() {
        // `filename` override carries traversal into the storage path; the
        // classpath builder must never join it outside the store root.
        let evil = lib(
            r#"{ "name": "com.example:evil:1.0", "filename": "../../evil.jar", "url": "https://e/" }"#,
        );
        let (classpath, natives) =
            active_paths(&[evil], &ctx(), Path::new("/store"), &no_features());
        assert!(classpath.is_empty(), "{classpath:?}");
        assert!(natives.is_empty());
    }

    #[test]
    fn classpath_deduplicates_and_skips_empty() {
        let paths = vec![PathBuf::from("/a"), PathBuf::from("/a"), PathBuf::new()];
        assert_eq!(
            classpath_string(&paths, Some(Path::new("/j"))),
            format!("/a{}/j", separator())
        );
        assert_eq!(classpath_string(&[], None), "");
    }

    #[test]
    #[cfg(windows)]
    fn windows_separator_changes() {
        assert_eq!(separator(), ";");
    }
}
