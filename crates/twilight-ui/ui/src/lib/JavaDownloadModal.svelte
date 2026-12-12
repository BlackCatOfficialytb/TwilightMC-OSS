<script>
  import { onMount } from 'svelte';
  import { tauriInvoke, tauriListen } from './tauri';
  import { pushOverlay, popOverlay } from './overlays.js';
  import ProgressBar from './ProgressBar.svelte';
  import { t } from './i18n.svelte.ts';

  let { majors = [], initialVendor = 'adoptium', initialImageType = 'jre', onclose, oninstalled } = $props();

  const VENDORS = [
    { id: 'adoptium', label: 'Eclipse Temurin', majors: [8,11,17,21,25], types: ['jre','jdk'] },
    { id: 'mojang', label: 'Mojang Official', majors: [8,17,21,25], types: ['jre'] },
    { id: 'azul', label: 'Azul Zulu', majors: [8,11,17,21,25], types: ['jre','jdk'] },
    { id: 'liberica', label: 'BellSoft Liberica', majors: [8,11,17,21,25], types: ['jre','jdk'] },
    { id: 'corretto', label: 'Amazon Corretto', majors: [8,11,17,21,25], types: ['jdk'] },
    { id: 'microsoft', label: 'Microsoft OpenJDK', majors: [11,17,21,25], types: ['jdk'] },
    { id: 'graalvm', label: 'Oracle GraalVM', majors: [17,21,25], types: ['jdk'] },
    { id: 'openlogic', label: 'OpenLogic OpenJDK', majors: [8,11,17,21,25], types: ['jre','jdk'] },
  ];

  // svelte-ignore state_referenced_locally
  let vendor = $state(initialVendor);
  let major = $state(21);
  // svelte-ignore state_referenced_locally
  let imageType = $state(initialImageType);
  let busy = $state(false);
  let installedPath = $state('');
  let error = $state('');
  let progress = $state(null);

  const vendorDef = $derived(VENDORS.find((v) => v.id === vendor) ?? VENDORS[0]);
  const allowedMajors = $derived.by(() => {
    const base = vendorDef.majors;
    if (Array.isArray(majors) && majors.length) {
      const wanted = majors.map(Number).filter((m) => base.includes(m));
      return wanted.length ? wanted : base;
    }
    return base;
  });
  const allowedTypes = $derived(vendorDef.types);

  $effect(() => { if (!allowedMajors.includes(major)) major = allowedMajors[0] ?? 21; });
  $effect(() => { if (!allowedTypes.includes(imageType)) imageType = allowedTypes[0] ?? 'jre'; });

  function close() { if (busy) return; onclose?.(); }
  onMount(() => { const closer = pushOverlay(() => (busy ? undefined : onclose?.())); return () => popOverlay(closer); });

  async function download() {
    if (busy) return;
    busy = true; error = ''; installedPath = ''; progress = null;
    let unlisten = null;
    const taskId = `java-download-${vendor}-${major}-${imageType}`;
    try {
      unlisten = await tauriListen('download-progress', (e) => { if (e.payload?.task_id === taskId) progress = e.payload; });
      const installed = await tauriInvoke('download_java_runtime', { vendor, major, imageType });
      const path = String(installed?.executable ?? installed?.home ?? installed?.path ?? '');
      installedPath = path;
      await oninstalled?.(installed ?? path);
    } catch (e) { error = String(e); }
    finally { if (unlisten) unlisten(); busy = false; }
  }
</script>

<div class="fixed inset-0 z-[70] flex items-center justify-center" style="background: var(--scrim)" role="presentation" onclick={(e) => { if (e.target === e.currentTarget) close(); }}>
  <div role="dialog" aria-modal="true" aria-label={t('settings-java-autodownload-title')} class="w-[560px] max-w-[95vw] rounded-lg border border-(--border-1) bg-(--bg-2) shadow-2xl animate-[fade-in_120ms_ease-out]">
    <div class="flex items-start justify-between gap-3 border-b border-(--border-1) px-4 py-3">
      <div class="min-w-0">
        <h3 class="text-(--step-heading) font-semibold text-(--fg-1)">{t('settings-java-autodownload-title')}</h3>
        <p class="mt-1 text-[12px] text-(--fg-2)">{t('settings-java-autodownload-desc')}</p>
      </div>
      <button class="shrink-0 text-(--fg-2) hover:text-(--fg-1) disabled:opacity-40" disabled={busy} aria-label={t('crash-close')} onclick={close}>×</button>
    </div>

    <div class="space-y-3 px-4 py-4">
      <label class="block">
        <div class="text-[11px] font-semibold uppercase tracking-wide text-(--fg-2)">{t('java-download-vendor')}</div>
        <select class="mt-1 h-9 w-full rounded border border-(--border-1) bg-(--bg-3) px-2 text-[13px] text-(--fg-1)" bind:value={vendor} disabled={busy}>
          {#each VENDORS as v (v.id)}<option value={v.id}>{v.label}</option>{/each}
        </select>
      </label>
      <div class="grid grid-cols-2 gap-3">
        <label class="block">
          <div class="text-[11px] font-semibold uppercase tracking-wide text-(--fg-2)">{t('java-download-major')}</div>
          <select class="mt-1 h-9 w-full rounded border border-(--border-1) bg-(--bg-3) px-2 text-[13px] text-(--fg-1)" bind:value={major} disabled={busy}>
            {#each allowedMajors as m (m)}<option value={m}>Java {m}</option>{/each}
          </select>
        </label>
        <label class="block">
          <div class="text-[11px] font-semibold uppercase tracking-wide text-(--fg-2)">{t('java-download-image-type')}</div>
          <select class="mt-1 h-9 w-full rounded border border-(--border-1) bg-(--bg-3) px-2 text-[13px] text-(--fg-1)" bind:value={imageType} disabled={busy}>
            {#each allowedTypes as type (type)}<option value={type}>{type.toUpperCase()}</option>{/each}
          </select>
        </label>
      </div>

      {#if error}
        <p class="rounded border border-rose-500/30 bg-rose-500/10 p-2 text-[11px] text-rose-400">{t('java-download-error', { error })}</p>
      {:else if busy}
        <div class="space-y-2">
          <p class="text-[12px] text-(--accent-1)">{t('java-download-working', { major })}</p>
          {#if progress}
            <ProgressBar label={progress.label} percent={progress.percent} indeterminate={progress.indeterminate} stage={progress.stage} detail={`${progress.completed_files ?? 0}/${progress.total_files ?? 0}`} />
          {/if}
        </div>
      {:else if installedPath}
        <p class="break-all text-[12px] text-(--accent-1)" title={installedPath}>{t('java-download-done', { major, path: installedPath })}</p>
      {/if}
    </div>

    <div class="flex items-center justify-end gap-2 border-t border-(--border-1) px-4 py-3">
      <button class="rounded px-3 py-1.5 text-[12px] text-(--fg-2) hover:bg-(--bg-3) hover:text-(--fg-1) disabled:opacity-40" disabled={busy} onclick={close}>{t('crash-close')}</button>
      <button class="rounded bg-(--accent-1) px-4 py-1.5 text-[12px] font-medium text-(--on-accent) hover:bg-(--accent-1-hover) disabled:opacity-40" disabled={busy || !allowedMajors.length} onclick={download}>{t('java-download-action')}</button>
    </div>
  </div>
</div>

<style>
  @keyframes fade-in { from { opacity: 0; transform: translateY(4px); } to { opacity: 1; transform: translateY(0); } }
</style>
