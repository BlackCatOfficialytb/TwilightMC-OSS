<script>
  // Crisp security pill + clickable Modgrade link. Non-blocking except
  // ConfirmedMalware. `status` is a `malware_detector::SecurityStatus`.
  import { tauriInvoke } from './tauri';
  import { t } from './i18n.svelte.ts';

  let { status = 'not_checked', reason = '', modgradeUrl = 'https://modgrade.com', modrinthVerified = false, compact = false } = $props();

  const kind = $derived(String(status ?? 'not_checked').toLowerCase().replace(/[\s_]+/g, ''));
  const isConfirmed = $derived(kind.includes('confirmedmalware') || kind.includes('malware'));
  const isWarning = $derived(kind.includes('warning'));
  const isUnverified = $derived(kind.includes('unverified') || kind.includes('purged'));
  const isPassed = $derived(kind.includes('passed') || kind.includes('nothingfound'));
  const cls = $derived(
    isConfirmed ? 'bg-rose-500/20 text-rose-400 border-rose-500/40'
      : isWarning ? 'bg-amber-500/20 text-amber-500 border-amber-500/40'
        : isUnverified ? 'bg-amber-500/15 text-amber-500 border-amber-500/30'
          : isPassed ? 'bg-green-500/15 text-green-500 border-green-500/30'
            : 'bg-(--bg-3) text-(--text-muted) border-(--border)',
  );
  const label = $derived(
    isConfirmed ? t('security-confirmed-malware')
      : isWarning ? t('security-warning')
        : isUnverified ? t('security-unverified')
          : isPassed ? t('security-passed')
            : t('security-not-checked'),
  );

  async function open(e) {
    e?.preventDefault();
    const url = modgradeUrl || 'https://modgrade.com';
    try { await tauriInvoke('open_external_url', { url }); } catch { try { window.open(url, '_blank', 'noopener'); } catch {} }
  }
</script>

<span class="inline-flex items-center gap-1" title={reason || label}>
  <span class="rounded border px-1.5 py-0.5 text-[9px] font-semibold uppercase tracking-wide {cls}">
    {label}{#if modrinthVerified && isPassed}<span class="ml-1 normal-case opacity-70">· Modrinth</span>{/if}
  </span>
  {#if !compact}
    <button type="button" class="text-[9px] text-(--accent) hover:underline" onclick={open} title="Modgrade">Modgrade</button>
  {/if}
</span>
