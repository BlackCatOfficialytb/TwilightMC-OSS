<script>
  import { tauriInvoke } from './tauri';
  import { onMount } from 'svelte';
  import { toast, confirmAlert } from './alerts.svelte.js';
  import { t } from './i18n.svelte.ts';
  import { formatBytes } from './server-helpers.js';
  import SecurityBadge from './SecurityBadge.svelte';

  let { server } = $props();
  let plugins = $state([]);
  let results = $state([]);
  let query = $state('');
  let loading = $state(true);
  let searching = $state(false);
  let busy = $state('');
  let security = $state({});
  let scanBusy = $state(false);
  let modgradeBusy = $state(false);

  // Verdicts are keyed by `(filename, sha1)` so a replaced plugin cannot
  // inherit the old file's badge; an empty/unreadable sha1 matches nothing.
  function pluginSecKey(fileName, sha1) {
    const name = String(fileName ?? '');
    const hash = String(sha1 ?? '').trim().toLowerCase();
    if (!name || !hash) return null;
    return `${encodeURIComponent(name)}:${hash}`;
  }

  function pluginSecurity(p) {
    const key = pluginSecKey(p?.file_name, p?.sha1);
    return key ? security[key] : undefined;
  }

  // Merge without downgrading: a checked verdict (e.g. Modgrade Lookup
  // "Safe") must survive a later offline scan that reports not_checked,
  // and vice versa. Backend statuses arrive as { status: 'passed' } etc.
  function isNotCheckedReport(report) {
    const s = report?.status;
    const raw = s && typeof s === 'object' ? (s.status ?? '') : (s ?? '');
    const kind = String(raw).toLowerCase().replace(/[\s-]+/g, '_');
    return kind === '' || kind === 'not_checked' || kind === 'notchecked';
  }

  function mergeSecurityReports(reports) {
    const next = { ...security };
    const dropStale = (fileName, keepKey = null) => {
      for (const [key, value] of Object.entries(next)) {
        if (key !== keepKey && String(value?.filename ?? '') === fileName) {
          delete next[key];
        }
      }
    };
    for (const r of reports ?? []) {
      const fileName = String(r?.filename ?? '');
      const key = pluginSecKey(fileName, r?.sha1);
      if (key && isNotCheckedReport(r) && next[key] && !isNotCheckedReport(next[key])) {
        dropStale(fileName, key);
        continue;
      }
      dropStale(fileName);
      if (!key) continue;
      next[key] = r;
    }
    security = next;
  }

  async function scanSafety() {
    scanBusy = true;
    try {
      const info = await api('get_server_software', { id: server.id });
      const subdir = /fabric|forge|neoforge/i.test(info.software) ? 'mods' : 'plugins';
      const reports = await api('security_check_folder', { path: `${info.directory}/${subdir}`, runLiveChecks: false, source: null });
      mergeSecurityReports(reports);
      toast(t('security-scanned'), 'info');
    } catch (e) { toast(t('security-scan-failed') + ': ' + String(e), 'error'); }
    finally { scanBusy = false; }
  }

  async function lookupModgrade() {
    if (modgradeBusy) return;
    modgradeBusy = true;
    try {
      const info = await api('get_server_software', { id: server.id });
      const subdir = /fabric|forge|neoforge/i.test(info.software) ? 'mods' : 'plugins';
      const reports = await api('modgrade_project_lookup_folder', { path: `${info.directory}/${subdir}`, source: null });
      mergeSecurityReports(reports);
      toast(t('security-modgrade-lookup-done', { count: (reports ?? []).length }), 'info');
    } catch (e) { toast(t('security-modgrade-lookup-failed') + ': ' + String(e), 'error'); }
    finally { modgradeBusy = false; }
  }

  function api(cmd, args) { return tauriInvoke(cmd, args); }

  async function load() {
    loading = true;
    try { plugins = await api('list_server_plugins', { id: server.id }); }
    catch (e) { toast(String(e), 'error'); }
    finally { loading = false; }
  }

  async function toggle(p) {
    busy = p.file_name;
    try { await api('set_server_plugin_enabled', { id: server.id, fileName: p.file_name, enabled: !p.enabled }); await load(); }
    catch (e) { toast(String(e), 'error'); }
    finally { busy = ''; }
  }

  async function remove(p) {
    const ok = await confirmAlert({ title: t('common-delete'), message: t('server-plugins-delete-confirm', { name: p.file_name }) });
    if (!ok) return;
    busy = p.file_name;
    try { await api('delete_server_plugin', { id: server.id, fileName: p.file_name }); await load(); }
    catch (e) { toast(String(e), 'error'); }
    finally { busy = ''; }
  }

  async function addLocal() {
    const dialog = window.__TAURI__?.dialog;
    if (!dialog?.open) { toast(t('status-file-picker-unavailable'), 'warning'); return; }
    let path;
    try { path = await dialog.open({ multiple: false, filters: [{ name: 'Plugin', extensions: ['jar'] }] }); } catch { return; }
    if (!path) return;
    busy = 'add';
    try { await api('add_server_plugin', { id: server.id, sourcePath: String(path) }); toast(t('server-plugins-added'), 'success'); await load(); }
    catch (e) { toast(String(e), 'error'); }
    finally { busy = ''; }
  }

  async function search() {
    searching = true;
    try { results = await api('search_server_plugins_modrinth', { id: server.id, query: query.trim() }); }
    catch (e) { toast(String(e), 'error'); results = []; }
    finally { searching = false; }
  }

  async function install(projectId) {
    busy = String(projectId);
    try { await api('install_server_plugin_modrinth', { id: server.id, projectId: String(projectId) }); toast(t('server-plugins-installed'), 'success'); await load(); }
    catch (e) { toast(String(e), 'error'); }
    finally { busy = ''; }
  }

  onMount(load);
</script>

<div class="flex min-h-0 flex-1 flex-col p-4 text-[12px]">
  <div class="flex items-center justify-between gap-2">
    <p class="text-(--text-muted)">{t('server-plugins-desc')}</p>
    <button class="rounded bg-(--accent) px-3 py-1.5 font-medium text-(--on-accent) hover:bg-(--accent-hover) disabled:opacity-40" disabled={busy !== ''} onclick={addLocal}>{t('server-plugins-add-local')}</button>
    <button class="rounded border border-(--border) px-3 py-1.5 font-medium hover:bg-(--bg-2) disabled:opacity-40" disabled={scanBusy || modgradeBusy} onclick={scanSafety}>{scanBusy ? t('security-scanning') : t('security-scan-plugins-safety')}</button>
    <button class="rounded border border-(--border) px-3 py-1.5 font-medium hover:bg-(--bg-2) disabled:opacity-40" disabled={modgradeBusy || scanBusy} title={t('security-modgrade-lookup-title')} onclick={lookupModgrade}>{modgradeBusy ? t('security-modgrade-looking-up') : t('security-modgrade-lookup')}</button>
  </div>

  <!-- installed -->
  <div class="mt-2.5 min-h-0 flex-1 overflow-y-auto rounded-lg border border-(--border)">
    {#if loading}<p class="p-3 text-(--text-muted)">{t('common-loading')}</p>
    {:else if plugins.length === 0}<p class="p-3 text-(--text-muted)">{t('server-plugins-empty')}</p>
    {:else}
      {#each plugins as p (p.file_name)}
        {@const sec = pluginSecurity(p)}
        <div class="flex items-center gap-2 border-b border-(--border)/50 px-2.5 py-1.5 {p.enabled ? '' : 'opacity-50'}">
          <div class="min-w-0 flex-1"><div class="truncate font-medium">{p.name}</div><div class="text-[10px] text-(--text-muted)">{p.file_name} · {formatBytes(p.size)}</div></div>
          <SecurityBadge status={sec?.status ?? 'not_checked'} reason={sec?.reason ?? ''} modgradeUrl={sec?.modgrade_url ?? 'https://modgrade.com'} modrinthVerified={sec?.modrinth_verified ?? false} compact={true} />
          <button class="rounded border border-(--border) px-2 py-1 text-[11px] hover:border-(--accent) disabled:opacity-40" disabled={busy !== ''} onclick={() => toggle(p)}>{p.enabled ? t('server-plugins-disable') : t('server-plugins-enable')}</button>
          <button class="rounded border border-rose-500/40 px-2 py-1 text-[11px] text-rose-400 hover:bg-rose-500/10 disabled:opacity-40" disabled={busy !== ''} onclick={() => remove(p)}>{t('common-delete')}</button>
        </div>
      {/each}
    {/if}
  </div>

  <!-- Modrinth search -->
  <div class="mt-2.5">
    <div class="flex items-center gap-2">
      <input class="h-8 flex-1 rounded border border-(--border) bg-(--bg-2) px-2.5 outline-none" placeholder={t('server-plugins-search-placeholder')} bind:value={query} onkeydown={(e) => { if (e.key === 'Enter') search(); }} />
      <button class="rounded border border-(--border) px-3 py-1.5 hover:border-(--accent) disabled:opacity-40" disabled={searching} onclick={search}>{t('wizard-search')}</button>
    </div>
    <div class="mt-1.5 max-h-44 overflow-y-auto rounded-lg border border-(--border)">
      {#if searching}<p class="p-2 text-(--text-muted)">{t('common-loading')}</p>
      {:else if results.length === 0}<p class="p-2 text-(--text-muted)">{t('server-plugins-no-results')}</p>
      {:else}
        {#each results as r (r.project_id)}
          <div class="flex items-center gap-2 border-b border-(--border)/50 px-2.5 py-1.5">
            <div class="min-w-0 flex-1"><div class="truncate font-medium">{r.title}</div><div class="truncate text-[10px] text-(--text-muted)">{r.description}</div></div>
            <button class="rounded bg-(--accent) px-2 py-1 text-[11px] font-medium text-(--on-accent) hover:bg-(--accent-hover) disabled:opacity-40" disabled={busy !== ''} onclick={() => install(r.project_id)}>{t('server-plugins-install')}</button>
          </div>
        {/each}
      {/if}
    </div>
  </div>
</div>
