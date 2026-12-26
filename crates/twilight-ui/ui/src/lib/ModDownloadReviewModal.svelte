<script>
  // Freesm-style download review: the staging queue resolves into every
  // queued mod plus its recursive required dependencies (preview command),
  // rendered as a check table — only checked rows download on confirm.
  // Already-installed mods highlight and start unchecked.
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
  let downloading = $state(false);
  let downloadError = $state('');
  let progress = $state(null);
  let modgradeBusy = $state(false);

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

  function note(row) {
    if (row.required_by.length) return t('review-required-by', { mods: row.required_by.join(', ') });
    if (row.installed) return t('review-already-installed');
    return t('review-selection');
  }

  function checkedCount() {
    return rows?.filter((r) => checked[r.project_id]).length ?? 0;
  }

  function isConfirmedMalware(r) {
    const k = String(r?.security?.status ?? r?.security ?? '').toLowerCase().replace(/[\s_]+/g, '');
    return k.includes('confirmedmalware') || k.includes('malware');
  }

  function toggle(row) {
    checked = { ...checked, [row.project_id]: !checked[row.project_id] };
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
      .filter((r) => checked[r.project_id])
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
        // checked by default; already-installed rows start unchecked
        checked = Object.fromEntries(
          resolved.map((r) => [r.project_id, !r.installed]),
        );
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
    class="flex h-[560px] w-[880px] max-w-[95vw] flex-col overflow-hidden rounded-lg border border-(--border-1) bg-(--bg-2) shadow-2xl"
  >
    <!-- header -->
    <div class="flex items-center justify-between border-b border-(--border-1) px-4 py-3">
      <div class="min-w-0">
        <h3 class="text-(--step-heading) font-semibold text-(--fg-1)">{t('review-title')}</h3>
        <p class="text-(--step-meta) text-(--fg-2)">{t('review-desc')}</p>
      </div>
      <button
        class="text-(--fg-2) hover:text-(--fg-1) disabled:opacity-40"
        disabled={downloading}
        onclick={() => onclose?.()}
      >
        ✕
      </button>
    </div>

    <!-- review table -->
    <div class="min-h-0 flex-1 overflow-y-auto">
      {#if loading}
        <div class="p-6 text-center text-(--step-body) text-(--fg-2)">
          {t('review-resolving')}
        </div>
      {:else if error}
        <div class="p-4">
          <div class="rounded border border-rose-500/30 bg-rose-500/10 p-3 text-(--step-body) text-rose-400">
            {error}
          </div>
        </div>
      {:else if rows}
        <table class="w-full text-left text-(--step-body)">
          <thead class="sticky top-0 z-10 bg-(--bg-3)">
            <tr class="border-b border-(--border-1) text-(--step-caption) uppercase tracking-wide text-(--fg-2)">
              <th class="w-[36px] px-3 py-2 font-medium"></th>
              <th class="px-3 py-2 font-medium">{t('review-mod')}</th>
              <th class="w-[130px] px-3 py-2 font-medium">{t('review-version')}</th>
              <th class="w-[220px] px-3 py-2 font-medium">{t('review-file')}</th>
              <th class="w-[190px] px-3 py-2 font-medium">{t('review-source')}</th>
              <th class="w-[110px] px-3 py-2 font-medium">Security</th>
              <th class="w-[80px] px-3 py-2 text-right font-medium">{t('review-size')}</th>
            </tr>
          </thead>
          <tbody>
            {#each rows as row (row.project_id)}
              <tr
                class="border-b border-(--border-1)/50 {row.installed
                  ? 'bg-(--bg-3)/60'
                  : row.required_by.length
                    ? 'bg-(--brand-tint)/40'
                    : ''}"
              >
                <td class="px-3 py-2 align-top">
                  <input
                    type="checkbox"
                    class="mt-0.5 h-3.5 w-3.5 accent-(--accent-1)"
                    checked={checked[row.project_id] ?? false}
                    onchange={() => toggle(row)}
                  />
                </td>
                <td class="px-3 py-2 align-top font-medium {row.installed ? 'opacity-60' : 'text-(--fg-1)'}">
                  {row.title}
                </td>
                <td class="px-3 py-2 align-top text-(--fg-2)">{row.version}</td>
                <td class="px-3 py-2 align-top font-mono text-[11px] text-(--fg-2)" title={row.filename}>
                  {row.filename}
                </td>
                <td class="px-3 py-2 align-top text-[11px] {row.required_by.length ? 'text-(--accent-1)' : 'text-(--fg-2)'}">
                  {note(row)}
                  {#if row.advisories?.length}
                    <div class="mt-1 space-y-0.5 text-amber-400">
                      {#each row.advisories as advisory}
                        <div>{t('review-advisory', { note: advisory })}</div>
                      {/each}
                    </div>
                  {/if}
                </td>
                <td class="px-3 py-2 align-top">
                  <SecurityBadge status={row.security?.status ?? 'not_checked'} reason={row.security?.reason ?? ''} modgradeUrl={row.modgrade_url ?? 'https://modgrade.com'} modrinthVerified={row.modrinth_verified ?? false} compact={true} />
                </td>
                <td class="px-3 py-2 text-right align-top text-(--fg-2)">{fmtSize(row.size)}</td>
              </tr>
            {:else}
              <tr>
                <td colspan="7" class="px-3 py-6 text-center text-(--fg-2)">{t('review-empty')}</td>
              </tr>
            {/each}
          </tbody>
        </table>
      {/if}
    </div>

    <!-- footer -->
    <div class="flex items-center justify-between gap-2 border-t border-(--border-1) px-4 py-3">
      <span class="min-w-0 truncate text-(--step-meta) text-(--fg-2)" title={downloadError}>
        {#if downloadError}
          <span class="text-rose-400">{downloadError}</span>
        {:else if downloading}
          {t('review-downloading', { count: checkedCount() })}
        {:else if rows}
          {t('review-will-download', { selected: checkedCount(), total: rows.length })}
        {/if}
      </span>
      <div class="flex items-center gap-2">
        <button
          class="rounded border border-(--border-1) px-3 py-1.5 text-(--step-body) text-(--fg-1) hover:bg-(--bg-3) disabled:opacity-40"
          disabled={downloading || modgradeBusy || !rows?.length}
          title={t('security-modgrade-lookup-title')}
          onclick={lookupModgradeQueue}
        >
          {modgradeBusy ? t('security-modgrade-looking-up') : t('security-modgrade-lookup')}
        </button>
        <button
          class="rounded px-3 py-1.5 text-(--step-body) text-(--fg-2) hover:bg-(--bg-3) hover:text-(--fg-1) disabled:opacity-40"
          disabled={downloading}
          onclick={() => onclose?.()}
        >
          {t('review-back')}
        </button>
        <button
          class="flex items-center gap-1.5 rounded bg-(--accent-1) px-4 py-1.5 text-(--step-body) font-medium text-(--on-accent) hover:bg-(--accent-1-hover) disabled:opacity-40"
          disabled={downloading || !rows || checkedCount() === 0}
          title={t('review-confirm-title')}
          onclick={confirmDownload}
        >
          {downloading ? t('review-confirm-button') : t('review-confirm')}
        </button>
      </div>
    </div>
  </div>
</div>
