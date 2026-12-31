//! Composite launch component: a raw loader-meta profile becomes the main-class
//! override plus the loader libraries to download and append to the classpath
//! (fabric/quilt: mapping jar first, then common, then client libraries;
//! Forge/NeoForge Meta v1: the profile's own `libraries`).

use std::collections::{BTreeSet, HashSet};
use std::path::Path;

use serde::Deserialize;

use twilight_downloader::DownloadRequest;

use crate::error::LoaderError;
use crate::resolver::{MAVEN_CENTRAL_BASE, MINECRAFT_MAVEN_BASE, ModLoader};

/// One resolved loader library: artifact URL, storage path relative to the
/// shared library store and optional expected sha1.
#[derive(Debug, Clone, PartialEq, Eq)]
pub struct ResolvedLoaderLib {
    /// Original maven coordinate, e.g. `net.fabricmc:fabric-loader:0.16.9`.
    pub name: String,
    /// Absolute artifact URL the loader jar can be fetched from. Empty for
    /// `"MMC-hint": "local"` entries, which the component pack ships itself.
    pub url: String,
    /// Library-store path, e.g.
    /// `net/fabricmc/fabric-loader/0.16.9/fabric-loader-0.16.9.jar`.
    /// Local entries are flat: `lwjgl-999999.0-empty.jar`.
    pub storage: String,
    /// Expected sha1 (hex) when the metadata carries one.
    pub sha1: Option<String>,
    /// `true` for `MMC-hint: local` entries: never downloaded, resolved from
    /// the bundled `libraries/` directory the pack shipped.
    pub local: bool,
}

/// One full manifest-shaped library from a loader patch set: classpath and
/// natives entries alike, plus its Mojang `downloads` block so the vanilla
/// resolver can expand OS classifiers. Forge/NeoForge publish flat artifact
/// lists, but Prism/Freesm MMC component patches (Legacy Fabric, Cleanroom)
/// ship native libraries that must reach the natives extraction pass.
#[derive(Debug, Clone)]
pub struct LoaderLibrary {
    pub library: twilight_manifest::Library,
}

/// Composite launch data for one resolved loader profile: the main class takes
/// over from the vanilla manifest, and the loader libraries are downloaded into
/// the shared library store and prepended to the classpath.
#[derive(Debug, Clone)]
pub struct LoaderProfile {
    pub loader: ModLoader,
    pub loader_version: String,
    pub main_class: String,
    /// Extra JVM arguments (`+jvmArgs`); token-substituted by the caller.
    pub jvm_args: Vec<String>,
    /// Full game-argument template the profile overrides the manifest with
    /// (`minecraftArguments`). `None` keeps the vanilla manifest's arguments.
    pub minecraft_arguments: Option<String>,
    /// Launch-wrapper tweaker classes (`+tweakers`), emitted as
    /// `--tweakClass` pairs ahead of the profile's own arguments.
    pub tweakers: Vec<String>,
    /// Profile traits (`+traits`), merged into the manifest trait set.
    pub traits: BTreeSet<String>,
    /// Classpath entries.
    pub libraries: Vec<ResolvedLoaderLib>,
    /// Files staged into the library store but kept off the classpath
    /// (Forge/NeoForge `mavenFiles`: installers, universal jars, tooling).
    pub maven_files: Vec<ResolvedLoaderLib>,
    /// Java majors the loader patch itself declares. `None` defers to the
    /// vanilla manifest. Cleanroom declares 25 here, which is what lets a
    /// 1.12.2 instance launch on a modern JDK instead of Java 8.
    pub compatible_java_majors: Option<Vec<i32>>,
    /// Native libraries a component patch set contributes (Cleanroom's LWJGL 3,
    /// Legacy Fabric's patched LWJGL 2 / jinput). These must reach the natives
    /// extraction pass, so they travel as full manifest libraries.
    pub native_libraries: Vec<LoaderLibrary>,
    /// Coordinates the patch set *replaces*: when a patch ships an upgraded
    /// artifact for an implicit-maven coordinate, the vanilla manifest's
    /// original entry must drop out of the classpath and natives list.
    /// Prism matches by `group:artifact`, so the same shape is used here.
    pub replacements: Vec<String>,
    /// `true` when the patch set ships LWJGL 3 (`org.lwjgl:*`), which retires
    /// every legacy `org.lwjgl.lwjgl:*` entry the vanilla manifest carries.
    pub replaces_legacy_lwjgl: bool,
    /// Jars the component pack shipped under its own `libraries/` dir, as
    /// `(flat filename, bytes)`. The launch pipeline writes these into the
    /// instance's `libraries/` before spawning; nothing downloads them.
    pub bundled_libraries: Vec<(String, Vec<u8>)>,
}

impl LoaderProfile {
    /// Java majors this profile requires, loader first then manifest.
    pub fn required_java_majors<'a>(&'a self, manifest: &'a [i32]) -> &'a [i32] {
        match &self.compatible_java_majors {
            Some(majors) if !majors.is_empty() => majors,
            _ => manifest,
        }
    }

    /// `true` when `name` (`group:artifact:version[:classifier]`) is superseded
    /// by a patch-set library.
    ///
    /// Matching is by `group:artifact` like Prism's `Library::isActive`, with
    /// one deliberate extension: LWJGL 3 lives in the `org.lwjgl` group while
    /// LWJGL 2 lives in `org.lwjgl.lwjgl`, so a patch set that upgrades LWJGL
    /// (Cleanroom's `org.lwjgl` component) must also retire the *old* group's
    /// entries — otherwise 1.12.2 gets both stacks on one classpath and dies
    /// on Java 21+.
    pub fn is_replaced(&self, name: &str) -> bool {
        let key = coordinate_key(name);
        if self
            .replacements
            .iter()
            .any(|replacement| coordinate_key(replacement) == key)
        {
            return true;
        }
        if !self.replaces_legacy_lwjgl || !key.starts_with("org.lwjgl.lwjgl:") {
            return false;
        }
        // only retire the legacy group when the patch set does *not* ship that
        // exact coordinate itself (Legacy Fabric keeps patched LWJGL 2)
        !self
            .replacements
            .iter()
            .any(|replacement| replacement == name)
    }

    /// Loader jars as downloader requests rooted at the shared library store.
    /// `mavenFiles` stage alongside the classpath entries: the Forge wrapper
    /// locates them inside the libraries directory, not on the classpath.
    pub fn download_requests(&self, library_root: &Path) -> Vec<DownloadRequest> {
        let mut requests: Vec<DownloadRequest> = self
            .libraries
            .iter()
            .chain(self.maven_files.iter())
            // `MMC-hint: local` entries are shipped by the component pack; a
            // request for them would 404 against every maven
            .filter(|lib| !lib.local)
            .filter_map(|lib| {
                twilight_manifest::safe_join(library_root, &lib.storage).map(|dest| {
                    DownloadRequest {
                        url: lib.url.clone(),
                        dest,
                        sha1: lib.sha1.clone(),
                    }
                })
            })
            .collect();
        requests.extend(self.native_download_requests(library_root));
        requests
    }

    /// Downloads for the native libraries, resolved through the same manifest
    /// machinery the vanilla artifacts use (so `${arch}` classifiers expand).
    pub fn native_download_requests(&self, library_root: &Path) -> Vec<DownloadRequest> {
        let ctx = twilight_manifest::RuntimeContext::host();
        let mut requests = Vec::new();
        for entry in &self.native_libraries {
            if !entry.library.is_active(&ctx, &BTreeSet::new()) {
                continue;
            }
            for download in entry.library.resolve_downloads(&ctx) {
                let Some(dest) = twilight_manifest::safe_join(library_root, &download.storage)
                else {
                    continue;
                };
                requests.push(DownloadRequest {
                    url: download.url,
                    dest,
                    sha1: download.sha1,
                });
            }
        }
        requests
    }

    /// Every native jar path the extraction pass must unpack.
    pub fn native_jar_paths(&self, library_root: &Path) -> Vec<std::path::PathBuf> {
        let ctx = twilight_manifest::RuntimeContext::host();
        let mut paths = Vec::new();
        for entry in &self.native_libraries {
            if !entry.library.is_active(&ctx, &BTreeSet::new()) {
                continue;
            }
            for download in entry.library.resolve_downloads(&ctx) {
                if let Some(dest) = twilight_manifest::safe_join(library_root, &download.storage) {
                    paths.push(dest);
                }
            }
        }
        paths
    }
}

/// `group:artifact` of a maven coordinate, the key Prism compares on.
pub(crate) fn coordinate_key(name: &str) -> String {
    let mut parts = name.split(':');
    match (parts.next(), parts.next()) {
        (Some(group), Some(artifact)) => format!("{group}:{artifact}"),
        _ => name.to_owned(),
    }
}

/// `uid → version` map of an `mmc-pack.json` component list. The loader patch
/// files routinely omit their own `version`, so the pack document supplies it.
fn component_versions(
    mmc_pack: &[u8],
) -> Result<std::collections::HashMap<String, String>, LoaderError> {
    #[derive(Deserialize)]
    struct PackDoc {
        #[serde(default)]
        components: Vec<PackComponent>,
    }
    #[derive(Deserialize)]
    struct PackComponent {
        uid: String,
        #[serde(default)]
        version: Option<String>,
        #[serde(default)]
        cached_version: Option<String>,
    }
    let doc: PackDoc = serde_json::from_slice(mmc_pack)?;
    Ok(doc
        .components
        .into_iter()
        .filter_map(|component| {
            let version = component.version.or(component.cached_version)?;
            Some((component.uid, version))
        })
        .collect())
}

/// Merge a patch list into one Meta v1 component profile without building a
/// zip. Used by the OneClient 1.8.9 Fabric composition: the bundle ships the
/// patched library set, Prism meta supplies the Fabric Loader component.
pub(crate) fn merge_component_patches(
    loader: ModLoader,
    patches: Vec<(&str, serde_json::Value)>,
) -> Result<LoaderProfile, LoaderError> {
    let mut pack = ComponentPack::default();
    for (uid, raw) in patches {
        pack.patches.push(PackPatch {
            uid: uid.to_owned(),
            raw: serde_json::from_value(raw)?,
        });
    }
    pack.into_component_profile(loader)
}

/// Test-only: merge a patch list the way [`ComponentPack`] does, without
/// building a zip. Keeps the merge logic under test where a full archive would
/// only add fixture noise.
#[cfg(test)]
pub(crate) fn merge_patches_for_test(
    loader: ModLoader,
    patches: Vec<(&str, serde_json::Value)>,
    primary: Option<&str>,
) -> Result<LoaderProfile, LoaderError> {
    let mut pack = ComponentPack::default();
    for (uid, raw) in patches {
        pack.patches.push(PackPatch {
            uid: uid.to_owned(),
            raw: serde_json::from_value(raw)?,
        });
    }
    pack.merge(loader, primary)
}

/// Test-only: build a valid stored-entry ZIP so loopback tests can serve a real
/// MMC component pack without network access.
#[cfg(test)]
pub(crate) fn build_test_pack(entries: &[(&str, &[u8])]) -> Vec<u8> {
    fn crc32(data: &[u8]) -> u32 {
        let mut crc = 0xFFFF_FFFFu32;
        for &byte in data {
            crc ^= u32::from(byte);
            for _ in 0..8 {
                crc = if crc & 1 != 0 {
                    0xEDB8_8320 ^ (crc >> 1)
                } else {
                    crc >> 1
                };
            }
        }
        crc ^ 0xFFFF_FFFF
    }
    let mut out = Vec::new();
    let mut central = Vec::new();
    for (name, body) in entries {
        let local_offset = out.len() as u32;
        let crc = crc32(body);
        out.extend_from_slice(b"PK\x03\x04");
        out.extend_from_slice(&20u16.to_le_bytes());
        out.extend_from_slice(&0u16.to_le_bytes());
        out.extend_from_slice(&0u16.to_le_bytes()); // stored
        out.extend_from_slice(&0u16.to_le_bytes());
        out.extend_from_slice(&0u16.to_le_bytes());
        out.extend_from_slice(&crc.to_le_bytes());
        out.extend_from_slice(&(body.len() as u32).to_le_bytes());
        out.extend_from_slice(&(body.len() as u32).to_le_bytes());
        out.extend_from_slice(&(name.len() as u16).to_le_bytes());
        out.extend_from_slice(&0u16.to_le_bytes());
        out.extend_from_slice(name.as_bytes());
        out.extend_from_slice(body);

        central.extend_from_slice(b"PK\x01\x02");
        central.extend_from_slice(&20u16.to_le_bytes());
        central.extend_from_slice(&20u16.to_le_bytes());
        central.extend_from_slice(&0u16.to_le_bytes());
        central.extend_from_slice(&0u16.to_le_bytes());
        central.extend_from_slice(&0u16.to_le_bytes());
        central.extend_from_slice(&0u16.to_le_bytes());
        central.extend_from_slice(&crc.to_le_bytes());
        central.extend_from_slice(&(body.len() as u32).to_le_bytes());
        central.extend_from_slice(&(body.len() as u32).to_le_bytes());
        central.extend_from_slice(&(name.len() as u16).to_le_bytes());
        central.extend_from_slice(&0u16.to_le_bytes());
        central.extend_from_slice(&0u16.to_le_bytes());
        central.extend_from_slice(&0u16.to_le_bytes());
        central.extend_from_slice(&0u16.to_le_bytes());
        central.extend_from_slice(&0u32.to_le_bytes());
        central.extend_from_slice(&local_offset.to_le_bytes());
        central.extend_from_slice(name.as_bytes());
    }
    let central_offset = out.len() as u32;
    out.extend_from_slice(&central);
    out.extend_from_slice(b"PK\x05\x06");
    out.extend_from_slice(&0u16.to_le_bytes());
    out.extend_from_slice(&0u16.to_le_bytes());
    out.extend_from_slice(&(entries.len() as u16).to_le_bytes());
    out.extend_from_slice(&(entries.len() as u16).to_le_bytes());
    out.extend_from_slice(&(central.len() as u32).to_le_bytes());
    out.extend_from_slice(&central_offset.to_le_bytes());
    out.extend_from_slice(&0u16.to_le_bytes());
    out
}

// ---------------------------------------------------------------------------
// raw meta shapes
// ---------------------------------------------------------------------------

/// Unified raw profile shape; fabric v2, quilt v3 and the Prism/Freesm Meta v1
/// Forge/NeoForge profiles all fit it. Every field is optional so the same
/// model covers both sexes of profiles — and so MMC component patches can merge
/// field by field.
#[derive(Debug, Clone, Default, Deserialize)]
#[serde(rename_all = "camelCase")]
pub(crate) struct RawProfile {
    /// MMC patch: the component id the file declares (`org.lwjgl`). Two patch
    /// files may carry the same uid (Legacy Fabric ships `org.lwjgl.json` and
    /// `org.lwjgl.lwjgl.json` with identical content); the later one wins.
    #[serde(default)]
    uid: Option<String>,
    #[serde(default)]
    loader: Option<RawLoaderRecord>,
    #[serde(default)]
    intermediary: Option<RawMavenRef>,
    #[serde(default)]
    hashed: Option<RawMavenRef>,
    /// Ornithe-style mapping jar (`net.ornithemc:calamus:<game_version>`).
    #[serde(default)]
    calamus: Option<RawMavenRef>,
    /// Quilt-style loader coordinate (`org.quiltmc:quilt-loader:<version>`).
    #[serde(default)]
    maven: Option<String>,
    /// Minecraft-style profile id (Ornithe profile/json).
    #[serde(default)]
    #[allow(dead_code)]
    id: Option<String>,
    #[serde(default)]
    launcher_meta: Option<RawLauncherMeta>,
    /// Meta v1: the build string the profile was published under.
    #[serde(default)]
    version: Option<String>,
    /// Meta v1: main class to spawn (`...forgewrapper.installer.Main`).
    #[serde(default)]
    main_class: Option<String>,
    /// Meta v1: full game-argument template.
    #[serde(default)]
    minecraft_arguments: Option<String>,
    #[serde(default, rename = "+jvmArgs")]
    jvm_args: Vec<String>,
    #[serde(default, rename = "+tweakers")]
    tweakers: Vec<String>,
    #[serde(default, rename = "+traits")]
    traits: Vec<String>,
    /// Meta v1: classpath entries.
    #[serde(default)]
    libraries: Vec<RawMetaLib>,
    /// MMC patch: `+libraries` are *additions* to the parent's list.
    #[serde(default, rename = "+libraries")]
    add_libraries: Vec<RawMetaLib>,
    /// Meta v1: library-store files kept off the classpath.
    #[serde(default)]
    maven_files: Vec<RawMetaLib>,
    /// MMC patch field: the Java majors the component was built for.
    #[serde(default)]
    compatible_java_majors: Option<Vec<i32>>,
}

/// `loader: { version: "...", stable: true|false }` — fabric wording.
#[derive(Debug, Clone, Deserialize)]
struct RawLoaderRecord {
    version: String,
}

/// Mapping-jar reference (fabric `intermediary`, quilt `hashed`).
#[derive(Debug, Clone, Deserialize)]
struct RawMavenRef {
    /// `group:artifact:version[:classifier]` coordinate.
    #[serde(default)]
    maven: Option<String>,
    /// Verbatim jar URL or repository base accepting the storage path.
    #[serde(default)]
    url: Option<String>,
}

/// `launcherMeta.libraries.{common,client}` grouping of a profile.
#[derive(Debug, Clone, Default, Deserialize)]
struct RawLibGroups {
    #[serde(default)]
    common: Vec<RawLibEntry>,
    #[serde(default)]
    client: Vec<RawLibEntry>,
}

#[derive(Debug, Clone, Deserialize)]
struct RawLauncherMeta {
    #[serde(default)]
    libraries: RawLibGroups,
}

/// One `launchermeta` library entry.
#[derive(Debug, Clone, Deserialize)]
struct RawLibEntry {
    name: String,
    #[serde(default)]
    url: Option<String>,
    #[serde(default)]
    sha1: Option<String>,
}

/// One Meta v1 / MMC patch `libraries` entry (Mojang-shaped, plus the Prism
/// `url`/`extract`/`MMC-hint` extensions).
#[derive(Debug, Clone, Deserialize)]
struct RawMetaLib {
    name: String,
    /// Deprecated Prism/Mojang repository base for implicit-maven entries.
    #[serde(default)]
    url: Option<String>,
    /// Prism extension: complete URL taking precedence over the maven layout.
    #[serde(default)]
    absolute_url: Option<String>,
    #[serde(default)]
    downloads: Option<RawDownloads>,
    /// Native classifier table (`{"linux": "natives-linux"}`).
    #[serde(default)]
    natives: std::collections::HashMap<String, String>,
    #[serde(default, rename = "extract")]
    extract: Option<RawExtract>,
    #[serde(default)]
    rules: Vec<twilight_manifest::Rule>,
    /// Prism `MMC-hint`: `local` (shipped inside the component pack, never
    /// downloaded) or `always-stale` (always re-fetched).
    #[serde(default, rename = "MMC-hint")]
    mmc_hint: Option<String>,
}

impl RawMetaLib {
    /// A natives-only sibling has a `downloads` block with classifiers but no
    /// `artifact`. An entry with *no* `downloads` at all is an implicit-maven
    /// classpath jar (`net.legacyfabric:intermediary:1.8.9`), not a native.
    fn is_natives_only(&self) -> bool {
        self.downloads
            .as_ref()
            .is_some_and(|downloads| downloads.artifact.is_none())
    }

    /// `true` when this entry contributes native jars to extract.
    fn is_native(&self) -> bool {
        !self.natives.is_empty()
    }

    /// Converts to the manifest model so the shared resolver expands
    /// classifiers, rules and `${arch}` exactly like a Mojang entry.
    fn to_library(&self) -> Result<twilight_manifest::Library, LoaderError> {
        let spec = twilight_manifest::GradleSpecifier::parse(&self.name);
        let base = self.base();
        let downloads = match &self.downloads {
            Some(downloads) => {
                let mut classifiers = std::collections::HashMap::new();
                for (classifier, info) in &downloads.classifiers {
                    let storage = maven_storage_path_for(&self.name, Some(classifier))?;
                    classifiers.insert(
                        classifier.clone(),
                        twilight_manifest::DownloadInfo {
                            url: info
                                .url
                                .clone()
                                .filter(|url| !url.trim().is_empty())
                                .unwrap_or_else(|| format!("{base}/{storage}")),
                            sha1: info.sha1.clone().unwrap_or_default(),
                            size: info.size,
                            path: None,
                        },
                    );
                }
                let artifact = match &downloads.artifact {
                    Some(info) => {
                        let storage = info
                            .path
                            .clone()
                            .filter(|path| !path.trim().is_empty())
                            .unwrap_or_else(|| self.storage_guess());
                        Some(twilight_manifest::DownloadInfo {
                            url: info
                                .url
                                .clone()
                                .filter(|url| !url.trim().is_empty())
                                .unwrap_or_else(|| format!("{base}/{storage}")),
                            sha1: info.sha1.clone().unwrap_or_default(),
                            size: info.size,
                            path: None,
                        })
                    }
                    // natives-only siblings carry classifiers but no artifact;
                    // an empty slot keeps `resolve_downloads` on the classifier
                    // path instead of falling back to implicit maven.
                    None => Some(twilight_manifest::DownloadInfo {
                        url: String::new(),
                        sha1: String::new(),
                        size: 0,
                        path: None,
                    }),
                };
                Some(twilight_manifest::LibraryDownloads {
                    artifact,
                    classifiers,
                })
            }
            None => None,
        };
        Ok(twilight_manifest::Library {
            name: spec,
            url: self.url.clone(),
            absolute_url: self.absolute_url.clone(),
            filename: None,
            hint: self.mmc_hint.clone(),
            natives: self.natives.clone(),
            rules: self.rules.clone(),
            downloads,
            extract_excludes: self
                .extract
                .as_ref()
                .map(|extract| extract.exclude.clone())
                .unwrap_or_default(),
        })
    }

    /// Repository base for URL-less entries.
    fn base(&self) -> String {
        self.url
            .clone()
            .filter(|url| !url.trim().is_empty())
            .unwrap_or_else(|| MINECRAFT_MAVEN_BASE.to_owned())
    }

    /// The entry's own repository base when it has one, else the caller's
    /// loader maven (Forge/NeoForge publish their support jars there).
    fn base_or(&self, fallback: &str) -> String {
        self.url
            .clone()
            .filter(|url| !url.trim().is_empty())
            .unwrap_or_else(|| fallback.to_owned())
    }

    fn storage_guess(&self) -> String {
        maven_storage_path(&self.name).unwrap_or_default()
    }
}

#[derive(Debug, Clone, Default, Deserialize)]
struct RawExtract {
    #[serde(default)]
    exclude: Vec<String>,
}

#[derive(Debug, Clone, Default, Deserialize)]
struct RawDownloads {
    #[serde(default)]
    artifact: Option<RawArtifact>,
    #[serde(default)]
    classifiers: std::collections::HashMap<String, RawArtifact>,
}

#[derive(Debug, Clone, Deserialize)]
struct RawArtifact {
    #[serde(default)]
    url: Option<String>,
    /// Verbatim store path; authoritative when present because coordinates do
    /// not round-trip (versions may carry `+`, names an `@zip` extension).
    #[serde(default)]
    path: Option<String>,
    #[serde(default)]
    sha1: Option<String>,
    #[serde(default)]
    size: i64,
}

impl RawProfile {
    /// Builds the composite [`LoaderProfile`] from one raw profile object.
    pub(crate) fn into_profile(self, loader: ModLoader) -> Result<LoaderProfile, LoaderError> {
        match loader {
            ModLoader::Forge
            | ModLoader::NeoForge
            | ModLoader::Cleanroom
            | ModLoader::LegacyFabric
            | ModLoader::Ornithe
            | ModLoader::LiteLoader => self.into_meta_profile(loader),
            ModLoader::Fabric | ModLoader::Quilt => self.into_knot_profile(loader),
        }
    }

    /// Prism/Freesm Meta v1 (Forge, NeoForge) and CleanroomMC component
    /// patches: the profile owns its main class, classpath entries and
    /// library-store files. Nothing is synthesized — the published payload is
    /// already the complete launch data.
    fn into_meta_profile(self, loader: ModLoader) -> Result<LoaderProfile, LoaderError> {
        let loader_version = self
            .version
            .as_deref()
            .map(str::trim)
            .filter(|version| !version.is_empty())
            .map(str::to_owned)
            .or_else(|| version_from_coordinate(self.maven.as_deref()))
            .or_else(|| loader_version_from_libraries(&self.libraries, &self.add_libraries))
            .ok_or(LoaderError::MissingField { field: "version" })?;

        // Meta v1 profiles normally carry the wrapper class; Forge 1.12.2-era
        // payloads name the launchwrapper class and lean on `+tweakers`
        // instead, so fall back to the loader's own default.
        let main_class = self
            .main_class
            .as_deref()
            .map(str::trim)
            .filter(|class| !class.is_empty())
            .unwrap_or_else(|| loader.knot_main_class())
            .to_owned();

        // A patch may carry one entry per artifact *and* a natives-only sibling
        // (Mojang `classifiers`). Artifact-only entries go on the classpath;
        // natives entries travel as full manifest libraries so the extraction
        // pass can unpack them.
        let mut native_libraries = Vec::new();
        let mut replacements = Vec::new();
        let mut libraries = Vec::new();
        for entry in self.libraries.iter().chain(self.add_libraries.iter()) {
            if entry.is_native() {
                // a natives-bearing entry may still carry a classpath artifact
                // (Cleanroom's `lwjgl` does). Legacy Fabric's `lwjgl-platform`
                // ships natives only: no `downloads` block at all, so the
                // artifact must not land on the classpath — the classifier jar
                // URL comes from the manifest resolver's implicit-maven path.
                let has_artifact = entry
                    .downloads
                    .as_ref()
                    .is_some_and(|downloads| downloads.artifact.is_some());
                if has_artifact {
                    libraries.push(resolve_meta_lib(entry, loader.maven_base())?);
                }
                // the natives of this same entry still need extracting
                native_libraries.push(LoaderLibrary {
                    library: entry.to_library()?,
                });
                // Prism replaces by `group:artifact`, whatever the version
                replacements.push(entry.name.clone());
                continue;
            }
            if entry.is_natives_only() {
                // classifiers-only sibling with no native table either: this is
                // a mavenFile-style store entry, not a classpath jar
                native_libraries.push(LoaderLibrary {
                    library: entry.to_library()?,
                });
                continue;
            }
            if entry.mmc_hint.as_deref() == Some("local") {
                // shipped inside the component pack's `libraries/` dir: no URL,
                // no download, flat filename storage
                let library = entry.to_library()?;
                libraries.push(ResolvedLoaderLib {
                    storage: library.local_storage(&twilight_manifest::RuntimeContext::host()),
                    name: entry.name.clone(),
                    url: String::new(),
                    sha1: None,
                    local: true,
                });
                continue;
            }
            libraries.push(resolve_meta_lib(entry, loader.maven_base())?);
            // Prism replaces by `group:artifact` here too: Legacy Fabric's
            // patched `lwjgl:2.9.4+legacyfabric.17` must retire the vanilla
            // manifest's `lwjgl:2.9.4-nightly-20150209` or both land on the
            // classpath and LWJGL's classes disagree with themselves
            replacements.push(entry.name.clone());
        }
        let maven_files = self
            .maven_files
            .iter()
            .filter(|lib| !lib.is_natives_only())
            .map(|lib| resolve_meta_lib(lib, loader.maven_base()))
            .collect::<Result<Vec<_>, _>>()?;

        // an `org.lwjgl:*` patch is a whole-family upgrade: LWJGL 3 supersedes
        // 1.12.2's `org.lwjgl.lwjgl:*` (LWJGL 2) entries
        let replaces_legacy_lwjgl =
            self.libraries
                .iter()
                .chain(self.add_libraries.iter())
                .any(|entry| {
                    let mut segments = entry.name.split(':');
                    segments.next() == Some("org.lwjgl")
                        && segments.next().is_some()
                        && !entry.is_natives_only()
                });

        Ok(LoaderProfile {
            loader,
            loader_version,
            main_class,
            jvm_args: self.jvm_args,
            minecraft_arguments: self
                .minecraft_arguments
                .map(|args| args.trim().to_owned())
                .filter(|args| !args.is_empty()),
            tweakers: self.tweakers,
            traits: self.traits.into_iter().collect(),
            libraries,
            maven_files,
            compatible_java_majors: self.compatible_java_majors,
            native_libraries,
            replacements,
            replaces_legacy_lwjgl,
            bundled_libraries: Vec::new(),
        })
    }

    /// Fabric/Quilt: mapping jar, then common + client libraries, then the
    /// synthesized loader jar when the meta dropped it.
    fn into_knot_profile(self, loader: ModLoader) -> Result<LoaderProfile, LoaderError> {
        let maven_base = loader.maven_base();

        // fabric declares `loader.version`; quilt only mirrors the loader
        // coordinate in `maven` — accept both wordings.
        let loader_version = match self.loader {
            Some(record) => record.version,
            None => version_from_coordinate(self.maven.as_deref()).ok_or_else(|| {
                LoaderError::MissingField {
                    field: "loader version",
                }
            })?,
        };

        let mapping = match loader {
            ModLoader::Fabric => self.intermediary,
            ModLoader::Quilt => self.hashed,
            ModLoader::Ornithe => self.calamus,
            ModLoader::Forge
            | ModLoader::NeoForge
            | ModLoader::Cleanroom
            | ModLoader::LegacyFabric
            | ModLoader::LiteLoader => {
                unreachable!("meta v1 / patch-set profiles take the other branch")
            }
        }
        .ok_or_else(|| LoaderError::MissingField {
            field: loader.mapping_field(),
        })?;
        let mapping_coordinate =
            mapping
                .maven
                .as_deref()
                .ok_or_else(|| LoaderError::MissingField {
                    field: loader.mapping_field(),
                })?;

        let mut libraries = vec![resolve_ref(
            mapping_coordinate,
            mapping.url.as_deref(),
            None,
            maven_base,
        )?];

        // union of common then client libraries, deduped by coordinate
        let groups = self
            .launcher_meta
            .map(|meta| meta.libraries)
            .unwrap_or_default();
        let mut seen: HashSet<String> = libraries.iter().map(|lib| lib.name.clone()).collect();
        for entry in groups.common.iter().chain(groups.client.iter()) {
            if !seen.insert(entry.name.clone()) {
                continue;
            }
            libraries.push(resolve_ref(
                &entry.name,
                entry.url.as_deref(),
                entry.sha1.as_deref(),
                maven_base,
            )?);
        }

        // launcherMeta v2 dropped the loader artifact from its library lists
        // (`common` carries only support jars like asm/mixin): spawning the
        // Knot main class without it dies instantly with
        // `ClassNotFoundException: ...launch.knot.KnotClient`. Synthesize the
        // loader coordinate from the resolved version unless the meta already
        // lists it (older meta wordings did).
        let loader_coordinate = loader
            .loader_coordinate(&loader_version)
            .expect("fabric/quilt always carry a loader artifact coordinate");
        if !libraries.iter().any(|lib| lib.name == loader_coordinate) {
            // right behind the mapping jar keeps the loader-first classpath
            libraries.insert(1, resolve_ref(&loader_coordinate, None, None, maven_base)?);
        }

        Ok(LoaderProfile {
            loader,
            loader_version,
            main_class: loader.knot_main_class().to_owned(),
            jvm_args: Vec::new(),
            minecraft_arguments: None,
            tweakers: Vec::new(),
            traits: BTreeSet::new(),
            libraries,
            maven_files: Vec::new(),
            compatible_java_majors: None,
            native_libraries: Vec::new(),
            replacements: Vec::new(),
            replaces_legacy_lwjgl: false,
            bundled_libraries: Vec::new(),
        })
    }
}

/// Extracts the version segment of a `group:artifact:version[:...]` coordinate.
fn version_from_coordinate(coordinate: Option<&str>) -> Option<String> {
    coordinate?.split(':').nth(2).map(str::to_owned)
}

/// Pulls the loader build from a flat profile library list (Ornithe uses
/// `net.ornithemc:ornithe-loader:<version>`).
fn loader_version_from_libraries(
    libraries: &[RawMetaLib],
    add_libraries: &[RawMetaLib],
) -> Option<String> {
    libraries
        .iter()
        .chain(add_libraries.iter())
        .find_map(|lib| {
            let mut parts = lib.name.split(':');
            let group = parts.next()?;
            let artifact = parts.next()?;
            let version = parts.next()?;
            if group == "net.ornithemc" && artifact == "ornithe-loader" {
                Some(version.to_owned())
            } else {
                None
            }
        })
}

/// Resolves one Meta v1 `libraries`/`mavenFiles` entry. The metadata usually
/// names the storage path verbatim; when it does not (the Forge wrapper and
/// installer entries), expand the coordinate instead. URL-less entries fall
/// back to the loader's own maven repository.
fn resolve_meta_lib(
    entry: &RawMetaLib,
    fallback_base: &str,
) -> Result<ResolvedLoaderLib, LoaderError> {
    let artifact = entry.downloads.as_ref().and_then(|d| d.artifact.as_ref());
    let storage = match artifact.and_then(|artifact| artifact.path.as_deref()) {
        Some(path) if !path.trim().is_empty() => {
            let path = path.trim();
            // A verbatim metadata path is still untrusted: never honor one
            // that escapes the library store.
            if !twilight_manifest::safe_relative_path(path) {
                return Err(LoaderError::BadCoordinate {
                    name: entry.name.clone(),
                });
            }
            path.to_owned()
        }
        _ => maven_storage_path(&entry.name)?,
    };
    let url = match artifact.and_then(|artifact| artifact.url.as_deref()) {
        Some(url) if !url.trim().is_empty() => https_or_loopback(url.trim()),
        // a Prism/Mojang `url` on the entry itself is the repository base
        _ => repo_url(
            &live_loader_base(&entry.name, &entry.base_or(fallback_base)),
            &storage,
        ),
    };
    Ok(ResolvedLoaderLib {
        name: entry.name.clone(),
        url,
        storage,
        sha1: artifact
            .and_then(|artifact| artifact.sha1.as_deref())
            .map(str::to_owned),
        local: false,
    })
}

/// Resolves one coordinate reference into URL + storage path.
fn resolve_ref(
    name: &str,
    url: Option<&str>,
    sha1: Option<&str>,
    fallback_base: &str,
) -> Result<ResolvedLoaderLib, LoaderError> {
    let storage = maven_storage_path(name)?;
    let url = match url {
        // a URL ending in `.jar` is the artifact itself
        Some(bare) if bare.ends_with(".jar") => bare.to_owned(),
        // otherwise it is a repository base and the storage path appends
        Some(base) => repo_url(base, &storage),
        None => repo_url(fallback_base, &storage),
    };
    Ok(ResolvedLoaderLib {
        name: name.to_owned(),
        url,
        storage,
        sha1: sha1.map(str::to_owned),
        local: false,
    })
}

/// Joins a repository base (trailing slashes tolerated) with a maven storage
/// path.
fn repo_url(base: &str, storage: &str) -> String {
    format!("{}/{storage}", base.trim_end_matches('/'))
}

/// Live official Mumfrey snapshots repository for `com.mumfrey:liteloader`.
pub const LITELOADER_SNAPSHOTS_BASE: &str =
    "https://repo.mumfrey.com/content/repositories/snapshots/";

/// Live official Mumfrey public repository for `com.mumfrey:liteloader`.
pub const LITELOADER_PUBLIC_BASE: &str = "https://repo.mumfrey.com/content/repositories/public/";

/// Legacy official LiteLoader repository fallback.
pub const LITELOADER_LEGACY_BASE: &str = "https://dl.liteloader.com/versions/";

static LITELOADER_MIRROR_OVERRIDE: std::sync::RwLock<Option<String>> = std::sync::RwLock::new(None);

/// Sets a process-wide custom `com.mumfrey:liteloader` Maven mirror override;
/// `None`/blank restores the default official Mumfrey failover chain.
pub fn set_liteloader_mirror_override(base: Option<String>) {
    let cleaned = base
        .map(|b| b.trim().trim_end_matches('/').to_owned())
        .filter(|b| !b.is_empty())
        .map(|b| format!("{}/", https_or_loopback(&b)));
    *LITELOADER_MIRROR_OVERRIDE
        .write()
        .unwrap_or_else(std::sync::PoisonError::into_inner) = cleaned;
}

/// Priority-ordered Maven bases for `com.mumfrey:liteloader`:
/// 1. Optional custom `liteloader_mirror_url` override (when configured)
/// 2. Official Mumfrey snapshots repo
/// 3. Official Mumfrey public repo
/// 4. Legacy `dl.liteloader.com/versions/` fallback
pub fn liteloader_mirror_bases() -> Vec<String> {
    let mut bases = Vec::with_capacity(4);
    if let Some(override_base) = LITELOADER_MIRROR_OVERRIDE
        .read()
        .unwrap_or_else(std::sync::PoisonError::into_inner)
        .clone()
    {
        bases.push(override_base);
    }
    bases.push(LITELOADER_SNAPSHOTS_BASE.to_owned());
    bases.push(LITELOADER_PUBLIC_BASE.to_owned());
    bases.push(LITELOADER_LEGACY_BASE.to_owned());
    bases
}

fn liteloader_primary_base() -> String {
    liteloader_mirror_bases()
        .into_iter()
        .next()
        .unwrap_or_else(|| LITELOADER_SNAPSHOTS_BASE.to_owned())
}

/// Rewrites dead or unreliable LiteLoader repository bases to reachable
/// official sources: LiteLoader's own `com.mumfrey` artifacts use the custom
/// mirror override (if set) or Mumfrey's official snapshots repository,
/// `repo.liteloader.com`'s public Maven releases (asm-all) come from Maven
/// Central, and the profile's URL-less entries (LaunchWrapper) are Minecraft
/// libraries. Any other base is returned unchanged, so
/// Forge/NeoForge/Cleanroom resolution is unaffected.
fn live_loader_base(name: &str, base: &str) -> String {
    if base.contains("dl.liteloader.com") {
        return if name.starts_with("com.mumfrey:") {
            liteloader_primary_base()
        } else {
            MINECRAFT_MAVEN_BASE.to_owned()
        };
    }
    if base.contains("repo.liteloader.com") {
        return if name.starts_with("com.mumfrey:") {
            liteloader_primary_base()
        } else {
            MAVEN_CENTRAL_BASE.to_owned()
        };
    }
    https_or_loopback(base)
}

fn xml_tag_text<'a>(xml: &'a str, tag: &str) -> Option<&'a str> {
    let open = format!("<{tag}>");
    let close = format!("</{tag}>");
    let start = xml.find(&open)? + open.len();
    let end = xml[start..].find(&close)? + start;
    let value = xml[start..end].trim();
    (!value.is_empty()).then_some(value)
}

fn safe_maven_token(token: &str) -> bool {
    !token.is_empty()
        && !token.contains("..")
        && token
            .bytes()
            .all(|b| b.is_ascii_alphanumeric() || matches!(b, b'.' | b'-' | b'_'))
}

fn parse_snapshot_jar_filename(xml: &str, artifact_prefix: &str, version: &str) -> Option<String> {
    let base_version = version.strip_suffix("-SNAPSHOT")?;
    if let (Some(ts), Some(bn)) = (
        xml_tag_text(xml, "timestamp"),
        xml_tag_text(xml, "buildNumber"),
    ) && safe_maven_token(ts)
        && safe_maven_token(bn)
    {
        return Some(format!("{artifact_prefix}-{base_version}-{ts}-{bn}.jar"));
    }
    None
}

async fn head_ok(client: &reqwest::Client, url: &str) -> bool {
    if twilight_downloader::validate_download_url(url).is_err() {
        return false;
    }
    client
        .head(url)
        .send()
        .await
        .is_ok_and(|resp| resp.status().is_success())
}

/// Resolves timestamped Maven `-SNAPSHOT` artifact URLs for `com.mumfrey:liteloader`
/// across [`liteloader_mirror_bases`] using `maven-metadata.xml` (falling back
/// to direct `-SNAPSHOT.jar` when a custom mirror serves it directly).
///
/// Requests whose destination file already exists on disk or that do not
/// target `com/mumfrey/liteloader/...-SNAPSHOT.jar` are left untouched.
pub async fn resolve_liteloader_download_requests(
    client: &reqwest::Client,
    requests: &mut [DownloadRequest],
) {
    let bases = liteloader_mirror_bases();
    for request in requests {
        if request.dest.is_file() {
            continue;
        }
        let Some(marker_idx) = request.url.find("com/mumfrey/liteloader/") else {
            continue;
        };
        let storage = &request.url[marker_idx..];
        let Some((dir, filename)) = storage.rsplit_once('/') else {
            continue;
        };
        if !filename.ends_with("-SNAPSHOT.jar") {
            continue;
        }
        let Some(version) = dir.rsplit('/').next() else {
            continue;
        };
        let Some(artifact_prefix) = filename
            .strip_suffix(".jar")
            .and_then(|s| s.strip_suffix(&format!("-{version}")))
        else {
            continue;
        };

        for base in &bases {
            let dir_url = format!("{}{}", base, dir);
            let meta_url = format!("{dir_url}/maven-metadata.xml");
            if twilight_downloader::validate_download_url(&meta_url).is_ok()
                && let Ok(resp) = client.get(&meta_url).send().await
                && resp.status().is_success()
                && let Ok(xml) = resp.text().await
                && let Some(resolved_name) =
                    parse_snapshot_jar_filename(&xml, artifact_prefix, version)
            {
                let candidate = format!("{dir_url}/{resolved_name}");
                if head_ok(client, &candidate).await {
                    request.url = candidate;
                    break;
                }
            }
            let direct = format!("{dir_url}/{filename}");
            if head_ok(client, &direct).await {
                request.url = direct;
                break;
            }
        }
    }
}

/// The download policy is https-only (loopback http is allowed for hermetic
/// tests). Legacy meta v1 profiles still carry plain-http maven bases, so
/// upgrade them instead of failing the launch with an unsafe URL. The host
/// is taken from the parsed URL — never a string prefix, which would treat
/// `http://localhost.evil.com/` or `http://127.0.0.1.evil.com/` as loopback.
fn https_or_loopback(url: &str) -> String {
    if let Some(rest) = url.strip_prefix("http://") {
        let loopback = reqwest::Url::parse(url).is_ok_and(|parsed| {
            // `host_str` may keep IPv6 brackets (`[::1]`); strip before parse.
            let host = parsed.host_str().unwrap_or_default();
            let bare = host.trim_matches(['[', ']']);
            bare.eq_ignore_ascii_case("localhost")
                || bare
                    .parse::<std::net::IpAddr>()
                    .is_ok_and(|ip| ip.is_loopback())
        });
        if !loopback {
            return format!("https://{rest}");
        }
    }
    url.to_owned()
}

/// Expands `group:artifact:version[:classifier[:extension]]` into its maven
/// storage path `group/artifact/version/artifact-version[-classifier].<ext>`.
/// A `name@zip` IEEE suffix names the extension instead of defaulting to
/// `.jar` (NeoForge's `neoform@zip`).
pub(crate) fn maven_storage_path(coordinate: &str) -> Result<String, LoaderError> {
    let (coordinate, suffix) = match coordinate.rsplit_once('@') {
        Some((coordinate, extension)) if !extension.is_empty() && !extension.contains(':') => {
            (coordinate, Some(extension))
        }
        _ => (coordinate, None),
    };
    let segments: Vec<&str> = coordinate.split(':').collect();
    let segment_ok = |s: &str| {
        !s.is_empty()
            && s != "."
            && s != ".."
            && !s.contains(['/', '\\'])
            && !s.chars().any(|c| c.is_control())
    };
    if segments.len() < 3
        || segments.len() > 5
        || segments.iter().any(|s| !segment_ok(s))
        || segments[0]
            .split('.')
            .any(|dot| dot.is_empty() || dot == "..")
        || suffix.is_some_and(|ext| !segment_ok(ext))
    {
        return Err(LoaderError::BadCoordinate {
            name: coordinate.to_owned(),
        });
    }
    let head = format!(
        "{}/{}/{}/{}-{}",
        segments[0].replace('.', "/"),
        segments[1],
        segments[2],
        segments[1],
        segments[2],
    );
    let extension = suffix.unwrap_or("jar");
    let storage = match segments.len() {
        3 => format!("{head}.{extension}"),
        4 => format!("{head}-{}.{extension}", segments[3]),
        _ => format!("{head}-{}.{}", segments[3], segments[4]),
    };
    if !twilight_manifest::safe_relative_path(&storage) {
        return Err(LoaderError::BadCoordinate {
            name: coordinate.to_owned(),
        });
    }
    Ok(storage)
}

/// Storage path of one classifier artifact of `coordinate`, e.g.
/// `org/lwjgl/lwjgl/3.3.3/lwjgl-3.3.3-natives-windows.jar`.
fn maven_storage_path_for(
    coordinate: &str,
    classifier: Option<&str>,
) -> Result<String, LoaderError> {
    let base = maven_storage_path(coordinate)?;
    let Some(classifier) = classifier.filter(|c| !c.is_empty()) else {
        return Ok(base);
    };
    if classifier.contains(['/', '\\', ':']) || classifier == ".." || classifier == "." {
        return Err(LoaderError::BadCoordinate {
            name: coordinate.to_owned(),
        });
    }
    // `.../artifact-version.jar` → `.../artifact-version-<classifier>.jar`
    let (stem, extension) = match base.rsplit_once('.') {
        Some((stem, extension)) => (stem, extension),
        None => (base.as_str(), "jar"),
    };
    let storage = format!("{stem}-{classifier}.{extension}");
    if !twilight_manifest::safe_relative_path(&storage) {
        return Err(LoaderError::BadCoordinate {
            name: coordinate.to_owned(),
        });
    }
    Ok(storage)
}

// ---------------------------------------------------------------------------
// MMC component packs (`instance/zip`, `cleanroom-<version>.zip`)
// ---------------------------------------------------------------------------

/// One patch file inside an MMC component pack.
#[derive(Debug, Clone)]
pub struct PackPatch {
    /// Patch file stem, e.g. `patches/org.lwjgl.json` → `org.lwjgl`.
    pub uid: String,
    /// Parsed patch document.
    pub(crate) raw: RawProfile,
}

/// A parsed MultiMC/Prism component pack: `mmc-pack.json` plus every
/// `patches/*.json` it lists. This is the authoritative launch description for
/// loaders that publish one (Legacy Fabric, CleanroomMC) — the launcher-stock
/// list endpoints omit native patches entirely.
#[derive(Debug, Clone, Default)]
pub struct ComponentPack {
    pub patches: Vec<PackPatch>,
    /// Loader build the pack document declares. Legacy Fabric ships no
    /// `patches/*fabric-loader.json`, so this is the only place its version is.
    pub loader_version: Option<String>,
    /// Files the pack ships under `libraries/` — flat filename → bytes. Prism
    /// extracts these into the instance's own `libraries/` dir; the patches
    /// reference them with `"MMC-hint": "local"` and never download them.
    pub bundled_libraries: Vec<(String, Vec<u8>)>,
}

/// Shape identity of a patch library entry: two entries are the same *file*
/// only when every payload-bearing field matches. A name-only comparison is
/// wrong because Mojang-style patches legitimately split one coordinate into
/// an artifact entry plus a natives-only sibling (Cleanroom's
/// `org.lwjgl:lwjgl:3.4.3` does exactly that) — both must survive the merge.
fn library_shape_fingerprint(library: &RawMetaLib) -> String {
    let mut out = String::new();
    // role: natives carrier / classpath artifact / natives-only sibling
    out.push_str(if library.is_native() { "N" } else { "-" });
    out.push_str(if library.is_natives_only() { "o" } else { "a" });
    if library.mmc_hint.as_deref() == Some("local") {
        out.push_str("|local");
    }
    if let Some(url) = &library.absolute_url {
        out.push_str("|abs=");
        out.push_str(url);
    } else if let Some(url) = &library.url {
        out.push_str("|base=");
        out.push_str(url);
    }
    if let Some(downloads) = &library.downloads {
        if let Some(artifact) = &downloads.artifact {
            out.push_str("|jar=");
            out.push_str(artifact.url.as_deref().unwrap_or(""));
            out.push('|');
            out.push_str(artifact.sha1.as_deref().unwrap_or(""));
            out.push('|');
            out.push_str(artifact.path.as_deref().unwrap_or(""));
        }
        // classifiers are order-independent: sort by key
        let mut classifiers: Vec<(&String, &RawArtifact)> = downloads.classifiers.iter().collect();
        classifiers.sort_by(|a, b| a.0.cmp(b.0));
        for (classifier, info) in classifiers {
            out.push('|');
            out.push_str(classifier);
            out.push('=');
            out.push_str(info.url.as_deref().unwrap_or(""));
            out.push('|');
            out.push_str(info.sha1.as_deref().unwrap_or(""));
        }
    }
    out
}

impl ComponentPack {
    /// Reads `mmc-pack.json` + `patches/*.json` out of an archive.
    pub fn parse(archive: &[u8]) -> Result<Self, LoaderError> {
        let entries = twilight_modrinth::zip_entry_names(archive).map_err(LoaderError::Pack)?;
        let mut patches = Vec::new();
        let mut bundled_libraries = Vec::new();
        // `mmc-pack.json` names the components *and* their versions; a patch
        // file often omits `version`, so the pack document is the authority
        let pack_versions = match entries.iter().find(|name| name.as_str() == "mmc-pack.json") {
            Some(name) => {
                let bytes =
                    twilight_modrinth::zip_entry(archive, name).map_err(LoaderError::Pack)?;
                component_versions(&bytes)?
            }
            None => std::collections::HashMap::new(),
        };
        // the pack document also names the loader build; no patch file exists
        // for it in a Legacy Fabric instance zip
        let pack_loader_version = pack_versions
            .iter()
            .find(|(uid, _)| uid.ends_with("fabric-loader") || uid.ends_with("forge"))
            .map(|(_, version)| version.clone());
        for name in entries {
            // the pack's own `libraries/` tree: flat jars the patches mark local
            if let Some(file) = name.strip_prefix("libraries/")
                && !file.is_empty()
                && !file.ends_with('/')
            {
                let bytes =
                    twilight_modrinth::zip_entry(archive, &name).map_err(LoaderError::Pack)?;
                bundled_libraries.push((file.to_owned(), bytes));
                continue;
            }
            let Some(stem) = name
                .strip_prefix("patches/")
                .and_then(|rest| rest.strip_suffix(".json"))
                .map(str::to_owned)
            else {
                continue;
            };
            let bytes = twilight_modrinth::zip_entry(archive, &name).map_err(LoaderError::Pack)?;
            let mut raw: RawProfile = serde_json::from_slice(&bytes)?;
            if raw.version.is_none() {
                raw.version = pack_versions.get(&stem).cloned();
            }
            let patch = PackPatch { uid: stem, raw };
            // a component id may be declared by more than one file: the later
            // one replaces the earlier, exactly as a component list would
            let key = patch.raw.uid.clone().unwrap_or_else(|| patch.uid.clone());
            if let Some(existing) = patches
                .iter()
                .position(|p: &PackPatch| p.raw.uid.as_deref().unwrap_or(&p.uid) == key)
            {
                patches.remove(existing);
            }
            patches.push(patch);
        }
        Ok(Self {
            patches,
            loader_version: pack_loader_version,
            bundled_libraries,
        })
    }

    /// Merges every patch into one profile, in pack order.
    pub fn into_profile(self, loader: ModLoader) -> Result<LoaderProfile, LoaderError> {
        self.merge(loader, None)
    }

    /// Merges only the patch whose uid is `uid` (Cleanroom's loader lives in
    /// the `net.minecraftforge` component), plus every natives-bearing patch.
    pub fn into_named_profile(
        self,
        loader: ModLoader,
        uid: &str,
    ) -> Result<LoaderProfile, LoaderError> {
        self.merge(loader, Some(uid))
    }

    /// Merges every patch but builds the profile with the Meta v1 component
    /// rules even for Fabric/Quilt: the OneClient 1.8.9 pack is a full Prism
    /// component set (patched LWJGL, log4j, mappings) rather than Fabric's
    /// synthesized Knot profile.
    pub(crate) fn into_component_profile(
        self,
        loader: ModLoader,
    ) -> Result<LoaderProfile, LoaderError> {
        self.merge_inner(loader, None, true)
    }

    fn merge(self, loader: ModLoader, primary: Option<&str>) -> Result<LoaderProfile, LoaderError> {
        self.merge_inner(loader, primary, false)
    }

    fn merge_inner(
        self,
        loader: ModLoader,
        primary: Option<&str>,
        component: bool,
    ) -> Result<LoaderProfile, LoaderError> {
        let mut merged = RawProfile::default();
        let mut saw_primary = primary.is_none();
        // the pack document's loader build wins over any patch's `version`
        // (the LWJGL patch also carries one, and it is not the loader's)
        let mut loader_version = self.loader_version.clone();
        for patch in self.patches {
            let is_primary = primary.is_none_or(|uid| patch.uid == uid);
            saw_primary |= is_primary;
            let names_loader = patch.uid.ends_with("fabric-loader")
                || patch.uid.ends_with("forge")
                || patch.uid.ends_with("quilt-loader");
            // natives and replacement coordinates always merge: the LWJGL patch
            // is a separate component from the loader patch. A coordinate may
            // repeat across patches — and even within one patch, as an
            // artifact entry plus a natives-only sibling — so only an entry
            // with an *identical payload shape* is a duplicate; a name-only
            // check would drop the natives sibling of a split pair.
            for library in patch.raw.libraries {
                let fingerprint = library_shape_fingerprint(&library);
                if merged.libraries.iter().any(|existing| {
                    existing.name == library.name
                        && library_shape_fingerprint(existing) == fingerprint
                }) {
                    continue;
                }
                merged.libraries.push(library);
            }
            for library in patch.raw.add_libraries {
                let fingerprint = library_shape_fingerprint(&library);
                if merged.add_libraries.iter().any(|existing| {
                    existing.name == library.name
                        && library_shape_fingerprint(existing) == fingerprint
                }) {
                    continue;
                }
                merged.add_libraries.push(library);
            }
            if !is_primary {
                continue;
            }
            if names_loader {
                loader_version = loader_version.or(patch.raw.version.clone());
            }
            merged.version = merged.version.or(patch.raw.version);
            merged.main_class = merged.main_class.or(patch.raw.main_class);
            merged.minecraft_arguments =
                merged.minecraft_arguments.or(patch.raw.minecraft_arguments);
            merged.jvm_args.extend(patch.raw.jvm_args);
            merged.tweakers.extend(patch.raw.tweakers);
            merged.traits.extend(patch.raw.traits);
            if merged.compatible_java_majors.is_none() {
                merged.compatible_java_majors = patch.raw.compatible_java_majors;
            }
        }
        if !saw_primary {
            return Err(LoaderError::MissingField {
                field: "loader component patch",
            });
        }
        merged.version = loader_version.or(merged.version);
        let bundled = self.bundled_libraries;
        let mut profile = if component {
            merged.into_meta_profile(loader)?
        } else {
            merged.into_profile(loader)?
        };
        profile.bundled_libraries = bundled;
        Ok(profile)
    }
}

// ---------------------------------------------------------------------------
// Local component-stack overlays (Prism `patches/*.json` + pinned LWJGL +
// intermediary mapping overrides) applied on top of a resolved profile.
// ---------------------------------------------------------------------------

/// A pinned mapping component (e.g. `net.fabricmc.intermediary`,
/// `net.ornithemc.calamus-intermediary`, `org.quiltmc.hashed`).
#[derive(Debug, Clone, PartialEq, Eq)]
pub struct MappingPin {
    pub uid: String,
    pub version: String,
}

/// Applies local component-stack overrides in stack order:
/// `patches` (raw `patches/*.json`, applied after the upstream profile),
/// `lwjgl` (a Prism Meta v1 `org.lwjgl`/`org.lwjgl3` component document whose
/// libraries replace every vanilla `org.lwjgl*`/`org.lwjgl.lwjgl*` entry),
/// and `mapping` (an intermediary/calamus/hashed mapping version pin).
pub fn apply_component_overlays(
    profile: &mut LoaderProfile,
    patches: &[serde_json::Value],
    lwjgl: Option<&serde_json::Value>,
    mapping: Option<&MappingPin>,
) -> Result<(), LoaderError> {
    // collect patches + the LWJGL component as one ordered overlay set
    let mut values: Vec<serde_json::Value> = patches.to_vec();
    if let Some(lwjgl) = lwjgl {
        values.push(lwjgl.clone());
    }
    if !values.is_empty() {
        let overlay = build_overlay(profile.loader, &values, &profile.loader_version.clone())?;
        merge_overlay(profile, overlay);
    }
    if let Some(mapping) = mapping {
        override_mapping(profile, mapping);
    }
    Ok(())
}

/// Folds raw component patch documents into one RawProfile, converting through
/// the same `into_meta_profile` conversion the upstream profiles use.
fn build_overlay(
    loader: ModLoader,
    patches: &[serde_json::Value],
    fallback_version: &str,
) -> Result<LoaderProfile, LoaderError> {
    let host = twilight_manifest::RuntimeContext::host();
    let mut merged = RawProfile::default();
    let mut saw_main_class = false;
    let mut saw_minecraft_arguments = false;
    for patch in patches {
        let mut raw: RawProfile = serde_json::from_value(patch.clone())?;
        // OS-gated entries only apply on a matching platform
        raw.libraries
            .retain(|lib| lib.is_active(&host, &BTreeSet::new()));
        raw.add_libraries
            .retain(|lib| lib.is_active(&host, &BTreeSet::new()));
        // first mainClass / minecraftArguments in stack order wins (Prism)
        if raw.main_class.is_some() && !saw_main_class {
            merged.main_class = raw.main_class.take();
            saw_main_class = true;
        }
        if raw.minecraft_arguments.is_some() && !saw_minecraft_arguments {
            merged.minecraft_arguments = raw.minecraft_arguments.take();
            saw_minecraft_arguments = true;
        }
        // libraries always merge (dedup by identical shape happens downstream)
        merged.libraries.append(&mut raw.libraries);
        merged.add_libraries.append(&mut raw.add_libraries);
        merged.maven_files.append(&mut raw.maven_files);
        merged.jvm_args.append(&mut raw.jvm_args);
        merged.tweakers.append(&mut raw.tweakers);
        merged.traits.append(&mut raw.traits);
        merged.version = merged.version.or(raw.version);
        if merged.compatible_java_majors.is_none() {
            merged.compatible_java_majors = raw.compatible_java_majors;
        }
    }
    // dedup libraries with identical shape (Prism: same file listed twice)
    let mut deduped: Vec<RawMetaLib> = Vec::new();
    for lib in merged
        .libraries
        .drain(..)
        .chain(merged.add_libraries.drain(..))
    {
        let fp = library_shape_fingerprint(&lib);
        if !deduped
            .iter()
            .any(|e| e.name == lib.name && library_shape_fingerprint(e) == fp)
        {
            deduped.push(lib);
        }
    }
    merged.libraries = deduped;
    if merged.version.is_none() {
        merged.version = Some(fallback_version.to_owned());
    }
    let patch_had_main_class = merged.main_class.is_some();
    let mut profile = merged.into_meta_profile(loader)?;
    // into_meta_profile fills a knot default; only keep an explicit
    // mainClass a patch actually carried.
    if !patch_had_main_class {
        profile.main_class.clear();
    }
    Ok(profile)
}

/// Merges an overlay profile on top of `base`. Local patches are applied last,
/// so their main class / game-argument template win; libraries append and
/// replacement coordinates accumulate. `+jvmArgs`/`+tweakers` append.
fn merge_overlay(base: &mut LoaderProfile, overlay: LoaderProfile) {
    if !overlay.main_class.trim().is_empty() {
        base.main_class = overlay.main_class;
    }
    if overlay.minecraft_arguments.is_some() {
        base.minecraft_arguments = overlay.minecraft_arguments;
    }
    extend_unique(&mut base.jvm_args, overlay.jvm_args);
    extend_unique(&mut base.tweakers, overlay.tweakers);
    base.traits.extend(overlay.traits);
    extend_unique_storage(&mut base.libraries, overlay.libraries);
    extend_unique_storage(&mut base.maven_files, overlay.maven_files);
    base.native_libraries.extend(overlay.native_libraries);
    extend_unique(&mut base.replacements, overlay.replacements);
    base.replaces_legacy_lwjgl |= overlay.replaces_legacy_lwjgl;
    if overlay.compatible_java_majors.is_some() {
        base.compatible_java_majors = overlay.compatible_java_majors;
    }
}

fn extend_unique(into: &mut Vec<String>, extra: Vec<String>) {
    for item in extra {
        if !into.contains(&item) {
            into.push(item);
        }
    }
}

fn extend_unique_storage(into: &mut Vec<ResolvedLoaderLib>, extra: Vec<ResolvedLoaderLib>) {
    for lib in extra {
        if !into
            .iter()
            .any(|e| e.name == lib.name && e.storage == lib.storage)
        {
            into.push(lib);
        }
    }
}

/// Re-pins a mapping jar (`net.fabricmc:intermediary`, `org.quiltmc:hashed`,
/// `net.ornithemc:calamus*`, `net.legacyfabric:intermediary`) to `pin.version`.
/// A missing library is ignored (nothing to replace); URL and Maven storage
/// are rewritten against the existing repository base.
pub fn override_mapping(profile: &mut LoaderProfile, pin: &MappingPin) -> bool {
    let target = mapping_artifact_marker(&pin.uid);
    for lib in profile.libraries.iter_mut() {
        let coord = lib.name.as_str();
        let lower = coord.to_ascii_lowercase();
        if !is_mapping_coordinate(&lower, target) {
            continue;
        }
        return retarget_library(lib, &pin.version);
    }
    false
}

fn mapping_artifact_marker(uid: &str) -> &'static str {
    let uid = uid.to_ascii_lowercase();
    if uid.contains("quilt") || uid.contains("hashed") {
        "hashed"
    } else if uid.contains("ornith") || uid.contains("calamus") {
        "calamus"
    } else {
        "intermediary"
    }
}

fn is_mapping_coordinate(lower_name: &str, marker: &str) -> bool {
    // group:artifact:version...; match by artifact name
    let artifact = lower_name.split(':').nth(1).unwrap_or(lower_name);
    if marker == "hashed" {
        artifact.contains("hashed")
    } else if marker == "calamus" {
        artifact.contains("calamus")
    } else {
        artifact.contains("intermediary")
    }
}

fn retarget_library(lib: &mut ResolvedLoaderLib, version: &str) -> bool {
    let version = version.trim();
    if version.is_empty() {
        return false;
    }
    let (coord, ext) = match lib.name.rsplit_once('@') {
        Some((c, e)) => (c, format!("@{e}")),
        None => (lib.name.as_str(), String::new()),
    };
    let mut segments: Vec<&str> = coord.split(':').collect();
    if segments.len() < 3 {
        return false;
    }
    segments[2] = version;
    let new_name = format!("{}{}", segments.join(":"), ext);
    let old_storage = lib.storage.clone();
    let new_storage = match maven_storage_path(&new_name) {
        Ok(s) => s,
        Err(_) => return false,
    };
    // rewrite URL: replace the old maven-storage suffix with the new one
    if let Some(idx) = lib.url.find(&old_storage) {
        lib.url
            .replace_range(idx..idx + old_storage.len(), &new_storage);
    } else {
        // URL didn't carry the maven-storage suffix; storage is still updated.
    }
    lib.name = new_name;
    lib.storage = new_storage;
    true
}

/// A constructed profile for instances with no resolved loader (vanilla):
/// overlays may still replace vanilla libraries; `main_class` stays empty so
/// the manifest's own class wins, and nothing is synthesized.
pub fn synthetic_vanilla_profile(version: String) -> LoaderProfile {
    LoaderProfile {
        loader: ModLoader::Fabric,
        loader_version: version,
        main_class: String::new(),
        jvm_args: Vec::new(),
        minecraft_arguments: None,
        tweakers: Vec::new(),
        traits: BTreeSet::new(),
        libraries: Vec::new(),
        maven_files: Vec::new(),
        compatible_java_majors: None,
        native_libraries: Vec::new(),
        replacements: Vec::new(),
        replaces_legacy_lwjgl: false,
        bundled_libraries: Vec::new(),
    }
}

impl RawMetaLib {
    fn is_active(
        &self,
        ctx: &twilight_manifest::RuntimeContext,
        traits: &BTreeSet<String>,
    ) -> bool {
        match self.to_library() {
            Ok(lib) => lib.is_active(ctx, traits),
            Err(_) => true,
        }
    }
}

#[cfg(test)]
mod tests {
    use super::*;
    use crate::resolver::{
        CLEANROOM_JAVA_MAJORS, CLEANROOM_PROFILE_FIXTURE, FABRIC_PROFILE_FIXTURE,
        FORGE_LEGACY_PROFILE_FIXTURE, FORGE_MODERN_PROFILE_FIXTURE, FORGE_WRAPPER_MAIN,
        NEOFORGE_PROFILE_FIXTURE, QUILT_PROFILE_FIXTURE, parse_loader_meta,
    };
    use std::path::Path;

    #[test]
    fn https_or_loopback_upgrades_http_except_exact_loopback_hosts() {
        // Exact loopback hosts stay plain http (hermetic test servers).
        for url in [
            "http://localhost:8080/a.jar",
            "http://127.0.0.1:8080/a.jar",
            "http://127.0.0.10:8080/a.jar",
            "http://[::1]:8080/a.jar",
        ] {
            assert_eq!(https_or_loopback(url), url, "{url}");
        }
        // Prefix look-alikes are NOT loopback: they get upgraded to https.
        for url in [
            "http://localhost.evil.com/a.jar",
            "http://127.0.0.1.evil.com/a.jar",
            "http://localhostevil.com/a.jar",
            "http://cdn.example.com/a.jar",
            "http://[::ffff:127.0.0.1]/a.jar",
        ] {
            let upgraded = https_or_loopback(url);
            assert!(
                upgraded.starts_with("https://"),
                "{url} must be upgraded, got {upgraded}"
            );
        }
        // Already-https URLs pass through untouched.
        assert_eq!(
            https_or_loopback("https://cdn.example.com/a.jar"),
            "https://cdn.example.com/a.jar"
        );
    }

    fn fabric_profile() -> LoaderProfile {
        let raw: serde_json::Value = serde_json::from_str(FABRIC_PROFILE_FIXTURE).unwrap();
        parse_loader_meta(ModLoader::Fabric, &raw).unwrap()
    }

    fn quilt_profile() -> LoaderProfile {
        let raw: serde_json::Value = serde_json::from_str(QUILT_PROFILE_FIXTURE).unwrap();
        parse_loader_meta(ModLoader::Quilt, &raw).unwrap()
    }

    #[test]
    fn fabric_profile_parses_composite_launch_data() {
        let profile = fabric_profile();
        assert_eq!(profile.loader, ModLoader::Fabric);
        assert_eq!(profile.loader_version, "0.16.9");
        assert_eq!(
            profile.main_class,
            "net.fabricmc.loader.impl.launch.knot.KnotClient"
        );

        let libs = &profile.libraries;
        assert_eq!(libs.len(), 4, "intermediary + common(2) + client(1)");
        // the mapping jar is first and its `.jar`-suffixed URL is verbatim
        assert_eq!(libs[0].name, "net.fabricmc:intermediary:1.21.4");
        assert_eq!(
            libs[0].url,
            "https://maven.fabricmc.net/net/fabricmc/intermediary/1.21.4/intermediary-1.21.4.jar"
        );
        assert_eq!(
            libs[0].storage,
            "net/fabricmc/intermediary/1.21.4/intermediary-1.21.4.jar"
        );
        assert!(libs[0].sha1.is_none());
        // repository base gets the storage path appended
        assert_eq!(
            libs[1].url,
            "https://maven.fabricmc.net/net/fabricmc/fabric-loader/0.16.9/fabric-loader-0.16.9.jar"
        );
        assert_eq!(
            libs[1].storage,
            "net/fabricmc/fabric-loader/0.16.9/fabric-loader-0.16.9.jar"
        );
        // url-less entries fall back to the loader's own maven base
        assert_eq!(
            libs[2].url,
            "https://maven.fabricmc.net/org/ow2/asm/asm/9.6/asm-9.6.jar"
        );
        assert_eq!(
            libs[2].sha1.as_deref(),
            Some("3d2af0b73e0d4032ac0f726d1b1c9e5a0b8e2be1")
        );
        // entries with another repo base keep that base
        assert_eq!(
            libs[3].url,
            "https://repo.spongepowered.org/repository/maven-public/org/spongepowered/mixin/0.8.5/mixin-0.8.5.jar"
        );
    }

    #[test]
    fn quilt_profile_uses_maven_coordinate_fallback_and_hashed_mapping() {
        let profile = quilt_profile();
        // no `loader` object: the coordinate `org.quiltmc:quilt-loader:<v>`
        // carries the loader version
        assert_eq!(profile.loader_version, "0.26.4");
        assert_eq!(profile.loader, ModLoader::Quilt);
        assert_eq!(
            profile.main_class,
            "org.quiltmc.loader.impl.launch.knot.KnotClient"
        );

        let libs = &profile.libraries;
        assert_eq!(libs.len(), 3);
        // hashed mapping jar first, URL derived from the quilt maven base
        assert_eq!(libs[0].name, "org.quiltmc:hashed:1.21.4");
        assert_eq!(
            libs[0].url,
            "https://maven.quiltmc.org/repository/release/org/quiltmc/hashed/1.21.4/hashed-1.21.4.jar"
        );
        assert_eq!(
            libs[0].storage,
            "org/quiltmc/hashed/1.21.4/hashed-1.21.4.jar"
        );
        assert_eq!(
            libs[1].url,
            "https://maven.quiltmc.org/repository/release/org/quiltmc/quilt-loader/0.26.4/quilt-loader-0.26.4.jar"
        );
        // `url`-bearing entry from a foreign repo is honored
        assert_eq!(
            libs[2].url,
            "https://maven.fabricmc.net/org/ow2/asm/asm/9.6/asm-9.6.jar"
        );
    }

    #[test]
    fn meta_without_the_loader_jar_still_yields_the_loader_artifact() {
        // genuine fabric launcherMeta v2 shape (0.20.x era): `common` carries
        // only asm support jars — the fabric-loader artifact itself is absent
        let raw = serde_json::json!({
            "loader": { "version": "0.20.1", "stable": true },
            "intermediary": { "maven": "net.fabricmc:intermediary:26.4-snapshot-8" },
            "launcherMeta": { "libraries": {
                "common": [
                    { "name": "org.ow2.asm:asm:9.10.1", "url": "https://maven.fabricmc.net/" }
                ],
                "client": [],
                "server": []
            } }
        });
        let profile = parse_loader_meta(ModLoader::Fabric, &raw).unwrap();
        let libs = &profile.libraries;
        assert_eq!(
            libs.len(),
            3,
            "intermediary + synthesized loader jar + meta-carried asm"
        );
        assert_eq!(libs[0].name, "net.fabricmc:intermediary:26.4-snapshot-8");
        assert_eq!(libs[1].name, "net.fabricmc:fabric-loader:0.20.1");
        assert_eq!(
            libs[1].storage,
            "net/fabricmc/fabric-loader/0.20.1/fabric-loader-0.20.1.jar"
        );
        assert_eq!(
            libs[1].url,
            "https://maven.fabricmc.net/net/fabricmc/fabric-loader/0.20.1/fabric-loader-0.20.1.jar"
        );
        assert_eq!(
            libs[2].name, "org.ow2.asm:asm:9.10.1",
            "meta-carried libraries keep following the synthesized loader jar"
        );
    }

    #[test]
    fn a_meta_that_already_lists_the_loader_jar_is_not_duplicated() {
        // the fixture carries fabric-loader inside `common` (older meta
        // wordings did); the synthesis must not append it a second time
        let profile = fabric_profile();
        let count = profile
            .libraries
            .iter()
            .filter(|lib| lib.name == "net.fabricmc:fabric-loader:0.16.9")
            .count();
        assert_eq!(count, 1);
        assert_eq!(profile.libraries.len(), 4);
    }

    #[test]
    fn download_requests_target_the_library_store() {
        let profile = fabric_profile();
        let requests = profile.download_requests(Path::new("S/libraries"));
        assert_eq!(requests.len(), profile.libraries.len());
        assert_eq!(
            requests[0].dest,
            Path::new("S/libraries")
                .join("net/fabricmc/intermediary/1.21.4/intermediary-1.21.4.jar")
        );
        assert_eq!(requests[0].url, profile.libraries[0].url);
        assert_eq!(
            requests[2].sha1.as_deref(),
            Some("3d2af0b73e0d4032ac0f726d1b1c9e5a0b8e2be1")
        );
        assert_eq!(requests[3].dest, {
            Path::new("S/libraries").join("org/spongepowered/mixin/0.8.5/mixin-0.8.5.jar")
        });
    }

    #[test]
    fn pinned_lwjgl3_replaces_vanilla_lwjgl_in_classpath_and_natives() {
        let mut profile = synthetic_vanilla_profile("1.12.2".to_owned());
        // vanilla 1.12.2 LWJGL 2 coordinates
        let lwjgl2 = "org.lwjgl.lwjgl:lwjgl:2.9.4-nightly-20150209";
        assert!(!profile.is_replaced(lwjgl2));
        let lwjgl3 = serde_json::json!({
            "uid": "org.lwjgl3",
            "version": "3.3.3",
            "libraries": [
                { "name": "org.lwjgl:lwjgl:3.3.3", "downloads": { "artifact": { "url": "https://libraries.minecraft.net/org/lwjgl/lwjgl/3.3.3/lwjgl-3.3.3.jar" } } },
                { "name": "org.lwjgl:lwjgl-glfw:3.3.3", "downloads": { "artifact": { "url": "https://libraries.minecraft.net/org/lwjgl/lwjgl-glfw/3.3.3/lwjgl-glfw-3.3.3.jar" } } }
            ]
        });
        apply_component_overlays(&mut profile, &[], Some(&lwjgl3), None).unwrap();
        // vanilla LWJGL2 + the same org.lwjgl group are replaced
        assert!(profile.is_replaced(lwjgl2), "LWJGL2 retired");
        assert!(
            profile.is_replaced("org.lwjgl:lwjgl:3.3.3"),
            "same group replaced"
        );
        assert!(profile.is_replaced("org.lwjgl.lwjgl:lwjgl_util:2.9.4-nightly-20150209"));
        assert!(
            profile
                .libraries
                .iter()
                .any(|l| l.name == "org.lwjgl:lwjgl:3.3.3")
        );
        assert!(
            profile
                .libraries
                .iter()
                .any(|l| l.name == "org.lwjgl:lwjgl-glfw:3.3.3")
        );
        // unrelated vanilla entries are not replaced
        assert!(!profile.is_replaced("com.google.guava:guava:33.0.0"));
    }

    fn fabric_like_profile() -> LoaderProfile {
        let mut profile = synthetic_vanilla_profile("1.21.4".to_owned());
        profile.main_class = "net.fabricmc.loader.impl.launch.knot.KnotClient".to_owned();
        profile.libraries.push(ResolvedLoaderLib {
            name: "net.fabricmc:intermediary:1.21.4".to_owned(),
            url: "https://maven.fabricmc.net/net/fabricmc/intermediary/1.21.4/intermediary-1.21.4.jar".to_owned(),
            storage: "net/fabricmc/intermediary/1.21.4/intermediary-1.21.4.jar".to_owned(),
            sha1: None,
            local: false,
        });
        profile
    }

    #[test]
    fn pinned_intermediary_version_overrides_mapping_coordinate() {
        let mut profile = fabric_like_profile();
        apply_component_overlays(
            &mut profile,
            &[],
            None,
            Some(&MappingPin {
                uid: "net.fabricmc.intermediary".to_owned(),
                version: "1.21.3".to_owned(),
            }),
        )
        .unwrap();
        let lib = profile
            .libraries
            .iter()
            .find(|l| l.name.contains("intermediary"))
            .unwrap();
        assert_eq!(lib.name, "net.fabricmc:intermediary:1.21.3");
        assert_eq!(
            lib.storage,
            "net/fabricmc/intermediary/1.21.3/intermediary-1.21.3.jar"
        );
        assert!(
            lib.url
                .contains("/net/fabricmc/intermediary/1.21.3/intermediary-1.21.3.jar"),
            "{}",
            lib.url
        );
    }

    #[test]
    fn local_patches_apply_in_order_and_merge_fields() {
        let mut profile = fabric_like_profile();
        let patches = vec![
            serde_json::json!({ "uid": "a", "mainClass": "com.example.First", "+jvmArgs": ["-Da=1"], "+tweakers": ["com.example.T1"], "+libraries": [{ "name": "com.example:lib:1.0" }] }),
            serde_json::json!({ "uid": "b", "mainClass": "com.example.Second", "+jvmArgs": ["-Db=2"], "+tweakers": ["com.example.T2"], "+libraries": [{ "name": "com.example:lib2:1.0" }] }),
        ];
        apply_component_overlays(&mut profile, &patches, None, None).unwrap();
        // first mainClass in stack order wins
        assert_eq!(profile.main_class, "com.example.First");
        assert!(profile.jvm_args.contains(&"-Da=1".to_owned()));
        assert!(profile.jvm_args.contains(&"-Db=2".to_owned()));
        assert!(profile.tweakers.contains(&"com.example.T1".to_owned()));
        assert!(profile.tweakers.contains(&"com.example.T2".to_owned()));
        assert!(
            profile
                .libraries
                .iter()
                .any(|l| l.name == "com.example:lib:1.0")
        );
        assert!(
            profile
                .libraries
                .iter()
                .any(|l| l.name == "com.example:lib2:1.0")
        );
    }

    #[test]
    fn patch_without_main_class_does_not_clobber() {
        let mut profile = fabric_like_profile();
        apply_component_overlays(
            &mut profile,
            &[serde_json::json!({ "uid": "x", "+jvmArgs": ["-X"] })],
            None,
            None,
        )
        .unwrap();
        assert_eq!(
            profile.main_class,
            "net.fabricmc.loader.impl.launch.knot.KnotClient"
        );
    }

    #[test]
    fn coordinates_expand_to_maven_storage_paths() {
        assert_eq!(
            maven_storage_path("net.fabricmc:fabric-loader:0.16.9").unwrap(),
            "net/fabricmc/fabric-loader/0.16.9/fabric-loader-0.16.9.jar"
        );
        assert_eq!(
            maven_storage_path("org.lwjgl:lwjgl:3.3.3:natives-linux").unwrap(),
            "org/lwjgl/lwjgl/3.3.3/lwjgl-3.3.3-natives-linux.jar"
        );
        assert_eq!(
            maven_storage_path("g:a:1:cls:zip").unwrap(),
            "g/a/1/a-1-cls.zip"
        );
        // `@ext` names the extension (NeoForge's neoform@zip)
        assert_eq!(
            maven_storage_path("net.neoforged:neoform:1.21.4-20241203.161809@zip").unwrap(),
            "net/neoforged/neoform/1.21.4-20241203.161809/neoform-1.21.4-20241203.161809.zip"
        );
        assert_eq!(maven_storage_path("g:a:1@zip").unwrap(), "g/a/1/a-1.zip");
        assert!(matches!(
            maven_storage_path("net.fabricmc"),
            Err(LoaderError::BadCoordinate { .. })
        ));
        assert!(matches!(
            maven_storage_path("g:a:"),
            Err(LoaderError::BadCoordinate { .. })
        ));
    }

    #[test]
    fn legacy_forge_profile_carries_tweakers_and_the_launchwrapper_class() {
        let raw: serde_json::Value = serde_json::from_str(FORGE_LEGACY_PROFILE_FIXTURE).unwrap();
        let profile = parse_loader_meta(ModLoader::Forge, &raw).unwrap();
        assert_eq!(profile.loader_version, "14.23.5.2864");
        assert_eq!(profile.main_class, "net.minecraft.launchwrapper.Launch");
        assert_eq!(
            profile.tweakers,
            vec!["net.minecraftforge.fml.common.launcher.FMLTweaker".to_owned()]
        );
        assert_eq!(
            profile.jvm_args,
            vec!["-Dfml.ignoreInvalidMinecraftCertificates=true".to_owned()]
        );
        assert!(profile.traits.contains("legacyLaunch"));
        assert!(profile.minecraft_arguments.is_none(), "no arg template");
        assert!(profile.maven_files.is_empty());
        assert_eq!(profile.libraries.len(), 2);
        assert_eq!(
            profile.libraries[0].storage,
            "net/minecraftforge/forge/1.12.2-14.23.5.2864/forge-1.12.2-14.23.5.2864-universal.jar"
        );
        assert_eq!(
            profile.libraries[1].url,
            "https://libraries.minecraft.net/net/minecraft/launchwrapper/1.12/launchwrapper-1.12.jar"
        );
    }

    #[test]
    fn modern_forge_profile_spawns_the_wrapper_and_stages_the_installer() {
        let raw: serde_json::Value = serde_json::from_str(FORGE_MODERN_PROFILE_FIXTURE).unwrap();
        let profile = parse_loader_meta(ModLoader::Forge, &raw).unwrap();
        assert_eq!(profile.loader_version, "47.4.29");
        assert_eq!(profile.main_class, FORGE_WRAPPER_MAIN);
        assert_eq!(
            profile.minecraft_arguments.as_deref(),
            Some(
                "--username ${auth_player_name} --gameDir ${game_directory} \
                 --launchTarget forgeclient --fml.forgeVersion 47.4.29 --fml.mcVersion 1.20.1"
            )
        );
        assert!(profile.tweakers.is_empty(), "modern Forge has no tweakers");
        assert!(profile.jvm_args.is_empty());

        // the wrapper artifact has no `path`: the coordinate expands instead
        assert_eq!(
            profile.libraries[0].name,
            "io.github.zekerzhayard:ForgeWrapper:prism-2026-08-01"
        );
        assert_eq!(
            profile.libraries[0].storage,
            "io/github/zekerzhayard/ForgeWrapper/prism-2026-08-01/ForgeWrapper-prism-2026-08-01.jar"
        );
        // its URL is verbatim (Prism's own mirror), not the loader maven
        assert_eq!(
            profile.libraries[0].url,
            "https://files.prismlauncher.org/maven/io/github/zekerzhayard/ForgeWrapper/prism-2026-08-01/ForgeWrapper-prism-2026-08-01.jar"
        );
        assert_eq!(
            profile.libraries[0].sha1.as_deref(),
            Some("852b7e59748da1512d40e38407eadb1f0031a996")
        );
        assert_eq!(
            profile.libraries[1].storage,
            "cpw/mods/securejarhandler/2.1.10/securejarhandler-2.1.10.jar"
        );

        // the installer stays off the classpath but is still downloaded
        assert_eq!(profile.maven_files.len(), 1);
        assert_eq!(
            profile.maven_files[0].storage,
            "net/minecraftforge/forge/1.20.1-47.4.29/forge-1.20.1-47.4.29-installer.jar"
        );
    }

    #[test]
    fn neoforge_profile_handles_zip_extensions_and_plus_versions() {
        let raw: serde_json::Value = serde_json::from_str(NEOFORGE_PROFILE_FIXTURE).unwrap();
        let profile = parse_loader_meta(ModLoader::NeoForge, &raw).unwrap();
        assert_eq!(profile.loader, ModLoader::NeoForge);
        assert_eq!(profile.loader_version, "21.4.161");
        assert_eq!(profile.main_class, FORGE_WRAPPER_MAIN);
        assert!(
            profile
                .minecraft_arguments
                .as_deref()
                .is_some_and(|args| args.contains("--launchTarget neoforgeclient"))
        );
        assert_eq!(profile.libraries.len(), 1);
        assert_eq!(
            profile.libraries[0].url,
            "https://maven.neoforged.net/releases/net/neoforged/neoforge/21.4.161/neoforge-21.4.161-universal.jar"
        );

        // mavenFiles keep the verbatim `path` when present: `+` in the version
        // segment and the `@zip` extension do not round-trip coordinates
        let storages: Vec<&str> = profile
            .maven_files
            .iter()
            .map(|lib| lib.storage.as_str())
            .collect();
        assert_eq!(
            storages,
            vec![
                "net/neoforged/neoforge/21.4.161/neoforge-21.4.161-installer.jar",
                "net/neoforged/neoform/1.21.4-20241203.161809/neoform-1.21.4-20241203.161809.zip",
                "net/fabricmc/sponge-mixin/0.15.2+mixin.0.8.7/sponge-mixin-0.15.2+mixin.0.8.7.jar",
            ]
        );
    }

    #[test]
    fn real_cleanroom_pack_downloads_lwjgl3_natives() {
        // ground truth: the published 0.7.14-alpha pack zip, when available
        let Ok(path) = std::env::var("CLEANROOM_REAL_ZIP") else {
            return;
        };
        let bytes = std::fs::read(&path).unwrap();
        let pack = ComponentPack::parse(&bytes).unwrap();
        let profile = pack
            .into_named_profile(ModLoader::Cleanroom, "net.minecraftforge")
            .unwrap();
        let requests = profile.native_download_requests(Path::new("S/libraries"));
        assert!(
            requests.iter().any(|r| r
                .dest
                .to_string_lossy()
                .contains("lwjgl-3.4.3-natives-windows.jar")),
            "no lwjgl3 natives-windows downloads: {:?}",
            requests
        );
    }

    #[test]
    fn meta_profiles_download_libraries_and_maven_files_into_one_store() {
        let raw: serde_json::Value = serde_json::from_str(NEOFORGE_PROFILE_FIXTURE).unwrap();
        let profile = parse_loader_meta(ModLoader::NeoForge, &raw).unwrap();
        let requests = profile.download_requests(Path::new("S/libraries"));
        assert_eq!(
            requests.len(),
            profile.libraries.len() + profile.maven_files.len(),
            "classpath entries and library-store files are both fetched"
        );
        assert_eq!(
            requests.last().unwrap().dest,
            Path::new("S/libraries").join(
                "net/fabricmc/sponge-mixin/0.15.2+mixin.0.8.7/sponge-mixin-0.15.2+mixin.0.8.7.jar"
            )
        );
    }

    #[test]
    fn meta_profile_without_a_version_is_loud() {
        let raw = serde_json::json!({ "mainClass": FORGE_WRAPPER_MAIN, "libraries": [] });
        let err = parse_loader_meta(ModLoader::Forge, &raw).unwrap_err();
        assert!(
            matches!(err, LoaderError::MissingField { field: "version" }),
            "{err:?}"
        );
    }

    #[test]
    fn cleanroom_patch_parses_the_modern_java_bootstrap() {
        let raw: serde_json::Value = serde_json::from_str(CLEANROOM_PROFILE_FIXTURE).unwrap();
        let profile = parse_loader_meta(ModLoader::Cleanroom, &raw).unwrap();

        assert_eq!(profile.loader, ModLoader::Cleanroom);
        assert_eq!(profile.loader_version, "0.7.14-alpha");
        assert_eq!(
            profile.main_class, "top.outlands.foundation.boot.Foundation",
            "Cleanroom boots through its own Foundation class"
        );
        assert_eq!(
            profile.compatible_java_majors.as_deref(),
            Some(&[25][..]),
            "the published patch declares exactly Java 25"
        );
        assert_eq!(
            profile.required_java_majors(&[8]),
            &[25],
            "the patch's Java 25 requirement overrides 1.12.2's Java 8"
        );
        assert!(
            CLEANROOM_JAVA_MAJORS.iter().all(|major| *major >= 21),
            "the loader's fallback majors accept modern runtimes only"
        );
        assert!(CLEANROOM_JAVA_MAJORS.contains(&21), "Java 21 also works");
        assert_eq!(
            profile.tweakers,
            vec!["net.minecraftforge.fml.common.launcher.FMLTweaker".to_owned()],
            "Cleanroom still boots Forge's launchwrapper tweaker"
        );
        assert!(profile.traits.contains("FirstThreadOnMacOS"));

        // the natives-only sibling entry is dropped from the classpath
        assert_eq!(
            profile.libraries.len(),
            3,
            "classifier-only entries never reach the classpath: {:?}",
            profile
                .libraries
                .iter()
                .map(|lib| lib.name.as_str())
                .collect::<Vec<_>>()
        );
        assert_eq!(
            profile.libraries[0].url,
            "https://maven.cleanroommc.com/com/cleanroommc/cleanroom/0.7.14-alpha/cleanroom-0.7.14-alpha-universal.jar"
        );
    }

    #[test]
    fn non_cleanroom_profiles_defer_to_the_manifest_java() {
        let profile = fabric_profile();
        assert_eq!(profile.compatible_java_majors, None);
        assert_eq!(
            profile.required_java_majors(&[21]),
            &[21],
            "loaders without a java declaration keep the manifest majors"
        );
    }

    #[test]
    fn missing_required_profile_fields_are_loud() {
        // quilt profile without the hashed mapping jar
        let raw = serde_json::json!({
            "maven": "org.quiltmc:quilt-loader:0.26.4",
            "launcherMeta": { "libraries": { "common": [], "client": [], "server": [] } }
        });
        let err = parse_loader_meta(ModLoader::Quilt, &raw).unwrap_err();
        assert!(
            matches!(err, LoaderError::MissingField { field: "hashed" }),
            "{err:?}"
        );

        // neither loader record nor coordinate: no loader version anywhere
        let raw = serde_json::json!({
            "intermediary": { "maven": "net.fabricmc:intermediary:1.21.4" }
        });
        let err = parse_loader_meta(ModLoader::Fabric, &raw).unwrap_err();
        assert!(
            matches!(
                err,
                LoaderError::MissingField {
                    field: "loader version"
                }
            ),
            "{err:?}"
        );
    }
}
