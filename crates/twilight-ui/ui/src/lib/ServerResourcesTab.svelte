<script>
  import { tauriInvoke } from './tauri';
  // Resources tab: a visual editor for server.properties / pumpkin.toml
  // (port, max players, MOTD, difficulty, gamemode, online-mode) plus the
  // installed plugins/ and mods/ jars with enable/disable toggles and import.
  import { onMount } from 'svelte';
  import { toast } from './alerts.svelte.js';
  import { t } from './i18n.svelte.ts';
  import { formatBytes } from './server-helpers.js';

  let { server } = $props();

  let props = $state({});
  let loading = $state(true);
  let busy = $state('');
  let content = $state([]);
  let contentLoading = $state(true);

  const native = $derived(server.software === 'pumpkin' || server.software === 'steel');
  const contentFolder = $derived(
    server.software === 'fabric' || server.software === 'forge' || server.software === 'neoforge'
      ? 'mods'
      : 'plugins',
  );

  function api(cmd, args) {
    return tauriInvoke(cmd, args);
  }

  function parseLines(lines) {
    const map = {};
    for (const line of lines) {
      const trimmed = line.trim();
      if (!trimmed || trimmed.startsWith('#')) continue;
      const eq = trimmed.indexOf('=');
      if (eq > 0) map[trimmed.slice(0, eq).trim()] = trimmed.slice(eq + 1).trim();
    }
    return map;
  }

  async function loadProps() {
    loading = true;
    try {
      props = parseLines(await api('get_server_properties', { id: server.id }));
    } catch (e) {
      toast(String(e), 'error');
    } finally {
      loading = false;
    }
  }

  async function loadContent() {
    contentLoading = true;
    try {
      content = await api('list_server_content', { id: server.id });
    } catch (e) {
      toast(String(e), 'error');
    } finally {
      contentLoading = false;
    }
  }

  async function save() {
    busy = 'save';
    try {
      const updates = {
        'server-port': String(props['server-port'] ?? server.port),
        'max-players': String(props['max-players'] ?? ''),
        motd: String(props.motd ?? ''),
        'online-mode': String(props['online-mode'] ?? 'true'),
      };
      if (!native) {
        updates.difficulty = String(props.difficulty ?? 'normal');
        updates.gamemode = String(props.gamemode ?? 'survival');
      }
      await api('update_server_properties', { id: server.id, properties: updates });
      toast(t('server-resources-saved'), 'success');
      await loadProps();
    } catch (e) {
      toast(String(e), 'error', { title: t('server-save-failed') });
    } finally {
      busy = '';
    }
  }

  async function toggleJar(jar) {
    busy = `${jar.folder}/${jar.name}`;
    try {
      await api('toggle_server_content', { id: server.id, folder: jar.folder, name: jar.name });
      await loadContent();
    } catch (e) {
      toast(String(e), 'error');
    } finally {
      busy = '';
    }
  }

  async function importJars() {
    const dialog = window.__TAURI__?.dialog;
    if (!dialog) {
      toast(t('status-file-picker-unavailable'), 'warning');
      return;
    }
    try {
      const picked = await dialog.open({ multiple: true });
      if (!picked) return;
      busy = 'import';
      const count = await api('upload_server_files', {
        id: server.id,
        relDir: contentFolder,
        sourcePaths: Array.isArray(picked) ? picked : [picked],
      });
      toast(t('server-resources-imported', { count }), 'success');
      await loadContent();
    } catch (e) {
      toast(String(e), 'error');
    } finally {
      busy = '';
    }
  }

  const offline = $derived(String(props['online-mode'] ?? 'true') === 'false');

  onMount(() => {
    loadProps();
    loadContent();
  });
</script>

<div class="flex min-h-0 flex-1 flex-col gap-3 overflow-y-auto p-4">
  <p class="text-[11.5px] text-(--text-muted)">{t('server-resources-desc')}</p>

  <!-- visual config -->
  <div class="rounded-lg border border-(--border) bg-(--bg-subtle) p-3">
    <div class="flex items-center justify-between gap-2">
      <span class="text-[11.5px] font-medium">{t('server-resources-config')}</span>
      <span class="font-mono text-[10.5px] text-(--text-muted)">
        {native ? 'pumpkin.toml' : 'server.properties'}
      </span>
    </div>

    {#if loading}
      <p class="mt-2 text-[12px] text-(--text-muted)">{t('common-loading')}</p>
    {:else}
      <div class="mt-2 grid gap-2.5" style="grid-template-columns: repeat(auto-fit, minmax(180px, 1fr));">
        <label class="flex flex-col gap-1">
          <span class="text-[11px] font-medium">{t('server-resources-port')}</span>
          <input
            type="number"
            min="1"
            max="65535"
            class="h-8 rounded border border-(--border) bg-(--bg-2) px-2 text-[12px] outline-none focus:border-(--accent)"
            bind:value={props['server-port']}
          />
        </label>

        <label class="flex flex-col gap-1">
          <span class="text-[11px] font-medium">{t('server-resources-max-players')}</span>
          <input
            type="number"
            min="1"
            class="h-8 rounded border border-(--border) bg-(--bg-2) px-2 text-[12px] outline-none focus:border-(--accent)"
            bind:value={props['max-players']}
          />
        </label>

        <label class="flex flex-col gap-1" style="grid-column: span 2;">
          <span class="text-[11px] font-medium">{t('server-resources-motd')}</span>
          <input
            class="h-8 rounded border border-(--border) bg-(--bg-2) px-2 text-[12px] outline-none focus:border-(--accent)"
            bind:value={props.motd}
            placeholder="A TwilightMC Server"
          />
        </label>

        {#if !native}
          <label class="flex flex-col gap-1">
            <span class="text-[11px] font-medium">{t('server-resources-difficulty')}</span>
            <select
              class="h-8 rounded border border-(--border) bg-(--bg-2) px-2 text-[12px] outline-none focus:border-(--accent)"
              bind:value={props.difficulty}
            >
              <option value="peaceful">peaceful</option>
              <option value="easy">easy</option>
              <option value="normal">normal</option>
              <option value="hard">hard</option>
            </select>
          </label>

          <label class="flex flex-col gap-1">
            <span class="text-[11px] font-medium">{t('server-resources-gamemode')}</span>
            <select
              class="h-8 rounded border border-(--border) bg-(--bg-2) px-2 text-[12px] outline-none focus:border-(--accent)"
              bind:value={props.gamemode}
            >
              <option value="survival">survival</option>
              <option value="creative">creative</option>
              <option value="adventure">adventure</option>
              <option value="spectator">spectator</option>
            </select>
          </label>
        {/if}

        <label class="flex items-center justify-between gap-3 rounded border border-(--border) bg-(--bg-2) px-2.5 py-2" style="grid-column: span 2;">
          <span class="min-w-0">
            <span class="block text-[11.5px] font-medium">{t('server-resources-online-mode')}</span>
            <span class="mt-0.5 block text-[10.5px] text-(--text-muted)">{t('server-resources-online-hint')}</span>
          </span>
          <input
            type="checkbox"
            class="h-4 w-4 shrink-0 accent-(--accent)"
            checked={String(props['online-mode'] ?? 'true') !== 'false'}
            onchange={(e) => (props = { ...props, 'online-mode': e.currentTarget.checked ? 'true' : 'false' })}
          />
        </label>
      </div>

      {#if offline}
        <div class="mt-2.5 rounded border border-amber-500/40 bg-amber-500/10 p-2.5">
          <p class="text-[11px] text-amber-500">{t('server-offline-notice')}</p>
        </div>
      {/if}

      <div class="mt-3 flex justify-end">
        <button
          class="rounded bg-(--accent) px-3 py-1.5 text-[12px] font-medium text-(--on-accent) hover:bg-(--accent-hover) disabled:opacity-40"
          disabled={busy !== ''}
          onclick={save}
        >
          {t('common-save')}
        </button>
      </div>
    {/if}
  </div>

  <!-- content jars -->
  <div class="min-h-0 flex-1 rounded-lg border border-(--border) p-3">
    <div class="flex items-center justify-between gap-2">
      <div>
        <span class="text-[11.5px] font-medium">{t('server-resources-content')}</span>
        <span class="ml-2 text-[10.5px] text-(--text-muted)">{t('server-resources-content-hint')}</span>
      </div>
      <button
        class="shrink-0 rounded border border-(--border) px-2.5 py-1.5 text-[11.5px] hover:border-(--accent) disabled:opacity-40"
        disabled={busy !== ''}
        onclick={importJars}
      >
        {t('server-resources-import')}
      </button>
    </div>

    <div class="mt-2.5 overflow-y-auto rounded border border-(--border)">
      <table class="w-full text-left text-[12px]">
        <thead class="bg-(--bg-2) text-[10.5px] tracking-wide text-(--text-muted) uppercase">
          <tr>
            <th class="px-2.5 py-2 font-medium">{t('server-files-name')}</th>
            <th class="w-28 px-2.5 py-2 font-medium">{t('server-resources-folder')}</th>
            <th class="w-24 px-2.5 py-2 font-medium">{t('server-files-size')}</th>
            <th class="w-32 px-2.5 py-2 font-medium">{t('server-resources-enabled')}</th>
          </tr>
        </thead>
        <tbody>
          {#if contentLoading}
            <tr><td colspan="4" class="px-2.5 py-4 text-(--text-muted)">{t('common-loading')}</td></tr>
          {:else if content.length === 0}
            <tr><td colspan="4" class="px-2.5 py-4 text-(--text-muted)">{t('server-resources-content-empty')}</td></tr>
          {:else}
            {#each content as jar (jar.folder + '/' + jar.name)}
              <tr class="border-t border-(--border) hover:bg-(--bg-subtle)">
                <td class="px-2.5 py-1.5 font-mono text-[11.5px]">{jar.name}</td>
                <td class="px-2.5 py-1.5 text-(--text-muted)">{jar.folder}</td>
                <td class="px-2.5 py-1.5 text-(--text-muted)">{formatBytes(jar.size)}</td>
                <td class="px-2.5 py-1.5">
                  <button
                    class="rounded border px-2 py-1 text-[11px] disabled:opacity-40 {jar.enabled
                      ? 'border-green-500/40 text-green-500 hover:bg-green-500/10'
                      : 'border-(--border) text-(--text-muted) hover:border-(--accent)'}"
                    disabled={busy !== ''}
                    onclick={() => toggleJar(jar)}
                  >
                    {jar.enabled ? t('server-resources-enabled') : t('server-resources-disabled')}
                  </button>
                </td>
              </tr>
            {/each}
          {/if}
        </tbody>
      </table>
    </div>
  </div>
</div>
