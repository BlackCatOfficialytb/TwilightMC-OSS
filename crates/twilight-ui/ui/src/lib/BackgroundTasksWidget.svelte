<script lang="ts">
  // Docked Background Tasks surface. Anchored in the workspace main area so
  // the top clears the topbar/banners and the bottom clears the console drawer.
  import { t } from './i18n.svelte.ts';
  import {
    taskState,
    widgetTaskVisible,
    displayTasks,
    activeTasks,
    activeAveragePercent,
    failedUnreadCount,
    taskPercent,
    openTaskManager,
    cancelTask,
    clearCompletedTasks,
    retryFailedTask,
    copyTaskUrl,
    type TaskEvent,
  } from './tasks.svelte.ts';

  let visible = $derived(widgetTaskVisible());
  let tasks = $derived(displayTasks());
  let completedCount = $derived(tasks.filter((task) => task.status === 'completed').length);
  let activeCount = $derived(activeTasks().length);
  let failedCount = $derived(failedUnreadCount());

  function fmtBytes(bytes: number): string {
    const value = Number.isFinite(bytes) ? Math.max(0, bytes) : 0;
    if (value >= 1024 * 1024 * 1024) return `${(value / 1024 / 1024 / 1024).toFixed(2)} GB`;
    if (value >= 1024 * 1024) return `${(value / 1024 / 1024).toFixed(1)} MB`;
    if (value >= 1024) return `${(value / 1024).toFixed(1)} KB`;
    return `${Math.round(value)} B`;
  }

  function fmtDuration(seconds: number): string {
    const secs = Math.max(0, Math.round(seconds));
    if (secs >= 60) {
      return t('task-eta-minutes', { minutes: Math.floor(secs / 60), seconds: secs % 60 });
    }
    return t('task-eta-seconds', { seconds: secs });
  }

  function statusLabel(task: TaskEvent): string {
    switch (task.status) {
      case 'queued':
        return t('task-status-queued');
      case 'running':
        return t('task-status-running');
      case 'completed':
        return t('task-status-completed');
      case 'failed':
        return t('task-status-failed');
      default:
        return t('task-status-cancelled');
    }
  }

  function metaLine(task: TaskEvent): string {
    const parts: string[] = [];
    const pct = taskPercent(task);
    if (task.status === 'completed') {
      parts.push(t('task-meta-completed'));
    } else if (task.status === 'queued') {
      parts.push(t('task-meta-queued'));
    } else if (task.status === 'running') {
      parts.push(statusLabel(task));
      if (pct !== null) parts.push(t('task-meta-percent', { percent: Math.round(pct) }));
    } else if (pct !== null) {
      parts.push(t('task-meta-percent', { percent: Math.round(pct) }));
    } else {
      parts.push(t('task-meta-working'));
    }
    if (task.total_bytes && task.total_bytes > 0) {
      parts.push(
        t('task-meta-bytes', {
          done: fmtBytes(task.downloaded_bytes),
          total: fmtBytes(task.total_bytes),
        }),
      );
    } else if (task.total_steps > 0) {
      parts.push(t('task-meta-steps', { done: task.completed_steps, total: task.total_steps }));
    }
    if (task.status === 'running' && task.speed_bps) {
      parts.push(t('task-meta-speed', { speed: fmtBytes(task.speed_bps) }));
    }
    if (task.status === 'running' && task.eta_secs != null && task.eta_secs > 0) {
      parts.push(t('task-meta-eta', { eta: fmtDuration(task.eta_secs) }));
    }
    return parts.join(' · ');
  }

  function firstError(task: TaskEvent): { url: string; reason: string } {
    const item = task.error_items.find((entry) => entry.reason || entry.url) ?? task.error_items[0];
    return {
      url: item?.url ?? '',
      reason: item?.reason || t('task-card-failed-generic'),
    };
  }

  let pillMeta = $derived.by(() => {
    const avg = activeAveragePercent();
    if (activeCount > 0 && failedCount > 0) {
      return t('task-pill-active-failed', { active: activeCount, failed: failedCount });
    }
    if (activeCount > 0) {
      return avg !== null
        ? t('task-pill-active-percent', { count: activeCount, percent: Math.round(avg) })
        : t('task-pill-active', { count: activeCount });
    }
    return t('task-pill-failed', { count: failedCount });
  });

  async function onRetry(taskId: string) {
    await retryFailedTask(taskId);
  }
</script>

{#if visible}
  <div class="tasks-dock" data-corner={taskState.corner}>
    {#if taskState.expanded}
      <section
        class="widget flex w-[360px] max-w-full flex-col overflow-hidden rounded-xl border border-(--border) bg-(--bg-surface) text-(--text-main) shadow-2xl"
        aria-label={t('task-widget-title')}
      >
        <button
          type="button"
          class="flex shrink-0 items-center justify-between gap-2 border-b border-(--border) bg-(--bg-subtle) px-3 py-2.5 text-left hover:bg-(--bg-canvas)"
          aria-expanded="true"
          aria-controls="background-tasks-body"
          onclick={() => (taskState.expanded = false)}
          title={t('task-widget-collapse-title')}
        >
          <span class="flex min-w-0 items-center gap-2">
            <span class="text-[12px] font-semibold">{t('task-widget-title')}</span>
            <span
              class="inline-grid h-[18px] min-w-[18px] place-items-center rounded-full bg-(--brand-tint) px-1.5 font-mono text-[10px] font-semibold text-(--accent)"
              aria-label={t('task-widget-count-aria', { count: tasks.length })}
            >
              {tasks.length}
            </span>
          </span>
          <svg viewBox="0 0 16 16" width="12" height="12" class="shrink-0 text-(--text-muted)" aria-hidden="true">
            <path fill="currentColor" d="M3.2 5.8a.75.75 0 0 1 1.06 0L8 9.54l3.74-3.74a.75.75 0 1 1 1.06 1.06l-4.27 4.27a.75.75 0 0 1-1.06 0L3.2 6.86a.75.75 0 0 1 0-1.06z" />
          </svg>
        </button>

        <div id="background-tasks-body" class="max-h-[320px] shrink grow basis-auto space-y-2 overflow-y-auto p-2.5">
          {#each tasks as task (task.task_id)}
            {@const pct = taskPercent(task)}
            {@const fail = task.status === 'failed' ? firstError(task) : null}
            <article
              class="flex flex-col gap-2 rounded-[10px] border bg-(--bg-canvas) px-2.5 py-2.5 {task.status === 'failed'
                ? 'border-rose-500/40'
                : 'border-(--border)'}"
            >
              <div class="flex min-w-0 items-center gap-1.5">
                <span
                  class="h-2 w-2 shrink-0 rounded-full {task.status === 'running'
                    ? 'task-dot-running bg-(--accent)'
                    : task.status === 'completed'
                      ? 'bg-green-500'
                      : task.status === 'failed'
                        ? 'bg-rose-500'
                        : 'bg-amber-500'}"
                  aria-hidden="true"
                ></span>
                <span class="min-w-0 flex-1 truncate text-[12px] font-semibold" title={task.title}>
                  {task.title}
                </span>
                {#if task.status !== 'running' && task.status !== 'queued'}
                  <span
                    class="shrink-0 rounded-full px-1.5 py-0.5 text-[9px] font-bold uppercase tracking-wide {task.status === 'completed'
                      ? 'bg-green-500/15 text-green-500'
                      : 'bg-rose-500/15 text-rose-400'}"
                  >
                    {statusLabel(task)}
                  </span>
                {/if}
                <button
                  type="button"
                  class="shrink-0 rounded-md border border-(--accent)/40 px-2 py-0.5 text-[11px] font-medium text-(--accent) hover:bg-(--accent)/10"
                  onclick={() => openTaskManager(task.task_id)}
                >
                  {t('task-widget-manage')}
                </button>
              </div>

              {#if task.status === 'failed' && fail}
                <p class="m-0 text-[11px] leading-snug text-rose-400">{fail.reason}</p>
                {#if fail.url}
                  <p class="m-0 truncate rounded border border-(--border) bg-(--bg-subtle) px-1.5 py-1 font-mono text-[10px] text-sky-400" title={fail.url}>
                    {fail.url}
                  </p>
                {/if}
                <div class="flex items-center gap-1.5">
                  <button
                    type="button"
                    class="rounded-md border border-(--accent)/40 bg-(--brand-tint) px-2.5 py-1 text-[11px] font-medium text-(--accent) hover:border-(--accent)"
                    onclick={() => onRetry(task.task_id)}
                  >
                    {t('task-widget-retry')}
                  </button>
                  <button
                    type="button"
                    class="rounded-md px-2.5 py-1 text-[11px] text-(--text-muted) hover:bg-(--bg-subtle) hover:text-(--text-main) disabled:opacity-40"
                    disabled={!fail.url}
                    onclick={() => copyTaskUrl(fail.url)}
                  >
                    {t('task-widget-copy-url')}
                  </button>
                </div>
              {:else if task.status === 'completed'}
                <div class="flex items-center justify-between gap-2 text-[11px] text-(--text-muted)">
                  <span class="min-w-0 truncate font-mono text-[10px]">{metaLine(task)}</span>
                </div>
              {:else}
                <div
                  class="h-1.5 overflow-hidden rounded-full border border-(--border) bg-(--bg-subtle)"
                  role="progressbar"
                  aria-label={task.title}
                  aria-valuemin="0"
                  aria-valuemax="100"
                  aria-valuenow={pct === null ? undefined : Math.round(pct)}
                >
                  {#if pct !== null}
                    <div
                      class="h-full rounded-full bg-(--accent) transition-[width] duration-150"
                      style={`width:${pct}%`}
                    ></div>
                  {:else}
                    <div class="task-indeterminate h-full w-2/5 rounded-full bg-(--accent)"></div>
                  {/if}
                </div>
                <div class="flex items-center justify-between gap-2">
                  <span class="min-w-0 truncate font-mono text-[10px] text-(--text-muted)" title={metaLine(task)}>
                    {metaLine(task)}
                  </span>
                  <button
                    type="button"
                    class="shrink-0 rounded-md border border-rose-500/40 px-2 py-0.5 text-[11px] text-rose-400 hover:bg-rose-500/10"
                    onclick={() => cancelTask(task.task_id)}
                  >
                    {t('task-widget-cancel')}
                  </button>
                </div>
              {/if}
            </article>
          {/each}

          {#if completedCount > 0}
            <div class="flex justify-end pt-0.5">
              <button
                type="button"
                class="rounded-md px-2 py-1 text-[11px] text-(--text-muted) hover:bg-(--bg-subtle) hover:text-(--text-main)"
                onclick={() => clearCompletedTasks()}
              >
                {t('task-widget-clear-completed')}
              </button>
            </div>
          {/if}
        </div>
      </section>
    {:else}
      <button
        type="button"
        class="inline-flex max-w-[360px] items-center gap-2 whitespace-nowrap rounded-full border border-(--border) bg-(--bg-surface) px-3.5 py-2 text-(--text-main) shadow-2xl hover:border-(--accent)"
        aria-expanded="false"
        aria-controls="background-tasks-body"
        aria-label={t('task-widget-expand-aria')}
        onclick={() => (taskState.expanded = true)}
      >
        <span class="task-spinner h-3 w-3 shrink-0 rounded-full border-2 border-(--border) border-t-(--accent)" aria-hidden="true"></span>
        <span class="text-[12px] font-semibold">{t('task-widget-title')}</span>
        <span class="text-(--text-muted)" aria-hidden="true">·</span>
        <span class="font-mono text-[10px] text-(--text-muted)">{pillMeta}</span>
        <svg viewBox="0 0 16 16" width="9" height="9" class="shrink-0 text-(--text-muted)" aria-hidden="true">
          <path fill="currentColor" d="M5.8 3.2a.75.75 0 0 0 0 1.06L9.54 8l-3.74 3.74a.75.75 0 1 0 1.06 1.06l4.27-4.27a.75.75 0 0 0 0-1.06L6.86 3.2a.75.75 0 0 0-1.06 0z" />
        </svg>
      </button>
    {/if}
  </div>
{/if}

<style>
  .tasks-dock {
    position: absolute;
    inset: 0;
    z-index: 30;
    pointer-events: none;
  }

  .widget {
    position: absolute;
    max-height: min(440px, calc(100% - 32px));
    pointer-events: auto;
  }

  .tasks-dock[data-corner='bottom-right'] .widget,
  .tasks-dock[data-corner='bottom-right'] > button {
    right: 16px;
    bottom: 16px;
  }

  .tasks-dock[data-corner='bottom-left'] .widget,
  .tasks-dock[data-corner='bottom-left'] > button {
    left: 16px;
    bottom: 16px;
  }

  .tasks-dock[data-corner='top-right'] .widget,
  .tasks-dock[data-corner='top-right'] > button {
    right: 16px;
    top: 16px;
  }

  .tasks-dock[data-corner='top-left'] .widget,
  .tasks-dock[data-corner='top-left'] > button {
    left: 16px;
    top: 16px;
  }

  .tasks-dock > button {
    position: absolute;
    pointer-events: auto;
  }

  .task-spinner {
    animation: task-spin 1s linear infinite;
  }

  .task-dot-running {
    box-shadow: 0 0 0 3px var(--brand-tint);
    animation: task-dot-pulse 1.8s ease-in-out infinite;
  }

  .task-indeterminate {
    animation: task-indeterminate 1.1s ease-in-out infinite;
  }

  @keyframes task-spin {
    to {
      transform: rotate(360deg);
    }
  }

  @keyframes task-dot-pulse {
    0%,
    100% {
      box-shadow: 0 0 0 3px var(--brand-tint);
    }
    50% {
      box-shadow: 0 0 0 5px color-mix(in srgb, var(--accent) 10%, transparent);
    }
  }

  @keyframes task-indeterminate {
    0% {
      transform: translateX(-110%);
    }
    100% {
      transform: translateX(270%);
    }
  }

  @media (prefers-reduced-motion: reduce) {
    .task-spinner,
    .task-dot-running,
    .task-indeterminate {
      animation-duration: 0.001ms !important;
      animation-iteration-count: 1 !important;
    }
  }
</style>
