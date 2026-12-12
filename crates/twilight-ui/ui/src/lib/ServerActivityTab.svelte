<script>
  import { tauriInvoke } from './tauri';
  // Activity tab: the persisted audit log (`activity.json`, bounded to the
  // last 200 entries) with a manual refresh and a 10s auto-refresh.
  import { onMount } from 'svelte';
  import { toast } from './alerts.svelte.js';
  import { t } from './i18n.svelte.ts';
  import { formatTimestamp } from './server-helpers.js';

  let { server } = $props();

  let entries = $state([]);
  let loading = $state(true);

  function api(cmd, args) {
    return tauriInvoke(cmd, args);
  }

  async function load() {
    try {
      entries = await api('list_server_activity', { id: server.id });
    } catch (e) {
      toast(String(e), 'error');
    } finally {
      loading = false;
    }
  }

  onMount(() => {
    load();
    const timer = setInterval(load, 10_000);
    return () => clearInterval(timer);
  });

  function kindLabel(kind) {
    return t(`server-activity-${kind}`);
  }
</script>

<div class="flex min-h-0 flex-1 flex-col p-4">
  <div class="flex items-center justify-between gap-2">
    <p class="text-[11.5px] text-(--text-muted)">{t('server-activity-desc')}</p>
    <button
      class="shrink-0 rounded border border-(--border) px-2.5 py-1.5 text-[11.5px] hover:border-(--accent)"
      onclick={load}
    >
      {t('server-activity-refresh')}
    </button>
  </div>

  <div class="mt-2.5 min-h-0 flex-1 overflow-y-auto rounded-lg border border-(--border)">
    <table class="w-full text-left text-[12px]">
      <thead class="sticky top-0 bg-(--bg-2) text-[10.5px] tracking-wide text-(--text-muted) uppercase">
        <tr>
          <th class="w-48 px-2.5 py-2 font-medium">{t('server-activity-col-time')}</th>
          <th class="w-48 px-2.5 py-2 font-medium">{t('server-activity-col-event')}</th>
          <th class="px-2.5 py-2 font-medium">{t('server-activity-col-detail')}</th>
        </tr>
      </thead>
      <tbody>
        {#if loading}
          <tr><td colspan="3" class="px-2.5 py-4 text-(--text-muted)">{t('common-loading')}</td></tr>
        {:else if entries.length === 0}
          <tr><td colspan="3" class="px-2.5 py-4 text-(--text-muted)">{t('server-activity-empty')}</td></tr>
        {:else}
          {#each entries as entry, i (`${entry.at}-${i}`)}
            <tr class="border-t border-(--border) hover:bg-(--bg-subtle)">
              <td class="px-2.5 py-1.5 text-(--text-muted)">{formatTimestamp(entry.at)}</td>
              <td class="px-2.5 py-1.5 font-medium">{kindLabel(entry.kind)}</td>
              <td class="px-2.5 py-1.5 font-mono text-[11px] text-(--text-muted)">{entry.detail}</td>
            </tr>
          {/each}
        {/if}
      </tbody>
    </table>
  </div>
</div>
