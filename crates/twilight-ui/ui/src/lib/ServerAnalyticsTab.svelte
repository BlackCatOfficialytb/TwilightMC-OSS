<script>
  import { tauriInvoke } from './tauri';
  // Analytics tab: samples the real metric endpoint every 2s while the server
  // runs and keeps the session history in memory, so CPU / memory / disk /
  // uptime each get a live value, a sparkline and session min-avg-peak.
  import { onMount } from 'svelte';
  import ServerSparkline from './ServerSparkline.svelte';
  import { t } from './i18n.svelte.ts';
  import { formatBytes, formatUptime } from './server-helpers.js';

  let { server } = $props();

  let metrics = $state(null);
  let samples = $state([]);
  let idle = $state(true);

  const MAX_POINTS = 120;

  function api(cmd, args) {
    return tauriInvoke(cmd, args);
  }

  async function poll() {
    try {
      const m = await api('get_server_metrics', { id: server.id });
      metrics = m;
      const live = m.state === 'Running' || m.state === 'Starting';
      idle = !live && samples.length === 0;
      if (!live) return;
      samples = [
        ...samples,
        {
          cpu: Math.max(0, m.cpu_percent),
          mem: m.memory_bytes / (1024 * 1024),
          disk: m.disk_bytes,
          uptime: m.uptime_secs,
        },
      ].slice(-MAX_POINTS);
    } catch {
      // a deleted server ends the polling quietly
    }
  }

  onMount(() => {
    poll();
    const timer = setInterval(poll, 2000);
    return () => clearInterval(timer);
  });

  function series(key) {
    return samples.map((s) => s[key]);
  }

  function stats(key) {
    const values = series(key);
    if (values.length === 0) return { current: 0, avg: 0, peak: 0 };
    const sum = values.reduce((a, b) => a + b, 0);
    return {
      current: values[values.length - 1],
      avg: sum / values.length,
      peak: Math.max(...values),
    };
  }

  const cpu = $derived(stats('cpu'));
  const mem = $derived(stats('mem'));
  const disk = $derived(stats('disk'));
  const uptime = $derived(stats('uptime'));
  const maxMiB = $derived(server.max_memory_mb || 0);
</script>

<div class="flex min-h-0 flex-1 flex-col gap-3 overflow-y-auto p-4">
  <div class="flex items-center justify-between gap-3">
    <p class="text-[11.5px] text-(--text-muted)">{t('server-analytics-desc')}</p>
    <span class="shrink-0 text-[10.5px] text-(--text-muted)">
      {t('server-analytics-samples', { count: samples.length })}
    </span>
  </div>

  <div class="grid gap-3" style="grid-template-columns: repeat(auto-fit, minmax(240px, 1fr));">
    <div class="rounded-lg border border-(--border) bg-(--bg-subtle) p-3">
      <div class="text-[10px] font-medium tracking-wide text-(--text-muted) uppercase">{t('server-analytics-cpu')}</div>
      <div class="mt-1 text-[20px] font-semibold">{cpu.current.toFixed(1)}<span class="text-[11px] text-(--text-muted)"> %</span></div>
      <div class="mt-1"><ServerSparkline values={series('cpu')} height={40} /></div>
      <div class="mt-1 flex justify-between text-[10px] text-(--text-muted)">
        <span>{t('server-analytics-avg')} {cpu.avg.toFixed(1)}%</span>
        <span>{t('server-analytics-peak')} {cpu.peak.toFixed(1)}%</span>
      </div>
    </div>

    <div class="rounded-lg border border-(--border) bg-(--bg-subtle) p-3">
      <div class="text-[10px] font-medium tracking-wide text-(--text-muted) uppercase">{t('server-analytics-memory')}</div>
      <div class="mt-1 text-[20px] font-semibold">
        {mem.current.toFixed(0)}<span class="text-[11px] text-(--text-muted)"> MiB{maxMiB ? ` / ${maxMiB}` : ''}</span>
      </div>
      <div class="mt-1"><ServerSparkline values={series('mem')} height={40} color="#38bdf8" /></div>
      <div class="mt-1 flex justify-between text-[10px] text-(--text-muted)">
        <span>{t('server-analytics-avg')} {mem.avg.toFixed(0)} MiB</span>
        <span>{t('server-analytics-peak')} {mem.peak.toFixed(0)} MiB</span>
      </div>
    </div>

    <div class="rounded-lg border border-(--border) bg-(--bg-subtle) p-3">
      <div class="text-[10px] font-medium tracking-wide text-(--text-muted) uppercase">{t('server-analytics-disk')}</div>
      <div class="mt-1 text-[20px] font-semibold">{formatBytes(disk.current)}</div>
      <div class="mt-1"><ServerSparkline values={series('disk')} height={40} color="#34d399" /></div>
      <div class="mt-1 flex justify-between text-[10px] text-(--text-muted)">
        <span>{t('server-analytics-peak')} {formatBytes(disk.peak)}</span>
        <span>{t('server-metric-disk-hint')}</span>
      </div>
    </div>

    <div class="rounded-lg border border-(--border) bg-(--bg-subtle) p-3">
      <div class="text-[10px] font-medium tracking-wide text-(--text-muted) uppercase">{t('server-analytics-uptime')}</div>
      <div class="mt-1 text-[20px] font-semibold">{formatUptime(uptime.current)}</div>
      <div class="mt-1"><ServerSparkline values={series('uptime')} height={40} color="#a78bfa" /></div>
      <div class="mt-1 flex justify-between text-[10px] text-(--text-muted)">
        <span>{t('server-analytics-session')}</span>
        <span>{t('server-metric-state')}: {metrics?.state ?? server.state}</span>
      </div>
    </div>
  </div>

  {#if idle}
    <div class="rounded-lg border border-(--border) bg-(--bg-subtle) p-6 text-center">
      <p class="text-[12.5px] font-medium">{t('server-analytics-empty-title')}</p>
      <p class="mt-1 text-[11.5px] text-(--text-muted)">{t('server-analytics-empty')}</p>
    </div>
  {/if}
</div>
