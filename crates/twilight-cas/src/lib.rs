//! uv-style global content-addressable store (CAS) engine.
//!
//! Blobs live under `<cas_root>/<algorithm>/<xx>/<full_hash>` — `sha1` by
//! default, `sha256` on request, and optionally `blake3` — and are linked into
//! target directories through a strategy cascade: content-addressable reflink
//! (CoW) → hardlink → NTFS junction (Windows) → symlink → plain copy, so
//! deduplication never breaks downstream consumers (e.g. game launches).
//! Fully generic: no game, launcher or Minecraft terms anywhere in the public
//! API.
//!
//! Files that are *already* hardlinked to a CAS blob are recognised through
//! their platform file identity (`dev`/`ino` on Unix, volume serial + file
//! index on Windows) and skipped without a single disk read.

use std::collections::{BTreeMap, HashMap, HashSet};
use std::io::{BufReader, Read};
use std::path::{Component, Path, PathBuf};
use std::sync::Arc;
use std::sync::atomic::{AtomicU64, Ordering};

use sha1::{Digest, Sha1};
use sha2::Sha256;
use thiserror::Error;
use tokio::sync::Semaphore;
use tokio::task::JoinSet;

/// Read size for the streaming hashers (64 KiB, matching the ingest buffer).
const HASH_BUFFER_BYTES: usize = 64 * 1024;

#[derive(Debug, Error)]
pub enum CasError {
    /// Underlying filesystem error.
    #[error("io error: {0}")]
    Io(#[from] std::io::Error),
    /// Destination path already exists (including dangling symlinks/junctions).
    #[error("destination already exists: {}", .0.display())]
    DestinationExists(PathBuf),
    /// Garbage collection refused: the referenced scan looks incomplete
    /// (a configured directory is missing/unmounted, or nothing referenced
    /// any blob while blobs exist), so deleting would wipe the store.
    #[error("refusing garbage collection: {0}")]
    UnsafeGc(String),
}

/// Cross-process advisory lock file kept at the CAS root.
const CAS_LOCK_FILE: &str = ".cas.lock";

#[cfg(unix)]
mod os_lock {
    use std::ffi::c_int;
    use std::fs::File;
    use std::os::unix::io::AsRawFd;

    unsafe extern "C" {
        fn flock(fd: c_int, operation: c_int) -> c_int;
    }

    const LOCK_EX: c_int = 2;
    const LOCK_UN: c_int = 8;

    pub(super) fn lock_exclusive(file: &File) -> std::io::Result<()> {
        loop {
            // SAFETY: `file` owns a valid file descriptor for this call.
            let rc = unsafe { flock(file.as_raw_fd(), LOCK_EX) };
            if rc == 0 {
                return Ok(());
            }
            let error = std::io::Error::last_os_error();
            if error.kind() == std::io::ErrorKind::Interrupted {
                continue;
            }
            return Err(error);
        }
    }

    pub(super) fn unlock(file: &File) {
        // SAFETY: `file` remains open for the duration of this call.
        let _ = unsafe { flock(file.as_raw_fd(), LOCK_UN) };
    }
}

#[cfg(windows)]
mod os_lock {
    use std::ffi::c_void;
    use std::fs::File;
    use std::os::windows::io::AsRawHandle;

    #[repr(C)]
    struct Overlapped {
        internal: usize,
        internal_high: usize,
        offset: u32,
        offset_high: u32,
        event: *mut c_void,
    }

    unsafe extern "system" {
        fn LockFileEx(
            file: *mut c_void,
            flags: u32,
            reserved: u32,
            bytes_low: u32,
            bytes_high: u32,
            overlapped: *mut Overlapped,
        ) -> i32;
        fn UnlockFileEx(
            file: *mut c_void,
            reserved: u32,
            bytes_low: u32,
            bytes_high: u32,
            overlapped: *mut Overlapped,
        ) -> i32;
    }

    const LOCKFILE_EXCLUSIVE_LOCK: u32 = 0x0000_0002;

    fn zeroed_overlapped() -> Overlapped {
        Overlapped {
            internal: 0,
            internal_high: 0,
            offset: 0,
            offset_high: 0,
            event: std::ptr::null_mut(),
        }
    }

    pub(super) fn lock_exclusive(file: &File) -> std::io::Result<()> {
        let mut state = zeroed_overlapped();
        // SAFETY: `file` owns a live handle and `state` is valid storage for
        // the documented synchronous LockFileEx call.
        let ok = unsafe {
            LockFileEx(
                file.as_raw_handle(),
                LOCKFILE_EXCLUSIVE_LOCK,
                0,
                1,
                0,
                &mut state,
            )
        };
        if ok != 0 {
            Ok(())
        } else {
            Err(std::io::Error::last_os_error())
        }
    }

    pub(super) fn unlock(file: &File) {
        let mut state = zeroed_overlapped();
        // SAFETY: `file` is still open and `state` addresses the same byte
        // range acquired by `lock_exclusive`.
        let _ = unsafe { UnlockFileEx(file.as_raw_handle(), 0, 1, 0, &mut state) };
    }
}

#[cfg(not(any(unix, windows)))]
mod os_lock {
    use std::fs::File;

    pub(super) fn lock_exclusive(_file: &File) -> std::io::Result<()> {
        Ok(())
    }

    pub(super) fn unlock(_file: &File) {}
}

/// Guard for the cross-process `<cas_root>/.cas.lock` advisory lock. The OS
/// releases the lock automatically if the process exits, so a crashed holder
/// never leaves a stale lock behind.
struct CasLock {
    file: std::fs::File,
}

impl Drop for CasLock {
    fn drop(&mut self) {
        os_lock::unlock(&self.file);
    }
}

fn acquire_cas_lock_blocking(cas_root: &Path) -> std::io::Result<CasLock> {
    std::fs::create_dir_all(cas_root)?;
    let lock_path = cas_root.join(CAS_LOCK_FILE);
    let file = std::fs::OpenOptions::new()
        .read(true)
        .write(true)
        .create(true)
        .truncate(false)
        .open(&lock_path)?;
    os_lock::lock_exclusive(&file)?;
    Ok(CasLock { file })
}

async fn acquire_cas_lock(cas_root: &Path) -> Result<CasLock, CasError> {
    let cas_root = cas_root.to_path_buf();
    tokio::task::spawn_blocking(move || acquire_cas_lock_blocking(&cas_root))
        .await
        .map_err(|e| CasError::Io(std::io::Error::other(e)))?
        .map_err(CasError::Io)
}

/// Tuning knobs for [`deduplicate_dirs_with_options`].
#[derive(Debug, Clone, Copy, PartialEq, Eq, Default)]
pub struct DedupeOptions {
    /// Hash algorithm used to address blobs (`Sha1` by default).
    pub algorithm: HashAlgorithm,
    /// Optional cap on concurrent blocking I/O & hashing tasks. When `None`
    /// or `Some(0)`, defaults to `std::thread::available_parallelism()`.
    pub max_concurrency: Option<usize>,
}

/// Digest used to address blobs. `Sha1` is the default and keeps existing
/// `<cas_root>/sha1/...` stores compatible; `Sha256` is offered for
/// general-purpose adopters that prefer a modern digest. Enable the `blake3`
/// feature to add [`HashAlgorithm::Blake3`]. `#[non_exhaustive]`: new
/// algorithms may be added in future minor releases without breaking
/// downstream matches.
#[derive(Debug, Clone, Copy, PartialEq, Eq, Hash, Default, serde::Serialize)]
#[serde(rename_all = "lowercase")]
#[non_exhaustive]
pub enum HashAlgorithm {
    #[default]
    Sha1,
    Sha256,
    #[cfg(feature = "blake3")]
    Blake3,
}

impl HashAlgorithm {
    /// Every supported algorithm, in store-directory order.
    #[cfg(not(feature = "blake3"))]
    pub const ALL: [HashAlgorithm; 2] = [HashAlgorithm::Sha1, HashAlgorithm::Sha256];
    /// Every supported algorithm, in store-directory order.
    #[cfg(feature = "blake3")]
    pub const ALL: [HashAlgorithm; 3] = [
        HashAlgorithm::Sha1,
        HashAlgorithm::Sha256,
        HashAlgorithm::Blake3,
    ];

    /// Directory name of this algorithm's store below `<cas_root>`.
    pub const fn dir_name(self) -> &'static str {
        match self {
            HashAlgorithm::Sha1 => "sha1",
            HashAlgorithm::Sha256 => "sha256",
            #[cfg(feature = "blake3")]
            HashAlgorithm::Blake3 => "blake3",
        }
    }

    /// Length of this algorithm's lowercase hexadecimal digest.
    pub const fn hex_len(self) -> usize {
        match self {
            HashAlgorithm::Sha1 => 40,
            HashAlgorithm::Sha256 => 64,
            #[cfg(feature = "blake3")]
            HashAlgorithm::Blake3 => 64,
        }
    }

    /// Inverse of [`HashAlgorithm::dir_name`].
    pub fn from_dir_name(name: &str) -> Option<Self> {
        HashAlgorithm::ALL
            .into_iter()
            .find(|algorithm| algorithm.dir_name() == name)
    }
}

/// Result of [`ingest_file`]: the blob hash and whether the blob already
/// existed in the CAS.
#[derive(Debug, Clone, PartialEq, Eq)]
pub struct IngestResult {
    pub hash: String,
    pub already_existed: bool,
}

/// Which strategy materialized one link (reported to callers and logs).
#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub enum LinkKind {
    /// Copy-on-write clone (APFS clonefile, Linux FICLONE, ReFS block clone).
    Reflink,
    Hardlink,
    Junction,
    Symlink,
    Copy,
}

/// Breakdown of the strategies the CAS actually used. Kept beside the CAS so
/// Settings → Folders can show the real mix (reflinks vs hardlinks vs
/// junctions vs symlinks vs copies) instead of a single "linked files" number.
#[derive(Debug, Clone, Copy, Default, PartialEq, Eq, serde::Serialize)]
pub struct LinkKindCounts {
    pub hardlink: usize,
    pub junction: usize,
    pub symlink: usize,
    pub copy: usize,
    /// Copy-on-write clones; separate from `hardlink` because a reflink has
    /// its own inode and survives edits made to the source.
    pub reflinks: u64,
}

impl LinkKindCounts {
    pub fn record(&mut self, kind: LinkKind) {
        match kind {
            LinkKind::Reflink => self.reflinks += 1,
            LinkKind::Hardlink => self.hardlink += 1,
            LinkKind::Junction => self.junction += 1,
            LinkKind::Symlink => self.symlink += 1,
            LinkKind::Copy => self.copy += 1,
        }
    }

    pub fn total(&self) -> usize {
        self.hardlink + self.junction + self.symlink + self.copy + self.reflinks as usize
    }
}

/// Outcome of [`deduplicate_dirs`]: scanned files, replaced files and
/// approximate bytes the duplicates consumed before linking.
#[derive(Debug, Clone, Default, PartialEq, Eq, serde::Serialize)]
pub struct DedupeReport {
    pub scanned_files: usize,
    pub deduplicated_files: usize,
    pub linked_count: usize,
    pub bytes_reclaimed: u64,
    /// Real strategy breakdown for this run; copies are not counted as savings.
    pub links_by_kind: LinkKindCounts,
    /// Files that already resolved to a CAS blob through their platform file
    /// identity and were therefore never read or hashed.
    pub already_linked_files: usize,
    /// Links that succeeded via symlink after reflink/hardlink failed with
    /// `EXDEV` (cross-filesystem: CAS blob and destination on different
    /// mounts, e.g. an ext4 home CAS store and an NTFS drive on Linux).
    #[serde(default)]
    pub cross_filesystem_links: usize,
    /// Human-readable reasons a link fell back to a plain copy (capped):
    /// symlink rejections such as `EPERM`/`ENOTSUP` from an `ntfs3` mount,
    /// with the destination path and raw OS error. Empty on a clean run.
    #[serde(default)]
    pub fallback_errors: Vec<String>,
}

/// Outcome of [`cas_garbage_collect_dirs`].
#[derive(Debug, Clone, Copy, Default, PartialEq, Eq, serde::Serialize)]
pub struct GcReport {
    pub reclaimed_bytes: u64,
    pub removed_blobs: usize,
}

/// Live CAS stats: number of stored blobs and their total size in bytes.
#[derive(Debug, Clone, Copy, Default, PartialEq, Eq)]
pub struct CasStats {
    pub blob_count: usize,
    pub total_size_bytes: u64,
}

/// Path of a `Sha1` blob: `<cas_root>/sha1/<xx>/<rest>`.
pub fn blob_path(cas_root: &Path, hash: &str) -> PathBuf {
    blob_path_with(cas_root, HashAlgorithm::Sha1, hash)
}

/// Path of a blob for an explicit [`HashAlgorithm`]:
/// `<cas_root>/<algorithm>/<xx>/<rest>`.
pub fn blob_path_with(cas_root: &Path, algorithm: HashAlgorithm, hash: &str) -> PathBuf {
    let (prefix, rest) = hash.split_at(hash.len().min(2));
    cas_root.join(algorithm.dir_name()).join(prefix).join(rest)
}

/// Scans every algorithm store below `cas_root` and returns the blob count +
/// total size.
pub fn cas_stats(cas_root: &Path) -> Result<CasStats, std::io::Error> {
    let mut stats = CasStats::default();
    for algorithm in HashAlgorithm::ALL {
        let mut stack = vec![cas_root.join(algorithm.dir_name())];
        while let Some(dir) = stack.pop() {
            let entries = match std::fs::read_dir(&dir) {
                Ok(e) => e,
                Err(e) if e.kind() == std::io::ErrorKind::NotFound => continue,
                Err(e) => return Err(e),
            };
            for entry in entries {
                let entry = entry?;
                let path = entry.path();
                if path.is_dir() {
                    stack.push(path);
                } else {
                    let meta = entry.metadata()?;
                    if meta.is_file() {
                        stats.blob_count += 1;
                        stats.total_size_bytes += meta.len();
                    }
                }
            }
        }
    }
    Ok(stats)
}

// ---------------------------------------------------------------------------
// Hashing
// ---------------------------------------------------------------------------

/// Hasher that can hold any supported digest, so the ingest and scan paths
/// stay algorithm-agnostic.
enum Hasher {
    Sha1(Sha1),
    Sha256(Sha256),
    #[cfg(feature = "blake3")]
    Blake3(Box<blake3::Hasher>),
}

impl Hasher {
    fn new(algorithm: HashAlgorithm) -> Self {
        match algorithm {
            HashAlgorithm::Sha1 => Hasher::Sha1(Sha1::new()),
            HashAlgorithm::Sha256 => Hasher::Sha256(Sha256::new()),
            #[cfg(feature = "blake3")]
            HashAlgorithm::Blake3 => Hasher::Blake3(Box::new(blake3::Hasher::new())),
        }
    }

    fn update(&mut self, bytes: &[u8]) {
        match self {
            Hasher::Sha1(hasher) => hasher.update(bytes),
            Hasher::Sha256(hasher) => hasher.update(bytes),
            #[cfg(feature = "blake3")]
            Hasher::Blake3(hasher) => {
                hasher.update(bytes);
            }
        }
    }

    fn finish_hex(self) -> String {
        match self {
            Hasher::Sha1(hasher) => to_hex(&hasher.finalize()),
            Hasher::Sha256(hasher) => to_hex(&hasher.finalize()),
            #[cfg(feature = "blake3")]
            Hasher::Blake3(hasher) => hasher.finalize().to_hex().to_string(),
        }
    }
}

fn to_hex(bytes: &[u8]) -> String {
    use std::fmt::Write as _;

    let mut out = String::with_capacity(bytes.len() * 2);
    for byte in bytes {
        let _ = write!(out, "{byte:02x}");
    }
    out
}

/// Lowercase hexadecimal digest of `bytes` — handy for callers that already
/// hold the payload in memory.
pub fn hash_bytes(algorithm: HashAlgorithm, bytes: &[u8]) -> String {
    let mut hasher = Hasher::new(algorithm);
    hasher.update(bytes);
    hasher.finish_hex()
}

/// Blocking single-pass hash with a 64 KiB buffered reader (no extra copies).
fn hash_file_blocking(path: &Path, algorithm: HashAlgorithm) -> std::io::Result<String> {
    let mut hashes = hash_file_multi_blocking(path, &[algorithm])?;
    hashes
        .pop()
        .ok_or_else(|| std::io::Error::other("no hash algorithm requested"))
}

/// Hashes one file with several algorithms in a single read pass — used by GC
/// so a store holding several algorithms only reads each referenced file once.
fn hash_file_multi_blocking(
    path: &Path,
    algorithms: &[HashAlgorithm],
) -> std::io::Result<Vec<String>> {
    if algorithms.is_empty() {
        return Ok(Vec::new());
    }
    let file = std::fs::File::open(path)?;
    let mut reader = BufReader::with_capacity(HASH_BUFFER_BYTES, file);
    let mut hashers: Vec<Hasher> = algorithms.iter().copied().map(Hasher::new).collect();
    let mut buf = vec![0u8; HASH_BUFFER_BYTES];
    loop {
        let read = reader.read(&mut buf)?;
        if read == 0 {
            break;
        }
        for hasher in &mut hashers {
            hasher.update(&buf[..read]);
        }
    }
    Ok(hashers.into_iter().map(Hasher::finish_hex).collect())
}

// ---------------------------------------------------------------------------
// File identity (zero-read already-linked detection)
// ---------------------------------------------------------------------------

/// Platform identity of a regular file: `(device, inode)` on Unix and
/// `(volume serial, file index)` on Windows.
#[derive(Debug, Clone, Copy, PartialEq, Eq, Hash)]
struct FileId {
    device: u64,
    inode: u64,
}

#[cfg(unix)]
fn file_identity(_path: &Path, meta: &std::fs::Metadata) -> Option<FileId> {
    use std::os::unix::fs::MetadataExt;

    (meta.nlink() > 1).then(|| FileId {
        device: meta.dev(),
        inode: meta.ino(),
    })
}

#[cfg(windows)]
fn file_identity(path: &Path, _meta: &std::fs::Metadata) -> Option<FileId> {
    // Only files with more than one link can already be a CAS blob. The link
    // count comes from the same handle query as the file index, so a single
    // open (no reads) decides both.
    let file = std::fs::File::open(path).ok()?;
    windows_file_id(&file)
}

#[cfg(not(any(unix, windows)))]
fn file_identity(_path: &Path, _meta: &std::fs::Metadata) -> Option<FileId> {
    None
}

#[cfg(windows)]
fn windows_file_id(file: &std::fs::File) -> Option<FileId> {
    use std::os::windows::io::AsRawHandle;

    #[repr(C)]
    struct ByHandleFileInformation {
        file_attributes: u32,
        creation_time_low: u32,
        creation_time_high: u32,
        last_access_time_low: u32,
        last_access_time_high: u32,
        last_write_time_low: u32,
        last_write_time_high: u32,
        volume_serial_number: u32,
        file_size_high: u32,
        file_size_low: u32,
        number_of_links: u32,
        file_index_high: u32,
        file_index_low: u32,
    }

    unsafe extern "system" {
        fn GetFileInformationByHandle(
            handle: *mut core::ffi::c_void,
            info: *mut ByHandleFileInformation,
        ) -> i32;
    }

    let mut info = std::mem::MaybeUninit::<ByHandleFileInformation>::zeroed();
    // SAFETY: the handle is owned by a live `File` and `info` points at valid,
    // correctly sized storage for the documented out-parameter.
    let ok = unsafe { GetFileInformationByHandle(file.as_raw_handle().cast(), info.as_mut_ptr()) };
    if ok == 0 {
        return None;
    }
    // SAFETY: the call succeeded, so the kernel initialized every field.
    let info = unsafe { info.assume_init() };
    if info.number_of_links <= 1 {
        // A single link can never be shared with an ingest candidate.
        return None;
    }
    Some(FileId {
        device: u64::from(info.volume_serial_number),
        inode: (u64::from(info.file_index_high) << 32) | u64::from(info.file_index_low),
    })
}

/// CAS blobs indexed by platform file identity. Only blobs with more than one
/// link are recorded — nothing else can ever be "already linked" into a target
/// directory — so the map stays tiny.
#[derive(Debug, Default)]
struct BlobIndex {
    by_id: HashMap<FileId, Vec<String>>,
}

impl BlobIndex {
    fn hash_for(&self, id: FileId) -> Option<&str> {
        self.by_id
            .get(&id)
            .and_then(|hashes| hashes.first())
            .map(String::as_str)
    }

    fn hashes_for(&self, id: FileId) -> Option<&[String]> {
        self.by_id.get(&id).map(Vec::as_slice)
    }
}

/// Split a blob path back into `(algorithm, hex hash)`; returns `None` for
/// anything that is not `<cas_root>/<algorithm>/<xx>/<hex>`.
fn blob_hash_from_path(path: &Path) -> Option<(HashAlgorithm, String)> {
    let name = path.file_name()?.to_str()?;
    let shard = path.parent()?.file_name()?.to_str()?;
    let algorithm = HashAlgorithm::from_dir_name(path.parent()?.parent()?.file_name()?.to_str()?)?;
    if shard.len() != 2 || !shard.bytes().all(|byte| byte.is_ascii_hexdigit()) {
        return None;
    }
    let hash = format!("{shard}{name}");
    (hash.len() == algorithm.hex_len() && hash.bytes().all(|byte| byte.is_ascii_hexdigit()))
        .then_some((algorithm, hash))
}

/// Walks the CAS (metadata only, no blob content is read) and records every
/// multi-linked blob by file identity. Blocking; call from a blocking task.
fn build_blob_index_blocking(
    cas_root: &Path,
    algorithms: &[HashAlgorithm],
) -> std::io::Result<BlobIndex> {
    let mut index = BlobIndex::default();
    for algorithm in algorithms {
        let mut stack = vec![cas_root.join(algorithm.dir_name())];
        while let Some(dir) = stack.pop() {
            let entries = match std::fs::read_dir(&dir) {
                Ok(entries) => entries,
                Err(e) if e.kind() == std::io::ErrorKind::NotFound => continue,
                Err(e) => return Err(e),
            };
            for entry in entries {
                let entry = entry?;
                let path = entry.path();
                let meta = match entry.metadata() {
                    Ok(meta) => meta,
                    Err(e) if e.kind() == std::io::ErrorKind::NotFound => continue,
                    Err(e) => return Err(e),
                };
                if meta.is_dir() {
                    stack.push(path);
                    continue;
                }
                if !meta.is_file() {
                    continue;
                }
                let Some((_, hash)) = blob_hash_from_path(&path) else {
                    continue;
                };
                let Some(id) = file_identity(&path, &meta) else {
                    continue;
                };
                index.by_id.entry(id).or_default().push(hash);
            }
        }
    }
    Ok(index)
}

async fn build_blob_index(
    cas_root: &Path,
    algorithms: &[HashAlgorithm],
) -> Result<Arc<BlobIndex>, std::io::Error> {
    let cas_root = cas_root.to_path_buf();
    let algorithms = algorithms.to_vec();
    tokio::task::spawn_blocking(move || build_blob_index_blocking(&cas_root, &algorithms))
        .await
        .map_err(std::io::Error::other)?
        .map(Arc::new)
}

// ---------------------------------------------------------------------------
// Ingest
// ---------------------------------------------------------------------------

/// Streams `src` into the CAS as a `Sha1` blob, reusing an existing blob when
/// another ingest won the race. Files that are already hardlinked to a blob
/// resolve without a single byte being read.
pub async fn ingest_file<P, Q>(cas_root: P, src: Q) -> Result<IngestResult, CasError>
where
    P: AsRef<Path>,
    Q: AsRef<Path>,
{
    ingest_file_with(cas_root, src, HashAlgorithm::Sha1).await
}

/// [`ingest_file`] with an explicit [`HashAlgorithm`]. All blocking file I/O
/// runs on the tokio blocking pool.
pub async fn ingest_file_with<P, Q>(
    cas_root: P,
    src: Q,
    algorithm: HashAlgorithm,
) -> Result<IngestResult, CasError>
where
    P: AsRef<Path>,
    Q: AsRef<Path>,
{
    let cas_root = cas_root.as_ref().to_path_buf();
    let src = src.as_ref().to_path_buf();
    // Serialize with other processes doing ingest/dedupe/GC so GC cannot
    // collect a blob another task is about to link.
    let _lock = acquire_cas_lock(&cas_root).await?;
    tokio::task::spawn_blocking(move || ingest_blocking(&cas_root, &src, algorithm))
        .await
        .map_err(|e| CasError::Io(std::io::Error::other(e)))?
        .map_err(CasError::Io)
}

/// Single-file ingest: identity check first (zero reads when the file is
/// already the blob), then a streaming hash and an atomic rename into place.
fn ingest_blocking(
    cas_root: &Path,
    src: &Path,
    algorithm: HashAlgorithm,
) -> std::io::Result<IngestResult> {
    let meta = std::fs::metadata(src)?;
    if !meta.is_file() {
        return Err(std::io::Error::new(
            std::io::ErrorKind::InvalidInput,
            format!("not a regular file: {}", src.display()),
        ));
    }
    if let Some(id) = file_identity(src, &meta) {
        // The file carries extra links, so it may already *be* a blob.
        let index = build_blob_index_blocking(cas_root, &[algorithm])?;
        if let Some(hash) = index.hash_for(id) {
            return Ok(IngestResult {
                hash: hash.to_owned(),
                already_existed: true,
            });
        }
    }
    let hash = hash_file_blocking(src, algorithm)?;
    let already_existed = ensure_blob_blocking(cas_root, src, algorithm, &hash)?;
    Ok(IngestResult {
        hash,
        already_existed,
    })
}

/// Makes sure `blob_path_with(cas_root, algorithm, hash)` exists, copying
/// `src` through a uniquely named temp file + atomic rename. Returns whether
/// the blob already existed. Blocking; concurrency-safe.
fn ensure_blob_blocking(
    cas_root: &Path,
    src: &Path,
    algorithm: HashAlgorithm,
    hash: &str,
) -> std::io::Result<bool> {
    let blob = blob_path_with(cas_root, algorithm, hash);
    if try_exists(&blob)? {
        return Ok(true);
    }
    let parent = blob
        .parent()
        .ok_or_else(|| std::io::Error::other("blob path has no parent"))?;
    std::fs::create_dir_all(parent)?;
    let tmp = parent.join(temp_blob_name(&blob));
    // A concurrent ingest of the same content may have created the blob while
    // we were copying; the rename below then loses the race harmlessly.
    std::fs::copy(src, &tmp)?;
    let synced = std::fs::OpenOptions::new().write(true).open(&tmp)?;
    synced.sync_all()?;
    drop(synced);
    match std::fs::rename(&tmp, &blob) {
        Ok(()) => Ok(false),
        Err(error) => {
            // Never report `Ok(false)` for a blob that is not on disk: only a
            // lost race against a concurrent ingest (blob now present) is a
            // success. Any other rename failure propagates, and the temp
            // file is cleaned up either way.
            let _ = std::fs::remove_file(&tmp);
            match try_exists(&blob) {
                Ok(true) => Ok(true),
                _ => Err(error),
            }
        }
    }
}

static TEMP_COUNTER: AtomicU64 = AtomicU64::new(0);

fn temp_blob_name(blob: &Path) -> String {
    format!(
        ".{}.{}.{}.tmp",
        blob.file_name()
            .map(|name| name.to_string_lossy().into_owned())
            .unwrap_or_default(),
        std::process::id(),
        TEMP_COUNTER.fetch_add(1, Ordering::Relaxed)
    )
}

fn temp_sibling(path: &Path, tag: &str) -> PathBuf {
    path.with_extension(format!(
        "{tag}-{}-{}",
        std::process::id(),
        TEMP_COUNTER.fetch_add(1, Ordering::Relaxed)
    ))
}

// ---------------------------------------------------------------------------
// Links
// ---------------------------------------------------------------------------

/// True when the metadata describes a directory link (symlink or NTFS
/// junction). Windows-only API surface; always `false` elsewhere.
#[cfg(windows)]
fn is_directory_link(meta: &std::fs::Metadata) -> bool {
    use std::os::windows::fs::FileTypeExt;
    meta.file_type().is_symlink_dir()
}

#[cfg(not(windows))]
fn is_directory_link(_meta: &std::fs::Metadata) -> bool {
    false
}

/// Occupancy check that never follows links: a dangling symlink or reparse
/// point still owns its path, so it must count as an existing destination.
fn try_exists(path: &Path) -> std::io::Result<bool> {
    match std::fs::symlink_metadata(path) {
        Ok(_) => Ok(true),
        Err(e) if e.kind() == std::io::ErrorKind::NotFound => Ok(false),
        Err(e) => Err(e),
    }
}

/// True for a symlink or a Windows NTFS junction / reparse point.
pub fn is_link(path: &Path) -> bool {
    let Ok(meta) = std::fs::symlink_metadata(path) else {
        return false;
    };
    let file_type = meta.file_type();
    #[cfg(windows)]
    {
        use std::os::windows::fs::FileTypeExt;
        file_type.is_symlink() || file_type.is_symlink_dir()
    }
    #[cfg(not(windows))]
    {
        file_type.is_symlink()
    }
}

/// Removes exactly `path` and nothing behind it. Files, symlinks and
/// junctions are unlinked as leaves; real directories are swept child by
/// child with the same rule. Never uses `metadata()` and never
/// `remove_dir_all`, so a shared CAS blob or asset behind a link survives.
pub fn unlink_or_remove(path: &Path) -> std::io::Result<()> {
    let meta = match std::fs::symlink_metadata(path) {
        Ok(meta) => meta,
        Err(e) if e.kind() == std::io::ErrorKind::NotFound => return Ok(()),
        Err(e) => return Err(e),
    };
    if meta.file_type().is_symlink() {
        // Symlinks and junctions are unlinked as leaves — never traversed.
        if is_directory_link(&meta) {
            // A junction is a directory to the OS but must be unlinked, never
            // traversed. RemoveDirectoryW removes the reparse point only.
            return std::fs::remove_dir(path);
        }
        return std::fs::remove_file(path);
    }
    if meta.is_dir() {
        for entry in std::fs::read_dir(path)? {
            unlink_or_remove(&entry?.path())?;
        }
        return std::fs::remove_dir(path);
    }
    std::fs::remove_file(path)
}

/// Async counterpart of [`unlink_or_remove`] for Tauri commands.
///
/// Delegates to the synchronous leaf-only implementation: CAS trees are shallow
/// per-launch trees, so the blocking leaf-level sweep is acceptable here.
pub async fn unlink_or_remove_async(path: &Path) -> std::io::Result<()> {
    unlink_or_remove(path)
}

/// Creates a directory junction on Windows and a directory symlink elsewhere.
/// No Administrator privileges and no Developer Mode are required for NTFS
/// junctions. Paths are passed as `OsStr` (spaces and Unicode survive) and
/// no visible `cmd` window is spawned (`CREATE_NO_WINDOW`).
#[cfg(windows)]
pub fn create_directory_junction(target: &Path, junction: &Path) -> std::io::Result<()> {
    use std::ffi::OsString;
    use std::os::windows::process::CommandExt;

    const CREATE_NO_WINDOW: u32 = 0x0800_0000;
    if try_exists(junction)? {
        return Err(std::io::Error::new(
            std::io::ErrorKind::AlreadyExists,
            junction.display().to_string(),
        ));
    }
    let parent = junction.parent().unwrap_or_else(|| Path::new("."));
    std::fs::create_dir_all(parent)?;
    let quoted = |path: &Path| {
        // `"` is illegal in Windows file names, so wrapping an OsStr in
        // quotes cannot inject extra commands even for user-configured paths.
        let mut arg = OsString::from("\"");
        arg.push(path.as_os_str());
        arg.push("\"");
        arg
    };
    let mut command = std::process::Command::new("cmd");
    command
        .creation_flags(CREATE_NO_WINDOW)
        .raw_arg("/C mklink /J ")
        .raw_arg(quoted(junction))
        .raw_arg(" ")
        .raw_arg(quoted(target))
        .stdout(std::process::Stdio::null())
        .stderr(std::process::Stdio::null());
    let status = command.status()?;
    if status.success() && is_link(junction) {
        Ok(())
    } else {
        Err(std::io::Error::other(format!(
            "mklink /J failed for {}",
            junction.display()
        )))
    }
}

#[cfg(not(windows))]
pub fn create_directory_junction(target: &Path, junction: &Path) -> std::io::Result<()> {
    if let Some(parent) = junction.parent() {
        std::fs::create_dir_all(parent)?;
    }
    std::os::unix::fs::symlink(target, junction)
}

const LINK_COUNTS_FILE: &str = "link-kinds.txt";

/// Reads the persisted strategy counters from `<cas_root>/link-kinds.txt`.
/// Files written before `reflinks` existed simply report `reflinks: 0`.
pub fn link_kind_counts(cas_root: &Path) -> LinkKindCounts {
    let Ok(text) = std::fs::read_to_string(cas_root.join(LINK_COUNTS_FILE)) else {
        return LinkKindCounts::default();
    };
    let values: Vec<u64> = text
        .split_whitespace()
        .filter_map(|n| n.parse().ok())
        .collect();
    let value = |index: usize| values.get(index).copied().unwrap_or(0);
    LinkKindCounts {
        hardlink: value(0) as usize,
        junction: value(1) as usize,
        symlink: value(2) as usize,
        copy: value(3) as usize,
        reflinks: value(4),
    }
}

/// Records one realized link strategy next to the CAS. Best-effort: a failed
/// write never breaks the link itself.
pub fn record_link_kind(cas_root: &Path, kind: LinkKind) {
    let mut counts = link_kind_counts(cas_root);
    counts.record(kind);
    let tmp = cas_root.join("link-kinds.tmp");
    let body = format!(
        "{} {} {} {} {}\n",
        counts.hardlink, counts.junction, counts.symlink, counts.copy, counts.reflinks
    );
    if std::fs::create_dir_all(cas_root)
        .and_then(|()| std::fs::write(&tmp, body))
        .is_ok()
    {
        let _ = std::fs::rename(&tmp, cas_root.join(LINK_COUNTS_FILE));
    }
}

fn cas_root_from_blob(blob: &Path) -> Option<&Path> {
    let shard = blob.parent()?;
    let store = shard.parent()?;
    // `<cas_root>/<algorithm>/<xx>/<hash>`: only algorithm stores count.
    HashAlgorithm::from_dir_name(store.file_name()?.to_str()?)?;
    store.parent()
}

/// True for `EXDEV` ("invalid cross-device link"): the blob and the
/// destination live on different filesystems/mounts, so reflink and hardlink
/// can never succeed and only symlink (or copy) remains.
fn is_cross_device(error: &std::io::Error) -> bool {
    // EXDEV is 18 on POSIX; Windows reports ERROR_NOT_SAME_DEVICE (17).
    #[cfg(windows)]
    let code = 17;
    #[cfg(not(windows))]
    let code = 18;
    error.raw_os_error() == Some(code)
}

/// Detailed result of one link attempt: the winning strategy plus the
/// cross-filesystem / fallback diagnostics [`DedupeReport`] surfaces.
#[derive(Debug, Clone, PartialEq, Eq)]
struct LinkOutcome {
    kind: LinkKind,
    /// Reflink or hardlink failed with `EXDEV` before a later step won.
    cross_filesystem: bool,
    /// Why the cascade fell back to a copy, when it did (symlink rejected by
    /// the destination mount, e.g. `EPERM`/`ENOTSUP` on NTFS-on-Linux).
    fallback_error: Option<String>,
}

/// Creates a symlink `dest` → `cas_blob` where the platform supports it.
fn try_symlink(cas_blob: &Path, dest: &Path) -> std::io::Result<()> {
    #[cfg(unix)]
    {
        std::os::unix::fs::symlink(cas_blob, dest)
    }
    #[cfg(windows)]
    {
        // Files and directories alike: for a directory the caller tries the
        // junction step first, so a file symlink is the remaining case.
        if cas_blob.is_dir() {
            std::os::windows::fs::symlink_dir(cas_blob, dest)
        } else {
            std::os::windows::fs::symlink_file(cas_blob, dest)
        }
    }
    #[cfg(not(any(unix, windows)))]
    {
        let _ = (cas_blob, dest);
        Err(std::io::Error::new(
            std::io::ErrorKind::Unsupported,
            "symlinks are not supported on this platform",
        ))
    }
}

/// Steps 4–5 of the cascade on their own: symlink → copy. Returns the
/// winning strategy and, for a copy, the exact symlink rejection reason.
/// Used by the cascade and by tests that force the cross-filesystem path
/// (where reflink/hardlink cannot win by construction).
pub(crate) async fn symlink_or_copy(
    cas_blob: &Path,
    dest: &Path,
) -> Result<(LinkKind, Option<String>), CasError> {
    if try_exists(dest)? {
        return Err(CasError::DestinationExists(dest.to_path_buf()));
    }
    if let Some(parent) = dest.parent() {
        tokio::fs::create_dir_all(parent).await?;
    }
    match try_symlink(cas_blob, dest) {
        Ok(()) => Ok((LinkKind::Symlink, None)),
        Err(error) => {
            let reason = format!(
                "symlink fallback to copy at {}: {error} (os error {:?})",
                dest.display(),
                error.raw_os_error()
            );
            tokio::fs::copy(cas_blob, dest).await?;
            Ok((LinkKind::Copy, Some(reason)))
        }
    }
}

/// Links (or copies) `cas_blob` to `dest`. `dest` must not exist yet — a
/// dangling symlink at `dest` counts as existing and is refused rather than
/// written through. Cascade: reflink (CoW clone) → hardlink → NTFS junction
/// (Windows directories) → symlink → copy. Returns the winning strategy and
/// records it for the Settings → Folders breakdown.
///
/// Cross-filesystem note: when the CAS store and `dest` are on different
/// mounts (e.g. `~/.local/share/.../cas` on ext4 → `/run/media/...` NTFS on
/// Linux) reflink and hardlink fail with `EXDEV` as expected; the cascade
/// then falls back cleanly to a POSIX symlink, and only to a copy when the
/// destination mount itself rejects symlinks — with the reason kept behind
/// [`DedupeReport::fallback_errors`].
pub async fn link_or_copy(cas_blob: &Path, dest: &Path) -> Result<LinkKind, CasError> {
    Ok(link_or_copy_detailed(cas_blob, dest).await?.kind)
}

/// [`link_or_copy`] variant that also reports cross-filesystem EXDEV
/// fallbacks and symlink-rejection reasons for [`DedupeReport`].
async fn link_or_copy_detailed(cas_blob: &Path, dest: &Path) -> Result<LinkOutcome, CasError> {
    if try_exists(dest)? {
        return Err(CasError::DestinationExists(dest.to_path_buf()));
    }
    if let Some(parent) = dest.parent() {
        tokio::fs::create_dir_all(parent).await?;
    }

    // 1. reflink — a true CoW clone (APFS/Btrfs/XFS/ReFS); independent inode
    //    with shared extents, so neither side ever sees the other's writes.
    let outcome = match reflink_copy::reflink(cas_blob, dest) {
        Ok(()) => LinkOutcome {
            kind: LinkKind::Reflink,
            cross_filesystem: false,
            fallback_error: None,
        },
        Err(error) => {
            let cross_filesystem = is_cross_device(&error);
            // Some platforms leave a partial destination behind on failure;
            // clear it so the rest of the cascade starts from a clean path.
            if try_exists(dest)? && std::fs::remove_file(dest).is_err() {
                return Err(CasError::DestinationExists(dest.to_path_buf()));
            }
            let mut outcome = link_without_reflink(cas_blob, dest).await?;
            outcome.cross_filesystem = cross_filesystem || outcome.cross_filesystem;
            outcome
        }
    };

    if let Some(root) = cas_root_from_blob(cas_blob) {
        record_link_kind(root, outcome.kind);
    }
    Ok(outcome)
}

/// Steps 2–5 of the cascade: hardlink → NTFS junction (directories) → symlink
/// → copy.
async fn link_without_reflink(cas_blob: &Path, dest: &Path) -> Result<LinkOutcome, CasError> {
    // 2. hardlink — zero-copy; no privileges needed on NTFS/ext4/APFS.
    let cross_filesystem = match std::fs::hard_link(cas_blob, dest) {
        Ok(()) => {
            return Ok(LinkOutcome {
                kind: LinkKind::Hardlink,
                cross_filesystem: false,
                fallback_error: None,
            });
        }
        Err(error) => is_cross_device(&error),
    };

    // 3. Windows NTFS directory junction: no admin, no visible cmd, no
    //    lossy path conversion. Only meaningful when the source is a dir.
    #[cfg(windows)]
    let junction = if cas_blob.is_dir() {
        create_directory_junction(cas_blob, dest)
            .is_ok_and(|()| is_link(dest))
            .then_some(LinkKind::Junction)
    } else {
        None
    };
    #[cfg(not(windows))]
    let junction: Option<LinkKind> = None;

    // 4. symlink — Unix dirs/files, Windows files with dev mode. This is
    //    the step that must win cross-filesystem on Linux (EXDEV above).
    if let Some(kind) = junction {
        return Ok(LinkOutcome {
            kind,
            cross_filesystem,
            fallback_error: None,
        });
    }
    let (kind, fallback_error) = symlink_or_copy(cas_blob, dest).await?;
    Ok(LinkOutcome {
        kind,
        cross_filesystem,
        fallback_error,
    })
}

// ---------------------------------------------------------------------------
// Scanning / deduplication
// ---------------------------------------------------------------------------

/// Number of files hashed concurrently: one per logical CPU, so multi-core
/// machines saturate their storage without exhausting file descriptors.
fn io_parallelism() -> usize {
    std::thread::available_parallelism().map_or(1, |n| n.get())
}

/// Collects every file under `dir` (depth-first; sorted for determinism),
/// optionally restricted to `extensions` (lowercased, e.g. `["jar", "zip"]`).
async fn collect_files(
    dir: &Path,
    extensions: Option<&[&str]>,
) -> Result<Vec<PathBuf>, std::io::Error> {
    let mut files = Vec::new();
    let mut stack = vec![dir.to_path_buf()];
    while let Some(current) = stack.pop() {
        let mut entries = match tokio::fs::read_dir(&current).await {
            Ok(entries) => entries,
            Err(e) if e.kind() == std::io::ErrorKind::NotFound => continue,
            Err(e) => return Err(e),
        };
        while let Some(entry) = entries.next_entry().await? {
            let path = entry.path();
            // No-follow file type: a symlinked/junction directory is a leaf
            // candidate, never recursed into (cycle / escape guard).
            let is_real_dir = match entry.file_type().await {
                Ok(file_type) => file_type.is_dir(),
                Err(e) if e.kind() == std::io::ErrorKind::NotFound => continue,
                Err(e) => return Err(e),
            };
            if is_real_dir {
                stack.push(path);
            } else {
                if extensions.is_none()
                    || path
                        .extension()
                        .and_then(|e| e.to_str())
                        .is_some_and(|ext| {
                            extensions.is_some_and(|list| {
                                list.iter().any(|want| ext.eq_ignore_ascii_case(want))
                            })
                        })
                {
                    files.push(path);
                }
            }
        }
    }
    files.sort();
    Ok(files)
}

/// Collects every file under `dir` for GC reference scanning, descending
/// into symlinked/junction directories (shared `mods/` links, user-made
/// subfolder links) so blobs referenced only inside them still count as
/// referenced. Canonical directory identities are tracked, so each real
/// directory is visited once and symlink cycles terminate instead of
/// recursing forever. (Candidate collection for dedupe and for the CAS
/// stores themselves stays no-follow via [`collect_files`]: dedupe must
/// never write through a directory link, and GC must never unlink through
/// one.)
async fn collect_reference_files(dir: &Path) -> Result<Vec<PathBuf>, std::io::Error> {
    let mut files = Vec::new();
    let mut stack = vec![dir.to_path_buf()];
    let mut visited: HashSet<PathBuf> = HashSet::new();
    while let Some(current) = stack.pop() {
        let canonical = match std::fs::canonicalize(&current) {
            Ok(canonical) => canonical,
            // Only a genuinely dangling entry may be skipped: it cannot
            // contain references. Anything else (permission denied, I/O
            // error) must abort the whole scan, because blobs referenced
            // inside an unreadable branch would otherwise be deleted.
            Err(e) if e.kind() == std::io::ErrorKind::NotFound => continue,
            Err(e) => return Err(e),
        };
        if !visited.insert(canonical) {
            continue;
        }
        let mut entries = match tokio::fs::read_dir(&current).await {
            Ok(entries) => entries,
            Err(e) if e.kind() == std::io::ErrorKind::NotFound => continue,
            Err(e) => return Err(e),
        };
        while let Some(entry) = entries.next_entry().await? {
            let path = entry.path();
            let descend = match entry.file_type().await {
                Ok(t) if t.is_dir() => true,
                Ok(t) if t.is_symlink() => match tokio::fs::metadata(&path).await {
                    Ok(meta) => meta.is_dir(),
                    // Dangling link: no branch to scan. Any other error is
                    // fatal for the same reason as an unreadable directory.
                    Err(e) if e.kind() == std::io::ErrorKind::NotFound => false,
                    Err(e) => return Err(e),
                },
                Ok(_) => false,
                // Vanished entry: skip. Other metadata failures abort.
                Err(e) if e.kind() == std::io::ErrorKind::NotFound => false,
                Err(e) => return Err(e),
            };
            if descend {
                stack.push(path);
            } else {
                files.push(path);
            }
        }
    }
    files.sort();
    Ok(files)
}

/// One candidate file resolved during the (parallel) scan phase.
struct ScannedFile {
    path: PathBuf,
    hash: String,
    size: u64,
    /// True when the file already *is* the CAS blob (same inode): no read, no
    /// hash, no link work needed.
    already_linked: bool,
}

/// Resolves one candidate: identity lookup first (microseconds, zero reads),
/// otherwise a 64 KiB buffered hash plus blob creation.
fn scan_candidate(
    path: &Path,
    cas_root: &Path,
    algorithm: HashAlgorithm,
    index: &BlobIndex,
) -> std::io::Result<Option<ScannedFile>> {
    let meta = match std::fs::metadata(path) {
        Ok(meta) => meta,
        // Vanished between scan and relink: skip. Other metadata failures
        // must abort rather than silently skip a live file.
        Err(e) if e.kind() == std::io::ErrorKind::NotFound => return Ok(None),
        Err(e) => return Err(e),
    };
    if !meta.is_file() || meta.len() == 0 {
        return Ok(None);
    }
    // A consumer symlink that already points at an extensionless CAS blob is
    // not a duplicate to rewrite: recognise it from the link target so its
    // `.jar` / `.litemod` name stays authoritative and it is never skipped or
    // replaced with the blob's extensionless filename.
    if std::fs::symlink_metadata(path).is_ok_and(|link_meta| link_meta.file_type().is_symlink()) {
        let cas_canonical = std::fs::canonicalize(cas_root).ok();
        if let Some(hash) =
            symlink_blob_hashes(path, cas_root, cas_canonical.as_deref(), &[algorithm])?
                .into_iter()
                .next()
        {
            return Ok(Some(ScannedFile {
                path: path.to_path_buf(),
                hash,
                size: meta.len(),
                already_linked: true,
            }));
        }
    }
    if let Some(id) = file_identity(path, &meta)
        && let Some(hash) = index.hash_for(id)
    {
        return Ok(Some(ScannedFile {
            path: path.to_path_buf(),
            hash: hash.to_owned(),
            size: meta.len(),
            already_linked: true,
        }));
    }
    let hash = hash_file_blocking(path, algorithm)?;
    ensure_blob_blocking(cas_root, path, algorithm, &hash)?;
    Ok(Some(ScannedFile {
        path: path.to_path_buf(),
        hash,
        size: meta.len(),
        already_linked: false,
    }))
}

/// Records one fallback reason in a report, capped so a whole mount that
/// rejects symlinks cannot grow the report without bound.
fn push_fallback_error(report: &mut DedupeReport, reason: String) {
    const MAX_FALLBACK_ERRORS: usize = 20;
    if report.fallback_errors.len() < MAX_FALLBACK_ERRORS {
        report.fallback_errors.push(reason);
    } else if report.fallback_errors.len() == MAX_FALLBACK_ERRORS {
        report
            .fallback_errors
            .push("… and more symlink/link fallbacks (see [CAS] trace)".to_owned());
    }
}

/// Publishes a staged replacement over `dest` without ever unlinking `dest`.
/// The fast path atomically renames `tmp_link`; if that fails (for example on
/// Windows when swapping a link/reparse point over an existing file), a full
/// regular-file copy is staged at a second temp sibling and atomically renamed
/// into place. The consumer's original file stays untouched until one of the
/// atomic renames succeeds.
async fn publish_replacement<F, Fut>(
    blob: &Path,
    tmp_link: &Path,
    dest: &Path,
    mut replace: F,
) -> std::io::Result<()>
where
    F: FnMut(PathBuf, PathBuf) -> Fut,
    Fut: std::future::Future<Output = std::io::Result<()>>,
{
    match replace(tmp_link.to_path_buf(), dest.to_path_buf()).await {
        Ok(()) => Ok(()),
        Err(_) => {
            let tmp_copy = temp_sibling(dest, "tw-cas-copy");
            let _ = unlink_or_remove_async(&tmp_copy).await;
            if let Err(error) = tokio::fs::copy(blob, &tmp_copy).await {
                let _ = unlink_or_remove_async(&tmp_copy).await;
                let _ = unlink_or_remove_async(tmp_link).await;
                return Err(error);
            }
            match replace(tmp_copy.clone(), dest.to_path_buf()).await {
                Ok(()) => {
                    let _ = unlink_or_remove_async(tmp_link).await;
                    Ok(())
                }
                Err(error) => {
                    let _ = unlink_or_remove_async(&tmp_copy).await;
                    let _ = unlink_or_remove_async(tmp_link).await;
                    Err(error)
                }
            }
        }
    }
}

async fn publish_replacement_default(
    blob: &Path,
    tmp_link: &Path,
    dest: &Path,
) -> std::io::Result<()> {
    publish_replacement(blob, tmp_link, dest, |from, to| async move {
        tokio::fs::rename(&from, &to).await
    })
    .await
}

/// Deduplicates files across `dirs` into the `Sha1` store: ingests every
/// candidate into the CAS, then replaces the duplicate copies with links
/// (temp-link + rename; a failure never loses a file). A `None` extension list
/// matches all files.
pub async fn deduplicate_dirs(
    dirs: &[PathBuf],
    cas_root: &Path,
    extensions: Option<&[&str]>,
) -> Result<DedupeReport, CasError> {
    deduplicate_dirs_with(dirs, cas_root, extensions, HashAlgorithm::Sha1).await
}

/// [`deduplicate_dirs`] against an explicit [`HashAlgorithm`] store.
///
/// Files already hardlinked to a blob are recognised by file identity and
/// skipped without any disk read; everything else is hashed and copied by a
/// bounded pool of blocking tasks (one per logical CPU).
pub async fn deduplicate_dirs_with(
    dirs: &[PathBuf],
    cas_root: &Path,
    extensions: Option<&[&str]>,
    algorithm: HashAlgorithm,
) -> Result<DedupeReport, CasError> {
    deduplicate_dirs_with_options(
        dirs,
        cas_root,
        extensions,
        DedupeOptions {
            algorithm,
            max_concurrency: None,
        },
    )
    .await
}

/// [`deduplicate_dirs`] with explicit [`DedupeOptions`] (algorithm + concurrency
/// bound).
pub async fn deduplicate_dirs_with_options(
    dirs: &[PathBuf],
    cas_root: &Path,
    extensions: Option<&[&str]>,
    options: DedupeOptions,
) -> Result<DedupeReport, CasError> {
    let algorithm = options.algorithm;
    let concurrency = options
        .max_concurrency
        .filter(|&limit| limit > 0)
        .unwrap_or_else(io_parallelism);

    let mut files = Vec::new();
    for dir in dirs {
        files.extend(collect_files(dir, extensions).await?);
    }
    files.sort();
    if files.is_empty() {
        return Ok(DedupeReport::default());
    }

    // Hold the cross-process lock from blob indexing through publishing so a
    // concurrent GC cannot delete a blob this run is about to link.
    let _lock = acquire_cas_lock(cas_root).await?;

    let index = build_blob_index(cas_root, &[algorithm]).await?;
    let semaphore = Arc::new(Semaphore::new(concurrency));
    let mut tasks = JoinSet::new();
    for file in files {
        let permit = semaphore
            .clone()
            .acquire_owned()
            .await
            .map_err(std::io::Error::other)?;
        let index = Arc::clone(&index);
        let cas_root = cas_root.to_path_buf();
        tasks.spawn_blocking(move || {
            let _permit = permit;
            scan_candidate(&file, &cas_root, algorithm, &index)
        });
    }

    let mut scanned = Vec::new();
    while let Some(joined) = tasks.join_next().await {
        if let Some(hit) = joined.map_err(std::io::Error::other)?? {
            scanned.push(hit);
        }
    }
    scanned.sort_by(|a, b| a.path.cmp(&b.path));

    let mut report = DedupeReport::default();
    let mut by_hash: BTreeMap<&str, Vec<&ScannedFile>> = BTreeMap::new();
    for hit in &scanned {
        report.scanned_files += 1;
        if hit.already_linked {
            report.already_linked_files += 1;
        }
        by_hash.entry(hit.hash.as_str()).or_default().push(hit);
    }

    for (hash, group) in &by_hash {
        if group.len() < 2 {
            continue;
        }
        // Grouping is by hash: the first entry and the rest share one blob.
        let blob = blob_path_with(cas_root, algorithm, hash);
        for hit in &group[1..] {
            if hit.already_linked {
                continue; // already the blob itself: nothing to rewrite
            }
            let size = hit.size;
            // Never unlink a consumer file unless the blob verifiably exists
            // on disk — otherwise a failed ingest would strand the file.
            if !matches!(try_exists(&blob), Ok(true)) || !blob.is_file() {
                push_fallback_error(
                    &mut report,
                    format!(
                        "blob {} missing for {}; leaving consumer file untouched",
                        blob.display(),
                        hit.path.display()
                    ),
                );
                continue;
            }
            // Build the replacement link at a temp sibling and rename it over
            // the consumer only once it exists, so a failed link/copy never
            // loses the original file (and never mutates a hardlink target).
            let tmp_link = temp_sibling(&hit.path, "tw-cas-link");
            let _ = unlink_or_remove_async(&tmp_link).await;
            let outcome = match link_or_copy_detailed(&blob, &tmp_link).await {
                Ok(outcome) => outcome,
                Err(error) => {
                    push_fallback_error(
                        &mut report,
                        format!(
                            "link failed at {}: {error}; fell back to copy",
                            hit.path.display()
                        ),
                    );
                    match tokio::fs::copy(&blob, &tmp_link).await {
                        Ok(_) => LinkOutcome {
                            kind: LinkKind::Copy,
                            cross_filesystem: false,
                            fallback_error: None,
                        },
                        Err(copy_error) => {
                            let _ = unlink_or_remove_async(&tmp_link).await;
                            push_fallback_error(
                                &mut report,
                                format!(
                                    "copy fallback failed at {}: {copy_error}; original kept",
                                    hit.path.display()
                                ),
                            );
                            continue;
                        }
                    }
                }
            };
            if let Err(error) = publish_replacement_default(&blob, &tmp_link, &hit.path).await {
                push_fallback_error(
                    &mut report,
                    format!(
                        "publish failed at {}: {error}; original kept and blob retained at {}",
                        hit.path.display(),
                        blob.display()
                    ),
                );
                continue;
            }
            if outcome.cross_filesystem && outcome.kind == LinkKind::Symlink {
                report.cross_filesystem_links += 1;
            }
            if let Some(reason) = outcome.fallback_error {
                push_fallback_error(&mut report, reason);
            }
            let kind = outcome.kind;
            report.links_by_kind.record(kind);
            report.deduplicated_files += 1;
            report.linked_count += 1;
            if kind != LinkKind::Copy {
                report.bytes_reclaimed = report.bytes_reclaimed.saturating_add(size);
            }
        }
    }

    Ok(report)
}

/// Algorithms whose store directory currently exists below `cas_root`.
fn present_algorithms(cas_root: &Path) -> Vec<HashAlgorithm> {
    HashAlgorithm::ALL
        .into_iter()
        .filter(|algorithm| cas_root.join(algorithm.dir_name()).is_dir())
        .collect()
}

/// Lexically resolves `.`/`..` components without touching the filesystem.
fn normalize_lexically(path: &Path) -> PathBuf {
    let mut out = PathBuf::new();
    for component in path.components() {
        match component {
            Component::CurDir => {}
            Component::ParentDir => {
                if !out.pop() {
                    out.push(component);
                }
            }
            other => out.push(other),
        }
    }
    out
}

/// Digests of the empty payload for every requested algorithm. A 0-byte
/// referenced file (regular, hardlinked, or reached through a symlink) must
/// still record these, or GC would delete a still-referenced empty blob.
fn empty_digests(algorithms: &[HashAlgorithm]) -> Vec<String> {
    algorithms
        .iter()
        .copied()
        .map(|algorithm| hash_bytes(algorithm, b""))
        .collect()
}

/// If `file` is a symlink whose target names a blob inside `cas_root` for one
/// of `algorithms`, returns that blob's hash. Relative targets resolve
/// against the link's parent; both the lexical and canonical forms are
/// checked. This records the reference even when the target cannot currently
/// be opened (dangling at scan time, unreadable, or a 0-byte blob), so GC
/// never deletes a blob an active symlink points at.
fn symlink_blob_hashes(
    file: &Path,
    cas_root: &Path,
    cas_root_canonical: Option<&Path>,
    algorithms: &[HashAlgorithm],
) -> std::io::Result<Vec<String>> {
    let meta = match std::fs::symlink_metadata(file) {
        Ok(meta) => meta,
        Err(e) if e.kind() == std::io::ErrorKind::NotFound => return Ok(Vec::new()),
        Err(e) => return Err(e),
    };
    if !meta.file_type().is_symlink() {
        return Ok(Vec::new());
    }
    let raw = match std::fs::read_link(file) {
        Ok(raw) => raw,
        Err(e) if e.kind() == std::io::ErrorKind::NotFound => return Ok(Vec::new()),
        Err(e) => return Err(e),
    };
    let joined = if raw.is_absolute() {
        raw
    } else {
        match file.parent() {
            Some(parent) => parent.join(raw),
            None => raw,
        }
    };
    let mut candidates = vec![normalize_lexically(&joined)];
    match std::fs::canonicalize(&joined) {
        Ok(canonical) => candidates.push(canonical),
        Err(e) if e.kind() == std::io::ErrorKind::NotFound => {}
        Err(e) => return Err(e),
    }
    let mut roots = vec![normalize_lexically(cas_root)];
    if let Some(canonical) = cas_root_canonical {
        roots.push(canonical.to_path_buf());
    }
    for candidate in &candidates {
        if !roots.iter().any(|root| candidate.starts_with(root)) {
            continue;
        }
        if let Some((algorithm, hash)) = blob_hash_from_path(candidate)
            && algorithms.contains(&algorithm)
        {
            // CAS blob names are lowercase hex; a dangling link may spell
            // the same hash in upper case.
            return Ok(vec![hash.to_ascii_lowercase()]);
        }
    }
    Ok(Vec::new())
}

/// Maps a metadata lookup during GC's reference scan: only `NotFound` is a
/// skip (the entry vanished or the symlink dangles); every other error must
/// abort the scan so GC never deletes blobs hidden behind an unreadable path.
fn reference_metadata(
    result: std::io::Result<std::fs::Metadata>,
) -> Result<Option<std::fs::Metadata>, std::io::Error> {
    match result {
        Ok(meta) => Ok(Some(meta)),
        Err(e) if e.kind() == std::io::ErrorKind::NotFound => Ok(None),
        Err(e) => Err(e),
    }
}

/// Hashes every file in `active_dirs` (the referenced set for GC) with bounded
/// parallelism, resolving already-linked files from the blob index instead.
///
/// Returns the referenced hashes plus whether any *non-empty* content was
/// referenced. The flag keeps the incomplete-scan guard honest: a stray
/// 0-byte file records only the empty digest, which must not by itself
/// convince GC that the scan was complete.
async fn referenced_hashes(
    active_dirs: &[PathBuf],
    cas_root: &Path,
    algorithms: &[HashAlgorithm],
    index: Arc<BlobIndex>,
) -> Result<(HashSet<String>, bool), CasError> {
    let mut files = Vec::new();
    for dir in active_dirs {
        files.extend(collect_reference_files(dir).await?);
    }
    files.sort();
    let mut referenced = HashSet::new();
    if files.is_empty() || algorithms.is_empty() {
        return Ok((referenced, false));
    }

    let cas_root: Arc<PathBuf> = Arc::new(cas_root.to_path_buf());
    let cas_root_canonical: Arc<Option<PathBuf>> =
        Arc::new(match std::fs::canonicalize(cas_root.as_path()) {
            Ok(canonical) => Some(canonical),
            Err(e) if e.kind() == std::io::ErrorKind::NotFound => None,
            Err(e) => return Err(CasError::Io(e)),
        });
    let algorithms: Arc<[HashAlgorithm]> = Arc::from(algorithms);
    let semaphore = Arc::new(Semaphore::new(io_parallelism()));
    let mut tasks = JoinSet::new();
    for file in files {
        let permit = semaphore
            .clone()
            .acquire_owned()
            .await
            .map_err(std::io::Error::other)?;
        let index = Arc::clone(&index);
        let algorithms = Arc::clone(&algorithms);
        let cas_root = Arc::clone(&cas_root);
        let cas_root_canonical = Arc::clone(&cas_root_canonical);
        tasks.spawn_blocking(move || -> Result<(Vec<String>, bool), std::io::Error> {
            let _permit = permit;
            // Symlink -> CAS blob: record the blob hash lexically, even if
            // `metadata` cannot resolve/open the target right now. It only
            // counts as a non-empty reference when the target resolves to a
            // non-empty file.
            let linked =
                symlink_blob_hashes(&file, &cas_root, cas_root_canonical.as_deref(), &algorithms)?;
            if !linked.is_empty() {
                let nonempty = match reference_metadata(std::fs::metadata(&file))? {
                    Some(meta) => meta.is_file() && meta.len() > 0,
                    None => false,
                };
                return Ok((linked, nonempty));
            }
            let Some(meta) = reference_metadata(std::fs::metadata(&file))? else {
                return Ok((Vec::new(), false));
            };
            if !meta.is_file() {
                return Ok((Vec::new(), false));
            }
            if meta.len() == 0 {
                // 0-byte reference: record the empty-content digest for
                // every algorithm so a referenced empty blob survives GC.
                return Ok((empty_digests(&algorithms), false));
            }
            if let Some(id) = file_identity(&file, &meta)
                && let Some(hashes) = index.hashes_for(id)
            {
                return Ok((hashes.to_vec(), true));
            }
            Ok((hash_file_multi_blocking(&file, &algorithms)?, true))
        });
    }
    let mut has_nonempty_reference = false;
    while let Some(joined) = tasks.join_next().await {
        let (hashes, nonempty) = joined.map_err(std::io::Error::other)??;
        has_nonempty_reference |= nonempty;
        for hash in hashes {
            referenced.insert(hash);
        }
    }
    Ok((referenced, has_nonempty_reference))
}

/// Removes CAS blobs that no active directory references, across every
/// algorithm store present. The referenced set is recomputed by hashing files
/// (in parallel), so deletion is safe for linked consumers too.
pub async fn cas_garbage_collect_dirs(
    cas_root: &Path,
    active_dirs: &[PathBuf],
) -> Result<GcReport, CasError> {
    let algorithms = present_algorithms(cas_root);
    gc_algorithms(cas_root, active_dirs, &algorithms, false).await
}

/// Forced variant of [`cas_garbage_collect_dirs`]: skips the
/// incomplete-scan refusals (missing active dirs / empty referenced set).
/// Only for callers that have independently verified the scan is complete.
pub async fn cas_garbage_collect_dirs_forced(
    cas_root: &Path,
    active_dirs: &[PathBuf],
) -> Result<GcReport, CasError> {
    let algorithms = present_algorithms(cas_root);
    gc_algorithms(cas_root, active_dirs, &algorithms, true).await
}

/// Removes unreferenced CAS blobs only inside `algorithm`'s store directory
/// (`<cas_root>/<algorithm>`), leaving other algorithm stores untouched.
pub async fn cas_garbage_collect_dirs_with(
    cas_root: &Path,
    active_dirs: &[PathBuf],
    algorithm: HashAlgorithm,
) -> Result<GcReport, CasError> {
    if !cas_root.join(algorithm.dir_name()).is_dir() {
        return Ok(GcReport::default());
    }
    gc_algorithms(cas_root, active_dirs, &[algorithm], false).await
}

async fn gc_algorithms(
    cas_root: &Path,
    active_dirs: &[PathBuf],
    algorithms: &[HashAlgorithm],
    force: bool,
) -> Result<GcReport, CasError> {
    if algorithms.is_empty() {
        return Ok(GcReport::default());
    }
    if !force {
        // A missing/unmounted configured directory (e.g. an unmounted
        // `/run/media/…` drive) must never be read as "nothing references
        // any blob" — that would delete the entire shared store.
        if active_dirs.is_empty() {
            return Err(CasError::UnsafeGc(
                "no active directories configured".to_owned(),
            ));
        }
        for dir in active_dirs {
            if !dir.is_dir() {
                return Err(CasError::UnsafeGc(format!(
                    "active directory {} is missing or unmounted",
                    dir.display()
                )));
            }
        }
    }
    // Serialize the whole scan + delete window with ingest/dedupe so no blob
    // is created or linked between the reference scan and blob removal.
    let _lock = acquire_cas_lock(cas_root).await?;
    let index = build_blob_index(cas_root, algorithms).await?;
    let (referenced, has_nonempty_reference) =
        referenced_hashes(active_dirs, cas_root, algorithms, index).await?;

    let mut candidates: Vec<(PathBuf, String)> = Vec::new();
    for &algorithm in algorithms {
        for entry in collect_files(&cas_root.join(algorithm.dir_name()), None).await? {
            let Some((_, hash)) = blob_hash_from_path(&entry) else {
                continue;
            };
            candidates.push((entry, hash));
        }
    }

    if !force
        && !has_nonempty_reference
        && candidates
            .iter()
            .any(|(_, hash)| !referenced.contains(hash))
    {
        // No non-empty content was referenced, yet blobs would be deleted:
        // almost certainly an incomplete scan (unmounted drive, filtered-out
        // instance subtree, wiped config), not a legitimately orphaned
        // store. Empty-file references alone must not disarm this guard. A
        // scan whose only blobs are referenced empty blobs deletes nothing
        // and is allowed through.
        return Err(CasError::UnsafeGc(format!(
            "no non-empty referenced files found across {} active directorie(s) \
             while {} blob(s) would be deleted; refusing to delete them \
             (use the forced variant only after verifying the scan)",
            active_dirs.len(),
            candidates.len()
        )));
    }

    let mut report = GcReport::default();
    for (entry, hash) in &candidates {
        if referenced.contains(hash) {
            continue;
        }
        let meta = entry.metadata().map_err(CasError::from)?;
        if !meta.is_file() {
            continue;
        }
        report.reclaimed_bytes = report.reclaimed_bytes.saturating_add(meta.len());
        unlink_or_remove_async(entry).await?;
        report.removed_blobs += 1;
    }
    Ok(report)
}

#[cfg(test)]
mod tests {
    use super::*;

    fn fixture_root(tag: &str) -> PathBuf {
        let dir = std::env::temp_dir().join(format!("cas-test-{tag}-{}", std::process::id()));
        let _ = std::fs::remove_dir_all(&dir);
        dir
    }

    fn write_file(dir: &Path, name: &str, content: &[u8]) {
        std::fs::create_dir_all(dir).unwrap();
        std::fs::write(dir.join(name), content).unwrap();
    }

    #[cfg(unix)]
    fn file_symlink(target: &Path, link: &Path) -> std::io::Result<()> {
        std::os::unix::fs::symlink(target, link)
    }

    #[cfg(windows)]
    fn file_symlink(target: &Path, link: &Path) -> std::io::Result<()> {
        std::os::windows::fs::symlink_file(target, link)
    }

    #[test]
    fn sha1_hash_matches_known_vector() {
        assert_eq!(
            hash_bytes(HashAlgorithm::Sha1, b"abc"),
            "a9993e364706816aba3e25717850c26c9cd0d89d"
        );
    }

    #[test]
    fn sha256_hash_matches_known_vector() {
        assert_eq!(
            hash_bytes(HashAlgorithm::Sha256, b"abc"),
            "ba7816bf8f01cfea414140de5dae2223b00361a396177a9cb410ff61f20015ad"
        );
    }

    #[cfg(feature = "blake3")]
    #[test]
    fn blake3_hash_matches_known_vector() {
        assert_eq!(
            hash_bytes(HashAlgorithm::Blake3, b"abc"),
            "6437b3ac38465133ffb63b75273a8db548c558465d79db03fd359c6cd5bd9d85"
        );
        assert_eq!(HashAlgorithm::Blake3.dir_name(), "blake3");
        assert_eq!(HashAlgorithm::Blake3.hex_len(), 64);
        assert_eq!(
            HashAlgorithm::from_dir_name("blake3"),
            Some(HashAlgorithm::Blake3)
        );
    }

    #[tokio::test]
    async fn ingest_is_idempotent_and_reuses_blobs() {
        let cas = fixture_root("ingest").join("cas");
        let src = fixture_root("ingest").join("dup.jar");
        write_file(src.parent().unwrap(), "dup.jar", b"duplicate jar bytes");

        let first = ingest_file(&cas, &src).await.unwrap();
        let second = ingest_file(&cas, &src).await.unwrap();
        assert_eq!(first.hash, second.hash);
        assert!(!first.already_existed);
        assert!(second.already_existed);
        assert!(blob_path(&cas, &first.hash).is_file());
        std::fs::remove_dir_all(fixture_root("ingest")).ok();
    }

    #[tokio::test]
    async fn sha256_ingest_and_link_use_the_sha256_store() {
        let base = fixture_root("sha256");
        let cas = base.join("cas");
        let src = base.join("source.bin");
        write_file(&base, "source.bin", b"sha256 addressed payload");

        let ingested = ingest_file_with(&cas, &src, HashAlgorithm::Sha256)
            .await
            .unwrap();
        assert_eq!(
            ingested.hash,
            hash_bytes(HashAlgorithm::Sha256, b"sha256 addressed payload")
        );
        let blob = blob_path_with(&cas, HashAlgorithm::Sha256, &ingested.hash);
        assert!(blob.is_file(), "sha256 blob must live in the sha256 store");
        assert!(blob.starts_with(cas.join("sha256")));
        assert!(!blob_path(&cas, &ingested.hash).exists());
        assert_eq!(cas_stats(&cas).unwrap().blob_count, 1);

        let dest = base.join("linked/target.bin");
        let kind = link_or_copy(&blob, &dest).await.unwrap();
        assert!(matches!(
            kind,
            LinkKind::Reflink | LinkKind::Hardlink | LinkKind::Symlink | LinkKind::Copy
        ));
        assert_eq!(
            std::fs::read(&dest).unwrap(),
            b"sha256 addressed payload".to_vec()
        );
        let _ = unlink_or_remove(&base);
    }

    #[cfg(feature = "blake3")]
    #[tokio::test]
    async fn blake3_ingest_uses_the_blake3_store() {
        let base = fixture_root("blake3");
        let cas = base.join("cas");
        let src = base.join("source.bin");
        write_file(&base, "source.bin", b"blake3 addressed payload");

        let ingested = ingest_file_with(&cas, &src, HashAlgorithm::Blake3)
            .await
            .unwrap();
        assert_eq!(
            ingested.hash,
            hash_bytes(HashAlgorithm::Blake3, b"blake3 addressed payload")
        );
        let blob = blob_path_with(&cas, HashAlgorithm::Blake3, &ingested.hash);
        assert!(blob.is_file(), "blake3 blob must live in the blake3 store");
        assert!(blob.starts_with(cas.join("blake3")));
        assert_eq!(cas_stats(&cas).unwrap().blob_count, 1);

        let _ = unlink_or_remove(&base);
    }

    #[tokio::test]
    async fn hardlink_cascade_reports_hardlink() {
        let base = fixture_root("link");
        let blob = base.join("cas/sha1/aa/bbccddee");
        write_file(
            blob.parent().unwrap(),
            blob.file_name().unwrap().to_string_lossy().as_ref(),
            b"blob",
        );
        let dest = base.join("dest.bin");
        let kind = link_or_copy(&blob, &dest).await.unwrap();
        // Reflink is tried first and is a hardlink on filesystems without CoW.
        assert!(matches!(kind, LinkKind::Reflink | LinkKind::Hardlink));
        assert_eq!(std::fs::read(&dest).unwrap(), b"blob");
        std::fs::remove_dir_all(&base).ok();
    }

    #[tokio::test]
    async fn reflink_cascade_falls_back_without_copying() {
        let base = fixture_root("reflink");
        let cas = base.join("cas");
        let src = base.join("source.bin");
        write_file(&base, "source.bin", b"reflink payload");
        let blob = blob_path(&cas, &ingest_file(&cas, &src).await.unwrap().hash);

        let first = base.join("a.bin");
        let kind = link_or_copy(&blob, &first).await.unwrap();
        assert!(
            matches!(kind, LinkKind::Reflink | LinkKind::Hardlink),
            "expected a zero-copy strategy, got {kind:?}"
        );
        assert_eq!(std::fs::read(&first).unwrap(), b"reflink payload");

        // Writes through the linked file never reach the shared blob when the
        // link is a CoW clone.
        if kind == LinkKind::Reflink {
            std::fs::write(&first, b"mutated clone").unwrap();
            assert_eq!(std::fs::read(&blob).unwrap(), b"reflink payload");
        }

        let mut counts = LinkKindCounts::default();
        counts.record(LinkKind::Reflink);
        assert_eq!(counts.reflinks, 1);
        assert_eq!(counts.total(), 1);
        let _ = unlink_or_remove(&base);
    }

    #[tokio::test]
    async fn link_kind_counts_round_trip_and_stay_backwards_compatible() {
        let base = fixture_root("link-kinds");
        std::fs::create_dir_all(&base).unwrap();
        std::fs::write(base.join(LINK_COUNTS_FILE), "1 2 3 4\n").unwrap();
        let legacy = link_kind_counts(&base);
        assert_eq!(
            legacy,
            LinkKindCounts {
                hardlink: 1,
                junction: 2,
                symlink: 3,
                copy: 4,
                reflinks: 0,
            }
        );

        record_link_kind(&base, LinkKind::Reflink);
        assert_eq!(link_kind_counts(&base).reflinks, 1);
        assert_eq!(link_kind_counts(&base).copy, 4);
        std::fs::remove_dir_all(&base).ok();
    }

    #[tokio::test]
    async fn link_or_copy_refuses_existing_dest() {
        let base = fixture_root("exists");
        let blob = base.join("cas/sha1/aa/bb");
        write_file(blob.parent().unwrap(), "bb", b"blob");
        let dest = base.join("dest.bin");
        write_file(dest.parent().unwrap(), "dest.bin", b"occupied");
        assert!(link_or_copy(&blob, &dest).await.is_err());
        std::fs::remove_dir_all(&base).ok();
    }

    #[test]
    fn cross_device_detection_matches_exdev() {
        #[cfg(windows)]
        let code = 17; // ERROR_NOT_SAME_DEVICE
        #[cfg(not(windows))]
        let code = 18; // EXDEV
        assert!(is_cross_device(&std::io::Error::from_raw_os_error(code)));
        assert!(!is_cross_device(&std::io::Error::from_raw_os_error(13)));
    }

    #[cfg(unix)]
    #[tokio::test]
    async fn symlink_fallback_creates_genuine_symlink_across_directories() {
        // Cross-directory symlink step (cascade steps 4–5): this is the step
        // that must win when reflink/hardlink fail with EXDEV across mounts.
        let base = fixture_root("symlink-fallback");
        let blob = base.join("cas/sha1/aa/bbccddee");
        write_file(blob.parent().unwrap(), "bbccddee", b"cross mount payload");
        let dest = base.join("other-instance/mods/mod.jar");

        let (kind, error) = symlink_or_copy(&blob, &dest).await.unwrap();
        assert_eq!(kind, LinkKind::Symlink);
        assert!(error.is_none(), "symlink accepted, no fallback: {error:?}");
        let meta = std::fs::symlink_metadata(&dest).unwrap();
        assert!(
            meta.file_type().is_symlink(),
            "dest must be a genuine symlink"
        );
        assert_eq!(std::fs::read(&dest).unwrap(), b"cross mount payload");
        assert_eq!(std::fs::read(&blob).unwrap(), b"cross mount payload");

        // Exact report accounting for this outcome.
        let mut report = DedupeReport::default();
        report.links_by_kind.record(kind);
        report.deduplicated_files += 1;
        assert_eq!(report.links_by_kind.symlink, 1);
        assert_eq!(report.links_by_kind.total(), 1);
        assert_eq!(report.deduplicated_files, 1);
        let _ = unlink_or_remove(&base);
    }

    #[tokio::test]
    async fn deduplicate_replaces_duplicate_copies_with_links() {
        let base = fixture_root("dedup");
        let cas = base.join("cas");
        let a = base.join("a");
        let b = base.join("b");
        write_file(&a, "dup.bin", b"identical mod bytes");
        write_file(&b, "dup.bin", b"identical mod bytes");

        let report = deduplicate_dirs(&[a.clone(), b.clone()], &cas, Some(&["bin"]))
            .await
            .unwrap();
        assert!(report.scanned_files >= 2);
        assert!(report.deduplicated_files >= 1);
        assert!(report.bytes_reclaimed >= b"identical mod bytes".len() as u64);
        assert_eq!(
            std::fs::read(a.join("dup.bin")).unwrap(),
            b"identical mod bytes"
        );
        assert_eq!(
            std::fs::read(b.join("dup.bin")).unwrap(),
            b"identical mod bytes"
        );
        std::fs::remove_dir_all(&base).ok();
    }

    #[tokio::test]
    async fn deduplicate_skips_files_already_hardlinked_to_the_blob() {
        let base = fixture_root("dedup-skip");
        let cas = base.join("cas");
        let content = b"already linked bytes";
        let hash = hash_bytes(HashAlgorithm::Sha1, content);
        let blob = blob_path(&cas, &hash);
        write_file(
            blob.parent().unwrap(),
            blob.file_name().unwrap().to_string_lossy().as_ref(),
            content,
        );

        // Two instance dirs whose files already resolve to the blob's inode.
        let a_dir = base.join("a");
        let b_dir = base.join("b");
        let a = a_dir.join("dup.bin");
        let b = b_dir.join("dup.bin");
        std::fs::create_dir_all(&a_dir).unwrap();
        std::fs::create_dir_all(&b_dir).unwrap();
        if std::fs::hard_link(&blob, &a).is_err() || std::fs::hard_link(&blob, &b).is_err() {
            let _ = unlink_or_remove(&base);
            return; // filesystem without hardlinks: nothing to resolve
        }

        // Both files carry the blob's (device, inode): resolved in
        // microseconds, never opened, hashed or relinked.
        let report = deduplicate_dirs(&[a_dir, b_dir], &cas, Some(&["bin"]))
            .await
            .unwrap();
        assert_eq!(report.scanned_files, 2);
        assert_eq!(report.already_linked_files, 2);
        assert_eq!(report.deduplicated_files, 0);
        assert_eq!(report.links_by_kind.total(), 0);
        assert_eq!(report.bytes_reclaimed, 0);

        // Re-ingesting a linked file reports the existing blob with zero reads.
        let linked = ingest_file(&cas, &a).await.unwrap();
        assert!(linked.already_existed);
        assert_eq!(linked.hash, hash);
        assert_eq!(std::fs::read(&b).unwrap(), content.to_vec());
        let _ = unlink_or_remove(&base);
    }

    #[tokio::test]
    async fn dedup_keeps_extensioned_symlinks_to_extensionless_cas_blobs() {
        let base = fixture_root("dedup-symlink-litemod");
        let cas = base.join("cas");
        let a = base.join("a");
        let b = base.join("b");
        let payload = b"shared litemod via extensionless cas blob";
        let hash = hash_bytes(HashAlgorithm::Sha1, payload);
        let blob = blob_path(&cas, &hash);
        write_file(
            blob.parent().unwrap(),
            blob.file_name().unwrap().to_str().unwrap(),
            payload,
        );
        std::fs::create_dir_all(&a).unwrap();
        std::fs::create_dir_all(&b).unwrap();
        let linked = a.join("linked.litemod");
        file_symlink(&blob, &linked).unwrap();
        let duplicate = b.join("duplicate.litemod");
        std::fs::write(&duplicate, payload).unwrap();

        let report = deduplicate_dirs(
            &[a.clone(), b.clone()],
            &cas,
            Some(&["jar", "litemod", "zip"]),
        )
        .await
        .unwrap();
        assert_eq!(report.scanned_files, 2, "every .litemod must be scanned");
        assert_eq!(
            report.already_linked_files, 1,
            "symlink to the extensionless CAS blob must be recognized"
        );
        assert_eq!(report.deduplicated_files, 1);
        // The symlink keeps its `.litemod` consumer name and the blob target survives.
        assert!(
            std::fs::symlink_metadata(&linked)
                .unwrap()
                .file_type()
                .is_symlink()
        );
        assert_eq!(
            linked.file_name().and_then(|n| n.to_str()),
            Some("linked.litemod")
        );
        assert_eq!(std::fs::read(&linked).unwrap(), payload);
        assert_eq!(
            duplicate.file_name().and_then(|n| n.to_str()),
            Some("duplicate.litemod")
        );
        assert_eq!(std::fs::read(&duplicate).unwrap(), payload);
        assert!(blob.is_file());
        assert_eq!(std::fs::read(&blob).unwrap(), payload);
        let leftover: Vec<String> = std::fs::read_dir(&b)
            .unwrap()
            .flatten()
            .map(|entry| entry.file_name().to_string_lossy().into_owned())
            .filter(|name| name != "duplicate.litemod")
            .collect();
        assert!(leftover.is_empty(), "temp link cleaned up: {leftover:?}");
        let _ = unlink_or_remove(&base);
    }

    #[tokio::test]
    async fn deduplicate_handles_many_dirs_in_parallel() {
        let base = fixture_root("dedup-parallel");
        let cas = base.join("cas");
        let mut dirs = Vec::new();
        for index in 0..5u8 {
            let dir = base.join(format!("dir{index}"));
            write_file(&dir, "shared.bin", b"shared across every directory");
            write_file(
                &dir,
                &format!("unique{index}.bin"),
                format!("unique payload {index}").as_bytes(),
            );
            dirs.push(dir);
        }

        let report = deduplicate_dirs(&dirs, &cas, Some(&["bin"])).await.unwrap();
        assert_eq!(report.scanned_files, 10);
        assert_eq!(report.deduplicated_files, 4);
        assert_eq!(report.links_by_kind.total(), 4);
        assert!(report.bytes_reclaimed >= 4 * b"shared across every directory".len() as u64);
        assert_eq!(cas_stats(&cas).unwrap().blob_count, 6);

        for (index, dir) in dirs.iter().enumerate() {
            assert_eq!(
                std::fs::read(dir.join("shared.bin")).unwrap(),
                b"shared across every directory"
            );
            assert_eq!(
                std::fs::read(dir.join(format!("unique{index}.bin"))).unwrap(),
                format!("unique payload {index}").as_bytes()
            );
        }
        let _ = unlink_or_remove(&base);
    }

    #[tokio::test]
    async fn gc_removes_only_orphaned_blobs() {
        let base = fixture_root("gc");
        let cas = base.join("cas");
        let active = base.join("active");
        write_file(&active, "kept.bin", b"kept");
        let referenced = ingest_file(&cas, active.join("kept.bin")).await.unwrap();
        let orphan = blob_path(&cas, &format!("ff{}", "0".repeat(38)));
        write_file(
            orphan.parent().unwrap(),
            orphan.file_name().unwrap().to_string_lossy().as_ref(),
            b"orphan",
        );

        let report = cas_garbage_collect_dirs(&cas, std::slice::from_ref(&active))
            .await
            .unwrap();
        assert!(!orphan.exists(), "orphan blob must be removed");
        assert!(
            blob_path(&cas, &referenced.hash).exists(),
            "referenced blob must stay"
        );
        assert_eq!(report.removed_blobs, 1);
        assert!(report.reclaimed_bytes >= 6);
        let _ = unlink_or_remove(&base);
    }

    #[tokio::test]
    async fn gc_refuses_when_active_dir_missing_or_scan_empty() {
        let base = fixture_root("gc-refuse");
        let cas = base.join("cas");
        let active = base.join("active");
        write_file(&active, "kept.bin", b"kept");
        let referenced = ingest_file(&cas, active.join("kept.bin")).await.unwrap();
        let blob = blob_path(&cas, &referenced.hash);

        // Missing/unmounted active dir: refuse, blob survives.
        let missing = base.join("unmounted");
        let err = cas_garbage_collect_dirs(&cas, std::slice::from_ref(&missing))
            .await
            .unwrap_err();
        assert!(matches!(err, CasError::UnsafeGc(_)), "{err:?}");
        assert!(blob.is_file(), "blob must survive a refused GC");

        // Present-but-empty active dir: zero referenced while blobs exist.
        let empty = base.join("empty-active");
        std::fs::create_dir_all(&empty).unwrap();
        let err = cas_garbage_collect_dirs(&cas, std::slice::from_ref(&empty))
            .await
            .unwrap_err();
        assert!(matches!(err, CasError::UnsafeGc(_)), "{err:?}");
        assert!(blob.is_file());

        // The explicit forced override is the only way through.
        let report = cas_garbage_collect_dirs_forced(&cas, std::slice::from_ref(&empty))
            .await
            .unwrap();
        assert_eq!(report.removed_blobs, 1);
        assert!(!blob.exists());
        let _ = unlink_or_remove(&base);
    }

    #[tokio::test]
    async fn gc_keeps_sha256_blobs_referenced_by_their_link() {
        let base = fixture_root("gc-sha256");
        let cas = base.join("cas");
        let active = base.join("active");
        write_file(&active, "kept.bin", b"sha256 kept bytes");
        let ingested = ingest_file_with(&cas, active.join("kept.bin"), HashAlgorithm::Sha256)
            .await
            .unwrap();
        let blob = blob_path_with(&cas, HashAlgorithm::Sha256, &ingested.hash);
        let linked = active.join("linked.bin");
        link_or_copy(&blob, &linked).await.unwrap();

        // `linked.bin` still references the blob (by content or by inode).
        let report = cas_garbage_collect_dirs(&cas, std::slice::from_ref(&active))
            .await
            .unwrap();
        assert_eq!(report.removed_blobs, 0, "referenced sha256 blob must stay");
        assert!(blob.is_file());
        let _ = unlink_or_remove(&base);
    }

    /// Exact empty-content digests per algorithm (verified test vectors).
    fn empty_digest(algorithm: HashAlgorithm) -> &'static str {
        match algorithm {
            HashAlgorithm::Sha1 => "da39a3ee5e6b4b0d3255bfef95601890afd80709",
            HashAlgorithm::Sha256 => {
                "e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855"
            }
            #[cfg(feature = "blake3")]
            HashAlgorithm::Blake3 => {
                "af1349b9f5f9a1a6a0404dea36dcc9499bcb25c9adc112b7cc9a93cae41f3262"
            }
        }
    }

    /// Creates `link` -> `target` stored verbatim. Returns false when the
    /// platform refuses symlink creation (Windows without Developer Mode /
    /// privilege); tests treat that as a documented skip.
    #[cfg(unix)]
    fn create_symlink(target: &Path, link: &Path) -> bool {
        std::os::unix::fs::symlink(target, link).is_ok()
    }

    #[cfg(windows)]
    fn create_symlink(target: &Path, link: &Path) -> bool {
        std::os::windows::fs::symlink_file(target, link).is_ok()
    }

    #[cfg(not(any(unix, windows)))]
    fn create_symlink(_target: &Path, _link: &Path) -> bool {
        false
    }

    /// Directory counterpart of [`create_symlink`].
    #[cfg(unix)]
    fn create_dir_symlink(target: &Path, link: &Path) -> bool {
        std::os::unix::fs::symlink(target, link).is_ok()
    }

    #[cfg(windows)]
    fn create_dir_symlink(target: &Path, link: &Path) -> bool {
        std::os::windows::fs::symlink_dir(target, link).is_ok()
    }

    #[cfg(not(any(unix, windows)))]
    fn create_dir_symlink(_target: &Path, _link: &Path) -> bool {
        false
    }

    #[tokio::test]
    async fn gc_keeps_blob_referenced_by_active_symlink() {
        for algorithm in HashAlgorithm::ALL {
            let base = fixture_root(&format!("gc-symlink-{}", algorithm.dir_name()));
            let cas = base.join("cas");
            let active = base.join("active");
            write_file(&active, "payload.bin", b"symlink referenced payload");
            let ingested = ingest_file_with(&cas, active.join("payload.bin"), algorithm)
                .await
                .unwrap();
            let blob = blob_path_with(&cas, algorithm, &ingested.hash);

            // Replace the payload with a *relative* symlink into the store:
            // GC must resolve it against the link's parent and record the
            // blob hash instead of dropping the reference.
            std::fs::remove_file(active.join("payload.bin")).unwrap();
            let relative = PathBuf::from("..")
                .join("cas")
                .join(algorithm.dir_name())
                .join(&ingested.hash[..2])
                .join(&ingested.hash[2..]);
            if !create_symlink(&relative, &active.join("payload.bin")) {
                let _ = unlink_or_remove(&base);
                continue;
            }

            let report =
                cas_garbage_collect_dirs_with(&cas, std::slice::from_ref(&active), algorithm)
                    .await
                    .unwrap();
            assert!(
                blob.is_file(),
                "{algorithm:?}: symlink-referenced blob must survive GC"
            );
            assert_eq!(
                report.removed_blobs, 0,
                "{algorithm:?}: a referenced blob must never be collected"
            );
            let _ = unlink_or_remove(&base);
        }
    }

    #[tokio::test]
    async fn gc_keeps_empty_blob_referenced_by_empty_files() {
        for algorithm in HashAlgorithm::ALL {
            assert_eq!(hash_bytes(algorithm, b""), empty_digest(algorithm));
            for variant in ["regular", "hardlink", "symlink"] {
                let base = fixture_root(&format!("gc-empty-{variant}-{}", algorithm.dir_name()));
                let cas = base.join("cas");
                let active = base.join("active");
                let source = base.join("source.bin");
                write_file(&base, "source.bin", b"");
                let ingested = ingest_file_with(&cas, &source, algorithm).await.unwrap();
                assert_eq!(ingested.hash, empty_digest(algorithm));
                let blob = blob_path_with(&cas, algorithm, &ingested.hash);
                assert!(
                    blob.is_file() && std::fs::metadata(&blob).unwrap().len() == 0,
                    "{algorithm:?}: empty blob must exist before GC"
                );
                std::fs::create_dir_all(&active).unwrap();
                match variant {
                    "regular" => write_file(&active, "empty.bin", b""),
                    "hardlink" => {
                        std::fs::hard_link(&blob, active.join("empty.bin")).unwrap();
                    }
                    _ => {
                        let relative = PathBuf::from("..")
                            .join("cas")
                            .join(algorithm.dir_name())
                            .join(&ingested.hash[..2])
                            .join(&ingested.hash[2..]);
                        if !create_symlink(&relative, &active.join("empty.bin")) {
                            let _ = unlink_or_remove(&base);
                            continue;
                        }
                    }
                }

                let report =
                    cas_garbage_collect_dirs_with(&cas, std::slice::from_ref(&active), algorithm)
                        .await
                        .unwrap();
                assert!(
                    blob.is_file(),
                    "{algorithm:?}/{variant}: referenced empty blob must survive GC"
                );
                assert_eq!(
                    report.removed_blobs, 0,
                    "{algorithm:?}/{variant}: referenced empty blob collected"
                );
                let _ = unlink_or_remove(&base);
            }
        }
    }

    #[tokio::test]
    async fn gc_collects_unreferenced_empty_blob() {
        for algorithm in HashAlgorithm::ALL {
            let base = fixture_root(&format!("gc-empty-orphan-{}", algorithm.dir_name()));
            let cas = base.join("cas");
            let active = base.join("active");
            write_file(&active, "kept.bin", b"kept referencing payload");
            let kept = ingest_file_with(&cas, active.join("kept.bin"), algorithm)
                .await
                .unwrap();
            let kept_blob = blob_path_with(&cas, algorithm, &kept.hash);
            let empty_blob = blob_path_with(&cas, algorithm, empty_digest(algorithm));
            write_file(
                empty_blob.parent().unwrap(),
                empty_blob.file_name().unwrap().to_str().unwrap(),
                b"",
            );

            let report =
                cas_garbage_collect_dirs_with(&cas, std::slice::from_ref(&active), algorithm)
                    .await
                    .unwrap();
            assert!(
                !empty_blob.exists(),
                "{algorithm:?}: unreferenced empty blob must be collected"
            );
            assert!(kept_blob.is_file(), "{algorithm:?}: kept blob must stay");
            assert_eq!(report.removed_blobs, 1);
            let _ = unlink_or_remove(&base);
        }
    }

    #[tokio::test]
    async fn gc_refuses_when_only_empty_references_found_but_blobs_would_go() {
        // A stray 0-byte file must not make an incomplete scan look complete:
        // while non-empty blobs would be deleted, non-forced GC refuses.
        // The forced variant then collects only the true orphan.
        for algorithm in HashAlgorithm::ALL {
            let base = fixture_root(&format!("gc-empty-guard-{}", algorithm.dir_name()));
            let cas = base.join("cas");
            let active = base.join("active");
            write_file(&active, "empty.bin", b"");
            let source = base.join("source.bin");
            write_file(&base, "source.bin", b"");
            let empty = ingest_file_with(&cas, &source, algorithm).await.unwrap();
            let empty_blob = blob_path_with(&cas, algorithm, &empty.hash);
            let orphan_hash = hash_bytes(algorithm, b"orphan payload");
            let orphan_blob = blob_path_with(&cas, algorithm, &orphan_hash);
            write_file(
                orphan_blob.parent().unwrap(),
                orphan_blob.file_name().unwrap().to_str().unwrap(),
                b"orphan payload",
            );

            let err = cas_garbage_collect_dirs_with(&cas, std::slice::from_ref(&active), algorithm)
                .await
                .unwrap_err();
            assert!(
                matches!(err, CasError::UnsafeGc(_)),
                "{algorithm:?}: {err:?}"
            );
            assert!(
                empty_blob.is_file(),
                "{algorithm:?}: empty blob must survive"
            );
            assert!(
                orphan_blob.is_file(),
                "{algorithm:?}: orphan must survive refusal"
            );

            let report = cas_garbage_collect_dirs_forced(&cas, std::slice::from_ref(&active))
                .await
                .unwrap();
            assert_eq!(report.removed_blobs, 1, "{algorithm:?}");
            assert!(
                !orphan_blob.exists(),
                "{algorithm:?}: forced GC collects orphan"
            );
            assert!(
                empty_blob.is_file(),
                "{algorithm:?}: forced GC keeps empty blob"
            );
            let _ = unlink_or_remove(&base);
        }
    }

    #[tokio::test]
    async fn gc_keeps_blob_referenced_inside_nested_symlinked_dir() {
        for algorithm in HashAlgorithm::ALL {
            let base = fixture_root(&format!("gc-dirlink-{}", algorithm.dir_name()));
            let cas = base.join("cas");
            let active = base.join("active");
            let outside = base.join("outside");
            write_file(&outside, "shared.bin", b"nested dirlink payload");
            let ingested = ingest_file_with(&cas, outside.join("shared.bin"), algorithm)
                .await
                .unwrap();
            let blob = blob_path_with(&cas, algorithm, &ingested.hash);
            std::fs::create_dir_all(&active).unwrap();
            // `PathBuf::join` (not a "/"-joined literal): Windows rejects
            // forward-slash relative symlink targets as unresolvable.
            let relative = PathBuf::from("..").join("outside");
            if !create_dir_symlink(&relative, &active.join("linkdir")) {
                let _ = unlink_or_remove(&base);
                continue;
            }

            let report =
                cas_garbage_collect_dirs_with(&cas, std::slice::from_ref(&active), algorithm)
                    .await
                    .unwrap();
            assert!(
                blob.is_file(),
                "{algorithm:?}: blob referenced only inside a nested symlinked dir must survive"
            );
            assert_eq!(report.removed_blobs, 0, "{algorithm:?}");
            let _ = unlink_or_remove(&base);
        }
    }

    #[tokio::test]
    async fn gc_symlinked_dir_loop_terminates() {
        for algorithm in HashAlgorithm::ALL {
            let base = fixture_root(&format!("gc-dirloop-{}", algorithm.dir_name()));
            let cas = base.join("cas");
            let active = base.join("active");
            write_file(&active, "kept.bin", b"loop referenced payload");
            let ingested = ingest_file_with(&cas, active.join("kept.bin"), algorithm)
                .await
                .unwrap();
            let blob = blob_path_with(&cas, algorithm, &ingested.hash);
            let sub = active.join("sub");
            std::fs::create_dir_all(&sub).unwrap();
            if !create_dir_symlink(Path::new(".."), &sub.join("loop")) {
                let _ = unlink_or_remove(&base);
                continue;
            }

            // `active/sub/loop` points back at `active`: the scan must
            // terminate (visited canonical dirs) and keep the blob.
            let report =
                cas_garbage_collect_dirs_with(&cas, std::slice::from_ref(&active), algorithm)
                    .await
                    .unwrap();
            assert!(blob.is_file(), "{algorithm:?}: blob must survive loop scan");
            assert_eq!(report.removed_blobs, 0, "{algorithm:?}");
            let _ = unlink_or_remove(&base);
        }
    }

    #[cfg(unix)]
    #[tokio::test]
    async fn gc_aborts_on_unreadable_reference_dir() {
        use std::os::unix::fs::PermissionsExt;

        let base = fixture_root("gc-unreadable");
        let cas = base.join("cas");
        let active = base.join("active");
        let locked = active.join("locked");
        write_file(&active, "kept.bin", b"kept payload");
        let kept = ingest_file_with(&cas, active.join("kept.bin"), HashAlgorithm::Sha1)
            .await
            .unwrap();
        let kept_blob = blob_path_with(&cas, HashAlgorithm::Sha1, &kept.hash);
        // This blob is referenced only from the directory that becomes
        // unreadable: if GC skipped the branch it would collect the blob.
        write_file(&locked, "inside.bin", b"hidden payload");
        let hidden = ingest_file_with(&cas, locked.join("inside.bin"), HashAlgorithm::Sha1)
            .await
            .unwrap();
        let hidden_blob = blob_path_with(&cas, HashAlgorithm::Sha1, &hidden.hash);
        std::fs::set_permissions(&locked, std::fs::Permissions::from_mode(0o000)).unwrap();

        // Root (and some filesystems) bypass permission checks; then there is
        // no unreadable branch to test.
        let enforced = std::fs::read_dir(&locked).is_err();
        let result = cas_garbage_collect_dirs(&cas, std::slice::from_ref(&active)).await;
        let _ = std::fs::set_permissions(&locked, std::fs::Permissions::from_mode(0o755));

        if !enforced {
            let _ = unlink_or_remove(&base);
            return;
        }
        let err = result.expect_err("GC must abort when a reference dir is unreadable");
        match &err {
            CasError::Io(io) => assert_eq!(io.kind(), std::io::ErrorKind::PermissionDenied),
            other => panic!("expected an io/permission error, got {other:?}"),
        }
        assert!(
            kept_blob.is_file(),
            "readable references must survive an aborted scan"
        );
        assert!(
            hidden_blob.is_file(),
            "GC must not delete blobs that may be referenced by an unreadable branch"
        );
        let _ = unlink_or_remove(&base);
    }

    #[tokio::test]
    async fn deleting_instance_leaves_cas_blob_intact() {
        // Spaces + Unicode in every path component: no cmd quoting issues.
        let base = fixture_root("safe-unlink").join("library with spaces – ü");
        let cas = base.join("cas");
        let source = base.join("source mod.jar");
        write_file(&base, "source mod.jar", b"shared blob bytes");
        let ingested = ingest_file(&cas, &source).await.unwrap();
        let blob = blob_path(&cas, &ingested.hash);

        let instance = base.join("instance/minecraft/mods");
        std::fs::create_dir_all(&instance).unwrap();
        let linked = instance.join("linked mod.jar");
        let kind = link_or_copy(&blob, &linked).await.unwrap();
        assert_eq!(std::fs::read(&linked).unwrap(), b"shared blob bytes");

        // Removing the whole instance tree must unlink the leaf only.
        unlink_or_remove(instance.parent().unwrap().parent().unwrap()).unwrap();
        assert!(
            blob.is_file(),
            "{kind:?}: shared blob survived instance delete"
        );
        assert_eq!(std::fs::read(&blob).unwrap(), b"shared blob bytes");
        assert_eq!(cas_stats(&cas).unwrap().blob_count, 1);
        let _ = unlink_or_remove(&base);
    }

    #[cfg(unix)]
    #[tokio::test]
    async fn unlink_symlink_never_touches_its_target() {
        let base = fixture_root("symlink-unlink");
        let blob = base.join("cas/sha1/aa/bbccddee");
        let blob_parent = blob.parent().unwrap();
        write_file(blob_parent, "bbccddee", b"protected");
        let link = base.join("instance/mod.jar");
        write_file(&base.join("instance"), "mod.jar", b"temporary");
        std::fs::remove_file(&link).unwrap();
        std::os::unix::fs::symlink(&blob, &link).unwrap();
        assert!(is_link(&link));

        unlink_or_remove(&link).unwrap();
        assert!(!link.exists());
        assert_eq!(std::fs::read(&blob).unwrap(), b"protected");

        // A dangling symlink occupies the path: never write through it.
        let dangling = base.join("dangling.jar");
        std::os::unix::fs::symlink(base.join("missing-target"), &dangling).unwrap();
        assert!(matches!(
            link_or_copy(&blob, &dangling).await,
            Err(CasError::DestinationExists(_))
        ));
        assert!(!base.join("missing-target").exists());
        let _ = unlink_or_remove(&base);
    }

    #[cfg(windows)]
    #[tokio::test]
    async fn unlink_junction_never_touches_shared_directory() {
        let base = fixture_root("junction-unlink");
        let target = base.join("shared assets");
        write_file(&target, "texture.png", b"shared asset");
        let junction = base.join("instance with spaces/assets");
        std::fs::create_dir_all(junction.parent().unwrap()).unwrap();

        create_directory_junction(&target, &junction).unwrap();
        assert!(is_link(&junction));
        assert_eq!(
            std::fs::read(junction.join("texture.png")).unwrap(),
            b"shared asset"
        );

        // Deleting the instance leaves the shared directory 100% intact.
        unlink_or_remove(junction.parent().unwrap()).unwrap();
        assert!(!junction.exists());
        assert_eq!(
            std::fs::read(target.join("texture.png")).unwrap(),
            b"shared asset"
        );
        let _ = unlink_or_remove(&base);
    }

    #[tokio::test]
    async fn sha256_dedup_with_options_and_gc_with_isolate_sha256_store() {
        let base = fixture_root("sha256-dedup-gc");
        let cas = base.join("cas");
        let a = base.join("a");
        let b = base.join("b");
        write_file(&a, "model.bin", b"shared sha256 model");
        write_file(&b, "model.bin", b"shared sha256 model");

        let report = deduplicate_dirs_with_options(
            &[a.clone(), b.clone()],
            &cas,
            Some(&["bin"]),
            DedupeOptions {
                algorithm: HashAlgorithm::Sha256,
                max_concurrency: Some(2),
            },
        )
        .await
        .unwrap();
        assert_eq!(report.scanned_files, 2);
        assert_eq!(report.deduplicated_files, 1);

        let sha1_orphan = blob_path(&cas, &format!("aa{}", "0".repeat(38)));
        let sha256_orphan = blob_path_with(
            &cas,
            HashAlgorithm::Sha256,
            &format!("bb{}", "0".repeat(62)),
        );
        write_file(
            sha1_orphan.parent().unwrap(),
            sha1_orphan.file_name().unwrap().to_str().unwrap(),
            b"sha1 orphan",
        );
        write_file(
            sha256_orphan.parent().unwrap(),
            sha256_orphan.file_name().unwrap().to_str().unwrap(),
            b"sha256 orphan",
        );

        let gc = cas_garbage_collect_dirs_with(&cas, &[a, b], HashAlgorithm::Sha256)
            .await
            .unwrap();
        assert_eq!(gc.removed_blobs, 1);
        assert!(!sha256_orphan.exists(), "sha256 orphan must be collected");
        assert!(sha1_orphan.exists(), "sha1 store must remain untouched");
        let _ = unlink_or_remove(&base);
    }

    #[cfg(unix)]
    #[tokio::test]
    async fn unix_dev_ino_zero_hash_skip_avoids_reading_already_linked_files() {
        use std::os::unix::fs::MetadataExt;

        let base = fixture_root("unix-dev-ino-skip");
        let cas = base.join("cas");
        let active = base.join("active");
        let payload = b"zero hash unix dev ino payload";
        let hash = hash_bytes(HashAlgorithm::Sha256, payload);
        let blob = blob_path_with(&cas, HashAlgorithm::Sha256, &hash);
        write_file(
            blob.parent().unwrap(),
            blob.file_name().unwrap().to_str().unwrap(),
            payload,
        );
        std::fs::create_dir_all(&active).unwrap();
        let linked = active.join("asset.bin");
        std::fs::hard_link(&blob, &linked).unwrap();

        let blob_meta = std::fs::metadata(&blob).unwrap();
        let link_meta = std::fs::metadata(&linked).unwrap();
        assert_eq!(
            (blob_meta.dev(), blob_meta.ino()),
            (link_meta.dev(), link_meta.ino())
        );

        let report = deduplicate_dirs_with(&[active], &cas, Some(&["bin"]), HashAlgorithm::Sha256)
            .await
            .unwrap();
        assert_eq!(report.scanned_files, 1);
        assert_eq!(report.already_linked_files, 1);
        assert_eq!(report.deduplicated_files, 0);
        let _ = unlink_or_remove(&base);
    }

    #[test]
    fn reference_metadata_only_skips_not_found() {
        let missing = std::io::Error::from(std::io::ErrorKind::NotFound);
        assert!(reference_metadata(Err(missing)).unwrap().is_none());

        let denied = std::io::Error::from(std::io::ErrorKind::PermissionDenied);
        let error = reference_metadata(Err(denied)).unwrap_err();
        assert_eq!(error.kind(), std::io::ErrorKind::PermissionDenied);
    }

    #[test]
    fn cas_lock_serializes_holders_and_releases_on_drop() {
        let base = fixture_root("cas-lock");
        let cas = base.join("cas");
        let first = acquire_cas_lock_blocking(&cas).expect("first lock guard");
        assert!(cas.join(CAS_LOCK_FILE).is_file());

        let (tx, rx) = std::sync::mpsc::channel();
        let second_root = cas.clone();
        let waiter = std::thread::spawn(move || {
            let guard = acquire_cas_lock_blocking(&second_root).expect("second lock guard");
            tx.send(()).expect("signal lock acquisition");
            drop(guard);
        });

        assert!(
            matches!(
                rx.recv_timeout(std::time::Duration::from_millis(150)),
                Err(std::sync::mpsc::RecvTimeoutError::Timeout)
            ),
            "second holder must block while the first guard is alive"
        );
        drop(first);
        rx.recv_timeout(std::time::Duration::from_secs(5))
            .expect("second holder acquires after release");
        waiter.join().expect("lock waiter thread");
        let _ = unlink_or_remove(&base);
    }

    #[tokio::test]
    async fn publish_failure_preserves_original_consumer_file() {
        let base = fixture_root("publish-fail");
        let blob = base.join("blob.bin");
        write_file(&base, "blob.bin", b"replacement blob bytes");
        let dest = base.join("consumer.jar");
        let original = b"original consumer bytes";
        std::fs::write(&dest, original).unwrap();
        let tmp_link = temp_sibling(&dest, "tw-cas-link");
        std::fs::write(&tmp_link, b"staged replacement").unwrap();

        let error = publish_replacement(&blob, &tmp_link, &dest, |_from, _to| async move {
            Err::<(), std::io::Error>(std::io::Error::other("publish blocked"))
        })
        .await
        .expect_err("forced publish failure must surface");
        assert_eq!(error.kind(), std::io::ErrorKind::Other);
        assert_eq!(
            std::fs::read(&dest).unwrap(),
            original,
            "consumer file must remain intact until an atomic rename succeeds"
        );
        assert_eq!(std::fs::read(&blob).unwrap(), b"replacement blob bytes");
        assert!(!tmp_link.exists(), "staged link must be cleaned up");
        let leftover: Vec<String> = std::fs::read_dir(&base)
            .unwrap()
            .flatten()
            .map(|entry| entry.file_name().to_string_lossy().into_owned())
            .filter(|name| name.contains("tw-cas-"))
            .collect();
        assert!(leftover.is_empty(), "temp files cleaned up: {leftover:?}");
        let _ = unlink_or_remove(&base);
    }

    #[tokio::test]
    async fn publish_falls_back_to_second_temp_copy_and_atomic_swap() {
        let base = fixture_root("publish-second-temp");
        let blob = base.join("blob.bin");
        write_file(&base, "blob.bin", b"replacement blob bytes");
        let dest = base.join("consumer.jar");
        std::fs::write(&dest, b"original consumer bytes").unwrap();
        let tmp_link = temp_sibling(&dest, "tw-cas-link");
        std::fs::write(&tmp_link, b"staged link").unwrap();

        let mut attempts = 0u32;
        publish_replacement(&blob, &tmp_link, &dest, |from, to| {
            attempts += 1;
            let refuse = attempts == 1;
            async move {
                if refuse {
                    Err(std::io::Error::other("link rename refused"))
                } else {
                    tokio::fs::rename(&from, &to).await
                }
            }
        })
        .await
        .expect("second regular-file temp must publish atomically");
        assert_eq!(attempts, 2);
        assert_eq!(std::fs::read(&dest).unwrap(), b"replacement blob bytes");
        assert!(!tmp_link.exists(), "staged link must be cleaned up");
        let leftover: Vec<String> = std::fs::read_dir(&base)
            .unwrap()
            .flatten()
            .map(|entry| entry.file_name().to_string_lossy().into_owned())
            .filter(|name| name.contains("tw-cas-"))
            .collect();
        assert!(leftover.is_empty(), "temp files cleaned up: {leftover:?}");
        let _ = unlink_or_remove(&base);
    }
}
