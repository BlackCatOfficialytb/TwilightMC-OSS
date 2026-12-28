<script>
  import { onMount } from 'svelte';
  import { tauriInvoke, tauriListen } from './tauri';
  import { pushOverlay, popOverlay } from './overlays.js';
  import { toast } from './alerts.svelte.js';
  import ProgressBar from './ProgressBar.svelte';
  import SecurityBadge from './SecurityBadge.svelte';
  import { t } from './i18n.svelte.ts';

  let { instance, folder, result, onclose, onapplied } = $props();

  let checked = $state({});
  let applying = $state(false);
  let progress = $state(null);
  let applyResults = $state(null);
  let applyError = $state('');

  function itemKey(item) {
    return `${item.old_filename}::${item.old_sha1 ?? ''}`;
  }

  function isConfirmedMalware(item) {
    const raw = item?.security?.status ?? item?.security ?? '';
    const kind = String(raw).toLowerCase().replace(/[\s_]+/g, '');
    return kind.includes('confirmedmalware') || kind.includes('malware');
  }

  $effect(() => {
    const next = {};
    for (const item of result?.updates ?? []) {
      next[itemKey(item)] = !isConfirmedMalware(item);
    }
    checked = next;
  });

  const updates = $derived(result?.updates ?? []);
  const selectedItems = $derived(
    updates.filter((item) => checked[itemKey(item)] && !isConfirmedMalware(item)),
  );
  const updatedList = $derived(
    (applyResults ?? []).filter((r) => r?.status === 'updated'),
  );
  const blockedList = $derived(
    (applyResults ?? []).filter((r) => r?.status === 'blocked_malware'),
  );
  const failedList = $derived(
    (applyResults ?? []).filter((r) => r?.status === 'failed'),
  );

  function selectAll() {
    const next = {};
    for (const item of updates) {
      next[itemKey(item)] = !isConfirmedMalware(item);
    }
    checked = next;
  }

  function selectNone() {
    const next = {};
    for (const item of updates) {
      next[itemKey(item)] = false;
    }
    checked = next;
  }

  function toggle(item) {
    if (isConfirmedMalware(item) || applying) return;
    const key = itemKey(item);
    checked = { ...checked, [key]: !checked[key] };
  }

  function providerLabel(provider) {
    return provider === 'curseforge'
      ? t('content-update-provider-curseforge')
      : t('content-update-provider-modrinth');
  }

  function folderLabel(dir) {
    if (dir === 'resourcepacks') return t('edit-resourcepacks');
    if (dir === 'shaderpacks') return t('edit-shaderpacks');
    return t('edit-mods');
  }

  async function applySelected() {
    if (applying || selectedItems.length === 0) return;
    const blocked = selectedItems.filter(isConfirmedMalware);
    if (blocked.length > 0) {
      toast(t('security-block-malware'), 'error');
      return;
    }
    applying = true;
    applyResults = null;
    applyError = '';
    progress = null;
    const expectedTaskId = `content-updates-${instance.id}-${folder}`;
    let unlisten = null;
    try {
      unlisten = await tauriListen('download-progress', (e) => {
        const p = e?.payload;
        if (p?.task_id === expectedTaskId) {
          progress = p;
        }
      });
    } catch {
      // plain web build
    }
    try {
      const res = await tauriInvoke('apply_content_updates', {
        instanceId: instance.id,
        folder,
        items: selectedItems,
      });
      applyResults = res ?? [];
      const okCount = applyResults.filter((r) => r?.status === 'updated').length;
      const failCount = applyResults.filter((r) => r?.status === 'failed').length;
      const blockCount = applyResults.filter((r) => r?.status === 'blocked_malware').length;
      if (okCount > 0 && failCount === 0 && blockCount === 0) {
        toast(t('content-update-summary-updated', { count: okCount }), 'success');
      } else if (okCount > 0) {
        toast(t('content-update-summary-updated', { count: okCount }), 'warning');
      } else if (failCount > 0) {
        toast(t('content-update-summary-failed', { count: failCount }), 'error');
      } else if (blockCount > 0) {
        toast(t('content-update-summary-blocked', { count: blockCount }), 'error');
      }
      await onapplied?.(applyResults);
    } catch (e) {
      applyError = String(e);
      toast(`${t('content-update-check-failed')}: ${String(e)}`, 'error');
    } finally {
      unlisten?.();
      applying = false;
    }
  }

  onMount(() => {
    const closer = pushOverlay(() => {
      if (!applying) onclose?.();
    });
    return () => popOverlay(closer);
  });
</script>

<div
  class="fixed inset-0 z-50 flex items-center justify-center bg-black/60 p-6"
  role="presentation"
  onclick={(e) => {
    if (e.target === e.currentTarget && !applying) onclose?.();
  }}
  onkeydown={(e) => {
    if (e.key === 'Escape' && !applying) onclose?.();
  }}
>
  <div
    role="dialog"
    aria-modal="true"
    aria-labelledby="content-updates-title"
    class="flex max-h-[85vh] w-full max-w-4xl flex-col overflow-hidden rounded-lg border border-(--border) bg-(--bg-surface) shadow-2xl"
  >
    <div class="flex items-start justify-between gap-3 border-b border-(--border) px-5 py-4">
      <div class="min-w-0">
        <h2 id="content-updates-title" class="text-[15px] font-semibold">
          {t('content-update-modal-title')}
        </h2>
        <p class="mt-0.5 text-[11px] text-(--text-muted)">
          {t('content-update-modal-subtitle', {
            folder: folderLabel(folder),
            version: result?.mc_version || instance.minecraft_version || '—',
          })}
          {#if result?.up_to_date_count > 0}
            · {t('content-update-up-to-date', { count: result.up_to_date_count })}
          {/if}
        </p>
      </div>
      <button
        type="button"
        class="rounded px-2 py-1 text-[13px] text-(--text-muted) hover:bg-(--bg-subtle) hover:text-(--text-main) disabled:opacity-40"
        disabled={applying}
        aria-label={t('common-close')}
        onclick={() => onclose?.()}
      >
        ✕
      </button>
    </div>

    <div class="min-h-0 flex-1 space-y-3 overflow-y-auto px-5 py-4">
      {#if result?.managed_modpack}
        <div
          role="alert"
          class="rounded border border-amber-500/40 bg-amber-500/10 px-3 py-2 text-[11px] leading-relaxed text-amber-400"
        >
          {t('content-update-managed-warning', {
            kind: result.managed_modpack_kind || 'modpack',
          })}
        </div>
      {/if}

      {#if result?.skipped_no_cf_key_count > 0}
        <div class="rounded border border-(--border) bg-(--bg-subtle) px-3 py-2 text-[11px] text-(--text-muted)">
          {t('content-update-skipped-cf-key', { count: result.skipped_no_cf_key_count })}
        </div>
      {/if}

      {#if result?.errors?.length > 0}
        <div class="rounded border border-rose-500/30 bg-rose-500/10 px-3 py-2 text-[11px] text-rose-300">
          <div class="font-medium">{t('content-update-check-errors')}</div>
          <ul class="mt-1 list-disc space-y-0.5 pl-4">
            {#each result.errors as err, idx (`err-${idx}`)}
              <li>{err}</li>
            {/each}
          </ul>
        </div>
      {/if}

      <div class="flex items-center gap-2">
        <button
          type="button"
          class="rounded border border-(--border) px-2.5 py-1 text-[11px] text-(--text-muted) hover:bg-(--bg-subtle) hover:text-(--text-main) disabled:opacity-40"
          disabled={applying || updates.length === 0}
          onclick={selectAll}
        >
          {t('content-update-select-all')}
        </button>
        <button
          type="button"
          class="rounded border border-(--border) px-2.5 py-1 text-[11px] text-(--text-muted) hover:bg-(--bg-subtle) hover:text-(--text-main) disabled:opacity-40"
          disabled={applying || updates.length === 0}
          onclick={selectNone}
        >
          {t('content-update-select-none')}
        </button>
      </div>

      <div class="overflow-x-auto rounded border border-(--border) bg-(--bg-subtle)">
        <table class="w-full text-[12px]">
          <thead>
            <tr class="border-b border-(--border) text-left text-[10px] font-semibold uppercase tracking-wide text-(--text-muted)">
              <th class="w-9 px-2 py-2"><span class="sr-only">{t('content-update-select-all')}</span></th>
              <th class="min-w-44 px-2 py-2">{t('content-update-col-name')}</th>
              <th class="min-w-36 px-2 py-2">{t('content-update-col-version')}</th>
              <th class="w-24 px-2 py-2">{t('content-update-col-provider')}</th>
              <th class="w-24 px-2 py-2">{t('content-update-col-channel')}</th>
              <th class="min-w-36 px-2 py-2">{t('content-update-col-security')}</th>
            </tr>
          </thead>
          <tbody>
            {#each updates as item (itemKey(item))}
              {@const blocked = isConfirmedMalware(item)}
              <tr class="border-b border-(--border) last:border-b-0 {blocked ? 'bg-rose-500/5' : 'hover:bg-(--bg-canvas)'}">
                <td class="px-2 py-2">
                  <input
                    type="checkbox"
                    class="h-3.5 w-3.5 accent-(--accent)"
                    checked={!!checked[itemKey(item)] && !blocked}
                    disabled={blocked || applying}
                    aria-label={item.display_name}
                    onchange={() => toggle(item)}
                  />
                </td>
                <td class="min-w-0 px-2 py-2">
                  <div class="flex flex-wrap items-center gap-1.5">
                    <span class="font-semibold">{item.display_name}</span>
                    {#if item.was_disabled}
                      <span class="rounded bg-(--bg-canvas) px-1.5 py-0.5 text-[9px] font-medium uppercase tracking-wide text-(--text-muted)">
                        {t('content-update-disabled-tag')}
                      </span>
                    {/if}
                  </div>
                  <div class="truncate text-[10px] text-(--text-muted)" title={item.old_filename}>
                    {item.old_filename} → {item.new_filename}
                  </div>
                  {#if blocked}
                    <div class="mt-0.5 text-[10px] font-medium text-rose-400">
                      {t('content-update-blocked-malware')}
                    </div>
                  {/if}
                </td>
                <td class="px-2 py-2 font-mono text-[11px] text-(--text-muted)">
                  {item.current_version || '—'} → <span class="text-(--text-main)">{item.new_version || '—'}</span>
                </td>
                <td class="px-2 py-2 text-[11px] text-(--text-muted)">
                  {providerLabel(item.provider)}
                </td>
                <td class="px-2 py-2">
                  <span class="rounded bg-(--bg-canvas) px-1.5 py-0.5 text-[10px] uppercase tracking-wide text-(--text-muted)">
                    {item.version_type || 'unknown'}
                  </span>
                </td>
                <td class="px-2 py-2">
                  <SecurityBadge
                    status={item.security}
                    reason={item.security?.reason ?? ''}
                    modgradeUrl={item.modgrade_url || 'https://modgrade.com'}
                    modrinthVerified={!!item.modrinth_verified}
                    compact={false}
                  />
                </td>
              </tr>
            {:else}
              <tr>
                <td colspan="6" class="px-3 py-4 text-center text-(--text-muted)">
                  {t('content-update-no-updates')}
                </td>
              </tr>
            {/each}
          </tbody>
        </table>
      </div>

      {#if progress}
        <div class="rounded border border-(--border) bg-(--bg-subtle) p-3">
          <ProgressBar
            label={progress.label}
            percent={progress.percent}
            indeterminate={progress.indeterminate}
            stage={progress.stage}
            detail={`${progress.completed_files ?? 0}/${progress.total_files ?? selectedItems.length}`}
          />
        </div>
      {/if}

      {#if applyError}
        <p role="alert" class="rounded border border-rose-500/40 bg-rose-500/10 px-3 py-2 text-[12px] text-rose-300">
          {applyError}
        </p>
      {/if}

      {#if applyResults}
        <div class="space-y-1.5 rounded border border-(--border) bg-(--bg-subtle) p-3 text-[12px]">
          {#if updatedList.length > 0}
            <p class="text-emerald-400">{t('content-update-summary-updated', { count: updatedList.length })}</p>
          {/if}
          {#if blockedList.length > 0}
            <p class="text-rose-400">{t('content-update-summary-blocked', { count: blockedList.length })}</p>
          {/if}
          {#if failedList.length > 0}
            <div class="text-rose-400">
              <div class="font-medium">{t('content-update-summary-failed', { count: failedList.length })}</div>
              <ul class="mt-1 list-disc space-y-0.5 pl-4 text-[11px]">
                {#each failedList as fail (`fail-${fail.old_filename}`)}
                  <li><span class="font-mono">{fail.old_filename}</span>: {fail.error}</li>
                {/each}
              </ul>
            </div>
          {/if}
        </div>
      {/if}
    </div>

    <div class="flex items-center justify-end gap-2 border-t border-(--border) px-5 py-3">
      <button
        type="button"
        class="rounded border border-(--border) px-3 py-1.5 text-[12px] text-(--text-muted) hover:bg-(--bg-subtle) hover:text-(--text-main) disabled:opacity-40"
        disabled={applying}
        onclick={() => onclose?.()}
      >
        {t('common-close')}
      </button>
      <button
        type="button"
        class="rounded bg-(--accent) px-4 py-1.5 text-[12px] font-medium text-(--on-accent) hover:bg-(--accent-hover) disabled:opacity-40"
        disabled={applying || selectedItems.length === 0}
        onclick={applySelected}
      >
        {applying
          ? t('content-update-applying')
          : t('content-update-apply', { count: selectedItems.length })}
      </button>
    </div>
  </div>
</div>
