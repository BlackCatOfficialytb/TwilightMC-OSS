<script>
  import { tauriInvoke } from './tauri';
  // Overview tab: the server at a glance — status, quick power controls,
  // software/java/port summary, address + tunnel share boxes, live CPU/RAM/Disk
  // bars and the five newest activity entries. Polls every 2s while mounted.
  import { onMount } from 'svelte';
  import { toast } from './alerts.svelte.js';
  import { t } from './i18n.svelte.ts';
  import { formatBytes, formatTimestamp, formatUptime } from './server-helpers.js';

  let { server, connect = null, busy = '', onaction } = $props();

  let metrics = $state(null);
  let activity = $state([]);

  function api(cmd, args) {
    return tauriInvoke(cmd, args);
  }

  async function poll() {
    try {
      const [m, a] = await Promise.all([
        api('get_server_metrics', { id: server.id }),
        api('list_server_activity', { id: server.id }),
      ]);
      metrics = m;
      activity = a.slice(0, 5);
    } catch {
      // the server may vanish mid-poll (deleted elsewhere); keep the last view
    }
  }

  onMount(() => {
    poll();
    const timer = setInterval(poll, 2000);
    return () => clearInterval(timer);
  });

  const running = $derived(server.state === 'Running' || server.state === 'Starting');
  const cpuPercent = $derived(Math.max(0, Math.min(100, metrics?.cpu_percent ?? 0)));
  const memMiB = $derived((metrics?.memory_bytes ?? 0) / (1024 * 1024));
  const maxMiB = $derived(server.max_memory_mb || 0);
  const ramPercent = $derived(maxMiB ? Math.min(100, (memMiB / maxMiB) * 100) : 0);
  const diskPercent = $derived(
    metrics?.disk_total_bytes ? Math.min(100, (metrics.disk_bytes / metrics.disk_total_bytes) * 100) : 0,
  );

  const STATE_STYLES = {
    Running: 'bg-green-500/15 text-green-500',
    Starting: 'bg-amber-500/15 text-amber-500',
    Stopping: 'bg-amber-500/15 text-amber-500',
    Stopped: 'bg-(--bg-3) text-(--text-muted)',
  };

  function statePill(state) {
    return `rounded-full px-2 py-0.5 text-[10px] font-medium ${STATE_STYLES[state] ?? STATE_STYLES.Stopped}`;
  }

  function softwareLabel(software) {
    if (software === 'pumpkin') return 'PumpkinMC';
    if (software === 'steel') return 'SteelMC';
    return software;
  }

  async function copy(text, okKey) {
    try {
      await navigator.clipboard.writeText(text);
      toast(t(okKey), 'success');
    } catch {
      toast(t('server-share-copy-failed'), 'warning');
    }
  }

  function kindLabel(kind) {
    return t(`server-activity-${kind}`);
  }
</script>

<div class="flex min-h-0 flex-1 flex-col gap-3 overflow-y-auto p-4">
  <!-- status + quick actions -->
  <div class="rounded-lg border border-(--border) bg-(--bg-subtle) p-3">
    <div class="flex flex-wrap items-center gap-2">
      <span class={statePill(server.state)}>{t(`server-state-${server.state.toLowerCase()}`)}</span>
      <span class="text-[13px] font-medium">{softwareLabel(server.software)} {server.version}</span>
      {#if server.loader_version}
        <span class="text-[11px] text-(--text-muted)">{t('server-overview-loader')} {server.loader_version}</span>
      {/if}
      {#if server.orphaned}
        <span class="rounded-full bg-rose-500/15 px-2 py-0.5 text-[10px] font-medium text-rose-500">
          {t('server-orphaned-badge')}
        </span>
      {/if}
      <div class="ml-auto flex flex-wrap items-center gap-1.5">
        {#if server.orphaned}
          <button
            class="rounded border border-rose-500/40 px-2.5 py-1.5 text-[11.5px] text-rose-400 hover:bg-rose-500/10 disabled:opacity-40"
            disabled={busy !== ''}
            onclick={() => onaction?.('kill_orphaned_server')}
          >
            {t('server-kill-orphaned')}
          </button>
        {/if}
        {#if running}
          <button
            class="rounded border border-(--border) px-2.5 py-1.5 text-[11.5px] hover:border-(--accent) disabled:opacity-40"
            disabled={busy !== ''}
            onclick={() => onaction?.('stop_server')}
          >
            {t('server-graceful-stop')}
          </button>
          <button
            class="rounded border border-rose-500/40 px-2.5 py-1.5 text-[11.5px] text-rose-400 hover:bg-rose-500/10 disabled:opacity-40"
            disabled={busy !== ''}
            onclick={() => onaction?.('kill_server')}
          >
            {t('action-kill')}
          </button>
        {:else}
          <button
            class="rounded border border-(--accent) px-2.5 py-1.5 text-[11.5px] font-medium text-(--accent) hover:bg-(--accent-hover) disabled:opacity-40"
            disabled={busy !== ''}
            onclick={() => onaction?.('start_server')}
          >
            {t('server-start')}
          </button>
        {/if}
        <button
          class="rounded border border-(--border) px-2.5 py-1.5 text-[11.5px] hover:border-(--accent) disabled:opacity-40"
          disabled={busy !== ''}
          onclick={() => onaction?.('restart_server')}
        >
          {t('server-restart')}
        </button>
      </div>
    </div>

    <dl class="mt-3 grid gap-x-4 gap-y-1.5 text-[11.5px]" style="grid-template-columns: repeat(auto-fit, minmax(150px, 1fr));">
      <div>
        <dt class="text-[10px] tracking-wide text-(--text-muted) uppercase">{t('server-overview-software')}</dt>
        <dd class="mt-0.5 font-medium">{softwareLabel(server.software)}</dd>
      </div>
      <div>
        <dt class="text-[10px] tracking-wide text-(--text-muted) uppercase">{t('server-overview-version')}</dt>
        <dd class="mt-0.5 font-medium">{server.version}</dd>
      </div>
      <div>
        <dt class="text-[10px] tracking-wide text-(--text-muted) uppercase">{t('server-overview-java')}</dt>
        <dd class="mt-0.5 truncate font-mono text-[11px]" title={server.java_path ?? ''}>
          {server.java_path || t('server-overview-java-auto')}
        </dd>
      </div>
      <div>
        <dt class="text-[10px] tracking-wide text-(--text-muted) uppercase">{t('server-overview-port')}</dt>
        <dd class="mt-0.5 font-medium">{server.port}</dd>
      </div>
      <div>
        <dt class="text-[10px] tracking-wide text-(--text-muted) uppercase">{t('server-metric-uptime')}</dt>
        <dd class="mt-0.5 font-medium">{formatUptime(metrics?.uptime_secs ?? 0)}</dd>
      </div>
    </dl>
  </div>

  <!-- address + tunnel -->
  <div class="grid gap-3" style="grid-template-columns: repeat(auto-fit, minmax(260px, 1fr));">
    <div class="rounded-lg border border-(--border) bg-(--bg-subtle) p-3">
      <div class="text-[11px] font-medium">{t('server-address-label')}</div>
      <div class="mt-2 flex items-center gap-1.5">
        <code class="min-w-0 flex-1 truncate rounded bg-(--bg-3) px-2 py-1 text-[11px]">localhost:{server.port}</code>
        <button
          class="shrink-0 rounded border border-(--border) px-2 py-1 text-[11px] hover:border-(--accent)"
          onclick={() => copy(`localhost:${server.port}`, 'server-address-copied')}
        >
          {t('common-copy')}
        </button>
      </div>
    </div>

    <div class="rounded-lg border border-(--border) bg-(--bg-subtle) p-3">
      <div class="flex items-center justify-between gap-2">
        <span class="text-[11px] font-medium">{t('server-connect')}</span>
        <span class="text-[10px] {connect?.endpoint ? 'text-green-500' : 'text-(--text-muted)'}">
          {connect?.endpoint
            ? t('server-tunnel-active')
            : server.state === 'Running'
              ? t('server-waiting-endpoint')
              : t('server-offline')}
        </span>
      </div>
      {#if connect?.endpoint}
        <div class="mt-2 flex items-center gap-1.5">
          <code class="min-w-0 flex-1 truncate rounded bg-(--bg-3) px-2 py-1 text-[11px]" title={connect.endpoint}>
            {connect.endpoint}
          </code>
          <button
            class="shrink-0 rounded border border-(--border) px-2 py-1 text-[11px] hover:border-(--accent)"
            onclick={() => copy(connect.endpoint, 'server-share-copied')}
          >
            {t('common-copy')}
          </button>
        </div>
      {:else}
        <p class="mt-2 text-[11px] text-(--text-muted)">{t('server-connect-instructions')}</p>
      {/if}
    </div>
  </div>

  <!-- live bars -->
  <div class="grid gap-3" style="grid-template-columns: repeat(auto-fit, minmax(220px, 1fr));">
    <div class="rounded-lg border border-(--border) bg-(--bg-subtle) p-3">
      <div class="flex items-baseline justify-between gap-2">
        <span class="text-[10px] font-medium tracking-wide text-(--text-muted) uppercase">{t('server-metric-cpu')}</span>
        <span class="text-[13px] font-semibold">{cpuPercent.toFixed(1)}%</span>
      </div>
      <div class="mt-2 h-1.5 overflow-hidden rounded-full bg-(--bg-3)">
        <div class="h-full rounded-full bg-(--accent)" style="width: {cpuPercent}%"></div>
      </div>
    </div>

    <div class="rounded-lg border border-(--border) bg-(--bg-subtle) p-3">
      <div class="flex items-baseline justify-between gap-2">
        <span class="text-[10px] font-medium tracking-wide text-(--text-muted) uppercase">{t('server-metric-memory')}</span>
        <span class="text-[13px] font-semibold">
          {memMiB.toFixed(0)}{maxMiB ? ` / ${maxMiB}` : ''} <span class="text-[10px] font-normal text-(--text-muted)">MiB</span>
        </span>
      </div>
      <div class="mt-2 h-1.5 overflow-hidden rounded-full bg-(--bg-3)">
        <div class="h-full rounded-full bg-sky-400" style="width: {ramPercent}%"></div>
      </div>
    </div>

    <div class="rounded-lg border border-(--border) bg-(--bg-subtle) p-3">
      <div class="flex items-baseline justify-between gap-2">
        <span class="text-[10px] font-medium tracking-wide text-(--text-muted) uppercase">{t('server-metric-disk')}</span>
        <span class="text-[13px] font-semibold">{formatBytes(metrics?.disk_bytes ?? 0)}</span>
      </div>
      <div class="mt-2 h-1.5 overflow-hidden rounded-full bg-(--bg-3)">
        <div class="h-full rounded-full bg-emerald-400" style="width: {diskPercent}%"></div>
      </div>
      <p class="mt-1.5 text-[10px] text-(--text-muted)">
        {#if metrics?.disk_total_bytes}
          {t('server-overview-disk-of', { total: formatBytes(metrics.disk_total_bytes) })}
        {:else}
          {t('server-metric-disk-hint')}
        {/if}
      </p>
    </div>
  </div>

  <!-- latest activity -->
  <div class="rounded-lg border border-(--border) bg-(--bg-subtle) p-3">
    <div class="text-[11px] font-medium">{t('server-overview-recent')}</div>
    {#if activity.length === 0}
      <p class="mt-2 text-[11.5px] text-(--text-muted)">{t('server-overview-no-activity')}</p>
    {:else}
      <ul class="mt-2 flex flex-col gap-1">
        {#each activity as entry, i (i)}
          <li class="flex items-baseline gap-2 text-[11.5px]">
            <span class="shrink-0 text-[10.5px] text-(--text-muted)">{formatTimestamp(entry.at)}</span>
            <span class="font-medium">{kindLabel(entry.kind)}</span>
            {#if entry.detail}
              <span class="min-w-0 truncate text-(--text-muted)">{entry.detail}</span>
            {/if}
          </li>
        {/each}
      </ul>
    {/if}
  </div>
</div>
