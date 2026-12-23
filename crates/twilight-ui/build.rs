use std::process::Command;

fn git(args: &[&str]) -> Option<String> {
    let out = Command::new("git").args(args).output().ok()?;
    if !out.status.success() {
        return None;
    }
    let s = String::from_utf8_lossy(&out.stdout).trim().to_owned();
    if s.is_empty() { None } else { Some(s) }
}

fn main() {
    // Build-time release identity (see `twilight-launch::build_info`).
    println!("cargo:rerun-if-env-changed=TWILIGHT_RELEASE_TAG");
    println!("cargo:rerun-if-env-changed=TWILIGHT_RELEASE_CHANNEL");
    println!("cargo:rerun-if-env-changed=GITHUB_REF_NAME");
    println!("cargo:rerun-if-env-changed=GITHUB_REF_TYPE");
    println!("cargo:rerun-if-env-changed=TWILIGHT_PROVENANCE");
    println!("cargo:rerun-if-changed=../../.git/HEAD");

    let env_tag = std::env::var("TWILIGHT_RELEASE_TAG")
        .ok()
        .filter(|s| !s.trim().is_empty());
    let env_channel = std::env::var("TWILIGHT_RELEASE_CHANNEL")
        .ok()
        .filter(|s| !s.trim().is_empty());
    let github_ref_name = std::env::var("GITHUB_REF_NAME")
        .ok()
        .filter(|s| !s.trim().is_empty());
    let github_ref_type = std::env::var("GITHUB_REF_TYPE").ok();

    let git_tag = git(&["describe", "--tags", "--exact-match", "HEAD"]);
    let git_branch = git(&["rev-parse", "--abbrev-ref", "HEAD"]);
    let git_sha = git(&["rev-parse", "--short=7", "HEAD"]);
    let git_date = git(&["show", "-s", "--format=%cI", "HEAD"]);
    let dirty = git(&["status", "--porcelain"])
        .map(|s| !s.is_empty())
        .unwrap_or(false);

    let pkg_version =
        std::env::var("CARGO_PKG_VERSION").unwrap_or_else(|_| env!("CARGO_PKG_VERSION").to_owned());
    let provenance = std::env::var("TWILIGHT_PROVENANCE")
        .ok()
        .filter(|s| !s.trim().is_empty())
        .unwrap_or_else(|| "official".to_owned());

    let info = twilight_launch::resolve_build_info(&twilight_launch::BuildEnv {
        release_tag: env_tag,
        release_channel: env_channel,
        github_ref_name,
        github_ref_type,
        git_tag,
        git_branch,
        git_sha,
        git_date,
        pkg_version,
        provenance: Some(if dirty {
            format!("{provenance}-dirty")
        } else {
            provenance
        }),
    });

    println!("cargo:rustc-env=TWILIGHT_RELEASE_TAG={}", info.tag);
    println!("cargo:rustc-env=TWILIGHT_RELEASE_CHANNEL={}", info.channel);
    println!(
        "cargo:rustc-env=TWILIGHT_DISPLAY_LABEL={}",
        info.display_label
    );
    println!(
        "cargo:rustc-env=TWILIGHT_WINDOW_TITLE={}",
        info.window_title
    );
    println!(
        "cargo:rustc-env=TWILIGHT_STAGE_BADGE={}",
        info.stage_badge.clone().unwrap_or_default()
    );
    println!(
        "cargo:rustc-env=TWILIGHT_IS_PRERELEASE={}",
        info.is_prerelease
    );
    println!("cargo:rustc-env=TWILIGHT_COMMIT={}", info.commit_sha);
    println!("cargo:rustc-env=TWILIGHT_PROVENANCE={}", info.provenance);
    println!(
        "cargo:rustc-env=TWILIGHT_VERSION_LABEL={}",
        info.version_label
    );
    println!(
        "cargo:rustc-env=TWILIGHT_RELEASE_TIME={}",
        info.release_time.clone().unwrap_or_default()
    );

    tauri_build::build();
}
