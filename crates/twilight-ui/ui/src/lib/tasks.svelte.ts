// Background Task store: hydrates from `list_tasks`, follows the backend
// `task-event` stream, and exposes widget actions. The backend registry owns
// task lifecycle; this module only mirrors events and drives the dialog state
// (manager task + mode) shared by App.svelte and the task widget.
import { tauriInvoke, tauriListen } from './tauri';
import { toast } from './alerts.svelte.js';
import { t } from './i18n.svelte.ts';

export type TaskStatus = 'queued' | 'running' | 'completed' | 'failed' | 'cancelled';
export type TaskKind =
  | 'dep_check'
  | 'download'
  | 'modpack'
  | 'java'
  | 'horizon'
  | 'cas_dedupe'
  | 'modgrade_feed'
  | 'server_backup'
  | string;

export type TaskErrorItem = {
  url: string;
  reason: string;
  retries: number;
};

export type TaskEvent = {
  task_id: string;
  parent_id: string | null;
  title: string;
  kind: TaskKind;
  status: TaskStatus;
  completed_steps: number;
  total_steps: number;
  downloaded_bytes: number;
  total_bytes: number | null;
  speed_bps: number | null;
  eta_secs: number | null;
  percent: number | null;
  active_children: number;
  error_items: TaskErrorItem[];
  created_at: number;
  updated_at: number;
};

export type TasksCorner = 'bottom-right' | 'bottom-left' | 'top-right' | 'top-left';
export const TASK_CORNERS: TasksCorner[] = [
  'bottom-right',
  'bottom-left',
  'top-right',
  'top-left',
];

export type ManagerMode = 'sequential' | 'network' | 'multi';

export const taskState = $state({
  tasks: [] as TaskEvent[],
  corner: 'bottom-right' as TasksCorner,
  expanded: true,
  initialized: false,
  dismissedFailed: [] as string[],
  manager: null as null | { taskId: string; mode: ManagerMode },
});

let started = false;
let hydrating = false;
let pendingEvents: TaskEvent[] = [];

function toNumber(value: unknown, fallback = 0): number {
  const n = Number(value);
  return Number.isFinite(n) ? n : fallback;
}

function normalizeTask(raw: any): TaskEvent {
  const errorItems = Array.isArray(raw?.error_items)
    ? raw.error_items
    : Array.isArray(raw?.errorItems)
      ? raw.errorItems
      : [];
  const totalBytesRaw = raw?.total_bytes ?? raw?.totalBytes ?? null;
  const totalBytes = totalBytesRaw === null || totalBytesRaw === undefined ? null : toNumber(totalBytesRaw);
  const percentRaw = raw?.percent ?? null;
  const speedRaw = raw?.speed_bps ?? raw?.speedBps ?? null;
  const etaRaw = raw?.eta_secs ?? raw?.etaSecs ?? null;
  const parentRaw = raw?.parent_id ?? raw?.parentId ?? null;
  const status = String(raw?.status ?? 'queued') as TaskStatus;
  const completed = toNumber(raw?.completed_steps ?? raw?.completedSteps);
  const total = toNumber(raw?.total_steps ?? raw?.totalSteps);
  const downloaded = toNumber(raw?.downloaded_bytes ?? raw?.downloadedBytes);
  let percent: number | null = percentRaw === null || percentRaw === undefined ? null : toNumber(percentRaw);
  if (percent === null) {
    if (totalBytes && totalBytes > 0) percent = Math.max(0, Math.min(100, (downloaded / totalBytes) * 100));
    else if (total > 0) percent = Math.max(0, Math.min(100, (completed / total) * 100));
  }
  return {
    task_id: String(raw?.task_id ?? raw?.taskId ?? ''),
    parent_id: parentRaw === null || parentRaw === undefined ? null : String(parentRaw),
    title: String(raw?.title ?? ''),
    kind: String(raw?.kind ?? 'download'),
    status,
    completed_steps: completed,
    total_steps: total,
    downloaded_bytes: downloaded,
    total_bytes: totalBytes,
    speed_bps: speedRaw === null || speedRaw === undefined ? null : toNumber(speedRaw),
    eta_secs: etaRaw === null || etaRaw === undefined ? null : toNumber(etaRaw),
    percent,
    active_children: toNumber(raw?.active_children ?? raw?.activeChildren),
    error_items: errorItems.map((item: any) => ({
      url: String(item?.url ?? ''),
      reason: String(item?.reason ?? ''),
      retries: toNumber(item?.retries),
    })),
    created_at: toNumber(raw?.created_at ?? raw?.createdAt),
    updated_at: toNumber(raw?.updated_at ?? raw?.updatedAt),
  };
}

export function upsertTask(raw: unknown) {
  const ev = normalizeTask(raw);
  if (!ev.task_id) return;
  const at = taskState.tasks.findIndex((item) => item.task_id === ev.task_id);
  if (at === -1) {
    taskState.tasks = [...taskState.tasks, ev];
    return;
  }
  const existing = taskState.tasks[at];
  if (ev.updated_at && existing.updated_at && ev.updated_at < existing.updated_at) return;
  const next = taskState.tasks.slice();
  next[at] = ev;
  taskState.tasks = next;
}

export async function refreshTasks() {
  try {
    const listed = await tauriInvoke<TaskEvent[]>('list_tasks');
    if (!Array.isArray(listed)) return;
    const existing = new Map(taskState.tasks.map((task) => [task.task_id, task]));
    const next: TaskEvent[] = [];
    for (const raw of listed) {
      const ev = normalizeTask(raw);
      if (!ev.task_id) continue;
      const current = existing.get(ev.task_id);
      next.push(current && current.updated_at > ev.updated_at ? current : ev);
    }
    taskState.tasks = next;
  } catch {
    // plain web preview without a mock handler: keep the local mirror
  }
}

export function initTasks() {
  if (started) return;
  started = true;
  hydrating = true;
  void (async () => {
    try {
      await tauriListen<TaskEvent>('task-event', (event) => {
        if (hydrating) pendingEvents.push(normalizeTask(event.payload));
        else upsertTask(event.payload);
      });
    } catch {
      // no event pane
    }
    const [listed, corner] = await Promise.allSettled([
      tauriInvoke<TaskEvent[]>('list_tasks'),
      tauriInvoke<string>('get_background_tasks_corner'),
    ]);
    if (listed.status === 'fulfilled' && Array.isArray(listed.value)) {
      taskState.tasks = listed.value
        .map((raw) => normalizeTask(raw))
        .filter((task) => task.task_id);
    }
    if (corner.status === 'fulfilled' && typeof corner.value === 'string') {
      const value = corner.value.trim().toLowerCase() as TasksCorner;
      if (TASK_CORNERS.includes(value)) taskState.corner = value;
    }
    hydrating = false;
    const buffered = pendingEvents;
    pendingEvents = [];
    for (const ev of buffered) upsertTask(ev);
    taskState.initialized = true;
  })();
}

export async function setTasksCorner(corner: TasksCorner) {
  if (!TASK_CORNERS.includes(corner)) return false;
  const previous = taskState.corner;
  taskState.corner = corner;
  try {
    const saved = await tauriInvoke<string>('set_background_tasks_corner', { corner });
    if (typeof saved === 'string' && TASK_CORNERS.includes(saved as TasksCorner)) {
      taskState.corner = saved as TasksCorner;
    }
    return true;
  } catch {
    taskState.corner = previous;
    toast(t('task-toast-corner-failed'), 'error');
    return false;
  }
}

export async function cancelTask(taskId: string, { silent = false } = {}) {
  try {
    await tauriInvoke('cancel_task', { taskId });
  } catch (e) {
    if (!silent) toast(t('task-toast-cancel-failed', { error: String(e) }), 'error');
    return false;
  }
  await refreshTasks();
  taskState.dismissedFailed = taskState.dismissedFailed.filter((id) => id !== taskId);
  if (!silent) toast(t('task-toast-cancelled'), 'info');
  return true;
}

export async function dismissFailedTask(taskId: string, toastKey: string | null = 'task-toast-skipped') {
  // Failed tasks stay Failed in the backend registry until retried; the
  // widget treats them as unread until the user aborts/skips/dismisses one.
  taskState.dismissedFailed = [...new Set([...taskState.dismissedFailed, taskId])];
  try {
    // cancel any still-active descendants of the failed parent
    await tauriInvoke('cancel_task', { taskId });
  } catch {
    // a terminal task may reject cancellation in some registries
  }
  await refreshTasks();
  if (toastKey) toast(t(toastKey), 'info');
  return true;
}

export async function retryFailedTask(taskId: string) {
  taskState.dismissedFailed = taskState.dismissedFailed.filter((id) => id !== taskId);
  try {
    const updated = await tauriInvoke<TaskEvent>('retry_failed_task', { taskId });
    if (updated && (updated as any).task_id) upsertTask(updated);
    toast(t('task-toast-retrying'), 'info');
    return true;
  } catch (e) {
    toast(t('task-toast-retry-failed', { error: String(e) }), 'error');
    return false;
  }
}

export async function clearCompletedTasks() {
  try {
    await tauriInvoke('clear_completed_tasks');
    taskState.tasks = taskState.tasks.filter(
      (task) => task.status !== 'completed' && task.status !== 'cancelled',
    );
    await refreshTasks();
    toast(t('task-toast-cleared'), 'info');
    return true;
  } catch (e) {
    toast(t('task-toast-clear-failed', { error: String(e) }), 'error');
    return false;
  }
}

export function taskPercent(task: TaskEvent): number | null {
  if (typeof task.percent === 'number' && Number.isFinite(task.percent)) {
    return Math.max(0, Math.min(100, task.percent));
  }
  if (task.total_bytes && task.total_bytes > 0) {
    return Math.max(0, Math.min(100, (task.downloaded_bytes / task.total_bytes) * 100));
  }
  if (task.total_steps > 0) {
    return Math.max(0, Math.min(100, (task.completed_steps / task.total_steps) * 100));
  }
  return null;
}

export function isFailedUnread(task: TaskEvent) {
  return task.status === 'failed' && !taskState.dismissedFailed.includes(task.task_id);
}

export function isTaskRelevant(task: TaskEvent) {
  return (
    task.status === 'queued' ||
    task.status === 'running' ||
    isFailedUnread(task) ||
    task.status === 'completed'
  );
}

export function widgetTaskVisible() {
  return taskState.tasks.some(
    (task) =>
      task.status === 'queued' || task.status === 'running' || isFailedUnread(task),
  );
}

export function displayTasks(): TaskEvent[] {
  const rank: Record<string, number> = {
    running: 0,
    queued: 1,
    failed: 2,
    completed: 3,
  };
  return taskState.tasks
    .filter(isTaskRelevant)
    .slice()
    .sort((a, b) => (rank[a.status] ?? 9) - (rank[b.status] ?? 9) || a.created_at - b.created_at);
}

export function activeTasks(): TaskEvent[] {
  return taskState.tasks.filter((task) => task.status === 'queued' || task.status === 'running');
}

export function failedUnreadCount(): number {
  return taskState.tasks.filter(isFailedUnread).length;
}

export function activeAveragePercent(): number | null {
  const active = activeTasks();
  if (!active.length) return null;
  const values = active
    .map((task) => taskPercent(task))
    .filter((value): value is number => value !== null);
  if (!values.length) return null;
  return Math.round(values.reduce((sum, value) => sum + value, 0) / values.length);
}

export function taskById(taskId: string | null | undefined): TaskEvent | null {
  if (!taskId) return null;
  return taskState.tasks.find((task) => task.task_id === taskId) ?? null;
}

export function childrenOf(taskId: string): TaskEvent[] {
  return taskState.tasks.filter((task) => task.parent_id === taskId);
}

export function openTaskManager(taskId: string) {
  const task = taskById(taskId);
  if (!task) return;
  let mode: ManagerMode = 'sequential';
  if (task.status === 'failed') {
    mode = 'network';
  } else if (task.kind === 'dep_check' || task.status === 'completed' || task.status === 'cancelled') {
    mode = 'sequential';
  } else if (
    (task.status === 'running' || task.status === 'queued') &&
    (task.kind === 'download' || task.kind === 'modpack')
  ) {
    mode = 'multi';
  } else if (childrenOf(taskId).length > 1 || task.active_children > 1) {
    mode = 'multi';
  }
  taskState.manager = { taskId, mode };
}

export function closeTaskManager() {
  taskState.manager = null;
}

export function minimizeTaskManager() {
  taskState.manager = null;
  taskState.expanded = true;
  toast(t('task-toast-minimized'), 'info');
}

export function collapseWidgetOnEscape() {
  if (taskState.expanded && widgetTaskVisible()) {
    taskState.expanded = false;
    return true;
  }
  return false;
}

export async function copyText(text: string): Promise<boolean> {
  try {
    if (typeof navigator !== 'undefined' && navigator.clipboard?.writeText) {
      await navigator.clipboard.writeText(text);
      return true;
    }
  } catch {
    // fall through to execCommand
  }
  try {
    if (typeof document === 'undefined') return false;
    const area = document.createElement('textarea');
    area.value = text;
    area.setAttribute('readonly', '');
    area.style.position = 'fixed';
    area.style.opacity = '0';
    document.body.appendChild(area);
    area.select();
    const ok = document.execCommand('copy');
    document.body.removeChild(area);
    return ok;
  } catch {
    return false;
  }
}

export async function copyTaskUrl(url: string) {
  if (!url) {
    toast(t('task-toast-no-url'), 'warning');
    return false;
  }
  const ok = await copyText(url);
  toast(ok ? t('task-toast-copied') : t('task-toast-copy-failed'), ok ? 'success' : 'error');
  return ok;
}
