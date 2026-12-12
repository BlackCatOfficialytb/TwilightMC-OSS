<script>
  import { tauriInvoke } from './tauri';
  // Schedules tab: recurring launcher tasks persisted in the server's
  // schedules.json — send a console command, take a snapshot or restart the
  // server. The backend fires due schedules from its 10s ticker while the
  // server runs; "Run Now" executes one immediately.
  import { onMount } from 'svelte';
  import { toast, confirmAlert } from './alerts.svelte.js';
  import { t } from './i18n.svelte.ts';
  import { formatTimestamp } from './server-helpers.js';

  let { server } = $props();

  let schedules = $state([]);
  let loading = $state(true);
  let busy = $state('');
  let action = $state('command');
  let command = $state('');
  let interval = $state(300);
  let enabled = $state(true);

  function api(cmd, args) {
    return tauriInvoke(cmd, args);
  }

  async function load() {
    loading = true;
    try {
      schedules = await api('list_server_schedules', { id: server.id });
    } catch (e) {
      toast(String(e), 'error');
    } finally {
      loading = false;
    }
  }

  async function add() {
    if (action === 'command' && !command.trim()) {
      toast(t('server-schedules-needs-command'), 'warning');
      return;
    }
    busy = 'add';
    try {
      schedules = await api('upsert_server_schedule', {
        id: server.id,
        schedule: {
          id: null,
          action,
          command: action === 'command' ? command.trim() : null,
          intervalSecs: Math.max(10, Math.floor(Number(interval) || 0)),
          enabled,
        },
      });
      command = '';
      toast(t('server-schedules-created'), 'success');
    } catch (e) {
      toast(String(e), 'error');
    } finally {
      busy = '';
    }
  }

  async function toggle(schedule) {
    busy = schedule.id;
    try {
      schedules = await api('upsert_server_schedule', {
        id: server.id,
        schedule: {
          id: schedule.id,
          action: schedule.action,
          command: schedule.command ?? null,
          intervalSecs: schedule.interval_secs,
          enabled: !schedule.enabled,
        },
      });
    } catch (e) {
      toast(String(e), 'error');
    } finally {
      busy = '';
    }
  }

  async function runNow(schedule) {
    busy = schedule.id;
    try {
      await api('run_server_schedule', { id: server.id, scheduleId: schedule.id });
      toast(t('server-schedules-executed'), 'success');
      await load();
    } catch (e) {
      toast(String(e), 'error');
    } finally {
      busy = '';
    }
  }

  async function remove(schedule) {
    const ok = await confirmAlert({
      title: t('common-delete'),
      message: t('server-schedules-delete-confirm', { action: actionLabel(schedule.action) }),
    });
    if (!ok) return;
    busy = schedule.id;
    try {
      schedules = await api('delete_server_schedule', {
        id: server.id,
        scheduleId: schedule.id,
      });
      toast(t('server-schedules-deleted'), 'success');
    } catch (e) {
      toast(String(e), 'error');
    } finally {
      busy = '';
    }
  }

  function actionLabel(kind) {
    if (kind === 'snapshot') return t('server-schedules-snapshot');
    if (kind === 'restart') return t('server-schedules-restart');
    return t('server-schedules-command');
  }

  onMount(load);
</script>

<div class="flex min-h-0 flex-1 flex-col gap-3 overflow-y-auto p-4">
  <p class="text-[11.5px] text-(--text-muted)">{t('server-schedules-desc')}</p>

  <!-- new schedule -->
  <div class="rounded-lg border border-(--border) bg-(--bg-subtle) p-3">
    <div class="grid gap-2" style="grid-template-columns: minmax(140px, 1fr) minmax(120px, 1.6fr) minmax(110px, 0.8fr);">
      <label class="flex flex-col gap-1">
        <span class="text-[10.5px] font-medium text-(--text-muted)">{t('server-schedules-action')}</span>
        <select
          class="h-8 rounded border border-(--border) bg-(--bg-2) px-2 text-[12px] outline-none focus:border-(--accent)"
          bind:value={action}
        >
          <option value="command">{t('server-schedules-command')}</option>
          <option value="snapshot">{t('server-schedules-snapshot')}</option>
          <option value="restart">{t('server-schedules-restart')}</option>
        </select>
      </label>

      <label class="flex flex-col gap-1">
        <span class="text-[10.5px] font-medium text-(--text-muted)">{t('server-schedules-command-label')}</span>
        <input
          class="h-8 rounded border border-(--border) bg-(--bg-2) px-2 font-mono text-[11.5px] outline-none focus:border-(--accent) disabled:opacity-40"
          bind:value={command}
          disabled={action !== 'command'}
          placeholder="say Server restarting in 5 minutes..."
        />
      </label>

      <label class="flex flex-col gap-1">
        <span class="text-[10.5px] font-medium text-(--text-muted)">{t('server-schedules-interval')}</span>
        <input
          type="number"
          min="10"
          step="10"
          class="h-8 rounded border border-(--border) bg-(--bg-2) px-2 text-[12px] outline-none focus:border-(--accent)"
          bind:value={interval}
        />
      </label>
    </div>

    <div class="mt-2 flex items-center justify-between gap-2">
      <label class="flex items-center gap-2 text-[11.5px]">
        <input type="checkbox" class="h-3.5 w-3.5 accent-(--accent)" bind:checked={enabled} />
        {t('server-schedules-enabled')}
        <span class="text-[10.5px] text-(--text-muted)">{t('server-schedules-interval-hint')}</span>
      </label>
      <button
        class="rounded bg-(--accent) px-3 py-1.5 text-[12px] font-medium text-(--on-accent) hover:bg-(--accent-hover) disabled:opacity-40"
        disabled={busy !== ''}
        onclick={add}
      >
        {t('server-schedules-add')}
      </button>
    </div>
  </div>

  <!-- schedule table -->
  <div class="min-h-0 flex-1 overflow-y-auto rounded-lg border border-(--border)">
    <table class="w-full text-left text-[12px]">
      <thead class="sticky top-0 bg-(--bg-2) text-[10.5px] tracking-wide text-(--text-muted) uppercase">
        <tr>
          <th class="px-2.5 py-2 font-medium">{t('server-schedules-col-action')}</th>
          <th class="px-2.5 py-2 font-medium">{t('server-schedules-col-interval')}</th>
          <th class="w-44 px-2.5 py-2 font-medium">{t('server-schedules-col-last')}</th>
          <th class="w-28 px-2.5 py-2 font-medium">{t('server-schedules-col-state')}</th>
          <th class="w-52 px-2.5 py-2"></th>
        </tr>
      </thead>
      <tbody>
        {#if loading}
          <tr><td colspan="5" class="px-2.5 py-4 text-(--text-muted)">{t('common-loading')}</td></tr>
        {:else if schedules.length === 0}
          <tr><td colspan="5" class="px-2.5 py-4 text-(--text-muted)">{t('server-schedules-empty')}</td></tr>
        {:else}
          {#each schedules as schedule (schedule.id)}
            <tr class="border-t border-(--border) hover:bg-(--bg-subtle)">
              <td class="px-2.5 py-1.5">
                <div class="font-medium">{actionLabel(schedule.action)}</div>
                {#if schedule.command}
                  <div class="truncate font-mono text-[10.5px] text-(--text-muted)">{schedule.command}</div>
                {/if}
              </td>
              <td class="px-2.5 py-1.5 text-(--text-muted)">
                {t('server-schedules-interval-value', { secs: schedule.interval_secs })}
              </td>
              <td class="px-2.5 py-1.5 text-(--text-muted)">
                {schedule.last_run ? formatTimestamp(schedule.last_run) : t('server-schedules-never')}
              </td>
              <td class="px-2.5 py-1.5">
                <button
                  class="rounded-full px-2 py-0.5 text-[10px] font-medium {schedule.enabled
                    ? 'bg-green-500/15 text-green-500'
                    : 'bg-(--bg-3) text-(--text-muted)'}"
                  disabled={busy !== ''}
                  onclick={() => toggle(schedule)}
                  title={t('server-schedules-toggle')}
                >
                  {schedule.enabled ? t('server-schedules-on') : t('server-schedules-off')}
                </button>
              </td>
              <td class="px-2.5 py-1.5">
                <div class="flex justify-end gap-1.5">
                  <button
                    class="rounded border border-(--border) px-2 py-1 text-[11px] hover:border-(--accent) disabled:opacity-40"
                    disabled={busy !== ''}
                    onclick={() => runNow(schedule)}
                  >
                    {t('server-schedules-run-now')}
                  </button>
                  <button
                    class="rounded border border-rose-500/40 px-2 py-1 text-[11px] text-rose-400 hover:bg-rose-500/10 disabled:opacity-40"
                    disabled={busy !== ''}
                    onclick={() => remove(schedule)}
                  >
                    {t('common-delete')}
                  </button>
                </div>
              </td>
            </tr>
          {/each}
        {/if}
      </tbody>
    </table>
  </div>

  <p class="text-[10.5px] text-(--text-muted)">{t('server-schedules-running-only')}</p>
</div>
