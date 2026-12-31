//! Dev-mode gated localhost debug protocol.
//!
//! Binds only to 127.0.0.1, exposes read-only JSON diagnostics, strictly
//! allowlisted GUI-editable write endpoints, a typed GUI-control bridge
//! (`control_gui`, zero `eval`), and an MCP Streamable HTTP endpoint. Nothing
//! here is available unless dev mode is on and the relevant endpoint is
//! enabled. Write scopes and `control_gui` ALWAYS require a valid configured
//! API key. API keys and debug config secrets are redacted from trace/log
//! exports.

use std::collections::{HashMap, VecDeque};
use std::io;
use std::path::PathBuf;
use std::sync::atomic::{AtomicBool, AtomicU64, Ordering};
use std::sync::{Arc, Mutex};
use std::time::{Duration, Instant, SystemTime, UNIX_EPOCH};

use serde::{Deserialize, Serialize};
use tauri::{AppHandle, Emitter, Manager};
use tokio::io::{AsyncReadExt, AsyncWriteExt};
use tokio::net::{TcpListener, TcpStream};
use tokio::sync::oneshot;
use tokio_rustls::TlsAcceptor;

use crate::accounts::{DebugPermissions, Settings, load_settings, save_settings, settings_path};

pub(crate) const MAX_EVENTS: usize = 500;
const REDACTED: &str = "********";
const DEFAULT_HTTP_PORT: u16 = 28445;
const DEFAULT_MCP_PORT: u16 = 28446;

#[derive(Debug, Clone, Serialize, Deserialize, PartialEq, Eq)]
#[serde(rename_all = "camelCase")]
pub struct DebugEvent {
    pub seq: u64,
    pub timestamp_ms: u64,
    pub kind: String,
    pub source: String,
    pub summary: String,
    #[serde(skip_serializing_if = "Option::is_none")]
    pub duration_ms: Option<u64>,
}

#[derive(Default)]
struct DebugState {
    events: VecDeque<DebugEvent>,
    next_seq: u64,
}

#[derive(Clone)]
pub struct DebugTrace {
    inner: Arc<Mutex<DebugState>>,
}

impl Default for DebugTrace {
    fn default() -> Self {
        Self {
            inner: Arc::new(Mutex::new(DebugState::default())),
        }
    }
}

impl DebugTrace {
    pub fn record(
        &self,
        kind: impl Into<String>,
        source: impl Into<String>,
        summary: impl Into<String>,
        duration_ms: Option<u64>,
    ) -> DebugEvent {
        let mut guard = match self.inner.lock() {
            Ok(g) => g,
            Err(p) => p.into_inner(),
        };
        guard.next_seq = guard.next_seq.saturating_add(1);
        let event = DebugEvent {
            seq: guard.next_seq,
            timestamp_ms: now_ms(),
            kind: kind.into(),
            source: redact_text(&source.into()),
            summary: redact_text(&summary.into()),
            duration_ms,
        };
        guard.events.push_back(event.clone());
        while guard.events.len() > MAX_EVENTS {
            guard.events.pop_front();
        }
        event
    }

    pub fn since(&self, since: u64) -> Vec<DebugEvent> {
        let guard = match self.inner.lock() {
            Ok(g) => g,
            Err(p) => p.into_inner(),
        };
        guard
            .events
            .iter()
            .filter(|e| e.seq > since)
            .cloned()
            .collect()
    }

    pub fn snapshot(&self) -> Vec<DebugEvent> {
        self.since(0)
    }
}

#[derive(Debug)]
struct EndpointHandle {
    shutdown: Arc<AtomicBool>,
    join: Option<tauri::async_runtime::JoinHandle<()>>,
    port: u16,
    tls: bool,
}

#[derive(Default)]
pub struct DebugServer {
    http: Mutex<Option<EndpointHandle>>,
    mcp: Mutex<Option<EndpointHandle>>,
}

#[derive(Default)]
pub struct GuiActionState {
    pending: Mutex<HashMap<String, oneshot::Sender<Result<serde_json::Value, String>>>>,
    seq: AtomicU64,
}

impl DebugServer {
    #[allow(dead_code)]
    pub fn stop_all(&self) {
        self.stop_http();
        self.stop_mcp();
    }
    pub fn stop_http(&self) {
        stop_handle(&self.http);
    }
    pub fn stop_mcp(&self) {
        stop_handle(&self.mcp);
    }
}

fn stop_handle(slot: &Mutex<Option<EndpointHandle>>) {
    let mut guard = match slot.lock() {
        Ok(g) => g,
        Err(p) => p.into_inner(),
    };
    if let Some(mut handle) = guard.take() {
        handle.shutdown.store(true, Ordering::SeqCst);
        let _ = std::net::TcpStream::connect(("127.0.0.1", handle.port));
        if let Some(join) = handle.join.take() {
            join.abort();
        }
    }
}

pub fn trace(app: &AppHandle) -> DebugTrace {
    app.state::<DebugTrace>().inner().clone()
}

#[derive(Debug, Clone)]
struct RuntimeConfig {
    dev_mode: bool,
    http_enabled: bool,
    http_port: u16,
    http_tls: bool,
    mcp_enabled: bool,
    mcp_port: u16,
    api_key: Option<String>,
    require_api_key: bool,
    permissions: DebugPermissions,
}

impl RuntimeConfig {
    fn from_settings(settings: &crate::accounts::Settings) -> Self {
        let http_port = if settings.debug_http_port == 0 {
            DEFAULT_HTTP_PORT
        } else {
            settings.debug_http_port
        };
        let mcp_port = if settings.debug_mcp_port == 0 {
            DEFAULT_MCP_PORT
        } else {
            settings.debug_mcp_port
        };
        let http_enabled = settings.debug_http_enabled || settings.debug_protocol_enabled;
        let migrated_http_port = if settings.debug_http_enabled {
            http_port
        } else if settings.debug_protocol_enabled {
            if settings.debug_protocol_port == 0 {
                DEFAULT_HTTP_PORT
            } else {
                settings.debug_protocol_port
            }
        } else {
            http_port
        };
        Self {
            dev_mode: settings.dev_mode,
            http_enabled,
            http_port: migrated_http_port,
            http_tls: settings.debug_http_tls,
            mcp_enabled: settings.debug_mcp_enabled,
            mcp_port,
            api_key: settings
                .debug_api_key
                .as_deref()
                .map(str::trim)
                .filter(|s| !s.is_empty())
                .map(ToOwned::to_owned),
            require_api_key: settings.debug_require_api_key,
            permissions: settings.debug_permissions,
        }
    }
    fn http_active(&self) -> bool {
        self.dev_mode && self.http_enabled
    }
    fn mcp_active(&self) -> bool {
        self.dev_mode && self.mcp_enabled
    }
}

pub async fn sync_server(app: &AppHandle) {
    let settings = load_settings(&settings_path(app).await.unwrap_or_default()).await;
    let cfg = RuntimeConfig::from_settings(&settings);
    let srv = app.state::<DebugServer>();

    if !cfg.http_active() {
        srv.stop_http();
    } else if let Err(error) = ensure_endpoint(
        app,
        &srv.http,
        EndpointKind::Http,
        cfg.http_port,
        cfg.http_tls,
    )
    .await
    {
        trace(app).record("ipc_err", "debug_protocol", format!("http: {error}"), None);
        srv.stop_http();
    }

    if !cfg.mcp_active() {
        srv.stop_mcp();
    } else if let Err(error) =
        ensure_endpoint(app, &srv.mcp, EndpointKind::Mcp, cfg.mcp_port, true).await
    {
        trace(app).record("ipc_err", "debug_protocol", format!("mcp: {error}"), None);
        srv.stop_mcp();
    }
}

#[derive(Clone, Copy, Debug, PartialEq, Eq)]
enum EndpointKind {
    Http,
    Mcp,
}

async fn ensure_endpoint(
    app: &AppHandle,
    slot: &Mutex<Option<EndpointHandle>>,
    kind: EndpointKind,
    port: u16,
    tls: bool,
) -> Result<(), String> {
    let needs_restart = {
        let guard = match slot.lock() {
            Ok(g) => g,
            Err(p) => p.into_inner(),
        };
        match guard.as_ref() {
            Some(existing) => {
                existing.port != port
                    || existing.tls != tls
                    || existing.shutdown.load(Ordering::SeqCst)
            }
            None => true,
        }
    };
    if !needs_restart {
        return Ok(());
    }
    stop_handle(slot);

    let listener = TcpListener::bind(("127.0.0.1", port))
        .await
        .map_err(|e| format!("could not bind 127.0.0.1:{port}: {e}"))?;
    let tls_acceptor = if tls {
        Some(build_tls_acceptor(app).await?)
    } else {
        None
    };
    let shutdown = Arc::new(AtomicBool::new(false));
    let shutdown_task = shutdown.clone();
    let app_clone = app.clone();
    let join = tauri::async_runtime::spawn(async move {
        run_server(listener, tls_acceptor, app_clone, kind, shutdown_task).await;
    });
    let mut guard = match slot.lock() {
        Ok(g) => g,
        Err(p) => p.into_inner(),
    };
    *guard = Some(EndpointHandle {
        shutdown,
        join: Some(join),
        port,
        tls,
    });
    Ok(())
}

async fn build_tls_acceptor(app: &AppHandle) -> Result<TlsAcceptor, String> {
    let cert_dir = tls_dir(app).await?;
    tokio::fs::create_dir_all(&cert_dir)
        .await
        .map_err(|e| e.to_string())?;
    let cert_path = cert_dir.join("cert.pem");
    let key_path = cert_dir.join("key.pem");
    if !cert_path.exists() || !key_path.exists() {
        let cert = rcgen::generate_simple_self_signed(vec![
            "localhost".to_owned(),
            "127.0.0.1".to_owned(),
        ])
        .map_err(|e| format!("failed to generate debug TLS cert: {e}"))?;
        tokio::fs::write(&cert_path, cert.cert.pem())
            .await
            .map_err(|e| e.to_string())?;
        tokio::fs::write(&key_path, cert.key_pair.serialize_pem())
            .await
            .map_err(|e| e.to_string())?;
    }
    let cert_pem = tokio::fs::read(&cert_path)
        .await
        .map_err(|e| e.to_string())?;
    let key_pem = tokio::fs::read(&key_path)
        .await
        .map_err(|e| e.to_string())?;
    let mut cert_reader = std::io::Cursor::new(cert_pem);
    let certs = rustls_pemfile::certs(&mut cert_reader)
        .collect::<Result<Vec<_>, _>>()
        .map_err(|e| format!("invalid debug cert: {e}"))?;
    let mut key_reader = std::io::Cursor::new(key_pem);
    let key = rustls_pemfile::private_key(&mut key_reader)
        .map_err(|e| format!("invalid debug key: {e}"))?
        .ok_or_else(|| "debug TLS key missing".to_owned())?;
    let mut config = tokio_rustls::rustls::ServerConfig::builder()
        .with_no_client_auth()
        .with_single_cert(certs, key)
        .map_err(|e| format!("invalid debug TLS config: {e}"))?;
    config.alpn_protocols = vec![b"http/1.1".to_vec()];
    Ok(TlsAcceptor::from(Arc::new(config)))
}

async fn tls_dir(app: &AppHandle) -> Result<PathBuf, String> {
    let dir = app.path().app_data_dir().map_err(|e| e.to_string())?;
    Ok(dir.join("debug-tls"))
}

async fn run_server(
    listener: TcpListener,
    tls_acceptor: Option<TlsAcceptor>,
    app: AppHandle,
    kind: EndpointKind,
    shutdown: Arc<AtomicBool>,
) {
    loop {
        if shutdown.load(Ordering::SeqCst) {
            break;
        }
        let accept = tokio::time::timeout(Duration::from_millis(250), listener.accept()).await;
        let (stream, _) = match accept {
            Ok(Ok(pair)) => pair,
            Ok(Err(_)) => {
                tokio::time::sleep(Duration::from_millis(50)).await;
                continue;
            }
            Err(_) => continue,
        };
        if shutdown.load(Ordering::SeqCst) {
            break;
        }
        let app_clone = app.clone();
        let tls_acceptor = tls_acceptor.clone();
        tauri::async_runtime::spawn(async move {
            let _ = handle_stream(stream, tls_acceptor, app_clone, kind).await;
        });
    }
}

async fn handle_stream(
    stream: TcpStream,
    tls_acceptor: Option<TlsAcceptor>,
    app: AppHandle,
    kind: EndpointKind,
) -> io::Result<()> {
    if let Some(acceptor) = tls_acceptor {
        match acceptor.accept(stream).await {
            Ok(tls_stream) => handle_connection(tls_stream, app, kind).await,
            Err(err) => Err(io::Error::other(err.to_string())),
        }
    } else {
        handle_connection(stream, app, kind).await
    }
}

#[derive(Debug)]
struct HttpRequest {
    method: String,
    path: String,
    query: String,
    headers: Vec<(String, String)>,
    body: Vec<u8>,
}

async fn handle_connection<S>(mut stream: S, app: AppHandle, kind: EndpointKind) -> io::Result<()>
where
    S: AsyncReadExt + AsyncWriteExt + Unpin,
{
    let request = match read_http_request(&mut stream).await {
        Ok(req) => req,
        Err(err) => {
            let _ = write_http_response(
                &mut stream,
                400,
                "application/json",
                format!("{{\"error\":\"{}\"}}", json_escape(&err.to_string())).as_bytes(),
                &[],
            )
            .await;
            return Ok(());
        }
    };
    let settings = load_settings(&settings_path(&app).await.unwrap_or_default()).await;
    let cfg = RuntimeConfig::from_settings(&settings);
    // DNS-rebinding / browser-CSRF gate (P2-5): every transport (HTTP,
    // HTTPS, MCP) must arrive with a loopback Host for this endpoint's port
    // and no cross-origin browser Origin.
    let bound_port = match kind {
        EndpointKind::Http => cfg.http_port,
        EndpointKind::Mcp => cfg.mcp_port,
    };
    if let Err(reason) = validate_host_and_origin(&request.headers, bound_port) {
        let _ = write_http_response(
            &mut stream,
            403,
            "application/json",
            format!("{{\"error\":\"{}\"}}", json_escape(&reason)).as_bytes(),
            &[],
        )
        .await;
        return Ok(());
    }
    let response = match kind {
        EndpointKind::Http => handle_http_request(&app, &cfg, &request).await,
        EndpointKind::Mcp => handle_mcp_request(&app, &cfg, &request).await,
    };
    write_http_response(
        &mut stream,
        response.status,
        &response.content_type,
        &response.body,
        &response.headers,
    )
    .await
}

#[derive(Debug)]
struct HttpResponse {
    status: u16,
    content_type: String,
    body: Vec<u8>,
    headers: Vec<(String, String)>,
}
impl HttpResponse {
    fn json(status: u16, value: serde_json::Value) -> Self {
        Self {
            status,
            content_type: "application/json".to_owned(),
            body: serde_json::to_vec(&value)
                .unwrap_or_else(|_| b"{\"error\":\"serialization\"}".to_vec()),
            headers: vec![("Cache-Control".to_owned(), "no-store".to_owned())],
        }
    }
}

async fn read_http_request<S>(stream: &mut S) -> io::Result<HttpRequest>
where
    S: AsyncReadExt + Unpin,
{
    let mut buf = Vec::with_capacity(8192);
    let mut chunk = [0u8; 4096];
    let header_end;
    loop {
        let n = tokio::time::timeout(Duration::from_secs(5), stream.read(&mut chunk))
            .await
            .map_err(|_| io::Error::new(io::ErrorKind::TimedOut, "request timeout"))??;
        if n == 0 {
            return Err(io::Error::new(
                io::ErrorKind::UnexpectedEof,
                "empty request",
            ));
        }
        buf.extend_from_slice(&chunk[..n]);
        if let Some(pos) = find_header_end(&buf) {
            header_end = pos;
            break;
        }
        if buf.len() > 1024 * 1024 {
            return Err(io::Error::new(
                io::ErrorKind::InvalidData,
                "request too large",
            ));
        }
    }
    let header_text = String::from_utf8_lossy(&buf[..header_end]);
    let mut lines = header_text.split("\r\n");
    let request_line = lines.next().unwrap_or_default();
    let mut parts = request_line.split_whitespace();
    let method = parts.next().unwrap_or_default().to_ascii_uppercase();
    let target = parts.next().unwrap_or("/");
    let (path, query) = target
        .split_once('?')
        .map(|(p, q)| (p.to_owned(), q.to_owned()))
        .unwrap_or_else(|| (target.to_owned(), String::new()));
    let mut headers = Vec::new();
    let mut content_length = 0usize;
    for line in lines {
        if line.is_empty() {
            continue;
        }
        if let Some((name, value)) = line.split_once(':') {
            let name = name.trim().to_owned();
            let value = value.trim().to_owned();
            if name.eq_ignore_ascii_case("content-length") {
                content_length = value.parse::<usize>().unwrap_or(0);
            }
            headers.push((name, value));
        }
    }
    let mut body = buf[header_end + 4..].to_vec();
    while body.len() < content_length {
        let n = tokio::time::timeout(Duration::from_secs(5), stream.read(&mut chunk))
            .await
            .map_err(|_| io::Error::new(io::ErrorKind::TimedOut, "request timeout"))??;
        if n == 0 {
            break;
        }
        body.extend_from_slice(&chunk[..n]);
        if body.len() > 1024 * 1024 {
            return Err(io::Error::new(
                io::ErrorKind::InvalidData,
                "request body too large",
            ));
        }
    }
    body.truncate(content_length);
    Ok(HttpRequest {
        method,
        path,
        query,
        headers,
        body,
    })
}

fn find_header_end(buf: &[u8]) -> Option<usize> {
    buf.windows(4).position(|w| w == b"\r\n\r\n")
}

async fn write_http_response<S>(
    stream: &mut S,
    status: u16,
    content_type: &str,
    body: &[u8],
    extra_headers: &[(String, String)],
) -> io::Result<()>
where
    S: AsyncWriteExt + Unpin,
{
    let reason = match status {
        200 => "OK",
        400 => "Bad Request",
        401 => "Unauthorized",
        403 => "Forbidden",
        404 => "Not Found",
        405 => "Method Not Allowed",
        503 => "Service Unavailable",
        504 => "Gateway Timeout",
        _ => "Error",
    };
    let mut header = format!(
        "HTTP/1.1 {status} {reason}\r\nContent-Type: {content_type}\r\nContent-Length: {}\r\nConnection: close\r\n",
        body.len()
    );
    for (k, v) in extra_headers {
        header.push_str(k);
        header.push_str(": ");
        header.push_str(v);
        header.push_str("\r\n");
    }
    header.push_str("\r\n");
    stream.write_all(header.as_bytes()).await?;
    stream.write_all(body).await?;
    stream.flush().await
}

/// Host/Origin gate for every debug transport (P2-5, DNS-rebinding/CSRF):
/// `Host` must be present and name a loopback host for this endpoint's port
/// (`127.0.0.1:<port>`, `localhost:<port>`, `[::1]:<port>`); a browser
/// `Origin`, when present, must be an http(s) loopback origin, and
/// `Sec-Fetch-Site: cross-site` is refused outright. Native clients (curl,
/// MCP hosts) send no `Origin` and pass on Host alone.
fn validate_host_and_origin(headers: &[(String, String)], bound_port: u16) -> Result<(), String> {
    fn loopback_host_port(value: &str) -> Option<(String, Option<u16>)> {
        let value = value.trim();
        if let Some(rest) = value.strip_prefix('[') {
            let (host, after) = rest.split_once(']')?;
            let port = after.strip_prefix(':')?.parse().ok()?;
            return Some((host.to_ascii_lowercase(), Some(port)));
        }
        match value.rsplit_once(':') {
            Some((host, port)) if !port.is_empty() && port.bytes().all(|b| b.is_ascii_digit()) => {
                Some((host.to_ascii_lowercase(), port.parse().ok()))
            }
            _ => Some((value.to_ascii_lowercase(), None)),
        }
    }
    let is_loopback = |host: &str| host == "127.0.0.1" || host == "localhost" || host == "::1";
    let host_header = header_value(headers, "host").ok_or("missing Host header")?;
    let (host, port) = loopback_host_port(host_header).ok_or("malformed Host header")?;
    if !is_loopback(&host) {
        return Err("Host header is not a loopback host".to_owned());
    }
    // The Host must name this endpoint explicitly (`<loopback>:<port>`).
    if port != Some(bound_port) {
        return Err("Host header port does not match this endpoint".to_owned());
    }
    if header_value(headers, "sec-fetch-site").is_some_and(|v| v.eq_ignore_ascii_case("cross-site"))
    {
        return Err("cross-site browser request refused".to_owned());
    }
    if let Some(origin) = header_value(headers, "origin") {
        let origin = origin.trim();
        let rest = origin
            .strip_prefix("https://")
            .or_else(|| origin.strip_prefix("http://"))
            .ok_or("browser Origin is not http(s)")?;
        let authority = rest.split('/').next().unwrap_or_default();
        if authority.contains('@') {
            return Err("browser Origin is malformed".to_owned());
        }
        let (origin_host, _) =
            loopback_host_port(authority).ok_or("browser Origin is malformed")?;
        if !is_loopback(&origin_host) {
            return Err("cross-origin browser request refused".to_owned());
        }
    }
    Ok(())
}

/// Masked display form of a configured debug API key: the prefix plus the
/// last four characters, never the secret itself. Counts/slices by `char`,
/// not bytes, so multi-byte UTF-8 custom keys can never panic on a
/// mid-character byte index.
///
/// Short secrets (eight or fewer characters after `twdbg_`, or eight or
/// fewer characters total for a custom key) are masked entirely: revealing
/// the last four of a five-character suffix would expose nearly the whole
/// secret.
pub(crate) fn mask_debug_api_key(key: &str) -> String {
    if key.contains("****") {
        return key.to_owned();
    }
    fn last_four_chars(s: &str) -> String {
        let tail: Vec<char> = s.chars().rev().take(4).collect();
        tail.iter().rev().collect()
    }
    match key.strip_prefix("twdbg_") {
        Some(rest) if rest.chars().count() > 8 => {
            format!("twdbg_****...{}", last_four_chars(rest))
        }
        Some(_) => "twdbg_****".to_owned(),
        None if key.chars().count() > 8 => format!("twdbg_****...{}", last_four_chars(key)),
        None => "twdbg_****".to_owned(),
    }
}

fn header_value<'a>(headers: &'a [(String, String)], name: &str) -> Option<&'a str> {
    headers
        .iter()
        .find(|(k, _)| k.eq_ignore_ascii_case(name))
        .map(|(_, v)| v.as_str())
}

fn constant_time_eq(a: &[u8], b: &[u8]) -> bool {
    if a.len() != b.len() {
        return false;
    }
    let mut diff = 0u8;
    for (x, y) in a.iter().zip(b.iter()) {
        diff |= x ^ y;
    }
    diff == 0
}

fn extract_api_key(headers: &[(String, String)]) -> Option<String> {
    if let Some(value) = header_value(headers, "authorization") {
        let value = value.trim();
        if let Some(rest) = value.strip_prefix("Bearer ") {
            let key = rest.trim();
            if !key.is_empty() {
                return Some(key.to_owned());
            }
        }
    }
    if let Some(value) = header_value(headers, "x-twilight-debug-key") {
        let key = value.trim();
        if !key.is_empty() {
            return Some(key.to_owned());
        }
    }
    None
}

#[derive(Debug, Clone, Copy, PartialEq, Eq)]
#[allow(clippy::enum_variant_names)]
enum Permission {
    ReadState,
    ReadEvents,
    ReadLogs,
    ReadInstances,
    ReadConfig,
    WriteSettings,
    WriteInstances,
    WriteServers,
    ControlGui,
}
impl Permission {
    fn is_privileged(self) -> bool {
        matches!(
            self,
            Permission::WriteSettings
                | Permission::WriteInstances
                | Permission::WriteServers
                | Permission::ControlGui
        )
    }
    fn granted(self, p: DebugPermissions) -> bool {
        match self {
            Permission::ReadState => p.read_state,
            Permission::ReadEvents => p.read_events,
            Permission::ReadLogs => p.read_logs,
            Permission::ReadInstances => p.read_instances,
            Permission::ReadConfig => p.read_config,
            Permission::WriteSettings => p.write_settings,
            Permission::WriteInstances => p.write_instances,
            Permission::WriteServers => p.write_servers,
            Permission::ControlGui => p.control_gui,
        }
    }
    fn as_str(self) -> &'static str {
        match self {
            Permission::ReadState => "read_state",
            Permission::ReadEvents => "read_events",
            Permission::ReadLogs => "read_logs",
            Permission::ReadInstances => "read_instances",
            Permission::ReadConfig => "read_config",
            Permission::WriteSettings => "write_settings",
            Permission::WriteInstances => "write_instances",
            Permission::WriteServers => "write_servers",
            Permission::ControlGui => "control_gui",
        }
    }
}

#[derive(Debug, Clone, Copy)]
enum AuthError {
    Unauthorized,
    Forbidden,
}

fn authorize(
    cfg: &RuntimeConfig,
    headers: &[(String, String)],
    required: Permission,
) -> Result<(), AuthError> {
    if !cfg.dev_mode {
        return Err(AuthError::Forbidden);
    }
    // Privileged write scopes and GUI control ALWAYS require a configured, valid
    // API key — even if `debug_require_api_key` was toggled off for reads.
    if required.is_privileged() || cfg.require_api_key || cfg.api_key.is_some() {
        let Some(expected) = cfg.api_key.as_deref() else {
            return Err(AuthError::Unauthorized);
        };
        let Some(provided) = extract_api_key(headers) else {
            return Err(AuthError::Unauthorized);
        };
        if !constant_time_eq(provided.as_bytes(), expected.as_bytes()) {
            return Err(AuthError::Unauthorized);
        }
    }
    if !required.granted(cfg.permissions) {
        return Err(AuthError::Forbidden);
    }
    Ok(())
}

fn parse_query_u64(query: &str, key: &str) -> Option<u64> {
    for pair in query.split('&') {
        if let Some((k, v)) = pair.split_once('=')
            && k == key
        {
            return v.parse().ok();
        }
    }
    None
}
fn parse_query_usize(query: &str, key: &str) -> Option<usize> {
    for pair in query.split('&') {
        if let Some((k, v)) = pair.split_once('=')
            && k == key
        {
            return v.parse().ok();
        }
    }
    None
}
fn parse_query_string<'a>(query: &'a str, key: &str) -> Option<&'a str> {
    for pair in query.split('&') {
        if let Some((k, v)) = pair.split_once('=')
            && k == key
        {
            return Some(v);
        }
    }
    None
}

enum HttpRoute {
    Health,
    State,
    Events,
    Logs,
    Instances,
    Config,
    UpdateSettings,
    UpdateInstanceSettings(String),
    ToggleInstanceContent(String),
    UpdateServerSettings(String),
    GuiSnapshot,
    GuiAction,
}

fn match_http_route(method: &str, path: &str) -> Result<(Permission, HttpRoute), HttpResponse> {
    match path {
        "/health" => require_method(method, "GET", Permission::ReadState, HttpRoute::Health),
        "/state" => require_method(method, "GET", Permission::ReadState, HttpRoute::State),
        "/events" => require_method(method, "GET", Permission::ReadEvents, HttpRoute::Events),
        "/logs" => require_method(method, "GET", Permission::ReadLogs, HttpRoute::Logs),
        "/instances" => require_method(
            method,
            "GET",
            Permission::ReadInstances,
            HttpRoute::Instances,
        ),
        "/config" => require_method(method, "GET", Permission::ReadConfig, HttpRoute::Config),
        "/settings" => require_method(
            method,
            "POST",
            Permission::WriteSettings,
            HttpRoute::UpdateSettings,
        ),
        "/gui/snapshot" => require_method(
            method,
            "GET",
            Permission::ControlGui,
            HttpRoute::GuiSnapshot,
        ),
        "/gui/action" => {
            require_method(method, "POST", Permission::ControlGui, HttpRoute::GuiAction)
        }
        _ => {
            if let Some(rest) = path.strip_prefix("/instances/") {
                if let Some(id) = rest.strip_suffix("/settings")
                    && !id.is_empty()
                    && !id.contains('/')
                {
                    return require_method(
                        method,
                        "POST",
                        Permission::WriteInstances,
                        HttpRoute::UpdateInstanceSettings(id.to_owned()),
                    );
                }
                if let Some(id) = rest.strip_suffix("/content/toggle")
                    && !id.is_empty()
                    && !id.contains('/')
                {
                    return require_method(
                        method,
                        "POST",
                        Permission::WriteInstances,
                        HttpRoute::ToggleInstanceContent(id.to_owned()),
                    );
                }
            }
            if let Some(rest) = path.strip_prefix("/servers/")
                && let Some(id) = rest.strip_suffix("/settings")
                && !id.is_empty()
                && !id.contains('/')
            {
                return require_method(
                    method,
                    "POST",
                    Permission::WriteServers,
                    HttpRoute::UpdateServerSettings(id.to_owned()),
                );
            }
            Err(HttpResponse::json(
                404,
                serde_json::json!({"error":"not found"}),
            ))
        }
    }
}

fn require_method(
    actual: &str,
    expected: &str,
    perm: Permission,
    route: HttpRoute,
) -> Result<(Permission, HttpRoute), HttpResponse> {
    if actual != expected {
        return Err(HttpResponse::json(
            405,
            serde_json::json!({"error":"method not allowed"}),
        ));
    }
    Ok((perm, route))
}

async fn handle_http_request(
    app: &AppHandle,
    cfg: &RuntimeConfig,
    req: &HttpRequest,
) -> HttpResponse {
    if !cfg.http_active() {
        return HttpResponse::json(404, serde_json::json!({"error":"not found"}));
    }
    let (perm, route) = match match_http_route(&req.method, &req.path) {
        Ok(v) => v,
        Err(resp) => return resp,
    };
    // Authorize BEFORE running any route handler (especially mutating routes).
    if let Err(err) = authorize(cfg, &req.headers, perm) {
        return match err {
            AuthError::Unauthorized => {
                HttpResponse::json(401, serde_json::json!({"error":"unauthorized"}))
            }
            AuthError::Forbidden => HttpResponse::json(
                403,
                serde_json::json!({"error":"forbidden","scope": perm.as_str()}),
            ),
        };
    }
    match route {
        HttpRoute::Health => http_health(app, cfg, req).await,
        HttpRoute::State => http_state(app, cfg, req).await,
        HttpRoute::Events => http_events(app, cfg, req).await,
        HttpRoute::Logs => http_logs(app, cfg, req).await,
        HttpRoute::Instances => http_instances(app, cfg, req).await,
        HttpRoute::Config => http_config(app, cfg, req).await,
        HttpRoute::UpdateSettings => http_update_settings(app, req).await,
        HttpRoute::UpdateInstanceSettings(id) => http_update_instance_settings(app, &id, req).await,
        HttpRoute::ToggleInstanceContent(id) => http_toggle_instance_content(app, &id, req).await,
        HttpRoute::UpdateServerSettings(id) => http_update_server_settings(app, &id, req).await,
        HttpRoute::GuiSnapshot => {
            http_gui_action_json(app, serde_json::json!({"action": "snapshot"})).await
        }
        HttpRoute::GuiAction => {
            let body: serde_json::Value = match serde_json::from_slice(&req.body) {
                Ok(v) => v,
                Err(e) => {
                    return HttpResponse::json(
                        400,
                        serde_json::json!({"error": format!("invalid JSON body: {e}")}),
                    );
                }
            };
            http_gui_action_json(app, body).await
        }
    }
}

async fn http_health(_app: &AppHandle, _cfg: &RuntimeConfig, _req: &HttpRequest) -> HttpResponse {
    HttpResponse::json(
        200,
        serde_json::json!({"ok": true, "service": "twilight-debug-protocol"}),
    )
}
async fn http_state(app: &AppHandle, cfg: &RuntimeConfig, _req: &HttpRequest) -> HttpResponse {
    HttpResponse::json(
        200,
        serde_json::json!({
            "devMode": cfg.dev_mode,
            "http": { "enabled": cfg.http_enabled, "port": cfg.http_port, "tls": cfg.http_tls, "bind": "127.0.0.1" },
            "mcp": { "enabled": cfg.mcp_enabled, "port": cfg.mcp_port, "tls": true, "bind": "127.0.0.1", "path": "/mcp" },
            "permissions": cfg.permissions,
            "apiKeyRequired": cfg.require_api_key || cfg.api_key.is_some(),
            "apiKeyConfigured": cfg.api_key.is_some(),
            "certPath": tls_dir(app).await.ok().map(|p| p.join("cert.pem").display().to_string()),
        }),
    )
}
async fn http_events(app: &AppHandle, _cfg: &RuntimeConfig, req: &HttpRequest) -> HttpResponse {
    let since = parse_query_u64(&req.query, "since").unwrap_or(0);
    let kind = parse_query_string(&req.query, "kind").map(|s| s.to_ascii_lowercase());
    let limit = parse_query_usize(&req.query, "limit")
        .unwrap_or(200)
        .min(500);
    let mut events = trace(app).since(since);
    if let Some(kind) = kind {
        events.retain(|e| e.kind.to_ascii_lowercase() == kind);
    }
    if events.len() > limit {
        events.truncate(limit);
    }
    HttpResponse::json(200, serde_json::json!({"events": events}))
}
async fn http_logs(app: &AppHandle, _cfg: &RuntimeConfig, req: &HttpRequest) -> HttpResponse {
    let tail = parse_query_usize(&req.query, "tail")
        .unwrap_or(200)
        .min(500);
    let mut events = trace(app).snapshot();
    if events.len() > tail {
        events = events.split_off(events.len() - tail);
    }
    HttpResponse::json(200, serde_json::json!({"events": events}))
}
async fn http_instances(app: &AppHandle, _cfg: &RuntimeConfig, _req: &HttpRequest) -> HttpResponse {
    let instances = match crate::instances::get_instances(app.clone()).await {
        Ok(v) => v,
        Err(err) => return HttpResponse::json(500, serde_json::json!({"error": err})),
    };
    let redacted: Vec<serde_json::Value> = instances.into_iter().map(|inst| serde_json::json!({
        "id": inst.id, "name": inst.name, "version": inst.version, "loader": inst.loader, "lastPlayed": inst.last_played
    })).collect();
    HttpResponse::json(200, serde_json::json!({"instances": redacted}))
}
async fn http_config(app: &AppHandle, _cfg: &RuntimeConfig, _req: &HttpRequest) -> HttpResponse {
    let cfg_text = match crate::prefs::get_raw_config_json(app.clone()).await {
        Ok(v) => v,
        Err(err) => return HttpResponse::json(500, serde_json::json!({"error": err})),
    };
    let mut value: serde_json::Value =
        serde_json::from_str(&cfg_text).unwrap_or(serde_json::Value::Null);
    // The active account id is an email/username (PII): mask it on this
    // protocol surface only (the local Developer tab keeps the raw form).
    if let Some(obj) = value.as_object_mut()
        && obj.get("active_account").is_some_and(|v| !v.is_null())
    {
        obj.insert(
            "active_account".to_owned(),
            serde_json::Value::String("********".to_owned()),
        );
    }
    HttpResponse::json(200, serde_json::json!({"config": value}))
}

#[derive(Debug, Default)]
struct SettingsPatchOutcome {
    updated_keys: Vec<String>,
    ui_sync: serde_json::Map<String, serde_json::Value>,
    user_agent_changed: bool,
    meta_base_changed: bool,
    legacy_fml_changed: bool,
}

fn normalized_key(key: &str) -> String {
    key.chars()
        .filter(|c| *c != '_')
        .collect::<String>()
        .to_ascii_lowercase()
}

fn is_forbidden_setting_key(norm: &str) -> bool {
    matches!(
        norm,
        "devmode"
            | "debugprotocolenabled"
            | "debugprotocolport"
            | "debughttpenabled"
            | "debughttpport"
            | "debughttptls"
            | "debugmcpenabled"
            | "debugmcpport"
            | "debugapikey"
            | "debugrequireapikey"
            | "debugpermissions"
            | "accounts"
            | "activeaccount"
            | "msaclientid"
            | "elybyclientid"
            | "curseforgeapikey"
            | "modrinthtoken"
            | "technicapikey"
            | "pastebinapitoken"
            | "horizonpath"
            | "horizondevoffline"
            | "horizondevsingleplayer"
            | "horizonallowunsignedlocal"
            | "jdwpenabled"
            | "jdwpport"
            | "mixindebug"
            | "crashreporterenabled"
            | "crashendpoint"
            | "minecraft2shell"
            | "zipslip"
            | "casroot"
            | "twilightcas"
    )
}

fn parse_opt_string(v: &serde_json::Value, key: &str) -> Result<Option<String>, (u16, String)> {
    match v {
        serde_json::Value::Null => Ok(None),
        serde_json::Value::String(s) => {
            let trimmed = s.trim();
            if trimmed.is_empty() {
                Ok(None)
            } else {
                Ok(Some(trimmed.to_owned()))
            }
        }
        _ => Err((400, format!("{key} must be a string or null"))),
    }
}

fn parse_opt_http_url(v: &serde_json::Value, key: &str) -> Result<Option<String>, (u16, String)> {
    let cleaned = parse_opt_string(v, key)?;
    if let Some(url) = &cleaned {
        let parsed =
            reqwest::Url::parse(url).map_err(|e| (400, format!("invalid {key} URL: {e}")))?;
        if !matches!(parsed.scheme(), "http" | "https") {
            return Err((400, format!("{key} must use http:// or https://")));
        }
    }
    Ok(cleaned)
}

fn parse_bool_val(v: &serde_json::Value, key: &str) -> Result<bool, (u16, String)> {
    v.as_bool()
        .ok_or_else(|| (400, format!("{key} must be a boolean")))
}

fn parse_u32_mem(v: &serde_json::Value, key: &str) -> Result<u32, (u16, String)> {
    let raw = v
        .as_u64()
        .ok_or_else(|| (400, format!("{key} must be a non-negative integer")))?;
    Ok((raw.min(65536)) as u32)
}

/// Pure allowlisted settings patch validator & applier used by `POST /settings`,
/// `twilight_update_settings`, and unit tests.
fn apply_debug_settings_patch(
    stored: &mut Settings,
    patch: &serde_json::Map<String, serde_json::Value>,
) -> Result<SettingsPatchOutcome, (u16, String)> {
    if patch.is_empty() {
        return Err((400, "settings patch object must not be empty".to_owned()));
    }
    let mut outcome = SettingsPatchOutcome::default();
    for (raw_key, value) in patch {
        let norm = normalized_key(raw_key);
        if is_forbidden_setting_key(&norm) {
            return Err((
                403,
                format!("forbidden setting key cannot be modified via debug protocol: {raw_key}"),
            ));
        }
        match norm.as_str() {
            "theme" => {
                let s = value
                    .as_str()
                    .map(str::trim)
                    .filter(|s| !s.is_empty())
                    .ok_or_else(|| (400, "theme must be a non-empty string".to_owned()))?;
                let lower = s.to_ascii_lowercase();
                let ground = if lower == "light" || lower.contains("light") || lower == "latte" {
                    "light"
                } else {
                    "dark"
                };
                stored.theme = Some(ground.to_owned());
                outcome
                    .ui_sync
                    .insert("theme".to_owned(), serde_json::Value::String(s.to_owned()));
            }
            "iconpack" => {
                let s = value
                    .as_str()
                    .map(str::trim)
                    .filter(|s| !s.is_empty())
                    .ok_or_else(|| (400, "icon_pack must be a non-empty string".to_owned()))?;
                outcome.ui_sync.insert(
                    "iconPack".to_owned(),
                    serde_json::Value::String(s.to_owned()),
                );
            }
            "emojipack" => {
                let s = value
                    .as_str()
                    .map(str::trim)
                    .filter(|s| !s.is_empty())
                    .ok_or_else(|| (400, "emoji_pack must be a non-empty string".to_owned()))?;
                outcome.ui_sync.insert(
                    "emojiPack".to_owned(),
                    serde_json::Value::String(s.to_owned()),
                );
            }
            "wallpaper" => {
                outcome
                    .ui_sync
                    .insert("wallpaper".to_owned(), value.clone());
            }
            "seasonalautochristmas" => {
                let b = parse_bool_val(value, raw_key)?;
                outcome.ui_sync.insert(
                    "seasonalAutoChristmas".to_owned(),
                    serde_json::Value::Bool(b),
                );
            }
            "mode" => {
                let mode = value
                    .as_str()
                    .map(str::trim)
                    .ok_or_else(|| (400, "mode must be 'launcher' or 'client'".to_owned()))?;
                if mode != "launcher" && mode != "client" {
                    return Err((400, "mode must be 'launcher' or 'client'".to_owned()));
                }
                stored.mode = Some(mode.to_owned());
                outcome.ui_sync.insert(
                    "mode".to_owned(),
                    serde_json::Value::String(mode.to_owned()),
                );
            }
            "locale" => {
                let locale = value
                    .as_str()
                    .map(str::trim)
                    .ok_or_else(|| (400, "locale must be 'en-US' or 'vi-VN'".to_owned()))?;
                if !crate::prefs::valid_locale(locale) {
                    return Err((400, "locale must be 'en-US' or 'vi-VN'".to_owned()));
                }
                stored.locale = Some(locale.to_owned());
                outcome.ui_sync.insert(
                    "locale".to_owned(),
                    serde_json::Value::String(locale.to_owned()),
                );
            }
            "javapath" => {
                stored.java_path = parse_opt_string(value, raw_key)?;
            }
            "selectedjavapath" => {
                let selected = parse_opt_string(value, raw_key)?;
                stored.selected_java_path = selected.clone();
                stored.java_path = selected;
            }
            "minmemorymb" => {
                let min_mb = parse_u32_mem(value, raw_key)?;
                stored.min_memory_mb = min_mb;
                if stored.max_memory_mb > 0 && stored.max_memory_mb < min_mb {
                    stored.max_memory_mb = min_mb;
                }
            }
            "maxmemorymb" => {
                let max_mb = parse_u32_mem(value, raw_key)?;
                stored.max_memory_mb = if max_mb == 0 {
                    0
                } else {
                    max_mb.max(stored.min_memory_mb)
                };
            }
            "gcpreset" => {
                stored.gc_preset = parse_opt_string(value, raw_key)?;
            }
            "customgcflags" => {
                let arr = value.as_array().ok_or_else(|| {
                    (
                        400,
                        "custom_gc_flags must be an array of strings".to_owned(),
                    )
                })?;
                let mut flags = Vec::with_capacity(arr.len());
                for item in arr {
                    let s = item.as_str().ok_or_else(|| {
                        (400, "custom_gc_flags entries must be strings".to_owned())
                    })?;
                    flags.push(s.to_owned());
                }
                stored.custom_gc_flags = flags;
            }
            "extrajvmargs" => {
                stored.extra_jvm_args = parse_opt_string(value, raw_key)?;
            }
            "instancessource" => {
                let src = value
                    .as_str()
                    .map(|s| s.trim().to_ascii_lowercase())
                    .ok_or_else(|| (400, "instances_source must be a string".to_owned()))?;
                let mapped = match src.as_str() {
                    "" | "twilightmc" | "twilight" => None,
                    "prism" | "prism-launcher" | "multimc" => Some("prism".to_owned()),
                    "freesm" | "freesm-launcher" => Some("freesm".to_owned()),
                    "auto" => Some("auto".to_owned()),
                    other => return Err((400, format!("unknown instances_source {other}"))),
                };
                stored.instances_source = mapped;
            }
            "usecaslinks" => {
                stored.use_cas_links = parse_bool_val(value, raw_key)?;
            }
            "autodeduplicatecas" => {
                stored.auto_deduplicate_cas = parse_bool_val(value, raw_key)?;
            }
            "blindmode" => {
                stored.blind_mode = parse_bool_val(value, raw_key)?;
            }
            "deafmode" => {
                stored.deaf_mode = parse_bool_val(value, raw_key)?;
            }
            "crashpromptenabled" => {
                stored.crash_prompt_enabled = parse_bool_val(value, raw_key)?;
            }
            "modgrademalwarefeedenabled" => {
                stored.modgrade_malware_feed_enabled = parse_bool_val(value, raw_key)?;
            }
            "modgradelivelookupenabled" => {
                stored.modgrade_live_lookup_enabled = parse_bool_val(value, raw_key)?;
            }
            "modrinthhashcheckenabled" => {
                stored.modrinth_hash_check_enabled = parse_bool_val(value, raw_key)?;
            }
            "pastebintype" => {
                const PASTEBIN_TYPES: &[&str] =
                    &["0x0.st", "paste.ee", "mclo.gs", "hastebin", "custom"];
                let pb = value
                    .as_str()
                    .map(|s| s.trim().to_ascii_lowercase())
                    .ok_or_else(|| (400, "pastebin_type must be a string".to_owned()))?;
                let pb = if pb.is_empty() {
                    "mclo.gs".to_owned()
                } else if PASTEBIN_TYPES.contains(&pb.as_str()) {
                    pb
                } else {
                    return Err((
                        400,
                        format!("pastebin_type must be one of {}", PASTEBIN_TYPES.join(", ")),
                    ));
                };
                stored.pastebin_type = pb;
            }
            "pastebinbaseurl" => {
                stored.pastebin_base_url = parse_opt_http_url(value, raw_key)?;
            }
            "metabaseurl" => {
                stored.meta_base_url = parse_opt_http_url(value, raw_key)?;
                outcome.meta_base_changed = true;
            }
            "assetsbaseurl" => {
                stored.assets_base_url = parse_opt_http_url(value, raw_key)?;
            }
            "legacyfmllibrariesbaseurl" => {
                stored.legacy_fml_libraries_base_url = parse_opt_http_url(value, raw_key)?;
                outcome.legacy_fml_changed = true;
            }
            "liteloadermirrorurl" => {
                let parsed = parse_opt_http_url(value, raw_key)?;
                if let Some(ref url) = parsed {
                    twilight_downloader::validate_download_url(url)
                        .map_err(|e| (400, format!("invalid {raw_key}: {e}")))?;
                }
                stored.liteloader_mirror_url = parsed;
                twilight_modloader::set_liteloader_mirror_override(
                    stored.liteloader_mirror_url.clone(),
                );
            }
            "technicapibaseurl" => {
                stored.technic_api_base_url = parse_opt_http_url(value, raw_key)?;
            }
            "polyplusbaseurl" => {
                stored.polyplus_base_url = parse_opt_http_url(value, raw_key)?;
            }
            "useragent" => {
                stored.user_agent = parse_opt_string(value, raw_key)?;
                outcome.user_agent_changed = true;
            }
            _ => {
                return Err((400, format!("unsupported setting key: {raw_key}")));
            }
        }
        outcome.updated_keys.push(raw_key.clone());
    }
    Ok(outcome)
}

async fn apply_settings_json(
    app: &AppHandle,
    body: serde_json::Value,
) -> Result<serde_json::Value, (u16, String)> {
    let patch = body
        .as_object()
        .ok_or_else(|| (400, "settings payload must be a JSON object".to_owned()))?;
    let path = settings_path(app).await.map_err(|e| (500, e))?;
    let mut stored = load_settings(&path).await;
    let outcome = apply_debug_settings_patch(&mut stored, patch)?;
    save_settings(&path, &stored).await.map_err(|e| (500, e))?;

    if outcome.user_agent_changed {
        crate::prefs::apply_user_agent_override(stored.user_agent.clone());
    }
    if outcome.meta_base_changed {
        twilight_modloader::set_meta_base_override(stored.meta_base_url.clone());
    }
    if outcome.legacy_fml_changed {
        twilight_modloader::set_legacy_fml_libraries_base_override(
            stored.legacy_fml_libraries_base_url.clone(),
        );
    }
    if !outcome.ui_sync.is_empty() {
        let _ = app.emit(
            "twilight-debug-settings-sync",
            serde_json::Value::Object(outcome.ui_sync),
        );
    }
    trace(app).record(
        "dev_write",
        "settings",
        format!(
            "[DEV WRITE] updated settings keys: {}",
            outcome.updated_keys.join(", ")
        ),
        None,
    );
    Ok(serde_json::json!({
        "ok": true,
        "updatedKeys": outcome.updated_keys,
    }))
}

async fn http_update_settings(app: &AppHandle, req: &HttpRequest) -> HttpResponse {
    let body: serde_json::Value = match serde_json::from_slice(&req.body) {
        Ok(v) => v,
        Err(e) => {
            return HttpResponse::json(
                400,
                serde_json::json!({"error": format!("invalid JSON: {e}")}),
            );
        }
    };
    match apply_settings_json(app, body).await {
        Ok(v) => HttpResponse::json(200, v),
        Err((status, msg)) => HttpResponse::json(status, serde_json::json!({"error": msg})),
    }
}

fn apply_instance_settings_patch(
    current: &mut crate::instances::InstanceSettings,
    patch: &serde_json::Map<String, serde_json::Value>,
) -> Result<(), (u16, String)> {
    for (raw_key, val) in patch {
        let norm = normalized_key(raw_key);
        if is_forbidden_setting_key(&norm) {
            return Err((
                403,
                format!("forbidden key in instance settings: {raw_key}"),
            ));
        }
        match norm.as_str() {
            "overridejava" => current.override_java = parse_bool_val(val, raw_key)?,
            "javapath" => current.java_path = parse_opt_string(val, raw_key)?,
            "skipjavacompatcheck" => current.skip_java_compat_check = parse_bool_val(val, raw_key)?,
            "overridememory" => current.override_memory = parse_bool_val(val, raw_key)?,
            "minmemorymb" => {
                current.min_memory_mb = if val.is_null() {
                    None
                } else {
                    Some(parse_u32_mem(val, raw_key)?)
                };
            }
            "maxmemorymb" => {
                current.max_memory_mb = if val.is_null() {
                    None
                } else {
                    Some(parse_u32_mem(val, raw_key)?)
                };
            }
            "gcpreset" => current.gc_preset = parse_opt_string(val, raw_key)?,
            "overridejvmargs" => current.override_jvm_args = parse_bool_val(val, raw_key)?,
            "jvmargs" => current.jvm_args = parse_opt_string(val, raw_key)?,
            "appendglobaljvmargs" => current.append_global_jvm_args = parse_bool_val(val, raw_key)?,
            "overridewindow" => current.override_window = parse_bool_val(val, raw_key)?,
            "windowmaximized" => current.window_maximized = parse_bool_val(val, raw_key)?,
            "windowwidth" => {
                current.window_width = if val.is_null() {
                    None
                } else {
                    Some(parse_u32_mem(val, raw_key)?)
                };
            }
            "windowheight" => {
                current.window_height = if val.is_null() {
                    None
                } else {
                    Some(parse_u32_mem(val, raw_key)?)
                };
            }
            "overrideenv" => current.override_env = parse_bool_val(val, raw_key)?,
            "envvars" => {
                let obj = val
                    .as_object()
                    .ok_or_else(|| (400, "env_vars must be an object".to_owned()))?;
                let mut next = std::collections::BTreeMap::new();
                for (ek, ev) in obj {
                    let s = ev
                        .as_str()
                        .ok_or_else(|| (400, format!("env var {ek} value must be a string")))?;
                    next.insert(ek.clone(), s.to_owned());
                }
                current.env_vars = next;
            }
            "overridemisc" => current.override_misc = parse_bool_val(val, raw_key)?,
            "showconsole" => {
                current.show_console = if val.is_null() {
                    None
                } else {
                    Some(parse_bool_val(val, raw_key)?)
                };
            }
            "autocloseconsole" => {
                current.auto_close_console = if val.is_null() {
                    None
                } else {
                    Some(parse_bool_val(val, raw_key)?)
                };
            }
            "preferredaccountid" => current.preferred_account_id = parse_opt_string(val, raw_key)?,
            "notes" => current.notes = parse_opt_string(val, raw_key)?,
            _ => {
                return Err((400, format!("unsupported instance setting key: {raw_key}")));
            }
        }
    }
    Ok(())
}

async fn apply_instance_update(
    app: &AppHandle,
    instance_id: &str,
    body: serde_json::Value,
) -> Result<serde_json::Value, (u16, String)> {
    crate::instances::validate_instance_id(instance_id).map_err(|e| (400, e))?;
    let obj = body
        .as_object()
        .ok_or_else(|| (400, "instance update payload must be an object".to_owned()))?;
    if obj.is_empty() {
        return Err((400, "instance update payload must not be empty".to_owned()));
    }
    for k in obj.keys() {
        let norm = normalized_key(k);
        if is_forbidden_setting_key(&norm) {
            return Err((403, format!("forbidden key in instance update: {k}")));
        }
    }

    let root = crate::instances::instances_root(app)
        .await
        .map_err(|e| (500, e))?;
    let mut renamed_to = None;
    if let Some(name_val) = obj.get("name") {
        let new_name = name_val
            .as_str()
            .ok_or_else(|| (400, "name must be a string".to_owned()))?;
        let info = crate::instances::rename_instance_in(&root, instance_id, new_name)
            .await
            .map_err(|e| (400, e))?;
        renamed_to = Some(info.name);
    }

    let mut settings_patch = serde_json::Map::new();
    if let Some(nested) = obj.get("settings") {
        let nested_obj = nested
            .as_object()
            .ok_or_else(|| (400, "settings must be an object".to_owned()))?;
        for (k, v) in nested_obj {
            settings_patch.insert(k.clone(), v.clone());
        }
    }
    for (k, v) in obj {
        if k != "name" && k != "settings" && k != "instanceId" && k != "instance_id" {
            settings_patch.insert(k.clone(), v.clone());
        }
    }

    let updated_settings = if !settings_patch.is_empty() {
        let mut current =
            crate::instances::get_instance_settings(app.clone(), instance_id.to_owned())
                .await
                .map_err(|e| (404, e))?;
        apply_instance_settings_patch(&mut current, &settings_patch)?;
        Some(
            crate::instances::set_instance_settings_in(&root, instance_id, current)
                .await
                .map_err(|e| (400, e))?,
        )
    } else {
        None
    };

    trace(app).record(
        "dev_write",
        "instances",
        format!("[DEV WRITE] updated instance {instance_id}"),
        None,
    );
    Ok(serde_json::json!({
        "ok": true,
        "instanceId": instance_id,
        "name": renamed_to,
        "settings": updated_settings,
    }))
}

async fn apply_instance_content_toggle(
    app: &AppHandle,
    instance_id: &str,
    body: serde_json::Value,
) -> Result<serde_json::Value, (u16, String)> {
    crate::instances::validate_instance_id(instance_id).map_err(|e| (400, e))?;
    let obj = body
        .as_object()
        .ok_or_else(|| (400, "content toggle payload must be an object".to_owned()))?;
    let kind = obj
        .get("kind")
        .and_then(|v| v.as_str())
        .unwrap_or("mod")
        .trim()
        .to_ascii_lowercase();
    let filename = obj
        .get("filename")
        .or_else(|| obj.get("fileName"))
        .and_then(|v| v.as_str())
        .map(str::trim)
        .filter(|s| !s.is_empty())
        .ok_or_else(|| (400, "filename is required".to_owned()))?;
    let enable = obj
        .get("enable")
        .and_then(|v| v.as_bool())
        .ok_or_else(|| (400, "enable boolean is required".to_owned()))?;

    let root = crate::instances::instances_root(app)
        .await
        .map_err(|e| (500, e))?;
    match kind.as_str() {
        "mod" | "mods" => {
            let dir = crate::mods::mods_dir(&root, instance_id)
                .await
                .map_err(|e| (400, e))?;
            crate::mods::toggle_mod_in(&dir, filename, enable)
                .await
                .map_err(|e| (400, e))?;
        }
        "resourcepack" | "resourcepacks" => {
            let dir = crate::mods::packs_dir(&root, instance_id, "resourcepack")
                .await
                .map_err(|e| (400, e))?;
            crate::mods::toggle_pack_in(&dir, filename, enable)
                .await
                .map_err(|e| (400, e))?;
        }
        "shader" | "shaderpack" | "shaderpacks" => {
            let dir = crate::mods::packs_dir(&root, instance_id, "shader")
                .await
                .map_err(|e| (400, e))?;
            crate::mods::toggle_pack_in(&dir, filename, enable)
                .await
                .map_err(|e| (400, e))?;
        }
        other => return Err((400, format!("unsupported content kind: {other}"))),
    }

    trace(app).record(
        "dev_write",
        "instances",
        format!("[DEV WRITE] toggled {kind} {filename} -> enable={enable} on {instance_id}"),
        None,
    );
    Ok(serde_json::json!({
        "ok": true,
        "instanceId": instance_id,
        "kind": kind,
        "filename": filename,
        "enabled": enable,
    }))
}

async fn apply_server_update(
    app: &AppHandle,
    server_id: &str,
    body: serde_json::Value,
) -> Result<serde_json::Value, (u16, String)> {
    let obj = body
        .as_object()
        .ok_or_else(|| (400, "server update payload must be an object".to_owned()))?;
    if obj.is_empty() {
        return Err((400, "server update payload must not be empty".to_owned()));
    }
    for k in obj.keys() {
        let norm = normalized_key(k);
        if is_forbidden_setting_key(&norm) {
            return Err((403, format!("forbidden key in server update: {k}")));
        }
        if !matches!(
            norm.as_str(),
            "id" | "serverid"
                | "name"
                | "properties"
                | "minmemorymb"
                | "maxmemorymb"
                | "port"
                | "jvmflags"
                | "jvmargs"
                | "javapath"
                | "autoeula"
                | "schedules"
                | "contenttoggle"
        ) {
            return Err((400, format!("unsupported server update field: {k}")));
        }
    }

    let dir = crate::servers::server_dir(app, server_id)
        .await
        .map_err(|e| (404, e))?;
    let meta = crate::servers::read_meta(&dir)
        .await
        .map_err(|e| (404, e))?;

    if let Some(props_val) = obj.get("properties") {
        let props_obj = props_val
            .as_object()
            .ok_or_else(|| (400, "properties must be an object".to_owned()))?;
        let mut map = HashMap::new();
        for (pk, pv) in props_obj {
            let val_str = match pv {
                serde_json::Value::String(s) => s.clone(),
                serde_json::Value::Number(n) => n.to_string(),
                serde_json::Value::Bool(b) => b.to_string(),
                _ => {
                    return Err((
                        400,
                        format!("property {pk} must be string, number, or boolean"),
                    ));
                }
            };
            map.insert(pk.clone(), val_str);
        }
        crate::servers::update_server_properties(app.clone(), server_id.to_owned(), map)
            .await
            .map_err(|e| (400, e))?;
    }

    let has_startup_fields = obj.keys().any(|k| {
        matches!(
            normalized_key(k).as_str(),
            "minmemorymb" | "maxmemorymb" | "port" | "jvmflags" | "jvmargs" | "javapath"
        )
    });
    let auto_eula_val = obj.get("auto_eula").or_else(|| obj.get("autoEula"));

    if has_startup_fields {
        let min_mem = match obj.get("min_memory_mb").or_else(|| obj.get("minMemoryMb")) {
            Some(v) => parse_u32_mem(v, "min_memory_mb")?,
            None => meta.min_memory_mb,
        };
        let max_mem = match obj.get("max_memory_mb").or_else(|| obj.get("maxMemoryMb")) {
            Some(v) => parse_u32_mem(v, "max_memory_mb")?,
            None => meta.max_memory_mb,
        };
        let port = match obj.get("port") {
            Some(v) => v
                .as_u64()
                .and_then(|n| u16::try_from(n).ok())
                .filter(|&p| p > 0)
                .ok_or_else(|| (400, "port must be 1..=65535".to_owned()))?,
            None => meta.port,
        };
        let jvm_flags = match obj
            .get("jvm_flags")
            .or_else(|| obj.get("jvmFlags"))
            .or_else(|| obj.get("jvm_args"))
            .or_else(|| obj.get("jvmArgs"))
        {
            Some(v) => parse_opt_string(v, "jvm_flags")?,
            None => meta.jvm_flags.clone(),
        };
        let java_path = match obj.get("java_path").or_else(|| obj.get("javaPath")) {
            Some(v) => parse_opt_string(v, "java_path")?,
            None => meta.java_path.clone(),
        };
        let auto_eula = match auto_eula_val {
            Some(v) => parse_bool_val(v, "auto_eula")?,
            None => meta.auto_eula,
        };
        crate::servers::set_server_startup(
            app.clone(),
            server_id.to_owned(),
            crate::servers::ServerStartup {
                min_memory_mb: min_mem,
                max_memory_mb: max_mem,
                port,
                jvm_flags,
                java_path,
                auto_eula,
            },
        )
        .await
        .map_err(|e| (400, e))?;
    } else if let Some(v) = auto_eula_val {
        let enabled = parse_bool_val(v, "auto_eula")?;
        crate::servers::set_server_auto_eula(app.clone(), server_id.to_owned(), enabled)
            .await
            .map_err(|e| (400, e))?;
    }

    if let Some(sched_val) = obj.get("schedules") {
        let sched_obj = sched_val
            .as_object()
            .ok_or_else(|| (400, "schedules must be an object".to_owned()))?;
        if let Some(upsert) = sched_obj.get("upsert") {
            let input: crate::servers::ScheduleInput = serde_json::from_value(upsert.clone())
                .map_err(|e| (400, format!("invalid schedule upsert: {e}")))?;
            crate::servers::upsert_server_schedule(app.clone(), server_id.to_owned(), input)
                .await
                .map_err(|e| (400, e))?;
        }
        if let Some(delete_id) = sched_obj.get("delete") {
            let sid = delete_id
                .as_str()
                .ok_or_else(|| (400, "schedules.delete must be a schedule id".to_owned()))?;
            crate::servers::delete_server_schedule(
                app.clone(),
                server_id.to_owned(),
                sid.to_owned(),
            )
            .await
            .map_err(|e| (400, e))?;
        }
    }

    if let Some(toggle_val) = obj
        .get("content_toggle")
        .or_else(|| obj.get("contentToggle"))
    {
        let t_obj = toggle_val
            .as_object()
            .ok_or_else(|| (400, "content_toggle must be an object".to_owned()))?;
        let folder = t_obj
            .get("folder")
            .and_then(|v| v.as_str())
            .unwrap_or("plugins")
            .to_owned();
        let name = t_obj
            .get("name")
            .or_else(|| t_obj.get("filename"))
            .and_then(|v| v.as_str())
            .ok_or_else(|| (400, "content_toggle.name is required".to_owned()))?
            .to_owned();
        let enable = match t_obj.get("enable") {
            Some(v) => Some(parse_bool_val(v, "content_toggle.enable")?),
            None => None,
        };
        crate::servers::toggle_server_content_state(
            app.clone(),
            server_id.to_owned(),
            folder,
            name,
            enable,
        )
        .await
        .map_err(|e| (400, e))?;
    }

    let mut final_id = server_id.to_owned();
    if let Some(name_val) = obj.get("name") {
        let new_name = name_val
            .as_str()
            .ok_or_else(|| (400, "name must be a string".to_owned()))?;
        final_id =
            crate::servers::rename_server(app.clone(), server_id.to_owned(), new_name.to_owned())
                .await
                .map_err(|e| (400, e))?;
    }

    trace(app).record(
        "dev_write",
        "servers",
        format!("[DEV WRITE] updated server {server_id} -> {final_id}"),
        None,
    );
    Ok(serde_json::json!({
        "ok": true,
        "id": final_id,
    }))
}

async fn http_update_instance_settings(
    app: &AppHandle,
    id: &str,
    req: &HttpRequest,
) -> HttpResponse {
    let body: serde_json::Value = match serde_json::from_slice(&req.body) {
        Ok(v) => v,
        Err(e) => {
            return HttpResponse::json(
                400,
                serde_json::json!({"error": format!("invalid JSON: {e}")}),
            );
        }
    };
    match apply_instance_update(app, id, body).await {
        Ok(v) => HttpResponse::json(200, v),
        Err((status, msg)) => HttpResponse::json(status, serde_json::json!({"error": msg})),
    }
}

async fn http_toggle_instance_content(
    app: &AppHandle,
    id: &str,
    req: &HttpRequest,
) -> HttpResponse {
    let body: serde_json::Value = match serde_json::from_slice(&req.body) {
        Ok(v) => v,
        Err(e) => {
            return HttpResponse::json(
                400,
                serde_json::json!({"error": format!("invalid JSON: {e}")}),
            );
        }
    };
    match apply_instance_content_toggle(app, id, body).await {
        Ok(v) => HttpResponse::json(200, v),
        Err((status, msg)) => HttpResponse::json(status, serde_json::json!({"error": msg})),
    }
}

async fn http_update_server_settings(app: &AppHandle, id: &str, req: &HttpRequest) -> HttpResponse {
    let body: serde_json::Value = match serde_json::from_slice(&req.body) {
        Ok(v) => v,
        Err(e) => {
            return HttpResponse::json(
                400,
                serde_json::json!({"error": format!("invalid JSON: {e}")}),
            );
        }
    };
    match apply_server_update(app, id, body).await {
        Ok(v) => HttpResponse::json(200, v),
        Err((status, msg)) => HttpResponse::json(status, serde_json::json!({"error": msg})),
    }
}

fn validate_gui_action(action: &serde_json::Value) -> Result<&str, (u16, String)> {
    let obj = action
        .as_object()
        .ok_or_else(|| (400, "GUI action payload must be a JSON object".to_owned()))?;
    for forbidden in ["script", "eval", "code", "js", "javascript"] {
        if obj.contains_key(forbidden) {
            return Err((
                403,
                "arbitrary script evaluation is forbidden in GUI control bridge".to_owned(),
            ));
        }
    }
    let kind = obj
        .get("action")
        .and_then(|v| v.as_str())
        .map(str::trim)
        .ok_or_else(|| (400, "GUI action requires 'action' field".to_owned()))?;
    match kind {
        "snapshot" | "navigate" | "click" | "fill" | "press_key" => Ok(kind),
        other => Err((400, format!("unsupported GUI action: {other}"))),
    }
}

async fn await_gui_receiver(
    rx: oneshot::Receiver<Result<serde_json::Value, String>>,
    timeout: Duration,
    on_cleanup: impl FnOnce(),
) -> Result<serde_json::Value, (u16, String)> {
    match tokio::time::timeout(timeout, rx).await {
        Ok(Ok(Ok(value))) => Ok(value),
        Ok(Ok(Err(err))) => Err((400, err)),
        Ok(Err(_)) => {
            on_cleanup();
            Err((503, "GUI control channel closed".to_owned()))
        }
        Err(_) => {
            on_cleanup();
            Err((
                504,
                "GUI action timed out waiting for WebView response".to_owned(),
            ))
        }
    }
}

async fn dispatch_gui_action(
    app: &AppHandle,
    action: serde_json::Value,
) -> Result<serde_json::Value, (u16, String)> {
    let kind = validate_gui_action(&action)?.to_owned();
    let started = Instant::now();
    let state = app.state::<GuiActionState>();
    let seq = state.seq.fetch_add(1, Ordering::Relaxed);
    let request_id = format!("gui-{}-{seq}", now_ms());
    let (tx, rx) = oneshot::channel();
    {
        let mut guard = match state.pending.lock() {
            Ok(g) => g,
            Err(p) => p.into_inner(),
        };
        guard.insert(request_id.clone(), tx);
    }

    let cleanup = || {
        if let Ok(mut guard) = state.pending.lock() {
            guard.remove(&request_id);
        }
    };

    let Some(window) = app.get_webview_window("main") else {
        cleanup();
        return Err((503, "main WebView window unavailable".to_owned()));
    };
    if let Err(err) = window.emit(
        "twilight-debug-gui-action",
        serde_json::json!({
            "requestId": request_id,
            "action": action,
        }),
    ) {
        cleanup();
        return Err((503, format!("failed to emit GUI action: {err}")));
    }

    let result = await_gui_receiver(rx, Duration::from_secs(10), cleanup).await;
    let elapsed_ms = started.elapsed().as_millis() as u64;
    let status_note = if result.is_ok() { "ok" } else { "err" };
    trace(app).record(
        "dev_gui",
        "gui",
        format!("[DEV GUI] {kind} -> {status_note}"),
        Some(elapsed_ms),
    );
    result
}

async fn http_gui_action_json(app: &AppHandle, action: serde_json::Value) -> HttpResponse {
    match dispatch_gui_action(app, action).await {
        Ok(value) => HttpResponse::json(200, value),
        Err((status, msg)) => HttpResponse::json(status, serde_json::json!({"error": msg})),
    }
}

#[tauri::command]
pub async fn submit_debug_gui_result(
    app: AppHandle,
    request_id: String,
    ok: bool,
    result: Option<serde_json::Value>,
    error: Option<String>,
) -> Result<(), String> {
    let state = app.state::<GuiActionState>();
    let tx = {
        let mut guard = match state.pending.lock() {
            Ok(g) => g,
            Err(p) => p.into_inner(),
        };
        guard.remove(&request_id)
    };
    if let Some(tx) = tx {
        let payload = if ok {
            Ok(result.unwrap_or(serde_json::Value::Null))
        } else {
            Err(error.unwrap_or_else(|| "GUI action failed".to_owned()))
        };
        let _ = tx.send(payload);
    }
    Ok(())
}

fn json_escape(s: &str) -> String {
    s.replace('\\', "\\\\")
        .replace('"', "\\\"")
        .replace('\n', "\\n")
        .replace('\r', "\\r")
}

async fn handle_mcp_request(
    app: &AppHandle,
    cfg: &RuntimeConfig,
    req: &HttpRequest,
) -> HttpResponse {
    if !cfg.mcp_active() {
        return HttpResponse::json(404, serde_json::json!({"error":"not found"}));
    }
    if req.method != "POST" {
        return HttpResponse::json(405, serde_json::json!({"error":"method not allowed"}));
    }
    if req.path != "/mcp" {
        return HttpResponse::json(404, serde_json::json!({"error":"not found"}));
    }

    let body: serde_json::Value = match serde_json::from_slice(&req.body) {
        Ok(v) => v,
        Err(_) => {
            return HttpResponse::json(
                400,
                serde_json::json!({"jsonrpc":"2.0","id":null,"error":{"code":-32700,"message":"Parse error"}}),
            );
        }
    };

    // Modern Streamable HTTP MCP 2026-07-28 discovery path support via headers can also send body; handle both body and header-driven.
    let method = body
        .get("method")
        .and_then(|v| v.as_str())
        .unwrap_or_default()
        .to_owned();
    let id = body.get("id").cloned().unwrap_or(serde_json::Value::Null);
    let params = body
        .get("params")
        .cloned()
        .unwrap_or_else(|| serde_json::json!({}));
    let is_notification = !body.get("id").is_some() && !method.is_empty();

    // Header-based modern MCP discovery/call hints
    let hdr_method = header_value(&req.headers, "mcp-method").map(str::to_owned);
    let hdr_name = header_value(&req.headers, "mcp-name").map(str::to_owned);
    let effective_method = if !method.is_empty() {
        method.clone()
    } else {
        hdr_method.clone().unwrap_or_default()
    };

    if effective_method == "server/discover" {
        if let Err(err) = authorize(cfg, &req.headers, Permission::ReadState) {
            return mcp_auth_error(err, id);
        }
        return HttpResponse::json(
            200,
            serde_json::json!({
                "jsonrpc":"2.0","id":id,
                "result": mcp_discover_result(app, cfg).await
            }),
        );
    }

    match effective_method.as_str() {
        "initialize" => {
            if let Err(err) = authorize(cfg, &req.headers, Permission::ReadState) {
                return mcp_auth_error(err, id);
            }
            let protocol = params
                .get("protocolVersion")
                .and_then(|v| v.as_str())
                .unwrap_or("2025-11-25");
            HttpResponse::json(
                200,
                serde_json::json!({
                    "jsonrpc":"2.0","id":id,
                    "result":{
                        "protocolVersion": protocol,
                        "capabilities": { "tools": { "listChanged": false }, "resources": { "listChanged": false } },
                        "serverInfo": { "name":"twilightmc-debug", "version": env!("CARGO_PKG_VERSION") }
                    }
                }),
            )
        }
        "notifications/initialized" => {
            if let Err(err) = authorize(cfg, &req.headers, Permission::ReadState) {
                return mcp_auth_error(err, id);
            }
            HttpResponse::json(
                200,
                serde_json::json!({"jsonrpc":"2.0","id":id,"result":{}}),
            )
        }
        "ping" => {
            if let Err(err) = authorize(cfg, &req.headers, Permission::ReadState) {
                return mcp_auth_error(err, id);
            }
            HttpResponse::json(
                200,
                serde_json::json!({"jsonrpc":"2.0","id":id,"result":{}}),
            )
        }
        "tools/list" => {
            if let Err(err) = authorize(cfg, &req.headers, Permission::ReadState) {
                return mcp_auth_error(err, id);
            }
            HttpResponse::json(
                200,
                serde_json::json!({"jsonrpc":"2.0","id":id,"result":{"tools": mcp_tools()}}),
            )
        }
        "resources/list" => {
            if let Err(err) = authorize(cfg, &req.headers, Permission::ReadState) {
                return mcp_auth_error(err, id);
            }
            HttpResponse::json(
                200,
                serde_json::json!({"jsonrpc":"2.0","id":id,"result":{"resources": mcp_resources()}}),
            )
        }
        "resources/read" => {
            let uri = params
                .get("uri")
                .and_then(|v| v.as_str())
                .unwrap_or_default();
            let perm = mcp_resource_permission(uri).unwrap_or(Permission::ReadState);
            if let Err(err) = authorize(cfg, &req.headers, perm) {
                return mcp_auth_error(err, id);
            }
            let (mime, text) = match mcp_read_resource(app, cfg, uri).await {
                Ok(v) => v,
                Err(err) => {
                    return HttpResponse::json(
                        200,
                        serde_json::json!({"jsonrpc":"2.0","id":id,"error":{"code":-32003,"message":err}}),
                    );
                }
            };
            HttpResponse::json(
                200,
                serde_json::json!({
                    "jsonrpc":"2.0","id":id,
                    "result":{"contents":[{"uri":uri,"mimeType":mime,"text":text}]}
                }),
            )
        }
        "tools/call" => {
            let name = params
                .get("name")
                .and_then(|v| v.as_str())
                .or(hdr_name.as_deref())
                .unwrap_or_default();
            let args = params
                .get("arguments")
                .cloned()
                .unwrap_or_else(|| serde_json::json!({}));
            let Some(perm) = mcp_tool_permission(name) else {
                return HttpResponse::json(
                    200,
                    serde_json::json!({"jsonrpc":"2.0","id":id,"error":{"code":-32601,"message":"Unknown tool"}}),
                );
            };
            if let Err(err) = authorize(cfg, &req.headers, perm) {
                return mcp_auth_error(err, id);
            }
            let result = mcp_call_tool(app, cfg, name, args).await;
            HttpResponse::json(
                200,
                serde_json::json!({"jsonrpc":"2.0","id":id,"result":result}),
            )
        }
        _ => {
            if is_notification {
                HttpResponse::json(200, serde_json::json!({"jsonrpc":"2.0","result":{}}))
            } else {
                HttpResponse::json(
                    200,
                    serde_json::json!({"jsonrpc":"2.0","id":id,"error":{"code":-32601,"message":"Method not found"}}),
                )
            }
        }
    }
}

fn mcp_auth_error(err: AuthError, id: serde_json::Value) -> HttpResponse {
    match err {
        AuthError::Unauthorized => HttpResponse::json(
            401,
            serde_json::json!({"jsonrpc":"2.0","id":id,"error":{"code":-32001,"message":"Unauthorized"}}),
        ),
        AuthError::Forbidden => HttpResponse::json(
            200,
            serde_json::json!({"jsonrpc":"2.0","id":id,"error":{"code":-32003,"message":"Forbidden: permission scope not granted"}}),
        ),
    }
}

fn mcp_tools() -> Vec<serde_json::Value> {
    vec![
        serde_json::json!({"name":"twilight_health","description":"Read debug endpoint health (read_state scope)","inputSchema":{"type":"object","properties":{},"additionalProperties":false}}),
        serde_json::json!({"name":"twilight_state","description":"Read debug state and permissions (read_state scope)","inputSchema":{"type":"object","properties":{},"additionalProperties":false}}),
        serde_json::json!({"name":"twilight_events","description":"Read bounded debug trace events (read_events scope)","inputSchema":{"type":"object","properties":{"since":{"type":"integer"},"kind":{"type":"string"},"limit":{"type":"integer"}},"additionalProperties":false}}),
        serde_json::json!({"name":"twilight_logs","description":"Read recent debug trace events (read_logs scope)","inputSchema":{"type":"object","properties":{"tail":{"type":"integer"}},"additionalProperties":false}}),
        serde_json::json!({"name":"twilight_instances","description":"Read redacted instance metadata (read_instances scope)","inputSchema":{"type":"object","properties":{},"additionalProperties":false}}),
        serde_json::json!({"name":"twilight_config","description":"Read redacted settings config (read_config scope)","inputSchema":{"type":"object","properties":{},"additionalProperties":false}}),
        serde_json::json!({"name":"twilight_update_settings","description":"Update GUI-editable launcher settings (write_settings scope; rejects core/secret keys)","inputSchema":{"type":"object","additionalProperties":true}}),
        serde_json::json!({"name":"twilight_update_instance_settings","description":"Update GUI-editable instance name and InstanceSettings overrides (write_instances scope)","inputSchema":{"type":"object","properties":{"instanceId":{"type":"string"},"name":{"type":"string"},"settings":{"type":"object"}},"required":["instanceId"],"additionalProperties":true}}),
        serde_json::json!({"name":"twilight_toggle_instance_content","description":"Enable or disable a mod, resourcepack, or shaderpack on an instance (write_instances scope)","inputSchema":{"type":"object","properties":{"instanceId":{"type":"string"},"kind":{"type":"string","enum":["mod","resourcepack","shaderpack"]},"filename":{"type":"string"},"enable":{"type":"boolean"}},"required":["instanceId","filename","enable"],"additionalProperties":false}}),
        serde_json::json!({"name":"twilight_update_server_settings","description":"Update GUI-editable server properties, startup RAM/JVM args, schedules, auto-EULA, rename, or plugin/mod toggles (write_servers scope)","inputSchema":{"type":"object","properties":{"id":{"type":"string"},"name":{"type":"string"},"properties":{"type":"object"},"minMemoryMb":{"type":"integer"},"maxMemoryMb":{"type":"integer"},"port":{"type":"integer"},"jvmFlags":{"type":["string","null"]},"javaPath":{"type":["string","null"]},"autoEula":{"type":"boolean"},"schedules":{"type":"object"},"contentToggle":{"type":"object"}},"required":["id"],"additionalProperties":true}}),
        serde_json::json!({"name":"twilight_gui_snapshot","description":"Capture active view, modals, alerts, and visible interactive elements (control_gui scope)","inputSchema":{"type":"object","properties":{},"additionalProperties":false}}),
        serde_json::json!({"name":"twilight_gui_navigate","description":"Navigate to a launcher view or tab (control_gui scope)","inputSchema":{"type":"object","properties":{"target":{"type":"string"}},"required":["target"],"additionalProperties":false}}),
        serde_json::json!({"name":"twilight_gui_click","description":"Click a visible button or control by debugId, selector, label, or text (control_gui scope)","inputSchema":{"type":"object","properties":{"debugId":{"type":"string"},"selector":{"type":"string"},"label":{"type":"string"},"text":{"type":"string"}},"additionalProperties":false}}),
        serde_json::json!({"name":"twilight_gui_fill","description":"Fill a visible non-password input/select/textarea and fire Svelte events (control_gui scope)","inputSchema":{"type":"object","properties":{"debugId":{"type":"string"},"selector":{"type":"string"},"label":{"type":"string"},"value":{"type":"string"}},"required":["value"],"additionalProperties":false}}),
        serde_json::json!({"name":"twilight_gui_press_key","description":"Dispatch a keyboard event (e.g. Escape, Enter) to reproduce bugs (control_gui scope)","inputSchema":{"type":"object","properties":{"key":{"type":"string"},"debugId":{"type":"string"},"selector":{"type":"string"},"label":{"type":"string"}},"required":["key"],"additionalProperties":false}}),
    ]
}

fn mcp_resources() -> Vec<serde_json::Value> {
    vec![
        serde_json::json!({"uri":"twilight://health","name":"twilight_health","mimeType":"application/json"}),
        serde_json::json!({"uri":"twilight://state","name":"twilight_state","mimeType":"application/json"}),
        serde_json::json!({"uri":"twilight://events","name":"twilight_events","mimeType":"application/json"}),
        serde_json::json!({"uri":"twilight://logs","name":"twilight_logs","mimeType":"application/json"}),
        serde_json::json!({"uri":"twilight://instances","name":"twilight_instances","mimeType":"application/json"}),
        serde_json::json!({"uri":"twilight://config","name":"twilight_config","mimeType":"application/json"}),
    ]
}

fn mcp_tool_permission(name: &str) -> Option<Permission> {
    match name {
        "twilight_health" | "twilight_state" => Some(Permission::ReadState),
        "twilight_events" => Some(Permission::ReadEvents),
        "twilight_logs" => Some(Permission::ReadLogs),
        "twilight_instances" => Some(Permission::ReadInstances),
        "twilight_config" => Some(Permission::ReadConfig),
        "twilight_update_settings" => Some(Permission::WriteSettings),
        "twilight_update_instance_settings" | "twilight_toggle_instance_content" => {
            Some(Permission::WriteInstances)
        }
        "twilight_update_server_settings" => Some(Permission::WriteServers),
        "twilight_gui_snapshot"
        | "twilight_gui_navigate"
        | "twilight_gui_click"
        | "twilight_gui_fill"
        | "twilight_gui_press_key" => Some(Permission::ControlGui),
        _ => None,
    }
}

fn mcp_resource_permission(uri: &str) -> Option<Permission> {
    match uri {
        "twilight://health" | "twilight://state" => Some(Permission::ReadState),
        "twilight://events" => Some(Permission::ReadEvents),
        "twilight://logs" => Some(Permission::ReadLogs),
        "twilight://instances" => Some(Permission::ReadInstances),
        "twilight://config" => Some(Permission::ReadConfig),
        _ => None,
    }
}

async fn mcp_read_resource(
    app: &AppHandle,
    cfg: &RuntimeConfig,
    uri: &str,
) -> Result<(String, String), String> {
    let req = HttpRequest {
        method: "GET".into(),
        path: "".into(),
        query: "".into(),
        headers: vec![],
        body: vec![],
    };
    let value = match uri {
        "twilight://health" => {
            serde_json::to_value(http_health(app, cfg, &req).await.body_json()).unwrap_or_default()
        }
        "twilight://state" => {
            serde_json::to_value(http_state(app, cfg, &req).await.body_json()).unwrap_or_default()
        }
        "twilight://events" => serde_json::json!({"events": trace(app).since(0)}),
        "twilight://logs" => serde_json::json!({"events": trace(app).snapshot()}),
        "twilight://instances" => http_instances(app, cfg, &req).await.body_json(),
        "twilight://config" => http_config(app, cfg, &req).await.body_json(),
        _ => return Err("Unknown resource".to_owned()),
    };
    Ok((
        "application/json".to_owned(),
        serde_json::to_string_pretty(&value).unwrap_or_else(|_| "{}".to_owned()),
    ))
}

impl HttpResponse {
    fn body_json(&self) -> serde_json::Value {
        serde_json::from_slice(&self.body).unwrap_or(serde_json::Value::Null)
    }
}

async fn mcp_call_tool(
    app: &AppHandle,
    cfg: &RuntimeConfig,
    name: &str,
    args: serde_json::Value,
) -> serde_json::Value {
    let req = HttpRequest {
        method: "GET".into(),
        path: "".into(),
        query: "".into(),
        headers: vec![],
        body: vec![],
    };
    let mut is_error = false;
    let payload = match name {
        "twilight_health" => http_health(app, cfg, &req).await.body_json(),
        "twilight_state" => http_state(app, cfg, &req).await.body_json(),
        "twilight_events" => {
            let since = args.get("since").and_then(|v| v.as_u64()).unwrap_or(0);
            let kind = args
                .get("kind")
                .and_then(|v| v.as_str())
                .map(|s| s.to_ascii_lowercase());
            let limit = args.get("limit").and_then(|v| v.as_u64()).unwrap_or(200) as usize;
            let mut events = trace(app).since(since);
            if let Some(kind) = kind {
                events.retain(|e| e.kind.to_ascii_lowercase() == kind);
            }
            events.truncate(limit.min(500));
            serde_json::json!({"events": events})
        }
        "twilight_logs" => {
            let tail = args.get("tail").and_then(|v| v.as_u64()).unwrap_or(200) as usize;
            let mut events = trace(app).snapshot();
            if events.len() > tail {
                events = events.split_off(events.len() - tail);
            }
            serde_json::json!({"events": events})
        }
        "twilight_instances" => http_instances(app, cfg, &req).await.body_json(),
        "twilight_config" => http_config(app, cfg, &req).await.body_json(),
        "twilight_update_settings" => match apply_settings_json(app, args).await {
            Ok(v) => v,
            Err((_, msg)) => {
                is_error = true;
                serde_json::json!({"error": msg})
            }
        },
        "twilight_update_instance_settings" => {
            let id = args
                .get("instanceId")
                .or_else(|| args.get("instance_id"))
                .and_then(|v| v.as_str())
                .unwrap_or_default()
                .to_owned();
            match apply_instance_update(app, &id, args).await {
                Ok(v) => v,
                Err((_, msg)) => {
                    is_error = true;
                    serde_json::json!({"error": msg})
                }
            }
        }
        "twilight_toggle_instance_content" => {
            let id = args
                .get("instanceId")
                .or_else(|| args.get("instance_id"))
                .and_then(|v| v.as_str())
                .unwrap_or_default()
                .to_owned();
            match apply_instance_content_toggle(app, &id, args).await {
                Ok(v) => v,
                Err((_, msg)) => {
                    is_error = true;
                    serde_json::json!({"error": msg})
                }
            }
        }
        "twilight_update_server_settings" => {
            let id = args
                .get("id")
                .or_else(|| args.get("serverId"))
                .and_then(|v| v.as_str())
                .unwrap_or_default()
                .to_owned();
            match apply_server_update(app, &id, args).await {
                Ok(v) => v,
                Err((_, msg)) => {
                    is_error = true;
                    serde_json::json!({"error": msg})
                }
            }
        }
        "twilight_gui_snapshot"
        | "twilight_gui_navigate"
        | "twilight_gui_click"
        | "twilight_gui_fill"
        | "twilight_gui_press_key" => {
            let mut action = args.as_object().cloned().unwrap_or_default();
            let action_name = match name {
                "twilight_gui_snapshot" => "snapshot",
                "twilight_gui_navigate" => "navigate",
                "twilight_gui_click" => "click",
                "twilight_gui_fill" => "fill",
                "twilight_gui_press_key" => "press_key",
                _ => "",
            };
            action.insert(
                "action".to_owned(),
                serde_json::Value::String(action_name.to_owned()),
            );
            match dispatch_gui_action(app, serde_json::Value::Object(action)).await {
                Ok(v) => v,
                Err((_, msg)) => {
                    is_error = true;
                    serde_json::json!({"error": msg})
                }
            }
        }
        _ => {
            is_error = true;
            serde_json::json!({"error":"unknown tool"})
        }
    };
    serde_json::json!({
        "content": [{"type":"text","text": serde_json::to_string_pretty(&payload).unwrap_or_else(|_| "{}".to_owned())}],
        "structuredContent": payload,
        "isError": is_error
    })
}

async fn mcp_discover_result(_app: &AppHandle, cfg: &RuntimeConfig) -> serde_json::Value {
    serde_json::json!({
        "serverInfo": { "name":"twilightmc-debug", "version": env!("CARGO_PKG_VERSION") },
        "capabilities": { "tools": mcp_tools(), "resources": mcp_resources() },
        "endpoints": { "mcp": format!("https://127.0.0.1:{}/mcp", cfg.mcp_port) },
        "_meta": { "transport":"streamable-http", "tls": true }
    })
}

pub fn now_ms() -> u64 {
    SystemTime::now()
        .duration_since(UNIX_EPOCH)
        .map(|d| d.as_millis() as u64)
        .unwrap_or(0)
}

pub fn redact_text(text: &str) -> String {
    let mut out = text.to_owned();

    // Redact debug API keys first.
    let mut search_from = 0;
    loop {
        let lower = out.to_ascii_lowercase();
        let Some(rel) = lower[search_from..].find("twdbg_") else {
            break;
        };
        let idx = search_from + rel;
        let tail = &out[idx..];
        let end = tail
            .find(|c: char| !(c.is_ascii_alphanumeric() || c == '_' || c == '-'))
            .unwrap_or(tail.len());
        if end <= 6 {
            search_from = idx + 6;
            continue;
        }
        out.replace_range(idx..idx + end, REDACTED);
        search_from = idx + REDACTED.len();
    }

    // Authorization: Bearer ... (every occurrence, not just the first)
    {
        let mut search_from = 0;
        loop {
            let lower = out.to_ascii_lowercase();
            let Some(idx) = lower[search_from..]
                .find("bearer ")
                .map(|rel| search_from + rel)
            else {
                break;
            };
            let tail = &out[idx + 7..];
            let end = tail
                .find(|c: char| c.is_whitespace() || c == '"' || c == ',')
                .unwrap_or(tail.len());
            if end > 0 {
                out.replace_range(idx + 7..idx + 7 + end, REDACTED);
            }
            search_from = idx + 7 + end;
        }
    }

    for key in [
        "accesstoken=",
        "access_token=",
        "refresh_token=",
        "clienttoken=",
        "client_token=",
        "password=",
        "secret=",
        "api_key=",
        "apikey=",
        "debug_api_key=",
        "debugapikey=",
        "curseforge_api_key=",
        "curseforgeapikey=",
        "modrinth_token=",
        "modrinthtoken=",
        "technic_api_key=",
        "technicapikey=",
        "pastebin_api_token=",
        "pastebinapitoken=",
        "x-twilight-debug-key:",
    ] {
        let mut search_from = 0;
        loop {
            let lower = out.to_ascii_lowercase();
            let Some(rel) = lower[search_from..].find(key) else {
                break;
            };
            let idx = search_from + rel + key.len();
            let tail = &out[idx..];
            let trimmed = tail.trim_start();
            let trim_off = tail.len() - trimmed.len();
            let start = idx + trim_off;
            let tail2 = &out[start..];
            let end = tail2
                .find(|c: char| c.is_whitespace() || c == '"' || c == ',' || c == '&' || c == '}')
                .unwrap_or(tail2.len());
            if end == 0 {
                search_from = idx;
                continue;
            }
            out.replace_range(start..start + end, REDACTED);
            search_from = start + REDACTED.len();
        }
    }

    // JSON `"key": "value"` / `"apiKey": "value"` forms (P3-4): redact the
    // VALUE, keep the key name. Sensitive names = normalized name is `key`
    // or contains key/token/secret/password.
    {
        let sensitive_name = |raw: &str| {
            let norm: String = raw
                .chars()
                .filter(|c| *c != '_')
                .collect::<String>()
                .to_ascii_lowercase();
            norm == "key"
                || norm.contains("key")
                || norm.contains("token")
                || norm.contains("secret")
                || norm.contains("password")
                || norm == "authorization"
        };
        let mut search_from = 0;
        while let Some(open) = out[search_from..].find('"').map(|r| search_from + r) {
            let close = match out[open + 1..].find('"') {
                Some(rel) => open + 1 + rel,
                None => break,
            };
            let name = &out[open + 1..close];
            let mut pos = close + 1;
            let bytes = out.as_bytes();
            while pos < bytes.len() && bytes[pos].is_ascii_whitespace() {
                pos += 1;
            }
            if bytes.get(pos) != Some(&b':') || !sensitive_name(name) {
                search_from = close + 1;
                continue;
            }
            pos += 1;
            while pos < bytes.len() && bytes[pos].is_ascii_whitespace() {
                pos += 1;
            }
            if bytes.get(pos) != Some(&b'"') {
                search_from = close + 1;
                continue;
            }
            let value_start = pos + 1;
            let value_end_rel = match out[value_start..].find('"') {
                Some(rel) => rel,
                None => break,
            };
            let value_end = value_start + value_end_rel;
            if value_end > value_start {
                out.replace_range(value_start..value_end, REDACTED);
                search_from = value_start + REDACTED.len() + 1;
            } else {
                search_from = close + 1;
            }
        }
    }

    for marker in [
        "accessToken",
        "access_token",
        "refresh_token",
        "clientToken",
        "client_token",
        "Authorization:",
        "authorization:",
        "api_key",
        "apiKey",
        "debug_api_key",
        "debugApiKey",
        "curseforge_api_key",
        "curseforgeApiKey",
        "modrinth_token",
        "modrinthToken",
        "technic_api_key",
        "technicApiKey",
        "pastebin_api_token",
        "pastebinApiToken",
        "password",
        "secret",
    ] {
        let needle = marker.to_ascii_lowercase();
        let mut from = 0;
        loop {
            let lower = out.to_ascii_lowercase();
            let Some(rel) = lower[from..].find(&needle) else {
                break;
            };
            let idx = from + rel;
            let end = idx + marker.len();
            // Keep JSON keys intact: a quoted key name is never redacted,
            // only its value was (the JSON pass above).
            let quoted = idx > 0
                && out.as_bytes().get(idx - 1) == Some(&b'"')
                && out.as_bytes().get(end) == Some(&b'"');
            if quoted {
                from = end;
                continue;
            }
            out.replace_range(idx..end, REDACTED);
            from = idx + REDACTED.len();
        }
    }
    out
}

#[derive(Debug, Clone, Serialize, Deserialize)]
#[serde(rename_all = "camelCase")]
pub struct DebugProtocolConfig {
    pub dev_mode: bool,
    pub http_enabled: bool,
    pub http_port: u16,
    pub http_tls: bool,
    pub mcp_enabled: bool,
    pub mcp_port: u16,
    pub require_api_key: bool,
    pub api_key_configured: bool,
    pub api_key: Option<String>,
    pub permissions: DebugPermissions,
    pub cert_path: Option<String>,
    pub bind: String,
    pub effective_http_enabled: bool,
    pub effective_mcp_enabled: bool,
}

#[tauri::command]
pub async fn get_debug_protocol_config(app: AppHandle) -> Result<DebugProtocolConfig, String> {
    let settings = load_settings(&settings_path(&app).await?).await;
    let cfg = RuntimeConfig::from_settings(&settings);
    Ok(DebugProtocolConfig {
        dev_mode: cfg.dev_mode,
        http_enabled: cfg.http_enabled,
        http_port: cfg.http_port,
        http_tls: cfg.http_tls,
        mcp_enabled: cfg.mcp_enabled,
        mcp_port: cfg.mcp_port,
        require_api_key: cfg.require_api_key,
        api_key_configured: cfg.api_key.is_some(),
        // Masked on the way to the UI (P3-2): the full key is returned once
        // by generate_debug_api_key at creation time only.
        api_key: cfg.api_key.as_deref().map(mask_debug_api_key),
        permissions: cfg.permissions,
        cert_path: tls_dir(&app)
            .await
            .ok()
            .map(|p| p.join("cert.pem").display().to_string()),
        bind: "127.0.0.1".to_owned(),
        effective_http_enabled: cfg.http_active(),
        effective_mcp_enabled: cfg.mcp_active(),
    })
}

#[derive(Debug, Clone, Serialize, Deserialize)]
#[serde(rename_all = "camelCase")]
pub struct SetDebugProtocolConfigInput {
    pub http_enabled: bool,
    pub http_port: u16,
    pub http_tls: bool,
    pub mcp_enabled: bool,
    pub mcp_port: u16,
    pub require_api_key: bool,
    pub permissions: DebugPermissions,
}

#[tauri::command]
pub async fn set_debug_protocol_config(
    app: AppHandle,
    config: SetDebugProtocolConfigInput,
) -> Result<(), String> {
    if config.http_port == 0 || config.mcp_port == 0 {
        return Err("debug ports must be between 1 and 65535".to_owned());
    }
    let mut settings = load_settings(&settings_path(&app).await?).await;
    settings.debug_http_enabled = config.http_enabled;
    settings.debug_http_port = config.http_port;
    settings.debug_http_tls = config.http_tls;
    settings.debug_mcp_enabled = config.mcp_enabled;
    settings.debug_mcp_port = config.mcp_port;
    settings.debug_require_api_key = config.require_api_key;
    settings.debug_permissions = config.permissions;
    // keep legacy fields in sync for migration
    settings.debug_protocol_enabled = config.http_enabled;
    settings.debug_protocol_port = config.http_port;
    crate::accounts::save_settings(&settings_path(&app).await?, &settings).await?;
    sync_server(&app).await;
    Ok(())
}

#[tauri::command]
pub async fn generate_debug_api_key(app: AppHandle) -> Result<String, String> {
    let mut bytes = [0u8; 16];
    // OS CSPRNG (P3-1): never derive an auth secret from time/pid/xorshift.
    getrandom::fill(&mut bytes).map_err(|e| format!("cannot generate debug API key: {e}"))?;
    let key = format!(
        "twdbg_{}",
        bytes.iter().map(|b| format!("{b:02x}")).collect::<String>()
    );
    let mut settings = load_settings(&settings_path(&app).await?).await;
    settings.debug_api_key = Some(key.clone());
    crate::accounts::save_settings(&settings_path(&app).await?, &settings).await?;
    sync_server(&app).await;
    Ok(key)
}

#[tauri::command]
pub async fn clear_debug_api_key(app: AppHandle) -> Result<(), String> {
    let mut settings = load_settings(&settings_path(&app).await?).await;
    settings.debug_api_key = None;
    crate::accounts::save_settings(&settings_path(&app).await?, &settings).await?;
    sync_server(&app).await;
    Ok(())
}

#[tauri::command]
pub async fn list_debug_trace(
    app: AppHandle,
    since: Option<u64>,
) -> Result<Vec<DebugEvent>, String> {
    Ok(trace(&app).since(since.unwrap_or(0)))
}

#[tauri::command]
pub async fn export_debug_trace(app: AppHandle) -> Result<String, String> {
    let events = trace(&app).snapshot();
    serde_json::to_string_pretty(&serde_json::json!({
        "exportedAtMs": now_ms(),
        "events": events,
    }))
    .map_err(|e| e.to_string())
}

#[tauri::command]
pub async fn report_ui_error(
    app: AppHandle,
    kind: String,
    source: String,
    summary: String,
) -> Result<(), String> {
    let settings = load_settings(&settings_path(&app).await?).await;
    let cfg = RuntimeConfig::from_settings(&settings);
    if !(cfg.dev_mode && (cfg.http_enabled || cfg.mcp_enabled || settings.debug_protocol_enabled)) {
        // Still allow recording if dev_mode + legacy flag? keep simple: any debug endpoint enabled
    }
    if !cfg.dev_mode {
        return Ok(());
    }
    let kind = match kind.as_str() {
        "ipc_ok" | "ipc_err" | "ui_error" | "launch_event" | "download" => kind,
        _ => "ui_error".to_owned(),
    };
    trace(&app).record(kind, source, summary, None);
    Ok(())
}

#[cfg(test)]
mod tests {
    use super::*;
    use std::sync::{Arc as StdArc, Once};
    use tokio::io::AsyncWriteExt;
    use tokio::net::TcpStream;

    fn ensure_crypto_provider() {
        static ONCE: Once = Once::new();
        ONCE.call_once(|| {
            let _ = rustls::crypto::ring::default_provider().install_default();
        });
    }

    #[test]
    fn ring_buffer_is_bounded() {
        let trace = DebugTrace::default();
        for i in 0..(MAX_EVENTS + 20) {
            trace.record("ipc_ok", "test", format!("event {i}"), None);
        }
        let events = trace.snapshot();
        assert_eq!(events.len(), MAX_EVENTS);
        assert_eq!(events.first().map(|e| e.seq), Some(21));
        assert_eq!(events.last().map(|e| e.seq), Some((MAX_EVENTS + 20) as u64));
    }

    #[test]
    fn redaction_masks_sensitive_markers() {
        let text = "Authorization: Bearer abc.def.ghi accessToken=secret password=hunter2 twdbg_0123456789abcdef0123456789abcdef";
        let redacted = redact_text(text);
        assert!(!redacted.contains("abc.def.ghi"));
        assert!(!redacted.contains("secret"));
        assert!(!redacted.contains("hunter2"));
        assert!(!redacted.contains("twdbg_0123456789abcdef0123456789abcdef"));
        assert!(redacted.contains(REDACTED));
    }

    #[test]
    fn redaction_masks_json_values_not_keys() {
        let redacted = redact_text(r#"{"key":"hunter2","apiKey":"abc123","name":"Steve"}"#);
        assert!(!redacted.contains("hunter2"), "{redacted}");
        assert!(!redacted.contains("abc123"), "{redacted}");
        assert!(redacted.contains("Steve"), "{redacted}");
        assert!(redacted.contains("\"key\""), "{redacted}");
    }

    #[test]
    fn host_and_origin_gate_rejects_rebinding() {
        let port = 28445u16;
        let ok = vec![("Host".to_owned(), format!("127.0.0.1:{port}"))];
        assert!(validate_host_and_origin(&ok, port).is_ok());
        let ok_local = vec![("host".to_owned(), format!("localhost:{port}"))];
        assert!(validate_host_and_origin(&ok_local, port).is_ok());
        let ok_v6 = vec![("Host".to_owned(), format!("[::1]:{port}"))];
        assert!(validate_host_and_origin(&ok_v6, port).is_ok());
        // missing / foreign / wrong-port Host
        assert!(validate_host_and_origin(&[], port).is_err());
        assert!(
            validate_host_and_origin(
                &[("Host".to_owned(), "evil.example.com:443".to_owned())],
                port
            )
            .is_err()
        );
        assert!(
            validate_host_and_origin(
                &[("Host".to_owned(), format!("127.0.0.1:{}", port + 1))],
                port
            )
            .is_err()
        );
        assert!(
            validate_host_and_origin(&[("Host".to_owned(), "127.0.0.1".to_owned())], port).is_err()
        );
        // browser Origin from a foreign site
        let evil_origin = vec![
            ("Host".to_owned(), format!("127.0.0.1:{port}")),
            ("Origin".to_owned(), "https://evil.example.com".to_owned()),
        ];
        assert!(validate_host_and_origin(&evil_origin, port).is_err());
        let loopback_origin = vec![
            ("Host".to_owned(), format!("localhost:{port}")),
            ("Origin".to_owned(), format!("http://localhost:{port}")),
        ];
        assert!(validate_host_and_origin(&loopback_origin, port).is_ok());
    }

    #[test]
    fn debug_api_key_masking_hides_secret() {
        assert_eq!(
            mask_debug_api_key("twdbg_0123456789abcdef"),
            "twdbg_****...cdef"
        );
        assert_eq!(mask_debug_api_key("x"), "twdbg_****");
        assert_eq!(mask_debug_api_key("twdbg_****...cdef"), "twdbg_****...cdef");
        // Multi-byte keys: byte-index slicing would panic or split a char
        // (e.g. `aßßß` has byte length 7, so `len - 4` lands mid-`ß`).
        assert_eq!(mask_debug_api_key("twdbg_aßßß"), "twdbg_****");
        assert_eq!(
            mask_debug_api_key("custom-日本語キー"),
            "twdbg_****...本語キー"
        );
        assert_eq!(mask_debug_api_key("€€"), "twdbg_****");
        // Short secrets never reveal their trailing characters: a
        // four-character suffix would expose the entire secret.
        assert_eq!(mask_debug_api_key("twdbg_ééab"), "twdbg_****");
        assert_eq!(mask_debug_api_key("twdbg_abcdefgh"), "twdbg_****");
        assert_eq!(mask_debug_api_key("twdbg_abcdefghi"), "twdbg_****...fghi");
        assert_eq!(mask_debug_api_key("shortkey"), "twdbg_****");
    }

    #[test]
    fn localhost_bind_is_loopback_only() {
        let listener = std::net::TcpListener::bind(("127.0.0.1", 0)).expect("bind");
        let addr = listener.local_addr().expect("addr");
        assert!(addr.ip().is_loopback());
    }

    fn test_tls_server_config() -> (TlsAcceptor, reqwest::Certificate) {
        ensure_crypto_provider();
        let cert = rcgen::generate_simple_self_signed(vec![
            "localhost".to_owned(),
            "127.0.0.1".to_owned(),
        ])
        .expect("cert");
        let cert_pem = cert.cert.pem();
        let key_pem = cert.key_pair.serialize_pem();
        let mut cert_reader = std::io::Cursor::new(cert_pem.as_bytes());
        let certs = rustls_pemfile::certs(&mut cert_reader)
            .collect::<Result<Vec<_>, _>>()
            .expect("certs");
        let mut key_reader = std::io::Cursor::new(key_pem.as_bytes());
        let key = rustls_pemfile::private_key(&mut key_reader)
            .expect("key")
            .expect("some key");
        let mut config = tokio_rustls::rustls::ServerConfig::builder()
            .with_no_client_auth()
            .with_single_cert(certs, key)
            .expect("cfg");
        config.alpn_protocols = vec![b"http/1.1".to_vec()];
        let req_cert = reqwest::Certificate::from_pem(cert_pem.as_bytes()).expect("req cert");
        (TlsAcceptor::from(StdArc::new(config)), req_cert)
    }

    async fn spawn_test_http_server(
        tls: bool,
        api_key: Option<String>,
        require_key: bool,
        permissions: DebugPermissions,
    ) -> (
        String,
        tokio::task::JoinHandle<()>,
        Option<reqwest::Certificate>,
    ) {
        let listener = TcpListener::bind(("127.0.0.1", 0)).await.expect("bind");
        let addr = listener.local_addr().expect("addr");
        let (acceptor, req_cert) = if tls {
            let (a, c) = test_tls_server_config();
            (Some(a), Some(c))
        } else {
            (None, None)
        };
        let cfg = RuntimeConfig {
            dev_mode: true,
            http_enabled: true,
            http_port: addr.port(),
            http_tls: tls,
            mcp_enabled: false,
            mcp_port: 0,
            api_key,
            require_api_key: require_key,
            permissions,
        };
        let handle = tokio::spawn(async move {
            if let Ok((stream, _)) = listener.accept().await {
                let app_cfg = cfg;
                // Serve one request with synthetic handling by directly calling handlers through a tiny shim.
                let req = if let Some(acc) = acceptor {
                    let mut tls = acc.accept(stream).await.expect("tls accept");
                    read_http_request(&mut tls)
                        .await
                        .ok()
                        .map(|r| (r, EitherStream::Tls(Box::new(tls))))
                } else {
                    let mut plain = stream;
                    read_http_request(&mut plain)
                        .await
                        .ok()
                        .map(|r| (r, EitherStream::Plain(plain)))
                };
                if let Some((request, mut stream)) = req {
                    let resp = handle_http_request_test(&app_cfg, &request).await;
                    let _ = write_test_response(&mut stream, resp.status, &resp.body).await;
                }
            }
        });
        let scheme = if tls { "https" } else { "http" };
        (
            format!("{scheme}://127.0.0.1:{}", addr.port()),
            handle,
            req_cert,
        )
    }

    enum EitherStream {
        Plain(TcpStream),
        Tls(Box<tokio_rustls::server::TlsStream<TcpStream>>),
    }
    impl tokio::io::AsyncWrite for EitherStream {
        fn poll_write(
            self: std::pin::Pin<&mut Self>,
            cx: &mut std::task::Context<'_>,
            buf: &[u8],
        ) -> std::task::Poll<std::io::Result<usize>> {
            match self.get_mut() {
                EitherStream::Plain(s) => std::pin::Pin::new(s).poll_write(cx, buf),
                EitherStream::Tls(s) => std::pin::Pin::new(s).poll_write(cx, buf),
            }
        }
        fn poll_flush(
            self: std::pin::Pin<&mut Self>,
            cx: &mut std::task::Context<'_>,
        ) -> std::task::Poll<std::io::Result<()>> {
            match self.get_mut() {
                EitherStream::Plain(s) => std::pin::Pin::new(s).poll_flush(cx),
                EitherStream::Tls(s) => std::pin::Pin::new(s).poll_flush(cx),
            }
        }
        fn poll_shutdown(
            self: std::pin::Pin<&mut Self>,
            cx: &mut std::task::Context<'_>,
        ) -> std::task::Poll<std::io::Result<()>> {
            match self.get_mut() {
                EitherStream::Plain(s) => std::pin::Pin::new(s).poll_shutdown(cx),
                EitherStream::Tls(s) => std::pin::Pin::new(s).poll_shutdown(cx),
            }
        }
    }

    async fn write_test_response<S: AsyncWriteExt + Unpin>(
        stream: &mut S,
        status: u16,
        body: &[u8],
    ) -> io::Result<()> {
        let hdr = format!(
            "HTTP/1.1 {status} OK\r\nContent-Type: application/json\r\nContent-Length: {}\r\nConnection: close\r\n\r\n",
            body.len()
        );
        stream.write_all(hdr.as_bytes()).await?;
        stream.write_all(body).await?;
        stream.flush().await
    }

    async fn handle_http_request_test(cfg: &RuntimeConfig, req: &HttpRequest) -> HttpResponse {
        let (perm, route) = match match_http_route(&req.method, &req.path) {
            Ok(v) => v,
            Err(resp) => return resp,
        };
        if let Err(err) = authorize(cfg, &req.headers, perm) {
            return match err {
                AuthError::Unauthorized => {
                    HttpResponse::json(401, serde_json::json!({"error":"unauthorized"}))
                }
                AuthError::Forbidden => {
                    HttpResponse::json(403, serde_json::json!({"error":"forbidden"}))
                }
            };
        }
        match route {
            HttpRoute::Health => HttpResponse::json(200, serde_json::json!({"ok": true})),
            HttpRoute::Events | HttpRoute::Logs => {
                HttpResponse::json(200, serde_json::json!({"events": []}))
            }
            HttpRoute::Instances => HttpResponse::json(200, serde_json::json!({"instances": []})),
            HttpRoute::Config => {
                HttpResponse::json(200, serde_json::json!({"config": {"ok":true}}))
            }
            HttpRoute::State => HttpResponse::json(200, serde_json::json!({"devMode": true})),
            HttpRoute::UpdateSettings => {
                HttpResponse::json(200, serde_json::json!({"ok": true, "updated": true}))
            }
            HttpRoute::UpdateInstanceSettings(id) => {
                HttpResponse::json(200, serde_json::json!({"ok": true, "instanceId": id}))
            }
            HttpRoute::ToggleInstanceContent(id) => {
                HttpResponse::json(200, serde_json::json!({"ok": true, "instanceId": id}))
            }
            HttpRoute::UpdateServerSettings(id) => {
                HttpResponse::json(200, serde_json::json!({"ok": true, "serverId": id}))
            }
            HttpRoute::GuiSnapshot => {
                HttpResponse::json(200, serde_json::json!({"ok": true, "view": "home"}))
            }
            HttpRoute::GuiAction => {
                HttpResponse::json(200, serde_json::json!({"ok": true, "dispatched": true}))
            }
        }
    }

    #[tokio::test]
    async fn tls_loopback_https_health_works() {
        let perms = DebugPermissions::default();
        let (url, handle, cert) =
            spawn_test_http_server(true, Some("twdbg_test".into()), true, perms).await;
        let client = reqwest::Client::builder()
            .add_root_certificate(cert.expect("cert"))
            .danger_accept_invalid_hostnames(true)
            .build()
            .expect("client");
        let resp = client
            .get(format!("{url}/health"))
            .header("Authorization", "Bearer twdbg_test")
            .send()
            .await
            .expect("resp");
        assert_eq!(resp.status().as_u16(), 200);
        let _ = handle.await;
    }

    #[tokio::test]
    async fn api_key_and_scope_enforced() {
        let perms = DebugPermissions {
            read_state: true,
            read_events: false,
            read_logs: true,
            read_instances: false,
            read_config: false,
            ..DebugPermissions::default()
        };
        let (url, handle, _cert) =
            spawn_test_http_server(false, Some("twdbg_test".into()), true, perms).await;
        let client = reqwest::Client::new();
        let r401 = client
            .get(format!("{url}/health"))
            .send()
            .await
            .expect("401");
        assert_eq!(r401.status().as_u16(), 401);
        let _ = handle.await;

        let (url, handle, _cert) =
            spawn_test_http_server(false, Some("twdbg_test".into()), true, perms).await;
        let r403 = client
            .get(format!("{url}/events"))
            .header("Authorization", "Bearer twdbg_test")
            .send()
            .await
            .expect("403");
        assert_eq!(r403.status().as_u16(), 403);
        let _ = handle.await;

        let (url, handle, _cert) =
            spawn_test_http_server(false, Some("twdbg_test".into()), true, perms).await;
        let r200 = client
            .get(format!("{url}/health"))
            .header("X-Twilight-Debug-Key", "twdbg_test")
            .send()
            .await
            .expect("200");
        assert_eq!(r200.status().as_u16(), 200);
        let _ = handle.await;
    }

    #[tokio::test]
    async fn plain_http_toggle_works() {
        let perms = DebugPermissions::default();
        let (url, handle, cert) = spawn_test_http_server(false, None, false, perms).await;
        assert!(cert.is_none());
        assert!(url.starts_with("http://"));
        let client = reqwest::Client::new();
        let resp = client
            .get(format!("{url}/health"))
            .send()
            .await
            .expect("resp");
        assert_eq!(resp.status().as_u16(), 200);
        let _ = handle.await;
    }

    async fn spawn_test_mcp_server(
        api_key: &str,
        perms: DebugPermissions,
    ) -> (String, tokio::task::JoinHandle<()>, reqwest::Certificate) {
        let listener = TcpListener::bind(("127.0.0.1", 0)).await.expect("bind");
        let addr = listener.local_addr().expect("addr");
        let (acceptor, cert) = test_tls_server_config();
        let cfg = RuntimeConfig {
            dev_mode: true,
            http_enabled: false,
            http_port: 0,
            http_tls: true,
            mcp_enabled: true,
            mcp_port: addr.port(),
            api_key: Some(api_key.to_owned()),
            require_api_key: true,
            permissions: perms,
        };
        let handle = tokio::spawn(async move {
            loop {
                let Ok((stream, _)) = listener.accept().await else {
                    break;
                };
                let Ok(mut tls) = acceptor.accept(stream).await else {
                    break;
                };
                let Ok(req) = read_http_request(&mut tls).await else {
                    break;
                };
                let resp = handle_mcp_request_test(&cfg, &req).await;
                let _ = write_test_response(&mut tls, resp.status, &resp.body).await;
                // serve multiple requests
            }
        });
        (format!("https://127.0.0.1:{}", addr.port()), handle, cert)
    }

    async fn handle_mcp_request_test(cfg: &RuntimeConfig, req: &HttpRequest) -> HttpResponse {
        if req.path != "/mcp" || req.method != "POST" {
            return HttpResponse::json(404, serde_json::json!({"error":"not found"}));
        }
        let body: serde_json::Value =
            serde_json::from_slice(&req.body).unwrap_or(serde_json::json!({}));
        let method = body
            .get("method")
            .and_then(|v| v.as_str())
            .unwrap_or_default();
        let id = body.get("id").cloned().unwrap_or(serde_json::Value::Null);
        let params = body.get("params").cloned().unwrap_or(serde_json::json!({}));
        match method {
            "initialize" => {
                if let Err(err) = authorize(cfg, &req.headers, Permission::ReadState) {
                    return mcp_auth_error(err, id);
                }
                HttpResponse::json(
                    200,
                    serde_json::json!({"jsonrpc":"2.0","id":id,"result":{"protocolVersion":"2025-11-25","capabilities":{"tools":{}},"serverInfo":{"name":"twilightmc-debug"}}}),
                )
            }
            "tools/list" => {
                if let Err(err) = authorize(cfg, &req.headers, Permission::ReadState) {
                    return mcp_auth_error(err, id);
                }
                HttpResponse::json(
                    200,
                    serde_json::json!({"jsonrpc":"2.0","id":id,"result":{"tools": mcp_tools()}}),
                )
            }
            "tools/call" => {
                let name = params
                    .get("name")
                    .and_then(|v| v.as_str())
                    .unwrap_or_default();
                let Some(perm) = mcp_tool_permission(name) else {
                    return HttpResponse::json(
                        200,
                        serde_json::json!({"jsonrpc":"2.0","id":id,"error":{"code":-32601,"message":"Unknown tool"}}),
                    );
                };
                if let Err(err) = authorize(cfg, &req.headers, perm) {
                    return mcp_auth_error(err, id);
                }
                HttpResponse::json(
                    200,
                    serde_json::json!({"jsonrpc":"2.0","id":id,"result":{"content":[{"type":"text","text":"ok"}]}}),
                )
            }
            "server/discover" => {
                if let Err(err) = authorize(cfg, &req.headers, Permission::ReadState) {
                    return mcp_auth_error(err, id);
                }
                HttpResponse::json(
                    200,
                    serde_json::json!({"jsonrpc":"2.0","id":id,"result":{"serverInfo":{"name":"twilightmc-debug"},"capabilities":{"tools":mcp_tools()}}}),
                )
            }
            _ => HttpResponse::json(
                200,
                serde_json::json!({"jsonrpc":"2.0","id":id,"error":{"code":-32601,"message":"Method not found"}}),
            ),
        }
    }

    #[tokio::test]
    async fn mcp_https_initialize_tools_and_scope() {
        let perms = DebugPermissions {
            read_state: true,
            read_events: false,
            read_logs: true,
            read_instances: true,
            read_config: false,
            ..DebugPermissions::default()
        };
        let (url, handle, cert) = spawn_test_mcp_server("twdbg_test", perms).await;
        let client = reqwest::Client::builder()
            .add_root_certificate(cert)
            .danger_accept_invalid_hostnames(true)
            .build()
            .expect("client");
        let base = format!("{url}/mcp");
        let init = client.post(&base).header("Authorization","Bearer twdbg_test").json(&serde_json::json!({"jsonrpc":"2.0","id":1,"method":"initialize","params":{"protocolVersion":"2025-11-25","capabilities":{},"clientInfo":{"name":"test","version":"1"}}})).send().await.expect("init");
        assert_eq!(init.status().as_u16(), 200);
        let list = client
            .post(&base)
            .header("Authorization", "Bearer twdbg_test")
            .json(&serde_json::json!({"jsonrpc":"2.0","id":2,"method":"tools/list","params":{}}))
            .send()
            .await
            .expect("list");
        assert_eq!(list.status().as_u16(), 200);
        let call = client.post(&base).header("Authorization","Bearer twdbg_test").json(&serde_json::json!({"jsonrpc":"2.0","id":3,"method":"tools/call","params":{"name":"twilight_health","arguments":{}}})).send().await.expect("call");
        assert_eq!(call.status().as_u16(), 200);
        let denied = client.post(&base).header("Authorization","Bearer twdbg_test").json(&serde_json::json!({"jsonrpc":"2.0","id":4,"method":"tools/call","params":{"name":"twilight_events","arguments":{}}})).send().await.expect("denied");
        let body: serde_json::Value = denied.json().await.expect("json");
        assert_eq!(body["error"]["code"], -32003);
        let disc = client
            .post(&base)
            .header("Authorization", "Bearer twdbg_test")
            .json(
                &serde_json::json!({"jsonrpc":"2.0","id":5,"method":"server/discover","params":{}}),
            )
            .send()
            .await
            .expect("disc");
        assert_eq!(disc.status().as_u16(), 200);
        handle.abort();
    }

    #[test]
    fn privileged_scopes_require_api_key_even_when_read_key_optional() {
        let perms = DebugPermissions {
            read_state: true,
            write_settings: true,
            write_instances: true,
            write_servers: true,
            control_gui: true,
            ..DebugPermissions::default()
        };
        let cfg_no_key = RuntimeConfig {
            dev_mode: true,
            http_enabled: true,
            http_port: 28445,
            http_tls: false,
            mcp_enabled: true,
            mcp_port: 28446,
            api_key: None,
            require_api_key: false,
            permissions: perms,
        };
        assert!(authorize(&cfg_no_key, &[], Permission::ReadState).is_ok());
        for priv_perm in [
            Permission::WriteSettings,
            Permission::WriteInstances,
            Permission::WriteServers,
            Permission::ControlGui,
        ] {
            assert!(matches!(
                authorize(&cfg_no_key, &[], priv_perm),
                Err(AuthError::Unauthorized)
            ));
        }

        let cfg_with_key = RuntimeConfig {
            api_key: Some("twdbg_secret".into()),
            ..cfg_no_key
        };
        let valid_hdr = vec![("authorization".to_owned(), "Bearer twdbg_secret".to_owned())];
        let wrong_hdr = vec![("authorization".to_owned(), "Bearer wrong".to_owned())];
        assert!(matches!(
            authorize(&cfg_with_key, &wrong_hdr, Permission::WriteSettings),
            Err(AuthError::Unauthorized)
        ));
        assert!(authorize(&cfg_with_key, &valid_hdr, Permission::WriteSettings).is_ok());
        assert!(authorize(&cfg_with_key, &valid_hdr, Permission::ControlGui).is_ok());

        let cfg_denied = RuntimeConfig {
            permissions: DebugPermissions::default(),
            ..cfg_with_key
        };
        assert!(matches!(
            authorize(&cfg_denied, &valid_hdr, Permission::WriteSettings),
            Err(AuthError::Forbidden)
        ));
    }

    #[tokio::test]
    async fn http_write_and_gui_routes_enforce_scopes_and_mandatory_key() {
        let client = reqwest::Client::new();
        let all_priv = DebugPermissions {
            write_settings: true,
            write_instances: true,
            write_servers: true,
            control_gui: true,
            ..DebugPermissions::default()
        };

        // 1. Even with require_api_key=false, missing configured API key rejects writes/GUI with 401.
        for (method, path) in [
            ("POST", "/settings"),
            ("POST", "/instances/alpha/settings"),
            ("POST", "/instances/alpha/content/toggle"),
            ("POST", "/servers/srv1/settings"),
            ("GET", "/gui/snapshot"),
            ("POST", "/gui/action"),
        ] {
            let (url, handle, _) = spawn_test_http_server(false, None, false, all_priv).await;
            let req = match method {
                "GET" => client.get(format!("{url}{path}")),
                _ => client
                    .post(format!("{url}{path}"))
                    .json(&serde_json::json!({})),
            };
            let resp = req.send().await.expect("resp");
            assert_eq!(resp.status().as_u16(), 401, "{method} {path}");
            let _ = handle.await;
        }

        // 2. Valid key with denied scopes rejects with 403.
        for (method, path) in [
            ("POST", "/settings"),
            ("POST", "/instances/alpha/settings"),
            ("POST", "/instances/alpha/content/toggle"),
            ("POST", "/servers/srv1/settings"),
            ("GET", "/gui/snapshot"),
            ("POST", "/gui/action"),
        ] {
            let (url, handle, _) = spawn_test_http_server(
                false,
                Some("twdbg_test".into()),
                true,
                DebugPermissions::default(),
            )
            .await;
            let req = match method {
                "GET" => client.get(format!("{url}{path}")),
                _ => client
                    .post(format!("{url}{path}"))
                    .json(&serde_json::json!({})),
            };
            let resp = req
                .header("Authorization", "Bearer twdbg_test")
                .send()
                .await
                .expect("resp");
            assert_eq!(resp.status().as_u16(), 403, "{method} {path}");
            let _ = handle.await;
        }

        // 3. Valid key with granted scopes returns 200.
        for (method, path) in [
            ("POST", "/settings"),
            ("POST", "/instances/alpha/settings"),
            ("POST", "/instances/alpha/content/toggle"),
            ("POST", "/servers/srv1/settings"),
            ("GET", "/gui/snapshot"),
            ("POST", "/gui/action"),
        ] {
            let (url, handle, _) =
                spawn_test_http_server(false, Some("twdbg_test".into()), true, all_priv).await;
            let req = match method {
                "GET" => client.get(format!("{url}{path}")),
                _ => client
                    .post(format!("{url}{path}"))
                    .json(&serde_json::json!({})),
            };
            let resp = req
                .header("Authorization", "Bearer twdbg_test")
                .send()
                .await
                .expect("resp");
            assert_eq!(resp.status().as_u16(), 200, "{method} {path}");
            let _ = handle.await;
        }
    }

    #[tokio::test]
    async fn mcp_write_and_gui_tools_enforce_scopes() {
        let perms = DebugPermissions {
            read_state: true,
            write_settings: true,
            write_instances: false,
            write_servers: false,
            control_gui: true,
            ..DebugPermissions::default()
        };
        let (url, handle, cert) = spawn_test_mcp_server("twdbg_test", perms).await;
        let client = reqwest::Client::builder()
            .add_root_certificate(cert)
            .danger_accept_invalid_hostnames(true)
            .build()
            .expect("client");
        let base = format!("{url}/mcp");

        let list = client
            .post(&base)
            .header("Authorization", "Bearer twdbg_test")
            .json(&serde_json::json!({"jsonrpc":"2.0","id":1,"method":"tools/list","params":{}}))
            .send()
            .await
            .expect("list")
            .json::<serde_json::Value>()
            .await
            .expect("json");
        let tool_names: Vec<&str> = list["result"]["tools"]
            .as_array()
            .expect("tools array")
            .iter()
            .filter_map(|t| t["name"].as_str())
            .collect();
        for expected in [
            "twilight_update_settings",
            "twilight_update_instance_settings",
            "twilight_toggle_instance_content",
            "twilight_update_server_settings",
            "twilight_gui_snapshot",
            "twilight_gui_navigate",
            "twilight_gui_click",
            "twilight_gui_fill",
            "twilight_gui_press_key",
        ] {
            assert!(tool_names.contains(&expected), "missing tool {expected}");
        }

        // Granted write_settings & control_gui succeed (200 with result).
        for (id, tool) in [
            (2, "twilight_update_settings"),
            (3, "twilight_gui_snapshot"),
            (4, "twilight_gui_navigate"),
            (5, "twilight_gui_click"),
            (6, "twilight_gui_fill"),
            (7, "twilight_gui_press_key"),
        ] {
            let body: serde_json::Value = client
                .post(&base)
                .header("Authorization", "Bearer twdbg_test")
                .json(&serde_json::json!({"jsonrpc":"2.0","id":id,"method":"tools/call","params":{"name":tool,"arguments":{}}}))
                .send()
                .await
                .expect("call")
                .json()
                .await
                .expect("json");
            assert!(body["result"].is_object(), "expected ok for {tool}: {body}");
        }

        // Denied write_instances & write_servers return JSON-RPC -32003.
        for (id, tool) in [
            (8, "twilight_update_instance_settings"),
            (9, "twilight_toggle_instance_content"),
            (10, "twilight_update_server_settings"),
        ] {
            let body: serde_json::Value = client
                .post(&base)
                .header("Authorization", "Bearer twdbg_test")
                .json(&serde_json::json!({"jsonrpc":"2.0","id":id,"method":"tools/call","params":{"name":tool,"arguments":{}}}))
                .send()
                .await
                .expect("call")
                .json()
                .await
                .expect("json");
            assert_eq!(body["error"]["code"], -32003, "expected -32003 for {tool}");
        }

        handle.abort();
    }

    #[test]
    fn settings_patch_allows_gui_fields_and_rejects_core_and_secret_keys() {
        let mut settings = Settings::default();
        let patch = serde_json::json!({
            "theme": "catppuccin-mocha",
            "locale": "vi-VN",
            "min_memory_mb": 1024,
            "max_memory_mb": 4096,
            "use_cas_links": true,
            "auto_deduplicate_cas": true,
            "blind_mode": true,
            "deaf_mode": false,
            "crash_prompt_enabled": true,
            "modgrade_malware_feed_enabled": true,
            "meta_base_url": "https://meta.example.com"
        });
        let outcome = apply_debug_settings_patch(&mut settings, patch.as_object().expect("obj"))
            .expect("valid patch");
        assert_eq!(settings.theme.as_deref(), Some("dark"));
        assert_eq!(settings.locale.as_deref(), Some("vi-VN"));
        assert_eq!(settings.min_memory_mb, 1024);
        assert_eq!(settings.max_memory_mb, 4096);
        assert!(settings.use_cas_links);
        assert!(settings.auto_deduplicate_cas);
        assert!(settings.blind_mode);
        assert!(!settings.deaf_mode);
        assert!(settings.crash_prompt_enabled);
        assert!(settings.modgrade_malware_feed_enabled);
        assert_eq!(
            settings.meta_base_url.as_deref(),
            Some("https://meta.example.com")
        );
        assert_eq!(outcome.ui_sync["theme"], "catppuccin-mocha");
        assert_eq!(outcome.ui_sync["locale"], "vi-VN");

        let before = serde_json::to_value(&settings).expect("serialize");
        for forbidden in [
            "dev_mode",
            "debug_permissions",
            "debug_api_key",
            "debug_require_api_key",
            "accounts",
            "curseforge_api_key",
            "modrinth_token",
            "pastebin_api_token",
            "technic_api_key",
            "horizon_allow_unsigned_local",
            "twilight_cas",
        ] {
            let bad_patch = serde_json::json!({ forbidden: true });
            let err =
                apply_debug_settings_patch(&mut settings, bad_patch.as_object().expect("obj"))
                    .expect_err("must reject forbidden key");
            assert_eq!(err.0, 403, "expected 403 for {forbidden}");
        }
        let after = serde_json::to_value(&settings).expect("serialize");
        assert_eq!(before, after);
    }

    #[tokio::test]
    async fn gui_action_bridge_rejects_eval_and_handles_roundtrip_or_timeout() {
        assert_eq!(
            validate_gui_action(&serde_json::json!({"action": "click", "eval": "alert(1)"}))
                .expect_err("eval forbidden")
                .0,
            403
        );
        assert_eq!(
            validate_gui_action(&serde_json::json!({"action": "snapshot", "script": "1+1"}))
                .expect_err("script forbidden")
                .0,
            403
        );
        for action in ["snapshot", "navigate", "click", "fill", "press_key"] {
            assert_eq!(
                validate_gui_action(&serde_json::json!({ "action": action })).expect("valid"),
                action
            );
        }

        let (tx, rx) = oneshot::channel();
        let _ = tx.send(Ok(serde_json::json!({"view": "settings"})));
        let ok = await_gui_receiver(rx, Duration::from_millis(50), || {})
            .await
            .expect("roundtrip");
        assert_eq!(ok["view"], "settings");

        let (_tx_pending, rx_pending) = oneshot::channel();
        let cleaned = std::sync::Arc::new(std::sync::atomic::AtomicBool::new(false));
        let cleaned_flag = cleaned.clone();
        let err = await_gui_receiver(rx_pending, Duration::from_millis(15), move || {
            cleaned_flag.store(true, std::sync::atomic::Ordering::SeqCst);
        })
        .await
        .expect_err("timeout");
        assert_eq!(err.0, 504);
        assert!(cleaned.load(std::sync::atomic::Ordering::SeqCst));
    }
}
