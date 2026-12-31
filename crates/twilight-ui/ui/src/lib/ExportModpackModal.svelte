<script>
  import { untrack } from 'svelte';
  import { tauriInvoke } from './tauri';
  import { t } from './i18n.svelte.ts';
  import { toast } from './alerts.svelte.js';

  let { instance, initialFormat = 'twpack', onclose, onexported } = $props();

  let format = $state(untrack(() => initialFormat));
  let name = $state(untrack(() => instance?.name ?? ''));
  let version = $state('');
  let summary = $state('');
  let author = $state('');

  let overridePaths = $state([]);
  let pathsLoading = $state(false);
  let excluded = $state([]);

  let packwizIntegration = $state(false);
  let compMethod = $state('LZMA2');
  let compLevel = $state(5);
  let compDict = $state('');
  let compWord = $state('');
  let compSolid = $state(true);
  let compThreads = $state('');

  let sevenz = $state(null);
  let busy = $state(false);
  let notice = $state('');
  let errorMsg = $state('');

  const METHODS = ['LZMA2', 'LZMA', 'PPMd', 'BZip2', 'Deflate', 'Copy'];
  const LEVELS = [0, 1, 3, 5, 7, 9];

  $effect(() => {
    const id = instance?.id;
    if (id) void loadPaths(id);
  });

  $effect(() => {
    void loadSevenz();
  });

  async function loadPaths(id) {
    pathsLoading = true;
    try {
      const rows = await tauriInvoke('list_instance_override_paths', { instanceId: id });
      overridePaths = Array.isArray(rows) ? rows : [];
    } catch {
      overridePaths = [];
    } finally {
      pathsLoading = false;
    }
  }

  async function loadSevenz() {
    try {
      sevenz = await tauriInvoke('check_sevenz_cli');
    } catch {
      sevenz = null;
    }
  }

  function isIncluded(path) {
    const trimmed = path.replace(/\/$/, '');
    return !excluded.some((item) => {
      const base = item.replace(/\/$/, '');
      return trimmed === base || trimmed.startsWith(base + '/');
    });
  }

  function togglePath(path) {
    if (excluded.includes(path)) excluded = excluded.filter((item) => item !== path);
    else excluded = [...excluded, path];
  }

  function selectAll() {
    excluded = [];
  }

  function selectNone() {
    excluded = overridePaths.filter((p) => !p.endsWith('/')).slice();
  }

  function depthOf(path) {
    const trimmed = path.replace(/\/$/, '');
    return Math.max(0, trimmed.split('/').length - 1);
  }

  function compressionPayload() {
    const num = (value) => {
      if (value === '' || value === null || value === undefined) return null;
      const n = Number(value);
      return Number.isFinite(n) && n > 0 ? Math.trunc(n) : null;
    };
    return {
      method: compMethod,
      level: Number(compLevel),
      dict_size: compDict.trim() || null,
      word_size: num(compWord),
      solid: Boolean(compSolid),
      threads: num(compThreads),
    };
  }

  function baseFileName() {
    return String(instance?.name || instance?.id || 'instance').replace(/[\\/:*?"<>|]/g, '_');
  }

  async function runExport() {
    if (busy) return;
    busy = true;
    notice = '';
    errorMsg = '';
    try {
      const meta = {
        name: name.trim(),
        version: version.trim(),
        summary: summary.trim(),
        author: author.trim(),
      };
      if (format === 'packwiz') {
        const open = window.__TAURI__?.dialog?.open;
        if (!open) throw new Error(t('status-file-picker-unavailable'));
        const picked = await open({
          directory: true,
          multiple: false,
          title: t('export-dialog-title-packwiz'),
        });
        const destDir = typeof picked === 'string' ? picked : null;
        if (!destDir) return;
        const path = await tauriInvoke('export_instance_packwiz', {
          instanceId: instance.id,
          destDir,
          options: meta,
        });
        notice = t('export-done', { path });
        toast(notice, 'success');
        onexported?.(path);
        return;
      }
      const save = window.__TAURI__?.dialog?.save;
      if (!save) throw new Error(t('status-file-picker-unavailable'));
      const ext = format === 'mrpack' ? 'mrpack' : 'twpack';
      const dest = await save({
        title:
          format === 'mrpack' ? t('export-dialog-title-mrpack') : t('export-dialog-title-twpack'),
        defaultPath: `${baseFileName()}.${ext}`,
        filters: [
          {
            name: format === 'mrpack' ? t('filter-mrpack') : t('filter-twilight-pack'),
            extensions: [ext],
          },
        ],
      });
      if (!dest) return;
      let path;
      if (format === 'mrpack') {
        path = await tauriInvoke('export_instance_mrpack', {
          instanceId: instance.id,
          destPath: dest,
          options: {
            name: meta.name,
            version: meta.version,
            summary: meta.summary,
            override_include: [],
            override_exclude: excluded,
          },
        });
      } else {
        path = await tauriInvoke('export_instance_twpack', {
          instanceId: instance.id,
          destPath: dest,
          options: {
            name: meta.name,
            version: meta.version,
            summary: meta.summary,
            author: meta.author,
            override_include: [],
            override_exclude: excluded,
            packwiz_integration: packwizIntegration,
            compression: compressionPayload(),
          },
        });
      }
      notice = t('export-done', { path });
      toast(notice, 'success');
      onexported?.(path);
    } catch (e) {
      errorMsg = t('export-failed', { error: String(e) });
      toast(errorMsg, 'error');
    } finally {
      busy = false;
    }
  }
</script>

<div
  class="fixed inset-0 z-50 flex items-center justify-center bg-black/60 p-4"
  role="presentation"
  onclick={(e) => {
    if (e.target === e.currentTarget && !busy) onclose?.();
  }}
  onkeydown={(e) => {
    if (e.key === 'Escape' && !busy) onclose?.();
  }}
>
  <div
    class="flex max-h-[88vh] w-full max-w-[680px] flex-col overflow-hidden rounded-lg border border-(--border) bg-(--bg-surface) shadow-2xl"
    role="dialog"
    aria-modal="true"
    aria-label={t('export-modal-title')}
  >
    <div class="flex items-center justify-between border-b border-(--border) px-4 py-3">
      <h3 class="text-sm font-semibold">{t('export-modal-title')}</h3>
      <button
        type="button"
        class="rounded p-1 text-(--text-muted) hover:bg-(--bg-subtle) hover:text-(--text-main)"
        aria-label={t('export-close')}
        title={t('export-close')}
        onclick={() => !busy && onclose?.()}>✕</button
      >
    </div>

    <div class="min-h-0 flex-1 space-y-4 overflow-y-auto px-4 py-4 text-[12px]">
      <!-- Format selector -->
      <div>
        <div class="text-[11px] font-medium text-(--text-muted)">{t('export-format-label')}</div>
        <div class="mt-1.5 flex flex-wrap gap-1.5">
          <button
            type="button"
            class="rounded border px-3 py-1.5 text-[11px] font-medium transition-colors {format ===
            'mrpack'
              ? 'border-(--accent) bg-(--accent)/15 text-(--accent)'
              : 'border-(--border) text-(--text-muted) hover:border-(--accent) hover:text-(--text-main)'}"
            onclick={() => (format = 'mrpack')}
          >
            {t('export-format-mrpack')}
          </button>
          <button
            type="button"
            class="rounded border px-3 py-1.5 text-[11px] font-medium transition-colors {format ===
            'twpack'
              ? 'border-(--accent) bg-(--accent)/15 text-(--accent)'
              : 'border-(--border) text-(--text-muted) hover:border-(--accent) hover:text-(--text-main)'}"
            onclick={() => (format = 'twpack')}
          >
            {t('export-format-twpack')}
          </button>
          <button
            type="button"
            class="rounded border px-3 py-1.5 text-[11px] font-medium transition-colors {format ===
            'packwiz'
              ? 'border-(--accent) bg-(--accent)/15 text-(--accent)'
              : 'border-(--border) text-(--text-muted) hover:border-(--accent) hover:text-(--text-main)'}"
            onclick={() => (format = 'packwiz')}
          >
            {t('export-format-packwiz')}
          </button>
        </div>
      </div>

      <!-- Shared metadata -->
      <section class="rounded border border-(--border) bg-(--bg-subtle) p-3">
        <div class="text-[11px] font-semibold uppercase tracking-wide text-(--text-muted)">
          {t('export-meta-title')}
        </div>
        <div class="mt-2 grid gap-2 sm:grid-cols-2">
          <label class="block">
            <span class="block text-[11px] text-(--text-muted)">{t('export-name-label')}</span>
            <input
              type="text"
              class="mt-1 h-8 w-full rounded border border-(--border) bg-(--bg-surface) px-2 text-[12px] outline-none focus:border-(--accent)"
              placeholder={t('export-name-placeholder')}
              bind:value={name}
            />
          </label>
          <label class="block">
            <span class="block text-[11px] text-(--text-muted)">{t('export-version-label')}</span>
            <input
              type="text"
              class="mt-1 h-8 w-full rounded border border-(--border) bg-(--bg-surface) px-2 text-[12px] outline-none focus:border-(--accent)"
              placeholder={t('export-version-placeholder')}
              bind:value={version}
            />
          </label>
          <label class="block">
            <span class="block text-[11px] text-(--text-muted)">{t('export-summary-label')}</span>
            <input
              type="text"
              class="mt-1 h-8 w-full rounded border border-(--border) bg-(--bg-surface) px-2 text-[12px] outline-none focus:border-(--accent)"
              placeholder={t('export-summary-placeholder')}
              bind:value={summary}
            />
          </label>
          <label class="block">
            <span class="block text-[11px] text-(--text-muted)">{t('export-author-label')}</span>
            <input
              type="text"
              class="mt-1 h-8 w-full rounded border border-(--border) bg-(--bg-surface) px-2 text-[12px] outline-none focus:border-(--accent)"
              placeholder={t('export-author-placeholder')}
              bind:value={author}
            />
          </label>
        </div>
      </section>

      {#if format === 'mrpack'}
        <p class="rounded border border-(--border) bg-(--bg-subtle) p-3 text-[11px] text-(--text-muted)">
          {t('export-mrpack-note')}
        </p>
      {/if}

      {#if format === 'packwiz'}
        <p class="rounded border border-(--border) bg-(--bg-subtle) p-3 text-[11px] text-(--text-muted)">
          {t('export-packwiz-note')}
        </p>
      {/if}

      {#if format === 'twpack'}
        <section class="rounded border border-(--border) bg-(--bg-subtle) p-3">
          <label class="flex cursor-pointer items-center gap-2 text-[12px] font-medium">
            <input
              type="checkbox"
              class="h-3.5 w-3.5 accent-(--accent)"
              bind:checked={packwizIntegration}
            />
            <span>{t('export-twpack-packwiz-toggle')}</span>
          </label>
          <p class="mt-1 text-[11px] text-(--text-muted)">
            {t('export-twpack-packwiz-note')}
          </p>
        </section>

        <section class="rounded border border-(--border) bg-(--bg-subtle) p-3">
          <div class="text-[11px] font-semibold uppercase tracking-wide text-(--text-muted)">
            {t('export-compression-title')}
          </div>
          {#if sevenz && !sevenz.available}
            <p class="mt-2 rounded border border-amber-500/40 bg-amber-500/10 p-2 text-[11px] text-amber-500">
              {t('export-sevenz-missing')}
            </p>
          {:else if sevenz && sevenz.available}
            <p class="mt-2 text-[11px] text-(--text-muted)">
              {t('export-sevenz-available', { version: sevenz.version || sevenz.path || '7z' })}
            </p>
          {/if}
          <div class="mt-2 grid gap-2 sm:grid-cols-2">
            <label class="block">
              <span class="block text-[11px] text-(--text-muted)">{t('export-compression-method')}</span>
              <select
                class="mt-1 h-8 w-full rounded border border-(--border) bg-(--bg-surface) px-2 text-[12px]"
                bind:value={compMethod}
                disabled={sevenz && !sevenz.available}
              >
                {#each METHODS as method (method)}
                  <option value={method}>{method}</option>
                {/each}
              </select>
            </label>
            <label class="block">
              <span class="block text-[11px] text-(--text-muted)">{t('export-compression-level')}</span>
              <select
                class="mt-1 h-8 w-full rounded border border-(--border) bg-(--bg-surface) px-2 text-[12px]"
                bind:value={compLevel}
                disabled={sevenz && !sevenz.available}
              >
                {#each LEVELS as level (level)}
                  <option value={level}>{level}</option>
                {/each}
              </select>
            </label>
            <label class="block">
              <span class="block text-[11px] text-(--text-muted)">{t('export-compression-dict')}</span>
              <input
                type="text"
                class="mt-1 h-8 w-full rounded border border-(--border) bg-(--bg-surface) px-2 font-mono text-[11px]"
                placeholder={t('export-compression-auto')}
                bind:value={compDict}
                disabled={sevenz && !sevenz.available}
              />
            </label>
            <label class="block">
              <span class="block text-[11px] text-(--text-muted)">{t('export-compression-word')}</span>
              <input
                type="number"
                min="1"
                class="mt-1 h-8 w-full rounded border border-(--border) bg-(--bg-surface) px-2 text-[12px]"
                placeholder={t('export-compression-auto')}
                bind:value={compWord}
                disabled={sevenz && !sevenz.available}
              />
            </label>
            <label class="block">
              <span class="block text-[11px] text-(--text-muted)">{t('export-compression-threads')}</span>
              <input
                type="number"
                min="0"
                class="mt-1 h-8 w-full rounded border border-(--border) bg-(--bg-surface) px-2 text-[12px]"
                placeholder={t('export-compression-auto')}
                bind:value={compThreads}
                disabled={sevenz && !sevenz.available}
              />
            </label>
            <label class="flex cursor-pointer items-center gap-2 self-end pb-1 text-[12px]">
              <input
                type="checkbox"
                class="h-3.5 w-3.5 accent-(--accent)"
                bind:checked={compSolid}
                disabled={sevenz && !sevenz.available}
              />
              <span>{t('export-compression-solid')}</span>
            </label>
          </div>
        </section>
      {/if}

      <!-- Override checklist -->
      {#if format !== 'packwiz'}
        <section class="rounded border border-(--border) bg-(--bg-subtle) p-3">
          <div class="flex items-center justify-between gap-2">
            <div>
              <div class="text-[11px] font-semibold uppercase tracking-wide text-(--text-muted)">
                {t('export-overrides-title')}
              </div>
              <p class="mt-0.5 text-[11px] text-(--text-muted)">{t('export-overrides-desc')}</p>
            </div>
            <div class="flex shrink-0 gap-1">
              <button
                type="button"
                class="rounded border border-(--border) px-2 py-1 text-[10px] text-(--text-muted) hover:text-(--text-main)"
                onclick={selectAll}
              >
                {t('export-overrides-all')}
              </button>
              <button
                type="button"
                class="rounded border border-(--border) px-2 py-1 text-[10px] text-(--text-muted) hover:text-(--text-main)"
                onclick={selectNone}
              >
                {t('export-overrides-none')}
              </button>
            </div>
          </div>
          <div class="mt-2 max-h-56 overflow-y-auto rounded border border-(--border) bg-(--bg-surface) p-1.5">
            {#if pathsLoading}
              <p class="p-2 text-[11px] text-(--text-muted)">{t('export-overrides-loading')}</p>
            {:else if overridePaths.length === 0}
              <p class="p-2 text-[11px] text-(--text-muted)">{t('export-overrides-empty')}</p>
            {:else}
              {#each overridePaths as path (path)}
                <label
                  class="flex cursor-pointer items-center gap-2 rounded px-1.5 py-0.5 text-[11px] hover:bg-(--bg-subtle)"
                  style="padding-left: {8 + depthOf(path) * 14}px"
                >
                  <input
                    type="checkbox"
                    class="h-3 w-3 accent-(--accent)"
                    checked={isIncluded(path)}
                    onchange={() => togglePath(path)}
                  />
                  <span class="truncate font-mono {path.endsWith('/') ? 'text-(--text-main)' : 'text-(--text-muted)'}">
                    {path}
                  </span>
                </label>
              {/each}
            {/if}
          </div>
        </section>
      {/if}

      {#if notice}
        <p class="break-all text-[11px] text-(--accent)">{notice}</p>
      {/if}
      {#if errorMsg}
        <p role="alert" class="break-all text-[11px] text-rose-400">{errorMsg}</p>
      {/if}
    </div>

    <div class="flex items-center justify-end gap-2 border-t border-(--border) px-4 py-3">
      <button
        type="button"
        class="rounded border border-(--border) px-3 py-1.5 text-[12px] text-(--text-muted) hover:text-(--text-main) disabled:opacity-40"
        disabled={busy}
        onclick={() => onclose?.()}
      >
        {t('export-close')}
      </button>
      <button
        type="button"
        class="rounded bg-(--accent) px-3.5 py-1.5 text-[12px] font-medium text-(--on-accent) hover:bg-(--accent-hover) disabled:opacity-40"
        disabled={busy}
        onclick={runExport}
      >
        {busy ? t('export-busy') : t('export-action')}
      </button>
    </div>
  </div>
</div>
