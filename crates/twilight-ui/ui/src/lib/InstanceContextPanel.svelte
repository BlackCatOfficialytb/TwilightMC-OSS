<script>
  import { onMount } from 'svelte';
  import { tauriInvoke } from './tauri';
  // Yardarm direction's right context panel: the selection surface. Shows
  // the selected instance's identity, path and actions in Prism's order,
  // plus a playtime/version footer. The parent owns selection; actions
  // bubble up as callbacks.
  import LauncherIcon from './LauncherIcon.svelte';
  import InstanceIconPicker from './InstanceIconPicker.svelte';
  import ExportModpackModal from './ExportModpackModal.svelte';
  import { iconKeyAsset } from './twemoji.js';
  import { t, formatDate, formatDuration } from './i18n.svelte.ts';
  import { toast } from './alerts.svelte.js';

  let {
    instance,
    storage = null,
    gameRunning = false,
    devMode = false,
    modsCount = null,
    groups = [],
    onlaunch,
    onkill,
    onedit,
    onchangegroup,
    onopenfolder,
    oncopy,
    onopensettings,
    ondelete,
    onshortcut,
    onrename,
    onclose,
  } = $props();

  let groupOpen = $state(false);
  let newGroup = $state('');
  let renaming = $state(false);
  let draftName = $state('');
  let iconPickerOpen = $state(false);
  let iconNotice = $state('');
  let launchMenuOpen = $state(false);
  let activeProfiler = $state('none');
  let profilerBusy = $state(false);
  let exportMenuOpen = $state(false);
  let exportModalFormat = $state(null);

  const PROFILERS = ['none', 'generic', 'jprofiler', 'visualvm'];

  onMount(async () => {
    try {
      const prefs = await tauriInvoke('get_profiler_prefs');
      activeProfiler = prefs?.profiler ?? 'none';
    } catch {
      activeProfiler = 'none';
    }
  });

  function launchWith(mode) {
    launchMenuOpen = false;
    onlaunch?.(mode);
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
      await tauriInvoke('set_launch_profiler', { profiler: name });
      activeProfiler = name;
      toast(t('launch-profiler-set', { name: profilerLabel(name) }), 'success');
    } catch (e) {
      toast(String(e), 'error');
    } finally {
      profilerBusy = false;
    }
  }

  function openExport(format) {
    exportMenuOpen = false;
    exportModalFormat = format;
  }

  function startRename() {
    draftName = instance.name;
    renaming = true;
  }

  function commitRename() {
    if (!renaming) return;
    const value = draftName.trim();
    renaming = false;
    if (value && value !== instance.name) onrename?.(value);
  }

  function cancelRename() {
    renaming = false;
  }

  // Loader pill treatment: cyan for the light modloaders, amber for the
  // native/heavy ones, slate for vanilla (mirrors InstanceCard).
  const loaderPill = $derived.by(() => {
    switch (instance.loader_type) {
      case 'Fabric':
      case 'Quilt':
        return 'bg-(--accent)/15 text-(--accent)';
      case 'Horizon':
      case 'Forge':
      case 'NeoForge':
        return 'bg-(--accent-star)/15 text-(--accent-star)';
      default:
        return 'bg-(--bg-subtle) text-(--text-muted)';
    }
  });

  // Absolute icon through the asset protocol, else the brand mark. Bundled
  // icon keys render directly from the public asset folders.
  function iconSrc() {
    const bundled = iconKeyAsset(instance.icon_key);
    if (bundled) return bundled;
    const convert = window.__TAURI__?.core?.convertFileSrc;
    return instance.icon_path && convert ? convert(instance.icon_path) : '/logo.png';
  }

  async function applyIconKey(key) {
    iconNotice = '';
    try {
      await tauriInvoke('set_instance_icon_key', {
        instanceId: instance.id,
        iconKey: key,
      });
      instance.icon_key = key;
      instance.icon_path = null;
    } catch (e) {
      iconNotice = String(e);
    }
  }

  async function applyCustomIcon() {
    iconNotice = '';
    const open = window.__TAURI__?.dialog?.open;
    if (!open) throw new Error(t('status-file-picker-unavailable'));
    const picked = await open({
      multiple: false,
      title: t('ctx-change-icon-title'),
      filters: [{ name: t('filter-images'), extensions: ['png', 'jpg', 'jpeg', 'webp', 'ico'] }],
    });
    if (!picked) return null;
    const path = await tauriInvoke('set_instance_icon', {
      instanceId: instance.id,
      imagePath: String(picked),
    });
    instance.icon_key = null;
    instance.icon_path = path;
    return path;
  }

  function instancePath() {
    if (!storage) return instance.id;
    return [storage.instances_dir.replace(/\\/g, '/'), instance.id].join('/');
  }

  async function copyValue(value, message) {
    try {
      await navigator.clipboard.writeText(value);
      toast(t(message), 'success');
    } catch (e) {
      toast(String(e), 'error');
    }
  }

  async function copyRawLaunchCommand(unredacted = false) {
    if (unredacted && !window.confirm(t('dev-unredacted-warning'))) return;
    try {
      const command = await tauriInvoke('get_raw_launch_command', {
        instanceId: instance.id,
        unredacted,
      });
      await copyValue(command, unredacted ? 'dev-copied-command-unredacted' : 'dev-copied-command');
    } catch (e) {
      toast(String(e), 'error');
    }
  }

  // i18n-ready: the whole sentence is one Fluent template with Intl-formatted
  // date and plural-selected duration pieces.
  const metaLine = $derived.by(() => {
    if (!instance.last_played) {
      return t('instance-meta-never', { version: instance.minecraft_version });
    }
    return t('instance-meta-played', {
      version: instance.minecraft_version,
      date: formatDate(instance.last_played * 1000),
      duration: formatDuration(instance.total_time_played),
    });
  });

  function pickGroup(value) {
    groupOpen = false;
    newGroup = '';
    onchangegroup?.(value.trim() ? value.trim() : null);
  }
</script>

<aside
  class="ctx-in flex w-[280px] shrink-0 flex-col overflow-y-auto border-l border-(--border) bg-(--bg-surface) p-3.5"
  aria-label={t('ctx-aria')}
>
  <div class="flex items-start justify-between gap-2">
    <button
      type="button"
      class="group/icon relative flex h-16 w-16 shrink-0 items-center justify-center overflow-hidden rounded-lg border border-transparent bg-(--accent)/15 transition-colors hover:border-(--accent) focus-visible:border-(--accent) focus-visible:outline-none"
      title={t('ctx-change-icon-title')}
      aria-label={t('ctx-change-icon-aria')}
      onclick={() => (iconPickerOpen = true)}
    >
      <img
        src={iconSrc()}
        alt=""
        draggable="false"
        class="h-14 w-14 object-cover"
        onerror={(e) => {
          if (!e.currentTarget.dataset.f) {
            e.currentTarget.dataset.f = '1';
            e.currentTarget.src = '/logo.png';
          }
        }}
      />
      <span
        class="absolute inset-0 flex items-center justify-center bg-black/55 text-[15px] text-white opacity-0 transition-opacity group-hover/icon:opacity-100"
        aria-hidden="true">✎</span
      >
    </button>
    <button
      type="button"
      class="rounded p-1 text-[13px] leading-none text-(--text-muted) transition-colors hover:bg-(--bg-subtle) hover:text-(--text-main) focus-visible:ring-1 focus-visible:ring-(--accent) focus-visible:outline-none"
      title={t('ctx-close-title')}
      aria-label={t('ctx-close-aria')}
      onclick={() => onclose?.()}
    >
      ✕
    </button>
  </div>
  {#if iconNotice}
    <p role="alert" class="mt-1.5 text-[10.5px] text-rose-400">{iconNotice}</p>
  {/if}
  <h3 class="mt-2.5 truncate text-[14px] font-semibold" title={instance.name}>
    {#if renaming}
      <input
        class="h-7 w-full rounded border border-(--accent) bg-(--bg-surface) px-2 text-[13px] font-medium outline-none"
        bind:value={draftName}
        aria-label={t('instance-name')}
        onkeydown={(e) => {
          if (e.key === 'Enter') commitRename();
          else if (e.key === 'Escape') cancelRename();
        }}
        onblur={commitRename}
      />
    {:else}
      <span class="group/name flex items-center gap-1">
        <span class="truncate">{instance.name}</span>
        <button
          type="button"
          class="shrink-0 rounded p-0.5 text-[10px] text-(--text-muted) opacity-0 transition-opacity hover:text-(--accent) focus-visible:opacity-100 group-hover/name:opacity-100"
          title={t('ctx-rename-title')}
          aria-label={t('ctx-rename-aria')}
          onclick={startRename}
        >
          ✎
        </button>
      </span>
    {/if}
  </h3>
  <div class="mt-1.5 flex flex-wrap gap-1.5">
    <span class="rounded bg-(--accent)/15 px-2 py-0.5 text-[10px] font-medium text-(--accent)">{instance.minecraft_version}</span>
    <span class="rounded px-2 py-0.5 text-[10px] font-medium uppercase tracking-wide {loaderPill}">{instance.loader_type}</span>
    {#if instance.group}
      <span class="rounded bg-(--bg-subtle) px-2 py-0.5 text-[10px] font-medium text-(--text-muted)" title={t('ctx-group')}>▤ {instance.group}</span>
    {/if}
  </div>
  <div class="mt-2 truncate font-mono text-[10px] text-(--text-muted)" title={instancePath()}>{instancePath()}</div>

  <div class="mt-3 flex flex-col gap-1.5">
    <div class="relative flex">
      <button
        class="flex flex-1 items-center justify-center gap-1.5 rounded-l bg-(--accent) px-3 py-2 text-[12px] font-medium text-(--on-accent) hover:bg-(--accent-hover) disabled:opacity-40"
        disabled={gameRunning}
        title={gameRunning ? t('ctx-launch-running') : t('ctx-launch-title', { name: instance.name })}
        onclick={() => launchWith('normal')}
      >
        <LauncherIcon name="launch" size={13} /> {t('action-launch')}
      </button>
      <button
        class="rounded-r bg-(--accent) px-2 py-2 text-[11px] text-(--on-accent) hover:bg-(--accent-hover) disabled:opacity-40"
        disabled={gameRunning}
        aria-label={t('launch-options-menu')}
        title={t('launch-options-menu')}
        onclick={() => (launchMenuOpen = !launchMenuOpen)}
      >
        ▾
      </button>
      {#if launchMenuOpen}
        <div
          class="absolute top-full left-0 z-30 mt-1 w-full min-w-[220px] rounded border border-(--border) bg-(--bg-surface) p-1 shadow-xl"
          role="menu"
        >
          <button
            type="button"
            role="menuitem"
            class="block w-full rounded px-2.5 py-1.5 text-left text-[12px] hover:bg-(--bg-subtle)"
            disabled={gameRunning}
            onclick={() => launchWith('normal')}
          >
            {t('action-launch')}
          </button>
          <button
            type="button"
            role="menuitem"
            class="block w-full rounded px-2.5 py-1.5 text-left text-[12px] hover:bg-(--bg-subtle)"
            disabled={gameRunning}
            onclick={() => launchWith('offline')}
          >
            {t('launch-offline')}
          </button>
          <button
            type="button"
            role="menuitem"
            class="block w-full rounded px-2.5 py-1.5 text-left text-[12px] hover:bg-(--bg-subtle)"
            disabled={gameRunning}
            onclick={() => launchWith('demo')}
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
              onopensettings?.();
            }}
          >
            {t('launch-profiler-configure')}
          </button>
        </div>
      {/if}
    </div>

    {#if gameRunning}
      <button
        class="flex w-full items-center justify-center gap-1.5 rounded px-3 py-2 text-[12px] font-medium text-rose-400 hover:bg-rose-500/10"
        title={t('ctx-kill-title')}
        onclick={onkill}
      >
        <LauncherIcon name="kill" size={13} /> {t('action-kill')}
      </button>
    {/if}

    <button
      class="flex w-full items-center gap-1.5 rounded px-3 py-2 text-[12px] text-(--text-muted) hover:bg-(--bg-subtle) hover:text-(--text-main)"
      onclick={onedit}
    >
      <LauncherIcon name="edit" size={13} /> {t('action-edit')}
    </button>

    <button
      class="flex w-full items-center rounded px-3 py-2 text-[12px] text-(--text-muted) hover:bg-(--bg-subtle) hover:text-(--text-main)"
      title={t('ctx-change-group-title')}
      onclick={() => (groupOpen = !groupOpen)}
    >
      <span>▤ {t('action-change-group')}</span>
      <span class="ml-auto text-[9px]">{groupOpen ? '▴' : '▾'}</span>
    </button>
    {#if groupOpen}
      <div class="flex flex-col gap-1 rounded border border-(--border) bg-(--bg-subtle)/50 p-2">
        <button
          class="rounded px-2 py-1 text-left text-[12px] hover:bg-(--bg-subtle) {instance.group
            ? 'text-(--text-muted)'
            : 'font-medium text-(--accent)'}"
          onclick={() => pickGroup('')}
        >
          {t('ctx-group-none')}
        </button>
        {#each groups as g (g)}
          <button
            class="rounded px-2 py-1 text-left text-[12px] hover:bg-(--bg-subtle) {instance.group === g
              ? 'font-medium text-(--accent)'
              : 'text-(--text-muted)'}"
            onclick={() => pickGroup(g)}
          >
            {g}
          </button>
        {/each}
        <div class="mt-1 flex gap-1">
          <input
            class="h-7 min-w-0 flex-1 rounded border border-(--border) bg-(--bg-surface) px-2 text-[11px] outline-none placeholder:text-(--text-muted) focus:border-(--accent)"
            placeholder={t('ctx-new-group')}
            bind:value={newGroup}
            onkeydown={(e) => {
              if (e.key === 'Enter' && newGroup.trim()) pickGroup(newGroup);
            }}
          />
          <button
            class="shrink-0 rounded bg-(--accent)/15 px-2 text-[11px] font-medium text-(--accent) hover:bg-(--accent)/25 disabled:opacity-40"
            disabled={!newGroup.trim()}
            onclick={() => pickGroup(newGroup)}
          >
            {t('ctx-add-group')}
          </button>
        </div>
      </div>
    {/if}

    <button
      class="flex w-full items-center gap-1.5 rounded px-3 py-2 text-[12px] text-(--text-muted) hover:bg-(--bg-subtle) hover:text-(--text-main) disabled:opacity-40"
      disabled={!storage}
      title={storage ? t('ctx-folder-title') : t('ctx-folder-unknown')}
      onclick={onopenfolder}
    >
      <LauncherIcon name="folder" size={13} /> {t('action-folder')}
    </button>
    <div class="relative flex">
      <button
        class="flex flex-1 items-center gap-1.5 rounded-l px-3 py-2 text-[12px] text-(--text-muted) hover:bg-(--bg-subtle) hover:text-(--text-main)"
        title={t('ctx-export-twpack-title')}
        onclick={() => openExport('twpack')}
      >
        <LauncherIcon name="export" size={13} /> {t('action-export')}
      </button>
      <button
        class="rounded-r px-2 py-2 text-[11px] text-(--text-muted) hover:bg-(--bg-subtle) hover:text-(--text-main)"
        aria-label={t('export-options-menu')}
        title={t('export-options-menu')}
        onclick={() => (exportMenuOpen = !exportMenuOpen)}
      >
        ▾
      </button>
      {#if exportMenuOpen}
        <div
          class="absolute top-full left-0 z-30 mt-1 w-full min-w-[220px] rounded border border-(--border) bg-(--bg-surface) p-1 shadow-xl"
          role="menu"
        >
          <button
            type="button"
            role="menuitem"
            class="block w-full rounded px-2.5 py-1.5 text-left text-[12px] hover:bg-(--bg-subtle)"
            onclick={() => openExport('mrpack')}
          >
            {t('export-format-mrpack')}
          </button>
          <button
            type="button"
            role="menuitem"
            class="block w-full rounded px-2.5 py-1.5 text-left text-[12px] hover:bg-(--bg-subtle)"
            onclick={() => openExport('twpack')}
          >
            {t('export-format-twpack')}
          </button>
          <button
            type="button"
            role="menuitem"
            class="block w-full rounded px-2.5 py-1.5 text-left text-[12px] hover:bg-(--bg-subtle)"
            onclick={() => openExport('packwiz')}
          >
            {t('export-format-packwiz')}
          </button>
        </div>
      {/if}
    </div>
    <button
      class="flex w-full items-center gap-1.5 rounded px-3 py-2 text-[12px] text-(--text-muted) hover:bg-(--bg-subtle) hover:text-(--text-main)"
      title={t('ctx-copy-title')}
      onclick={oncopy}
    >
      <LauncherIcon name="copy" size={13} /> {t('action-copy')}
    </button>
    {#if devMode}
      <div class="mt-1 border-t border-(--border) pt-1">
        <p class="px-3 py-1 text-[10px] font-semibold uppercase tracking-wide text-(--text-muted)">
          {t('dev-actions-title')}
        </p>
        <button
          class="flex w-full items-center gap-1.5 rounded px-3 py-2 text-[12px] text-(--text-muted) hover:bg-(--bg-subtle) hover:text-(--text-main)"
          onclick={copyRawLaunchCommand}
        >
          <LauncherIcon name="copy" size={13} /> {t('dev-copy-command')}
        </button>
        <button
          class="flex w-full items-center gap-1.5 rounded px-3 py-2 text-[12px] text-(--text-muted) hover:bg-(--bg-subtle) hover:text-(--text-main)"
          title={t('dev-unredacted-warning')}
          onclick={() => copyRawLaunchCommand(true)}
        >
          <LauncherIcon name="copy" size={13} /> {t('dev-copy-command-unredacted')}
        </button>
        <button
          class="flex w-full items-center gap-1.5 rounded px-3 py-2 text-[12px] text-(--text-muted) hover:bg-(--bg-subtle) hover:text-(--text-main)"
          onclick={() => copyValue(instance.id, 'dev-copied-id')}
        >
          <LauncherIcon name="copy" size={13} /> {t('dev-copy-id')}
        </button>
        <button
          class="flex w-full items-center gap-1.5 rounded px-3 py-2 text-[12px] text-(--text-muted) hover:bg-(--bg-subtle) hover:text-(--text-main)"
          onclick={() => copyValue(instancePath(), 'dev-copied-path')}
        >
          <LauncherIcon name="folder" size={13} /> {t('dev-copy-path')}
        </button>
      </div>
    {/if}
    <button
      class="flex w-full items-center gap-1.5 rounded px-3 py-2 text-[12px] text-rose-400 hover:bg-rose-500/10"
      onclick={ondelete}
    >
      <LauncherIcon name="delete" size={13} /> {t('action-delete')}
    </button>
    <button
      class="flex w-full items-center gap-1.5 rounded px-3 py-2 text-[12px] text-(--text-muted) hover:bg-(--bg-subtle) hover:text-(--text-main)"
      title={t('ctx-shortcut-title')}
      onclick={onshortcut}
    >
      <LauncherIcon name="shortcut" size={13} /> {t('action-shortcut')}
    </button>
  </div>

  <div class="mt-auto border-t border-(--border) pt-2.5">
    <p class="text-[10.5px] leading-relaxed text-(--text-muted)">{metaLine}</p>
    <p class="mt-1 text-[10.5px] text-(--text-muted)">{modsCount == null ? '…' : t('instance-mods-count', { count: modsCount })}</p>
  </div>
</aside>

{#if exportModalFormat}
  <ExportModpackModal
    {instance}
    initialFormat={exportModalFormat}
    onclose={() => (exportModalFormat = null)}
  />
{/if}

{#if iconPickerOpen}
  <InstanceIconPicker
    currentKey={instance.icon_key ?? ''}
    currentPath={instance.icon_path ?? ''}
    onpick={(key) => {
      applyIconKey(key);
      iconPickerOpen = false;
    }}
    oncustom={applyCustomIcon}
    onclose={() => (iconPickerOpen = false)}
  />
{/if}
