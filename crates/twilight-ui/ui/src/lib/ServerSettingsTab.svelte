<script>
  import { tauriInvoke } from './tauri';
  // Settings tab: server identity (rename the folder-backed id), the
  // auto-accept-EULA switch, orphaned-process cleanup, open folder and the
  // delete-server danger zone.
  import { onMount } from 'svelte';
  import { toast, confirmAlert, promptAlert } from './alerts.svelte.js';
  import { t } from './i18n.svelte.ts';

  let { server, busy = '', onaction, onrenamed } = $props();

  let eula = $state(false);
  let renaming = $state(false);

  onMount(() => {
    eula = server.auto_eula !== false;
  });

  function api(cmd, args) {
    return tauriInvoke(cmd, args);
  }

  async function rename() {
    const name = await promptAlert({
      title: t('server-settings-rename'),
      message: t('server-settings-name-hint'),
      placeholder: server.id,
    });
    if (!name?.trim()) return;
    renaming = true;
    try {
      const newId = await api('rename_server', { id: server.id, name: name.trim() });
      toast(t('server-settings-renamed'), 'success');
      onrenamed?.(newId);
    } catch (e) {
      toast(String(e), 'error');
    } finally {
      renaming = false;
    }
  }

  async function saveEula() {
    try {
      await api('set_server_auto_eula', { id: server.id, enabled: eula });
      toast(t('server-startup-saved'), 'success');
    } catch (e) {
      eula = !eula;
      toast(String(e), 'error', { title: t('server-save-failed') });
    }
  }

  async function openFolder() {
    try {
      await api('open_server_folder', { id: server.id });
    } catch (e) {
      toast(String(e), 'error');
    }
  }

  async function remove() {
    const ok = await confirmAlert({
      title: t('server-delete-title'),
      message: t('server-delete-message'),
    });
    if (ok) onaction?.('delete_server');
  }
</script>

<div class="mx-auto flex w-full max-w-xl flex-col gap-3 overflow-y-auto p-4">
  <!-- identity -->
  <div class="rounded-lg border border-(--border) bg-(--bg-subtle) p-3">
    <div class="text-[11.5px] font-medium">{t('server-settings-identity')}</div>
    <div class="mt-2 flex items-end gap-2">
      <div class="flex min-w-0 flex-1 flex-col gap-1">
        <span class="text-[10.5px] text-(--text-muted)">{t('server-settings-name')}</span>
        <code class="truncate rounded border border-(--border) bg-(--bg-2) px-2 py-1.5 font-mono text-[11.5px]">{server.id}</code>
      </div>
      <button
        class="shrink-0 rounded border border-(--border) px-2.5 py-1.5 text-[11.5px] hover:border-(--accent) disabled:opacity-40"
        disabled={busy !== '' || renaming || server.state !== 'Stopped'}
        onclick={rename}
      >
        {t('server-settings-rename')}
      </button>
    </div>
    <p class="mt-1.5 text-[10.5px] text-(--text-muted)">{t('server-settings-name-hint')}</p>
  </div>

  <!-- maintenance -->
  <div class="rounded-lg border border-(--border) bg-(--bg-subtle) p-3">
    <div class="text-[11.5px] font-medium">{t('server-settings-maintenance')}</div>

    <label class="mt-2 flex items-center justify-between gap-3">
      <span class="min-w-0">
        <span class="block text-[11.5px] font-medium">{t('server-settings-auto-eula')}</span>
        <span class="mt-0.5 block text-[10.5px] text-(--text-muted)">{t('server-settings-auto-eula-hint')}</span>
      </span>
      <input
        type="checkbox"
        class="h-4 w-4 shrink-0 accent-(--accent)"
        bind:checked={eula}
        onchange={saveEula}
      />
    </label>

    <div class="mt-3 flex items-center justify-between gap-2">
      <span class="min-w-0 text-[11px] text-(--text-muted)">
        {#if server.orphaned}
          <span class="text-rose-400">{t('server-orphaned-badge')}</span>
        {:else}
          {t('server-settings-orphan-none')}
        {/if}
      </span>
      <div class="flex shrink-0 gap-1.5">
        {#if server.orphaned}
          <button
            class="rounded border border-rose-500/40 px-2.5 py-1.5 text-[11.5px] text-rose-400 hover:bg-rose-500/10 disabled:opacity-40"
            disabled={busy !== ''}
            onclick={() => onaction?.('kill_orphaned_server')}
          >
            {t('server-settings-orphan-clean')}
          </button>
        {/if}
        <button
          class="rounded border border-(--border) px-2.5 py-1.5 text-[11.5px] hover:border-(--accent)"
          onclick={openFolder}
        >
          {t('server-open-folder')}
        </button>
      </div>
    </div>
  </div>

  <!-- danger zone -->
  <div class="rounded-lg border border-rose-500/40 bg-rose-500/5 p-3">
    <div class="text-[11.5px] font-medium text-rose-400">{t('server-settings-danger')}</div>
    <p class="mt-1 text-[10.5px] text-(--text-muted)">{t('server-settings-delete-hint')}</p>
    <button
      class="mt-2 w-full rounded border border-rose-500/40 px-2.5 py-1.5 text-[11.5px] text-rose-400 hover:bg-rose-500/10 disabled:opacity-40"
      disabled={busy !== ''}
      onclick={remove}
    >
      {t('server-delete')}
    </button>
  </div>
</div>
