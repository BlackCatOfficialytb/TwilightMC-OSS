<script>
  // Freesm/Prism-style resource browser: platform rail (Modrinth /
  // CurseForge) on the left, a top bar with the filter toggle + search, a
  // split body (results with selection checkboxes + [installed] badges on
  // the left, the details column with the version dropdown + queue action
  // on the right) and a footer with the sort dropdown and the
  // "Review and Confirm" flow into ModDownloadReviewModal.
  import { onMount } from 'svelte';
  import { pushOverlay, popOverlay } from './overlays.js';
  import LauncherIcon from './LauncherIcon.svelte';
  import ProgressBar from './ProgressBar.svelte';
  import { toast, confirmAlert } from './alerts.svelte.js';
  import ModDownloadReviewModal from './ModDownloadReviewModal.svelte';
  import { tauriListen } from './tauri';
  import { t } from './i18n.svelte.ts';
  import SecurityBadge from './SecurityBadge.svelte';
  import MarkdownDescription from './MarkdownDescription.svelte';

  let { instance, onclose, oninstalled, projectType = 'mod' } = $props();

  // Pack mode (projectType: resourcepack | shader): searches run without
  // loader facets, the queue/review flow is skipped (packs have no
  // dependencies) and the details column installs the pack zip directly.
  const isPack = $derived(projectType === 'resourcepack' || projectType === 'shader');
  // World mode (projectType: world): CurseForge-only, classId 17, installs a
  // Zip-Slip-safe archive into the instance saves folder.
  const isWorld = $derived(projectType === 'world');

  // CurseForge v1 project classes: 6 = mods, 12 = resource packs,
  // 6552 = shaders, 17 = worlds.
  const CF_CLASS_IDS = { mod: 6, resourcepack: 12, shader: 6552, world: 17 };
  const cfClassId = $derived(CF_CLASS_IDS[isWorld ? 'world' : isPack ? projectType : 'mod']);

  // Dynamic search prompt per platform + kind ("Search CurseForge shaders...").
  const searchPlaceholder = $derived(
    isWorld
      ? t('browse-search-worlds-curseforge')
      : t(`browser-search-${source}-${isPack ? projectType : 'mod'}`),
  );

  // ---- source: Modrinth (default) or CurseForge ----
  // CurseForge search needs the personal API key from Settings; blocked
  // files (no distribution URL) fall back to "Open in Browser" + manual
  // import into the instance mods dir.
  let source = $state('modrinth');
  let hasCfKey = $state(false);
  let cfInstalling = $state(false);
  let fallbackTarget = $state(null);
  let onlyDownloadable = $state(false);
  let malwareFeedUrls = $state(new Map());
  let securityMap = $state({});
  let modgradeBusy = $state(false);
  const selectedSecurity = $derived(rowSecurity(selected));

  function secKeyForRow(row) {
    return `${source}:${row.project_id}`;
  }

  function rowSecurity(row) {
    if (!row) {
      return {
        status: 'not_checked',
        reason: '',
        modgrade_url: 'https://modgrade.com',
        modrinth_verified: false,
      };
    }
    const cached = securityMap[secKeyForRow(row)];
    if (cached) return cached;
    if (source === 'modrinth') {
      const feedUrl = malwareFeedUrls.get(String(row.project_id ?? '').toLowerCase());
      if (feedUrl) {
        return {
          status: 'confirmed_malware',
          reason: 'Modgrade confirms malware for this project on Modrinth',
          modgrade_url: feedUrl,
          modrinth_verified: false,
        };
      }
      return {
        status: 'passed',
        reason: 'Verified on Modrinth · Not listed in Modgrade malware feed',
        modgrade_url: 'https://modgrade.com',
        modrinth_verified: true,
      };
    }
    return {
      status: 'not_checked',
      reason: '',
      modgrade_url: 'https://modgrade.com',
      modrinth_verified: false,
    };
  }

  async function lookupModgradeVisible() {
    const rows = visibleResults ?? [];
    if (!rows.length || modgradeBusy) return;
    modgradeBusy = true;
    try {
      const items = rows.map((row) => ({
        key: secKeyForRow(row),
        modrinth_id: source === 'modrinth' ? String(row.project_id) : null,
        curseforge_id: source === 'curseforge' ? String(row.project_id) : null,
        sha1: null,
        source,
      }));
      const res = await invoke('modgrade_project_lookup_items', { items });
      const next = { ...securityMap };
      for (const r of res ?? []) {
        next[r.key] = r;
      }
      securityMap = next;
      toast(t('security-modgrade-lookup-done', { count: (res ?? []).length }), 'info');
    } catch (e) {
      toast(t('security-modgrade-lookup-failed') + ': ' + String(e), 'error');
    } finally {
      modgradeBusy = false;
    }
  }

  // The modal's content kind selects the initial source tab; keep it in sync
  // when the same modal instance is reused for another kind.
  $effect(() => {
    source = projectType === 'world' ? 'curseforge' : 'modrinth';
  });

  // Modrinth search categories only know real loaders; vanilla (and any
  // unknown tag) searches across every loader facet instead.
  const KNOWN_LOADERS = ['fabric', 'quilt', 'forge', 'neoforge', 'legacy-fabric', 'ornithe', 'liteloader'];
  const loaderTag = $derived.by(() => {
    const tag = instance.loader_type.toLowerCase();
    if (tag === 'legacy fabric' || tag === 'legacyfabric') return 'legacy-fabric';
    if (tag === 'cleanroom') return 'forge';
    if (tag === 'ornithemc') return 'ornithe';
    return KNOWN_LOADERS.includes(tag) ? tag : '';
  });

  const CATEGORIES = [
    'optimization',
    'utility',
    'library',
    'worldgen',
    'accessibility',
    'technology',
    'adventure',
    'decoration',
    'mobs',
    'equipment',
    'food',
    'storage',
    'transportation',
    'game-mechanics',
  ];
  const SORTS = ['relevance', 'downloads', 'updated', 'newest'];

  // ---- search (center) ----
  let query = $state('');
  let sort = $state('relevance');
  let categories = $state(new Set());
  let results = $state(null);
  let searching = $state(false);
  let searchError = $state('');
  let seq = 0;
  let showFilters = $state(true);
  // `show_incompatible` (Prism-style): include incompatible hits/versions,
  // dimmed + `Incompatible`, install requires explicit confirmation. Default false.
  let showIncompatible = $state(false);

  // ---- installed badges ----
  let installedNames = $state([]);
  // heuristic: project title → its jar name ("Minecraft Access" →
  // "minecraft-access-…jar"); exact file names need a version fetch, the
  // review table does that properly
  function looksInstalled(row) {
    const slug = row.title.toLowerCase().replace(/[^a-z0-9]+/g, '-');
    return installedNames.some((n) => n.includes(slug));
  }

  // ---- inspector (right) ----
  let selected = $state(null);
  let details = $state(null);
  let detailsLoading = $state(false);
  let detailsError = $state('');
  let detailsSeq = 0;
  let versionPicked = $state('');

  // ---- world file/version inspector ----
  let worldFiles = $state([]);
  let worldFilesLoading = $state(false);
  let worldFilesError = $state('');
  let worldFileId = $state('');
  const selectedWorldFile = $derived(
    worldFiles.find((file) => String(file.file_id) === worldFileId) ?? null,
  );
  const visibleResults = $derived.by(() => {
    let rows = results ?? [];
    if (isWorld && onlyDownloadable) rows = rows.filter((row) => row.download_url);
    // strict default hides incompatible; `showIncompatible` includes dimmed rows
    if (!showIncompatible) rows = rows.filter((row) => row.compatible !== false);
    return rows;
  });

  // ---- staging queue ----
  // Ids are coerced to strings; CurseForge ids are JSON numbers, Modrinth ids
  // are strings, and `preview_mod_download_queue` / modgrade accept both.
  // Queue items use canonical snake_case only (`version_id`, never `version`).
  let queue = $state([]);
  let reviewOpen = $state(false);
  const platformOf = () => (source === 'curseforge' ? 'curseforge' : 'modrinth');
  const idStr = (v) => (v === null || v === undefined ? '' : String(v));

  function toggleCategory(tag) {
    const next = new Set(categories);
    if (next.has(tag)) next.delete(tag);
    else next.add(tag);
    categories = next;
  }

  function fmtDownloads(n) {
    if (n >= 1_000_000) return `${(n / 1_000_000).toFixed(1)}M`;
    if (n >= 1_000) return `${(n / 1_000).toFixed(0)}K`;
    return String(n);
  }

  // Backend progress stages arrive as stable English ids; translate the four
  // known ones and hide anything unexpected instead of leaking a raw id.
  function stageLabel(stage) {
    switch (stage) {
      case 'downloading':
        return t('download-stage-downloading');
      case 'installing':
        return t('download-stage-installing');
      case 'resolving':
        return t('download-stage-resolving');
      case 'extracting':
        return t('download-stage-extracting');
      default:
        return '';
    }
  }

  function iconSrc(row) {
    return row.icon_url || '/logo.png';
  }

  function invoke(cmd, args) {
    const core = window.__TAURI__?.core;
    if (!core) return Promise.reject(new Error(t('backend-unavailable')));
    return core.invoke(cmd, args);
  }

  function switchSource(next) {
    if (source === next) return;
    source = next;
    results = null;
    searchError = '';
  }

  // Debounced live search: each keystroke cancels the pending timer, the
  // sequence id drops stale responses after the query moved on.
  $effect(() => {
    const q = query.trim();
    const cats = [...categories];
    const index = sort;
    const src = source;
    const keyed = hasCfKey;
    const incompatible = showIncompatible;
    const id = ++seq;
    const timer = setTimeout(() => {
      if (isWorld) {
        if (!keyed) return; // the key-required notice renders instead
        searching = true;
        searchError = '';
        invoke('search_curseforge_worlds', { query: q })
          .then((rows) => {
            if (id === seq) {
              results = rows;
              searching = false;
            }
          })
          .catch((e) => {
            if (id === seq) {
              searchError = String(e);
              searching = false;
            }
          });
        return;
      }
      if (src === 'curseforge') {
        if (!keyed) return; // the key-required notice renders instead
        searching = true;
        searchError = '';
        invoke('search_curseforge_mods', {
          query: q,
          gameVersion: instance.minecraft_version,
          loader: loaderTag,
          classId: cfClassId,
          showIncompatible: incompatible,
        })
          .then((rows) => {
            if (id === seq) {
              results = rows;
              searching = false;
            }
          })
          .catch((e) => {
            if (id === seq) {
              searchError = String(e);
              searching = false;
            }
          });
        return;
      }
      searching = true;
      searchError = '';
      invoke('search_modrinth_mods', {
        query: q,
        gameVersion: instance.minecraft_version,
        // packs are loader-agnostic zips: no loaders facet, no loader pin
        loader: isPack ? '' : loaderTag,
        categories: cats,
        index,
        // Tauri maps Rust `project_type`/`show_incompatible` to camelCase IPC.
        projectType: isPack ? projectType : undefined,
        showIncompatible: incompatible,
      })
        .then((rows) => {
          if (id === seq) {
            results = rows;
            searching = false;
          }
        })
        .catch((e) => {
          if (id === seq) {
            searchError = String(e);
            searching = false;
          }
        });
    }, 350);
    return () => clearTimeout(timer);
  });

  async function select(row) {
    if (selected?.project_id === row.project_id) return;
    selected = row;
    details = null;
    detailsError = '';
    versionPicked = '';
    worldFiles = [];
    worldFileId = '';
    worldFilesError = '';
    if (isWorld) {
      await loadWorldFiles(row.project_id);
      return;
    }
    if (source === 'curseforge') return; // the search hit carries its own download info
    const token = ++detailsSeq;
    detailsLoading = true;
    try {
      const info = await invoke('get_modrinth_project_details', {
        projectId: idStr(row.project_id),
        gameVersion: instance.minecraft_version,
        loader: isPack ? '' : loaderTag,
        show_incompatible: showIncompatible,
      });
      if (token === detailsSeq) details = info;
    } catch (e) {
      if (token === detailsSeq) detailsError = String(e);
    } finally {
      if (token === detailsSeq) detailsLoading = false;
    }
  }

  // World inspector: list every published file and preselect the newest one
  // that still has a distribution URL.
  async function loadWorldFiles(projectId) {
    projectId = idStr(projectId);
    worldFilesLoading = true;
    worldFilesError = '';
    try {
      const files = await invoke('list_curseforge_files', {
        projectId,
        gameVersion: '',
        loader: '',
        showIncompatible,
      });
      worldFiles = files ?? [];
      const first = worldFiles.find((file) => file.download_url) ?? worldFiles[0] ?? null;
      worldFileId = first ? String(first.file_id) : '';
    } catch (e) {
      worldFilesError = String(e);
    } finally {
      worldFilesLoading = false;
    }
  }

  let worldInstalling = $state(false);
  let worldProgress = $state(null);

  async function installWorld() {
    if (!selected || worldInstalling) return;
    const file = selectedWorldFile;
    const downloadUrl = file ? file.download_url : selected.download_url;
    const fileName = file?.file_name || selected.file_name || selected.title || 'world.zip';
    if (!downloadUrl) {
      fallbackTarget = selected; // blocked for distribution → browser fallback
      return;
    }
    if (!(await confirmIncompatible(file ? file.compatible : selected.compatible))) return;
    worldInstalling = true;
    worldProgress = {
      label: t('browse-worlds-installing'),
      percent: null,
      indeterminate: true,
      stage: 'downloading',
      detail: '',
    };
    let unlisten = null;
    try {
      if (tauriListen) {
        unlisten = await tauriListen('download-progress', (e) => {
          const payload = e?.payload;
          if (payload) worldProgress = payload;
        });
      }
      await invoke('install_curseforge_world', {
        instanceId: instance.id,
        downloadUrl,
        fileName,
        projectId: selected.project_id ?? null,
      });
      toast(t('worlds-curseforge-installed'), 'success');
      oninstalled?.(fileName);
    } catch (e) {
      toast(String(e), 'error');
    } finally {
      worldInstalling = false;
      worldProgress = null;
      try {
        unlisten?.();
      } catch {
        /* ignore */
      }
    }
  }

  // ---- CurseForge install + blocked-distribution fallback ----
  async function installCurse(row) {
    if (!row.download_url) {
      fallbackTarget = row; // blocked for distribution → manual fallback dialog
      return;
    }
    if (!(await confirmIncompatible(row?.compatible))) return;
    cfInstalling = true;
    try {
      const name = isPack
        ? await invoke('install_curseforge_pack', {
            instanceId: instance.id,
            downloadUrl: row.download_url,
            fileName: row.file_name,
            sha1: row.sha1 || null,
            projectType,
          })
        : await invoke('install_curseforge_mod', {
            instanceId: instance.id,
            downloadUrl: row.download_url,
            fileName: row.file_name,
            sha1: row.sha1 || null,
          });
      installedNames = [...installedNames, name.toLowerCase()];
      toast(t(isPack ? 'packs-downloaded' : 'curseforge-installed', { name }), 'success');
      oninstalled?.(name);
    } catch (e) {
      toast(String(e), 'error');
    } finally {
      cfInstalling = false;
    }
  }

  function openFallbackBrowser() {
    const url = fallbackTarget?.website_url;
    if (url) invoke('open_external_url', { url }).catch(() => {});
  }

  function openMarkdownUrl(url) {
    if (url) invoke('open_external_url', { url }).catch(() => {});
  }

  async function importFallbackJar() {
    try {
      const dialog = window.__TAURI__?.dialog;
      if (!dialog) {
        toast(t('status-file-picker-unavailable'), 'warning');
        return;
      }
      const path = await dialog.open({
        multiple: false,
        filters: [{ name: 'Minecraft mod', extensions: ['jar'] }],
      });
      if (!path) return;
      await invoke('import_mod', { instanceId: instance.id, jarPath: path });
      const name = String(path).split(/[\\/]/).pop();
      installedNames = [...installedNames, name.toLowerCase()];
      toast(t('curseforge-imported', { name }), 'success');
      fallbackTarget = null;
    } catch (e) {
      toast(String(e), 'error');
    }
  }

  // ---- pack install (resourcepack / shader zip, no deps) ----
  let packInstalling = $state(false);

  async function confirmIncompatible(compatible) {
    if (compatible === false) {
      return await confirmAlert({
        title: t('mod-incompatible-title'),
        message: t('mod-incompatible-confirm'),
        confirmLabel: t('mod-install-anyway'),
        cancelLabel: t('common-cancel'),
      });
    }
    return true;
  }

async function installPack(row) {
    if (!(await confirmIncompatible(row?.compatible))) return;
    packInstalling = true;
    try {
      const name = await invoke('download_modrinth_pack', {
        instanceId: instance.id,
        projectId: idStr(row.project_id),
        gameVersion: instance.minecraft_version,
        projectType,
      });
      installedNames = [...installedNames, name.toLowerCase()];
      toast(t('packs-downloaded', { name }), 'success');
      oninstalled?.(name);
    } catch (e) {
      toast(String(e), 'error');
    } finally {
      packInstalling = false;
    }
  }

  function inQueue(projectId) {
    const id = idStr(projectId);
    return queue.some((q) => q.project_id === id);
  }

  // stages the selected mod (with its pinned version) without leaving the view
  async function toggleQueue() {
    if (!selected) return;
    const id = idStr(selected.project_id);
    if (inQueue(id)) {
      queue = queue.filter((q) => q.project_id !== id);
    } else {
      if (!(await confirmIncompatible(selected.compatible))) return;
      queue = [
        ...queue,
        {
          project_id: id,
          title: selected.title,
          version_id: versionPicked ? String(versionPicked) : null,
          platform: platformOf(),
        },
      ];
    }
  }

  // row checkbox: stages the hit with the latest compatible version
  async function toggleQueueRow(row) {
    const id = idStr(row.project_id);
    if (inQueue(id)) {
      queue = queue.filter((q) => q.project_id !== id);
    } else {
      if (!(await confirmIncompatible(row?.compatible))) return;
      queue = [...queue, { project_id: id, title: row.title, version_id: null, platform: platformOf() }];
    }
  }

  function openReview() {
    if (queue.length) reviewOpen = true;
  }

  onMount(() => {
    const closer = pushOverlay(() => onclose?.());
    // installed badges: mods list for mods, pack list for packs; worlds are
    // refreshed by the parent after install.
    if (isWorld) {
      // no badge source
    } else if (isPack) {
      invoke('list_instance_packs', { instanceId: instance.id, projectType })
        .then((files) => (installedNames = files.map((f) => f.name.toLowerCase())))
        .catch(() => {});
    } else {
      invoke('list_instance_mods', { instanceId: instance.id })
        .then((mods) => (installedNames = mods.map((m) => m.filename.toLowerCase())))
        .catch(() => {});
    }
    invoke('get_curseforge_api_key')
      .then((key) => (hasCfKey = !!String(key ?? '').trim()))
      .catch(() => {});
    invoke('modgrade_malware_feed')
      .then((res) => {
        const map = new Map();
        for (const p of res?.feed?.projects ?? []) {
          if (!p?.confirmed) continue;
          const mrMalware =
            p?.platforms?.modrinth?.has_malware === true ||
            (Array.isArray(p?.malware_platforms) &&
              p.malware_platforms.some((m) => String(m).toLowerCase() === 'modrinth'));
          if (!mrMalware) continue;
          const url = String(p.url || 'https://modgrade.com');
          for (const key of [p?.platforms?.modrinth?.id, p?.id, p?.slug]) {
            const norm = String(key ?? '').trim().toLowerCase();
            if (norm) map.set(norm, url);
          }
        }
        malwareFeedUrls = map;
      })
      .catch(() => {});
    return () => popOverlay(closer);
  });
</script>

<div
  role="presentation"
  class="fixed inset-0 z-50 flex items-center justify-center bg-black/70 p-4"
  onclick={(e) => {
    if (e.target === e.currentTarget) onclose?.();
  }}
>
  <div
    class="flex h-[720px] w-[1180px] max-w-[95vw] flex-col overflow-hidden rounded-xl border border-(--border-1) bg-(--bg-2) shadow-2xl"
  >
    <!-- header -->
    <div class="flex items-center justify-between border-b border-(--border-1) px-4 py-3">
      <div class="min-w-0">
        <h3 class="text-(--step-heading) font-semibold text-(--fg-1)">
          {isWorld ? t('worlds-browse-curseforge') : t('modrinth-title')}
        </h3>
        <p class="truncate text-(--step-meta) text-(--fg-2)">
          {isWorld
            ? t('browse-worlds-subtitle', {
                instance: instance.name,
                version: instance.minecraft_version,
              })
            : t('modrinth-subtitle', {
                instance: instance.name,
                version: instance.minecraft_version,
                loader: loaderTag ? ` · ${loaderTag[0].toUpperCase() + loaderTag.slice(1)}` : '',
              })}
        </p>
      </div>
      <button class="text-(--fg-2) hover:text-(--fg-1)" onclick={() => onclose?.()}>✕</button>
    </div>

    <!-- body: 4-zone horizontal flex -->
    <div class="flex min-h-0 flex-1 overflow-hidden">
      <!-- 1. platform rail -->
      <aside class="flex w-36 shrink-0 flex-col justify-between border-r border-(--border-1) bg-(--bg-1) p-2">
        <div class="flex flex-col gap-1">
        {#if !isWorld}
          <button
            class="rounded px-3 py-2 text-left text-(--step-card) font-medium {source === 'modrinth'
              ? 'bg-(--accent-1) text-(--on-accent)'
              : 'text-(--fg-1) hover:bg-(--bg-2)'}"
            aria-pressed={source === 'modrinth'}
            onclick={() => switchSource('modrinth')}
          >
            {t('platform-modrinth')}
          </button>
        {/if}
          <button
            class="rounded px-3 py-2 text-left text-(--step-card) font-medium {source === 'curseforge'
              ? 'bg-(--accent-1) text-(--on-accent)'
              : 'text-(--fg-1) hover:bg-(--bg-2)'}"
            aria-pressed={source === 'curseforge'}
            onclick={() => switchSource('curseforge')}
          >
            {t('platform-curseforge')}
          </button>
        </div>
        <!-- Modgrade attribution pinned to the bottom of the platform rail -->
        <div class="mt-2 border-t border-(--border-1) pt-2 text-[10px] text-(--text-muted)">
          {t('security-attribution')}
          <a class="mt-1 block text-(--accent) hover:underline" href="https://modgrade.com" target="_blank" rel="noreferrer" onclick={(e)=>{e.preventDefault(); invoke('open_external_url',{url:'https://modgrade.com'}).catch(()=>{});}}>Modgrade</a>
        </div>
      </aside>

      <!-- main column: top bar / split body / footer -->
      <section class="flex min-w-0 flex-1 flex-col">
        <!-- top bar: filter toggle + search -->
        <div class="flex items-center gap-2 border-b border-(--border-1) p-3">
          {#if isWorld}
            <button
              class="shrink-0 rounded border px-2.5 py-1.5 text-(--step-body) {onlyDownloadable
                ? 'border-(--accent-1) text-(--fg-1)'
                : 'border-(--border-1) text-(--fg-2) hover:text-(--fg-1)'}"
              aria-pressed={onlyDownloadable}
              onclick={() => (onlyDownloadable = !onlyDownloadable)}
            >
              {t('browse-worlds-filter')}
            </button>
          {:else if source === 'modrinth' && !isPack}
            <button
              class="shrink-0 rounded border px-2.5 py-1.5 text-(--step-body) {showFilters
                ? 'border-(--accent-1) text-(--fg-1)'
                : 'border-(--border-1) text-(--fg-2) hover:text-(--fg-1)'}"
              aria-pressed={showFilters}
              onclick={() => (showFilters = !showFilters)}
            >
              {t('modrinth-filters')}
            </button>
          {/if}
          {#if !isWorld}
            <label class="flex shrink-0 cursor-pointer items-center gap-1.5 rounded border border-(--border-1) px-2.5 py-1.5 text-(--step-body) text-(--fg-2) hover:text-(--fg-1)">
              <input
                type="checkbox"
                class="h-3.5 w-3.5 accent-(--accent-1)"
                bind:checked={showIncompatible}
                onchange={() => {
                  if (selected && !isWorld && source === 'modrinth') {
                    const row = selected;
                    selected = null;
                    void select(row);
                  }
                }}
              />
              {t('mod-show-incompatible')}
            </label>
          {/if}
          <input
            class="h-9 min-w-0 flex-1 rounded border border-(--border-1) bg-(--bg-3) px-3 text-(--step-card) text-(--fg-1) outline-none placeholder:text-(--fg-2) focus:border-(--accent-1)"
            placeholder={searchPlaceholder}
            bind:value={query}
          />
        </div>

        <!-- split body: filters / results / details -->
        <div class="flex min-h-0 flex-1">
          {#if showFilters && source === 'modrinth' && !isPack}
            <aside class="w-52 shrink-0 overflow-y-auto border-r border-(--border-1) p-3">
              <h4 class="text-(--step-caption) font-semibold uppercase tracking-wide text-(--fg-2)">
                {t('modrinth-categories')}
              </h4>
              <div class="mt-1.5 flex flex-col gap-1">
                {#each CATEGORIES as tag (tag)}
                  <label class="flex cursor-pointer items-center gap-2 text-(--step-body) capitalize">
                    <input
                      type="checkbox"
                      class="h-3.5 w-3.5 accent-(--accent-1)"
                      checked={categories.has(tag)}
                      onchange={() => toggleCategory(tag)}
                    />
                    <span>{t(`modrinth-category-${tag}`)}</span>
                  </label>
                {/each}
              </div>
            </aside>
          {/if}

          <!-- 3. results list -->
          <div class="min-w-0 flex-1 overflow-y-auto p-3">
            {#if searchError}
              <div class="rounded border border-rose-500/30 bg-rose-500/10 p-3 text-(--step-body) text-rose-400">
                {searchError}
              </div>
            {/if}
            {#if source === 'curseforge' && !hasCfKey}
              <div class="p-6 text-center text-(--step-body) text-(--fg-2)">
                <p class="mt-3">{t('curseforge-key-required')}</p>
                <p class="mt-1.5 text-(--step-meta)">{t('curseforge-key-hint')}</p>
              </div>
            {:else if results && results.length > 0 && visibleResults.length === 0}
              <div class="p-6 text-center text-(--step-body) text-(--fg-2)">
                {t('browse-worlds-no-downloadable')}
              </div>
            {:else if !visibleResults}
              <div class="p-6 text-center text-(--step-body) text-(--fg-2)">
                {searching
                  ? t(isWorld ? 'browse-worlds-searching' : 'modrinth-searching')
                  : t('modrinth-type-to-search')}
              </div>
            {:else if visibleResults.length === 0 && !searching}
              <div class="p-6 text-center text-(--step-body) text-(--fg-2)">
                {t('modrinth-no-results', {
                  version: instance.minecraft_version,
                  loader: loaderTag ? ` + ${loaderTag}` : '',
                  query: query.trim(),
                })}
              </div>
            {:else}
              <div class="flex flex-col gap-1.5">
                {#each visibleResults as row (row.project_id)}
                  {@const sec = rowSecurity(row)}
                  <div
                    role="button"
                    tabindex="0"
                    class="flex items-center gap-3 rounded border px-3 py-2 text-left {selected?.project_id ===
                    row.project_id
                      ? 'border-(--accent-1) bg-(--brand-tint)'
                      : 'border-(--border-1) bg-(--bg-3) hover:border-(--accent-1)/60'} {row.compatible === false ? 'opacity-50' : ''}"
                    onclick={() => select(row)}
                    onkeydown={(e) => {
                      if (e.key === 'Enter' || e.key === ' ') {
                        e.preventDefault();
                        select(row);
                      }
                    }}
                  >
                    {#if !isPack && !isWorld}
                      <input
                        type="checkbox"
                        class="h-4 w-4 shrink-0 accent-(--accent-1)"
                        checked={inQueue(row.project_id)}
                        onchange={() => toggleQueueRow(row)}
                        onclick={(e) => e.stopPropagation()}
                      />
                    {/if}
                    <img
                      src={iconSrc(row)}
                      alt=""
                      draggable="false"
                      class="h-9 w-9 shrink-0 rounded object-cover"
                      onerror={(e) => {
                        if (!e.currentTarget.dataset.f) {
                          e.currentTarget.dataset.f = '1';
                          e.currentTarget.src = '/logo.png';
                        }
                      }}
                    />
                    <span class="min-w-0 flex-1">
                      <span class="flex items-center gap-2">
                        <span class="truncate text-(--step-card) font-medium text-(--fg-1)" title={row.title}>
                          {row.title}
                        </span>
                        <SecurityBadge
                          status={sec.status}
                          reason={sec.reason ?? ''}
                          modgradeUrl={sec.modgrade_url ?? 'https://modgrade.com'}
                          modrinthVerified={sec.modrinth_verified ?? false}
                          compact={true}
                        />
                        {#if looksInstalled(row)}
                          <span
                            class="shrink-0 rounded bg-green-500/15 px-1.5 py-0.5 text-[9px] font-semibold uppercase tracking-wide text-green-500"
                            >{t('modrinth-installed')}</span
                          >
                        {/if}
                        {#if row.compatible === false}
                          <span
                            class="shrink-0 rounded bg-amber-500/15 px-1.5 py-0.5 text-[9px] font-semibold uppercase tracking-wide text-amber-500"
                            >{t('mod-incompatible')}</span
                          >
                        {/if}
                        {#if source === 'curseforge' && !row.download_url}
                          <span
                            class="shrink-0 rounded bg-amber-500/15 px-1.5 py-0.5 text-[9px] font-semibold uppercase tracking-wide text-amber-500"
                            >{t('curseforge-blocked')}</span
                          >
                        {/if}
                        {#if inQueue(row.project_id)}
                          <span
                            class="shrink-0 rounded bg-(--accent-1)/15 px-1.5 py-0.5 text-[9px] font-semibold uppercase tracking-wide text-(--accent-1)"
                            >{t('modrinth-queued')}</span
                          >
                        {/if}
                      </span>
                      <span class="block truncate text-(--step-meta) text-(--fg-2)" title={row.description}>
                        {row.description}
                      </span>
                      <span class="block truncate text-[10px] text-(--fg-2)">
                        {t('modrinth-by', {
                          author: row.author || t('modrinth-unknown-author'),
                          downloads: fmtDownloads(row.downloads),
                        })}
                      </span>
                    </span>
                  </div>
                {/each}
              </div>
            {/if}
          </div>

          <!-- 4. right inspector pane -->
          <aside class="flex w-80 shrink-0 flex-col overflow-y-auto border-l border-(--border-1) p-4">
            {#if !selected}
              <div class="flex h-full flex-col items-center justify-center p-6 text-center text-(--step-body) text-(--fg-2)">
                <LauncherIcon name={isWorld ? 'worlds' : 'modrinth'} size={28} />
                <p class="mt-3">{isWorld ? t('browse-worlds-select') : t('modrinth-select')}</p>
              </div>
            {:else}
              <div class="flex items-start gap-3 border-b border-(--border-1) p-3">
                <img
                  src={iconSrc(selected)}
                  alt=""
                  draggable="false"
                  class="h-12 w-12 shrink-0 rounded object-cover"
                  onerror={(e) => {
                    if (!e.currentTarget.dataset.f) {
                      e.currentTarget.dataset.f = '1';
                      e.currentTarget.src = '/logo.png';
                    }
                  }}
                />
                <div class="min-w-0 flex-1">
                  <div class="truncate text-(--step-card) font-semibold text-(--fg-1)" title={selected.title}>
                    {selected.title}
                  </div>
                  <div class="truncate text-[10px] text-(--fg-2)">
                    {t('modrinth-by-author', { author: selected.author || t('modrinth-unknown-author') })}
                  </div>
                  <div class="text-[10px] text-(--fg-2)">
                    {t('modrinth-download-count', { downloads: fmtDownloads(selected.downloads) })}
                  </div>
                  <div class="mt-1">
                    <SecurityBadge
                      status={selectedSecurity.status}
                      reason={selectedSecurity.reason ?? ''}
                      modgradeUrl={selectedSecurity.modgrade_url ?? 'https://modgrade.com'}
                      modrinthVerified={selectedSecurity.modrinth_verified ?? false}
                      compact={false}
                    />
                  </div>
                </div>
              </div>

              {#if selected.screenshot_url}
                <div class="border-b border-(--border-1) p-3">
                  <img
                    src={selected.screenshot_url}
                    alt=""
                    draggable="false"
                    class="h-32 w-full rounded object-cover"
                    onerror={(e) => {
                      e.currentTarget.style.display = 'none';
                    }}
                  />
                </div>
              {/if}

              {#if isWorld}
                <div class="border-b border-(--border-1) p-3">
                  <label
                    class="text-(--step-caption) font-semibold uppercase tracking-wide text-(--fg-2)"
                    for="world-file">{t('browse-worlds-file-version')}</label
                  >
                  {#if worldFilesLoading}
                    <div class="mt-1 flex h-8 items-center rounded border border-(--border-1) bg-(--bg-3) px-2.5 text-(--step-meta) text-(--fg-2)">
                      {t('browse-worlds-files-loading')}
                    </div>
                  {:else if worldFiles.length}
                    <select
                      id="world-file"
                      class="mt-1 h-8 w-full rounded border border-(--border-1) bg-(--bg-3) px-2 text-(--step-body) text-(--fg-1) outline-none focus:border-(--accent-1)"
                      bind:value={worldFileId}
                    >
                      {#each worldFiles as file (file.file_id)}
                        <option value={String(file.file_id)}>
                          {file.display_name || file.file_name}{file.download_url
                            ? ''
                            : ` - ${t('browse-worlds-blocked-file')}`}
                        </option>
                      {/each}
                    </select>
                    {#if selectedWorldFile}
                      <div class="mt-1 text-[10px] text-(--fg-2)">
                        {selectedWorldFile.game_versions.length
                          ? t('browse-worlds-file-meta', {
                              versions: selectedWorldFile.game_versions.join(', '),
                              date: selectedWorldFile.file_date.slice(0, 10),
                            })
                          : selectedWorldFile.file_date.slice(0, 10)}
                      </div>
                    {/if}
                  {:else}
                    <div class="mt-1 h-8 rounded border border-(--border-1) bg-(--bg-3) px-2.5 text-(--step-meta) leading-8 text-(--fg-2)">
                      {t('browse-worlds-files-empty')}
                    </div>
                  {/if}
                  {#if worldFilesError}
                    <p class="mt-2 text-[11px] text-rose-400">{worldFilesError}</p>
                  {/if}
                  <button
                    class="mt-2 flex w-full items-center justify-center gap-1.5 rounded bg-(--accent-1) px-4 py-1.5 text-(--step-body) font-medium text-(--on-accent) hover:bg-(--accent-1-hover) disabled:opacity-40"
                    disabled={worldInstalling}
                    title={t('browse-worlds-download-install')}
                    onclick={installWorld}
                  >
                    <LauncherIcon name="download" size={13} />
                    {t('browse-worlds-download-install')}
                  </button>
                  {#if worldProgress}
                    <div class="mt-2">
                      <ProgressBar
                        label={worldProgress.label ?? ''}
                        percent={worldProgress.percent ?? null}
                        indeterminate={worldProgress.indeterminate ?? true}
                        stage={stageLabel(worldProgress.stage)}
                        detail={worldProgress.detail ?? ''}
                      />
                    </div>
                  {/if}
                </div>
              {:else if source === 'curseforge'}
                <div class="border-b border-(--border-1) p-3">
                  <button
                    class="flex w-full items-center justify-center gap-1.5 rounded bg-(--accent-1) px-4 py-1.5 text-(--step-body) font-medium text-(--on-accent) hover:bg-(--accent-1-hover) disabled:opacity-40"
                    disabled={cfInstalling}
                    title={isPack ? t('packs-download-title') : t('curseforge-install')}
                    onclick={() => installCurse(selected)}
                  >
                    <LauncherIcon name="download" size={13} />
                    {isPack ? t('packs-download') : t('curseforge-install')}
                  </button>
                </div>
              {:else}
                <div class="border-b border-(--border-1) p-3">
                  <label
                    class="text-(--step-caption) font-semibold uppercase tracking-wide text-(--fg-2)"
                    for="mods-version">{t('modrinth-selected-version')}</label
                  >
                  {#if detailsLoading}
                    <div class="mt-1 flex h-8 items-center rounded border border-(--border-1) bg-(--bg-3) px-2.5 text-(--step-meta) text-(--fg-2)">
                      {t('modrinth-loading-versions')}
                    </div>
                  {:else if details?.versions?.length}
                    <select
                      id="mods-version"
                      class="mt-1 h-8 w-full rounded border border-(--border-1) bg-(--bg-3) px-2 text-(--step-body) text-(--fg-1) outline-none focus:border-(--accent-1)"
                      bind:value={versionPicked}
                    >
                      <option value="">{t('modrinth-latest', { version: details.versions[0]?.version })}</option>
                      {#each details.versions as v (v.id)}
                        <option value={v.id} class={v.compatible === false ? 'opacity-50' : ''}>
                          {v.version}{v.version_type && v.version_type !== 'release' ? ` (${v.version_type})` : ''}{v.compatible === false ? ` - ${t('mod-incompatible')}` : ''}
                        </option>
                      {/each}
                    </select>
                  {:else}
                    <div class="mt-1 h-8 rounded border border-(--border-1) bg-(--bg-3) px-2.5 text-(--step-meta) leading-8 text-(--fg-2)">
                      {t('modrinth-latest-compatible')}
                    </div>
                  {/if}
                  {#if isPack}
                    <button
                      class="mt-2 flex w-full items-center justify-center gap-1.5 rounded bg-(--accent-1) px-4 py-1.5 text-(--step-body) font-medium text-(--on-accent) hover:bg-(--accent-1-hover) disabled:opacity-40"
                      disabled={packInstalling}
                      title={t('packs-download-title')}
                      onclick={() => installPack(selected)}
                    >
                      <LauncherIcon name="download" size={13} /> {t('packs-download')}
                    </button>
                  {:else}
                    <button
                      class="mt-2 w-full rounded border px-4 py-1.5 text-(--step-body) font-medium disabled:opacity-40 {inQueue(
                        selected.project_id
                      )
                        ? 'border-(--border-1) text-(--fg-1) hover:bg-(--bg-3)'
                        : 'border-(--accent-1) text-(--accent-1) hover:bg-(--accent-1)/10'}"
                      onclick={toggleQueue}
                    >
                      {inQueue(selected.project_id)
                        ? t('modrinth-remove-from-queue')
                        : t('modrinth-select-for-download')}
                    </button>
                  {/if}
                </div>
              {/if}

              <div class="min-h-0 flex-1 overflow-y-auto p-3">
                <MarkdownDescription
                  source={selected.description}
                  compact
                  className="text-(--step-body) text-(--fg-2)"
                  onopen={openMarkdownUrl}
                />
                {#if isWorld && selected.website_url}
                  <button
                    class="mt-2 rounded border border-(--border-1) px-3 py-1.5 text-(--step-meta) text-(--fg-1) hover:bg-(--bg-3)"
                    onclick={() => invoke('open_external_url', { url: selected.website_url })}
                  >
                    {t('browse-worlds-open-page')}
                  </button>
                {/if}
                {#if detailsError}
                  <p class="mt-2 text-[11px] text-rose-400">{detailsError}</p>
                {/if}
                {#if details?.body}
                  <MarkdownDescription
                    source={details.body}
                    className="mt-2 text-(--step-meta) text-(--fg-2)"
                    onopen={openMarkdownUrl}
                  />
                {/if}
              </div>
            {/if}
          </aside>
        </div>

        <!-- footer: sort left; review + cancel right -->
        <div class="flex shrink-0 items-center justify-between gap-2 border-t border-(--border-1) bg-(--bg-1) px-3 py-2.5">
          {#if source === 'modrinth'}
            <label class="flex items-center gap-2 text-(--step-meta) text-(--fg-2)">
              {t('modrinth-sort')}
              <select
                class="h-8 w-[150px] rounded border border-(--border-1) bg-(--bg-3) px-2 text-(--step-body) text-(--fg-1) outline-none focus:border-(--accent-1)"
                bind:value={sort}
              >
                {#each SORTS as s (s)}
                  <option value={s}>{t(`modrinth-sort-${s}`)}</option>
                {/each}
              </select>
            </label>
          {/if}
          <div class="ml-auto flex items-center gap-2">
            <button
              class="rounded border border-(--border-1) px-3 py-1.5 text-(--step-body) text-(--fg-1) hover:bg-(--bg-3) disabled:opacity-40"
              disabled={modgradeBusy || !(visibleResults?.length)}
              title={t('security-modgrade-lookup-title')}
              onclick={lookupModgradeVisible}
            >
              {modgradeBusy ? t('security-modgrade-looking-up') : t('security-modgrade-lookup')}
            </button>
            {#if !isPack && !isWorld}
              <span class="text-(--step-body) text-(--fg-2)">
                {queue.length === 0
                  ? t('modrinth-no-mods')
                  : t('modrinth-selected', { count: queue.length })}
              </span>
              <button
                class="rounded px-3 py-1.5 text-(--step-body) text-(--fg-2) hover:bg-(--bg-3) hover:text-(--fg-1) disabled:opacity-40"
                disabled={!queue.length}
                onclick={() => (queue = [])}
              >
                {t('modrinth-clear')}
              </button>
              <button
                class="flex items-center gap-1.5 rounded bg-(--accent-1) px-4 py-1.5 text-(--step-body) font-medium text-(--on-accent) hover:bg-(--accent-1-hover) disabled:opacity-40"
                disabled={!queue.length}
                title={t('modrinth-review-title')}
                onclick={openReview}
              >
                <LauncherIcon name="download" size={13} /> {t('modrinth-review')}
              </button>
            {/if}
            <button
              class="rounded border border-(--border-1) px-3 py-1.5 text-(--step-body) text-(--fg-1) hover:bg-(--bg-3)"
              onclick={() => onclose?.()}
            >
              {t('common-cancel')}
            </button>
          </div>
        </div>
      </section>
    </div>
  </div>
</div>

{#if reviewOpen}
  <ModDownloadReviewModal
    {instance}
    items={queue}
    onclose={() => (reviewOpen = false)}
    ondownloaded={(names) => {
      reviewOpen = false;
      queue = [];
      oninstalled?.(names);
    }}
  />
{/if}

{#if fallbackTarget}
  <div
    role="presentation"
    class="fixed inset-0 z-[60] flex items-center justify-center"
    style="background: var(--scrim)"
    onclick={(e) => {
      if (e.target === e.currentTarget) fallbackTarget = null;
    }}
  >
    <div class="w-[460px] max-w-[90vw] rounded-lg border border-(--border-1) bg-(--bg-2) p-5 shadow-2xl">
      <h4 class="text-(--step-heading) font-semibold text-(--fg-1)">
        {t('curseforge-fallback-title')}
      </h4>
      <p class="mt-2 text-(--step-body) text-(--fg-2)">
        {isWorld
          ? t('browse-worlds-blocked-fallback')
          : t('curseforge-fallback-desc', { name: fallbackTarget.title })}
      </p>
      <div class="mt-4 flex justify-end gap-2">
        <button
          class="rounded px-3 py-1.5 text-(--step-body) text-(--fg-2) hover:bg-(--bg-3) hover:text-(--fg-1)"
          onclick={() => (fallbackTarget = null)}
        >
          {t('common-cancel')}
        </button>
        <button
          class="rounded border border-(--border-1) px-3 py-1.5 text-(--step-body) text-(--fg-1) hover:bg-(--bg-3)"
          onclick={openFallbackBrowser}
        >
          {isWorld ? t('browse-worlds-open-page') : t('curseforge-open-browser')}
        </button>
        {#if !isWorld}
          <button
            class="flex items-center gap-1.5 rounded bg-(--accent-1) px-4 py-1.5 text-(--step-body) font-medium text-(--on-accent) hover:bg-(--accent-1-hover)"
            onclick={importFallbackJar}
          >
            {t('curseforge-import-jar')}
          </button>
        {/if}
      </div>
    </div>
  </div>
{/if}

