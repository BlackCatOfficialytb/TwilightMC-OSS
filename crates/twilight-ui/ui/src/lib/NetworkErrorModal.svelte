<script lang="ts">
  // UI 2: network failure detail. Error URLs/reasons arrive already redacted
  // from the backend TaskRegistry (`TaskErrorItem`).
  import { onMount } from 'svelte';
  import { t } from './i18n.svelte.ts';
  import { pushOverlay, popOverlay } from './overlays.js';
  import {
    taskState,
    taskById,
    taskPercent,
    activeTasks,
    retryFailedTask,
    dismissFailedTask,
    copyTaskUrl,
    closeTaskManager,
  } from './tasks.svelte.ts';

  let { taskId } = $props();

  let task = $derived(taskById(taskId));
  let retrying = $state(false);
  let skipping = $state(false);

  let errorRows = $derived.by(() => {
    const items = task?.error_items ?? [];
    if (items.length) {
      return items.map((item) => ({
        url: item.url ?? '',
        reason: item.reason || t('task-error-generic'),
        retries: Number(item.retries ?? 0),
      }));
    }
    return [{ url: '', reason: t('task-error-generic'), retries: 0 }];
  });

  let retries = $derived(Math.max(...errorRows.map((row) => row.retries), 0));
  let frozenPercent = $derived.by(() => {
    if (!task) return 0;
    if (task.status === 'completed' || task.status === 'queued') return 0;
    return Math.max(0, Math.min(100, taskPercent(task) ?? 0));
  });
  let hasOtherActive = $derived(activeTasks().some((entry) => entry.task_id !== taskId));
  let hasCopyableUrl = $derived(errorRows.some((row) => row.url));

  onMount(() => {
    const closer = pushOverlay(() => closeTaskManager());
    return () => popOverlay(closer);
  });

  async function onRetry() {
    if (retrying) return;
    retrying = true;
    const ok = await retryFailedTask(taskId);
    retrying = false;
    if (ok) {
      // Retry returns to the sequential progress dialog (UI 1).
      taskState.manager = { taskId, mode: 'sequential' };
    }
  }

  async function onCopyUrl() {
    const url = errorRows.find((row) => row.url)?.url ?? '';
    await copyTaskUrl(url);
  }

  async function onSkip() {
    if (skipping) return;
    skipping = true;
    await dismissFailedTask(taskId);
    skipping = false;
    closeTaskManager();
  }

  async function onAbort() {
    if (skipping) return;
    skipping = true;
    await dismissFailedTask(taskId, 'task-toast-aborted');
    skipping = false;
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
    role="alertdialog"
    aria-modal="true"
    aria-labelledby="task-network-title"
    class="flex max-h-[82vh] w-[min(620px,92vw)] flex-col overflow-hidden rounded-[14px] border border-(--border) bg-(--bg-surface) text-(--text-main) shadow-2xl"
  >
    <div class="flex shrink-0 items-center gap-2 border-b border-(--border) bg-(--bg-subtle) px-3.5 py-3">
      <svg viewBox="0 0 16 16" width="16" height="16" class="shrink-0 text-amber-400" aria-hidden="true">
        <path
          fill="currentColor"
          d="M8.86 1.7a1 1 0 0 0-1.72 0L.68 13.1A1 1 0 0 0 1.54 14.6h12.92a1 1 0 0 0 .86-1.5L8.86 1.7zM8 5.5a.75.75 0 0 1 .75.75v3.25a.75.75 0 0 1-1.5 0V6.25A.75.75 0 0 1 8 5.5zm0 7.75a1 1 0 1 1 0-2 1 1 0 0 1 0 2z"
        />
      </svg>
      <h2 id="task-network-title" class="m-0 text-[14px] font-semibold">{t('task-net-title')}</h2>
    </div>

    <div class="flex min-h-0 flex-col gap-2.5 overflow-y-auto p-3.5">
      <div class="text-[12px] text-(--text-muted)">
        {t('task-net-summary', { count: errorRows.length, title: task?.title || t('task-widget-title') })}
      </div>
      <div class="text-[12px] text-(--text-muted)">
        {t('task-net-retries', { count: retries })}
      </div>

      <div class="overflow-x-auto rounded-lg border border-(--border)">
        <table class="w-full border-collapse text-left text-[11px]">
          <thead class="bg-(--bg-subtle)">
            <tr class="border-b border-(--border)">
              <th class="px-2 py-1.5 font-semibold text-(--text-muted)">{t('task-net-col-url')}</th>
              <th class="px-2 py-1.5 font-semibold text-(--text-muted)">{t('task-net-col-error')}</th>
            </tr>
          </thead>
          <tbody>
            {#each errorRows as row, index (index)}
              <tr class="border-b border-(--border) last:border-b-0">
                <td class="max-w-[280px] break-all px-2 py-1.5 font-mono text-[10px] text-sky-400">
                  {row.url || t('task-net-url-unavailable')}
                </td>
                <td class="break-words px-2 py-1.5 font-mono text-[10px] text-(--text-main)">
                  {row.reason}
                </td>
              </tr>
            {/each}
          </tbody>
        </table>
      </div>

      <div
        class="h-2 overflow-hidden rounded-full border border-(--border) bg-(--bg-subtle)"
        role="progressbar"
        aria-label={t('task-sequence-overall-aria')}
        aria-valuemin="0"
        aria-valuemax="100"
        aria-valuenow={Math.round(frozenPercent)}
      >
        <div class="h-full rounded-full bg-(--text-muted) opacity-60" style={`width:${frozenPercent}%`}></div>
      </div>
      <div class="font-mono text-[10px] text-(--text-muted)">
        {t('task-net-frozen', { percent: Math.round(frozenPercent) })}
      </div>
    </div>

    <div class="flex shrink-0 flex-wrap items-center gap-2 border-t border-(--border) bg-(--bg-subtle) px-3.5 py-3">
      <button
        type="button"
        class="rounded-[7px] bg-(--accent) px-3 py-1.5 text-[12px] font-medium text-(--on-accent) hover:bg-(--accent-hover) disabled:opacity-40"
        disabled={retrying || skipping}
        onclick={onRetry}
      >
        {retrying ? t('task-net-retrying') : t('task-widget-retry')}
      </button>
      <button
        type="button"
        class="rounded-[7px] border border-(--border) bg-(--bg-canvas) px-3 py-1.5 text-[12px] text-(--text-main) hover:border-(--text-muted) disabled:opacity-40"
        disabled={!hasCopyableUrl}
        onclick={onCopyUrl}
      >
        {t('task-widget-copy-url')}
      </button>
      {#if hasOtherActive}
        <button
          type="button"
          class="rounded-[7px] border border-(--border) bg-(--bg-canvas) px-3 py-1.5 text-[12px] text-(--text-main) hover:border-(--text-muted) disabled:opacity-40"
          disabled={skipping || retrying}
          onclick={onSkip}
        >
          {t('task-net-skip')}
        </button>
      {/if}
      <button
        type="button"
        class="ml-auto rounded-[7px] border border-rose-500/40 px-3 py-1.5 text-[12px] text-rose-400 hover:bg-rose-500/10 disabled:opacity-40"
        disabled={skipping || retrying}
        onclick={onAbort}
      >
        {t('task-net-abort')}
      </button>
    </div>
  </div>
</div>
