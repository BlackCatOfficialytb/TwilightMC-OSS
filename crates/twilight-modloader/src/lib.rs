//! Mod-loader metadata for the launch pipeline: Fabric/Quilt native meta APIs
//! and the Prism/Freesm Meta v1 indices (Forge, NeoForge). Endpoints, profile
//! parsing and the composite launch component (main class + loader libraries)
//! that the CLI overlays onto a vanilla launch.

mod component;
mod error;
mod resolver;

#[cfg(test)]
mod test_server;

pub use component::{
    ComponentPack, LITELOADER_LEGACY_BASE, LITELOADER_PUBLIC_BASE, LITELOADER_SNAPSHOTS_BASE,
    LoaderLibrary, LoaderProfile, MappingPin, PackPatch, ResolvedLoaderLib,
    apply_component_overlays, liteloader_mirror_bases, override_mapping,
    resolve_liteloader_download_requests, set_liteloader_mirror_override,
    synthetic_vanilla_profile,
};
pub use error::LoaderError;
pub use resolver::{
    CLEANROOM_JAVA_MAJORS, CLEANROOM_MAVEN_BASE, CLEANROOM_METADATA_URL, CLEANROOM_RELEASES_BASE,
    DEFAULT_LEGACY_FML_LIBRARIES_BASE, FABRIC_META_BASE, FORGE_MAVEN_BASE, FORGE_WRAPPER_MAIN,
    LEGACY_FABRIC_MAVEN_BASE, LEGACY_FABRIC_META_BASE, LoaderBuild, MINECRAFT_MAVEN_BASE,
    ModLoader, NEOFORGE_MAVEN_BASE, ORNITHE_MAVEN_BASE, ORNITHE_META_BASE, QUILT_META_BASE,
    cleanroom_pack_url, legacy_fml_libraries_base, legacy_fml_library_url, parse_cleanroom_release,
    parse_loader_meta, parse_meta_index, pick_meta_build, profile_url, resolve_cleanroom,
    resolve_loader_profile, resolve_ornithe, set_legacy_fml_libraries_base_override,
    set_meta_base_override,
};
