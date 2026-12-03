<script>
  // CurseForge blocked / missing-mods dialog (Task 4). Lists human names +
  // exact browser URLs; Open / Open All; a Downloads watcher auto-installs
  // matching `.jar`s into `<instance>/minecraft/mods/` (move or CAS-link).
  // Shows a required visible Modgrade attribution link when security data is
  // present. No raw emoji; glyphs route through <LauncherIcon />.
  import { onMount, onDestroy } from 'svelte';
  import { pushOverlay, popOverlay } from './overlays.js';
  import { t } from './i18n.svelte.ts';
  import LauncherIcon from './LauncherIcon.svelte';
  import { tauriInvoke } from './tauri';

  let {
    instanceId = '',
    mods = [],
    downloadsDir = '',
    modgradeAttribution = 'Security data by Modgrade',
    onclose,
    ondownloaded,
  } = $props();

  let stillMissing = $state([...mods]);
  let installed = $state([]);
  let watching = $state(false);
  let timer = null;


  function openExternal(url) {
    if (!url) return;
    tauriInvoke('open_external_url', { url }).catch(() => {
      try { window.open(url, '_blank', 'noopener'); } catch { /* ignore */ }
    });
  }

  function openAll() {
    for (const m of stillMissing) openExternal(m.download_url || m.url);
  }

  async function pollOnce() {
    if (!instanceId || !downloadsDir || stillMissing.length === 0) return;
    try {
      const got = await tauriInvoke('scan_downloads_and_install_tauri', {
        instanceId,
        downloadsDir,
        missing: stillMissing,
      });
      if (Array.isArray(got) && got.length) {
        const doneIds = new Set(got.map((g) => `${g.project_id}:${g.file_id}`));
        installed = [...installed, ...got];
        stillMissing = stillMissing.filter((m) => !doneIds.has(`${m.project_id}:${m.file_id}`));
        ondownloaded?.(got);
      }
    } catch { /* offline-safe */ }
  }

  onMount(() => {
    pushOverlay(() => onclose?.());
    watching = true;
    void pollOnce();
    timer = setInterval(() => void pollOnce(), 1500);
  });
  onDestroy(() => {
    if (timer) clearInterval(timer);
    popOverlay(() => onclose?.());
  });
</script>

<div class="fixed inset-0 z-50 flex items-center justify-center bg-black/50 p-4" role="dialog" aria-modal="true">
  <div class="max-h-[85vh] w-full max-w-2xl overflow-auto rounded-lg border border-(--border) bg-(--bg) p-5 text-(--text-main)">
    <div class="mb-3 flex items-center justify-between gap-3">
      <h2 class="text-base font-semibold">{t('curse-blocked-title')}</h2>
      <button class="rounded border border-(--border) px-2 py-1 text-sm hover:border-(--accent)" onclick={() => onclose?.()} aria-label="Close">
        <LauncherIcon name="x" size={14} />
      </button>
    </div>

    <p class="mb-3 text-[12px] text-(--text-muted)">{t('curse-blocked-explain')}</p>

    <div class="mb-3 flex items-center gap-2 text-[12px] text-(--text-muted)">
      <LauncherIcon name="download" size={13} />
      <span>{watching ? t('curse-blocked-watching') : t('curse-blocked-downloads-watcher')}</span>
    </div>

    <ul class="space-y-2">
      {#each stillMissing as m (m.project_id + ':' + m.file_id)}
        <li class="rounded border border-(--border) p-3">
          <div class="flex items-center justify-between gap-3">
            <div class="min-w-0">
              <div class="truncate font-medium">{m.name || `Mod #${m.project_id}`}</div>
              <div class="truncate text-[11px] text-(--text-muted)">{m.download_url || m.url}</div>
            </div>
            <button class="shrink-0 rounded border border-(--border) px-2 py-1 text-[12px] hover:border-(--accent)" onclick={() => openExternal(m.download_url || m.url)}>
              {t('curse-blocked-open')}
            </button>
          </div>
          <a class="mt-1 block truncate text-[11px] text-(--accent)" href={m.download_url || m.url} target="_blank" rel="noreferrer" onclick={(e) => { e.preventDefault(); openExternal(m.download_url || m.url); }}>
            {m.download_url || m.url}
          </a>
        </li>
      {/each}
    </ul>

    {#if installed.length}
      <p class="mt-3 text-[12px] text-(--text-muted)">{t('curse-blocked-installed')}: {installed.length}</p>
    {/if}

    <div class="mt-4 flex items-center justify-between gap-3">
      <span class="text-[11px] text-(--text-muted)">
        {modgradeAttribution} · <a class="text-(--accent)" href="https://modgrade.com/api" target="_blank" rel="noreferrer" onclick={(e) => { e.preventDefault(); openExternal('https://modgrade.com/api'); }}>{t('modgrade-view-page')}</a>
      </span>
      <div class="flex gap-2">
        <button class="rounded border border-(--border) px-3 py-1.5 text-[12px] hover:border-(--accent)" onclick={openAll} disabled={!stillMissing.length}>
          {t('curse-blocked-open-all')}
        </button>
        <button class="rounded bg-(--accent) px-3 py-1.5 text-[12px] font-medium text-(--on-accent) hover:bg-(--accent-hover)" onclick={() => onclose?.()}>
          {t('curse-blocked-still-missing')}
        </button>
      </div>
    </div>
  </div>
</div>
