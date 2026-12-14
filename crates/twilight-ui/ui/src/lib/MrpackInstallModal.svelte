<script>
  import { tauriInvoke, tauriListen } from './tauri';
  // Global .mrpack drop target: shows the pack's identity (name, summary,
  // target version, loader, file counts) and installs it into a new managed
  // instance named by the input. The parent owns grid refresh + selection.
  import { onMount } from 'svelte';
  import { pushOverlay, popOverlay } from './overlays.js';
  import ProgressBar from './ProgressBar.svelte';
  import { t } from './i18n.svelte.ts';
  import SecurityBadge from './SecurityBadge.svelte';

  let { path, onclose, oninstalled } = $props();

  let info = $state(null);
  let inspectError = $state('');
  let name = $state('');
  let busy = $state(false);
  let error = $state('');
  let progress = $state(null);
  let security = $state([]);
  // Fail closed (P2-11): Install stays blocked until a scan completes.
  let securityBlocked = $state(true);
  let securityError = $state('');

  function fmtSize(bytes) {
    if (bytes >= 1024 * 1024) return `${(bytes / 1024 / 1024).toFixed(1)} MB`;
    if (bytes >= 1024) return `${(bytes / 1024).toFixed(0)} KB`;
    return `${bytes} B`;
  }

  function loaderLabel() {
    if (!info || !info.loader) return t('install-vanilla');
    return info.loader[0].toUpperCase() + info.loader.slice(1) + (info.loader_version ? ` ${info.loader_version}` : ` ${t('install-latest-stable')}`);
  }

  onMount(async () => {
    const closer = pushOverlay(() => onclose?.());
    try {
      info = await tauriInvoke('inspect_modpack', { pathOrUrl: path });
      name = info.name;
      // Modgrade + malware scan of pack contents; non-blocking on offline,
      // blocks confirmed malware
      try {
        security = await tauriInvoke('security_check_modpack', { path });
        securityError = '';
        securityBlocked = (security ?? []).some(
          (r) =>
            String(r?.status?.status ?? r?.status ?? '')
              .toLowerCase()
              .replace(/[\s_]+/g, '') === 'confirmedmalware',
        );
      } catch (e) {
        // Fail closed: a scan that errored must never silently allow install.
        security = [];
        securityError = String(e);
        securityBlocked = true;
      }
    } catch (e) {
      inspectError = String(e);
    }
    return () => popOverlay(closer);
  });

  async function install() {
    if (busy || securityBlocked) return;
    busy = true;
    error = '';
    progress = null;
    let unlisten = null;
    try {
      unlisten = await tauriListen('download-progress', (e) => { progress = e.payload; });
      const id = await tauriInvoke('install_mrpack', {
        pathOrUrl: path,
        instanceName: name.trim(),
      });
      oninstalled?.(id);
    } catch (e) {
      error = String(e);
    } finally {
      if (unlisten) unlisten();
      busy = false;
    }
  }
</script>

<div
  class="fixed inset-0 z-50 flex items-center justify-center bg-black/60"
  role="presentation"
  onclick={(e) => {
    if (e.target === e.currentTarget) onclose?.();
  }}
  onkeydown={(e) => e.key === 'Escape' && onclose?.()}
>
  <div class="w-[480px] overflow-hidden rounded-lg border border-(--border) bg-(--bg-surface) shadow-2xl">
    <div class="flex items-center justify-between border-b border-(--border) px-4 py-3">
      <h3 class="text-sm font-semibold">{t('install-title')}</h3>
      <button class="text-(--text-muted) hover:text-(--text-main)" onclick={() => onclose?.()}>✕</button>
    </div>

    {#if inspectError}
      <div class="p-4">
        <div class="rounded border border-rose-500/30 bg-rose-500/10 p-3 text-[12px] text-rose-400">
          {inspectError}
        </div>
        <p class="mt-2 break-all text-[11px] text-(--text-muted)" title={path}>{path}</p>
      </div>
    {:else if !info}
      <div class="p-6 text-center text-[12px] text-(--text-muted)">{t('install-reading')}</div>
    {:else}
      <div class="p-4">
        <div class="rounded border border-(--border) bg-(--bg-subtle) p-3">
          <div class="text-[13px] font-semibold" title={info.name}>{info.name}</div>
          {#if info.summary}
            <p class="mt-1 line-clamp-3 text-[11px] text-(--text-muted)">{info.summary}</p>
          {/if}
          <div class="mt-2 flex flex-wrap gap-1.5">
            <span class="rounded bg-(--accent)/15 px-2 py-0.5 text-[10px] font-medium text-(--accent)">
              MC {info.game_version || '?'}
            </span>
            <span class="rounded bg-(--bg-canvas) px-2 py-0.5 text-[10px] font-medium text-(--text-muted)">
              {loaderLabel()}
            </span>
            <span class="rounded bg-(--bg-canvas) px-2 py-0.5 text-[10px] font-medium text-(--text-muted)" title={t('install-downloaded-title', { downloads: info.download_count, overrides: info.override_count })}>
              {t('install-files', { count: info.file_count })}
            </span>
            <span class="rounded bg-(--bg-canvas) px-2 py-0.5 text-[10px] font-medium text-(--text-muted)">
              {fmtSize(info.archive_size)}
            </span>
          </div>
        </div>

        <div class="mt-3 rounded border border-(--border) bg-(--bg-subtle) p-2 text-[11px]">
          <div class="flex items-center justify-between gap-2"><span class="font-semibold">{t('security-section')}</span><a class="text-(--accent) hover:underline" href="https://modgrade.com" target="_blank" rel="noreferrer">Modgrade</a></div>
          {#if security.length}
            <div class="mt-1 flex flex-wrap gap-1.5">
              {#each security.slice(0,8) as r (r.filename)}
                <SecurityBadge status={r.status?.status ?? r.status ?? 'not_checked'} reason={r.status?.reason ?? r.reason ?? ''} modgradeUrl={r.modgrade_url ?? 'https://modgrade.com'} compact={true} />
              {/each}
            </div>
          {:else}<p class="mt-1 text-(--text-muted)">{t('security-not-checked')}</p>{/if}
          {#if securityError}<p class="mt-1 text-rose-400">{t('security-scan-failed')} {securityError}</p>{/if}
          {#if securityBlocked && !securityError}<p class="mt-1 text-rose-400">{t('security-block-malware')}</p>{/if}
        </div>

        <label class="mt-4 block text-[11px] font-semibold uppercase tracking-wide text-(--text-muted)" for="mrpack-name">{t('install-instance-name')}</label>
        <input
          id="mrpack-name"
          class="mt-2 h-9 w-full rounded border border-(--border) bg-(--bg-subtle) px-2.5 text-[13px] outline-none placeholder:text-(--text-muted) focus:border-(--accent)"
          placeholder={t('install-instance-name')}
          bind:value={name}
        />

        {#if busy && progress}
          <div class="mt-3"><ProgressBar label={progress.label} percent={progress.percent} indeterminate={progress.indeterminate} stage={progress.stage} detail={`${progress.completed_files ?? 0}/${progress.total_files ?? 0}`} /></div>
        {/if}
        {#if error}
          <p class="mt-3 text-[12px] text-red-400">{error}</p>
        {/if}
      </div>

      <div class="flex items-center justify-end gap-2 border-t border-(--border) px-4 py-3">
        <button
          class="rounded px-3 py-1.5 text-[12px] text-(--text-muted) hover:text-(--text-main)"
          onclick={() => onclose?.()}
        >
          {t('common-cancel')}
        </button>
        <button
          class="rounded bg-(--accent) px-4 py-1.5 text-[12px] font-medium text-(--on-accent) hover:bg-(--accent-hover) disabled:opacity-40"
          disabled={busy || !name.trim() || securityBlocked}
          title={t('install-title-attr')}
          onclick={install}
        >
          {busy ? t('install-busy') : t('install-confirm')}
        </button>
      </div>
    {/if}
  </div>
</div>
