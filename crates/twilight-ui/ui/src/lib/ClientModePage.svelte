<script module>
  import SecurityBadge from './SecurityBadge.svelte';
  // Module-level cache: survives the Home view being destroyed and rebuilt
  // during a session. sessionStorage below survives a full webview reload.
  let oneclientCatalogCache = null;
</script>

<script>
  // Client mode: a Lunar/Dawn-style minimal dashboard — zero ads, zero bloat,
  // zero sponsored servers. Center stage is the active account's 3D character;
  // beside it a quick-launch hub, the user's own pinned servers (quick-join)
  // and a fast skin/cape switcher. Fully theme-adaptive through the standard
  // tokens, so it follows Twilight/Catppuccin/Nord/High-Contrast alike.
  import SkinViewer3D from './SkinViewer3D.svelte';
  import Twemoji from './Twemoji.svelte';
  import LauncherIcon from './LauncherIcon.svelte';
  import ProgressBar from './ProgressBar.svelte';
  import { skinSource } from './accounts.svelte.js';
  import { t } from './i18n.svelte.ts';
  import { toast } from './alerts.svelte.js';

  let {
    instances = [],
    active = null,
    gameRunning = false,
    status = '',
    onlaunch,
    onopenconsole,
    onrefresh,
    onopenaccounts,
  } = $props();

  // Modrinth oneclient-modpack catalog, latest release per (loader, MC
  // version), newest first; the static Ornithe 1.8.9 Polyfrost entry is
  // retained. Falls back to the static pairs when the backend is unavailable.
  const ONECLIENT_CACHE_KEY = 'twilight-oneclient-catalog-v1';
  const STATIC_ONECLIENT_FALLBACK = [
    { id: 'oneclient-1.21.1-fabric', label: 'OneClient 1.21.1 (Fabric)', loader: 'fabric', mc: '1.21.1', packageFormat: 'mrpack', installedId: null },
    { id: 'oneclient-1.8.9-ornithe', label: 'OneClient 1.8.9 (Ornithe)', loader: 'ornithe', mc: '1.8.9', packageFormat: 'multimc-zip', installedId: null },
  ];
  let oneclientVersions = $state(STATIC_ONECLIENT_FALLBACK);
  let oneclientLoading = $state(true);
  let oneclientBusy = $state('');
  let selectedOneClientId = $state(STATIC_ONECLIENT_FALLBACK[0].id);
  let oneclientFetchStarted = false;

  const selectedOneClient = $derived(
    oneclientVersions.find((preset) => preset.id === selectedOneClientId) ??
      oneclientVersions[0] ??
      null,
  );

  function invoke(cmd, args) {
    const core = window.__TAURI__?.core;
    if (!core) return Promise.reject(new Error('Tauri backend unavailable in this preview.'));
    return core.invoke(cmd, args);
  }

  function normalizeCatalogRow(row) {
    return {
      id: `oneclient-${row.mc_version}-${row.loader}`,
      label: row.name,
      loader: row.loader,
      mc: row.mc_version,
      packageFormat: row.package_format === 'multimc-zip' ? 'multimc-zip' : 'mrpack',
      installedId: row.installed_instance_id ?? null,
    };
  }

  function readCachedOneClientCatalog() {
    if (Array.isArray(oneclientCatalogCache) && oneclientCatalogCache.length) {
      return oneclientCatalogCache;
    }
    try {
      const parsed = JSON.parse(sessionStorage.getItem(ONECLIENT_CACHE_KEY) ?? 'null');
      if (Array.isArray(parsed) && parsed.length) {
        oneclientCatalogCache = parsed;
        return parsed;
      }
    } catch {
      // corrupt/stale cache: refetch
    }
    return null;
  }

  function cacheOneClientCatalog(rows) {
    oneclientCatalogCache = rows;
    try {
      sessionStorage.setItem(ONECLIENT_CACHE_KEY, JSON.stringify(rows));
    } catch {
      // private mode / quota: the in-memory cache still works
    }
  }

  $effect(() => {
    if (oneclientFetchStarted) return;
    oneclientFetchStarted = true;
    void loadOneClientVersions();
  });

  $effect(() => {
    // keep the Minecraft version selection valid as the catalog changes
    if (!oneclientVersions.length) {
      selectedOneClientId = '';
      return;
    }
    if (!oneclientVersions.some((preset) => preset.id === selectedOneClientId)) {
      selectedOneClientId = oneclientVersions[0].id;
    }
  });

  // ---- pinned servers: strictly user-owned, stored locally, deletable ----
  const PIN_KEY = 'twilight-pinned-servers';
  let pins = $state(loadPins());
  let pinName = $state('');
  let pinAddress = $state('');
  let pinError = $state('');

  function loadPins() {
    try {
      const parsed = JSON.parse(localStorage.getItem(PIN_KEY) ?? '[]');
      return Array.isArray(parsed) ? parsed : [];
    } catch {
      return [];
    }
  }

  function savePins() {
    localStorage.setItem(PIN_KEY, JSON.stringify(pins));
  }

  function addPin(e) {
    e.preventDefault();
    pinError = '';
    const address = pinAddress.trim();
    if (!/^[a-z0-9.-]+(:\d{1,5})?$/i.test(address)) {
      pinError = t('client-pin-invalid');
      return;
    }
    pins = [
      ...pins,
      { name: pinName.trim() || address.split(':')[0], address },
    ];
    savePins();
    pinName = '';
    pinAddress = '';
  }

  function removePin(index) {
    pins = pins.filter((_, i) => i !== index);
    savePins();
  }

  // ---- quick launch hub ----
  let selectedInstance = $state('');
  $effect(() => {
    // keep a valid selection as the library changes
    if (selectedInstance && instances.some((i) => i.id === selectedInstance)) return;
    selectedInstance = instances[0]?.id ?? '';
  });

  const selectedLabel = $derived(
    instances.find((i) => i.id === selectedInstance)?.name ?? t('client-no-instance')
  );

  function quickJoin(pin) {
    if (!selectedInstance || gameRunning) return;
    onlaunch?.(selectedInstance, pin.address);
  }

  // ---- quick cosmetics switcher ----
  let cosmeticError = $state('');
  let cosmeticBusy = $state(false);

  async function pickTexture(kind) {
    const open = window.__TAURI__?.dialog?.open;
    if (!open) {
      cosmeticError = t('status-file-picker-unavailable');
      return;
    }
    try {
      const picked = await open({
        multiple: false,
        title: kind === 'skin' ? t('choose-skin') : t('choose-cape'),
        filters: [{ name: t('filter-png-textures'), extensions: ['png'] }],
      });
      if (!picked) return;
      cosmeticBusy = true;
      cosmeticError = '';
      await invoke('set_account_textures', {
        id: active.id,
        skin: kind === 'skin' ? String(picked) : null,
        cape: kind === 'cape' ? String(picked) : null,
      });
      await onrefresh?.();
    } catch (e) {
      cosmeticError = String(e);
    } finally {
      cosmeticBusy = false;
    }
  }

  async function clearCape() {
    if (!active) return;
    try {
      cosmeticBusy = true;
      await invoke('set_account_textures', { id: active.id, skin: null, cape: null });
      await onrefresh?.();
    } catch (e) {
      cosmeticError = String(e);
    } finally {
      cosmeticBusy = false;
    }
  }

  function typeLabel(account) {
    return t(
      {
        offline: 'account-type-offline',
        microsoft: 'account-type-microsoft',
        ely_by: 'account-type-elyby',
      }[account.account_type.type] ?? 'account-type-yggdrasil'
    );
  }

  async function loadOneClientVersions(force = false) {
    if (!force) {
      const cached = readCachedOneClientCatalog();
      if (cached) {
        oneclientVersions = cached;
        oneclientLoading = false;
        return;
      }
    }
    oneclientLoading = true;
    try {
      const rows = await invoke('list_oneclient_versions');
      if (Array.isArray(rows) && rows.length > 0) {
        const mapped = rows.map(normalizeCatalogRow);
        oneclientVersions = mapped;
        cacheOneClientCatalog(mapped);
      }
    } catch {
      // keep the cached/fallback catalog: the refresh icon can retry
    } finally {
      oneclientLoading = false;
    }
  }

  function oneclientInstalled(preset) {
    return instances.some((i) => i.id === preset.id) || !!preset.installedId;
  }

  function oneclientAttribution(preset) {
    return t(
      preset?.packageFormat === 'multimc-zip'
        ? 'client-oneclient-attribution-polyfrost'
        : 'client-oneclient-attribution',
    );
  }

  function oneclientLoaderLabel(preset) {
    return preset?.loader === 'ornithe' ? 'Ornithe' : preset?.loader === 'fabric' ? 'Fabric' : preset?.loader ?? '';
  }

  function markOneClientInstalled(id, installedId) {
    const mapped = oneclientVersions.map((preset) =>
      preset.id === id ? { ...preset, installedId } : preset,
    );
    oneclientVersions = mapped;
    cacheOneClientCatalog(mapped);
  }

  async function installOneClient(preset) {
    if (!preset || oneclientBusy) return;
    oneclientBusy = preset.id;
    try {
      const id = await invoke('install_oneclient_instance', { loader: preset.loader, mcVersion: preset.mc });
      await onrefresh?.();
      selectedInstance = id;
      markOneClientInstalled(preset.id, id);
      toast(t('client-oneclient-installed', { name: preset.label }), 'success');
      onlaunch?.(id, null);
    } catch (e) {
      toast(String(e), 'error');
    } finally {
      oneclientBusy = '';
    }
  }
</script>

<div class="mx-auto flex w-full max-w-4xl flex-col gap-6">
  {#if !active}
    <div class="flex flex-col items-center gap-3 rounded-lg border border-(--border) bg-(--bg-surface) px-6 py-12 text-center">
      <Twemoji emoji="👤" size={30} />
      <p class="text-sm font-medium">{t('client-no-account')}</p>
      <p class="max-w-sm text-[12px] text-(--text-muted)">
        {t('client-no-account-body')}
      </p>
      <button
        class="rounded bg-(--accent) px-3 py-1.5 text-[12px] font-medium text-(--on-accent) hover:bg-(--accent-hover)"
        onclick={() => onopenaccounts?.()}>{t('client-open-accounts')}</button
      >
    </div>
  {:else}
    <div class="grid gap-6 md:grid-cols-[auto_1fr]">
      <!-- center stage: the active character -->
      <div class="flex flex-col items-center gap-3 rounded-lg border border-(--border) bg-(--bg-surface) p-5">
        <!-- keyed on the account id: switching accounts rebuilds the viewer
             instead of patching textures across identities -->
        {#key active?.id}
          <SkinViewer3D
            skin={skinSource(active)}
            cape={active.cape}
            model={active.model}
            width={220}
            height={300}
          />
        {/key}
        <div class="text-center">
          <p class="text-sm font-semibold">{active.username}</p>
          <p class="text-[11px] text-(--text-muted)">{typeLabel(active)}</p>
        </div>
        <div class="flex gap-2">
          <button
            class="rounded border border-(--border) px-2.5 py-1 text-[11px] hover:bg-(--bg-subtle)"
            title={t('client-skin-title')}
            disabled={cosmeticBusy}
            onclick={() => pickTexture('skin')}>{t('client-skin')}</button
          >
          <button
            class="rounded border border-(--border) px-2.5 py-1 text-[11px] hover:bg-(--bg-subtle)"
            title={t('client-cape-title')}
            disabled={cosmeticBusy}
            onclick={() => pickTexture('cape')}>{t('client-cape')}</button
          >
          {#if active.cape || active.skin}
            <button
              class="rounded border border-(--border) px-2.5 py-1 text-[11px] text-(--text-muted) hover:bg-(--bg-subtle)"
              title={t('client-reset-title')}
              disabled={cosmeticBusy}
              onclick={clearCape}>{t('client-reset')}</button
            >
          {/if}
        </div>
        {#if cosmeticError}
          <p class="text-center text-[11px] text-red-400">{cosmeticError}</p>
        {/if}
      </div>

      <div class="flex min-w-0 flex-col gap-6">
        <!-- quick launch hub -->
        <div class="rounded-lg border border-(--border) bg-(--bg-surface) p-5">
          <h3 class="text-[11px] font-semibold uppercase tracking-wider text-(--text-muted)">{t('client-quick-launch')}</h3>

          <div class="mt-3 grid gap-2 sm:grid-cols-2">
            <div class="flex flex-col rounded border border-(--border) bg-(--bg-subtle) p-3">
              <div class="flex items-center justify-between gap-2">
                <p class="text-[12px] font-medium">OneClient</p>
                <button
                  class="flex h-6 w-6 shrink-0 items-center justify-center rounded text-(--text-muted) hover:bg-(--bg-surface) hover:text-(--text-main) disabled:opacity-40"
                  title={t('client-oneclient-refresh')}
                  aria-label={t('client-oneclient-refresh')}
                  disabled={oneclientLoading || !!oneclientBusy}
                  onclick={() => loadOneClientVersions(true)}
                >
                  <LauncherIcon name="refresh" size={12} />
                </button>
              </div>
              {#if oneclientLoading}
                <div class="mt-2">
                  <ProgressBar
                    indeterminate={true}
                    label={t('client-oneclient-fetching')}
                    detail={t('client-oneclient-fetching-detail')}
                  />
                </div>
              {/if}
              {#if selectedOneClient}
                <label
                  class="mt-2 block text-[10px] font-medium uppercase tracking-wider text-(--text-muted)"
                  for="oneclient-mc-version">{t('client-oneclient-mc-version')}</label
                >
                <select
                  id="oneclient-mc-version"
                  class="mt-1 h-8 w-full rounded border border-(--border) bg-(--bg-surface) px-2 text-[12px] outline-none focus:border-(--accent)"
                  bind:value={selectedOneClientId}
                  disabled={!!oneclientBusy}
                >
                  {#each oneclientVersions as preset (preset.id)}
                    <option value={preset.id}
                      >{preset.mc} — {oneclientLoaderLabel(preset)}</option
                    >
                  {/each}
                </select>
                <p class="mt-1.5 truncate text-[11px] font-medium">{selectedOneClient.label}</p>
                <p class="mt-0.5 text-[10px] leading-snug text-(--text-muted)">
                  {oneclientAttribution(selectedOneClient)}
                </p>
                <button
                  class="mt-2 w-full rounded bg-(--accent) px-2.5 py-1.5 text-[11px] font-medium text-(--on-accent) hover:bg-(--accent-hover) disabled:opacity-50"
                  disabled={!!oneclientBusy || gameRunning}
                  onclick={() => installOneClient(selectedOneClient)}
                >
                  {oneclientBusy === selectedOneClient.id
                    ? t('client-oneclient-installing')
                    : oneclientInstalled(selectedOneClient)
                      ? t('client-oneclient-update')
                      : t('client-oneclient-install')}
                </button>
              {:else if !oneclientLoading}
                <p class="mt-2 text-[11px] text-(--text-muted)">{t('client-oneclient-empty')}</p>
              {/if}
            </div>
            <div class="rounded border border-dashed border-(--border) bg-(--bg-subtle) p-3 opacity-75">
              <p class="text-[12px] font-medium">{t('client-twilightmc-client-title')}</p>
              <p class="mt-0.5 text-[10px] text-(--text-muted)">{t('client-twilightmc-client-desc')}</p>
              <span class="mt-2 inline-block rounded border border-(--border) px-2 py-1 text-[10px] text-(--text-muted)">
                {t('client-twilightmc-client-coming-soon')}
              </span>
            </div>
          </div>
          <div class="mt-3 flex items-center gap-2">
            <select
              class="h-9 min-w-0 flex-1 rounded border border-(--border) bg-(--bg-subtle) px-2 text-[13px] outline-none focus:border-(--accent)"
              bind:value={selectedInstance}
            >
              {#each instances as inst (inst.id)}
                <option value={inst.id}>{inst.name}</option>
              {:else}
                <option value="">{t('client-no-instances')}</option>
              {/each}
            </select>
            <button
              class="flex items-center gap-1.5 rounded px-2 py-1.5 text-[12px] text-(--text-muted) hover:bg-(--bg-subtle) hover:text-(--text-main)"
              title={t('client-console-title')}
              onclick={() => onopenconsole?.()}><LauncherIcon name="log" size={12} /> {t('client-console')}</button
            >
          </div>
          <button
            class="mt-3 w-full rounded bg-(--accent) px-4 py-3 text-[15px] font-bold tracking-wide text-(--on-accent) hover:bg-(--accent-hover) disabled:cursor-not-allowed disabled:opacity-40"
            disabled={!selectedInstance || gameRunning}
            onclick={() => onlaunch?.(selectedInstance, null)}
          >
            {gameRunning ? t('client-game-running') : t('client-launch')}
          </button>
          <p class="mt-2 truncate text-center text-[11px] text-(--text-muted)">
            {gameRunning ? status : selectedLabel}
          </p>
        </div>

        <!-- my favorite servers: user-owned only -->
        <div class="rounded-lg border border-(--border) bg-(--bg-surface) p-5">
          <div class="flex items-center justify-between">
            <h3 class="text-[11px] font-semibold uppercase tracking-wider text-(--text-muted)">{t('client-my-servers')}</h3>
            <span class="text-[10px] text-(--text-muted)">{t('client-servers-note')}</span>
          </div>
          {#each pins as pin, i (pin.address)}
            <div class="mt-2 flex items-center gap-2 rounded border border-(--border) bg-(--bg-subtle) px-3 py-2">
              <span class="min-w-0 flex-1">
                <span class="block truncate text-[13px] font-medium">{pin.name}</span>
                <span class="block truncate text-[11px] text-(--text-muted)">{pin.address}</span>
              </span>
              <button
                class="rounded bg-(--accent)/15 px-2.5 py-1 text-[11px] font-medium text-(--accent) hover:bg-(--accent)/25 disabled:opacity-40"
                disabled={!selectedInstance || gameRunning}
                title={t('client-join-title', { address: pin.address, instance: selectedLabel })}
                onclick={() => quickJoin(pin)}>{t('client-join')}</button
              >
              <button
                class="rounded px-1.5 py-1 text-[11px] text-(--text-muted) hover:bg-red-500/10 hover:text-red-400"
                title={t('client-remove-pin')}
                onclick={() => removePin(i)}>✕</button
              >
            </div>
          {:else}
            <p class="mt-2 text-[12px] text-(--text-muted)">{t('client-no-pins')}</p>
          {/each}
          <form class="mt-3 flex flex-wrap gap-2" onsubmit={addPin}>
            <input
              class="h-8 w-32 rounded border border-(--border) bg-(--bg-subtle) px-2.5 text-[12px] outline-none placeholder:text-(--text-muted) focus:border-(--accent)"
              placeholder={t('client-pin-name')}
              bind:value={pinName}
            />
            <input
              class="h-8 min-w-0 flex-1 rounded border border-(--border) bg-(--bg-subtle) px-2.5 text-[12px] outline-none placeholder:text-(--text-muted) focus:border-(--accent)"
              placeholder={t('client-pin-address')}
              bind:value={pinAddress}
            />
            <button
              type="submit"
              class="rounded border border-(--border) px-3 py-1.5 text-[12px] hover:bg-(--bg-subtle)">＋ {t('client-pin')}</button
            >
          </form>
          {#if pinError}
            <p class="mt-2 text-[11px] text-red-400">{pinError}</p>
          {/if}
        </div>
      </div>
    </div>
  {/if}
</div>
