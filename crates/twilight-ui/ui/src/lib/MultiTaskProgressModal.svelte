<script lang="ts">
  // UI 4: concurrent multi-task progress with a scrollable list of child bars.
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

  let cancelling = $state(false);
  let task = $derived(taskById(taskId));
  let children = $derived(childrenOf(taskId));
  let rows = $derived(children.length ? children : task ? [task] : []);

  let activeRows = $derived(rows.filter((row) => row.status === 'running' || row.status === 'queued').length);
  let doneSteps = $derived(rows.reduce((sum, row) => sum + (row.completed_steps || 0), 0));
  let totalSteps = $derived(rows.reduce((sum, row) => sum + (row.total_steps || 0), 0));

  let overall = $derived.by(() => {
    const values = rows
      .map((row) => (row.status === 'completed' ? 100 : taskPercent(row)))
      .filter((value): value is number => value !== null);
    if (!values.length) {
      if (task?.status === 'completed') return 100;
      return null;
    }
    return Math.round(values.reduce((sum, value) => sum + value, 0) / values.length);
  });

  let headerLine = $derived.by(() => {
    const count = activeRows || rows.length;
    if (totalSteps > 0) {
      return t('task-multi-running', { count, done: doneSteps, total: totalSteps });
    }
    return t('task-multi-running-simple', { count });
  });

  function rowPercent(row: TaskEvent): number | null {
    if (row.status === 'completed') return 100;
    return taskPercent(row);
  }

  function rowValue(row: TaskEvent, pct: number | null): string {
    if (row.status === 'failed') return t('task-status-failed');
    if (row.status === 'cancelled') return t('task-status-cancelled');
    if (pct !== null) return `${Math.round(pct)}%`;
    return t('task-modal-working');
  }

  function barClass(row: TaskEvent): string {
    if (row.status === 'failed') return 'bg-rose-500';
    if (row.status === 'completed') return 'bg-green-500';
    return 'bg-(--accent)';
  }

  onMount(() => {
    const closer = pushOverlay(() => closeTaskManager());
    return () => popOverlay(closer);
  });

  async function onCancel() {
    if (cancelling) return;
    cancelling = true;
    await cancelTask(taskId);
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
    aria-labelledby="task-multi-title"
    class="flex max-h-[82vh] w-[min(580px,92vw)] flex-col overflow-hidden rounded-[14px] border border-(--border) bg-(--bg-surface) text-(--text-main) shadow-2xl"
  >
    <div class="flex shrink-0 flex-col gap-0.5 border-b border-(--border) bg-(--bg-subtle) px-3.5 py-3">
      <h2 id="task-multi-title" class="m-0 text-[14px] font-semibold">{t('task-multi-title')}</h2>
      {#if task?.title}
        <span class="truncate text-[11px] text-(--text-muted)">{task.title}</span>
      {/if}
    </div>

    <div class="flex min-h-0 flex-col gap-2.5 overflow-hidden p-3.5">
      <div class="text-[12px] text-(--text-muted)">{headerLine}</div>
      <div
        class="h-2 shrink-0 overflow-hidden rounded-full border border-(--border) bg-(--bg-subtle)"
        role="progressbar"
        aria-label={t('task-sequence-overall-aria')}
        aria-valuemin="0"
        aria-valuemax="100"
        aria-valuenow={overall === null ? undefined : overall}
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

      <div class="flex min-h-0 max-h-60 flex-col gap-2 overflow-y-auto pr-0.5">
        {#each rows as row (row.task_id)}
          {@const pct = rowPercent(row)}
          <div class="flex items-center gap-2 rounded-[7px] border border-(--border) bg-(--bg-canvas) px-2 py-1.5">
            <span class="min-w-0 flex-1 truncate text-[11px] text-(--text-main)" title={row.title}>
              {row.title}
            </span>
            <div class="h-1.5 w-28 shrink-0 overflow-hidden rounded-full bg-(--bg-subtle)" aria-hidden="true">
              {#if pct !== null}
                <div
                  class="h-full rounded-full {barClass(row)} transition-[width] duration-150"
                  style={`width:${Math.max(0, Math.min(100, pct))}%`}
                ></div>
              {:else if row.status === 'running' || row.status === 'queued'}
                <div class="task-modal-indeterminate h-full w-2/5 rounded-full bg-(--accent)"></div>
              {/if}
            </div>
            <span
              class="w-14 shrink-0 text-right font-mono text-[10px] {row.status === 'failed'
                ? 'text-rose-400'
                : 'text-(--text-muted)'}"
            >
              {rowValue(row, pct)}
            </span>
          </div>
        {/each}
      </div>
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
        class="ml-auto rounded-[7px] border border-rose-500/40 px-3 py-1.5 text-[12px] text-rose-400 hover:bg-rose-500/10 disabled:opacity-40"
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
