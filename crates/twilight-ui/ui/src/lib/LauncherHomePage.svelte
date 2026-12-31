<script>
  // Launcher mode Home: a clean, ad-free dashboard in the spirit of the
  // Modrinth App home surface. Everything is fetched on demand and styled
  // exclusively with Twilight OpenDesign tokens — no sponsored rows, no
  // tracking, no sponsored servers. Recent instances come from the local
  // library; the Discover feed uses the existing Modrinth search command.
  import { onMount } from 'svelte';
  import LauncherIcon from './LauncherIcon.svelte';
  import Twemoji from './Twemoji.svelte';
  import { iconKeyAsset } from './twemoji.js';
  import { t, formatDate } from './i18n.svelte.ts';
  import { toast } from './alerts.svelte.js';

  let {
    username = '',
    instances = [],
    storage = null,
    gameRunning = false,
    statusText = '',
    onlaunch,
    onopenfolder,
    onopeninstances,
    onopenservers,
    onopenfolders,
    onopensettings,
    oninstallmodpack,
    onopenurl,
  } = $props();

  function invoke(cmd, args) {
    const core = window.__TAURI__?.core;
    if (!core) return Promise.reject(new Error('Tauri backend unavailable in this preview.'));
    return core.invoke(cmd, args);
  }

  // ---- welcome / quick resume ----
  const recent = $derived(
    [...instances]
      .sort((a, b) => (b.last_played ?? 0) - (a.last_played ?? 0))
      .slice(0, 4),
  );
  const resume = $derived(recent.find((i) => (i.last_played ?? 0) > 0) ?? instances[0] ?? null);

  function playtime(seconds) {
    const minutes = Math.round((seconds ?? 0) / 60);
    if (!minutes) return t('home-never-played');
    if (minutes < 60) return t('home-playtime-minutes', { count: minutes });
    return t('home-playtime-hours', { count: (minutes / 60).toFixed(1) });
  }

  // ---- launch split-button (mode + profiler) ----
  let launchMenuOpen = $state(false);
  let activeProfiler = $state('none');
  let profilerBusy = $state(false);
  const PROFILERS = ['none', 'generic', 'jprofiler', 'visualvm'];

  onMount(async () => {
    try {
      const prefs = await invoke('get_profiler_prefs');
      activeProfiler = prefs?.profiler ?? 'none';
    } catch {
      activeProfiler = 'none';
    }
  });

  function launchWith(inst, mode) {
    launchMenuOpen = false;
    if (inst) onlaunch?.(inst.id, null, null, mode);
  }

  function profilerLabel(name) {
    if (name === 'generic') return t('profiler-generic');
    if (name === 'jprofiler') return t('profiler-jprofiler');
    if (name === 'visualvm') return t('profiler-visualvm');
    return t('profiler-none');
  }

  async function chooseProfiler(name) {
    if (profilerBusy) return;
    profilerBusy = true;
    try {
      await invoke('set_launch_profiler', { profiler: name });
      activeProfiler = name;
      toast(t('launch-profiler-set', { name: profilerLabel(name) }), 'success');
    } catch (e) {
      toast(String(e), 'error');
    } finally {
      profilerBusy = false;
    }
  }

  function instanceIcon(inst) {
    const bundled = iconKeyAsset(inst.icon_key);
    if (bundled) return bundled;
    const convert = window.__TAURI__?.core?.convertFileSrc;
    return inst.icon_path && convert ? convert(inst.icon_path) : '/logo.png';
  }

  function loaderPill(inst) {
    switch (inst.loader_type) {
      case 'Fabric':
      case 'Quilt':
        return 'bg-(--accent)/15 text-(--accent)';
      case 'Forge':
      case 'NeoForge':
      case 'Ornithe':
      case 'Horizon':
        return 'bg-(--accent-star)/15 text-(--accent-star)';
      default:
        return 'bg-(--bg-subtle) text-(--text-muted)';
    }
  }

  function openInstanceFolder(inst) {
    if (!storage) return;
    onopenfolder?.([storage.instances_dir.replace(/\\/g, '/'), inst.id].join('/'));
  }

  // ---- Discover on Modrinth (on demand, offline-safe) ----
  let filter = $state('mod');
  let retry = $state(0);
  let feed = $state([]);
  let feedLoading = $state(false);
  let feedError = $state('');
  let feedSeq = 0;

  function loadFeed() {
    const token = ++feedSeq;
    feedLoading = true;
    feedError = '';
    feed = [];
    const kind = filter;
    invoke('search_modrinth_mods', {
      query: '',
      gameVersion: '',
      loader: '',
      categories: [],
      index: 'updated',
      projectType: kind,
    })
      .then((rows) => {
        if (token !== feedSeq) return;
        feed = (rows ?? []).slice(0, 6);
        feedLoading = false;
      })
      .catch((e) => {
        if (token !== feedSeq) return;
        feedError = String(e) || t('home-discover-offline');
        feedLoading = false;
      });
  }

  $effect(() => {
    filter;
    retry;
    loadFeed();
  });

  async function installProject(row) {
    if (filter === 'modpack') {
      // The dedicated install modal owns modpack URL/path entry.
      oninstallmodpack?.();
      return;
    }
    if (!resume) {
      toast(t('home-need-instance'), 'info');
      onopeninstances?.();
      return;
    }
    try {
      await invoke('install_modrinth_mod', {
        instanceId: resume.id,
        projectId: row.project_id,
        gameVersion: resume.minecraft_version,
        loader: String(resume.loader_type ?? '').toLowerCase(),
      });
      toast(t('home-installed', { name: row.title }), 'success');
    } catch (e) {
      toast(String(e), 'error');
    }
  }

  // ---- system snapshot ----
  let casStats = $state(null);
  $effect(() => {
    invoke('get_cas_stats')
      .then((stats) => (casStats = stats))
      .catch(() => (casStats = null));
  });

  function formatBytes(bytes) {
    const value = Number(bytes ?? 0);
    if (!value) return '0 B';
    const units = ['B', 'KB', 'MB', 'GB', 'TB'];
    const i = Math.min(Math.floor(Math.log(value) / Math.log(1024)), units.length - 1);
    return `${(value / 1024 ** i).toFixed(i ? 1 : 0)} ${units[i]}`;
  }
</script>

<div class="mx-auto flex w-full max-w-5xl flex-col gap-6">
  <!-- Welcome / quick resume -->
  <section class="relative overflow-hidden rounded-lg border border-(--border) bg-(--bg-surface) p-5">
    <div class="absolute -top-16 -right-16 h-48 w-48 rounded-full bg-(--accent)/10 blur-2xl" aria-hidden="true"></div>
    <div class="relative flex flex-wrap items-center justify-between gap-4">
      <div class="min-w-0">
        <p class="text-[11px] font-semibold uppercase tracking-widest text-(--accent)">{t('home-eyebrow')}</p>
        <h1 class="mt-1 truncate text-xl font-semibold">
          {username ? t('home-welcome', { name: username }) : t('home-welcome-guest')}
        </h1>
        <p class="mt-1 truncate text-[12px] text-(--text-muted)">
          {resume ? t('home-resume-hint', { name: resume.name }) : t('home-resume-empty')}
        </p>
      </div>
      <div class="relative flex shrink-0">
        <button
          class="flex items-center gap-2 rounded-l bg-(--accent) px-4 py-2.5 text-[12px] font-semibold text-(--on-accent) hover:bg-(--accent-hover) disabled:opacity-40"
          disabled={!resume || gameRunning}
          title={t('home-resume-title')}
          onclick={() => resume && launchWith(resume, 'normal')}
        >
          <LauncherIcon name="launch" size={14} /> {t('home-resume')}
        </button>
        <button
          class="rounded-r bg-(--accent) px-2.5 py-2.5 text-[11px] text-(--on-accent) hover:bg-(--accent-hover) disabled:opacity-40"
          disabled={!resume || gameRunning}
          aria-label={t('launch-options-menu')}
          title={t('launch-options-menu')}
          onclick={() => (launchMenuOpen = !launchMenuOpen)}
        >
          ▾
        </button>
        {#if launchMenuOpen}
          <div
            class="absolute top-full right-0 z-30 mt-1 w-full min-w-[220px] rounded border border-(--border) bg-(--bg-surface) p-1 shadow-xl"
            role="menu"
          >
            <button
              type="button"
              role="menuitem"
              class="block w-full rounded px-2.5 py-1.5 text-left text-[12px] hover:bg-(--bg-subtle)"
              disabled={gameRunning}
              onclick={() => launchWith(resume, 'normal')}
            >
              {t('action-launch')}
            </button>
            <button
              type="button"
              role="menuitem"
              class="block w-full rounded px-2.5 py-1.5 text-left text-[12px] hover:bg-(--bg-subtle)"
              disabled={gameRunning}
              onclick={() => launchWith(resume, 'offline')}
            >
              {t('launch-offline')}
            </button>
            <button
              type="button"
              role="menuitem"
              class="block w-full rounded px-2.5 py-1.5 text-left text-[12px] hover:bg-(--bg-subtle)"
              disabled={gameRunning}
              onclick={() => launchWith(resume, 'demo')}
            >
              {t('launch-demo')}
            </button>
            <div class="my-1 border-t border-(--border)"></div>
            <div class="px-2.5 py-1 text-[10px] font-semibold uppercase tracking-wide text-(--text-muted)">
              {t('launch-profiler-label')}
            </div>
            {#each PROFILERS as name (name)}
              <button
                type="button"
                role="menuitemradio"
                aria-checked={activeProfiler === name ? 'true' : 'false'}
                class="flex w-full items-center gap-2 rounded px-2.5 py-1.5 text-left text-[12px] hover:bg-(--bg-subtle)"
                disabled={profilerBusy}
                onclick={() => chooseProfiler(name)}
              >
                <span>{profilerLabel(name)}</span>
                {#if activeProfiler === name}
                  <span class="ml-auto text-(--accent)">✓</span>
                {/if}
              </button>
            {/each}
            <div class="my-1 border-t border-(--border)"></div>
            <button
              type="button"
              role="menuitem"
              class="block w-full rounded px-2.5 py-1.5 text-left text-[12px] text-(--text-muted) hover:bg-(--bg-subtle) hover:text-(--text-main)"
              onclick={() => {
                launchMenuOpen = false;
                (onopensettings ?? onopenfolders)?.();
              }}
            >
              {t('launch-profiler-configure')}
            </button>
          </div>
        {/if}
      </div>
    </div>
    {#if statusText}
      <p class="relative mt-2 text-[11px] text-(--text-muted)">{statusText}</p>
    {/if}
  </section>

  <!-- Jump back in -->
  <section>
    <div class="mb-3 flex items-center justify-between gap-3">
      <h2 class="text-[13px] font-semibold">{t('home-recent')}</h2>
      <button
        class="text-[11px] text-(--text-muted) hover:text-(--accent)"
        onclick={() => onopeninstances?.()}
      >
        {t('home-open-library')} →
      </button>
    </div>
    {#if recent.length && recent.some((i) => (i.last_played ?? 0) > 0)}
      <div class="grid gap-3 sm:grid-cols-2 lg:grid-cols-4">
        {#each recent as inst (inst.id)}
          <div class="flex min-w-0 flex-col gap-2 rounded border border-(--border) bg-(--bg-surface) p-3">
            <div class="flex min-w-0 items-center gap-2">
              <span class="flex h-9 w-9 shrink-0 items-center justify-center overflow-hidden rounded bg-(--accent)/15">
                <img
                  src={instanceIcon(inst)}
                  alt=""
                  draggable="false"
                  class="h-8 w-8 object-cover"
                  onerror={(e) => {
                    if (!e.currentTarget.dataset.f) {
                      e.currentTarget.dataset.f = '1';
                      e.currentTarget.src = '/logo.png';
                    }
                  }}
                />
              </span>
              <div class="min-w-0 flex-1">
                <p class="truncate text-[12px] font-medium" title={inst.name}>{inst.name}</p>
                <div class="mt-0.5 flex items-center gap-1">
                  <span class="rounded bg-(--accent)/15 px-1.5 py-0.5 text-[10px] text-(--accent)">{inst.minecraft_version}</span>
                  <span class="rounded px-1.5 py-0.5 text-[10px] uppercase tracking-wide {loaderPill(inst)}">{inst.loader_type}</span>
                </div>
              </div>
            </div>
            <p class="truncate text-[11px] text-(--text-muted)">
              {inst.last_played ? formatDate(inst.last_played * 1000) : t('home-never-played')}
              · {playtime(inst.total_time_played)}
            </p>
            <div class="mt-auto flex gap-2">
              <button
                class="flex flex-1 items-center justify-center gap-1 rounded bg-(--accent) px-2 py-1.5 text-[11px] font-medium text-(--on-accent) hover:bg-(--accent-hover) disabled:opacity-40"
                disabled={gameRunning}
                onclick={() => onlaunch?.(inst.id, null)}
              >
                <LauncherIcon name="launch" size={12} /> {t('home-play')}
              </button>
              <button
                class="flex items-center gap-1 rounded border border-(--border) px-2 py-1.5 text-[11px] text-(--text-muted) hover:text-(--text-main)"
                title={t('home-open-title')}
                onclick={() => openInstanceFolder(inst)}
              >
                <LauncherIcon name="folder" size={12} /> {t('home-open')}
              </button>
            </div>
          </div>
        {/each}
      </div>
    {:else}
      <div class="rounded border border-dashed border-(--border) bg-(--bg-surface) p-6 text-center text-[12px] text-(--text-muted)">
        {t('home-no-recent')}
      </div>
    {/if}
  </section>

  <!-- Discover on Modrinth -->
  <section class="rounded-lg border border-(--border) bg-(--bg-surface) p-5">
    <div class="flex flex-wrap items-center justify-between gap-3">
      <div class="min-w-0">
        <div class="flex items-center gap-2">
          <LauncherIcon name="modrinth" size={15} />
          <h2 class="text-[13px] font-semibold">{t('home-discover')}</h2>
        </div>
        <p class="mt-1 text-[11px] text-(--text-muted)">{t('home-discover-desc')}</p>
      </div>
      <div class="flex overflow-hidden rounded border border-(--border)" role="tablist">
        {#each [['mod', 'home-filter-mods'], ['modpack', 'home-filter-modpacks']] as [id, label]}
          <button
            class="px-3 py-1 text-[11px] font-semibold {filter === id
              ? 'bg-(--accent) text-(--on-accent)'
              : 'text-(--text-muted) hover:bg-(--bg-subtle) hover:text-(--text-main)'}"
            role="tab"
            aria-selected={filter === id}
            onclick={() => (filter = id)}
          >
            {t(label)}
          </button>
        {/each}
      </div>
    </div>

    {#if feedLoading}
      <p class="mt-4 text-[12px] text-(--text-muted)">{t('home-discover-loading')}</p>
    {:else if feedError}
      <div class="mt-4 flex flex-wrap items-center justify-between gap-3 rounded border border-(--border) bg-(--bg-subtle) px-3 py-4">
        <p class="text-[12px] text-(--text-muted)">{t('home-discover-offline')}</p>
        <button
          class="rounded border border-(--border) px-3 py-1.5 text-[11px] text-(--text-muted) hover:text-(--text-main)"
          onclick={() => (retry += 1)}
        >
          {t('home-retry')}
        </button>
      </div>
    {:else if feed.length}
      <div class="mt-4 grid gap-3 sm:grid-cols-2 lg:grid-cols-3">
        {#each feed as row (row.project_id)}
          <div class="flex min-w-0 items-start gap-2.5 rounded border border-(--border) bg-(--bg-subtle) p-3">
            {#if row.icon_url}
              <img
                src={row.icon_url}
                alt=""
                draggable="false"
                class="h-9 w-9 shrink-0 rounded object-cover"
                onerror={(e) => (e.currentTarget.style.visibility = 'hidden')}
              />
            {:else}
              <span class="flex h-9 w-9 shrink-0 items-center justify-center rounded bg-(--accent)/15">
                <Twemoji emoji="🧩" size={16} />
              </span>
            {/if}
            <div class="min-w-0 flex-1">
              <p class="truncate text-[12px] font-medium" title={row.title}>{row.title}</p>
              <p class="line-clamp-2 mt-0.5 text-[11px] leading-snug text-(--text-muted)">{row.description}</p>
              <div class="mt-2 flex items-center gap-2">
                <button
                  class="rounded bg-(--accent)/15 px-2 py-1 text-[10px] font-medium text-(--accent) hover:bg-(--accent)/25"
                  onclick={() => installProject(row)}
                >
                  {t('home-install')}
                </button>
                {#if onopenurl}
                  <button
                    class="text-[10px] text-(--text-muted) hover:text-(--text-main)"
                    onclick={() => onopenurl?.(`https://modrinth.com/${filter === 'mod' ? 'mod' : 'modpack'}/${row.project_id}`)}
                  >
                    {t('home-view-project')} →
                  </button>
                {/if}
              </div>
            </div>
          </div>
        {/each}
      </div>
    {:else}
      <p class="mt-4 text-[12px] text-(--text-muted)">{t('home-discover-empty')}</p>
    {/if}
  </section>

  <!-- System snapshot -->
  <section>
    <h2 class="mb-3 text-[13px] font-semibold">{t('home-system')}</h2>
    <div class="grid gap-3 sm:grid-cols-2">
      <button
        class="flex items-center gap-3 rounded border border-(--border) bg-(--bg-surface) p-4 text-left hover:border-(--accent)"
        onclick={() => onopenservers?.()}
      >
        <span class="flex h-9 w-9 shrink-0 items-center justify-center rounded bg-(--accent-star)/15 text-(--accent-star)">
          <LauncherIcon name="worlds" size={16} />
        </span>
        <span class="min-w-0">
          <span class="block text-[12px] font-medium">{t('home-servers-card')}</span>
          <span class="block text-[11px] text-(--text-muted)">{t('home-servers-card-desc')}</span>
        </span>
      </button>
      <button
        class="flex items-center gap-3 rounded border border-(--border) bg-(--bg-surface) p-4 text-left hover:border-(--accent)"
        onclick={() => onopenfolders?.()}
      >
        <span class="flex h-9 w-9 shrink-0 items-center justify-center rounded bg-(--accent)/15 text-(--accent)">
          <LauncherIcon name="folder" size={16} />
        </span>
        <span class="min-w-0">
          <span class="block text-[12px] font-medium">{t('home-cas-card')}</span>
          <span class="block text-[11px] text-(--text-muted)">
            {t('home-cas-card-desc', { size: formatBytes(casStats?.total_size_bytes ?? 0) })}
          </span>
        </span>
      </button>
    </div>
  </section>
</div>
