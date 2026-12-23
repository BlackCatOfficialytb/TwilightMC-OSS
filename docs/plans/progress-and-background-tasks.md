# Plan: Unified Task Dialogs and Background Tasks Widget

Status: planned, not implemented.

## Overview & Unified Task Event Schema (`TaskEvent` / `BackgroundTaskState`)

Design a single Rust + Svelte 5 task model that unifies all 4 Freesm Launcher
Spruce 3.0.0 task dialogs and the new TwilightMC-original
`BackgroundTasksWidget.svelte` on top of the existing throttled
`download-progress` event stream (~100 ms / 64–128 KiB).

- The existing `DownloadProgressPayload` and `ProgressEmitter` remain the
  low-level progress channel. The new model derives the richer `TaskEvent`
  from those payloads and from task-definition metadata.
- `TaskEvent` (emitted on the existing `download-progress` channel, or a new
  `task-progress` channel if preferred) carries:

  - `task_id: String`
  - `parent_id: Option<String>`
  - `title: String`
  - `kind: TaskKind` — one of
    `dep_check | download | modpack | java | horizon | cas_dedupe | modgrade_feed | server_backup`
  - `status: TaskStatus` — one of
    `queued | running | completed | failed | cancelled`
  - `completed_steps: u64`
  - `total_steps: u64`
  - `downloaded_bytes: u64`
  - `total_bytes: Option<u64>`
  - `speed_bps: Option<u64>`
  - `eta_secs: Option<u64>`
  - `percent: Option<f32>`
  - `active_children: u64`
  - `error_items: Vec<ErrorItem>`
  - `ErrorItem { url: Option<String>, reason: String, retries: u32 }`

- `BackgroundTaskState` is the client-side reducer: `task_id -> TaskEvent`
  plus derived UI state (running, done, failed, children). It merges
  parent/child tasks, updates from throttled progress events, and clears
  tasks that are cancelled or completed.

- A shared `CancellationToken` registry provides `cancel_task(task_id)` and
  `retry_failed_task(task_id)` via new Tauri commands. Cancellation
  propagates to child tasks; retry resets a failed task to
  `queued`/`running` with its original definition.

## Specification of the 4 Task Dialogs (Freesm Launcher Spruce 3.0.0 UX Reference)

Clean-room rule: inspect `upstream/freesm` and `upstream/prism` read-only for
UX flow ideas only; zero GPL code copied.

### UI 1 — Dependency Check Dialog (`SequentialTaskModal.svelte`)

- Overall step progress bar showing `step X of Y · %`.
- Scrollable nested sub-task progress rows.
- `Minimize to Background` button.
- Full-width `Cancel` button.
- Behavior: the modal stays open while the dependency check task runs;
  minimizing detaches it from the modal and leaves it running in the
  background task list. Cancel aborts the task and cleans up `.part-*`
  staging files.

### UI 2 — Network Error / Retry Dialog (`NetworkErrorModal.svelte`)

- Warning header.
- Failing operation ID and retry count.
- Scrollable `URL | Error` table.
- Redact sensitive query tokens and API keys: show host/path only, never
  query strings or header values.
- Frozen progress bar.
- Three explicit actions: `Retry`, `Copy URL` (copy to clipboard with a
  toast), and `Abort`.
- Optional `Skip & Continue` for non-critical optional downloads.

### UI 3 — Tree-Style Mod Confirmation Dialog (`ModDownloadReviewModal.svelte` upgrade)

- Collapsible tree.
- `Resources` root checkbox.
- Expandable mod nodes showing:
  - `Filename`
  - `Provider`
  - `Release Type` (`Release` / `Beta` / `Alpha`)
- Each mod node includes TwilightMC's `Modgrade` Security Badge and a
  clickable link.
- `Toggle Dependencies` button.
- Clear note: `Only checked items will be downloaded`.
- `OK` and `Cancel` buttons.

### UI 4 — Concurrent Multi-Task Download Dialog (`MultiTaskProgressModal.svelte`)

- Header displaying active concurrency: `Running N tasks (done X of Y)`
  plus overall bar and `%`.
- Scrollable list of concurrent child task bars.
- `Minimize to Background` button.
- `Cancel` button.

## Specification of the New TwilightMC-Original `BackgroundTasksWidget.svelte` (4 Configurable Corners)

- **Corner Setting** (`Settings -> Appearance`):
  - Persisted setting `background_tasks_corner`:
    `"bottom-right"` (default) | `"bottom-left"` | `"top-right"` | `"top-left"`
  - `localStorage` sync and EN/VI Fluent keys.
- Clean 4-corner visual selector card inside Settings.
- **Collision Avoidance & Layout Rules**:
  - `bottom-right` & `bottom-left`: dynamically offset `bottom` upward
    when the Console Drawer is expanded so it NEVER overlaps
    `Clear / Copy / Kill / Hide`.
  - `top-right` & `top-left`: offset cleanly below the Topbar/Dev Warning
    banner and clear of the sidebar rail.
- **Widget States**:
  - Hidden automatically when zero active/unread-failed tasks exist.
  - **Collapsed Pill**: compact monochrome/accent chip showing spinner/icon
    + count + overall `%` (click to expand).
  - **Expanded Card List**: max height with independent scroll showing
    running background jobs (downloads minimized from UI 1/4,
    `Auto Deduplicate CAS`, `Modgrade Feed`, `Server Backup/Snapshot`,
    `Java/Horizon Fetch`), per-task
    `Cancel` / `Open Error` / `Expand to Modal` / `Clear Completed`.
- **Accessibility**:
  - Keyboard accessible (`Escape` collapses).
  - `aria-live="polite"` throttled announcements.
  - `role="status"` / `role="alert"` for failed tasks.
  - Crisp OpenDesign tokens across all themes (including Light/High
    Contrast/Secret themes).

## Phased Implementation & Verification Plan

- Phase A: Backend `TaskRegistry` + `CancellationToken` +
  `retry_failed_task` IPC.
- Phase B: `BackgroundTasksWidget.svelte` + 4-corner setting in
  `SettingsPage.svelte`.
- Phase C: UI 1 & UI 4 (progress modals with minimize-to-background) +
  UI 2 (Retry/Copy URL/Abort).
- Phase D: UI 3 (upgraded tree-style `ModDownloadReviewModal` with
  `Toggle Dependencies` & Modgrade).
- Phase E: EN/VI Fluent parity + hermetic Rust tests + live MCP
  `control_gui` verification of corner switching, Console Drawer offset,
  Cancel, and Retry.

## Non-goals / notes

- PLAN ONLY: do not modify production code; this plan is not implemented.
- No new Rust or npm dependencies unless strictly required; prefer existing
  tokio/serde/tauri patterns.
- Do not commit generated `crates/twilight-ui/ui/dist` churn; restore tracked
  dist after local builds unless the final implementation explicitly updates
  it.
