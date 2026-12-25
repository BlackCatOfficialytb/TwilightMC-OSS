// Pure resolution logic shared by `build.rs` and the crate. No `serde`, no
// `env!`, so it compiles inside a build script. NOT public API of the crate
// itself; re-exported by `build_info`.

#[derive(Debug, Clone, PartialEq, Eq)]
pub struct BuildInfoCore {
    pub version: String,
    pub tag: String,
    pub channel: String,
    pub display_label: String,
    pub window_title: String,
    pub stage_badge: Option<String>,
    pub is_prerelease: bool,
    pub commit_sha: String,
    pub provenance: String,
    pub version_label: String,
    pub release_time: Option<String>,
}

impl BuildInfoCore {
    pub fn version_banner(&self) -> String {
        format!("{} ({})", self.display_label, self.provenance)
    }

    /// User-facing version line: `display_label` plus the short commit SHA,
    /// unless the label already embeds it (snapshot/dev labels do).
    pub fn version_line(&self) -> String {
        display_label_with_commit(&self.display_label, &self.commit_sha)
    }
}

/// Formats the version line without repeating the brand prefix or a short SHA
/// that the label already contains, and keeps the ` · ` separator exact.
pub fn display_label_with_commit(display_label: &str, commit_sha: &str) -> String {
    let sha = commit_sha.trim();
    let short: String = sha.chars().take(7).collect();
    if sha.is_empty()
        || short.is_empty()
        || sha.eq_ignore_ascii_case("unknown")
        || display_label
            .to_ascii_lowercase()
            .contains(&short.to_ascii_lowercase())
    {
        display_label.to_owned()
    } else {
        format!("{display_label} · {short}")
    }
}

#[derive(Debug, Clone, Default)]
pub struct BuildEnv {
    pub release_tag: Option<String>,
    pub release_channel: Option<String>,
    pub github_ref_name: Option<String>,
    pub github_ref_type: Option<String>,
    pub git_tag: Option<String>,
    pub git_branch: Option<String>,
    pub git_sha: Option<String>,
    pub git_date: Option<String>,
    pub pkg_version: String,
    pub provenance: Option<String>,
}

fn clean(v: Option<String>) -> Option<String> {
    v.map(|s| s.trim().to_owned()).filter(|s| !s.is_empty())
}

/// Channel inference from a tag name when `TWILIGHT_RELEASE_CHANNEL` is unset.
pub fn channel_from_tag(tag: &str) -> Option<&'static str> {
    let t = tag.trim();
    let lower = t.to_ascii_lowercase();
    let body = lower.strip_prefix('v').unwrap_or(&lower);
    if lower.starts_with("alpha-") {
        return Some("bolide");
    }
    if lower.starts_with("beta-") {
        return Some("star");
    }
    if lower == "snapshot" || lower.contains("snapshot") || body.contains("snapshot") {
        return Some("snapshot");
    }
    if body.contains('-') {
        return Some("snapshot");
    }
    // Patched prerelease tags (v0.8.0b7.1, v0.8.0pre1.1): the channel marker
    // lives in the third dotted segment ("0b7"/"0pre1"), not the trailing
    // patch segment ("1") — checking only the last segment would miss it.
    // Feature-frozen pre-releases (`preN`) are Star builds (VERSION.md §2).
    if let Some(third) = body.split('.').nth(2) {
        if third.contains("pre") {
            return Some("star");
        }
        if third.contains("rc") {
            return Some("star");
        }
        if third.contains('a') {
            return Some("bolide");
        }
        if third.contains('b') {
            return Some("star");
        }
    }
    if let Some(core) = body.rsplit_once('.').map(|(_, n)| n) {
        if core.contains("pre") {
            return Some("star");
        }
        if core.contains("rc") {
            return Some("star");
        }
        if core.contains('a') {
            return Some("bolide");
        }
        if core.contains('b') {
            return Some("star");
        }
    } else if body.contains('a') {
        return Some("bolide");
    } else if body.contains('b') {
        return Some("star");
    }
    if !body.is_empty() && body.chars().all(|c| c.is_ascii_digit() || c == '.') {
        return Some("stable");
    }
    None
}

/// Maps `TWILIGHT_RELEASE_CHANNEL` / `GITHUB_REF_*` onto the four channels.
pub fn normalize_channel(raw: &str) -> Option<String> {
    match raw.trim().to_ascii_lowercase().as_str() {
        "stable" | "release" => Some("stable".to_owned()),
        "alpha" | "bolide" => Some("bolide".to_owned()),
        "beta" | "star" | "pre" | "rc" | "prerelease" | "pre-release" => Some("star".to_owned()),
        "snapshot" | "main" | "dev" | "local" => Some("snapshot".to_owned()),
        _ => None,
    }
}

pub fn resolve_build_info(env: &BuildEnv) -> BuildInfoCore {
    let pkg = clean(Some(env.pkg_version.clone())).unwrap_or_else(|| "0.0.0".to_owned());

    let ci_tag = clean(env.release_tag.clone()).or_else(|| {
        if env.github_ref_type.as_deref() == Some("tag") {
            clean(env.github_ref_name.clone())
        } else {
            None
        }
    });
    let tag = ci_tag
        .or_else(|| clean(env.git_tag.clone()))
        .unwrap_or_default();

    let mut channel = env.release_channel.as_deref().and_then(normalize_channel);
    if channel.is_none() && !tag.is_empty() {
        channel = channel_from_tag(&tag).map(str::to_owned);
    }
    if channel.is_none() {
        channel = match env.git_branch.as_deref().map(str::trim) {
            Some("beta") => Some("star".to_owned()),
            Some("alpha" | "bolide") => Some("bolide".to_owned()),
            _ => None,
        };
    }
    let channel = channel.unwrap_or_else(|| {
        if tag.is_empty() {
            "snapshot".to_owned()
        } else {
            "stable".to_owned()
        }
    });

    let commit_sha = clean(env.git_sha.clone()).unwrap_or_else(|| "unknown".to_owned());
    let short_sha = if commit_sha == "unknown" {
        "unknown".to_owned()
    } else {
        commit_sha.chars().take(7).collect()
    };

    let is_prerelease = channel != "stable";
    let tag_for_label = if tag.is_empty() {
        format!("v{pkg}")
    } else {
        tag.clone()
    };

    let (display_label, window_title, stage_badge, version_label) = match channel.as_str() {
        "stable" => {
            let title = format!("TwilightMC {tag_for_label}");
            (title.clone(), title.clone(), None, tag_for_label.clone())
        }
        "star" => {
            let title = format!("TwilightMC Star ({tag_for_label})");
            // Feature-frozen pre-releases (`vX.Y.ZpreN`) badge as
            // "Pre-release", release candidates (`vX.Y.ZrcN`) badge as "RC",
            // and plain betas keep "Beta" (VERSION.md §2).
            let third = tag_for_label.trim_start_matches('v').split('.').nth(2);
            let badge = if third.is_some_and(|third| third.contains("pre")) {
                "Pre-release".to_owned()
            } else if third.is_some_and(|third| third.contains("rc")) {
                "RC".to_owned()
            } else {
                "Beta".to_owned()
            };
            (
                title.clone(),
                title.clone(),
                Some(badge),
                tag_for_label.clone(),
            )
        }
        "bolide" => {
            let title = format!("TwilightMC Bolide ({tag_for_label})");
            (
                title.clone(),
                title.clone(),
                Some("Alpha".to_owned()),
                tag_for_label.clone(),
            )
        }
        _ => {
            let base = format!("v{pkg}-{short_sha}");
            let mut title = if tag.is_empty() || tag == "snapshot" {
                format!("TwilightMC Snapshot ({base})")
            } else {
                format!("TwilightMC Snapshot ({tag})")
            };
            if commit_sha == "unknown" {
                title = format!("TwilightMC Dev (v{pkg}-{short_sha})");
            }
            (
                title.clone(),
                title.clone(),
                Some("Snapshot".to_owned()),
                base,
            )
        }
    };

    let provenance = clean(env.provenance.clone()).unwrap_or_else(|| "official".to_owned());

    BuildInfoCore {
        version: pkg.clone(),
        tag: if tag.is_empty() {
            format!("v{pkg}")
        } else {
            tag
        },
        channel,
        display_label,
        window_title,
        stage_badge,
        is_prerelease,
        commit_sha,
        provenance,
        version_label,
        release_time: clean(env.git_date.clone()),
    }
}
