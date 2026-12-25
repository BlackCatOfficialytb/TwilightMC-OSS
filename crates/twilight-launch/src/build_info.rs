// Build-time release identity. Resolves channel + tag once at compile time.
// No hardcoded `Bolide`, `alpha-v`, `pre-release UI`, `Star`, `Snapshot`.
//
// Priority: explicit `TWILIGHT_RELEASE_TAG`/`TWILIGHT_RELEASE_CHANNEL`
// (CI; `GITHUB_REF_NAME` when `GITHUB_REF_TYPE=tag`) -> git metadata ->
// `CARGO_PKG_VERSION`. `build.rs` emits `TWILIGHT_*` + `cargo:rerun-if-*`.
// Pure resolution lives in `build_info_resolve`, shared with `build.rs`.

use crate::build_info_resolve::display_label_with_commit;
pub use crate::build_info_resolve::{
    BuildEnv, BuildInfoCore, channel_from_tag, normalize_channel, resolve_build_info,
};

/// Serializable build identity exposed over IPC as `get_build_info`.
#[derive(Debug, Clone, PartialEq, Eq, serde::Serialize, serde::Deserialize)]
pub struct BuildInfo {
    pub version: String,
    pub tag: String,
    pub channel: String,
    pub display_label: String,
    /// `display_label` plus ` · <short sha>` only when the label does not
    /// already embed the commit (snapshot/dev identities do).
    #[serde(default)]
    pub version_line: String,
    pub window_title: String,
    pub stage_badge: Option<String>,
    pub is_prerelease: bool,
    pub commit_sha: String,
    pub provenance: String,
    pub version_label: String,
    pub release_time: Option<String>,
}

impl From<BuildInfoCore> for BuildInfo {
    fn from(c: BuildInfoCore) -> Self {
        let version_line = c.version_line();
        BuildInfo {
            version: c.version,
            tag: c.tag,
            channel: c.channel,
            display_label: c.display_label,
            version_line,
            window_title: c.window_title,
            stage_badge: c.stage_badge,
            is_prerelease: c.is_prerelease,
            commit_sha: c.commit_sha,
            provenance: c.provenance,
            version_label: c.version_label,
            release_time: c.release_time,
        }
    }
}

impl BuildInfo {
    /// Console identity line: `{display_label} ({provenance})`.
    pub fn version_banner(&self) -> String {
        format!("{} ({})", self.display_label, self.provenance)
    }

    /// The compiled-in build info (`build.rs` resolved `TWILIGHT_*`).
    pub fn current() -> Self {
        BuildInfo::from(resolve_build_info(&BuildEnv {
            release_tag: nonempty(option_env!("TWILIGHT_RELEASE_TAG")),
            release_channel: nonempty(option_env!("TWILIGHT_RELEASE_CHANNEL")),
            github_ref_name: None,
            github_ref_type: None,
            git_tag: None,
            git_branch: None,
            git_sha: nonempty(option_env!("TWILIGHT_COMMIT")),
            git_date: nonempty(option_env!("TWILIGHT_RELEASE_TIME")),
            pkg_version: env!("CARGO_PKG_VERSION").to_owned(),
            provenance: nonempty(option_env!("TWILIGHT_PROVENANCE")),
        }))
        .override_from_compiled()
    }

    /// Use `build.rs`-emitted exact strings when present (they are authoritative).
    fn override_from_compiled(mut self) -> Self {
        if let Some(v) = nonempty(option_env!("TWILIGHT_DISPLAY_LABEL")) {
            self.display_label = v;
        }
        if let Some(v) = nonempty(option_env!("TWILIGHT_WINDOW_TITLE")) {
            self.window_title = v;
        }
        if let Some(v) = nonempty(option_env!("TWILIGHT_STAGE_BADGE")) {
            self.stage_badge = Some(v);
        }
        if option_env!("TWILIGHT_STAGE_BADGE") == Some("") {
            self.stage_badge = None;
        }
        if let Some(v) = nonempty(option_env!("TWILIGHT_VERSION_LABEL")) {
            self.version_label = v;
        }
        self.is_prerelease = option_env!("TWILIGHT_IS_PRERELEASE") == Some("true");
        if let Some(v) = nonempty(option_env!("TWILIGHT_COMMIT")) {
            self.commit_sha = v;
        }
        if let Some(v) = nonempty(option_env!("TWILIGHT_PROVENANCE")) {
            self.provenance = v;
        }
        self.version_line = display_label_with_commit(&self.display_label, &self.commit_sha);
        self
    }
}

fn nonempty(v: Option<&str>) -> Option<String> {
    v.map(str::trim)
        .filter(|s| !s.is_empty())
        .map(str::to_owned)
}

#[cfg(test)]
mod tests {
    use super::*;

    fn env(tag: Option<&str>, channel: Option<&str>) -> BuildEnv {
        BuildEnv {
            release_tag: tag.map(str::to_owned),
            release_channel: channel.map(str::to_owned),
            pkg_version: "0.8.0".to_owned(),
            git_sha: Some("abcdef1234567890".to_owned()),
            git_branch: Some("main".to_owned()),
            provenance: Some("official".to_owned()),
            ..Default::default()
        }
    }

    #[test]
    fn star_beta_tag_resolves_star() {
        let i = resolve_build_info(&env(Some("v0.8.0b4"), Some("beta")));
        assert_eq!(i.channel, "star");
        assert_eq!(i.display_label, "TwilightMC Star (v0.8.0b4)");
        assert_eq!(i.window_title, "TwilightMC Star (v0.8.0b4)");
        assert_eq!(i.stage_badge.as_deref(), Some("Beta"));
        assert!(i.is_prerelease);
        assert_eq!(i.version_banner(), "TwilightMC Star (v0.8.0b4) (official)");
        assert!(!i.display_label.contains("pre-release UI"));
        assert!(!i.display_label.contains("Bolide"));
    }

    #[test]
    fn star_pre_tag_resolves_star_with_pre_release_badge() {
        // vX.Y.ZpreN: feature-frozen Star pre-release (VERSION.md §2).
        let i = resolve_build_info(&env(Some("v0.8.0pre1"), Some("beta")));
        assert_eq!(i.channel, "star");
        assert_eq!(i.display_label, "TwilightMC Star (v0.8.0pre1)");
        assert_eq!(i.window_title, "TwilightMC Star (v0.8.0pre1)");
        assert_eq!(i.stage_badge.as_deref(), Some("Pre-release"));
        assert!(i.is_prerelease);
        // inferred from tag alone, patched form included
        assert_eq!(channel_from_tag("v0.8.0pre1"), Some("star"));
        assert_eq!(channel_from_tag("v0.8.0pre1.2"), Some("star"));
        let inferred = resolve_build_info(&env(Some("v0.8.0pre1"), None));
        assert_eq!(inferred.channel, "star");
        assert_eq!(inferred.stage_badge.as_deref(), Some("Pre-release"));
        // "pre" channel spelling also normalizes onto Star
        let pre_channel = resolve_build_info(&env(Some("v0.8.0pre1"), Some("pre")));
        assert_eq!(pre_channel.channel, "star");
        assert_eq!(pre_channel.stage_badge.as_deref(), Some("Pre-release"));
    }

    #[test]
    fn star_rc_tag_resolves_star_with_rc_badge() {
        // v0.1.0rc1: final pre-stable Star release candidate (VERSION.md §2).
        let i = resolve_build_info(&env(Some("v0.1.0rc1"), Some("beta")));
        assert_eq!(i.channel, "star");
        assert_eq!(i.display_label, "TwilightMC Star (v0.1.0rc1)");
        assert_eq!(i.window_title, "TwilightMC Star (v0.1.0rc1)");
        assert_eq!(i.stage_badge.as_deref(), Some("RC"));
        assert!(i.is_prerelease);
        // inferred from tag alone, patched RC form included
        assert_eq!(channel_from_tag("v0.1.0rc1"), Some("star"));
        assert_eq!(channel_from_tag("v0.1.0rc1.2"), Some("star"));
        let inferred = resolve_build_info(&env(Some("v0.1.0rc1"), None));
        assert_eq!(inferred.channel, "star");
        assert_eq!(inferred.display_label, "TwilightMC Star (v0.1.0rc1)");
        assert_eq!(inferred.stage_badge.as_deref(), Some("RC"));
        assert!(inferred.is_prerelease);
        // "rc" channel spelling also normalizes onto Star
        let rc_channel = resolve_build_info(&env(Some("v0.1.0rc1"), Some("rc")));
        assert_eq!(rc_channel.channel, "star");
        assert_eq!(rc_channel.stage_badge.as_deref(), Some("RC"));
    }

    #[test]
    fn bolide_alpha_tag_resolves_bolide() {
        let i = resolve_build_info(&env(Some("v0.8.0a1"), Some("alpha")));
        assert_eq!(i.channel, "bolide");
        assert_eq!(i.display_label, "TwilightMC Bolide (v0.8.0a1)");
        assert_eq!(i.stage_badge.as_deref(), Some("Alpha"));
        assert!(i.is_prerelease);
        assert!(!i.display_label.contains("pre-release UI"));
        assert!(!i.display_label.contains("alpha-v"));
    }

    #[test]
    fn stable_v1_tag_resolves_stable_no_badge() {
        let i = resolve_build_info(&env(Some("v1.0.0"), Some("stable")));
        assert_eq!(i.channel, "stable");
        assert_eq!(i.display_label, "TwilightMC v1.0.0");
        assert_eq!(i.window_title, "TwilightMC v1.0.0");
        assert_eq!(i.stage_badge, None);
        assert!(!i.is_prerelease);
    }

    #[test]
    fn channel_inferred_from_tag_when_unset() {
        assert_eq!(channel_from_tag("v0.8.0b4"), Some("star"));
        // patched Star tags carry a trailing .N segment after the b marker
        assert_eq!(channel_from_tag("v0.8.0b7.1"), Some("star"));
        assert_eq!(channel_from_tag("v0.8.0a1"), Some("bolide"));
        assert_eq!(channel_from_tag("v1.0.0"), Some("stable"));
        assert_eq!(channel_from_tag("beta-v0.6.0-b1"), Some("star"));
        assert_eq!(channel_from_tag("alpha-v0.5.1"), Some("bolide"));
        assert_eq!(channel_from_tag("snapshot"), Some("snapshot"));
        let i = resolve_build_info(&env(Some("v0.8.0b4"), None));
        assert_eq!(i.channel, "star");
        let patched = resolve_build_info(&env(Some("v0.8.0b7.1"), None));
        assert_eq!(patched.channel, "star");
        assert_eq!(patched.display_label, "TwilightMC Star (v0.8.0b7.1)");
        let i = resolve_build_info(&env(Some("v0.8.0a1"), None));
        assert_eq!(i.channel, "bolide");
    }

    #[test]
    fn snapshot_label_uses_pkg_version_and_sha() {
        let i = resolve_build_info(&env(Some("snapshot"), Some("snapshot")));
        assert_eq!(i.channel, "snapshot");
        assert!(
            i.display_label
                .starts_with("TwilightMC Snapshot (v0.8.0-abcdef1"),
            "{}",
            i.display_label
        );
        assert_eq!(i.stage_badge.as_deref(), Some("Snapshot"));
        assert!(i.is_prerelease);
        assert!(!i.display_label.contains("pre-release UI"));
    }

    #[test]
    fn version_line_never_repeats_brand_or_embedded_sha() {
        let snapshot = resolve_build_info(&env(Some("snapshot"), Some("snapshot")));
        assert_eq!(
            snapshot.version_line(),
            "TwilightMC Snapshot (v0.8.0-abcdef1)"
        );
        assert_eq!(snapshot.version_line().matches("TwilightMC").count(), 1);
        assert_eq!(snapshot.version_line().matches("abcdef1").count(), 1);
        assert!(
            !snapshot.version_line().contains("·"),
            "{}",
            snapshot.version_line()
        );

        let star = resolve_build_info(&env(Some("v0.8.0b4"), Some("beta")));
        assert_eq!(star.version_line(), "TwilightMC Star (v0.8.0b4) · abcdef1");

        let bolide = resolve_build_info(&env(Some("v0.8.0a1"), Some("alpha")));
        assert_eq!(
            bolide.version_line(),
            "TwilightMC Bolide (v0.8.0a1) · abcdef1"
        );

        let stable = resolve_build_info(&env(Some("v1.0.0"), Some("stable")));
        assert_eq!(stable.version_line(), "TwilightMC v1.0.0 · abcdef1");

        // unknown commits must not leak a fake SHA suffix
        let mut unknown = env(None, None);
        unknown.git_sha = None;
        unknown.git_branch = None;
        let dev = resolve_build_info(&unknown);
        assert_eq!(dev.version_line(), dev.display_label);
        assert!(
            !dev.version_line().contains(" · "),
            "{}",
            dev.version_line()
        );
    }

    #[test]
    fn build_info_exposes_the_clean_version_line() {
        let i = BuildInfo::from(resolve_build_info(&env(Some("v0.8.0b4"), Some("beta"))));
        assert_eq!(i.display_label, "TwilightMC Star (v0.8.0b4)");
        assert_eq!(i.version_line, "TwilightMC Star (v0.8.0b4) · abcdef1");
    }

    #[test]
    fn github_ref_tag_fallback() {
        let mut e = env(None, None);
        e.github_ref_type = Some("tag".to_owned());
        e.github_ref_name = Some("v1.2.3".to_owned());
        let i = resolve_build_info(&e);
        assert_eq!(i.channel, "stable");
        assert_eq!(i.display_label, "TwilightMC v1.2.3");
    }

    #[test]
    fn clean_fallback_to_pkg_version() {
        let mut e = env(None, None);
        e.git_branch = None;
        e.git_sha = None;
        let i = resolve_build_info(&e);
        assert_eq!(i.version, "0.8.0");
        assert!(!i.display_label.contains("pre-release UI"));
        assert!(!i.display_label.contains("Bolide"));
    }
}
