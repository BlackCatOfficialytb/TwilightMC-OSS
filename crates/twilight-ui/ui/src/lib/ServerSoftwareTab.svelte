<script>
  import { tauriInvoke } from './tauri';
  import { onMount } from 'svelte';
  import { toast } from './alerts.svelte.js';
  import { t } from './i18n.svelte.ts';

  let { server } = $props();
  const SOFTWARE = ['Vanilla', 'Paper', 'Purpur', 'Velocity', 'Fabric', 'Forge', 'NeoForge', 'PumpkinMC', 'SteelMC'];
  const TOKEN = { Vanilla: 'vanilla', Paper: 'paper', Purpur: 'purpur', Velocity: 'velocity', Fabric: 'fabric', Forge: 'forge', NeoForge: 'neoforge', PumpkinMC: 'pumpkin', SteelMC: 'steel' };

  let info = $state(null);
  let versions = $state([]);
  let softwareDraft = $state('Vanilla');
  let versionDraft = $state('');
  let loaderDraft = $state('');
  let busy = $state(false);
  let message = $state('');

  function api(cmd, args) { return tauriInvoke(cmd, args); }

  async function load() {
    try {
      info = await api('get_server_software', { id: server.id });
      softwareDraft = info.software;
      versionDraft = info.version;
      loaderDraft = info.loader_version ?? '';
      await loadVersions();
    } catch (e) { message = String(e); }
  }

  async function loadVersions() {
    try { versions = await api('list_server_software_versions', { software: TOKEN[softwareDraft] ?? softwareDraft.toLowerCase() }); }
    catch { versions = []; }
  }

  const running = $derived(info?.running ?? (server.state === 'Running' || server.state === 'Starting'));

  async function apply() {
    if (running) { message = t('server-software-blocked-running'); return; }
    busy = true; message = '';
    try {
      await api('set_server_software', { id: server.id, software: TOKEN[softwareDraft] ?? softwareDraft.toLowerCase(), version: versionDraft.trim(), loaderVersion: loaderDraft.trim() || null });
      toast(t('server-software-updated'), 'success');
      await load();
    } catch (e) { message = String(e); toast(String(e), 'error'); }
    finally { busy = false; }
  }

  onMount(load);
</script>

<div class="flex min-h-0 flex-1 flex-col gap-3 p-4 text-[12px]">
  {#if running}
    <p role="alert" class="rounded border border-amber-500/40 bg-amber-500/10 p-2 text-amber-500">{t('server-software-blocked-running')}</p>
  {/if}
  <p class="text-(--text-muted)">{t('server-software-desc')}</p>
  <p class="text-[11px] text-(--text-muted)">{t('server-software-current')}: <span class="font-medium">{info?.software ?? '—'}</span> {info?.version ?? ''}</p>

  <label class="block text-[11px] font-medium text-(--text-muted)" for="sw-software">{t('server-software-label')}</label>
  <select id="sw-software" class="h-8 w-full rounded border border-(--border) bg-(--bg-2) px-2 outline-none" bind:value={softwareDraft} onchange={loadVersions} disabled={running}>
    {#each SOFTWARE as s (s)}<option value={s}>{s}</option>{/each}
  </select>

  <label class="block text-[11px] font-medium text-(--text-muted)" for="sw-version">{t('server-software-version')}</label>
  <input id="sw-version" list="sw-versions" class="h-8 w-full rounded border border-(--border) bg-(--bg-2) px-2.5 outline-none" bind:value={versionDraft} disabled={running} />
  <datalist id="sw-versions">{#each versions as v (v)}<option value={v}></option>{/each}</datalist>

  <label class="block text-[11px] font-medium text-(--text-muted)" for="sw-loader">{t('server-software-loader-version')}</label>
  <input id="sw-loader" class="h-8 w-full rounded border border-(--border) bg-(--bg-2) px-2.5 outline-none" bind:value={loaderDraft} disabled={running} placeholder={t('edit-components-loader-latest')} />

  <p class="text-[11px] text-(--text-muted)">{t('server-software-preserve')}</p>
  <button class="rounded bg-(--accent-1) px-3 py-1.5 font-medium text-(--on-accent) hover:bg-(--accent-1-hover) disabled:opacity-40" disabled={busy || running || !versionDraft.trim()} onclick={apply}>{busy ? t('server-software-applying') : t('server-software-apply')}</button>
  {#if message}<p class="text-[11px] text-(--text-muted)">{message}</p>{/if}
</div>
