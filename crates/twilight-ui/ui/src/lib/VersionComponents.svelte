<script>
  // Prism-style Version Components: ordered component stack + action rail.
  // Backend persists mmc-pack.json + patches/*.json + jarmods/* and syncs
  // instance.json. Every id is stringified before IPC.
  import { onMount } from 'svelte';
  import { tauriInvoke } from './tauri';
  import { toast } from './alerts.svelte.js';
  import { t } from './i18n.svelte.ts';

  let { instance } = $props();

  let components = $state([]);
  let selectedUid = $state('');
  let filter = $state('');
  let loading = $state(true);
  let busy = $state(false);
  let message = $state('');

  const selected = $derived(components.find((c) => c.uid === selectedUid) ?? null);
  const filtered = $derived(
    components.filter((c) => !filter || `${c.name} ${c.uid}`.toLowerCase().includes(filter.toLowerCase())),
  );
  const kindLabel = (k) => {
    switch (k) {
      case 'minecraft': return t('vc-kind-minecraft');
      case 'loader': return t('vc-kind-loader');
      case 'intermediary': return t('vc-kind-intermediary');
      case 'lwjgl': return t('vc-kind-lwjgl');
      case 'jarmod': return t('vc-kind-jarmod');
      default: return t('vc-kind-custom');
    }
  };

  async function load() {
    loading = true;
    try {
      components = await tauriInvoke('list_instance_components', { instanceId: instance.id });
      if (!components.find((c) => c.uid === selectedUid)) selectedUid = components[0]?.uid ?? '';
    } catch (e) {
      message = String(e);
    } finally {
      loading = false;
    }
  }

  async function reload() {
    busy = true; message = '';
    try { components = await tauriInvoke('reload_instance_components', { instanceId: instance.id }); }
    catch (e) { message = String(e); }
    finally { busy = false; }
  }

  async function call(cmd, args, ok) {
    busy = true; message = '';
    try {
      const res = await tauriInvoke(cmd, { instanceId: instance.id, ...args });
      if (Array.isArray(res)) components = res;
      if (ok) { message = ok; toast(ok, 'success'); }
    } catch (e) { message = String(e); toast(String(e), 'error'); }
    finally { busy = false; }
  }

  // ---- selection ----
  function select(uid) { selectedUid = uid; }

  // ---- enable / order / remove ----
  const setEnabled = (c, enabled) => call('set_instance_component_enabled', { uid: c.uid, enabled }, t('vc-saved'));
  const moveUp = (c) => call('move_instance_component', { uid: c.uid, direction: 'up' }, t('vc-saved'));
  const moveDown = (c) => call('move_instance_component', { uid: c.uid, direction: 'down' }, t('vc-saved'));
  const remove = (c) => call('remove_instance_component', { uid: c.uid }, t('vc-removed'));
  const customize = (c) => call('customize_instance_component', { uid: c.uid }, t('vc-customized'));
  const revert = (c) => call('revert_instance_component', { uid: c.uid }, t('vc-reverted'));

  // ---- Change Version ----
  let versionPickerOpen = $state(false);
  let versionOptions = $state([]);
  let versionLoading = $state(false);
  let versionDraft = $state('');
  let versionFilter = $state('');
  let showRelease = $state(true);
  let showSnapshot = $state(false);
  let showOldBeta = $state(false);
  let showOldAlpha = $state(false);

  async function openVersionPicker(c) {
    if (!c) return;
    versionPickerOpen = true;
    versionDraft = c.version;
    versionFilter = '';
    await fetchVersions(c);
  }

  async function fetchVersions(c) {
    versionLoading = true;
    try {
      versionOptions = await tauriInvoke('list_component_versions', {
        instanceId: instance.id,
        uid: c.uid,
        includeRelease: showRelease,
        includeSnapshot: showSnapshot,
        includeOldBeta: showOldBeta,
        includeOldAlpha: showOldAlpha,
      });
    } catch (e) { message = String(e); versionOptions = []; }
    finally { versionLoading = false; }
  }

  $effect(() => {
    if (versionPickerOpen && selected) {
      // re-fetch when a filter checkbox toggles
      void [showRelease, showSnapshot, showOldBeta, showOldAlpha];
      void fetchVersions(selected);
    }
  });

  const visibleVersions = $derived(
    versionOptions.filter((v) => !versionFilter || `${v.version} ${v.name}`.toLowerCase().includes(versionFilter.toLowerCase())),
  );

  async function applyVersion(c) {
    const version = versionDraft.trim();
    if (!version) return;
    versionPickerOpen = false;
    await call('set_instance_component_version', { uid: c.uid, version }, t('vc-version-changed', { version }));
  }

  // ---- Install Loader ----
  let loaderPickerOpen = $state(false);
  let loaderChoices = $state([]);
  let loaderToken = $state('fabric');
  let loaderVersion = $state('');
  let mappingVersion = $state('');
  let loaderVersions = $state([]);

  async function openLoaderPicker() {
    loaderPickerOpen = true;
    try { loaderChoices = await tauriInvoke('list_component_loaders'); }
    catch { loaderChoices = []; }
    await refreshLoaderVersions();
  }

  async function refreshLoaderVersions() {
    const choice = loaderChoices.find((l) => l.token === loaderToken);
    if (!choice || !instance.id) { loaderVersions = []; return; }
    try {
      loaderVersions = await tauriInvoke('list_component_versions', { instanceId: instance.id, uid: choice.uid, includeRelease: true, includeSnapshot: false });
    } catch { loaderVersions = []; }
  }

  async function installLoader() {
    loaderPickerOpen = false;
    await call(
      'install_instance_loader',
      { loader: loaderToken, version: loaderVersion.trim() || null, mappingVersion: mappingVersion.trim() || null },
      t('vc-loader-installed'),
    );
  }

  // ---- Edit JSON ----
  let jsonOpen = $state(false);
  let jsonDraft = $state('');
  let jsonUid = $state('');
  let jsonError = $state('');

  async function openJson(c) {
    jsonUid = c.uid;
    jsonError = '';
    try {
      const patch = await tauriInvoke('read_instance_component_patch', { instanceId: instance.id, uid: c.uid });
      jsonDraft = JSON.stringify(patch, null, 2);
    } catch {
      // not customized yet: seed a minimal patch
      jsonDraft = JSON.stringify({ uid: c.uid, name: c.name, version: c.version }, null, 2);
    }
    jsonOpen = true;
  }

  async function saveJson() {
    jsonError = '';
    let parsed;
    try { parsed = JSON.parse(jsonDraft); }
    catch (e) { jsonError = `JSON: ${e}`; return; }
    await call('write_instance_component_patch', { uid: jsonUid, patch: parsed }, t('vc-patch-saved'));
    jsonOpen = false;
  }

  // ---- Add Empty ----
  let emptyOpen = $state(false);
  let emptyName = $state('');
  let emptyUid = $state('');

  async function addEmpty() {
    const name = emptyName.trim();
    if (!name) return;
    emptyOpen = false;
    await call('add_instance_empty_component', { name, uid: emptyUid.trim() || null }, t('vc-added'));
    emptyName = ''; emptyUid = '';
  }

  // ---- Add to Minecraft.jar ----
  async function addJarmod() {
    const dialog = window.__TAURI__?.dialog;
    if (!dialog?.open) { message = t('status-file-picker-unavailable'); return; }
    let path;
    try { path = await dialog.open({ multiple: false, filters: [{ name: 'Jar mod', extensions: ['jar', 'zip'] }] }); }
    catch { return; }
    if (!path) return;
    await call('add_instance_jarmod', { sourcePath: String(path), name: null }, t('vc-jarmod-added'));
  }

  // ---- Download All ----
  async function downloadAll() {
    busy = true; message = '';
    try {
      const count = await tauriInvoke('download_instance_components', { instanceId: instance.id });
      message = t('vc-download-all-done', { count });
      toast(message, 'success');
    } catch (e) { message = String(e); toast(String(e), 'error'); }
    finally { busy = false; }
  }

  onMount(load);
</script>

<div class="flex h-[640px] min-h-0 flex-col">
  <!-- toolbar -->
  <div class="mb-3 flex items-center gap-2">
    <h2 class="text-[16px] font-semibold">{t('edit-components-title')}</h2>
    <p class="text-[12px] text-(--text-muted)">{t('edit-components-desc')}</p>
  </div>

  <div class="mb-2 flex flex-wrap items-center gap-2">
    <input
      type="text"
      class="h-8 w-56 rounded border border-(--border) bg-(--bg-2) px-2.5 text-(--step-body) text-(--fg-1) outline-none focus:border-(--accent-1)"
      placeholder={t('vc-filter-placeholder')}
      bind:value={filter}
      aria-label={t('vc-filter-placeholder')}
    />
    <span class="text-[11px] text-(--text-muted)">{filtered.length} / {components.length}</span>
  </div>

  <div class="flex min-h-0 flex-1 gap-4">
    <!-- component table -->
    <div class="flex min-h-0 min-w-0 flex-1 flex-col">
      <div class="min-h-0 flex-1 overflow-y-auto rounded border border-(--border)">
        {#if loading}
          <div class="p-4 text-[12px] text-(--text-muted)">{t('vc-loading')}</div>
        {:else}
          <table class="w-full text-left text-[12px]">
            <thead class="sticky top-0 bg-(--bg-2) text-[10px] uppercase tracking-wide text-(--text-muted)">
              <tr>
                <th class="w-[34px] px-2 py-1.5"></th>
                <th class="px-2 py-1.5">{t('vc-col-name')}</th>
                <th class="px-2 py-1.5">{t('vc-col-version')}</th>
                <th class="px-2 py-1.5">{t('vc-col-type')}</th>
              </tr>
            </thead>
            <tbody>
              {#each filtered as c (c.uid)}
                <tr
                  class="cursor-pointer border-t border-(--border)/50 {selectedUid === c.uid ? 'bg-(--brand-tint)' : 'hover:bg-(--bg-subtle)'} {c.enabled ? '' : 'opacity-45'}"
                  onclick={() => select(c.uid)}
                >
                  <td class="px-2 py-1.5">
                    <input
                      type="checkbox"
                      class="h-3.5 w-3.5 accent-(--accent-1)"
                      checked={c.enabled}
                      disabled={!c.removable}
                      aria-label={t('vc-toggle-enabled')}
                      onclick={(e) => e.stopPropagation()}
                      onchange={(e) => setEnabled(c, e.target.checked)}
                    />
                  </td>
                  <td class="px-2 py-1.5">
                    <div class="font-medium {c.enabled ? '' : 'line-through'}">{c.name}</div>
                    <div class="font-mono text-[10px] text-(--text-muted)">{c.uid}</div>
                  </td>
                  <td class="px-2 py-1.5">
                    {c.version || '—'}
                    {#if c.customized}<span class="ml-1 rounded bg-amber-500/20 px-1 text-[9px] uppercase text-amber-500">{t('vc-badge-custom')}</span>{/if}
                    {#if !c.enabled}<span class="ml-1 text-[9px] uppercase text-(--text-muted)">{t('vc-badge-disabled')}</span>{/if}
                  </td>
                  <td class="px-2 py-1.5 text-[11px] text-(--text-muted)">{kindLabel(c.kind)}</td>
                </tr>
              {/each}
            </tbody>
          </table>
        {/if}
      </div>

      <!-- component details strip -->
      {#if selected}
        <div class="mt-2 rounded border border-(--border) bg-(--bg-subtle) p-2.5 text-[11px]">
          <div class="flex flex-wrap gap-x-4 gap-y-1">
            <span><span class="text-(--text-muted)">UID:</span> <span class="font-mono">{selected.uid}</span></span>
            <span><span class="text-(--text-muted)">{t('vc-detail-kind')}:</span> {kindLabel(selected.kind)}</span>
            {#if selected.customized}<span class="text-amber-500">{t('vc-detail-local-patch')}: <span class="font-mono">{selected.patch_path}</span></span>{/if}
            <span><span class="text-(--text-muted)">{t('vc-col-version')}:</span> {selected.release_type}{selected.release_time ? ` · ${selected.release_time}` : ''}</span>
            <span><span class="text-(--text-muted)">{t('vc-detail-provenance')}:</span> {selected.provenance === 'local-patch' ? t('vc-detail-local-patch') : t('vc-provenance-upstream')}</span>
          </div>
          {#if selected.requires.length}
            <div class="mt-1"><span class="text-(--text-muted)">{t('vc-detail-requires')}:</span> {selected.requires.join(', ')}</div>
          {:else if selected.cached_requires.length}
            <div class="mt-1"><span class="text-(--text-muted)">{t('vc-detail-requires')}:</span> {selected.cached_requires.join(', ')}</div>
          {/if}
          {#if selected.conflicts.length}
            <div class="mt-1"><span class="text-(--text-muted)">{t('vc-detail-conflicts')}:</span> {selected.conflicts.join(', ')}</div>
          {/if}
        </div>
      {/if}
    </div>

    <!-- right action rail -->
    <aside class="flex w-48 shrink-0 flex-col gap-1.5 overflow-y-auto">
      <button class="vc-btn-primary" disabled={busy} onclick={openLoaderPicker}>{t('vc-install-loader')}</button>
      <button class="vc-btn" disabled={busy || !selected} onclick={() => openVersionPicker(selected)}>{t('vc-change-version')}</button>
      <button class="vc-btn" disabled={busy || !selected || selected.uid === filtered[0]?.uid && false} onclick={() => moveUp(selected)}>{t('vc-move-up')}</button>
      <button class="vc-btn" disabled={busy || !selected} onclick={() => moveDown(selected)}>{t('vc-move-down')}</button>
      <button class="vc-btn" disabled={busy || !selected || !selected.removable} onclick={() => remove(selected)}>{t('vc-remove')}</button>
      <hr class="my-1 border-(--border)/50" />
      <button class="vc-btn" disabled={busy || !selected} onclick={() => customize(selected)}>{t('vc-customize')}</button>
      <button class="vc-btn" disabled={busy || !selected || !selected.customized} onclick={() => revert(selected)}>{t('vc-revert')}</button>
      <button class="vc-btn" disabled={busy || !selected || !selected.customized} onclick={() => openJson(selected)}>{t('vc-edit-json')}</button>
      <hr class="my-1 border-(--border)/50" />
      <button class="vc-btn" disabled={busy} onclick={() => (emptyOpen = true)}>{t('vc-add-empty')}</button>
      <button class="vc-btn" disabled={busy} onclick={addJarmod}>{t('vc-add-jarmod')}</button>
      <button class="vc-btn" disabled={busy} onclick={downloadAll}>{t('vc-download-all')}</button>
      <button class="vc-btn" disabled={busy} onclick={reload}>{t('vc-reload')}</button>
    </aside>
  </div>

  {#if message}
    <p class="mt-2 text-[11px] text-(--text-muted)" role="status">{message}</p>
  {/if}
</div>

<!-- Change Version picker -->
{#if versionPickerOpen && selected}
  <div class="fixed inset-0 z-[70] flex items-center justify-center" style="background: var(--scrim)" role="presentation" onclick={(e) => { if (e.target === e.currentTarget) versionPickerOpen = false; }}>
    <div class="flex h-[520px] w-[560px] max-w-[95vw] flex-col rounded-lg border border-(--border) bg-(--bg-2) p-4 shadow-2xl">
      <h3 class="text-[15px] font-semibold">{t('vc-change-version-title', { name: selected.name })}</h3>
      <p class="mb-2 text-[11px] text-(--text-muted)">UID: <span class="font-mono">{selected.uid}</span></p>
      <input type="text" class="mb-2 h-8 rounded border border-(--border) bg-(--bg-2) px-2.5 text-[12px] outline-none" placeholder={t('vc-version-search')} bind:value={versionFilter} />
      <div class="mb-2 flex flex-wrap gap-3 text-[11px] text-(--text-muted)">
        <label class="flex items-center gap-1"><input type="checkbox" bind:checked={showRelease} /> {t('vc-type-release')}</label>
        <label class="flex items-center gap-1"><input type="checkbox" bind:checked={showSnapshot} /> {t('vc-type-snapshot')}</label>
        <label class="flex items-center gap-1"><input type="checkbox" bind:checked={showOldBeta} /> {t('vc-type-old-beta')}</label>
        <label class="flex items-center gap-1"><input type="checkbox" bind:checked={showOldAlpha} /> {t('vc-type-old-alpha')}</label>
      </div>
      <div class="min-h-0 flex-1 overflow-y-auto rounded border border-(--border)">
        {#if versionLoading}
          <div class="p-3 text-[12px] text-(--text-muted)">{t('vc-loading')}</div>
        {:else if !visibleVersions.length}
          <div class="p-3 text-[12px] text-(--text-muted)">{t('vc-no-versions')}</div>
        {:else}
          {#each visibleVersions as v (v.version + v.provenance)}
            <button class="flex w-full items-center justify-between border-b border-(--border)/50 px-3 py-1.5 text-left text-[12px] hover:bg-(--bg-subtle) {versionDraft === v.version ? 'bg-(--brand-tint)' : ''}" onclick={() => (versionDraft = v.version)}>
              <span class="font-mono">{v.version}</span>
              <span class="flex items-center gap-2 text-[10px] text-(--text-muted)">
                {#if v.recommended}<span class="rounded bg-(--accent-1)/20 px-1 text-(--accent-1)">{t('vc-recommended')}</span>{/if}
                <span class="uppercase">{v.release_type}</span>
                <span class="text-[9px] uppercase opacity-60">{v.provenance === 'local-patch' ? t('vc-badge-custom') : ''}</span>
              </span>
            </button>
          {/each}
        {/if}
      </div>
      <div class="mt-3 flex items-center gap-2">
        <input type="text" class="h-8 flex-1 rounded border border-(--border) bg-(--bg-2) px-2.5 text-[12px] outline-none" placeholder={t('vc-version-manual')} bind:value={versionDraft} />
        <button class="rounded border border-(--border) px-3 py-1.5 text-[12px] hover:bg-(--bg-subtle)" onclick={() => (versionPickerOpen = false)}>{t('common-cancel')}</button>
        <button class="rounded bg-(--accent-1) px-3 py-1.5 text-[12px] font-medium text-(--on-accent) disabled:opacity-40" disabled={!versionDraft.trim()} onclick={() => applyVersion(selected)}>{t('vc-apply')}</button>
      </div>
    </div>
  </div>
{/if}

<!-- Install Loader picker -->
{#if loaderPickerOpen}
  <div class="fixed inset-0 z-[70] flex items-center justify-center" style="background: var(--scrim)" role="presentation" onclick={(e) => { if (e.target === e.currentTarget) loaderPickerOpen = false; }}>
    <div class="w-[460px] max-w-[95vw] rounded-lg border border-(--border) bg-(--bg-2) p-4 shadow-2xl">
      <h3 class="mb-3 text-[15px] font-semibold">{t('vc-install-loader')}</h3>
      <label class="block text-[11px] font-medium text-(--text-muted)" for="vc-loader">{t('edit-select-loader')}</label>
      <select id="vc-loader" class="mt-1 h-8 w-full rounded border border-(--border) bg-(--bg-2) px-2 text-[12px] outline-none" bind:value={loaderToken} onchange={refreshLoaderVersions}>
        {#each loaderChoices as l (l.token)}
          <option value={l.token}>{l.name}</option>
        {/each}
      </select>
      <label class="mt-3 block text-[11px] font-medium text-(--text-muted)" for="vc-loader-version">{t('edit-loader-version')}</label>
      <input id="vc-loader-version" list="vc-loader-versions" class="mt-1 h-8 w-full rounded border border-(--border) bg-(--bg-2) px-2.5 text-[12px] outline-none" bind:value={loaderVersion} placeholder={t('edit-components-loader-latest')} />
      <datalist id="vc-loader-versions">
        {#each loaderVersions as v (v.version)}<option value={v.version}></option>{/each}
      </datalist>
      <label class="mt-3 block text-[11px] font-medium text-(--text-muted)" for="vc-mapping-version">{t('vc-mapping-version')}</label>
      <input id="vc-mapping-version" class="mt-1 h-8 w-full rounded border border-(--border) bg-(--bg-2) px-2.5 text-[12px] outline-none" bind:value={mappingVersion} placeholder={t('vc-mapping-version-hint')} />
      <p class="mt-2 text-[10px] text-(--text-muted)">{t('vc-loader-note')}</p>
      <div class="mt-4 flex justify-end gap-2">
        <button class="rounded border border-(--border) px-3 py-1.5 text-[12px] hover:bg-(--bg-subtle)" onclick={() => (loaderPickerOpen = false)}>{t('common-cancel')}</button>
        <button class="rounded bg-(--accent-1) px-3 py-1.5 text-[12px] font-medium text-(--on-accent)" onclick={installLoader}>{t('vc-install-loader')}</button>
      </div>
    </div>
  </div>
{/if}

<!-- Edit JSON -->
{#if jsonOpen}
  <div class="fixed inset-0 z-[70] flex items-center justify-center" style="background: var(--scrim)" role="presentation" onclick={(e) => { if (e.target === e.currentTarget) jsonOpen = false; }}>
    <div class="flex h-[520px] w-[640px] max-w-[95vw] flex-col rounded-lg border border-(--border) bg-(--bg-2) p-4 shadow-2xl">
      <h3 class="mb-1 text-[15px] font-semibold">{t('vc-edit-json')}: <span class="font-mono text-[12px]">{jsonUid}</span></h3>
      <p class="mb-2 text-[11px] text-(--text-muted)">{t('vc-edit-json-hint')}</p>
      <textarea class="min-h-0 flex-1 rounded border border-(--border) bg-(--bg-1) p-2 font-mono text-[12px] outline-none" bind:value={jsonDraft} spellcheck="false"></textarea>
      {#if jsonError}<p class="mt-1 text-[11px] text-rose-400">{jsonError}</p>{/if}
      <div class="mt-3 flex justify-end gap-2">
        <button class="rounded border border-(--border) px-3 py-1.5 text-[12px] hover:bg-(--bg-subtle)" onclick={() => (jsonOpen = false)}>{t('common-cancel')}</button>
        <button class="rounded bg-(--accent-1) px-3 py-1.5 text-[12px] font-medium text-(--on-accent)" onclick={saveJson}>{t('common-save')}</button>
      </div>
    </div>
  </div>
{/if}

<!-- Add Empty -->
{#if emptyOpen}
  <div class="fixed inset-0 z-[70] flex items-center justify-center" style="background: var(--scrim)" role="presentation" onclick={(e) => { if (e.target === e.currentTarget) emptyOpen = false; }}>
    <div class="w-[420px] max-w-[95vw] rounded-lg border border-(--border) bg-(--bg-2) p-4 shadow-2xl">
      <h3 class="mb-3 text-[15px] font-semibold">{t('vc-add-empty')}</h3>
      <label class="block text-[11px] font-medium text-(--text-muted)" for="vc-empty-name">{t('vc-empty-name')}</label>
      <input id="vc-empty-name" class="mt-1 h-8 w-full rounded border border-(--border) bg-(--bg-2) px-2.5 text-[12px] outline-none" bind:value={emptyName} placeholder="My Component" />
      <label class="mt-3 block text-[11px] font-medium text-(--text-muted)" for="vc-empty-uid">UID</label>
      <input id="vc-empty-uid" class="mt-1 h-8 w-full rounded border border-(--border) bg-(--bg-2) px-2.5 text-[12px] outline-none" bind:value={emptyUid} placeholder="custom.mycomponent" />
      <div class="mt-4 flex justify-end gap-2">
        <button class="rounded border border-(--border) px-3 py-1.5 text-[12px] hover:bg-(--bg-subtle)" onclick={() => (emptyOpen = false)}>{t('common-cancel')}</button>
        <button class="rounded bg-(--accent-1) px-3 py-1.5 text-[12px] font-medium text-(--on-accent) disabled:opacity-40" disabled={!emptyName.trim()} onclick={addEmpty}>{t('vc-add')}</button>
      </div>
    </div>
  </div>
{/if}

<style>
  .vc-btn {
    border: 1px solid var(--border);
    border-radius: 0.375rem;
    padding: 0.3rem 0.5rem;
    font-size: 11px;
    text-align: center;
    width: 100%;
  }
  .vc-btn:hover { background: var(--bg-subtle); }
  .vc-btn:disabled { opacity: 0.4; }
  .vc-btn-primary {
    border: 1px solid transparent;
    border-radius: 0.375rem;
    padding: 0.3rem 0.5rem;
    font-size: 11px;
    text-align: center;
    width: 100%;
    background: var(--accent-1);
    color: var(--on-accent);
    font-weight: 500;
  }
  .vc-btn-primary:hover { background: var(--accent-1-hover); }
  .vc-btn-primary:disabled { opacity: 0.4; }
</style>
