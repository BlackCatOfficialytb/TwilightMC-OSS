<script>
  import { tauriInvoke, tauriListen } from './tauri';
  // Servers & P2P dashboard. Full-page control panel with an always-visible
  // header strip + 11-core / +2 Minecraft tab rail. `Console`, `Analytics`,
  // `Files`, `Backups`, `Snapshots`, `Schedules`, `Startup`, `Network`,
  // `Resources`, `Settings`, `Activity`, then `Minecraft` `Software` + `Plugins`.
  import { onMount } from 'svelte';
  import NewServerModal from './NewServerModal.svelte';
  import ServerConsoleTab from './ServerConsoleTab.svelte';
  import ServerAnalyticsTab from './ServerAnalyticsTab.svelte';
  import ServerFilesTab from './ServerFilesTab.svelte';
  import ServerBackupsTab from './ServerBackupsTab.svelte';
  import ServerSnapshotsTab from './ServerSnapshotsTab.svelte';
  import ServerSchedulesTab from './ServerSchedulesTab.svelte';
  import ServerStartupTab from './ServerStartupTab.svelte';
  import ServerNetworkTab from './ServerNetworkTab.svelte';
  import ServerResourcesTab from './ServerResourcesTab.svelte';
  import ServerSettingsTab from './ServerSettingsTab.svelte';
  import ServerActivityTab from './ServerActivityTab.svelte';
  import ServerSoftwareTab from './ServerSoftwareTab.svelte';
  import ServerPluginsTab from './ServerPluginsTab.svelte';
  import { toast, confirmAlert } from './alerts.svelte.js';
  import ProgressBar from './ProgressBar.svelte';
  import { t } from './i18n.svelte.ts';

  let servers = $state([]);
  let error = $state('');
  let loading = $state(true);
  let selectedId = $state(null);
  let managing = $state(false);
  let activeTab = $state('console');
  let showNew = $state(false);
  let downloadProgress = $state(null);
  let busy = $state('');
  let logs = $state({});
  let connectMap = $state({});
  let metrics = $state(null);
  let copied = $state(false);

  const MAX_LOGS = 2000;

  const TABS = [
    { id: 'console', key: 'server-tab-console', icon: 'terminal' },
    { id: 'analytics', key: 'server-tab-analytics', icon: 'chart' },
    { id: 'files', key: 'server-tab-files', icon: 'folder' },
    { id: 'backups', key: 'server-tab-backups', icon: 'archive' },
    { id: 'snapshots', key: 'server-tab-snapshots', icon: 'camera' },
    { id: 'schedules', key: 'server-tab-schedules', icon: 'clock' },
    { id: 'startup', key: 'server-tab-startup', icon: 'play' },
    { id: 'network', key: 'server-tab-network', icon: 'network' },
    { id: 'resources', key: 'server-tab-resources', icon: 'settings' },
    { id: 'settings', key: 'server-tab-settings', icon: 'gear' },
    { id: 'activity', key: 'server-tab-activity', icon: 'list' },
  ];
  const MINECRAFT_TABS = [
    { id: 'software', key: 'server-tab-software', icon: 'cube' },
    { id: 'plugins', key: 'server-tab-plugins', icon: 'puzzle' },
  ];

  function api(cmd, args) { return tauriInvoke(cmd, args); }

  async function refresh() {
    error = '';
    try {
      servers = await api('list_servers');
      if (selectedId && !servers.some((s) => s.id === selectedId)) { selectedId = null; managing = false; }
      for (const s of servers) {
        try { const [connect, endpoint] = await api('get_connect_status', { id: s.id }); connectMap = { ...connectMap, [s.id]: { connect, endpoint } }; } catch {}
      }
    } catch (e) { error = String(e); }
    finally { loading = false; }
  }

  function pushLog(id, line) {
    const next = { ...logs };
    const list = [...(next[id] ?? []), line];
    if (list.length > MAX_LOGS) list.splice(0, list.length - MAX_LOGS);
    next[id] = list; logs = next;
  }

  const selected = $derived(servers.find((s) => s.id === selectedId) ?? null);
  const selectedLogs = $derived(logs[selectedId] ?? []);
  const selectedConnect = $derived(connectMap[selectedId] ?? null);
  const running = $derived(selected?.state === 'Running' || selected?.state === 'Starting');

  async function manage(s) {
    selectedId = s.id; activeTab = 'console'; managing = true;
    try { const [connect, endpoint] = await api('get_connect_status', { id: s.id }); connectMap = { ...connectMap, [s.id]: { connect, endpoint } }; } catch {}
  }

  function closePanel() { managing = false; selectedId = null; }

  async function act(name, id) {
    if (busy) return; busy = name;
    try { await api(name, { id }); await refresh(); }
    catch (e) { toast(String(e), 'error', { title: t('server-action-failed') }); }
    finally { busy = ''; }
  }

  async function deleteServer(id) {
    const ok = await confirmAlert({ title: t('server-delete-title'), message: t('server-delete-message') });
    if (!ok) return; busy = 'delete';
    try { await api('delete_server', { id }); if (selectedId === id) closePanel(); await refresh(); }
    catch (e) { toast(String(e), 'error'); }
    finally { busy = ''; }
  }

  async function renamed(newId) { if (selectedId && newId && newId !== selectedId) selectedId = newId; await refresh(); }

  const STATE_STYLES = {
    Running: 'bg-green-500/15 text-green-500',
    Starting: 'bg-amber-500/15 text-amber-500',
    Stopping: 'bg-amber-500/15 text-amber-500',
    Stopped: 'bg-(--bg-3) text-(--text-muted)',
    Crashed: 'bg-rose-500/15 text-rose-500',
  };
  function pill(state) { return `rounded-full px-2 py-0.5 text-[10px] font-medium ${STATE_STYLES[state] ?? STATE_STYLES.Stopped}`; }
  function stateKey(s) { return `server-state-${String(s).toLowerCase()}`; }
  function softwareLabel(software) { if (software === 'pumpkin') return 'PumpkinMC'; if (software === 'steel') return 'SteelMC'; return software; }

  function shareAddress(s) {
    const c = connectMap[s?.id] ?? {};
    if (c.connect) return c.connect;
    if (c.endpoint) return c.endpoint;
    return `${s?.id ?? 'localhost'}:${s?.port ?? 25565}`;
  }

  async function copyShare(s) {
    const text = shareAddress(s);
    try { await navigator.clipboard.writeText(text); copied = true; setTimeout(() => (copied = false), 1200); }
    catch { toast(t('server-copy-failed'), 'error'); }
  }

  async function pollMetrics() {
    if (!selected) return;
    try { metrics = await api('get_server_metrics', { id: selected.id }); } catch {}
  }

  function fmtMem(b) { const m = (b ?? 0) / 1048576; return `${m.toFixed(0)} MiB`; }

  onMount(() => {
    const unlisteners = [];
    (async () => {
      try {
        unlisteners.push(await tauriListen('server-log', (e) => pushLog(e.payload.id, e.payload.line)));
        unlisteners.push(await tauriListen('server-state', () => refresh()));
        unlisteners.push(await tauriListen('server-connect', () => refresh()));
        unlisteners.push(await tauriListen('download-progress', (e) => {
          const p = e.payload;
          if (typeof p?.task_id === 'string' && (p.task_id.startsWith('server-') || p.task_id.startsWith('horizon-'))) {
            downloadProgress = p;
            if (p.stage === 'done' || p.percent === 100) setTimeout(() => { if (downloadProgress?.task_id === p.task_id) downloadProgress = null; }, 1200);
          }
        }));
      } catch {}
      await refresh();
      const timer = setInterval(() => { pollMetrics(); }, 2000);
      unlisteners.push(() => clearInterval(timer));
    })();
    return () => unlisteners.forEach((off) => off());
  });
</script>

{#if managing && selected}
  <div class="flex h-full min-h-0 flex-1 flex-col overflow-hidden">
    <!-- always-visible managed header strip -->
    <div class="shrink-0 border-b border-(--border) pb-3">
      <div class="flex items-center gap-2.5">
        <button class="rounded border border-(--border) px-2 py-1.5 text-[12px] text-(--text-muted) hover:border-(--accent) hover:text-(--text-main)" onclick={closePanel} title={t('common-back')}>←</button>
        <div class="flex h-8 w-8 shrink-0 items-center justify-center rounded border border-(--border) bg-(--bg-subtle) text-[12px] font-semibold">{(selected.id || '?').slice(0, 2).toUpperCase()}</div>
        <div class="min-w-0">
          <h2 class="truncate text-[15px] font-semibold">{selected.id}</h2>
          <div class="mt-0.5 flex items-center gap-2 text-[11px] text-(--text-muted)">
            <span class={pill(selected.state)}>{t(stateKey(selected.state))}</span>
            {#if selected.orphaned}<span class="rounded-full bg-rose-500/15 px-2 py-0.5 text-[10px] font-medium text-rose-500">{t('server-orphaned-badge')}</span>{/if}
            <span>{softwareLabel(selected.software)} {selected.version}</span>
          </div>
        </div>
        <div class="ml-auto flex items-center gap-1.5">
          {#if selected.orphaned}<button class="rounded border border-rose-500/40 px-2.5 py-1.5 text-[11.5px] text-rose-400 hover:bg-rose-500/10 disabled:opacity-40" disabled={busy !== ''} onclick={() => act('kill_orphaned_server', selected.id)}>{t('server-kill-orphaned')}</button>{/if}
          {#if running}
            <button class="rounded border border-(--border) px-2.5 py-1.5 text-[11.5px] hover:border-(--accent) disabled:opacity-40" disabled={busy !== ''} onclick={() => act('restart_server', selected.id)}>{t('server-restart')}</button>
            <button class="rounded border border-(--border) px-2.5 py-1.5 text-[11.5px] hover:border-(--accent) disabled:opacity-40" disabled={busy !== ''} onclick={() => act('stop_server', selected.id)}>{t('server-stop')}</button>
            <button class="rounded border border-rose-500/40 px-2.5 py-1.5 text-[11.5px] text-rose-400 hover:bg-rose-500/10 disabled:opacity-40" disabled={busy !== ''} onclick={() => act('kill_server', selected.id)}>{t('action-kill')}</button>
          {:else}
            <button class="rounded border border-(--accent) px-2.5 py-1.5 text-[11.5px] font-medium text-(--accent) hover:bg-(--accent-hover) disabled:opacity-40" disabled={busy !== ''} onclick={() => act('start_server', selected.id)}>{t('server-start')}</button>
            <button class="rounded border border-(--border) px-2.5 py-1.5 text-[11.5px] hover:border-(--accent) disabled:opacity-40" disabled={busy !== ''} onclick={() => act('restart_server', selected.id)}>{t('server-restart')}</button>
            <button class="rounded border border-rose-500/40 px-2.5 py-1.5 text-[11.5px] text-rose-400 hover:bg-rose-500/10 disabled:opacity-40" disabled={busy !== ''} onclick={() => act('kill_server', selected.id)}>{t('action-kill')}</button>
          {/if}
        </div>
      </div>

      <!-- server address / Minekube Connect share + compact CPU/RAM/Disk -->
      <div class="mt-2.5 flex flex-wrap items-center gap-3 text-[11px]">
        <div class="flex min-w-0 items-center gap-1.5 rounded border border-(--border) bg-(--bg-subtle) px-2 py-1">
          <span class="text-(--text-muted)">{t('server-address')}</span>
          <span class="max-w-[240px] truncate font-mono">{shareAddress(selected)}</span>
          <button class="rounded border border-(--border) px-1.5 py-0.5 hover:border-(--accent)" onclick={() => copyShare(selected)}>{copied ? t('common-copied') : t('common-copy')}</button>
        </div>
        <div class="flex items-center gap-2 text-(--text-muted)">
          <span>CPU <span class="font-medium text-(--text-main)">{(metrics?.cpu_percent ?? 0).toFixed(0)}%</span></span>
          <span>RAM <span class="font-medium text-(--text-main)">{fmtMem(metrics?.memory_bytes)}</span></span>
          <span>Disk <span class="font-medium text-(--text-main)">{fmtMem(metrics?.disk_bytes)}</span></span>
        </div>
      </div>
    </div>

    <div class="flex min-h-0 flex-1 overflow-hidden pt-3">
      <nav class="flex min-h-0 w-44 shrink-0 flex-col gap-0.5 overflow-y-auto pr-3" aria-label={t('servers-title')}>
        {#each TABS as tab (tab.id)}
          <button class="rounded px-2.5 py-2 text-left text-[12.5px] transition-colors {activeTab === tab.id ? 'border border-(--border) bg-(--brand-tint) font-medium text-(--text-main)' : 'border border-transparent text-(--text-muted) hover:bg-(--bg-subtle) hover:text-(--text-main)'}" onclick={() => (activeTab = tab.id)} aria-current={activeTab === tab.id ? 'page' : undefined}>{t(tab.key)}</button>
        {/each}
        <div class="mt-2 px-2.5 py-1 text-[10px] font-semibold uppercase tracking-wide text-(--text-muted)">{t('server-section-minecraft')}</div>
        {#each MINECRAFT_TABS as tab (tab.id)}
          <button class="rounded px-2.5 py-2 text-left text-[12.5px] transition-colors {activeTab === tab.id ? 'border border-(--border) bg-(--brand-tint) font-medium text-(--text-main)' : 'border border-transparent text-(--text-muted) hover:bg-(--bg-subtle) hover:text-(--text-main)'}" onclick={() => (activeTab = tab.id)} aria-current={activeTab === tab.id ? 'page' : undefined}>{t(tab.key)}</button>
        {/each}
      </nav>

      <div class="flex min-h-0 min-w-0 flex-1 flex-col overflow-y-auto border-l border-(--border)">
        {#if activeTab === 'console'}<ServerConsoleTab server={selected} logs={selectedLogs} connect={selectedConnect} />
        {:else if activeTab === 'analytics'}<ServerAnalyticsTab server={selected} />
        {:else if activeTab === 'files'}<ServerFilesTab server={selected} />
        {:else if activeTab === 'backups'}<ServerBackupsTab server={selected} />
        {:else if activeTab === 'snapshots'}<ServerSnapshotsTab server={selected} />
        {:else if activeTab === 'schedules'}<ServerSchedulesTab server={selected} />
        {:else if activeTab === 'startup'}<ServerStartupTab server={selected} />
        {:else if activeTab === 'network'}<ServerNetworkTab server={selected} connect={selectedConnect} {busy} />
        {:else if activeTab === 'resources'}<ServerResourcesTab server={selected} />
        {:else if activeTab === 'settings'}<ServerSettingsTab server={selected} {busy} onaction={(name) => (name === 'delete_server' ? deleteServer(selected.id) : act(name, selected.id))} onrenamed={renamed} />
        {:else if activeTab === 'activity'}<ServerActivityTab server={selected} />
        {:else if activeTab === 'software'}<ServerSoftwareTab server={selected} />
        {:else if activeTab === 'plugins'}<ServerPluginsTab server={selected} />
        {/if}
      </div>
    </div>
  </div>
{:else}
  <div class="flex h-full min-h-0 flex-1 flex-col overflow-y-auto">
    <div class="flex shrink-0 items-center justify-between">
      <h2 class="text-lg font-semibold">{t('servers-title')}</h2>
      <button class="rounded bg-(--accent) px-3 py-1.5 text-[12px] font-medium text-(--on-accent) hover:bg-(--accent-hover)" onclick={() => (showNew = true)}>+ {t('servers-new')}</button>
    </div>
    {#if downloadProgress}<div class="mt-3 rounded border border-(--border) bg-(--bg-subtle) p-3"><ProgressBar label={downloadProgress.label} percent={downloadProgress.percent} indeterminate={downloadProgress.indeterminate} stage={downloadProgress.stage} detail={`${downloadProgress.completed_files ?? 0}/${downloadProgress.total_files ?? 0}`} /></div>{/if}
    {#if loading}<p class="mt-6 text-[13px] text-(--text-muted)">{t('servers-scanning')}</p>
    {:else if error}<p class="mt-6 text-[13px] text-rose-400">{error}</p>
    {:else if servers.length === 0}<div class="mt-8 rounded-lg border border-(--border) bg-(--bg-subtle) p-6 text-center"><p class="text-[13px] font-medium">{t('servers-empty-title')}</p><p class="mt-1 text-[12px] text-(--text-muted)">{t('servers-empty-body')}</p></div>
    {:else}
      <div class="mt-4 grid gap-3" style="grid-template-columns: repeat(auto-fill, minmax(280px, 1fr));">
        {#each servers as s (s.id)}
          <div class="rounded-lg border border-(--border) bg-(--bg-subtle) p-3 transition-colors hover:border-(--accent)">
            <div class="flex items-center justify-between gap-2"><span class="truncate text-[13px] font-medium">{s.id}</span><span class={pill(s.state)}>{t(stateKey(s.state))}</span></div>
            <div class="mt-1.5 flex items-center gap-2 text-[11px] text-(--text-muted)"><span class="rounded bg-(--bg-3) px-1.5 py-0.5 font-medium text-(--text-main)">{softwareLabel(s.software)} {s.version}</span><span>:{s.port}</span></div>
            {#if s.orphaned}<div class="mt-2 rounded border border-rose-500/40 bg-rose-500/10 px-2 py-1.5"><p class="text-[10.5px] text-rose-500">{t('server-orphaned-badge')}</p></div>{/if}
            <div class="mt-3 grid gap-1.5"><button class="rounded bg-(--accent) px-2 py-1.5 text-[11px] font-medium text-(--on-accent) hover:bg-(--accent-hover)" onclick={() => manage(s)}>{t('servers-manage')}</button></div>
          </div>
        {/each}
      </div>
    {/if}
  </div>
{/if}

{#if showNew}<NewServerModal onclose={() => (showNew = false)} oncreated={refresh} />{/if}
