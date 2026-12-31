<script>
  import { tauriInvoke } from './tauri';
  import { toast } from './alerts.svelte.js';
  import { t } from './i18n.svelte.ts';

  let { instance } = $props();

  const SUBTABS = [
    { id: 'java', label: 'inst-settings-tab-java' },
    { id: 'window', label: 'inst-settings-tab-window' },
    { id: 'env', label: 'inst-settings-tab-env' },
    { id: 'notes', label: 'inst-settings-tab-notes' },
  ];

  const GC_PRESETS = [
    { id: 'Default', label: 'inst-settings-gc-default' },
    { id: 'Auto', label: 'inst-settings-gc-auto' },
    { id: 'GenerationalZgc', label: 'inst-settings-gc-zgc' },
    { id: 'Shenandoah', label: 'inst-settings-gc-shenandoah' },
    { id: 'AikarG1', label: 'inst-settings-gc-aikar' },
    { id: 'Custom', label: 'inst-settings-gc-custom' },
  ];

  function emptySettings() {
    return {
      override_java: false,
      java_path: null,
      skip_java_compat_check: false,
      override_memory: false,
      min_memory_mb: null,
      max_memory_mb: null,
      gc_preset: null,
      override_jvm_args: false,
      jvm_args: null,
      append_global_jvm_args: false,
      override_window: false,
      window_maximized: false,
      window_width: null,
      window_height: null,
      override_env: false,
      env_vars: {},
      override_commands: false,
      wrapper_command: null,
      pre_launch_command: null,
      post_exit_command: null,
      override_misc: false,
      show_console: null,
      auto_close_console: null,
      preferred_account_id: null,
      notes: null,
      override_profiler: false,
      profiler: null,
    };
  }

  let subtab = $state('java');
  let loading = $state(true);
  let busy = $state(false);
  let notice = $state('');
  let errorMsg = $state('');

  let form = $state(emptySettings());
  let envRows = $state([]);
  let nextEnvId = 1;

  let runtimes = $state([]);
  let accounts = $state([]);
  let globalJava = $state({ java_path: '', min_memory_mb: 0, max_memory_mb: 0, gc_preset: 'Default' });

  let loadToken = 0;

  function hydrateForm(data) {
    const base = { ...emptySettings(), ...(data ?? {}) };
    form = base;
    const entries = Object.entries(base.env_vars ?? {});
    envRows = entries.map(([key, value]) => ({
      id: nextEnvId++,
      key,
      value: String(value ?? ''),
    }));
  }

  async function loadAll(instId) {
    const token = ++loadToken;
    loading = true;
    errorMsg = '';
    notice = '';
    try {
      const [settingsRes, javaRes, accountsRes, javaPrefsRes, gcPrefsRes] = await Promise.allSettled([
        tauriInvoke('get_instance_settings', { instanceId: instId }),
        tauriInvoke('list_java'),
        tauriInvoke('get_accounts'),
        tauriInvoke('get_java_prefs'),
        tauriInvoke('get_gc_prefs'),
      ]);
      if (token !== loadToken) return;
      if (settingsRes.status === 'fulfilled') {
        hydrateForm(settingsRes.value);
      } else {
        hydrateForm(emptySettings());
      }
      runtimes = javaRes.status === 'fulfilled' && Array.isArray(javaRes.value) ? javaRes.value : [];
      accounts = accountsRes.status === 'fulfilled' && Array.isArray(accountsRes.value) ? accountsRes.value : [];
      globalJava = {
        java_path: javaPrefsRes.status === 'fulfilled' ? (javaPrefsRes.value?.java_path ?? '') : '',
        min_memory_mb: javaPrefsRes.status === 'fulfilled' ? (javaPrefsRes.value?.min_memory_mb ?? 0) : 0,
        max_memory_mb: javaPrefsRes.status === 'fulfilled' ? (javaPrefsRes.value?.max_memory_mb ?? 0) : 0,
        gc_preset: gcPrefsRes.status === 'fulfilled' ? (gcPrefsRes.value?.gc_preset ?? 'Default') : 'Default',
      };
    } catch (e) {
      if (token === loadToken) errorMsg = String(e);
    } finally {
      if (token === loadToken) loading = false;
    }
  }

  $effect(() => {
    if (instance?.id) {
      void loadAll(instance.id);
    }
  });

  function triStateToStr(val) {
    if (val === true) return 'yes';
    if (val === false) return 'no';
    return 'inherit';
  }

  function strToTriState(val) {
    if (val === 'yes') return true;
    if (val === 'no') return false;
    return null;
  }

  function optionalInt(val) {
    if (val === '' || val === null || val === undefined) return null;
    const n = Number(val);
    return Number.isFinite(n) && n > 0 ? Math.trunc(n) : null;
  }

  function buildPayload() {
    const env_vars = {};
    for (const row of envRows) {
      const k = String(row.key ?? '').trim();
      if (k) env_vars[k] = String(row.value ?? '');
    }
    return {
      override_java: Boolean(form.override_java),
      java_path: form.java_path?.trim() || null,
      skip_java_compat_check: Boolean(form.skip_java_compat_check),
      override_memory: Boolean(form.override_memory),
      min_memory_mb: optionalInt(form.min_memory_mb),
      max_memory_mb: optionalInt(form.max_memory_mb),
      gc_preset: form.gc_preset?.trim() || null,
      override_jvm_args: Boolean(form.override_jvm_args),
      jvm_args: form.jvm_args?.trim() || null,
      append_global_jvm_args: Boolean(form.append_global_jvm_args),
      override_window: Boolean(form.override_window),
      window_maximized: Boolean(form.window_maximized),
      window_width: optionalInt(form.window_width),
      window_height: optionalInt(form.window_height),
      override_env: Boolean(form.override_env),
      env_vars,
      override_commands: Boolean(form.override_commands),
      wrapper_command: form.wrapper_command?.trim() || null,
      pre_launch_command: form.pre_launch_command?.trim() || null,
      post_exit_command: form.post_exit_command?.trim() || null,
      override_misc: Boolean(form.override_misc),
      show_console: form.show_console ?? null,
      auto_close_console: form.auto_close_console ?? null,
      preferred_account_id: form.preferred_account_id?.trim() || null,
      notes: form.notes ?? null,
      override_profiler: Boolean(form.override_profiler),
      profiler: form.profiler?.trim() || null,
    };
  }

  async function saveSettings() {
    if (!instance?.id || busy) return;
    busy = true;
    errorMsg = '';
    notice = '';
    try {
      const saved = await tauriInvoke('set_instance_settings', {
        instanceId: instance.id,
        settings: buildPayload(),
      });
      hydrateForm(saved);
      notice = t('inst-settings-saved');
      toast(t('inst-settings-saved'), 'success');
    } catch (e) {
      errorMsg = `${t('inst-settings-save-failed')} ${String(e)}`;
      toast(errorMsg, 'error');
    } finally {
      busy = false;
    }
  }

  async function resetDefaults() {
    if (!instance?.id || busy) return;
    busy = true;
    errorMsg = '';
    notice = '';
    try {
      const reset = await tauriInvoke('reset_instance_settings', {
        instanceId: instance.id,
      });
      hydrateForm(reset);
      notice = t('inst-settings-reset-done');
      toast(t('inst-settings-reset-done'), 'info');
    } catch (e) {
      errorMsg = String(e);
      toast(errorMsg, 'error');
    } finally {
      busy = false;
    }
  }

  async function browseJava() {
    const open = window.__TAURI__?.dialog?.open;
    if (!open) {
      errorMsg = t('status-file-picker-unavailable');
      return;
    }
    const picked = await open({
      multiple: false,
      title: t('inst-settings-java-path'),
    });
    if (picked) {
      form.java_path = String(picked);
      form.override_java = true;
    }
  }

  function addEnvRow() {
    envRows = [...envRows, { id: nextEnvId++, key: '', value: '' }];
  }

  function removeEnvRow(id) {
    envRows = envRows.filter((row) => row.id !== id);
  }
</script>

<div class="mt-6 rounded border border-(--border) bg-(--bg-subtle) p-4 text-[12px]">
  <!-- Sub-tabs + global Save / Reset actions -->
  <div class="flex flex-wrap items-center justify-between gap-3 border-b border-(--border) pb-3">
    <div class="flex flex-wrap gap-1" role="tablist" aria-label={t('edit-settings-title')}>
      {#each SUBTABS as tab (tab.id)}
        <button
          type="button"
          role="tab"
          aria-selected={subtab === tab.id ? 'true' : 'false'}
          class="rounded px-3 py-1.5 text-[12px] font-medium transition-colors {subtab === tab.id
            ? 'bg-(--brand-tint) text-(--accent)'
            : 'text-(--text-muted) hover:bg-(--bg-canvas) hover:text-(--text-main)'}"
          onclick={() => (subtab = tab.id)}
        >
          {t(tab.label)}
        </button>
      {/each}
    </div>
    <div class="flex items-center gap-2">
      <button
        type="button"
        class="rounded border border-(--border) px-3 py-1.5 text-[11px] font-medium text-(--text-muted) hover:bg-(--bg-canvas) hover:text-(--text-main) disabled:opacity-40"
        disabled={loading || busy}
        onclick={resetDefaults}
      >
        {t('inst-settings-reset')}
      </button>
      <button
        type="button"
        class="rounded bg-(--accent) px-3.5 py-1.5 text-[12px] font-medium text-(--on-accent) hover:bg-(--accent-hover) disabled:opacity-40"
        disabled={loading || busy}
        onclick={saveSettings}
      >
        {t('inst-settings-save')}
      </button>
    </div>
  </div>

  {#if loading}
    <p class="py-6 text-[12px] text-(--text-muted)">{t('inst-settings-loading')}</p>
  {:else}
    {#if subtab === 'java'}
      <div class="mt-4 space-y-4">
        <!-- Java Installation -->
        <section class="rounded border border-(--border) bg-(--bg-canvas) p-4">
          <div class="flex flex-wrap items-center justify-between gap-2">
            <h3 class="text-[13px] font-semibold">{t('inst-settings-java-title')}</h3>
            <label class="flex cursor-pointer items-center gap-2 text-[12px] font-medium">
              <input
                type="checkbox"
                class="h-3.5 w-3.5 accent-(--accent)"
                bind:checked={form.override_java}
              />
              <span>{t('inst-settings-override')}</span>
            </label>
          </div>
          {#if !form.override_java}
            <p class="mt-1 text-[11px] text-(--text-muted)">
              {t('inst-settings-using-global')}
              {#if globalJava.java_path}
                <span class="font-mono">({globalJava.java_path})</span>
              {/if}
            </p>
          {/if}
          <div class="mt-3 space-y-3 {form.override_java ? '' : 'opacity-50'}">
            <div>
              <label for="inst-java-select" class="block text-[11px] font-medium text-(--text-muted)">
                {t('inst-settings-java-select')}
              </label>
              <select
                id="inst-java-select"
                class="mt-1 h-8 w-full rounded border border-(--border) bg-(--bg-subtle) px-2.5 text-[12px] text-(--text-main) outline-none focus:border-(--accent)"
                disabled={!form.override_java}
                value={form.java_path ?? ''}
                onchange={(e) => {
                  form.java_path = e.currentTarget.value || null;
                }}
              >
                <option value="">{t('inst-settings-java-auto')}</option>
                {#each runtimes as rt (rt.executable)}
                  <option value={rt.executable}>
                    Java {rt.major} ({rt.version}) — {rt.executable}
                  </option>
                {/each}
              </select>
            </div>
            <div>
              <label for="inst-java-path" class="block text-[11px] font-medium text-(--text-muted)">
                {t('inst-settings-java-path')}
              </label>
              <div class="mt-1 flex items-center gap-2">
                <input
                  id="inst-java-path"
                  class="h-8 min-w-0 flex-1 rounded border border-(--border) bg-(--bg-subtle) px-2.5 font-mono text-[11px] text-(--text-main) outline-none focus:border-(--accent)"
                  disabled={!form.override_java}
                  placeholder={globalJava.java_path || t('inst-settings-java-path-placeholder')}
                  value={form.java_path ?? ''}
                  oninput={(e) => (form.java_path = e.currentTarget.value)}
                />
                <button
                  type="button"
                  class="h-8 shrink-0 rounded border border-(--border) px-3 text-[11px] text-(--text-muted) hover:bg-(--bg-subtle) hover:text-(--text-main) disabled:opacity-40"
                  disabled={!form.override_java}
                  onclick={browseJava}
                >
                  {t('inst-settings-java-browse')}
                </button>
              </div>
            </div>
            <label class="flex cursor-pointer items-center gap-2 text-[12px]">
              <input
                type="checkbox"
                class="h-3.5 w-3.5 accent-(--accent)"
                disabled={!form.override_java}
                bind:checked={form.skip_java_compat_check}
              />
              <span>{t('inst-settings-java-skip-compat')}</span>
            </label>
          </div>
        </section>

        <!-- Memory & GC -->
        <section class="rounded border border-(--border) bg-(--bg-canvas) p-4">
          <div class="flex flex-wrap items-center justify-between gap-2">
            <h3 class="text-[13px] font-semibold">{t('inst-settings-memory-title')}</h3>
            <label class="flex cursor-pointer items-center gap-2 text-[12px] font-medium">
              <input
                type="checkbox"
                class="h-3.5 w-3.5 accent-(--accent)"
                bind:checked={form.override_memory}
              />
              <span>{t('inst-settings-override')}</span>
            </label>
          </div>
          {#if !form.override_memory}
            <p class="mt-1 text-[11px] text-(--text-muted)">{t('inst-settings-using-global')}</p>
          {/if}
          <div class="mt-3 grid grid-cols-1 gap-3 sm:grid-cols-3 {form.override_memory ? '' : 'opacity-50'}">
            <div>
              <label for="inst-mem-min" class="block text-[11px] font-medium text-(--text-muted)">
                {t('inst-settings-memory-min')}
              </label>
              <input
                id="inst-mem-min"
                type="number"
                min="0"
                max="65536"
                step="256"
                class="mt-1 h-8 w-full rounded border border-(--border) bg-(--bg-subtle) px-2.5 text-[12px] text-(--text-main) outline-none focus:border-(--accent)"
                disabled={!form.override_memory}
                placeholder={String(globalJava.min_memory_mb || 512)}
                value={form.min_memory_mb ?? ''}
                oninput={(e) => (form.min_memory_mb = optionalInt(e.currentTarget.value))}
              />
            </div>
            <div>
              <label for="inst-mem-max" class="block text-[11px] font-medium text-(--text-muted)">
                {t('inst-settings-memory-max')}
              </label>
              <input
                id="inst-mem-max"
                type="number"
                min="0"
                max="65536"
                step="256"
                class="mt-1 h-8 w-full rounded border border-(--border) bg-(--bg-subtle) px-2.5 text-[12px] text-(--text-main) outline-none focus:border-(--accent)"
                disabled={!form.override_memory}
                placeholder={String(globalJava.max_memory_mb || 4096)}
                value={form.max_memory_mb ?? ''}
                oninput={(e) => (form.max_memory_mb = optionalInt(e.currentTarget.value))}
              />
            </div>
            <div>
              <label for="inst-gc-preset" class="block text-[11px] font-medium text-(--text-muted)">
                {t('inst-settings-gc-preset')}
              </label>
              <select
                id="inst-gc-preset"
                class="mt-1 h-8 w-full rounded border border-(--border) bg-(--bg-subtle) px-2.5 text-[12px] text-(--text-main) outline-none focus:border-(--accent)"
                disabled={!form.override_memory}
                value={form.gc_preset ?? globalJava.gc_preset ?? 'Default'}
                onchange={(e) => (form.gc_preset = e.currentTarget.value)}
              >
                {#each GC_PRESETS as preset (preset.id)}
                  <option value={preset.id}>{t(preset.label)}</option>
                {/each}
              </select>
            </div>
          </div>
        </section>

        <!-- Extra JVM Arguments -->
        <section class="rounded border border-(--border) bg-(--bg-canvas) p-4">
          <div class="flex flex-wrap items-center justify-between gap-2">
            <h3 class="text-[13px] font-semibold">{t('inst-settings-jvm-args-title')}</h3>
            <label class="flex cursor-pointer items-center gap-2 text-[12px] font-medium">
              <input
                type="checkbox"
                class="h-3.5 w-3.5 accent-(--accent)"
                bind:checked={form.override_jvm_args}
              />
              <span>{t('inst-settings-override')}</span>
            </label>
          </div>
          <div class="mt-3 space-y-2.5 {form.override_jvm_args ? '' : 'opacity-50'}">
            <div class="flex flex-wrap items-center gap-4 text-[12px]">
              <span class="text-[11px] font-medium text-(--text-muted)">{t('inst-settings-jvm-mode')}:</span>
              <label class="flex cursor-pointer items-center gap-1.5">
                <input
                  type="radio"
                  name="jvm-args-mode"
                  class="accent-(--accent)"
                  disabled={!form.override_jvm_args}
                  checked={!form.append_global_jvm_args}
                  onchange={() => (form.append_global_jvm_args = false)}
                />
                <span>{t('inst-settings-jvm-mode-replace')}</span>
              </label>
              <label class="flex cursor-pointer items-center gap-1.5">
                <input
                  type="radio"
                  name="jvm-args-mode"
                  class="accent-(--accent)"
                  disabled={!form.override_jvm_args}
                  checked={form.append_global_jvm_args}
                  onchange={() => (form.append_global_jvm_args = true)}
                />
                <span>{t('inst-settings-jvm-mode-append')}</span>
              </label>
            </div>
            <textarea
              rows="3"
              aria-label={t('inst-settings-jvm-args-title')}
              class="w-full rounded border border-(--border) bg-(--bg-subtle) p-2.5 font-mono text-[11px] text-(--text-main) outline-none focus:border-(--accent)"
              disabled={!form.override_jvm_args}
              placeholder={t('inst-settings-jvm-args-placeholder')}
              value={form.jvm_args ?? ''}
              oninput={(e) => (form.jvm_args = e.currentTarget.value)}
            ></textarea>
          </div>
        </section>

        <!-- Profiler override -->
        <section class="rounded border border-(--border) bg-(--bg-canvas) p-4">
          <div class="flex flex-wrap items-center justify-between gap-2">
            <h3 class="text-[13px] font-semibold">{t('inst-settings-profiler-title')}</h3>
            <label class="flex cursor-pointer items-center gap-2 text-[12px] font-medium">
              <input
                type="checkbox"
                class="h-3.5 w-3.5 accent-(--accent)"
                bind:checked={form.override_profiler}
              />
              <span>{t('inst-settings-override')}</span>
            </label>
          </div>
          {#if !form.override_profiler}
            <p class="mt-1 text-[11px] text-(--text-muted)">
              {t('inst-settings-profiler-inherit')}
            </p>
          {/if}
          <div class="mt-3 {form.override_profiler ? '' : 'opacity-50'}">
            <label for="inst-profiler" class="block text-[11px] font-medium text-(--text-muted)">
              {t('settings-profiler-select')}
            </label>
            <select
              id="inst-profiler"
              class="mt-1 h-8 w-full rounded border border-(--border) bg-(--bg-subtle) px-2.5 text-[12px] text-(--text-main) outline-none focus:border-(--accent)"
              disabled={!form.override_profiler}
              value={form.profiler ?? 'none'}
              onchange={(e) => (form.profiler = e.currentTarget.value)}
            >
              <option value="none">{t('profiler-none')}</option>
              <option value="generic">{t('profiler-generic')}</option>
              <option value="jprofiler">{t('profiler-jprofiler')}</option>
              <option value="visualvm">{t('profiler-visualvm')}</option>
            </select>
          </div>
        </section>
      </div>
    {:else if subtab === 'window'}
      <div class="mt-4 space-y-4">
        <!-- Game Window -->
        <section class="rounded border border-(--border) bg-(--bg-canvas) p-4">
          <div class="flex flex-wrap items-center justify-between gap-2">
            <h3 class="text-[13px] font-semibold">{t('inst-settings-window-title')}</h3>
            <label class="flex cursor-pointer items-center gap-2 text-[12px] font-medium">
              <input
                type="checkbox"
                class="h-3.5 w-3.5 accent-(--accent)"
                bind:checked={form.override_window}
              />
              <span>{t('inst-settings-override')}</span>
            </label>
          </div>
          <div class="mt-3 space-y-3 {form.override_window ? '' : 'opacity-50'}">
            <label class="flex cursor-pointer items-center gap-2 text-[12px]">
              <input
                type="checkbox"
                class="h-3.5 w-3.5 accent-(--accent)"
                disabled={!form.override_window}
                bind:checked={form.window_maximized}
              />
              <span>{t('inst-settings-window-maximized')}</span>
            </label>
            <div class="grid grid-cols-1 gap-3 sm:grid-cols-2">
              <div>
                <label for="inst-win-width" class="block text-[11px] font-medium text-(--text-muted)">
                  {t('inst-settings-window-width')}
                </label>
                <input
                  id="inst-win-width"
                  type="number"
                  min="1"
                  max="16384"
                  class="mt-1 h-8 w-full rounded border border-(--border) bg-(--bg-subtle) px-2.5 text-[12px] text-(--text-main) outline-none focus:border-(--accent)"
                  disabled={!form.override_window || form.window_maximized}
                  placeholder="854"
                  value={form.window_width ?? ''}
                  oninput={(e) => (form.window_width = optionalInt(e.currentTarget.value))}
                />
              </div>
              <div>
                <label for="inst-win-height" class="block text-[11px] font-medium text-(--text-muted)">
                  {t('inst-settings-window-height')}
                </label>
                <input
                  id="inst-win-height"
                  type="number"
                  min="1"
                  max="16384"
                  class="mt-1 h-8 w-full rounded border border-(--border) bg-(--bg-subtle) px-2.5 text-[12px] text-(--text-main) outline-none focus:border-(--accent)"
                  disabled={!form.override_window || form.window_maximized}
                  placeholder="480"
                  value={form.window_height ?? ''}
                  oninput={(e) => (form.window_height = optionalInt(e.currentTarget.value))}
                />
              </div>
            </div>
          </div>
        </section>

        <!-- Console & Preferred Account -->
        <section class="rounded border border-(--border) bg-(--bg-canvas) p-4">
          <div class="flex flex-wrap items-center justify-between gap-2">
            <h3 class="text-[13px] font-semibold">{t('inst-settings-console-title')}</h3>
            <label class="flex cursor-pointer items-center gap-2 text-[12px] font-medium">
              <input
                type="checkbox"
                class="h-3.5 w-3.5 accent-(--accent)"
                bind:checked={form.override_misc}
              />
              <span>{t('inst-settings-override')}</span>
            </label>
          </div>
          <div class="mt-3 grid grid-cols-1 gap-3 sm:grid-cols-3 {form.override_misc ? '' : 'opacity-50'}">
            <div>
              <label for="inst-show-console" class="block text-[11px] font-medium text-(--text-muted)">
                {t('inst-settings-show-console')}
              </label>
              <select
                id="inst-show-console"
                class="mt-1 h-8 w-full rounded border border-(--border) bg-(--bg-subtle) px-2.5 text-[12px] text-(--text-main) outline-none focus:border-(--accent)"
                disabled={!form.override_misc}
                value={triStateToStr(form.show_console)}
                onchange={(e) => (form.show_console = strToTriState(e.currentTarget.value))}
              >
                <option value="inherit">{t('inst-settings-console-inherit')}</option>
                <option value="yes">{t('inst-settings-console-yes')}</option>
                <option value="no">{t('inst-settings-console-no')}</option>
              </select>
            </div>
            <div>
              <label for="inst-autoclose-console" class="block text-[11px] font-medium text-(--text-muted)">
                {t('inst-settings-auto-close-console')}
              </label>
              <select
                id="inst-autoclose-console"
                class="mt-1 h-8 w-full rounded border border-(--border) bg-(--bg-subtle) px-2.5 text-[12px] text-(--text-main) outline-none focus:border-(--accent)"
                disabled={!form.override_misc}
                value={triStateToStr(form.auto_close_console)}
                onchange={(e) => (form.auto_close_console = strToTriState(e.currentTarget.value))}
              >
                <option value="inherit">{t('inst-settings-console-inherit')}</option>
                <option value="yes">{t('inst-settings-console-yes')}</option>
                <option value="no">{t('inst-settings-console-no')}</option>
              </select>
            </div>
            <div>
              <label for="inst-preferred-account" class="block text-[11px] font-medium text-(--text-muted)">
                {t('inst-settings-account-label')}
              </label>
              <select
                id="inst-preferred-account"
                class="mt-1 h-8 w-full rounded border border-(--border) bg-(--bg-subtle) px-2.5 text-[12px] text-(--text-main) outline-none focus:border-(--accent)"
                disabled={!form.override_misc}
                value={form.preferred_account_id ?? ''}
                onchange={(e) => (form.preferred_account_id = e.currentTarget.value || null)}
              >
                <option value="">{t('inst-settings-account-global')}</option>
                {#each accounts as acc (acc.id)}
                  <option value={acc.id}>{acc.username}</option>
                {/each}
              </select>
            </div>
          </div>
        </section>
      </div>
    {:else if subtab === 'env'}
      <div class="mt-4 space-y-4">
        <!-- Environment Variables -->
        <section class="rounded border border-(--border) bg-(--bg-canvas) p-4">
          <div class="flex flex-wrap items-center justify-between gap-2">
            <div>
              <h3 class="text-[13px] font-semibold">{t('inst-settings-env-title')}</h3>
              <p class="mt-0.5 text-[11px] text-(--text-muted)">{t('inst-settings-env-desc')}</p>
            </div>
            <label class="flex cursor-pointer items-center gap-2 text-[12px] font-medium">
              <input
                type="checkbox"
                class="h-3.5 w-3.5 accent-(--accent)"
                bind:checked={form.override_env}
              />
              <span>{t('inst-settings-override')}</span>
            </label>
          </div>
          <div class="mt-3 space-y-2 {form.override_env ? '' : 'opacity-50'}">
            {#each envRows as row (row.id)}
              <div class="flex items-center gap-2">
                <input
                  class="h-8 w-48 rounded border border-(--border) bg-(--bg-subtle) px-2.5 font-mono text-[11px] text-(--text-main) outline-none focus:border-(--accent)"
                  disabled={!form.override_env}
                  aria-label={t('inst-settings-env-key')}
                  placeholder={t('inst-settings-env-key')}
                  bind:value={row.key}
                />
                <input
                  class="h-8 min-w-0 flex-1 rounded border border-(--border) bg-(--bg-subtle) px-2.5 font-mono text-[11px] text-(--text-main) outline-none focus:border-(--accent)"
                  disabled={!form.override_env}
                  aria-label={t('inst-settings-env-value')}
                  placeholder={t('inst-settings-env-value')}
                  bind:value={row.value}
                />
                <button
                  type="button"
                  class="h-8 shrink-0 rounded px-2.5 text-[11px] text-rose-400 hover:bg-rose-500/10 disabled:opacity-40"
                  disabled={!form.override_env}
                  aria-label={t('common-delete')}
                  onclick={() => removeEnvRow(row.id)}
                >
                  ✕
                </button>
              </div>
            {:else}
              <p class="text-[11px] text-(--text-muted)">{t('inst-settings-env-empty')}</p>
            {/each}
            <button
              type="button"
              class="mt-1 rounded border border-(--border) px-3 py-1.5 text-[11px] font-medium text-(--text-muted) hover:bg-(--bg-subtle) hover:text-(--text-main) disabled:opacity-40"
              disabled={!form.override_env}
              onclick={addEnvRow}
            >
              ＋ {t('inst-settings-env-add')}
            </button>
          </div>
        </section>

        <!-- Wrapper / Pre-launch / Post-exit Commands -->
        <section class="rounded border border-(--border) bg-(--bg-canvas) p-4">
          <div class="flex flex-wrap items-center justify-between gap-2">
            <h3 class="text-[13px] font-semibold">{t('inst-settings-commands-title')}</h3>
            <label class="flex cursor-pointer items-center gap-2 text-[12px] font-medium">
              <input
                type="checkbox"
                class="h-3.5 w-3.5 accent-(--accent)"
                bind:checked={form.override_commands}
              />
              <span>{t('inst-settings-override')}</span>
            </label>
          </div>
          <p
            role="note"
            class="mt-2 rounded border border-amber-500/30 bg-amber-500/10 px-3 py-2 text-[11px] text-amber-400"
          >
            {t('inst-settings-commands-warning')}
          </p>
          <div class="mt-3 space-y-3 {form.override_commands ? '' : 'opacity-50'}">
            <div>
              <label for="inst-wrapper-cmd" class="block text-[11px] font-medium text-(--text-muted)">
                {t('inst-settings-wrapper-cmd')}
              </label>
              <input
                id="inst-wrapper-cmd"
                class="mt-1 h-8 w-full rounded border border-(--border) bg-(--bg-subtle) px-2.5 font-mono text-[11px] text-(--text-main) outline-none focus:border-(--accent)"
                disabled={!form.override_commands}
                placeholder={t('inst-settings-wrapper-placeholder')}
                value={form.wrapper_command ?? ''}
                oninput={(e) => (form.wrapper_command = e.currentTarget.value)}
              />
            </div>
            <div>
              <label for="inst-prelaunch-cmd" class="block text-[11px] font-medium text-(--text-muted)">
                {t('inst-settings-prelaunch-cmd')}
              </label>
              <input
                id="inst-prelaunch-cmd"
                class="mt-1 h-8 w-full rounded border border-(--border) bg-(--bg-subtle) px-2.5 font-mono text-[11px] text-(--text-main) outline-none focus:border-(--accent)"
                disabled={!form.override_commands}
                placeholder={t('inst-settings-prelaunch-placeholder')}
                value={form.pre_launch_command ?? ''}
                oninput={(e) => (form.pre_launch_command = e.currentTarget.value)}
              />
            </div>
            <div>
              <label for="inst-postexit-cmd" class="block text-[11px] font-medium text-(--text-muted)">
                {t('inst-settings-postexit-cmd')}
              </label>
              <input
                id="inst-postexit-cmd"
                class="mt-1 h-8 w-full rounded border border-(--border) bg-(--bg-subtle) px-2.5 font-mono text-[11px] text-(--text-main) outline-none focus:border-(--accent)"
                disabled={!form.override_commands}
                placeholder={t('inst-settings-postexit-placeholder')}
                value={form.post_exit_command ?? ''}
                oninput={(e) => (form.post_exit_command = e.currentTarget.value)}
              />
            </div>
            <p class="font-mono text-[10px] text-(--text-muted)">
              {t('inst-settings-commands-vars-hint')}
            </p>
          </div>
        </section>
      </div>
    {:else}
      <div class="mt-4">
        <section class="rounded border border-(--border) bg-(--bg-canvas) p-4">
          <h3 class="text-[13px] font-semibold">{t('inst-settings-notes-title')}</h3>
          <p class="mt-0.5 text-[11px] text-(--text-muted)">{t('inst-settings-notes-desc')}</p>
          <textarea
            rows="8"
            aria-label={t('inst-settings-notes-title')}
            class="mt-3 w-full rounded border border-(--border) bg-(--bg-subtle) p-3 text-[12px] leading-relaxed text-(--text-main) outline-none focus:border-(--accent)"
            placeholder={t('inst-settings-notes-placeholder')}
            value={form.notes ?? ''}
            oninput={(e) => (form.notes = e.currentTarget.value)}
          ></textarea>
        </section>
      </div>
    {/if}
  {/if}

  {#if notice}
    <p class="mt-3 text-[11px] text-emerald-400">{notice}</p>
  {/if}
  {#if errorMsg}
    <p role="alert" class="mt-3 text-[11px] text-rose-400">{errorMsg}</p>
  {/if}
</div>
