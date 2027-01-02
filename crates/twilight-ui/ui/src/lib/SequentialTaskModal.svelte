<script lang="ts">
  // UI 1: sequential task detail with an overall bar and nested subtasks.
  import { onMount } from 'svelte';
  import { t } from './i18n.svelte.ts';
  import { pushOverlay, popOverlay } from './overlays.js';
  import {
    taskById,
    childrenOf,
    taskPercent,
    minimizeTaskManager,
    closeTaskManager,
    cancelTask,
    type TaskEvent,
  } from './tasks.svelte.ts';

  let { taskId } = $props();

  let task = $derived(taskById(taskId));
  let children = $derived(childrenOf(taskId));
  let rows = $derived(children.length ? children : task ? [task] : []);
  let cancelling = $state(false);

  let overall = $derived.by(() => {
    if (!task) return null;
    if (task.status === 'completed') return 100;
    if (task.status === 'queued' || task.status === 'failed') return 0;
    return taskPercent(task);
  });

  let progressLine = $derived.by(() => {
    if (!task) return t('task-seq-working');
    if (task.total_steps > 0) {
      const current =
        task.status === 'completed'
          ? task.total_steps
          : Math.min(task.total_steps, Math.max(1, task.completed_steps + 1));
      return t('task-seq-progress-line', { current, total: task.total_steps });
    }
    return task.title || t('task-seq-working');
  });

  function rowPercent(row: TaskEvent): number | null {
    if (row.status === 'completed') return 100;
    return taskPercent(row);
  }

  function rowLabel(row: TaskEvent, pct: number | null): string {
    if (pct !== null) return `${Math.round(pct)}%`;
    switch (row.status) {
      case 'queued':
        return t('task-status-queued');
      case 'completed':
        return t('task-status-completed');
      case 'failed':
        return t('task-status-failed');
      case 'cancelled':
        return t('task-status-cancelled');
      default:
        return t('task-status-running');
    }
  }

  onMount(() => {
    const closer = pushOverlay(() => closeTaskManager());
    return () => popOverlay(closer);
  });

  async function onCancel() {
    if (cancelling) return;
    cancelling = true;
    await cancelTask(taskId, { silent: true });
    cancelling = false;
    closeTaskManager();
  }
</script>

<div
  role="presentation"
  class="fixed inset-0 z-[70] flex items-center justify-center p-4"
  style="background: var(--scrim)"
  onclick={(e) => {
    if (e.target === e.currentTarget) closeTaskManager();
  }}
>
  <div
    role="dialog"
    aria-modal="true"
    aria-labelledby="task-sequential-title"
    class="flex max-h-[82vh] w-[min(560px,92vw)] flex-col overflow-hidden rounded-[14px] border border-(--border) bg-(--bg-surface) text-(--text-main) shadow-2xl"
  >
    <div class="flex shrink-0 items-center gap-2 border-b border-(--border) bg-(--bg-subtle) px-3.5 py-3">
      <h2 id="task-sequential-title" class="m-0 min-w-0 truncate text-[14px] font-semibold">
        {task?.title || t('task-widget-title')}
      </h2>
    </div>

    <div class="flex min-h-0 flex-col gap-2.5 overflow-y-auto p-3.5">
      <div class="text-[12px] text-(--text-muted)">{progressLine}</div>
      <div
        class="h-2 overflow-hidden rounded-full border border-(--border) bg-(--bg-subtle)"
        role="progressbar"
        aria-label={t('task-sequence-overall-aria')}
        aria-valuemin="0"
        aria-valuemax="100"
        aria-valuenow={overall === null ? undefined : Math.round(overall)}
      >
        {#if overall !== null}
          <div
            class="h-full rounded-full bg-(--accent) transition-[width] duration-150"
            style={`width:${Math.max(0, Math.min(100, overall))}%`}
          ></div>
        {:else}
          <div class="task-modal-indeterminate h-full w-2/5 rounded-full bg-(--accent)"></div>
        {/if}
      </div>

      {#if rows.length}
        <div class="flex flex-col gap-2">
          {#each rows as row (row.task_id)}
            {@const pct = rowPercent(row)}
            <div class="flex flex-col gap-1 rounded-lg border border-(--border) bg-(--bg-canvas) p-2">
              <div class="flex items-center justify-between gap-2">
                <span class="min-w-0 truncate text-[11px] text-(--text-main)" title={row.title}>
                  {row.title}
                </span>
                <span
                  class="shrink-0 font-mono text-[10px] {row.status === 'failed'
                    ? 'text-rose-400'
                    : 'text-(--text-muted)'}"
                >
                  {rowLabel(row, pct)}
                </span>
              </div>
              <div class="h-1.5 overflow-hidden rounded-full bg-(--bg-subtle)" aria-hidden="true">
                {#if pct !== null}
                  <div
                    class="h-full rounded-full {row.status === 'failed'
                      ? 'bg-rose-500'
                      : row.status === 'completed'
                        ? 'bg-green-500'
                        : 'bg-(--accent)'} transition-[width] duration-150"
                    style={`width:${Math.max(0, Math.min(100, pct))}%`}
                  ></div>
                {:else}
                  <div class="task-modal-indeterminate h-full w-2/5 rounded-full bg-(--accent)"></div>
                {/if}
              </div>
            </div>
          {/each}
        </div>
      {/if}
    </div>

    <div class="flex shrink-0 flex-wrap items-center gap-2 border-t border-(--border) bg-(--bg-subtle) px-3.5 py-3">
      <button
        type="button"
        class="rounded-[7px] border border-(--border) bg-(--bg-canvas) px-3 py-1.5 text-[12px] text-(--text-main) hover:border-(--text-muted)"
        onclick={() => minimizeTaskManager()}
      >
        {t('task-modal-minimize')}
      </button>
      <button
        type="button"
        class="rounded-[7px] border border-rose-500/40 px-3 py-1.5 text-[12px] text-rose-400 hover:bg-rose-500/10 disabled:opacity-40"
        disabled={cancelling}
        onclick={onCancel}
      >
        {t('task-modal-cancel')}
      </button>
    </div>
  </div>
</div>

<style>
  .task-modal-indeterminate {
    animation: task-modal-indeterminate 1.1s ease-in-out infinite;
  }

  @keyframes task-modal-indeterminate {
    0% {
      transform: translateX(-110%);
    }
    100% {
      transform: translateX(270%);
    }
  }

  @media (prefers-reduced-motion: reduce) {
    .task-modal-indeterminate {
      animation-duration: 0.001ms !important;
      animation-iteration-count: 1 !important;
    }
  }
</style>
