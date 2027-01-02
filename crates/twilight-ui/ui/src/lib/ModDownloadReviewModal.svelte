<script>
  // Freesm-style download review: the staging queue resolves into every
  // queued mod plus its recursive required dependencies (preview command),
  // rendered as a collapsible Resources tree. Only checked rows download on
  // confirm; already-installed rows start unchecked and confirmed malware is
  // permanently blocked. Per-mod details show Filename, Provider and
  // Release Type alongside the Modgrade security badge/link.
  import { onMount } from 'svelte';
  import { pushOverlay, popOverlay } from './overlays.js';
  import { toast } from './alerts.svelte.js';
  import ProgressBar from './ProgressBar.svelte';
  import { t } from './i18n.svelte.ts';
  import SecurityBadge from './SecurityBadge.svelte';

  let { instance, items = [], onclose, ondownloaded } = $props();

  const KNOWN_LOADERS = ['fabric', 'quilt', 'forge', 'neoforge', 'liteloader'];
  const loaderTag = $derived.by(() => {
    const tag = instance.loader_type.toLowerCase();
    return KNOWN_LOADERS.includes(tag) ? tag : '';
  });

  let rows = $state(null);
  let loading = $state(true);
  let error = $state('');
  let checked = $state({});
  let expandedRows = $state({});
  let resourcesOpen = $state(true);
  let rootBox = $state(null);
  let downloading = $state(false);
  let downloadError = $state('');
  let progress = $state(null);
  let modgradeBusy = $state(false);

  function isConfirmedMalware(r) {
    const k = String(r?.security?.status ?? r?.security ?? '')
      .toLowerCase()
      .replace(/[\s_]+/g, '');
    return k.includes('confirmedmalware') || k.includes('malware');
  }

  function securityStatus(r) {
    if (r?.security && typeof r.security === 'object') return r.security.status ?? 'not_checked';
    if (typeof r?.security === 'string') return r.security;
    return 'not_checked';
  }

  function securityReason(r) {
    if (r?.security && typeof r.security === 'object') return r.security.reason ?? '';
    return '';
  }

  let rootCandidates = $derived.by(() =>
    Array.isArray(rows) ? rows.filter((r) => !isConfirmedMalware(r) && !r.installed) : [],
  );
  let rootState = $derived.by(() => {
    const candidates = rootCandidates;
    const selected = candidates.filter((r) => checked[r.project_id]).length;
    return {
      all: candidates.length > 0 && selected === candidates.length,
      some: selected > 0 && selected < candidates.length,
    };
  });
  let dependencyRows = $derived.by(() =>
    Array.isArray(rows)
      ? rows.filter((r) => (r.required_by?.length ?? 0) > 0 && !isConfirmedMalware(r))
      : [],
  );

  $effect(() => {
    if (rootBox) rootBox.indeterminate = rootState.some;
  });

  async function lookupModgradeQueue() {
    if (!rows?.length || modgradeBusy) return;
    modgradeBusy = true;
    try {
      const lookupItems = rows.map((r) => ({
        key: `${r.platform}:${r.project_id}`,
        modrinth_id: r.platform === 'modrinth' ? String(r.project_id) : null,
        curseforge_id: r.platform === 'curseforge' ? String(r.project_id) : null,
        sha1: r.sha1 ?? null,
        source: r.platform,
      }));
      const res = await invoke('modgrade_project_lookup_items', { items: lookupItems });
      const byKey = new Map((res ?? []).map((item) => [item.key, item]));
      const nextChecked = { ...checked };
      rows = rows.map((r) => {
        const hit = byKey.get(`${r.platform}:${r.project_id}`);
        if (!hit) return r;
        const updated = {
          ...r,
          security: hit.status,
          modgrade_url: hit.modgrade_url || r.modgrade_url,
          modrinth_verified: hit.modrinth_verified,
        };
        if (isConfirmedMalware(updated)) {
          nextChecked[r.project_id] = false;
        }
        return updated;
      });
      checked = nextChecked;
      toast(t('security-modgrade-lookup-done', { count: (res ?? []).length }), 'info');
    } catch (e) {
      toast(t('security-modgrade-lookup-failed') + ': ' + String(e), 'error');
    } finally {
      modgradeBusy = false;
    }
  }

  function fmtSize(bytes) {
    if (bytes >= 1024 * 1024) return `${(bytes / 1024 / 1024).toFixed(1)} MB`;
    if (bytes >= 1024) return `${(bytes / 1024).toFixed(1)} KB`;
    return `${bytes} B`;
  }

  function providerLabel(row) {
    const platform = String(row?.platform || 'modrinth').trim().toLowerCase();
    if (platform === 'modrinth') return 'Modrinth';
    if (platform === 'curseforge') return 'CurseForge';
    return platform.charAt(0).toUpperCase() + platform.slice(1);
  }

  function releaseKey(row) {
    return String(row?.release_type ?? 'release')
      .trim()
      .toLowerCase();
  }

  function releaseLabel(row) {
    const key = releaseKey(row) || 'release';
    if (key === 'release') return t('review-release-release');
    if (key === 'beta') return t('review-release-beta');
    if (key === 'alpha') return t('review-release-alpha');
    return key.charAt(0).toUpperCase() + key.slice(1);
  }

  function checkedCount() {
    return rows?.filter((r) => checked[r.project_id] && !isConfirmedMalware(r)).length ?? 0;
  }

  function toggle(row) {
    if (isConfirmedMalware(row)) return;
    checked = { ...checked, [row.project_id]: !checked[row.project_id] };
  }

  function setRowChecked(row, value) {
    if (isConfirmedMalware(row)) return;
    checked = { ...checked, [row.project_id]: Boolean(value) };
  }

  function toggleAllResources(next) {
    const updated = { ...checked };
    for (const row of rootCandidates) {
      updated[row.project_id] = Boolean(next);
    }
    checked = updated;
  }

  function toggleExpanded(row) {
    expandedRows = {
      ...expandedRows,
      [row.project_id]: !expandedRows[row.project_id],
    };
  }

  function toggleDependencies() {
    if (!dependencyRows.length) return;
    const target = !dependencyRows.every((row) => checked[row.project_id]);
    const updated = { ...checked };
    for (const row of dependencyRows) {
      updated[row.project_id] = target;
    }
    checked = updated;
  }

  function invoke(cmd, args) {
    const core = window.__TAURI__?.core;
    if (!core) return Promise.reject(new Error(t('backend-unavailable')));
    return core.invoke(cmd, args);
  }

  async function confirmDownload() {
    if (!rows || downloading) return;
    // strict Modgrade block rule: never download confirmed malware
    const blocked = rows.filter((r) => checked[r.project_id] && isConfirmedMalware(r));
    if (blocked.length) {
      toast(t('security-block-malware'), 'error');
      return;
    }
    const files = rows
      .filter((r) => checked[r.project_id] && !isConfirmedMalware(r))
      .map((r) => ({ url: r.url, filename: r.filename, sha1: r.sha1, platform: r.platform ?? 'modrinth' }));
    if (!files.length) return;
    downloading = true;
    downloadError = '';
    progress = null;
    const core = window.__TAURI__?.event;
    let unlisten = null;
    try {
      if (core?.listen) unlisten = await core.listen('download-progress', (e) => { progress = e.payload; });
      const names = await invoke('install_modrinth_batch', {
        instanceId: instance.id,
        files,
      });
      toast(t('review-downloaded', { count: names.length }), 'success');
      ondownloaded?.(names);
    } catch (e) {
      downloadError = String(e);
      toast(t('review-download-failed', { error: String(e) }), 'error');
    } finally {
      if (unlisten) unlisten();
      downloading = false;
    }
  }

  onMount(() => {
    const closer = pushOverlay(() => (downloading ? undefined : onclose?.()));
    // CurseForge ids are JSON numbers and Modrinth ids are strings; normalize
    // every id to a string so backend serde never rejects `integer 1154099`.
    // Canonical snake_case only: never send `version` next to `version_id`.
    const canonicalId = (value) =>
      value === null || value === undefined ? null : String(value);
    const projects = items.map((item) => ({
      platform: item?.platform ?? null,
      project_id: item?.project_id === null || item?.project_id === undefined ? '' : String(item.project_id),
      title: item?.title ?? '',
      version_id: canonicalId(item?.version_id ?? item?.version),
      file_id: canonicalId(item?.file_id),
    }));
    invoke('preview_mod_download_queue', {
      instanceId: instance.id,
      projects,
      gameVersion: instance.minecraft_version,
      loader: loaderTag,
    })
      .then((resolved) => {
        rows = resolved;
        // checked by default; already-installed and confirmed-malware rows
        // always start unchecked
        checked = Object.fromEntries(
          (resolved ?? []).map((r) => [r.project_id, !r.installed && !isConfirmedMalware(r)]),
        );
        expandedRows = {};
        loading = false;
      })
      .catch((e) => {
        error = String(e);
        loading = false;
      });
    return () => popOverlay(closer);
  });
</script>

<div
  role="presentation"
  class="fixed inset-0 z-[60] flex items-center justify-center"
  style="background: var(--scrim)"
  onclick={(e) => {
    if (e.target === e.currentTarget && !downloading) onclose?.();
  }}
>
  <div
    role="dialog"
    aria-modal="true"
    aria-labelledby="mod-review-title"
    class="flex h-[580px] max-h-[90vh] w-[min(860px,95vw)] flex-col overflow-hidden rounded-lg border border-(--border-1) bg-(--bg-2) shadow-2xl"
  >
    <!-- header -->
    <div class="flex shrink-0 items-center justify-between border-b border-(--border-1) px-4 py-3">
      <div class="min-w-0">
        <h3 id="mod-review-title" class="text-(--step-heading) font-semibold text-(--fg-1)">{t('review-title')}</h3>
        <p class="text-(--step-meta) text-(--fg-2)">{t('review-desc')}</p>
      </div>
      <button
        type="button"
        class="rounded p-1 text-(--fg-2) hover:bg-(--bg-3) hover:text-(--fg-1) disabled:opacity-40"
        disabled={downloading}
        aria-label={t('common-cancel')}
        onclick={() => onclose?.()}
      >
        <svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true">
          <path fill="currentColor" d="M4.22 4.22a.75.75 0 0 1 1.06 0L8 6.94l2.72-2.72a.75.75 0 1 1 1.06 1.06L9.06 8l2.72 2.72a.75.75 0 1 1-1.06 1.06L8 9.06l-2.72 2.72a.75.75 0 0 1-1.06-1.06L6.94 8 4.22 5.28a.75.75 0 0 1 0-1.06z" />
        </svg>
      </button>
    </div>

    <!-- review tree -->
    <div class="min-h-0 flex-1 overflow-y-auto p-3.5">
      {#if loading}
        <div class="p-6 text-center text-(--step-body) text-(--fg-2)">
          {t('review-resolving')}
        </div>
      {:else if error}
        <div class="rounded border border-rose-500/30 bg-rose-500/10 p-3 text-(--step-body) text-rose-400">
          {error}
        </div>
      {:else if rows}
        {#if !rows.length}
          <div class="p-6 text-center text-(--step-body) text-(--fg-2)">{t('review-empty')}</div>
        {:else}
          <div class="flex flex-col gap-1.5">
            <div class="flex items-center gap-2 rounded-[7px] border border-(--border-1) bg-(--bg-3) px-2.5 py-1.5">
              <input
                type="checkbox"
                class="h-3.5 w-3.5 accent-(--accent-1)"
                bind:this={rootBox}
                checked={rootState.all}
                disabled={!rootCandidates.length || downloading}
                aria-label={t('review-resources')}
                onchange={(e) => toggleAllResources(e.currentTarget.checked)}
              />
              <span class="flex-1 text-(--step-body) font-medium text-(--fg-1)">{t('review-resources')}</span>
              <button
                type="button"
                class="rounded px-1.5 py-0.5 text-(--step-meta) text-(--fg-2) hover:bg-(--bg-2) hover:text-(--fg-1)"
                aria-expanded={resourcesOpen}
                onclick={() => (resourcesOpen = !resourcesOpen)}
              >
                {resourcesOpen ? t('review-collapse') : t('review-expand')}
              </button>
            </div>

            {#if resourcesOpen}
              <div class="ml-4 flex flex-col gap-1.5 border-l-2 border-(--border-1) pl-2.5">
                {#each rows as row (row.project_id)}
                  {@const blocked = isConfirmedMalware(row)}
                  {@const open = !!expandedRows[row.project_id]}
                  <div
                    class="rounded-[7px] border {blocked
                      ? 'border-rose-500/40 bg-rose-500/5'
                      : 'border-(--border-1) bg-(--bg-2)'}"
                  >
                    <div class="flex min-w-0 items-center gap-2 px-2.5 py-1.5">
                      <input
                        type="checkbox"
                        class="h-3.5 w-3.5 shrink-0 accent-(--accent-1)"
                        checked={!!checked[row.project_id] && !blocked}
                        disabled={blocked || downloading}
                        aria-label={t('review-select-row', { name: row.title || row.filename || '' })}
                        onchange={(e) => setRowChecked(row, e.currentTarget.checked)}
                      />
                      <span class="min-w-0 flex-1">
                        <span
                          class="block truncate text-(--step-body) font-medium {blocked || row.installed
                            ? 'text-(--fg-2)'
                            : 'text-(--fg-1)'}"
                          title={row.title}
                        >
                          {row.title}
                        </span>
                        {#if blocked || row.installed || row.required_by?.length}
                          <span class="block truncate text-[10px] text-(--fg-2)">
                            {#if blocked}
                              {t('review-blocked-modgrade')}
                            {:else if row.installed}
                              {t('review-already-installed')}{#if row.required_by?.length} · {t('review-required-by', { mods: row.required_by.join(', ') })}{/if}
                            {:else if row.required_by?.length}
                              {t('review-required-by', { mods: row.required_by.join(', ') })}
                            {/if}
                          </span>
                        {/if}
                      </span>
                      <SecurityBadge
                        status={securityStatus(row)}
                        reason={securityReason(row)}
                        modgradeUrl={row.modgrade_url ?? 'https://modgrade.com'}
                        modrinthVerified={row.modrinth_verified ?? false}
                        compact={false}
                      />
                      <button
                        type="button"
                        class="shrink-0 rounded px-1.5 py-0.5 text-(--fg-2) hover:bg-(--bg-3) hover:text-(--fg-1)"
                        aria-expanded={open}
                        aria-label={open ? t('review-hide-details') : t('review-show-details')}
                        onclick={() => toggleExpanded(row)}
                      >
                        <svg
                          viewBox="0 0 16 16"
                          width="10"
                          height="10"
                          class={open ? 'rotate-180 transition-transform' : 'transition-transform'}
                          aria-hidden="true"
                        >
                          <path fill="currentColor" d="M3.2 5.8a.75.75 0 0 1 1.06 0L8 9.54l3.74-3.74a.75.75 0 1 1 1.06 1.06l-4.27 4.27a.75.75 0 0 1-1.06 0L3.2 6.86a.75.75 0 0 1 0-1.06z" />
                        </svg>
                      </button>
                    </div>

                    {#if open}
                      <div class="ml-5 flex flex-col gap-1 border-l-2 border-(--border-1) px-2.5 pb-2 pt-0.5 text-[11px] text-(--fg-2)">
                        <div class="min-w-0 break-all">
                          <span class="font-semibold text-(--fg-1)">{t('review-filename')}</span>
                          <span class="ml-1.5 font-mono text-[10px]">{row.filename}</span>
                        </div>
                        <div>
                          <span class="font-semibold text-(--fg-1)">{t('review-provider')}</span>
                          <span class="ml-1.5">{providerLabel(row)}</span>
                        </div>
                        <div>
                          <span class="font-semibold text-(--fg-1)">{t('review-release-type')}</span>
                          <span class="ml-1.5">{releaseLabel(row)}</span>
                        </div>
                        <div class="flex flex-wrap items-center gap-x-3 gap-y-0.5 text-[10px]">
                          {#if row.version}<span>{row.version}</span>{/if}
                          <span>{fmtSize(row.size ?? 0)}</span>
                          {#if row.required_by?.length}
                            <span class="text-(--accent-1)">{t('review-required-by', { mods: row.required_by.join(', ') })}</span>
                          {/if}
                        </div>
                        {#if row.advisories?.length}
                          <div class="space-y-0.5 text-amber-400">
                            {#each row.advisories as advisory}
                              <div>{t('review-advisory', { note: advisory })}</div>
                            {/each}
                          </div>
                        {/if}
                        {#if blocked}
                          <div class="text-rose-400">{t('review-blocked-modgrade')}</div>
                        {/if}
                      </div>
                    {/if}
                  </div>
                {/each}
              </div>
            {/if}
          </div>
        {/if}
      {/if}
    </div>

    {#if downloading && progress}
      <div class="shrink-0 border-t border-(--border-1) px-4 py-2">
        <ProgressBar
          label={progress.label ?? ''}
          percent={progress.percent ?? null}
          indeterminate={progress.indeterminate ?? true}
          stage={progress.stage ?? ''}
          detail={`${progress.completed_files ?? 0}/${progress.total_files ?? 0}`}
        />
      </div>
    {/if}

    <!-- footer -->
    <div class="flex shrink-0 flex-wrap items-center justify-between gap-2 border-t border-(--border-1) px-4 py-3">
      <div class="flex min-w-0 flex-col gap-1">
        <div class="flex flex-wrap items-center gap-2">
          <button
            type="button"
            class="rounded border border-(--border-1) px-3 py-1.5 text-(--step-body) text-(--fg-1) hover:bg-(--bg-3) disabled:opacity-40"
            disabled={downloading || !dependencyRows.length}
            onclick={toggleDependencies}
          >
            {t('review-toggle-deps')}
          </button>
          <span class="text-[11px] text-(--fg-2)">{t('review-only-checked')}</span>
        </div>
        <span class="min-w-0 max-w-[340px] truncate text-[10px] text-(--fg-2)" title={downloadError}>
          {#if downloadError}
            <span class="text-rose-400">{downloadError}</span>
          {:else if downloading}
            {t('review-downloading', { count: checkedCount() })}
          {:else if rows}
            {t('review-will-download', { selected: checkedCount(), total: rows.length })}
          {/if}
        </span>
      </div>
      <div class="flex flex-wrap items-center gap-2">
        <button
          type="button"
          class="rounded border border-(--border-1) px-3 py-1.5 text-(--step-body) text-(--fg-1) hover:bg-(--bg-3) disabled:opacity-40"
          disabled={downloading || modgradeBusy || !rows?.length}
          title={t('security-modgrade-lookup-title')}
          onclick={lookupModgradeQueue}
        >
          {modgradeBusy ? t('security-modgrade-looking-up') : t('security-modgrade-lookup')}
        </button>
        <button
          type="button"
          class="rounded px-3 py-1.5 text-(--step-body) text-(--fg-2) hover:bg-(--bg-3) hover:text-(--fg-1) disabled:opacity-40"
          disabled={downloading}
          onclick={() => onclose?.()}
        >
          {t('common-cancel')}
        </button>
        <button
          type="button"
          class="rounded bg-(--accent-1) px-4 py-1.5 text-(--step-body) font-medium text-(--on-accent) hover:bg-(--accent-1-hover) disabled:opacity-40"
          disabled={downloading || !rows || checkedCount() === 0}
          title={t('review-confirm-title')}
          onclick={confirmDownload}
        >
          {downloading ? t('review-confirm-button') : t('review-ok')}
        </button>
      </div>
    </div>
  </div>
</div>
