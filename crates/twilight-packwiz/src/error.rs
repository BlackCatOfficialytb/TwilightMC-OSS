/// Errors from Packwiz export or import.
#[derive(Debug, thiserror::Error)]
pub enum PackwizError {
    #[error("io error: {0}")]
    Io(#[from] std::io::Error),
    #[error("invalid Packwiz file: {0}")]
    Format(String),
    #[error("unsafe Packwiz path {0:?}")]
    UnsafePath(String),
    #[error("hash mismatch for {path}: expected {expected}, got {actual}")]
    HashMismatch {
        path: String,
        expected: String,
        actual: String,
    },
    #[error("download failed for {url}: {reason}")]
    Download { url: String, reason: String },
    #[error("blocked by safety check: {0}")]
    SafetyBlocked(String),
    #[error("missing value: {0}")]
    Missing(String),
}

impl PackwizError {
    pub(crate) fn format(msg: impl Into<String>) -> Self {
        Self::Format(msg.into())
    }
}
