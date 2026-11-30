//! System Java runtime management: JVM discovery across PATH/env/OS roots,
//! fast version detection and manifest compatibility matching.

mod adoptium;
mod discovery;
mod error;
mod gc;
mod java_download;
mod matcher;
#[cfg(test)]
mod test_server;
mod version;

pub use adoptium::{
    ADOPTIUM_API_BASE, ADOPTIUM_GITHUB_RELEASES_ATOM, AdoptiumAsset, AtomRelease,
    adoptium_asset_url, atom_asset_filename, fetch_adoptium_asset, fetch_adoptium_asset_for,
    fetch_adoptium_asset_with_atom, install_adoptium_java, install_adoptium_java_with_progress,
    map_os_arch, parse_assets, parse_atom_feed,
};
pub use discovery::{
    candidate_jvm_roots, discover_java, jvm_home_from_executable, parse_reg_java_home_output,
    scan_roots,
};
pub use error::RuntimeError;
pub use gc::{FlagCompat, flag_compat, java_badge};
pub use java_download::{
    Checksum, ChecksumPolicy, JavaDownloadBases, JavaImageType, JavaVendor, ResolvedJavaAsset,
    ResolvedJavaDownload, ResolvedMojangRuntime, install_java_runtime_with_progress,
    install_java_runtime_with_progress_and_policy, install_resolved_java_runtime_with_progress,
    openlogic_download_url_with_base, parse_azul_packages, parse_corretto_index,
    parse_graalvm_github_releases, parse_liberica_releases, parse_mojang_all_json,
    parse_mojang_runtime_manifest, parse_openlogic_downloads_page, parse_sha1_text,
    parse_sha256_text, resolve_java_download, resolve_java_download_with_bases,
    resolve_java_download_with_bases_and_policy, resolve_java_download_with_policy,
};
pub use matcher::{is_compatible, select_best_java};
pub use version::{
    JavaInstallation, JavaVersion, java_executable_relative, parse_java_version,
    probe_java_installation, probe_output_version, probe_version, release_file_version,
    release_line_version,
};
