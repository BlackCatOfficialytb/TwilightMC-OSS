//! Unified backend task registry (Phase A): task lifecycle, cancellation
//! tokens with parent/child propagation, retry dispatch, throttled
//! `task-event` emissions, and the persisted widget-corner setting.

use std::collections::{HashMap, VecDeque};
use std::sync::atomic::{AtomicU64, Ordering};
use std::sync::{Arc, Mutex};
use std::time::{Duration, Instant, SystemTime, UNIX_EPOCH};

use serde::{Deserialize, Serialize};
use tauri::{AppHandle, Emitter, Manager, State};

use crate::accounts::{load_settings, save_settings, settings_path};
use crate::downloads::DownloadProgressPayload;

const DEFAULT_MAX_FINISHED: usize = 100;
const DEFAULT_EMIT_THROTTLE: Duration = Duration::from_millis(100);
const BACKGROUND_TASKS_CORNER_DEFAULT: &str = "bottom-right";
const BACKGROUND_TASKS_CORNERS: [&str; 4] =
    ["bottom-right", "bottom-left", "top-right", "top-left"];
static TASK_ID_COUNTER: AtomicU64 = AtomicU64::new(0);

#[derive(Debug, Clone, Copy, PartialEq, Eq, Serialize, Deserialize)]
#[serde(rename_all = "snake_case")]
pub enum TaskKind {
    DepCheck,
    Download,
    Modpack,
    Java,
    Horizon,
    CasDedupe,
    ModgradeFeed,
    ServerBackup,
}

#[derive(Debug, Clone, Copy, PartialEq, Eq, Serialize, Deserialize)]
#[serde(rename_all = "snake_case")]
pub enum TaskStatus {
    Queued,
    Running,
    Completed,
    Failed,
    Cancelled,
}

impl TaskStatus {
    fn is_active(self) -> bool {
        matches!(self, TaskStatus::Queued | TaskStatus::Running)
    }

    fn is_terminal(self) -> bool {
        matches!(
            self,
            TaskStatus::Completed | TaskStatus::Failed | TaskStatus::Cancelled
        )
    }
}

#[derive(Debug, Clone, PartialEq, Eq, Serialize, Deserialize)]
#[serde(rename_all = "snake_case")]
pub struct TaskErrorItem {
    pub url: String,
    pub reason: String,
    pub retries: u32,
}

impl TaskErrorItem {
    #[allow(dead_code)]
    pub fn redacted(url: impl AsRef<str>, reason: impl AsRef<str>, retries: u32) -> Self {
        Self {
            url: redact_url(url.as_ref()),
            reason: redact_reason(reason.as_ref()),
            retries,
        }
    }
}

#[derive(Debug, Clone, PartialEq, Serialize, Deserialize)]
#[serde(rename_all = "snake_case")]
pub struct TaskEvent {
    pub task_id: String,
    pub parent_id: Option<String>,
    pub title: String,
    pub kind: TaskKind,
    pub status: TaskStatus,
    pub completed_steps: u64,
    pub total_steps: u64,
    pub downloaded_bytes: u64,
    pub total_bytes: Option<u64>,
    pub speed_bps: Option<u64>,
    pub eta_secs: Option<u64>,
    pub percent: Option<f32>,
    pub active_children: u64,
    pub error_items: Vec<TaskErrorItem>,
    pub created_at: u64,
    pub updated_at: u64,
}

/// Client-side reducer state is keyed by `task_id`; this alias keeps the
/// backend event shape and the reducer's per-task state identical.
#[allow(dead_code)]
pub type BackgroundTaskState = TaskEvent;

fn unix_now() -> u64 {
    SystemTime::now()
        .duration_since(UNIX_EPOCH)
        .map(|d| d.as_secs())
        .unwrap_or(0)
}

fn refresh_derived(event: &mut TaskEvent) {
    event.percent = if let Some(total) = event.total_bytes.filter(|total| *total > 0) {
        Some(((event.downloaded_bytes as f64 / total as f64) * 100.0).clamp(0.0, 100.0) as f32)
    } else if event.total_steps > 0 {
        Some(
            ((event.completed_steps as f64 / event.total_steps as f64) * 100.0).clamp(0.0, 100.0)
                as f32,
        )
    } else {
        None
    };
}

/// Removes query strings, fragments, and userinfo; keeps scheme/host/path so
/// error rows can show a copyable URL without leaking tokens or API keys.
pub fn redact_url(url: &str) -> String {
    let trimmed = url.trim();
    if trimmed.is_empty() {
        return String::new();
    }
    let without_fragment = trimmed
        .split_once('#')
        .map_or(trimmed, |(before, _)| before);
    let base = without_fragment
        .split_once('?')
        .map_or(without_fragment, |(before, _)| before);
    let Some((scheme, rest)) = base.split_once("://") else {
        return base.to_owned();
    };
    let (authority, path) = match rest.split_once('/') {
        Some((authority, path)) => (authority, Some(path)),
        None => (rest, None),
    };
    let authority = authority
        .rsplit_once('@')
        .map_or(authority, |(_, host)| host);
    let mut out = String::with_capacity(base.len());
    out.push_str(scheme);
    out.push_str("://");
    out.push_str(authority);
    if let Some(path) = path {
        out.push('/');
        out.push_str(path);
    }
    out
}

fn is_sensitive_key(key: &str) -> bool {
    let normalized = key
        .trim_matches(|c: char| !c.is_ascii_alphanumeric() && c != '_' && c != '-')
        .to_ascii_lowercase();
    matches!(
        normalized.as_str(),
        "token"
            | "access_token"
            | "refresh_token"
            | "session_token"
            | "api_key"
            | "apikey"
            | "api-key"
            | "x-api-key"
            | "key"
            | "secret"
            | "client_secret"
            | "password"
            | "passwd"
            | "pwd"
            | "auth"
            | "authorization"
            | "session"
            | "cookie"
            | "set-cookie"
            | "credential"
            | "credentials"
            | "x-auth-token"
    ) || normalized.ends_with("_token")
        || normalized.ends_with("_key")
        || normalized.ends_with("-key")
        || normalized.ends_with("_secret")
        || normalized.ends_with("_password")
}

fn redact_embedded_url(token: &str) -> Option<String> {
    let lower = token.to_ascii_lowercase();
    let index = lower.find("http://").or_else(|| lower.find("https://"))?;
    let mut out = String::with_capacity(token.len());
    out.push_str(&token[..index]);
    out.push_str(&redact_url(&token[index..]));
    Some(out)
}

/// Redacts API keys / query tokens / Authorization headers that may appear in
/// error strings before a `TaskErrorItem` is emitted.
pub fn redact_reason(reason: &str) -> String {
    let tokens: Vec<&str> = reason.split_whitespace().collect();
    let mut out: Vec<String> = Vec::with_capacity(tokens.len());
    let mut redact_next = false;
    for token in tokens {
        if redact_next {
            if token.eq_ignore_ascii_case("bearer") {
                out.push(token.to_owned());
                redact_next = true;
            } else {
                out.push("<redacted>".to_owned());
                redact_next = false;
            }
            continue;
        }
        if let Some(redacted) = redact_embedded_url(token) {
            out.push(redacted);
            continue;
        }
        if token.eq_ignore_ascii_case("bearer") {
            out.push(token.to_owned());
            redact_next = true;
            continue;
        }
        let sep = token.find(['=', ':']);
        if let Some(index) = sep {
            let key = &token[..index];
            if is_sensitive_key(key) {
                let value = &token[index + 1..];
                if value.is_empty() {
                    out.push(token.to_owned());
                    redact_next = true;
                } else {
                    out.push(format!(
                        "{}{}<redacted>",
                        &token[..index],
                        &token[index..index + 1]
                    ));
                    if value.eq_ignore_ascii_case("bearer") {
                        redact_next = true;
                    }
                }
                continue;
            }
        }
        out.push(token.to_owned());
    }
    out.join(" ")
}

#[derive(Clone)]
pub struct CancellationToken {
    tx: Arc<tokio::sync::watch::Sender<bool>>,
}

impl Default for CancellationToken {
    fn default() -> Self {
        Self::new()
    }
}

impl CancellationToken {
    pub fn new() -> Self {
        let (tx, _rx) = tokio::sync::watch::channel(false);
        Self { tx: Arc::new(tx) }
    }

    pub fn cancel(&self) {
        self.tx.send_replace(true);
    }

    pub fn is_cancelled(&self) -> bool {
        *self.tx.borrow()
    }

    #[allow(dead_code)]
    pub async fn cancelled(&self) {
        let mut rx = self.tx.subscribe();
        if *rx.borrow() {
            return;
        }
        while rx.changed().await.is_ok() {
            if *rx.borrow() {
                return;
            }
        }
    }
}

#[derive(Debug, Clone)]
pub struct NewTask {
    pub task_id: Option<String>,
    pub parent_id: Option<String>,
    pub title: String,
    pub kind: TaskKind,
    pub total_steps: u64,
    pub total_bytes: Option<u64>,
}

impl NewTask {
    pub fn new(title: impl Into<String>, kind: TaskKind) -> Self {
        Self {
            task_id: None,
            parent_id: None,
            title: title.into(),
            kind,
            total_steps: 0,
            total_bytes: None,
        }
    }

    #[allow(dead_code)]
    pub fn with_parent_id(mut self, parent_id: impl Into<String>) -> Self {
        self.parent_id = Some(parent_id.into());
        self
    }

    pub fn with_total_steps(mut self, total_steps: u64) -> Self {
        self.total_steps = total_steps;
        self
    }

    #[allow(dead_code)]
    pub fn with_total_bytes(mut self, total_bytes: Option<u64>) -> Self {
        self.total_bytes = total_bytes;
        self
    }

    #[cfg(test)]
    fn with_task_id(mut self, task_id: impl Into<String>) -> Self {
        self.task_id = Some(task_id.into());
        self
    }
}

type RetryHandler = Arc<dyn Fn(TaskHandle) + Send + Sync>;
type EventSink = Arc<dyn Fn(&TaskEvent, Option<&DownloadProgressPayload>) + Send + Sync>;

struct TaskEntry {
    event: TaskEvent,
    token: CancellationToken,
    retry: Option<RetryHandler>,
    attempts: u32,
    last_emit: Instant,
    last_progress: Option<(Instant, u64)>,
}

#[derive(Default)]
struct RegistryState {
    tasks: HashMap<String, TaskEntry>,
    order: Vec<String>,
    finished: VecDeque<String>,
}

struct RegistryInner {
    state: Mutex<RegistryState>,
    sink: Mutex<Option<EventSink>>,
    max_finished: usize,
    emit_throttle: Duration,
}

#[derive(Clone)]
pub struct TaskRegistry {
    inner: Arc<RegistryInner>,
}

impl Default for TaskRegistry {
    fn default() -> Self {
        Self::with_options(DEFAULT_MAX_FINISHED, DEFAULT_EMIT_THROTTLE)
    }
}

impl TaskRegistry {
    pub fn with_options(max_finished: usize, emit_throttle: Duration) -> Self {
        Self {
            inner: Arc::new(RegistryInner {
                state: Mutex::new(RegistryState::default()),
                sink: Mutex::new(None),
                max_finished: max_finished.max(1),
                emit_throttle,
            }),
        }
    }

    pub fn attach_sink<F>(&self, sink: F)
    where
        F: Fn(&TaskEvent, Option<&DownloadProgressPayload>) + Send + Sync + 'static,
    {
        if let Ok(mut slot) = self.inner.sink.lock() {
            *slot = Some(Arc::new(sink));
        }
    }

    fn emit(&self, event: &TaskEvent) {
        let legacy = legacy_progress_for(event);
        if let Ok(slot) = self.inner.sink.lock()
            && let Some(sink) = slot.as_ref()
        {
            sink(event, legacy.as_ref());
        }
    }

    fn lock_state(&self) -> std::sync::MutexGuard<'_, RegistryState> {
        self.inner
            .state
            .lock()
            .unwrap_or_else(|poisoned| poisoned.into_inner())
    }

    fn insert_task(&self, spec: NewTask, initial_status: TaskStatus) -> TaskHandle {
        let task_id = spec.task_id.unwrap_or_else(|| {
            format!(
                "task-{}-{}",
                std::process::id(),
                TASK_ID_COUNTER.fetch_add(1, Ordering::Relaxed)
            )
        });
        let now = unix_now();
        let token = CancellationToken::new();
        let mut status = initial_status;
        let (parent_emit, event_to_emit) = {
            let mut state = self.lock_state();
            if let Some(parent_id) = spec.parent_id.as_deref()
                && let Some(parent) = state.tasks.get(parent_id)
                && (parent.token.is_cancelled() || parent.event.status == TaskStatus::Cancelled)
            {
                token.cancel();
                status = TaskStatus::Cancelled;
            }
            let mut event = TaskEvent {
                task_id: task_id.clone(),
                parent_id: spec.parent_id.clone(),
                title: spec.title,
                kind: spec.kind,
                status,
                completed_steps: 0,
                total_steps: spec.total_steps,
                downloaded_bytes: 0,
                total_bytes: spec.total_bytes,
                speed_bps: None,
                eta_secs: None,
                percent: None,
                active_children: 0,
                error_items: Vec::new(),
                created_at: now,
                updated_at: now,
            };
            refresh_derived(&mut event);
            let entry = TaskEntry {
                event: event.clone(),
                token: token.clone(),
                retry: None,
                attempts: 0,
                last_emit: Instant::now(),
                last_progress: None,
            };
            state.tasks.insert(task_id.clone(), entry);
            state.order.push(task_id.clone());
            if status.is_terminal() {
                mark_finished(&mut state, &task_id, self.inner.max_finished);
            }
            let parent_emit = refresh_parent_children(&mut state, spec.parent_id.as_deref(), now);
            (parent_emit, event)
        };
        if let Some(parent) = parent_emit {
            self.emit(&parent);
        }
        self.emit(&event_to_emit);
        TaskHandle {
            registry: self.clone(),
            task_id,
            token,
        }
    }

    pub fn start(&self, spec: NewTask) -> TaskHandle {
        self.insert_task(spec, TaskStatus::Running)
    }

    #[allow(dead_code)]
    pub fn enqueue(&self, spec: NewTask) -> TaskHandle {
        self.insert_task(spec, TaskStatus::Queued)
    }

    pub fn list_tasks(&self) -> Vec<TaskEvent> {
        let state = self.lock_state();
        state
            .order
            .iter()
            .filter_map(|id| state.tasks.get(id).map(|entry| entry.event.clone()))
            .collect()
    }

    #[cfg(test)]
    fn task(&self, task_id: &str) -> Option<TaskEvent> {
        self.lock_state()
            .tasks
            .get(task_id)
            .map(|entry| entry.event.clone())
    }

    #[allow(dead_code)]
    fn transition_running(&self, task_id: &str) -> Option<TaskEvent> {
        let now = unix_now();
        let event = {
            let mut state = self.lock_state();
            let entry = state.tasks.get_mut(task_id)?;
            if entry.event.status == TaskStatus::Queued {
                entry.event.status = TaskStatus::Running;
                entry.event.updated_at = now;
                refresh_derived(&mut entry.event);
                entry.last_emit = Instant::now();
            }
            entry.event.clone()
        };
        self.emit(&event);
        Some(event)
    }

    fn update_progress<F>(&self, task_id: &str, mutate: F) -> Option<TaskEvent>
    where
        F: FnOnce(&mut TaskEvent),
    {
        let now = unix_now();
        let mut emit_now = None;
        let current = {
            let mut state = self.lock_state();
            let entry = state.tasks.get_mut(task_id)?;
            if !entry.event.status.is_active() {
                return Some(entry.event.clone());
            }
            mutate(&mut entry.event);
            entry.event.updated_at = now;
            let now_i = Instant::now();
            if let Some((prev_time, prev_bytes)) = entry.last_progress {
                let elapsed = now_i.duration_since(prev_time).as_secs_f64();
                let delta_bytes = entry.event.downloaded_bytes.saturating_sub(prev_bytes);
                if elapsed > 0.0 && delta_bytes > 0 {
                    let speed = (delta_bytes as f64 / elapsed).round() as u64;
                    entry.event.speed_bps = Some(speed);
                    if let Some(total) = entry.event.total_bytes {
                        if total > entry.event.downloaded_bytes && speed > 0 {
                            let remaining = total - entry.event.downloaded_bytes;
                            entry.event.eta_secs =
                                Some((remaining as f64 / speed as f64).ceil() as u64);
                        } else if total <= entry.event.downloaded_bytes {
                            entry.event.eta_secs = Some(0);
                        }
                    }
                }
            }
            entry.last_progress = Some((now_i, entry.event.downloaded_bytes));
            refresh_derived(&mut entry.event);
            let current = entry.event.clone();
            if now_i.duration_since(entry.last_emit) >= self.inner.emit_throttle {
                entry.last_emit = now_i;
                emit_now = Some(current.clone());
            }
            current
        };
        if let Some(event) = emit_now.as_ref() {
            self.emit(event);
        }
        Some(current)
    }

    fn complete(&self, task_id: &str) -> Option<TaskEvent> {
        let now = unix_now();
        let (event_out, parent_out) = {
            let mut state = self.lock_state();
            let entry = state.tasks.get_mut(task_id)?;
            if !entry.event.status.is_active() {
                return None;
            }
            entry.event.status = TaskStatus::Completed;
            if entry.event.total_steps > 0 {
                entry.event.completed_steps = entry.event.total_steps;
            }
            if let Some(total) = entry.event.total_bytes {
                entry.event.downloaded_bytes = total;
            }
            entry.event.percent = Some(100.0);
            entry.event.speed_bps = None;
            entry.event.eta_secs = Some(0);
            entry.event.updated_at = now;
            entry.last_emit = Instant::now();
            let event = entry.event.clone();
            let parent_id = entry.event.parent_id.clone();
            mark_finished(&mut state, task_id, self.inner.max_finished);
            let parent_out = refresh_parent_children(&mut state, parent_id.as_deref(), now);
            (event, parent_out)
        };
        if let Some(parent) = parent_out {
            self.emit(&parent);
        }
        self.emit(&event_out);
        Some(event_out)
    }

    fn fail(&self, task_id: &str, reason: impl Into<String>) -> Option<TaskEvent> {
        let now = unix_now();
        let reason = reason.into();
        let reason = if reason.trim().is_empty() {
            "task failed".to_owned()
        } else {
            redact_reason(&reason)
        };
        let (event_out, parent_out) = {
            let mut state = self.lock_state();
            let entry = state.tasks.get_mut(task_id)?;
            if !entry.event.status.is_active() {
                return None;
            }
            let retries = entry.attempts;
            entry.event.status = TaskStatus::Failed;
            entry.event.error_items.push(TaskErrorItem {
                url: String::new(),
                reason,
                retries,
            });
            entry.event.updated_at = now;
            entry.last_emit = Instant::now();
            let event = entry.event.clone();
            let parent_id = entry.event.parent_id.clone();
            mark_finished(&mut state, task_id, self.inner.max_finished);
            let parent_out = refresh_parent_children(&mut state, parent_id.as_deref(), now);
            (event, parent_out)
        };
        if let Some(parent) = parent_out {
            self.emit(&parent);
        }
        self.emit(&event_out);
        Some(event_out)
    }

    #[allow(dead_code)]
    fn add_error(&self, task_id: &str, url: &str, reason: &str, retries: u32) -> Option<TaskEvent> {
        let now = unix_now();
        let event = {
            let mut state = self.lock_state();
            let entry = state.tasks.get_mut(task_id)?;
            entry
                .event
                .error_items
                .push(TaskErrorItem::redacted(url, reason, retries));
            entry.event.updated_at = now;
            entry.last_emit = Instant::now();
            entry.event.clone()
        };
        self.emit(&event);
        Some(event)
    }

    pub fn cancel_task(&self, task_id: &str) -> Result<TaskEvent, String> {
        let now = unix_now();
        let mut events_to_emit = Vec::new();
        let target_event;
        {
            let mut state = self.lock_state();
            if !state.tasks.contains_key(task_id) {
                return Err(format!("task not found: {task_id}"));
            }
            let mut affected = vec![task_id.to_owned()];
            let mut index = 0;
            while index < affected.len() {
                let current = affected[index].clone();
                index += 1;
                let children: Vec<String> = state
                    .tasks
                    .iter()
                    .filter(|(_, entry)| entry.event.parent_id.as_deref() == Some(current.as_str()))
                    .map(|(id, _)| id.clone())
                    .collect();
                for child in children {
                    if !affected.contains(&child) {
                        affected.push(child);
                    }
                }
            }

            let mut changed = Vec::new();
            let mut newly_finished = Vec::new();
            for id in &affected {
                let Some(entry) = state.tasks.get_mut(id) else {
                    continue;
                };
                entry.token.cancel();
                if entry.event.status.is_active() {
                    entry.event.status = TaskStatus::Cancelled;
                    entry.event.updated_at = now;
                    changed.push(id.clone());
                    newly_finished.push(id.clone());
                }
            }

            // Recompute child counts after every descendant is cancelled so a
            // cancelled parent never keeps a stale `active_children` count.
            for id in &affected {
                let active = count_active_children(&state, id);
                let Some(entry) = state.tasks.get_mut(id) else {
                    continue;
                };
                if entry.event.active_children != active {
                    entry.event.active_children = active;
                    entry.event.updated_at = now;
                    if !changed.contains(id) {
                        changed.push(id.clone());
                    }
                }
            }

            let mut parents_to_refresh: Vec<String> = affected
                .iter()
                .filter_map(|id| {
                    state
                        .tasks
                        .get(id)
                        .and_then(|entry| entry.event.parent_id.clone())
                })
                .filter(|parent| !affected.contains(parent))
                .collect();
            parents_to_refresh.sort();
            parents_to_refresh.dedup();
            for parent in parents_to_refresh {
                if let Some(event) = refresh_parent_children(&mut state, Some(&parent), now) {
                    events_to_emit.push(event);
                }
            }

            for id in changed {
                if let Some(entry) = state.tasks.get_mut(&id) {
                    entry.last_emit = Instant::now();
                    events_to_emit.push(entry.event.clone());
                }
            }
            target_event = state
                .tasks
                .get(task_id)
                .map(|entry| entry.event.clone())
                .ok_or_else(|| format!("task not found: {task_id}"))?;

            for id in &newly_finished {
                mark_finished(&mut state, id, self.inner.max_finished);
            }
        }
        for event in &events_to_emit {
            self.emit(event);
        }
        Ok(target_event)
    }

    pub fn retry_failed_task(&self, task_id: &str) -> Result<TaskEvent, String> {
        let now = unix_now();
        let (event, handler, handle, parent_out) = {
            let mut state = self.lock_state();
            let Some(entry) = state.tasks.get_mut(task_id) else {
                return Err(format!("task not found: {task_id}"));
            };
            if entry.event.status != TaskStatus::Failed {
                return Err(format!("task {task_id} is not failed"));
            }
            entry.attempts = entry.attempts.saturating_add(1);
            let fresh_token = CancellationToken::new();
            entry.token = fresh_token.clone();
            let handler = entry.retry.clone();
            entry.event.status = if handler.is_some() {
                TaskStatus::Running
            } else {
                TaskStatus::Queued
            };
            entry.event.completed_steps = 0;
            entry.event.downloaded_bytes = 0;
            entry.event.speed_bps = None;
            entry.event.eta_secs = None;
            entry.event.error_items.clear();
            entry.event.updated_at = now;
            entry.last_progress = None;
            refresh_derived(&mut entry.event);
            entry.last_emit = Instant::now();
            let event = entry.event.clone();
            let parent_id = entry.event.parent_id.clone();
            remove_finished(&mut state, task_id);
            let parent_out = refresh_parent_children(&mut state, parent_id.as_deref(), now);
            let handle = TaskHandle {
                registry: self.clone(),
                task_id: task_id.to_owned(),
                token: fresh_token,
            };
            (event, handler, handle, parent_out)
        };
        if let Some(parent) = parent_out {
            self.emit(&parent);
        }
        self.emit(&event);
        if let Some(handler) = handler {
            handler(handle);
        }
        Ok(event)
    }

    pub fn clear_completed(&self) -> usize {
        let mut state = self.lock_state();
        let ids: Vec<String> = state
            .order
            .iter()
            .filter(|id| {
                state.tasks.get(*id).is_some_and(|entry| {
                    matches!(
                        entry.event.status,
                        TaskStatus::Completed | TaskStatus::Cancelled
                    )
                })
            })
            .cloned()
            .collect();
        for id in &ids {
            state.tasks.remove(id);
        }
        state.order.retain(|id| !ids.contains(id));
        state.finished.retain(|id| !ids.contains(id));
        ids.len()
    }
}

fn mark_finished(state: &mut RegistryState, task_id: &str, max_finished: usize) {
    if !state.finished.iter().any(|id| id == task_id) {
        state.finished.push_back(task_id.to_owned());
    }
    while state.finished.len() > max_finished {
        let Some(oldest) = state.finished.pop_front() else {
            break;
        };
        let is_terminal = state
            .tasks
            .get(&oldest)
            .is_some_and(|entry| entry.event.status.is_terminal());
        if is_terminal {
            state.tasks.remove(&oldest);
            state.order.retain(|id| id != &oldest);
        }
    }
}

fn remove_finished(state: &mut RegistryState, task_id: &str) {
    state.finished.retain(|id| id != task_id);
}

fn count_active_children(state: &RegistryState, parent_id: &str) -> u64 {
    state
        .tasks
        .values()
        .filter(|entry| {
            entry.event.parent_id.as_deref() == Some(parent_id) && entry.event.status.is_active()
        })
        .count() as u64
}

fn refresh_parent_children(
    state: &mut RegistryState,
    parent_id: Option<&str>,
    now: u64,
) -> Option<TaskEvent> {
    let parent_id = parent_id?;
    let active = count_active_children(state, parent_id);
    let parent = state.tasks.get_mut(parent_id)?;
    if parent.event.active_children == active {
        return None;
    }
    parent.event.active_children = active;
    parent.event.updated_at = now;
    parent.last_emit = Instant::now();
    Some(parent.event.clone())
}

fn legacy_progress_for(event: &TaskEvent) -> Option<DownloadProgressPayload> {
    if !matches!(
        event.kind,
        TaskKind::DepCheck
            | TaskKind::Download
            | TaskKind::Modpack
            | TaskKind::Java
            | TaskKind::Horizon
    ) {
        return None;
    }
    let stage = match event.status {
        TaskStatus::Queued => "queued",
        TaskStatus::Running => "downloading",
        TaskStatus::Completed => "completed",
        TaskStatus::Failed => "failed",
        TaskStatus::Cancelled => "cancelled",
    };
    Some(DownloadProgressPayload {
        task_id: event.task_id.clone(),
        label: event.title.clone(),
        stage: stage.to_owned(),
        completed_files: event.completed_steps,
        total_files: event.total_steps,
        downloaded_bytes: event.downloaded_bytes,
        total_bytes: event.total_bytes,
        percent: event.percent,
        indeterminate: event.total_steps == 0 && event.total_bytes.is_none(),
    })
}

fn normalize_background_tasks_corner(corner: &str) -> Result<String, String> {
    let normalized = corner.trim().to_ascii_lowercase();
    if BACKGROUND_TASKS_CORNERS.contains(&normalized.as_str()) {
        Ok(normalized)
    } else {
        Err(format!(
            "invalid background tasks corner {corner:?}; expected one of: {}",
            BACKGROUND_TASKS_CORNERS.join(", ")
        ))
    }
}

fn resolved_background_tasks_corner(stored: &str) -> String {
    normalize_background_tasks_corner(stored)
        .unwrap_or_else(|_| BACKGROUND_TASKS_CORNER_DEFAULT.to_owned())
}

#[derive(Clone)]
pub struct TaskHandle {
    registry: TaskRegistry,
    task_id: String,
    token: CancellationToken,
}

impl TaskHandle {
    #[allow(dead_code)]
    pub fn task_id(&self) -> &str {
        &self.task_id
    }

    pub fn is_cancelled(&self) -> bool {
        self.token.is_cancelled()
    }

    #[allow(dead_code)]
    pub fn start(&self) -> Option<TaskEvent> {
        self.registry.transition_running(&self.task_id)
    }

    #[allow(dead_code)]
    pub async fn cancelled(&self) {
        self.token.cancelled().await;
    }

    #[allow(dead_code)]
    pub fn cancel(&self) -> Result<TaskEvent, String> {
        self.registry.cancel_task(&self.task_id)
    }

    #[allow(dead_code)]
    pub fn set_retry<F>(&self, handler: F)
    where
        F: Fn(TaskHandle) + Send + Sync + 'static,
    {
        let mut state = self.registry.lock_state();
        if let Some(entry) = state.tasks.get_mut(&self.task_id) {
            entry.retry = Some(Arc::new(handler));
        }
    }

    pub fn progress(
        &self,
        completed_steps: u64,
        total_steps: u64,
        downloaded_bytes: u64,
        total_bytes: Option<u64>,
    ) -> Option<TaskEvent> {
        self.registry.update_progress(&self.task_id, |event| {
            event.completed_steps = completed_steps;
            event.total_steps = total_steps;
            event.downloaded_bytes = downloaded_bytes;
            event.total_bytes = total_bytes;
        })
    }

    #[allow(dead_code)]
    pub fn add_error(&self, url: &str, reason: &str, retries: u32) -> Option<TaskEvent> {
        self.registry.add_error(&self.task_id, url, reason, retries)
    }

    pub fn complete(&self) -> Option<TaskEvent> {
        self.registry.complete(&self.task_id)
    }

    pub fn fail(&self, reason: impl Into<String>) -> Option<TaskEvent> {
        self.registry.fail(&self.task_id, reason)
    }
}

/// Clone the managed registry when running inside the Tauri app.
pub fn registry_from_app(app: &AppHandle) -> Option<TaskRegistry> {
    app.try_state::<TaskRegistry>()
        .map(|state| state.inner().clone())
}

/// Wire the registry to Tauri events: every state change emits `task-event`,
/// and download-shaped tasks also mirror a `download-progress` payload so
/// existing listeners keep working.
pub fn attach_app_events(registry: &TaskRegistry, app: AppHandle) {
    registry.attach_sink(move |event, legacy| {
        let _ = app.emit("task-event", event.clone());
        if let Some(legacy) = legacy {
            let _ = app.emit("download-progress", legacy.clone());
        }
    });
}

#[tauri::command]
pub fn list_tasks(registry: State<'_, TaskRegistry>) -> Vec<TaskEvent> {
    registry.list_tasks()
}

#[tauri::command]
pub fn cancel_task(
    registry: State<'_, TaskRegistry>,
    task_id: String,
) -> Result<TaskEvent, String> {
    registry.cancel_task(&task_id)
}

#[tauri::command]
pub fn retry_failed_task(
    registry: State<'_, TaskRegistry>,
    task_id: String,
) -> Result<TaskEvent, String> {
    registry.retry_failed_task(&task_id)
}

#[tauri::command]
pub fn clear_completed_tasks(registry: State<'_, TaskRegistry>) -> usize {
    registry.clear_completed()
}

#[tauri::command]
pub async fn get_background_tasks_corner(app: AppHandle) -> Result<String, String> {
    let path = settings_path(&app).await?;
    let settings = load_settings(&path).await;
    Ok(resolved_background_tasks_corner(
        &settings.background_tasks_corner,
    ))
}

#[tauri::command]
pub async fn set_background_tasks_corner(app: AppHandle, corner: String) -> Result<String, String> {
    let corner = normalize_background_tasks_corner(&corner)?;
    let path = settings_path(&app).await?;
    let mut settings = load_settings(&path).await;
    settings.background_tasks_corner = corner.clone();
    save_settings(&path, &settings).await?;
    Ok(corner)
}

#[cfg(test)]
mod tests {
    use super::*;
    use crate::accounts::Settings;
    use std::sync::atomic::AtomicUsize;

    type CapturedEvents = Arc<Mutex<Vec<(TaskEvent, Option<DownloadProgressPayload>)>>>;

    fn capture_registry(max_finished: usize, throttle: Duration) -> (TaskRegistry, CapturedEvents) {
        let registry = TaskRegistry::with_options(max_finished, throttle);
        let captured: CapturedEvents = Arc::new(Mutex::new(Vec::new()));
        let sink = captured.clone();
        registry.attach_sink(move |event, legacy| {
            sink.lock()
                .unwrap_or_else(|poisoned| poisoned.into_inner())
                .push((event.clone(), legacy.cloned()));
        });
        (registry, captured)
    }

    #[test]
    fn task_lifecycle_progress_and_legacy_event_compatibility() {
        let (registry, events) = capture_registry(10, Duration::ZERO);
        let handle = registry.start(
            NewTask::new("Download pack", TaskKind::Modpack)
                .with_task_id("modpack-1")
                .with_total_steps(4),
        );
        assert_eq!(handle.task_id(), "modpack-1");
        handle.progress(2, 4, 512, Some(1024));
        handle.add_error(
            "https://cdn.example.com/file.jar?token=topsecret",
            "retry 1",
            1,
        );

        let snapshot = registry.task("modpack-1").unwrap();
        assert_eq!(snapshot.status, TaskStatus::Running);
        assert_eq!(snapshot.completed_steps, 2);
        assert_eq!(snapshot.total_steps, 4);
        assert_eq!(snapshot.downloaded_bytes, 512);
        assert_eq!(snapshot.total_bytes, Some(1024));
        assert_eq!(snapshot.percent, Some(50.0));
        assert_eq!(snapshot.error_items.len(), 1);
        assert_eq!(
            snapshot.error_items[0].url,
            "https://cdn.example.com/file.jar"
        );
        assert!(!snapshot.error_items[0].url.contains("topsecret"));

        handle.complete().unwrap();
        let done = registry.task("modpack-1").unwrap();
        assert_eq!(done.status, TaskStatus::Completed);
        assert_eq!(done.completed_steps, 4);
        assert_eq!(done.downloaded_bytes, 1024);
        assert_eq!(done.percent, Some(100.0));
        assert_eq!(done.eta_secs, Some(0));

        let captured = events
            .lock()
            .unwrap_or_else(|poisoned| poisoned.into_inner());
        let legacy: Vec<_> = captured
            .iter()
            .filter_map(|(_, legacy)| legacy.clone())
            .collect();
        assert!(!legacy.is_empty());
        let last = legacy.last().unwrap();
        assert_eq!(last.task_id, "modpack-1");
        assert_eq!(last.label, "Download pack");
        assert_eq!(last.stage, "completed");
        assert_eq!(last.completed_files, 4);
        assert_eq!(last.total_files, 4);
        assert_eq!(last.percent, Some(100.0));
    }

    #[test]
    fn progress_samples_derive_speed_and_eta() {
        let (registry, _events) = capture_registry(10, Duration::ZERO);
        let handle = registry.start(
            NewTask::new("Transfer", TaskKind::Download)
                .with_task_id("transfer")
                .with_total_steps(100)
                .with_total_bytes(Some(1000)),
        );
        handle.progress(1, 100, 100, Some(1000));
        std::thread::sleep(Duration::from_millis(2));
        handle.progress(2, 100, 300, Some(1000));
        let event = registry.task("transfer").unwrap();
        assert!(event.speed_bps.is_some(), "{event:?}");
        assert!(event.eta_secs.is_some(), "{event:?}");
        assert_eq!(event.percent, Some(30.0));
        handle.complete();
    }

    #[test]
    fn progress_emission_is_throttled_while_terminal_states_always_emit() {
        let (registry, events) = capture_registry(10, Duration::from_secs(60));
        let handle =
            registry.start(NewTask::new("Throttle", TaskKind::Download).with_total_steps(2));
        let initial = events
            .lock()
            .unwrap_or_else(|poisoned| poisoned.into_inner())
            .len();
        handle.progress(1, 2, 10, Some(100));
        let after_progress = events
            .lock()
            .unwrap_or_else(|poisoned| poisoned.into_inner())
            .len();
        assert_eq!(after_progress, initial);
        handle.complete();
        let captured = events
            .lock()
            .unwrap_or_else(|poisoned| poisoned.into_inner());
        assert!(captured.len() > initial);
        let last = captured.last().unwrap();
        assert_eq!(last.0.status, TaskStatus::Completed);
        assert_eq!(last.0.percent, Some(100.0));
    }

    #[test]
    fn non_download_tasks_do_not_emit_legacy_download_progress() {
        let (registry, events) = capture_registry(10, Duration::ZERO);
        let handle = registry.start(NewTask::new("Dedupe", TaskKind::CasDedupe));
        handle.complete();
        let captured = events
            .lock()
            .unwrap_or_else(|poisoned| poisoned.into_inner());
        assert!(!captured.is_empty());
        assert!(captured.iter().all(|(_, legacy)| legacy.is_none()));
    }

    #[test]
    fn cancelling_parent_propagates_to_descendants_and_future_children() {
        let (registry, _events) = capture_registry(10, Duration::ZERO);
        let parent =
            registry.start(NewTask::new("Parent", TaskKind::DepCheck).with_task_id("parent"));
        let child = registry.start(
            NewTask::new("Child", TaskKind::Download)
                .with_task_id("child")
                .with_parent_id("parent"),
        );
        let grandchild = registry.start(
            NewTask::new("Grandchild", TaskKind::Java)
                .with_task_id("grandchild")
                .with_parent_id("child"),
        );
        assert_eq!(registry.task("parent").unwrap().active_children, 1);
        assert_eq!(registry.task("child").unwrap().active_children, 1);

        let cancelled = registry.cancel_task("parent").unwrap();
        assert_eq!(cancelled.status, TaskStatus::Cancelled);
        assert_eq!(cancelled.active_children, 0);
        assert!(parent.is_cancelled());
        assert!(child.is_cancelled());
        assert!(grandchild.is_cancelled());
        let child_event = registry.task("child").unwrap();
        assert_eq!(child_event.status, TaskStatus::Cancelled);
        assert_eq!(child_event.active_children, 0);
        assert_eq!(
            registry.task("grandchild").unwrap().status,
            TaskStatus::Cancelled
        );

        let late = registry.start(
            NewTask::new("Late", TaskKind::Download)
                .with_task_id("late")
                .with_parent_id("parent"),
        );
        assert_eq!(registry.task("late").unwrap().status, TaskStatus::Cancelled);
        assert!(late.is_cancelled());
        assert!(registry.cancel_task("missing").is_err());
    }

    #[test]
    fn child_progress_updates_parent_active_children() {
        let (registry, _events) = capture_registry(10, Duration::ZERO);
        let parent = registry.start(NewTask::new("Parent", TaskKind::Modpack).with_task_id("p"));
        let first = registry.start(
            NewTask::new("First", TaskKind::Download)
                .with_task_id("c1")
                .with_parent_id("p"),
        );
        let second = registry.start(
            NewTask::new("Second", TaskKind::Download)
                .with_task_id("c2")
                .with_parent_id("p"),
        );
        assert_eq!(registry.task("p").unwrap().active_children, 2);
        first.complete().unwrap();
        assert_eq!(registry.task("p").unwrap().active_children, 1);
        second.fail("oops").unwrap();
        assert_eq!(registry.task("p").unwrap().active_children, 0);
        parent.complete().unwrap();
    }

    #[test]
    fn finished_task_retention_is_bounded_but_active_tasks_survive() {
        let (registry, _events) = capture_registry(2, Duration::ZERO);
        let active =
            registry.start(NewTask::new("Active", TaskKind::CasDedupe).with_task_id("active"));
        for index in 0..4 {
            let handle = registry.start(
                NewTask::new("Finished", TaskKind::CasDedupe).with_task_id(format!("done-{index}")),
            );
            handle.complete().unwrap();
        }
        let ids: Vec<String> = registry
            .list_tasks()
            .into_iter()
            .map(|event| event.task_id)
            .collect();
        assert!(ids.contains(&"active".to_owned()));
        assert!(ids.contains(&"done-3".to_owned()));
        assert!(ids.contains(&"done-2".to_owned()));
        assert!(!ids.contains(&"done-0".to_owned()));
        assert!(!ids.contains(&"done-1".to_owned()));
        assert_eq!(ids.len(), 3);
        assert_eq!(registry.task("active").unwrap().status, TaskStatus::Running);
        assert_eq!(active.task_id(), "active");
    }

    #[test]
    fn clear_completed_removes_completed_and_cancelled_but_keeps_failed() {
        let (registry, _events) = capture_registry(10, Duration::ZERO);
        let completed = registry.start(NewTask::new("Done", TaskKind::Download));
        completed.complete();
        let cancelled = registry.start(NewTask::new("Stop", TaskKind::Download));
        cancelled.cancel().unwrap();
        let failed = registry.start(NewTask::new("Fail", TaskKind::Download));
        failed.fail("boom").unwrap();
        let running = registry.start(NewTask::new("Run", TaskKind::Download));

        assert_eq!(registry.clear_completed(), 2);
        let remaining: Vec<TaskEvent> = registry.list_tasks();
        assert_eq!(remaining.len(), 2);
        assert!(
            remaining
                .iter()
                .any(|event| event.status == TaskStatus::Failed)
        );
        assert!(
            remaining
                .iter()
                .any(|event| event.status == TaskStatus::Running)
        );
        running.cancel().unwrap();
    }

    #[test]
    fn error_urls_and_reasons_are_redacted() {
        assert_eq!(
            redact_url(
                "https://user:pass@cdn.example.com/path/file.jar?token=secret&api_key=abc#frag"
            ),
            "https://cdn.example.com/path/file.jar"
        );
        assert_eq!(redact_url("   "), "");

        let reason = redact_reason(
            "GET https://cdn.example.com/a.jar?token=topsecret failed with api_key=abc123 and Authorization: Bearer bearer-secret",
        );
        assert!(reason.contains("https://cdn.example.com/a.jar"), "{reason}");
        assert!(reason.contains("<redacted>"), "{reason}");
        assert!(!reason.contains("topsecret"), "{reason}");
        assert!(!reason.contains("abc123"), "{reason}");
        assert!(!reason.contains("bearer-secret"), "{reason}");

        let embedded = redact_reason(
            "failed url=https://cdn.example.com/a.jar?token=topsecret (https://cdn.example.com/b.jar?api_key=abc123) authorization=Bearer bearer-secret",
        );
        assert!(!embedded.contains("topsecret"), "{embedded}");
        assert!(!embedded.contains("abc123"), "{embedded}");
        assert!(!embedded.contains("bearer-secret"), "{embedded}");
        assert!(
            embedded.contains("url=https://cdn.example.com/a.jar"),
            "{embedded}"
        );
        assert!(
            embedded.contains("(https://cdn.example.com/b.jar"),
            "{embedded}"
        );

        let item = TaskErrorItem::redacted("https://example.com/x?secret=leak", "api_key=leak2", 3);
        assert_eq!(item.url, "https://example.com/x");
        assert_eq!(item.reason, "api_key=<redacted>");
        assert_eq!(item.retries, 3);
    }

    #[test]
    fn background_tasks_corner_validation_and_legacy_default() {
        for corner in BACKGROUND_TASKS_CORNERS {
            assert_eq!(normalize_background_tasks_corner(corner).unwrap(), corner);
            assert_eq!(
                normalize_background_tasks_corner(&format!("  {}  ", corner.to_ascii_uppercase()))
                    .unwrap(),
                corner
            );
        }
        assert!(normalize_background_tasks_corner("center").is_err());
        assert!(normalize_background_tasks_corner("").is_err());
        assert_eq!(
            resolved_background_tasks_corner("bogus"),
            BACKGROUND_TASKS_CORNER_DEFAULT
        );
        assert_eq!(resolved_background_tasks_corner("top-left"), "top-left");

        let default = Settings::default();
        assert_eq!(default.background_tasks_corner, "bottom-right");
        let legacy: Settings = serde_json::from_str("{}").unwrap();
        assert_eq!(legacy.background_tasks_corner, "bottom-right");
    }

    #[tokio::test]
    async fn background_tasks_corner_persists_in_settings_json() {
        let dir = std::env::temp_dir().join(format!(
            "twi-tasks-test-{}-{}",
            std::process::id(),
            unix_now()
        ));
        tokio::fs::create_dir_all(&dir).await.unwrap();
        let path = dir.join("settings.json");
        let settings = Settings {
            background_tasks_corner: normalize_background_tasks_corner("TOP-LEFT").unwrap(),
            ..Settings::default()
        };
        save_settings(&path, &settings).await.unwrap();
        let loaded = load_settings(&path).await;
        assert_eq!(loaded.background_tasks_corner, "top-left");
        let raw = tokio::fs::read_to_string(&path).await.unwrap();
        assert!(
            raw.contains("\"background_tasks_corner\": \"top-left\""),
            "{raw}"
        );
        let _ = tokio::fs::remove_dir_all(&dir).await;
    }

    #[test]
    fn retry_failed_task_invokes_registered_handler() {
        let (registry, _events) = capture_registry(10, Duration::ZERO);
        let task = registry.start(NewTask::new("Flaky", TaskKind::Download).with_task_id("flaky"));
        let invocations = Arc::new(AtomicUsize::new(0));
        let seen_id = Arc::new(Mutex::new(String::new()));
        {
            let invocations = invocations.clone();
            let seen_id = seen_id.clone();
            task.set_retry(move |handle| {
                invocations.fetch_add(1, Ordering::SeqCst);
                *seen_id.lock().unwrap() = handle.task_id().to_owned();
                handle.complete();
            });
        }
        let failed = task.fail("api_key=leaked").unwrap();
        assert_eq!(failed.status, TaskStatus::Failed);
        assert_eq!(failed.error_items.len(), 1);
        assert_eq!(failed.error_items[0].retries, 0);
        assert!(!failed.error_items[0].reason.contains("leaked"));

        let retried = registry.retry_failed_task("flaky").unwrap();
        assert_eq!(retried.status, TaskStatus::Running);
        assert!(retried.error_items.is_empty());
        assert_eq!(invocations.load(Ordering::SeqCst), 1);
        assert_eq!(*seen_id.lock().unwrap(), "flaky");
        let done = registry.task("flaky").unwrap();
        assert_eq!(done.status, TaskStatus::Completed);
        assert!(registry.retry_failed_task("flaky").is_err());
    }

    #[test]
    fn retry_without_handler_requeues_and_fail_tracks_retries() {
        let (registry, _events) = capture_registry(10, Duration::ZERO);
        let task =
            registry.enqueue(NewTask::new("Queued", TaskKind::Download).with_task_id("queued"));
        assert_eq!(registry.task("queued").unwrap().status, TaskStatus::Queued);
        assert_eq!(task.start().unwrap().status, TaskStatus::Running);
        task.fail("boom").unwrap();

        let retried = registry.retry_failed_task("queued").unwrap();
        assert_eq!(retried.status, TaskStatus::Queued);
        assert_eq!(task.start().unwrap().status, TaskStatus::Running);
        let failed_again = task.fail("boom again").unwrap();
        assert_eq!(failed_again.error_items.last().unwrap().retries, 1);
    }
}
