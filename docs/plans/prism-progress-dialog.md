# Plan: Prism-style Progress Dialog for Launch Preparation

Status: planned, not implemented.

## Goal

Replace the inline, download-only progress bar in the console-drawer header with
a Prism Launcher-style modal progress dialog for the whole launch preparation
phase (metadata, loader libraries, client/assets/natives, staging), including
global status, per-step progress, and a safe cancel/skip action.

Reference (read-only): `upstream/prism/launcher/ui/dialogs/ProgressDialog.cpp`
and `ProgressDialog.ui`. Prism's dialog shows a global status + right-aligned
details label, a global progress bar, a scrollable list of per-step progress
rows (multi-step tasks), and one Skip button wired to `Task::abort()`. Escape
triggers Skip; closing is ignored while the task runs; success/failure closes
the dialog; an already-finished task short-circuits before opening.

## Current state (inventory)

- `crates/twilight-ui/src/downloads.rs`: `DownloadProgressPayload` (`task_id`,
  `label`, `stage`, `completed_files`, `total_files`, `downloaded_bytes`,
  `total_bytes`, `percent`, `indeterminate`) and `ProgressEmitter` (100 ms /
  64 KiB throttle) emit `download-progress`.
- `crates/twilight-ui/src/launch.rs`: forwards `LaunchEvent::Download` as
  `download-progress`; `launch_instance` resolves metadata, downloads loader
  libs/assets, stages and spawns, then awaits process exit. There is no
  preparation-cancel command; `kill_instance` only works after `GAME_PID` is
  set.
- `crates/twilight-ui/ui/src/App.svelte`: stores only the latest
  `downloadProgress` and renders a single `ProgressBar` in the console header;
  it clears on `launch-exit`, launch error, kill, or `stage === 'done'`.
- `crates/twilight-ui/ui/src/lib/ProgressBar.svelte`: reusable bar used by
  modals/settings.
- Failure surfaces through `launchInstance()` catch: red log line, optional
  Java download / BareBones flows, toast, crash-prompt.

## Proposed work

1. **Cancellation contract (backend)**
   - Add a per-launch cancellation handle shared by the `launch_instance`
     preparation path (metadata fetch, `ParallelDownloader`, staging) and a new
     `cancel_launch_preparation` Tauri command. Use existing `tokio` primitives
     (`Arc<AtomicBool>` / `tokio::sync::Notify`); no new crate dependencies.
   - Check cancellation before network requests, between streamed chunks, and
     between download batches; remove `.part-*` staging files on cancel. Return
     a distinct cancelled result so the UI does not log a crash or error toast.
   - Keep `kill_instance` for the already-running game. Route the dialog's
     Skip action to `cancel_launch_preparation` while preparing and to
     `kill_instance` only once the game process has started (or hide Skip then).

2. **Progress model and events (backend)**
   - Keep `download-progress` unchanged for existing modals (Modrinth, server,
     mrpack, Java install) and existing listeners.
   - Add a launch-scoped `launch-progress` event carrying: `task_id`, global
     `status`, `details`, `stage`, optional `percent`, `indeterminate`, and
     `steps` (`[{ id, label, details, current, total, done, indeterminate }]`).
   - Emit phase/step updates from launch preparation (resolve metadata, loader
     libs, client, libraries, assets, natives, stage) and map parallel download
     snapshots into the active step; always emit a terminal snapshot. Preserve
     throttling and monotonic progress; clear/reset state between launches.

3. **Dialog component (frontend)**
   - Add `crates/twilight-ui/ui/src/lib/ProgressDialog.svelte` mirroring
     Prism's structure: 480 px-class modal, status header with right-aligned
     details, global `ProgressBar`, scrollable step list (only shown when
     multi-step; completed steps hidden/collapsed), full-width Skip/Cancel
     button. Infinite/indeterminate bars when totals are unknown.
   - Accessibility/behavior: `role="dialog"`, `aria-modal="true"`, focus trap,
     Escape triggers Skip only while cancellable, backdrop/close ignored while
     busy, disabled Skip while a cancel request is in flight.
   - Reuse existing CSS variables/Tailwind tokens and `ProgressBar.svelte`; add
     locale keys to all shipped locales (`check:locales` gate).

4. **Wire into launch flow**
   - Drive the dialog from `App.svelte` (or a small launch-progress store) while
     `launch_instance` is pending; stop relying on header `downloadProgress`
     for launch (keep the header widget for non-launch tasks if useful).
   - On success/process start, close the dialog and hand off to the normal
     console drawer behavior; on failure close it and keep the existing error,
     Java-download, BareBones, and crash-report paths intact.
   - On Skip, await cancellation acknowledgement, clear the dialog and reset
     `gameRunning` cleanly; no crash prompt or error toast for user cancel.
     Respect per-instance `show_console`/`auto_close_console` settings.

5. **Tests and verification**
   - Rust tests: cancel during a slow loopback download removes `.part` files
     and returns cancelled; `launch-progress` step/global snapshots (unit tests
     around the emitter/mapping); single-launch guard resets after cancel.
   - Frontend: component/build checks via existing Svelte/Vite build and locale
     check; manual checks for cancel at each phase, failure, success, and
     running-game kill.
   - Do not commit generated `crates/twilight-ui/ui/dist` churn; restore tracked
     dist after local builds unless the final implementation explicitly updates
     it.

## Non-goals / notes

- No new Rust or npm dependencies.
- Not a pixel-for-pixel Qt port; keep TwilightMC styling and existing i18n.
- Do not persist progress history or change the existing `download-progress`
  payload used by other installers.
- Tag/release naming and version reset are separate from this UI work.
