<script>
  import { onMount } from 'svelte';
  import { tauriInvoke, tauriListen } from './tauri';
  // Full-page settings: a left navigation rail over four sections and a
  // spacious content column. Input values are $bindable so App.svelte keeps
  // owning persistence; actions bubble up as callbacks.
  import AccentPicker from './AccentPicker.svelte';
  import Twemoji from './Twemoji.svelte';
  import LauncherIcon from './LauncherIcon.svelte';
  import { ICON_PACKS, getIconPack, setIconPack } from './icons';
  import { EMOJI_PACKS, getEmojiPack, setEmojiPack } from './emojiPacks.js';
  import { DEFAULT_WALLPAPER, WALLPAPER_PRESETS, wallpaperImage } from './wallpaper';
  import {
    DEFAULT_THEME,
    THEME_PRESETS,
    TOKEN_FIELDS,
    christmasThemeFor,
    currentTokens,
    deleteCustomTheme,
    dismissSeasonalBanner,
    isDarkTheme,
    listCustomThemes,
    listUnlockedThemes,
    resolveThemeName,
    saveCustomTheme,
    seasonalBannerDismissed,
    seasonalThemeEnabled,
    setSeasonalThemeEnabled,
    shouldShowDecemberBanner,
    themePreset,
    unlockHiddenTheme,
  } from './theme';
  import { t, formatDate, getLocale, setLocale, SUPPORTED_LOCALES } from './i18n.svelte.ts';
  import { toast } from './alerts.svelte.js';
  import { taskState, setTasksCorner, TASK_CORNERS } from './tasks.svelte.ts';

  function cornerLabel(corner) {
    switch (corner) {
      case 'bottom-right':
        return t('settings-bg-corner-bottom-right');
      case 'bottom-left':
        return t('settings-bg-corner-bottom-left');
      case 'top-right':
        return t('settings-bg-corner-top-right');
      case 'top-left':
      default:
        return t('settings-bg-corner-top-left');
    }
  }

  let {
    version = '',
    theme = $bindable('twilight-dark'),
    wallpaper = $bindable(DEFAULT_WALLPAPER),
    blindMode = $bindable(false),
    deafMode = $bindable(false),
    // App Developer Mode is owned by App.svelte so every screen can see it.
    devSettings = $bindable({
      devMode: false,
      horizonDevOffline: false,
      horizonDevSinglePlayer: false,
      horizonAllowUnsignedLocal: false,
      jdwpEnabled: false,
      jdwpPort: 5005,
      mixinDebug: false,
      debugHttpEnabled: false,
      debugHttpPort: 28445,
      debugHttpTls: true,
      debugMcpEnabled: false,
      debugMcpPort: 28446,
      debugApiKey: null,
      debugRequireApiKey: true,
      debugPermissions: {
        readState: true,
        readEvents: true,
        readLogs: true,
        readInstances: false,
        readConfig: false,
        writeSettings: false,
        writeInstances: false,
        writeServers: false,
        controlGui: false,
      },
    }),
    section = $bindable('appearance'),
    storage = null,
    runtimes = [],
    scanning = false,
    javaError = '',
    javaPath = $bindable(''),
    javaCustomPaths = $bindable([]),
    minMem = $bindable(0),
    maxMem = $bindable(0),
    showTerminalOnLaunch = $bindable(false),
  gcPreset = $bindable('Default'),
  customGcFlags = $bindable([]),
  extraJvmArgs = $bindable(''),
    sharedInput = $bindable(''),
    instancesInput = $bindable(''),
    storageBusy = false,
    storageMsg = '',
    javaMsg = '',
    gameRunning = false,
    onback,
    onscanjava,
    ondownloadjava,
    onsaveprefs,
    onaddjava,
    onapplyjava,
    onsavefolder,
    oninstancessource,
    onopenfolder,
    oncleanstaging,
    onopenaccounts,
    onopenurl,
    onautocheckchange,
    onupdateinfo,
  } = $props();

  // ---- custom java picker ----
  let addedJava = $state([]);
  let javaPickMsg = $state('');
  let javaPickError = $state('');
  let javaBusy = $state(false);
  let appliedPath = $state(javaPath);

  // ---- profiler preferences (Settings → Java & Memory) ----
  let profilerPrefs = $state({
    launch_mode: 'normal',
    profiler: 'none',
    generic_args: '',
    jprofiler_lib_path: '',
    jprofiler_port: 8849,
    jprofiler_config: '',
    visualvm_jmx_port: 9010,
    visualvm_path: '',
  });
  let profilerBusy = $state(false);
  let profilerMsg = $state('');

  async function loadProfilerPrefs() {
    try {
      const prefs = await tauriInvoke('get_profiler_prefs');
      if (prefs) {
        profilerPrefs = {
          launch_mode: prefs.launchMode ?? 'normal',
          profiler: prefs.profiler ?? 'none',
          generic_args: prefs.genericArgs ?? '',
          jprofiler_lib_path: prefs.jprofilerLibPath ?? '',
          jprofiler_port: prefs.jprofilerPort ?? 8849,
          jprofiler_config: prefs.jprofilerConfig ?? '',
          visualvm_jmx_port: prefs.visualvmJmxPort ?? 9010,
          visualvm_path: prefs.visualvmPath ?? '',
        };
      }
    } catch {
      // plain web build
    }
  }

  async function saveProfilerPrefs() {
    profilerBusy = true;
    profilerMsg = '';
    try {
      await tauriInvoke('set_profiler_prefs', {
        prefs: {
          launchMode: profilerPrefs.launch_mode,
          profiler: profilerPrefs.profiler,
          genericArgs: profilerPrefs.generic_args,
          jprofilerLibPath: profilerPrefs.jprofiler_lib_path,
          jprofilerPort: Number(profilerPrefs.jprofiler_port) || 8849,
          jprofilerConfig: profilerPrefs.jprofiler_config,
          visualvmJmxPort: Number(profilerPrefs.visualvm_jmx_port) || 9010,
          visualvmPath: profilerPrefs.visualvm_path,
        },
      });
      profilerMsg = t('settings-profiler-saved');
      toast(profilerMsg, 'success');
    } catch (e) {
      profilerMsg = t('settings-profiler-save-failed');
      toast(String(e), 'error');
    } finally {
      profilerBusy = false;
    }
  }

  onMount(() => {
    void loadProfilerPrefs();
  });

  async function browseJava() {
    const open = window.__TAURI__?.dialog?.open;
    if (!open) {
      javaPickError = t('status-file-picker-unavailable');
      return;
    }
    javaPickError = '';
    javaPickMsg = '';
    try {
      const picked = await open({
        multiple: false,
        title: t('settings-choose-java'),
        filters: [{ name: t('filter-java'), extensions: ['exe', ''] }],
      });
      if (!picked) return;
      javaBusy = true;
      // probe first: a wrong file must never enter the saved list
      const probed = await tauriInvoke('probe_java_path', { path: String(picked) });
      const saved = await onaddjava?.(probed.executable);
      if (Array.isArray(saved)) addedJava = saved;
      javaPickMsg = t('settings-java-added', { major: probed.major, version: probed.version });
    } catch (e) {
      javaPickError = String(e);
    } finally {
      javaBusy = false;
    }
  }

  async function applyJava(path) {
    javaPickError = '';
    javaBusy = true;
    try {
      await onapplyjava?.(path || null);
      appliedPath = path || '';
      javaPath = path || '';
      javaPickMsg = path ? t('settings-java-applied') : t('settings-java-reverted');
    } catch (e) {
      javaPickError = String(e);
    } finally {
      javaBusy = false;
    }
  }

  // the saved list survives page switches; Show it beside the detected table
  $effect(() => {
    if (Array.isArray(javaCustomPaths)) addedJava = javaCustomPaths;
  });

  // ---- Horizon engine (native Rust binary; never bundled) ----
  let horizonPath = $state('');
  let horizonConfigured = $state(false);
  let horizonMsg = $state('');
  let horizonError = $state('');
  let horizonBusy = $state(false);
  let horizonDetected = $state([]);
  let horizonReleases = $state([]);
  let horizonReleasesUrl = $state('https://github.com/horizon-rust/horizon/releases');
  let horizonPlatform = $state('');
  let horizonHasCompatible = $state(true);
  let horizonNoPrebuilt = $state(false);
  let horizonSdkBase = $state('');
  let horizonTag = $state('latest');
  let horizonProgress = $state(null);

  async function refreshHorizon() {
    try {
      const prefs = await tauriInvoke('get_horizon_prefs');
      horizonPath = prefs.horizon_path ?? '';
      horizonConfigured = !!prefs.configured;
      horizonSdkBase = prefs.horizon_sdk_base ?? '';
    } catch (e) {
      horizonError = String(e);
    }
  }
  refreshHorizon();

  onMount(() => {
    const off = [];
    (async () => {
      try { off.push(await tauriListen('download-progress', (e) => {
        const p = e.payload;
        if (typeof p?.task_id === 'string' && p.task_id.startsWith('horizon-')) horizonProgress = p;
      })); } catch {}
    })();
    return () => off.forEach((f) => f());
  });

  async function browseHorizon() {
    const open = window.__TAURI__?.dialog?.open;
    if (!open) {
      horizonError = t('status-file-picker-unavailable');
      return;
    }
    horizonError = '';
    horizonMsg = '';
    try {
      const picked = await open({
        multiple: false,
        title: t('settings-choose-horizon'),
        filters: [{ name: t('filter-executable'), extensions: ['exe', ''] }],
      });
      if (!picked) return;
      horizonPath = String(picked);
      await saveHorizon();
    } catch (e) {
      horizonError = String(e);
    }
  }

  async function saveHorizon() {
    horizonBusy = true;
    horizonError = '';
    horizonMsg = '';
    try {
      await tauriInvoke('set_horizon_prefs', {
        horizonPath: horizonPath.trim() || null,
      });
      await refreshHorizon();
      horizonMsg = horizonConfigured
        ? t('settings-horizon-saved')
        : t('settings-horizon-cleared');
    } catch (e) {
      horizonError = String(e);
    } finally {
      horizonBusy = false;
    }
  }

  async function detectHorizonBuilds() {
    horizonBusy = true;
    horizonError = '';
    try {
      horizonDetected = await tauriInvoke('detect_horizon');
      horizonMsg = horizonDetected.length
        ? t('settings-horizon-detected')
        : t('settings-horizon-none-detected');
    } catch (e) {
      horizonError = String(e);
    } finally {
      horizonBusy = false;
    }
  }

  async function loadHorizonReleases() {
    horizonBusy = true;
    horizonError = '';
    horizonNoPrebuilt = false;
    try {
      const res = await tauriInvoke('fetch_horizon_releases');
      horizonReleases = res.releases ?? [];
      horizonPlatform = res.platform ?? '';
      horizonHasCompatible = !!res.has_compatible_release;
      horizonReleasesUrl = res.releases_url || 'https://github.com/horizon-rust/horizon/releases';
      horizonNoPrebuilt = !horizonHasCompatible;
      horizonTag = horizonHasCompatible
        ? 'latest'
        : (horizonReleases[0]?.tag ?? 'latest');
      horizonMsg = t('settings-horizon-releases');
    } catch (e) {
      horizonError = String(e);
    } finally {
      horizonBusy = false;
    }
  }

  async function installHorizonRelease() {
    horizonBusy = true;
    horizonError = '';
    horizonMsg = '';
    horizonNoPrebuilt = false;
    try {
      const installed = await tauriInvoke('install_horizon_release', {
        tag: horizonTag,
      });
      horizonPath = installed.client;
      await refreshHorizon();
      horizonMsg = t('settings-horizon-installed', { tag: installed.tag });
    } catch (e) {
      const msg = String(e);
      if (msg.includes('NO_PREBUILT_FOR_PLATFORM:')) {
        horizonNoPrebuilt = true;
        horizonError = t('settings-horizon-no-prebuilt', {
          platform: horizonPlatform || 'this OS/arch',
        });
      } else {
        horizonError = msg;
      }
    } finally {
      horizonBusy = false;
    }
  }

  async function saveHorizonSdkBase() {
    horizonBusy = true;
    horizonError = '';
    horizonMsg = '';
    try {
      const cleaned = horizonSdkBase.trim();
      await tauriInvoke('set_horizon_sdk_base', { sdkBase: cleaned || null });
      await refreshHorizon();
      horizonMsg = cleaned
        ? t('settings-horizon-sdk-saved')
        : t('settings-horizon-sdk-cleared');
    } catch (e) {
      horizonError = String(e);
    } finally {
      horizonBusy = false;
    }
  }

  function openHorizonReleasesUrl() {
    tauriInvoke('open_path', { path: horizonReleasesUrl }).catch(
      (e) => (horizonError = String(e)),
    );
  }

  // Reactive so the rail gains/loses the Developer tab the moment the
  // 7-tap unlock or the master toggle changes devMode.
  const sections = $derived.by(() => [
    { id: 'appearance', label: 'settings-appearance', icon: '🎨' },
    { id: 'language', label: 'settings-language', icon: '🌐' },
    { id: 'java', label: 'settings-java', icon: '☕' },
    { id: 'horizon', label: 'settings-horizon', icon: '⚙' },
    { id: 'storage', label: 'settings-storage', icon: '📁' },
    { id: 'apikeys', label: 'settings-api', icon: '🔑' },
    { id: 'accessibility', label: 'settings-accessibility', icon: '♿' },
    { id: 'about', label: 'settings-about', icon: 'ℹ' },
    ...(devSettings.devMode ? [{ id: 'developer', label: 'settings-dev-title', icon: '🛠️' }] : []),
  ]);
  let iconPack = $state(getIconPack());
  let emojiPack = $state(getEmojiPack());

  // ---- App Developer Mode (About-tab easter egg) ----
  let versionClicks = $state(0);
  let tapHint = $state('');
  let devDiagnostics = $state(null);
  let devRecords = $state([]);
  let devConfig = $state('');
  let devConfigOpen = $state(false);
  let debugTrace = $state([]);
  let debugCertPath = $state(null);

  async function refreshDebugTrace() {
    try {
      debugTrace = await tauriInvoke('list_debug_trace', { since: 0 });
      const cfg = await tauriInvoke('get_debug_protocol_config');
      debugCertPath = cfg?.certPath ?? cfg?.cert_path ?? null;
      if (cfg?.apiKey ?? cfg?.api_key) devSettings.debugApiKey = cfg.apiKey ?? cfg.api_key;
    } catch (e) {
      debugTrace = [];
    }
  }

  async function exportDebugTrace() {
    try {
      const payload = await tauriInvoke('export_debug_trace');
      const blob = new Blob([payload], { type: 'application/json' });
      const url = URL.createObjectURL(blob);
      const a = document.createElement('a');
      a.href = url;
      a.download = `twilight-debug-trace-${Date.now()}.json`;
      a.click();
      URL.revokeObjectURL(url);
    } catch (e) {
      toast(String(e), 'error');
    }
  }
  async function generateDebugApiKey() {
    try { devSettings.debugApiKey = await tauriInvoke('generate_debug_api_key'); toast(t('settings-dev-debug-key-generated'), 'success'); }
    catch (e) { toast(String(e), 'error'); }
  }
  async function clearDebugApiKey() {
    try { await tauriInvoke('clear_debug_api_key'); devSettings.debugApiKey = null; }
    catch (e) { toast(String(e), 'error'); }
  }
  async function copyDebugApiKey() { if (!devSettings.debugApiKey) return; await navigator.clipboard?.writeText(devSettings.debugApiKey); toast(t('settings-dev-debug-copied'), 'success'); }
  async function copyDebugCertPath() { if (!debugCertPath) return; await navigator.clipboard?.writeText(debugCertPath); toast(t('settings-dev-debug-copied'), 'success'); }
  async function copyMcpConfig() {
    const port = devSettings.debugMcpPort || 28446;
    const key = devSettings.debugApiKey || '<TWILIGHT_DEBUG_KEY>';
    const snippet = JSON.stringify({ mcpServers: { twilightmc: { type: 'streamable-http', url: `https://127.0.0.1:${port}/mcp`, headers: { Authorization: `Bearer ${key}` } } } }, null, 2);
    await navigator.clipboard?.writeText(snippet);
    toast(t('settings-dev-debug-copied'), 'success');
  }

  $effect(() => {
    if (devSettings.devMode && (devSettings.debugHttpEnabled || devSettings.debugMcpEnabled)) {
      void refreshDebugTrace();
    }
  });
  let devBusy = $state(false);

  // ---- Update channel + manual check + opt-in auto check (About & Updates) ----
  let buildInfo = $state(null);
  // The bold title is `display_label`. The metadata row underneath shows the
  // workspace version, the commit (when known) and the host, so the identity
  // line is never rendered twice in a row.
  let commitLabel = $derived.by(() => {
    const sha = (buildInfo?.commit_sha ?? '').trim();
    if (sha === '' || sha.toLowerCase() === 'unknown') return '';
    const short = sha.slice(0, 7);
    // Snapshot/dev labels already embed the short SHA — do not print it twice.
    return (buildInfo?.display_label ?? '').includes(short) ? '' : short;
  });
  let updateChannel = $state('');
  let updateInfo = $state(null);
  let updateBusy = $state(false);
  let updateError = $state('');
  let autoCheckUpdates = $state(false);

  async function refreshBuildInfo() {
    try {
      buildInfo = await tauriInvoke('get_build_info');
    } catch {
      buildInfo = null;
    }
  }
  refreshBuildInfo();

  async function refreshUpdateChannel() {
    const fallback = buildInfo?.channel ?? 'bolide';
    try {
      const prefs = await tauriInvoke('get_update_prefs');
      const saved = prefs?.channel;
      // default to the build's own channel when the user hasn't picked one
      updateChannel = (saved && String(saved).trim()) || buildInfo?.channel || fallback;
      autoCheckUpdates = Boolean(prefs?.autoCheckUpdates);
    } catch {
      try {
        const saved = await tauriInvoke('get_update_channel');
        updateChannel = (saved && String(saved).trim()) || buildInfo?.channel || fallback;
      } catch {
        updateChannel = buildInfo?.channel || fallback;
      }
    }
  }
  // resolve build info first so the channel default can use it
  Promise.resolve(refreshBuildInfo()).then(() => refreshUpdateChannel());

  async function onUpdateChannelChange(event) {
    const channel = event.currentTarget.value;
    updateChannel = channel;
    try {
      await tauriInvoke('set_update_channel', { channel });
    } catch (e) {
      updateError = String(e);
    }
  }

  async function onAutoCheckToggle(event) {
    const enabled = Boolean(event.currentTarget.checked);
    autoCheckUpdates = enabled;
    updateError = '';
    try {
      await tauriInvoke('set_auto_check_updates', { enabled });
      await onautocheckchange?.(enabled);
    } catch (e) {
      autoCheckUpdates = !enabled;
      event.currentTarget.checked = !enabled;
      updateError = String(e);
    }
  }

  async function runUpdateCheck() {
    updateBusy = true;
    updateError = '';
    updateInfo = null;
    try {
      const info = await tauriInvoke('check_for_updates', { channel: updateChannel });
      updateInfo = info;
      if (info) onupdateinfo?.(info);
    } catch (e) {
      updateError = String(e);
    } finally {
      updateBusy = false;
    }
  }

  // ---- Opt-in anonymized crash reports (ask-only, no background telemetry) ----
  let crashConfig = $state({ enabled: false, endpoint: '', promptEnabled: true });
  let crashConfigLoaded = $state(false);
  let crashConfigMsg = $state('');
  let crashConfigError = $state('');

  async function refreshCrashConfig() {
    try {
      crashConfig = await tauriInvoke('get_crash_report_config');
      crashConfigLoaded = true;
    } catch (e) {
      crashConfigError = String(e);
    }
  }
  refreshCrashConfig();

  async function saveCrashConfig() {
    crashConfigMsg = '';
    crashConfigError = '';
    try {
      await tauriInvoke('set_crash_report_config', {
        enabled: crashConfig.enabled,
        endpoint: crashConfig.endpoint,
        promptEnabled: crashConfig.promptEnabled,
      });
      crashConfigMsg = t('settings-crash-saved');
    } catch (e) {
      crashConfigError = String(e);
    }
  }

  async function onVersionClick() {
    if (devSettings.devMode) return;
    versionClicks += 1;
    if (versionClicks < 7) {
      // Android-style feedback from tap 3 onward, purely local.
      tapHint =
        versionClicks >= 3
          ? t('dev-mode-tap-hint', { remaining: 7 - versionClicks })
          : '';
      return;
    }
    versionClicks = 0;
    tapHint = '';
    devSettings.devMode = true;
    toast(t('dev-mode-unlocked'), 'success');
    section = 'developer';
    await loadDevDiagnostics();
  }

  const hasBackend = () => Boolean(window.__TAURI__?.core);

  async function loadDevDiagnostics() {
    if (!hasBackend()) return;
    devBusy = true;
    try {
      devDiagnostics = await tauriInvoke('get_dev_diagnostics');
    } catch (e) {
      toast(String(e), 'error');
    } finally {
      devBusy = false;
    }
    try {
      devRecords = await tauriInvoke('list_dev_launch_records');
    } catch (e) {
      toast(String(e), 'error');
    }
  }

  async function clearDevRecords() {
    if (!hasBackend() || !window.confirm(t('settings-dev-history-clear-confirm'))) return;
    try {
      await tauriInvoke('clear_dev_launch_records');
      devRecords = [];
      toast(t('settings-dev-history-cleared'), 'success');
    } catch (e) {
      toast(String(e), 'error');
    }
  }

  async function openDevtools() {
    if (!hasBackend()) return;
    try {
      await tauriInvoke('open_devtools');
    } catch (e) {
      toast(String(e), 'error');
    }
  }

  async function inspectConfig() {
    if (!hasBackend()) return;
    try {
      devConfig = await tauriInvoke('get_raw_config_json');
      devConfigOpen = true;
    } catch (e) {
      toast(String(e), 'error');
    }
  }

  async function setDevMode(enabled) {
    devSettings.devMode = enabled;
    if (!enabled) {
      // Disabling the master switch also retires every dependent tool so a
      // later re-enable starts from a clean, safe posture.
      devSettings.horizonDevOffline = false;
      devSettings.horizonDevSinglePlayer = false;
      devSettings.horizonAllowUnsignedLocal = false;
      devSettings.jdwpEnabled = false;
      devSettings.mixinDebug = false;
      versionClicks = 0;
      tapHint = '';
      devDiagnostics = null;
      devRecords = [];
      devConfig = '';
      devConfigOpen = false;
      // Never strand the user on a tab that is about to disappear.
      if (section === 'developer') section = 'about';
      toast(t('dev-mode-disabled'), 'info');
      return;
    }
    await loadDevDiagnostics();
  }

  const GC_FLAGS = [
    { flag: '-XX:+UseZGC', badge: 'settings-gc-badge-15plus' },
    { flag: '-XX:+ZGenerational', badge: 'settings-gc-badge-21to23' },
    { flag: '-XX:+UseShenandoahGC', badge: 'settings-gc-badge-15plus' },
    { flag: '-XX:+UseG1GC', badge: 'settings-gc-badge-8to25' },
    { flag: '-XX:+ParallelRefProcEnabled', badge: 'settings-gc-badge-8to25' },
    { flag: '-XX:+AlwaysPreTouch', badge: 'settings-gc-badge-8to25' },
    { flag: '-XX:+UnlockExperimentalVMOptions', badge: 'settings-gc-badge-8to25' },
    { flag: '-XX:+UseStringDeduplication', badge: 'settings-gc-badge-8u20' },
    { flag: '-XX:+DisableExplicitGC', badge: 'settings-gc-badge-8to25' },
    { flag: '-XX:+PerfDisableSharedMem', badge: 'settings-gc-badge-8to25' },
  ];

  const previewFlags = $derived(
    [...customGcFlags, ...extraJvmArgs.split(/\s+/).filter(Boolean)].join(' ') ||
      (gcPreset === 'Default' ? '(none)' : gcPreset),
  );

  // ---- API keys (CurseForge, optional; the zero-key flow works without) ----
  let apiKey = $state('');
  let apiKeyConfigured = $state(false);
  let apiKeyMsg = $state('');
  let apiKeyError = $state('');
  let cfEnabled = $state(true);

  async function refreshCfEnabled() {
    try {
      cfEnabled = await tauriInvoke('get_curseforge_enabled');
    } catch {
      cfEnabled = true;
    }
  }
  refreshCfEnabled();

  async function toggleCfEnabled() {
    const next = !cfEnabled;
    cfEnabled = next;
    try {
      await tauriInvoke('set_curseforge_enabled', { enabled: next });
    } catch (e) {
      cfEnabled = !next;
      apiKeyError = String(e);
    }
  }

  async function refreshApiKey() {
    try {
      const key = await tauriInvoke('get_curseforge_api_key');
      apiKeyConfigured = key.configured;
    } catch (e) {
      apiKeyError = String(e);
    }
  }
  refreshApiKey();

  async function saveApiKey() {
    apiKeyError = '';
    apiKeyMsg = '';
    try {
      await tauriInvoke('set_curseforge_api_key', { apiKey });
      const key = await tauriInvoke('get_curseforge_api_key');
      apiKeyConfigured = key.configured;
      apiKey = '';
      apiKeyMsg = key.configured
        ? t('settings-cf-saved')
        : t('settings-cf-cleared');
    } catch (e) {
      apiKeyError = String(e);
    }
  }

  // ---- Services (renamed API Keys): third-party keys + service overrides ----
  let services = $state({
    msaClientId: '',
    modrinthTokenConfigured: false,
    curseforgeApiKeyConfigured: false,
    curseforgeEnabled: true,
    technicApiKeyConfigured: false,
    technicApiBaseUrl: '',
    pastebinType: 'mclo.gs',
    pastebinBaseUrl: '',
    pastebinApiTokenConfigured: false,
    metaBaseUrl: '',
    assetsBaseUrl: '',
    legacyFmlLibrariesBaseUrl: '',
    liteloaderMirrorUrl: '',
    userAgent: '',
    polyplusBaseUrl: '',
  });
  let servicesMsg = $state('');
  let modgradeMalwareFeedEnabled = $state(true);
  let modgradeLiveLookupEnabled = $state(false);
  let modrinthHashCheckEnabled = $state(true);
  let servicesError = $state('');
  // secret inputs are write-only; never rendered back
  let modrinthToken = $state('');
  let technicApiKey = $state('');
  let pastebinApiToken = $state('');

  async function refreshServices() {
    try {
      const s = await tauriInvoke('get_services_settings');
      services = { ...services, ...s };
      try {
        const mg = await tauriInvoke('get_modgrade_settings');
        modgradeMalwareFeedEnabled = mg?.modgrade_malware_feed_enabled ?? true;
        modgradeLiveLookupEnabled = mg?.modgrade_live_lookup_enabled ?? false;
        modrinthHashCheckEnabled = mg?.modrinth_hash_check_enabled ?? true;
      } catch {}
    } catch {
      /* web preview */
    }
  }
  refreshServices();

  async function saveServices() {
    servicesMsg = '';
    servicesError = '';
    try {
      await tauriInvoke('set_services_settings', { services });
      // optional secret updates (write-only; blank clears, unchanged otherwise)
      if (modrinthToken !== '') {
        await tauriInvoke('set_modrinth_token', { token: modrinthToken });
        modrinthToken = '';
      }
      if (technicApiKey !== '') {
        await tauriInvoke('set_technic_api_key', { apiKey: technicApiKey });
        technicApiKey = '';
      }
      if (pastebinApiToken !== '') {
        await tauriInvoke('set_pastebin_api_token', { token: pastebinApiToken });
        pastebinApiToken = '';
      }
      await refreshServices();
      servicesMsg = t('settings-services-saved');
    } catch (e) {
      servicesError = String(e);
    }
  }

  // ---- custom themes (localStorage-backed) ----
  let customs = $state(listCustomThemes());
  let builderName = $state('');
  let builderDark = $state(true);
  let builderTokens = $state(currentTokens());
  let themeJson = $state('');
  let customMsg = $state('');
  // Hidden themes discovered through the name field, plus the lazily loaded
  // Bad Apple player (its chunk is only fetched on the first unlock).
  let unlocked = $state(listUnlockedThemes());
  let badAppleOpen = $state(false);
  let BadAppleEgg = $state(null);
  let seasonal = $state(seasonalThemeEnabled());
  let bannerDismissed = $state(seasonalBannerDismissed());
  let decemberBanner = $derived(
    shouldShowDecemberBanner({
      month: new Date().getMonth(),
      enabled: seasonal,
      currentTheme: theme,
      dismissed: bannerDismissed,
    }),
  );

  function cloneCurrentTheme() {
    builderTokens = currentTokens();
    customMsg = t('settings-custom-loaded');
  }

  // Presets/secrets may remap only the "Fluent (Auto)" pack; an explicit
  // icon-pack choice is the user's and stays untouched.
  function activateTheme(id) {
    theme = id;
    const pack = themePreset(id)?.iconPack;
    if (pack && getIconPack() === 'fluent-auto') {
      setIconPack(pack);
      iconPack = getIconPack();
    }
  }

  function toggleSeasonal(next) {
    seasonal = next;
    activateTheme(setSeasonalThemeEnabled(next, theme));
    toast(
      t(next ? 'settings-seasonal-enabled' : 'settings-seasonal-disabled'),
      next ? 'success' : 'info',
    );
  }

  function applyChristmas() {
    activateTheme(christmasThemeFor(isDarkTheme(theme)));
  }

  function dismissBanner() {
    dismissSeasonalBanner();
    bannerDismissed = true;
  }

  // ---- wallpaper picker ----
  let wallpaperError = $state('');

  async function pickWallpaperImage() {
    const open = window.__TAURI__?.dialog?.open;
    if (!open) {
      wallpaperError = t('status-file-picker-unavailable');
      return;
    }
    try {
      const picked = await open({
        multiple: false,
        title: t('settings-wallpaper-choose-image'),
        filters: [
          { name: t('filter-images'), extensions: ['png', 'jpg', 'jpeg', 'webp', 'bmp', 'gif'] },
        ],
      });
      if (picked) {
        wallpaper = { ...wallpaper, kind: 'custom', path: String(picked) };
        wallpaperError = '';
      }
    } catch (e) {
      wallpaperError = String(e);
    }
  }

  async function openBadApple() {
    badAppleOpen = true;
    if (BadAppleEgg) return;
    try {
      const mod = await import('./BadAppleEgg.svelte');
      BadAppleEgg = mod.default;
    } catch (e) {
      badAppleOpen = false;
      customMsg = String(e);
    }
  }

  function saveTheme() {
    const resolved = resolveThemeName(builderName);
    if (resolved.kind === 'hidden' && resolved.theme.id !== 'badapple') {
      // `badapple` no longer activates from the theme-name field; it activates
      // from the app search bar. Every other secret still unlocks here.
      unlockHiddenTheme(resolved.theme.id);
      unlocked = listUnlockedThemes();
      activateTheme(resolved.theme.id);
      builderName = '';
      customMsg = '';
      toast(t('easter-egg-unlocked', { name: resolved.theme.label }), 'success');
      if (resolved.theme.egg === 'badapple') void openBadApple();
      return;
    }
    try {
      const saved = saveCustomTheme({
        name: resolved.kind === 'custom' ? resolved.name : resolved.theme.label,
        dark: builderDark,
        tokens: builderTokens,
      });
      customs = listCustomThemes();
      theme = saved.id;
      customMsg = t('settings-theme-saved', { name: saved.name });
    } catch (e) {
      customMsg = String(e);
    }
  }

  function removeTheme(id) {
    deleteCustomTheme(id);
    customs = listCustomThemes();
    if (theme === id) theme = DEFAULT_THEME;
    customMsg = t('settings-theme-deleted');
  }

  function exportTheme() {
    themeJson = JSON.stringify(
      {
        name: builderName.trim() || t('settings-theme-name'),
        dark: builderDark,
        tokens: builderTokens,
      },
      null,
      2,
    );
    customMsg = t('settings-theme-exported');
  }

  function importTheme() {
    try {
      const raw = JSON.parse(themeJson);
      if (!raw || typeof raw !== 'object' || Array.isArray(raw)) {
        throw new Error(t('settings-theme-expected'));
      }
      const saved = saveCustomTheme(raw);
      customs = listCustomThemes();
      theme = saved.id;
      customMsg = t('settings-theme-imported', { name: saved.name });
      themeJson = '';
    } catch (e) {
      customMsg = t('settings-theme-import-failed', { error: e });
    }
  }

  // Native directory picker; the chosen path lands in the bound input and
  // the Save button persists it.
  async function browseDir(current) {
    const open = window.__TAURI__?.dialog?.open;
    if (!open) return null;
    try {
      const picked = await open({
        directory: true,
        multiple: false,
        defaultPath: current && current.trim() ? current.trim() : undefined,
      });
      return typeof picked === 'string' ? picked : null;
    } catch {
      return null;
    }
  }

  // ---- folders (the former Storage & Staging page) ----
  // Nine configurable roots; blank inputs keep the default subdirectory
  // under the app data folder (`io.github.blackcatofficialytb.twilightmc`).
  // Labels and hints come from the settings-folder-* messages.
  const FOLDERS = [
    { key: 'instances' },
    { key: 'shared' },
    { key: 'versions' },
    { key: 'mods' },
    { key: 'icons' },
    { key: 'java' },
    { key: 'skins' },
    { key: 'downloads' },
    { key: 'servers' },
  ];

  // Per-row editable text; blank = default. Re-seeded from the backend
  // whenever fresh storage paths arrive (open, save, reset).
  let folderInputs = $state({});

  $effect(() => {
    if (!storage) return;
    folderInputs = {
      instances: storage.is_default_instances ? '' : storage.instances_dir,
      shared: storage.is_default_shared ? '' : storage.shared_dir,
      versions: storage.is_default_versions ? '' : storage.versions_dir,
      mods: storage.is_default_mods ? '' : storage.mods_dir,
      icons: storage.is_default_icons ? '' : storage.icons_dir,
      java: storage.is_default_java ? '' : storage.java_dir,
      skins: storage.is_default_skins ? '' : storage.skins_dir,
      // the backend only reports the configured override here (empty = default)
      downloads: storage.downloads_dir || '',
      servers: storage.is_default_servers ? '' : storage.servers_dir,
    };
  });

  // ---- global CAS storage (uv-style) ----
  let casStats = $state(null);
  let casBusy = $state(false);
  let casMsg = $state('');

  function formatBytes(bytes) {
    const value = Number(bytes) || 0;
    if (value >= 1024 * 1024) return `${(value / (1024 * 1024)).toFixed(1)} MB`;
    if (value >= 1024) return `${(value / 1024).toFixed(1)} KB`;
    return `${value} B`;
  }

  async function refreshCasStats() {
    casBusy = true;
    casMsg = '';
    try {
      casStats = await tauriInvoke('get_cas_stats');
    } catch (e) {
      casMsg = String(e);
    } finally {
      casBusy = false;
    }
  }

  async function runCasDeduplicate() {
    casBusy = true;
    casMsg = '';
    try {
      const report = await tauriInvoke('run_cas_deduplicate');
      casMsg = t('cas-done-deduplicate', {
        files: report.deduplicated_files,
        size: formatBytes(report.bytes_reclaimed),
      });
      // Cross-mount (EXDEV) outcome: symlinks succeeded where the mount
      // allowed them; a mount that rejected symlinks (e.g. NTFS-on-Linux)
      // fell back to copies — say how many, with the first reason inline.
      if (report.cross_filesystem_links > 0) {
        casMsg += ` ${t('cas-done-cross-filesystem', { count: report.cross_filesystem_links })}`;
      }
      if (report.fallback_errors?.length > 0) {
        casMsg += ` ${t('cas-done-symlink-fallback', { count: report.fallback_errors.length })} ${report.fallback_errors[0]}`;
      }
      await refreshCasStats();
    } catch (e) {
      casMsg = String(e);
    } finally {
      casBusy = false;
    }
  }

  async function runCasGc() {
    casBusy = true;
    casMsg = '';
    try {
      const report = await tauriInvoke('run_cas_gc');
      casMsg = t('cas-done-gc', {
        count: report.removed_blobs,
        size: formatBytes(report.reclaimed_bytes),
      });
      await refreshCasStats();
    } catch (e) {
      casMsg = String(e);
    } finally {
      casBusy = false;
    }
  }

  $effect(() => {
    if (section === 'storage' && casStats === null) void refreshCasStats();
  });

  // The path that actually runs for a row; downloads shows the effective
  // staging root rather than the raw override.
  function resolvedPath(key) {
    if (!storage) return '';
    return key === 'downloads' ? storage.staging_root : storage[`${key}_dir`];
  }

  function isDefault(key) {
    if (!storage) return true;
    return key === 'downloads' ? storage.is_default_staging : storage[`is_default_${key}`];
  }

  const REPO = 'https://github.com/BlackCatOfficialytb/TwilightMC-OSS';
  const WEBSITE = 'https://twilightmc.blackcatofficial.dpdns.org/';
  const TANGLED = 'https://tangled.org/quanvm0501.tngl.sh/twilightmc-oss';
  const CROWDIN = 'https://crowdin.com/project/twilightmc-oss';
  const CAS_CRATE = 'https://crates.io/crates/twilight-cas';
  const DISCORD = 'https://dsc.gg/blackcatofficial';
  const SABATANK = 'https://discord.gg/sabatank';

  // Offline host identity: no network call, just the browser's platform
  // hints. The build version comes from the `version` prop.
  const HOST = (() => {
    if (typeof navigator === 'undefined') return { os: 'unknown', arch: 'unknown' };
    const ua = navigator.userAgent || '';
    const os = navigator.userAgentData?.platform || navigator.platform || 'unknown';
    const arch = /arm64|aarch64/i.test(ua)
      ? 'arm64'
      : /x86_64|x64|win64|intel/i.test(ua)
        ? 'x86_64'
        : 'unknown';
    return { os, arch };
  })();
</script>

<div class="flex h-full min-h-0 overflow-hidden">
  <!-- left navigation rail -->
  <nav
    class="flex h-full min-h-0 w-56 shrink-0 flex-col overflow-y-auto border-r border-(--border) bg-(--bg-subtle) p-3"
    aria-label={t('settings-sections-aria')}
  >
    <button
      class="mb-3 flex h-9 items-center gap-2 rounded px-2.5 text-left text-[13px] font-medium text-(--text-muted) hover:bg-(--bg-surface) hover:text-(--text-main)"
      title={t('nav-back-home-title')}
      onclick={onback}
    >
      <span class="w-5 shrink-0 text-center text-[15px]">←</span>
      <span class="truncate">{t('header-back-home')}</span>
    </button>
    <div class="flex flex-col gap-0.5">
      {#each sections as s (s.id)}
        <button
          class="flex h-10 items-center gap-2.5 rounded px-2.5 text-left text-[13px] {section === s.id
            ? 'bg-(--brand-tint) font-medium text-(--accent)'
            : 'text-(--text-muted) hover:bg-(--bg-surface) hover:text-(--text-main)'}"
          aria-current={section === s.id ? 'true' : undefined}
          onclick={() => (section = s.id)}
        >
          <span class="flex w-5 shrink-0 items-center justify-center text-[15px]">
            <Twemoji emoji={s.icon} size={15} />
          </span>
          <span class="truncate">{t(s.label)}</span>
        </button>
      {/each}
    </div>
    <button
      class="mt-4 flex h-10 items-center gap-2.5 rounded px-2.5 text-left text-[13px] text-(--text-muted) hover:bg-(--bg-surface) hover:text-(--text-main)"
      title={t('settings-accounts-title')}
      onclick={onopenaccounts}
    >
      <span class="flex w-5 shrink-0 items-center justify-center">
        <LauncherIcon name="accounts" size={15} />
      </span>
      <span class="truncate">{t('nav-accounts')}</span>
    </button>
  </nav>

  <!-- content column -->
  <div class="min-h-0 min-w-0 flex-1 overflow-y-auto">
    <div class="mx-auto max-w-2xl p-8">
      {#if section === 'appearance'}
        <h2 class="text-[16px] font-semibold">{t('settings-appearance-title')}</h2>
        <p class="mt-1 text-[12px] text-(--text-muted)">
          {t('settings-appearance-desc')}
        </p>

        {#if decemberBanner}
          <div class="mt-4 flex flex-wrap items-center gap-2 rounded border border-(--accent)/40 bg-(--brand-tint) p-3">
            <p class="min-w-0 flex-1 text-[12px]">{t('settings-december-banner')}</p>
            <button
              type="button"
              class="rounded bg-(--accent) px-3 py-1.5 text-[12px] font-medium text-(--on-accent) hover:bg-(--accent-hover)"
              onclick={applyChristmas}
            >
              {t('settings-december-apply')}
            </button>
            <button
              type="button"
              class="rounded border border-(--border) px-3 py-1.5 text-[12px] text-(--text-muted) hover:border-(--accent) hover:text-(--text-main)"
              onclick={dismissBanner}
            >
              {t('settings-december-dismiss')}
            </button>
          </div>
        {/if}

        <h3 class="mt-8 text-[11px] font-semibold uppercase tracking-wide text-(--text-muted)">{t('settings-theme')}</h3>
        <div class="mt-3 grid grid-cols-2 gap-2 sm:grid-cols-3">
          {#each THEME_PRESETS as p (p.id)}
            <button
              class="flex flex-col gap-1.5 rounded border p-2.5 text-left {theme === p.id
                ? 'border-(--accent) bg-(--brand-tint)'
                : 'border-(--border) hover:border-(--text-muted)'}"
              aria-pressed={theme === p.id}
              title={t('settings-theme-ground-title', {
                name: t(`theme-preset-${p.id}`),
                ground: p.dark ? t('settings-dark-ground') : t('settings-light-ground'),
              })}
              onclick={() => activateTheme(p.id)}
            >
              <span class="flex gap-1" aria-hidden="true">
                <span class="h-4 w-4 rounded-full border border-black/20" style="background:{p.swatch[0]}"></span>
                <span class="h-4 w-4 rounded-full border border-black/20" style="background:{p.swatch[1]}"></span>
                <span class="h-4 w-4 rounded-full border border-black/20" style="background:{p.swatch[2]}"></span>
              </span>
              <span class="text-[12px] font-medium">{t(`theme-preset-${p.id}`)}</span>
              <span class="text-[10px] text-(--text-muted)">{p.dark ? t('settings-dark-ground') : t('settings-light-ground')}</span>
            </button>
          {/each}
          {#each customs as c (c.id)}
            <!-- card is a div (a real button would nest the delete button) -->
            <div
              class="relative flex flex-col gap-1.5 rounded border p-2.5 text-left {theme === c.id
                ? 'border-(--accent) bg-(--brand-tint)'
                : 'border-(--border) hover:border-(--text-muted)'}"
              role="button"
              tabindex="0"
              title={t('settings-theme-ground-title', {
                name: c.name,
                ground: c.dark ? t('settings-dark-ground') : t('settings-light-ground'),
              })}
              onclick={() => activateTheme(c.id)}
              onkeydown={(e) => {
                if (e.key === 'Enter' || e.key === ' ') {
                  e.preventDefault();
                  activateTheme(c.id);
                }
              }}
            >
              <span class="flex gap-1" aria-hidden="true">
                <span class="h-4 w-4 rounded-full border border-black/20" style="background:{c.tokens.bg1}"></span>
                <span class="h-4 w-4 rounded-full border border-black/20" style="background:{c.tokens.bg3}"></span>
                <span class="h-4 w-4 rounded-full border border-black/20" style="background:{c.tokens.accent1}"></span>
              </span>
              <span class="truncate pr-4 text-[12px] font-medium">{c.name}</span>
              <span class="text-[10px] text-(--text-muted)">{t('common-custom')} · {c.dark ? t('settings-dark-ground') : t('settings-light-ground')}</span>
              <button
                class="absolute right-1.5 top-1.5 flex h-5 w-5 items-center justify-center rounded text-[10px] text-(--text-muted) hover:bg-rose-500/15 hover:text-rose-400"
                title={t('settings-delete-theme', { name: c.name })}
                aria-label={t('settings-delete-theme', { name: c.name })}
                onclick={(e) => {
                  e.stopPropagation();
                  removeTheme(c.id);
                }}
              >
                ✕
              </button>
            </div>
          {/each}
          {#if unlocked.length > 0}
            <div class="col-span-full mt-4 border-t border-(--border) pt-4">
              <h4 class="text-[11px] font-semibold uppercase tracking-wide text-(--text-muted)">
                {t('settings-unlocked-secrets')}
              </h4>
              <p class="mt-1 text-[11px] text-(--text-muted)">
                {t('settings-unlocked-secrets-desc')}
              </p>
            </div>
            {#each unlocked as h (h.id)}
              <button
                class="flex flex-col gap-1.5 rounded border p-2.5 text-left {theme === h.id
                  ? 'border-(--accent) bg-(--brand-tint)'
                  : 'border-(--border) hover:border-(--text-muted)'}"
                aria-pressed={theme === h.id}
                title={t('settings-theme-ground-title', {
                  name: h.label,
                  ground: h.dark ? t('settings-dark-ground') : t('settings-light-ground'),
                })}
                onclick={() => activateTheme(h.id)}
              >
                <span class="flex gap-1" aria-hidden="true">
                  <span class="h-4 w-4 rounded-full border border-black/20" style="background:{h.swatch[0]}"></span>
                  <span class="h-4 w-4 rounded-full border border-black/20" style="background:{h.swatch[1]}"></span>
                  <span class="h-4 w-4 rounded-full border border-black/20" style="background:{h.swatch[2]}"></span>
                </span>
                <span class="truncate text-[12px] font-medium">{h.label}</span>
                <span class="text-[10px] text-(--text-muted)">{t('settings-secret-theme')}</span>
              </button>
            {/each}
          {/if}
        </div>

        <div class="mt-3 flex items-center justify-between gap-4 rounded border border-(--border) bg-(--bg-subtle) p-4">
          <div class="min-w-0">
            <div class="text-[12px] font-medium">{t('settings-seasonal-theme')}</div>
            <p class="mt-1 text-[11px] text-(--text-muted)">
              {t('settings-seasonal-theme-desc')}
            </p>
          </div>
          <button
            type="button"
            role="switch"
            aria-checked={seasonal}
            class="relative h-6 w-11 shrink-0 rounded-full border transition-colors {seasonal
              ? 'border-transparent bg-(--accent)'
              : 'border-(--border) bg-(--bg-surface)'}"
            aria-label={t('settings-seasonal-theme')}
            title={t('settings-seasonal-theme')}
            onclick={() => toggleSeasonal(!seasonal)}
          >
            <span
              class="absolute top-[2px] left-[2px] h-[18px] w-[18px] rounded-full bg-white shadow transition-transform {seasonal
                ? 'translate-x-[20px]'
                : ''}"
              aria-hidden="true"
            ></span>
          </button>
        </div>

        <h3 class="mt-8 text-[11px] font-semibold uppercase tracking-wide text-(--text-muted)">{t('settings-accent')}</h3>
        <div class="mt-3">
          <AccentPicker {theme} />
        </div>

        <h3 class="mt-8 text-[11px] font-semibold uppercase tracking-wide text-(--text-muted)">{t('settings-wallpaper')}</h3>
        <p class="mt-1 text-[12px] text-(--text-muted)">
          {t('settings-wallpaper-desc')}
        </p>
        <div class="mt-3 grid grid-cols-2 gap-2 sm:grid-cols-3">
          <button
            type="button"
            class="flex flex-col gap-1.5 rounded border p-2.5 text-left {wallpaper.kind === 'none'
              ? 'border-(--accent) bg-(--brand-tint)'
              : 'border-(--border) hover:border-(--text-muted)'}"
            aria-pressed={wallpaper.kind === 'none'}
            onclick={() => (wallpaper = { ...wallpaper, kind: 'none' })}
          >
            <span aria-hidden="true" class="h-16 w-full rounded border border-(--border) bg-(--bg-canvas)"></span>
            <span class="text-[12px] font-medium">{t('settings-wallpaper-none')}</span>
          </button>
          {#each WALLPAPER_PRESETS as p (p.id)}
            <button
              type="button"
              class="flex flex-col gap-1.5 rounded border p-2.5 text-left {wallpaper.kind === 'preset' &&
              wallpaper.id === p.id
                ? 'border-(--accent) bg-(--brand-tint)'
                : 'border-(--border) hover:border-(--text-muted)'}"
              aria-pressed={wallpaper.kind === 'preset' && wallpaper.id === p.id}
              onclick={() => (wallpaper = { ...wallpaper, kind: 'preset', id: p.id })}
            >
              <span
                aria-hidden="true"
                class="h-16 w-full rounded border border-black/20"
                style="background-image:{p.gradient}; background-size:cover; background-position:center;"
              ></span>
              <span class="text-[12px] font-medium">{t(`settings-wallpaper-preset-${p.id}`)}</span>
            </button>
          {/each}
          <button
            type="button"
            class="flex flex-col gap-1.5 rounded border p-2.5 text-left {wallpaper.kind === 'custom'
              ? 'border-(--accent) bg-(--brand-tint)'
              : 'border-(--border) hover:border-(--text-muted)'}"
            aria-pressed={wallpaper.kind === 'custom'}
            title={wallpaper.kind === 'custom' ? wallpaper.path : undefined}
            onclick={pickWallpaperImage}
          >
            <span
              aria-hidden="true"
              class="h-16 w-full rounded border border-(--border) bg-(--bg-canvas) bg-cover bg-center"
              style="background-image:{wallpaper.kind === 'custom' ? wallpaperImage(wallpaper) : ''};"
            ></span>
            <span class="truncate text-[12px] font-medium">{t('settings-wallpaper-custom')}</span>
            <span class="text-[10px] text-(--text-muted)">{t('settings-wallpaper-choose-image')}</span>
          </button>
        </div>
        {#if wallpaperError}
          <p class="mt-2 text-[12px] text-rose-400">{wallpaperError}</p>
        {/if}
        {#if wallpaper.kind !== 'none'}
          <div class="mt-3 space-y-3 rounded border border-(--border) bg-(--bg-subtle) p-4">
            <label class="block">
              <span class="flex items-center justify-between text-[12px] font-medium">
                <span>{t('settings-wallpaper-dim')}</span>
                <span class="text-(--text-muted)">{wallpaper.dim}%</span>
              </span>
              <input
                class="mt-1.5 w-full accent-[var(--accent)]"
                type="range"
                min="0"
                max="90"
                step="1"
                value={wallpaper.dim}
                oninput={(e) => (wallpaper = { ...wallpaper, dim: Number(e.currentTarget.value) })}
              />
            </label>
            <label class="block">
              <span class="flex items-center justify-between text-[12px] font-medium">
                <span>{t('settings-wallpaper-blur')}</span>
                <span class="text-(--text-muted)">{wallpaper.blur}px</span>
              </span>
              <input
                class="mt-1.5 w-full accent-[var(--accent)]"
                type="range"
                min="0"
                max="24"
                step="1"
                value={wallpaper.blur}
                oninput={(e) => (wallpaper = { ...wallpaper, blur: Number(e.currentTarget.value) })}
              />
            </label>
            <div class="flex justify-end">
              <button
                type="button"
                class="rounded border border-(--border) px-3 py-1.5 text-[12px] text-(--text-muted) hover:border-rose-500 hover:text-rose-400"
                onclick={() => (wallpaper = { ...wallpaper, kind: 'none' })}
              >
                {t('settings-wallpaper-remove')}
              </button>
            </div>
          </div>
        {/if}

        <h3 class="mt-8 text-[11px] font-semibold uppercase tracking-wide text-(--text-muted)">{t('settings-icon-pack')}</h3>
        <p class="mt-1 text-[12px] text-(--text-muted)">
          {t('settings-icon-pack-desc')}
        </p>
        <div class="mt-3 grid grid-cols-2 gap-2 sm:grid-cols-4">
          {#each ICON_PACKS as p (p.id)}
            <button
              class="flex flex-col items-start gap-2 rounded border p-2.5 text-left {iconPack === p.id
                ? 'border-(--accent) bg-(--brand-tint)'
                : 'border-(--border) hover:border-(--text-muted)'}"
              aria-pressed={iconPack === p.id}
              title="{t(`icon-pack-${p.id}`)}: {t(`pack-hint-${p.id}`)}"
              onclick={() => {
                setIconPack(p.id);
                iconPack = getIconPack();
              }}
            >
              <span class="flex items-center gap-2">
                <LauncherIcon name="instances" size={16} pack={p.id} />
                <LauncherIcon name="settings" size={16} pack={p.id} />
                <LauncherIcon name="accounts" size={16} pack={p.id} />
              </span>
              <span class="text-[12px] font-medium">{t(`icon-pack-${p.id}`)}</span>
              <span class="text-[10px] text-(--text-muted)">{t(`pack-hint-${p.id}`)}</span>
            </button>
          {/each}
        </div>

        <h3 class="mt-8 text-[11px] font-semibold uppercase tracking-wide text-(--text-muted)">{t('settings-emoji-pack')}</h3>
        <p class="mt-1 text-[12px] text-(--text-muted)">
          {t('settings-emoji-pack-desc')}
        </p>
        <div class="mt-3 grid grid-cols-2 gap-2 sm:grid-cols-3">
          {#each EMOJI_PACKS as p (p.id)}
            <button
              class="flex flex-col items-start gap-2 rounded border p-2.5 text-left {emojiPack === p.id
                ? 'border-(--accent) bg-(--brand-tint)'
                : 'border-(--border) hover:border-(--text-muted)'}"
              aria-pressed={emojiPack === p.id}
              title="{t(`emoji-pack-${p.id}`)}: {t(`emoji-pack-hint-${p.id}`)}"
              onclick={() => {
                setEmojiPack(p.id);
                emojiPack = getEmojiPack();
              }}
            >
              <span class="flex items-center gap-2">
                <Twemoji emoji="⚙" size={16} pack={p.id} />
                <Twemoji emoji="🎨" size={16} pack={p.id} />
                <Twemoji emoji="🦀" size={16} pack={p.id} />
                <Twemoji emoji="🚀" size={16} pack={p.id} />
              </span>
              <span class="text-[12px] font-medium">{t(`emoji-pack-${p.id}`)}</span>
              <span class="text-[10px] text-(--text-muted)">{t(`emoji-pack-hint-${p.id}`)}</span>
            </button>
          {/each}
        </div>

        <h3 class="mt-8 text-[11px] font-semibold uppercase tracking-wide text-(--text-muted)">{t('settings-custom-theme')}</h3>
        <p class="mt-1 text-[12px] text-(--text-muted)">
          {t('settings-custom-theme-desc')}
        </p>
        <div class="mt-3 rounded border border-(--border) bg-(--bg-subtle) p-4">
          <div class="flex flex-wrap items-center gap-2">
            <input
              class="h-8 min-w-0 flex-1 rounded border border-(--border) bg-(--bg-canvas) px-2.5 text-[12px] outline-none placeholder:text-(--text-muted) focus:border-(--accent)"
              placeholder={t('settings-theme-name')}
              bind:value={builderName}
              onkeydown={(e) => {
                if (e.key === 'Enter') {
                  e.preventDefault();
                  saveTheme();
                }
              }}
              aria-label={t('settings-theme-name')}
            />
            <div class="flex overflow-hidden rounded border border-(--border)" role="group" aria-label={t('settings-ground-type')}>
              <button
                type="button"
                class="px-3 py-1.5 text-[12px] {builderDark
                  ? 'bg-(--accent) font-medium text-(--on-accent)'
                  : 'text-(--text-muted) hover:bg-(--bg-surface) hover:text-(--text-main)'}"
                aria-pressed={builderDark}
                onclick={() => (builderDark = true)}
              >
                {t('settings-dark')}
              </button>
              <button
                type="button"
                class="px-3 py-1.5 text-[12px] {!builderDark
                  ? 'bg-(--accent) font-medium text-(--on-accent)'
                  : 'text-(--text-muted) hover:bg-(--bg-surface) hover:text-(--text-main)'}"
                aria-pressed={!builderDark}
                onclick={() => (builderDark = false)}
              >
                {t('settings-light')}
              </button>
            </div>
          </div>
          <div class="mt-3 grid grid-cols-2 gap-2 sm:grid-cols-4">
            {#each TOKEN_FIELDS as f (f.key)}
              <label class="flex flex-col gap-1">
                <span class="text-[10px] uppercase tracking-wide text-(--text-muted)">{t(`settings-token-${f.key}`)}</span>
                <span class="flex items-center gap-1">
                  <input
                    type="color"
                    value={builderTokens[f.key]}
                    oninput={(e) => (builderTokens = { ...builderTokens, [f.key]: e.currentTarget.value })}
                    class="h-7 w-8 shrink-0 cursor-pointer rounded border border-(--border) bg-(--bg-canvas) p-0.5"
                    title={t('settings-token-color-label', { label: t(`settings-token-${f.key}`) })}
                    aria-label={t('settings-token-color-label', { label: t(`settings-token-${f.key}`) })}
                  />
                  <input
                    value={builderTokens[f.key]}
                    oninput={(e) => (builderTokens = { ...builderTokens, [f.key]: e.currentTarget.value })}
                    class="h-7 min-w-0 flex-1 rounded border border-(--border) bg-(--bg-canvas) px-1.5 font-mono text-[11px] uppercase outline-none focus:border-(--accent)"
                    spellcheck="false"
                    aria-label={t('settings-token-hex-label', { label: t(`settings-token-${f.key}`) })}
                  />
                </span>
              </label>
            {/each}
          </div>
          <div class="mt-3 flex flex-wrap gap-2">
            <button
              class="rounded border border-(--border) px-3 py-1.5 text-[12px] text-(--text-muted) hover:border-(--accent) hover:text-(--text-main)"
              title={t('settings-clone-title')}
              onclick={cloneCurrentTheme}
            >
              {t('settings-clone-theme')}
            </button>
            <button
              class="rounded bg-(--accent) px-4 py-1.5 text-[12px] font-medium text-(--on-accent) hover:bg-(--accent-hover)"
              onclick={saveTheme}
            >
              {t('settings-save-theme')}
            </button>
          </div>
        </div>

        <h3 class="mt-6 text-[11px] font-semibold uppercase tracking-wide text-(--text-muted)">{t('settings-import-export')}</h3>
        <div class="mt-2">
          <textarea
            bind:value={themeJson}
            rows="5"
            spellcheck="false"
            class="w-full rounded border border-(--border) bg-(--bg-canvas) p-2 font-mono text-[11px] outline-none placeholder:text-(--text-muted) focus:border-(--accent)"
            placeholder={t('settings-theme-json')}
            aria-label={t('settings-theme-json')}
          ></textarea>
          <div class="mt-2 flex gap-2">
            <button
              class="rounded border border-(--border) px-3 py-1.5 text-[12px] text-(--text-muted) hover:border-(--accent) hover:text-(--text-main)"
              title={t('settings-export-title')}
              onclick={exportTheme}
            >
              ⤒ {t('settings-export-draft')}
            </button>
            <button
              class="rounded border border-(--border) px-3 py-1.5 text-[12px] text-(--text-muted) hover:border-(--accent) hover:text-(--text-main)"
              title={t('settings-import-title')}
              onclick={importTheme}
            >
              ⤓ {t('settings-import-json')}
            </button>
          </div>
        </div>
        {#if customMsg}
          <p class="mt-2 text-[12px] text-(--text-muted)">{customMsg}</p>
        {/if}
        {#if badAppleOpen && BadAppleEgg}
          <BadAppleEgg onclose={() => (badAppleOpen = false)} />
        {/if}

        <h3 class="mt-8 text-[11px] font-semibold uppercase tracking-wide text-(--text-muted)">{t('settings-background-tasks-title')}</h3>
        <p class="mt-1 text-[12px] text-(--text-muted)">{t('settings-background-tasks-desc')}</p>
        <div
          class="mt-3 grid max-w-md grid-cols-2 gap-2"
          role="group"
          aria-label={t('settings-background-tasks-corner')}
        >
          {#each TASK_CORNERS as corner (corner)}
            <button
              type="button"
              class="rounded-md border px-3 py-2 text-left text-[12px] {taskState.corner === corner
                ? 'border-(--accent) bg-(--brand-tint) font-medium text-(--accent)'
                : 'border-(--border) text-(--text-muted) hover:border-(--text-muted) hover:text-(--text-main)'}"
              aria-pressed={taskState.corner === corner}
              onclick={() => void setTasksCorner(corner)}
            >
              {cornerLabel(corner)}
            </button>
          {/each}
        </div>
      {:else if section === 'language'}
        <h2 class="text-[16px] font-semibold">{t('settings-language')}</h2>
        <p class="mt-1 text-[12px] text-(--text-muted)">
          {t('settings-language-desc')}
        </p>
        <select
          class="mt-4 h-9 w-full rounded border border-(--border) bg-(--bg-subtle) px-2 text-[13px] outline-none focus:border-(--accent)"
          value={getLocale()}
          onchange={(e) => void setLocale(e.currentTarget.value)}
          aria-label={t('settings-language')}
        >
          {#each SUPPORTED_LOCALES as loc (loc.id)}
            <option value={loc.id}>{t(loc.label)}</option>
          {/each}
        </select>

        <div class="mt-6 rounded border border-(--border) bg-(--bg-subtle) p-4">
          <div class="text-[12px] font-medium">{t('settings-language-translations-title')}</div>
          <p class="mt-1 text-[11px] text-(--text-muted)">
            {t('settings-language-fluent-desc')}
          </p>
          <button
            class="mt-2 text-[12px] text-(--accent) hover:underline"
            onclick={() => onopenurl?.(`${CROWDIN}`)}
          >
            ↗ {t('settings-crowdin')}
          </button>
        </div>

      {:else if section === 'java'}
        <h2 class="text-[16px] font-semibold">{t('settings-java-title')}</h2>
        <p class="mt-1 text-[12px] text-(--text-muted)">
          {t('settings-java-desc')}
        </p>

        <h3 class="mt-8 text-[11px] font-semibold uppercase tracking-wide text-(--text-muted)">{t('settings-java-runtime')}</h3>
        <select
          class="mt-2 h-9 w-full rounded border border-(--border) bg-(--bg-subtle) px-2 text-[13px] outline-none focus:border-(--accent)"
          bind:value={javaPath}
        >
          <option value="">{t('settings-java-auto')}</option>
          {#each runtimes as r (r.executable)}
            <option value={r.executable}>{t('settings-java-option', { major: r.major, home: r.home })}</option>
          {/each}
          {#each addedJava.filter((p) => !runtimes.some((r) => r.executable === p)) as path (path)}
            <option value={path}>{t('settings-java-custom-option', { path })}</option>
          {/each}
        </select>
        {#if !runtimes.length}
          <p class="mt-2 text-[12px] text-(--text-muted)">
            {scanning ? t('settings-java-probing') : t('settings-java-none')}
          </p>
        {/if}
        {#if javaError}
          <p class="mt-2 text-[12px] text-rose-400">{javaError}</p>
        {/if}

        <div class="mt-3 flex flex-wrap items-center gap-2">
          <button
            class="flex items-center gap-1.5 rounded border border-(--accent) px-3 py-1.5 text-[12px] font-medium text-(--accent) hover:bg-(--bg-subtle) disabled:opacity-50"
            disabled={javaBusy}
            title={t('settings-java-autodownload-title')}
            onclick={() => ondownloadjava?.()}
          >
            <LauncherIcon name="download" size={13} /> {t('settings-java-autodownload-open')}
          </button>
          <button
            class="rounded border border-(--border) px-3 py-1.5 text-[12px] text-(--text-muted) hover:border-(--accent) hover:text-(--text-main) disabled:opacity-50"
            disabled={scanning}
            onclick={onscanjava}
          >
            ↻ {t('settings-java-rescan')}
          </button>
          <button
            class="rounded border border-(--border) px-3 py-1.5 text-[12px] text-(--text-muted) hover:border-(--accent) hover:text-(--text-main) disabled:opacity-50"
            disabled={javaBusy}
            onclick={browseJava}
          >
            {javaBusy ? t('settings-java-checking') : t('settings-java-browse')}
          </button>
          <button
            class="rounded bg-(--accent) px-3 py-1.5 text-[12px] font-medium text-(--on-accent) hover:bg-(--accent-hover) disabled:opacity-50"
            disabled={javaBusy || javaPath === appliedPath}
            onclick={() => applyJava(javaPath)}
          >
            {t('settings-java-apply')}
          </button>
        </div>

        <p class="mt-2 flex items-center gap-1.5 text-[11px] text-(--text-muted)">
          <span
            class="inline-block h-1.5 w-1.5 rounded-full {appliedPath ? 'bg-(--accent)' : 'bg-(--text-muted)'}"
          ></span>
          {t('settings-java-active')}
          <span class="font-mono">{appliedPath || t('settings-java-auto-lower')}</span>
          {#if javaPath !== appliedPath}
            <span class="text-amber-400">{t('settings-java-not-applied')}</span>
          {/if}
        </p>
        {#if javaPickMsg}
          <p class="mt-1 text-[12px] text-(--accent)">{javaPickMsg}</p>
        {/if}
        {#if javaPickError}
          <p role="alert" class="mt-1 text-[12px] text-rose-400">{javaPickError}</p>
        {/if}
        {#if addedJava.length}
          <ul class="mt-2 space-y-0.5">
            {#each addedJava as path (path)}
              <li class="flex items-center justify-between gap-2 text-[11px] text-(--text-muted)">
                <span class="truncate font-mono" title={path}>{path}</span>
                {#if appliedPath === path}
                  <span class="shrink-0 text-(--accent)">{t('settings-java-active-badge')}</span>
                {/if}
              </li>
            {/each}
          </ul>
        {/if}

        <!-- Auto-download is the modal-only flow; no inline duplicate card. -->

        <h3 class="mt-8 text-[11px] font-semibold uppercase tracking-wide text-(--text-muted)">{t('settings-memory-title')}</h3>
        <div class="mt-3 flex items-center gap-3">
          <span class="w-12 font-mono text-[12px] text-(--text-muted)">-Xms</span>
          <input type="range" min="0" max="16384" step="256" bind:value={minMem} class="flex-1 accent-[var(--accent)]" />
          <input
            type="number"
            min="0"
            max="65536"
            step="256"
            bind:value={minMem}
            class="h-8 w-24 rounded border border-(--border) bg-(--bg-subtle) px-2 text-right text-[12px] outline-none focus:border-(--accent)"
          />
          <span class="w-8 text-[11px] text-(--text-muted)">MiB</span>
        </div>
        <div class="mt-3 flex items-center gap-3">
          <span class="w-12 font-mono text-[12px] text-(--text-muted)">-Xmx</span>
          <input type="range" min="0" max="16384" step="256" bind:value={maxMem} class="flex-1 accent-[var(--accent)]" />
          <input
            type="number"
            min="0"
            max="65536"
            step="256"
            bind:value={maxMem}
            class="h-8 w-24 rounded border border-(--border) bg-(--bg-subtle) px-2 text-right text-[12px] outline-none focus:border-(--accent)"
          />
          <span class="w-8 text-[11px] text-(--text-muted)">MiB</span>
        </div>
        <p class="mt-2 text-[12px] text-(--text-muted)">{t('settings-memory-hint')}</p>

        <div class="mt-4 flex items-center justify-between gap-4 rounded border border-(--border) bg-(--bg-subtle) p-4">
          <div class="min-w-0">
            <div class="text-[12px] font-medium">{t('settings-show-terminal')}</div>
            <p class="mt-1 text-[11px] text-(--text-muted)">
              {t('settings-show-terminal-desc')}
            </p>
          </div>
          <button
            type="button"
            role="switch"
            aria-checked={showTerminalOnLaunch}
            class="relative h-6 w-11 shrink-0 rounded-full border transition-colors {showTerminalOnLaunch
              ? 'border-transparent bg-(--accent)'
              : 'border-(--border) bg-(--bg-surface)'}"
            aria-label={t('settings-show-terminal')}
            title={t('settings-show-terminal')}
            onclick={() => (showTerminalOnLaunch = !showTerminalOnLaunch)}
          >
            <span
              class="absolute top-[2px] left-[2px] h-[18px] w-[18px] rounded-full bg-white shadow transition-transform {showTerminalOnLaunch
                ? 'translate-x-[20px]'
                : ''}"
              aria-hidden="true"
            ></span>
          </button>
        </div>

        <div class="mt-6 rounded border border-(--border) bg-(--bg-subtle) p-4">
          <div class="text-[12px] font-medium">{t('settings-gc-preset')}</div>
          <select
            class="mt-2 h-9 w-full rounded border border-(--border) bg-(--bg-subtle) px-2 text-[13px] outline-none focus:border-(--accent)"
            bind:value={gcPreset}
            aria-label={t('settings-gc-preset')}
          >
            <option value="Default">{t('settings-gc-default')}</option>
            <option value="Auto">{t('settings-gc-auto')}</option>
            <option value="GenerationalZgc">{t('settings-gc-zgc')}</option>
            <option value="Shenandoah">{t('settings-gc-shenandoah')}</option>
            <option value="AikarG1">{t('settings-gc-aikar')}</option>
            <option value="Custom">{t('settings-gc-custom')}</option>
          </select>

          {#if gcPreset === 'Custom'}
            <div class="mt-3 space-y-2">
              {#each GC_FLAGS as f (f.flag)}
                <label class="flex items-center justify-between gap-2 text-[12px]">
                  <span class="flex items-center gap-2">
                    <input
                      type="checkbox"
                      class="h-3.5 w-3.5 accent-(--accent)"
                      checked={customGcFlags.includes(f.flag)}
                      onchange={(e) => {
                        if (e.currentTarget.checked) {
                          if (!customGcFlags.includes(f.flag)) customGcFlags = [...customGcFlags, f.flag];
                        } else {
                          customGcFlags = customGcFlags.filter((x) => x !== f.flag);
                        }
                      }}
                    />
                    <span class="font-mono text-[11px]">{f.flag}</span>
                  </span>
                  <span class="text-[10px] text-(--text-muted)">{t(f.badge)}</span>
                </label>
              {/each}
            </div>
          {/if}

          <div class="mt-3">
            <label
              for="gc-extra-jvm"
              class="text-[10px] font-semibold uppercase tracking-wide text-(--text-muted)">{t('settings-gc-extra')}</label
            >
            <input
              id="gc-extra-jvm"
              class="mt-1 h-8 w-full rounded border border-(--border) bg-(--bg-canvas) px-2.5 font-mono text-[11px] outline-none focus:border-(--accent)"
              bind:value={extraJvmArgs}
              placeholder="-Xlog:gc*"
            />
          </div>

          <div class="mt-3 rounded border border-(--border) bg-(--bg-canvas) p-2">
            <div class="text-[10px] font-semibold uppercase tracking-wide text-(--text-muted)">{t('settings-gc-preview')}</div>
            <pre class="mt-1 whitespace-pre-wrap break-all font-mono text-[11px] text-(--text-main)">{previewFlags}</pre>
          </div>
        </div>

        <div class="mt-6 rounded border border-(--border) bg-(--bg-subtle) p-4">
          <div class="text-[13px] font-semibold">{t('settings-profiler-title')}</div>
          <p class="mt-1 text-[11px] text-(--text-muted)">{t('settings-profiler-desc')}</p>
          <div class="mt-3 grid gap-3 sm:grid-cols-2">
            <label class="block">
              <span class="block text-[11px] font-medium text-(--text-muted)">
                {t('settings-profiler-select')}
              </span>
              <select
                class="mt-1 h-8 w-full rounded border border-(--border) bg-(--bg-surface) px-2 text-[12px] outline-none focus:border-(--accent)"
                bind:value={profilerPrefs.profiler}
              >
                <option value="none">{t('profiler-none')}</option>
                <option value="generic">{t('profiler-generic')}</option>
                <option value="jprofiler">{t('profiler-jprofiler')}</option>
                <option value="visualvm">{t('profiler-visualvm')}</option>
              </select>
            </label>
            <label class="block">
              <span class="block text-[11px] font-medium text-(--text-muted)">
                {t('settings-profiler-default-launch-mode')}
              </span>
              <select
                class="mt-1 h-8 w-full rounded border border-(--border) bg-(--bg-surface) px-2 text-[12px] outline-none focus:border-(--accent)"
                bind:value={profilerPrefs.launch_mode}
              >
                <option value="normal">{t('action-launch')}</option>
                <option value="offline">{t('launch-offline')}</option>
                <option value="demo">{t('launch-demo')}</option>
              </select>
            </label>
          </div>

          {#if profilerPrefs.profiler === 'generic'}
            <label class="mt-3 block">
              <span class="block text-[11px] font-medium text-(--text-muted)">
                {t('settings-profiler-generic-args')}
              </span>
              <input
                type="text"
                class="mt-1 h-8 w-full rounded border border-(--border) bg-(--bg-surface) px-2 font-mono text-[11px] outline-none focus:border-(--accent)"
                placeholder="-Xss4m"
                bind:value={profilerPrefs.generic_args}
              />
              <span class="mt-1 block text-[10px] text-(--text-muted)">
                {t('settings-profiler-generic-args-hint')}
              </span>
            </label>
          {/if}

          {#if profilerPrefs.profiler === 'jprofiler'}
            <div class="mt-3 grid gap-3 sm:grid-cols-2">
              <label class="block sm:col-span-2">
                <span class="block text-[11px] font-medium text-(--text-muted)">
                  {t('settings-profiler-jprofiler-lib')}
                </span>
                <input
                  type="text"
                  class="mt-1 h-8 w-full rounded border border-(--border) bg-(--bg-surface) px-2 font-mono text-[11px] outline-none focus:border-(--accent)"
                  placeholder="libjprofilerti"
                  bind:value={profilerPrefs.jprofiler_lib_path}
                />
                <span class="mt-1 block text-[10px] text-(--text-muted)">
                  {t('settings-profiler-jprofiler-lib-hint')}
                </span>
              </label>
              <label class="block">
                <span class="block text-[11px] font-medium text-(--text-muted)">
                  {t('settings-profiler-jprofiler-port')}
                </span>
                <input
                  type="number"
                  min="1"
                  max="65535"
                  class="mt-1 h-8 w-full rounded border border-(--border) bg-(--bg-surface) px-2 text-[12px] outline-none focus:border-(--accent)"
                  bind:value={profilerPrefs.jprofiler_port}
                />
              </label>
              <label class="block">
                <span class="block text-[11px] font-medium text-(--text-muted)">
                  {t('settings-profiler-jprofiler-config')}
                </span>
                <input
                  type="text"
                  class="mt-1 h-8 w-full rounded border border-(--border) bg-(--bg-surface) px-2 text-[12px] outline-none focus:border-(--accent)"
                  bind:value={profilerPrefs.jprofiler_config}
                />
              </label>
            </div>
          {/if}

          {#if profilerPrefs.profiler === 'visualvm'}
            <div class="mt-3 grid gap-3 sm:grid-cols-2">
              <label class="block">
                <span class="block text-[11px] font-medium text-(--text-muted)">
                  {t('settings-profiler-visualvm-port')}
                </span>
                <input
                  type="number"
                  min="1"
                  max="65535"
                  class="mt-1 h-8 w-full rounded border border-(--border) bg-(--bg-surface) px-2 text-[12px] outline-none focus:border-(--accent)"
                  bind:value={profilerPrefs.visualvm_jmx_port}
                />
              </label>
              <label class="block">
                <span class="block text-[11px] font-medium text-(--text-muted)">
                  {t('settings-profiler-visualvm-path')}
                </span>
                <input
                  type="text"
                  class="mt-1 h-8 w-full rounded border border-(--border) bg-(--bg-surface) px-2 font-mono text-[11px] outline-none focus:border-(--accent)"
                  bind:value={profilerPrefs.visualvm_path}
                />
                <span class="mt-1 block text-[10px] text-(--text-muted)">
                  {t('settings-profiler-visualvm-path-hint')}
                </span>
              </label>
            </div>
          {/if}

          <div class="mt-3 flex flex-wrap items-center gap-3">
            <button
              type="button"
              class="rounded bg-(--accent) px-3 py-1.5 text-[12px] font-medium text-(--on-accent) hover:bg-(--accent-hover) disabled:opacity-40"
              disabled={profilerBusy}
              onclick={saveProfilerPrefs}
            >
              {t('settings-profiler-save')}
            </button>
            {#if profilerMsg}
              <span class="text-[11px] text-(--text-muted)">{profilerMsg}</span>
            {/if}
          </div>
        </div>

        <button
          class="mt-6 rounded bg-(--accent) px-4 py-2 text-[12px] font-medium text-(--on-accent) hover:bg-(--accent-hover)"
          onclick={onsaveprefs}
        >
          {t('settings-save-java')}
        </button>
      {:else if section === 'horizon'}
        <h2 class="text-[16px] font-semibold">{t('settings-horizon-title')}</h2>
        <p class="mt-1 text-[12px] text-(--text-muted)">
          {t('settings-horizon-desc')}
        </p>

        <label
          class="mt-5 block text-[10px] font-semibold uppercase tracking-wide text-(--text-muted)"
          for="horizon-path">{t('settings-horizon-binary')}</label
        >
        <div class="mt-1 flex gap-2">
          <input
            id="horizon-path"
            class="h-8 min-w-0 flex-1 rounded border border-(--border) bg-(--bg-subtle) px-2.5 font-mono text-[12px] outline-none placeholder:text-(--text-muted) focus:border-(--accent)"
            placeholder={t('settings-horizon-placeholder')}
            bind:value={horizonPath}
          />
          <button
            class="rounded border border-(--border) px-3 py-1.5 text-[12px] text-(--text-muted) hover:border-(--accent) hover:text-(--text-main) disabled:opacity-50"
            disabled={horizonBusy}
            onclick={browseHorizon}
          >
            {horizonBusy ? t('settings-java-checking') : t('settings-horizon-browse')}
          </button>
          <button
            class="rounded bg-(--accent) px-3 py-1.5 text-[12px] font-medium text-(--on-accent) hover:bg-(--accent-hover) disabled:opacity-50"
            disabled={horizonBusy}
            onclick={saveHorizon}
          >
            {t('settings-horizon-save')}
          </button>
        </div>

        <p class="mt-2 flex items-center gap-1.5 text-[11px] text-(--text-muted)">
          <span
            class="inline-block h-1.5 w-1.5 rounded-full {horizonConfigured ? 'bg-emerald-400' : 'bg-rose-400'}"
          ></span>
          {horizonConfigured ? t('settings-horizon-configured') : t('settings-horizon-not-configured')}
          {#if horizonPath && !horizonConfigured}
            <span class="text-rose-400">{t('settings-horizon-missing')}</span>
          {/if}
        </p>
        {#if horizonMsg}
          <p class="mt-1 text-[12px] text-(--accent)">{horizonMsg}</p>
        {/if}
        {#if horizonError}
          <p role="alert" class="mt-1 text-[12px] text-rose-400">{horizonError}</p>
        {/if}

        <div class="mt-4 flex flex-wrap gap-2">
          <button
            class="rounded border border-(--border) px-3 py-1.5 text-[12px] text-(--text-muted) hover:border-(--accent) hover:text-(--text-main) disabled:opacity-50"
            disabled={horizonBusy}
            onclick={detectHorizonBuilds}
          >
            {t('settings-horizon-detect')}
          </button>
          <button
            class="rounded border border-(--border) px-3 py-1.5 text-[12px] text-(--text-muted) hover:border-(--accent) hover:text-(--text-main) disabled:opacity-50"
            disabled={horizonBusy}
            onclick={loadHorizonReleases}
          >
            {t('settings-horizon-releases')}
          </button>
        </div>
        {#if horizonDetected.length}
          <p class="mt-3 text-[10px] font-semibold uppercase tracking-wide text-(--text-muted)">
            {t('settings-horizon-detected')}
          </p>
          <div class="mt-1 space-y-1">
            {#each horizonDetected as build}
              <div class="flex items-center gap-2 rounded border border-(--border) bg-(--bg-subtle) px-2.5 py-1.5 text-[11px]">
                <span class="min-w-0 flex-1 truncate font-mono" title={build.path}>{build.path}</span>
                {#if build.horizon}
                  <span class="text-(--text-muted)">{build.horizon}{build.minecraft ? ` · MC ${build.minecraft}` : ''}</span>
                {/if}
                <button
                  class="rounded border border-(--border) px-2 py-0.5 text-(--text-muted) hover:border-(--accent) hover:text-(--text-main)"
                  onclick={() => { horizonPath = build.path; saveHorizon(); }}
                >
                  {t('settings-horizon-use')}
                </button>
              </div>
            {/each}
          </div>
        {/if}
        {#if horizonReleases.length}
          <p class="mt-3 text-[10px] font-semibold uppercase tracking-wide text-(--text-muted)">
            {t('settings-horizon-releases')}
          </p>
          <div class="mt-1 flex gap-2">
            <select
              class="h-8 min-w-0 flex-1 rounded border border-(--border) bg-(--bg-subtle) px-2 text-[12px] outline-none focus:border-(--accent)"
              bind:value={horizonTag}
            >
              {#if horizonHasCompatible}
                <option value="latest">{t('settings-horizon-latest')}</option>
              {/if}
              {#each horizonReleases as release}
                <option value={release.tag}>
                  {release.tag}{release.prerelease ? ' · pre' : ''}{release.has_platform_asset ? '' : ` ${t('wizard-horizon-source-only')}`}
                </option>
              {/each}
            </select>
            <button
              class="rounded bg-(--accent) px-3 py-1.5 text-[12px] font-medium text-(--on-accent) hover:bg-(--accent-hover) disabled:opacity-50"
              disabled={horizonBusy}
              onclick={() => { horizonProgress = null; installHorizonRelease(); }}
            >
              {t('settings-horizon-install')}
            </button>
          </div>
          {#if horizonProgress}
            <div class="mt-2">
              <ProgressBar
                label={horizonProgress.label}
                percent={horizonProgress.percent}
                indeterminate={horizonProgress.indeterminate}
                stage={horizonProgress.stage}
                detail={horizonProgress.total_bytes
                  ? `${(horizonProgress.downloaded_bytes / 1048576).toFixed(1)} / ${(horizonProgress.total_bytes / 1048576).toFixed(1)} MB`
                  : `${horizonProgress.completed_files ?? 0}/${horizonProgress.total_files ?? 0}`}
              />
            </div>
          {/if}
        {/if}
        {#if horizonNoPrebuilt}
          <div class="mt-3 flex flex-wrap items-center justify-between gap-2 rounded border border-amber-500/40 bg-amber-500/10 p-3 text-[11px] text-amber-300">
            <span class="min-w-0 flex-1">
              {t('settings-horizon-no-prebuilt', { platform: horizonPlatform || 'this OS/arch' })}
            </span>
            <button
              type="button"
              class="shrink-0 rounded border border-amber-400/50 px-2.5 py-1 text-[11px] font-medium text-amber-200 hover:border-amber-300"
              onclick={openHorizonReleasesUrl}
            >
              {t('settings-horizon-open-releases')}
            </button>
          </div>
        {/if}
        <label
          class="mt-5 block text-[10px] font-semibold uppercase tracking-wide text-(--text-muted)"
          for="horizon-sdk-base">{t('settings-horizon-sdk-base')}</label
        >
        <div class="mt-1 flex gap-2">
          <input
            id="horizon-sdk-base"
            class="h-8 min-w-0 flex-1 rounded border border-(--border) bg-(--bg-subtle) px-2.5 font-mono text-[12px] outline-none placeholder:text-(--text-muted) focus:border-(--accent)"
            placeholder="https://horizon-mirror.nikitagrimm.de"
            bind:value={horizonSdkBase}
          />
          <button
            class="rounded border border-(--border) px-3 py-1.5 text-[12px] text-(--text-muted) hover:border-(--accent) hover:text-(--text-main) disabled:opacity-50"
            disabled={horizonBusy}
            onclick={saveHorizonSdkBase}
          >
            {t('settings-horizon-save')}
          </button>
        </div>
        <p class="mt-1 text-[11px] text-(--text-muted)">{t('settings-horizon-sdk-base-hint')}</p>
        <p class="mt-4 rounded border border-(--border) bg-(--bg-subtle) p-3 text-[11px] leading-relaxed text-(--text-muted)">
          {t('settings-horizon-contract')} <span class="font-mono">{t('settings-horizon-contract-line')}</span>.
          {t('settings-horizon-contract-note')}
        </p>
      {:else if section === 'storage'}
        <h2 class="text-[16px] font-semibold">{t('settings-folders-title')}</h2>
        <p class="mt-1 text-[12px] text-(--text-muted)">
          {t('settings-folders-desc')}
        </p>
        <div class="mt-3 flex items-center gap-2 text-[12px]">
          <label for="instances-source" class="text-(--text-muted)">{t('settings-instances-source')}</label>
          <select id="instances-source" class="rounded border border-(--border) bg-(--bg) px-2 py-1 text-[12px]"
            value="twilightmc"
            onchange={(e) => oninstancessource?.(e.currentTarget.value)}>
            <option value="twilightmc">{t('settings-instances-source-twilightmc')}</option>
            <option value="prism">{t('settings-instances-source-prism')}</option>
            <option value="freesm">{t('settings-instances-source-freesm')}</option>
            <option value="auto">{t('settings-instances-source-auto')}</option>
          </select>
        </div>

        {#if storage}
          <div class="mt-6 rounded border border-(--border) bg-(--bg-subtle) p-4">
            <div class="flex items-center justify-between gap-3">
              <div class="min-w-0">
                <div class="text-[12px] font-medium">{t('settings-app-data')}</div>
                <div class="mt-2 truncate font-mono text-[12px] text-(--text-muted)" title={storage.app_data}>
                  {storage.app_data}
                </div>
              </div>
              <button
                class="shrink-0 rounded border border-(--border) px-3 py-1.5 text-[12px] text-(--text-muted) hover:border-(--accent) hover:text-(--text-main)"
                title={t('settings-open-app-data')}
                onclick={() => onopenfolder?.(storage.app_data)}
              >
                {t('common-open')}
              </button>
            </div>
          </div>

          {#each FOLDERS as f (f.key)}
            <div class="mt-4 rounded border border-(--border) bg-(--bg-subtle) p-4">
              <div class="flex items-center justify-between gap-3">
                <div class="text-[12px] font-medium">
                  {t(`settings-folder-${f.key}`)}
                  <span class="font-normal text-(--text-muted)">{isDefault(f.key) ? t('settings-folder-default') : t('settings-folder-custom')}</span>
                </div>
                {#if !isDefault(f.key)}
                  <button
                    class="rounded px-4 py-1.5 text-[12px] text-(--text-muted) hover:bg-(--bg-surface) hover:text-(--text-main) disabled:opacity-40"
                    disabled={storageBusy}
                    title={t('settings-folder-reset-title')}
                    onclick={() => onsavefolder?.(f.key, '')}
                  >
                    {t('common-reset')}
                  </button>
                {/if}
              </div>
              <p class="mt-0.5 text-[11px] text-(--text-muted)">{t(`settings-folder-${f.key}-hint`)}</p>
              <div class="mt-3 flex gap-2">
                <input
                  class="h-9 min-w-0 flex-1 rounded border border-(--border) bg-(--bg-canvas) px-2.5 font-mono text-[12px] outline-none placeholder:text-(--text-muted) focus:border-(--accent)"
                  placeholder={resolvedPath(f.key)}
                  bind:value={folderInputs[f.key]}
                />
                <button
                  class="rounded border border-(--border) px-3 text-[12px] text-(--text-muted) hover:border-(--accent) hover:text-(--text-main)"
                  title={t('settings-folder-pick')}
                  onclick={async () => {
                    const picked = await browseDir(folderInputs[f.key]);
                    if (picked) folderInputs[f.key] = picked;
                  }}
                >
                  {t('settings-horizon-browse')}
                </button>
                <button
                  class="rounded border border-(--border) px-3 text-[12px] text-(--text-muted) hover:border-(--accent) hover:text-(--text-main)"
                  title={t('settings-folder-open')}
                  onclick={() => onopenfolder?.(resolvedPath(f.key))}
                >
                  {t('common-open')}
                </button>
                <button
                  class="rounded bg-(--accent) px-4 text-[12px] font-medium text-(--on-accent) hover:bg-(--accent-hover) disabled:opacity-40"
                  disabled={storageBusy}
                  onclick={() => onsavefolder?.(f.key, folderInputs[f.key])}
                >
                  {t('common-save')}
                </button>
              </div>
              {#if f.key === 'downloads'}
                <div class="mt-2 flex items-center justify-between gap-3">
                  <div class="min-w-0 truncate font-mono text-[11px] text-(--text-muted)" title={storage.staging_root}>
                    {t('settings-staging', { path: storage.staging_root })}
                  </div>
                  <button
                    class="shrink-0 rounded px-3 py-1.5 text-[12px] text-(--text-muted) hover:bg-(--bg-surface) hover:text-(--text-main) disabled:opacity-40"
                    disabled={storageBusy || gameRunning}
                    title={gameRunning ? t('settings-purge-running') : t('settings-purge-title')}
                    onclick={oncleanstaging}
                  >
                    {t('settings-purge')}
                  </button>
                </div>
              {/if}
            </div>
          {/each}

          <div class="mt-6 rounded border border-(--border) bg-(--bg-subtle) p-4">
            <div class="flex items-start justify-between gap-3">
              <div class="min-w-0">
                <div class="text-[12px] font-medium">{t('cas-title')}</div>
                <p class="mt-0.5 text-[11px] text-(--text-muted)">{t('cas-desc')}</p>
              </div>
              <label class="mt-0.5 flex shrink-0 items-center gap-2" for="cas-links-toggle">
                <input
                  id="cas-links-toggle"
                  type="checkbox"
                  class="h-4 w-4 accent-(--accent)"
                  checked={casStats?.use_cas_links ?? true}
                  disabled={casBusy}
                  onchange={async (e) => {
                    const enabled = e.currentTarget.checked;
                    try {
                      await tauriInvoke('set_cas_links', { enabled });
                      if (casStats) casStats = { ...casStats, use_cas_links: enabled };
                    } catch (err) {
                      casMsg = String(err);
                    }
                  }}
                />
                <span class="text-[12px] text-(--text-main)">{t('cas-enable')}</span>
              </label>
            </div>
            <div class="mt-3 flex items-start justify-between gap-3 border-t border-(--border) pt-3">
              <div class="min-w-0">
                <div class="text-[12px] font-medium">{t('cas-auto-deduplicate-label')}</div>
                <p class="mt-0.5 text-[11px] text-(--text-muted)">{t('cas-auto-deduplicate-desc')}</p>
              </div>
              <button
                id="auto-dedup-switch"
                type="button"
                role="switch"
                aria-checked={casStats?.auto_deduplicate_cas ? 'true' : 'false'}
                aria-label={t('cas-auto-deduplicate-label')}
                disabled={casBusy || !(casStats?.use_cas_links ?? true)}
                class="relative mt-0.5 inline-flex h-5 w-9 shrink-0 cursor-pointer items-center rounded-full border border-(--border) transition-colors disabled:cursor-not-allowed disabled:opacity-40 {casStats?.auto_deduplicate_cas && (casStats?.use_cas_links ?? true) ? 'bg-(--accent)' : 'bg-(--bg-canvas)'}"
                onclick={async () => {
                  const enabled = !(casStats?.auto_deduplicate_cas ?? false);
                  try {
                    await tauriInvoke('set_auto_deduplicate_cas', { enabled });
                    if (casStats) casStats = { ...casStats, auto_deduplicate_cas: enabled };
                  } catch (err) {
                    casMsg = String(err);
                  }
                }}
              >
                <span
                  class="inline-block h-3.5 w-3.5 rounded-full bg-white transition-transform {casStats?.auto_deduplicate_cas && (casStats?.use_cas_links ?? true) ? 'translate-x-4.5' : 'translate-x-0.5'}"
                ></span>
              </button>
            </div>
            {#if casStats}
              <div class="mt-3 flex flex-wrap gap-4 text-[11px] text-(--text-muted)">
                <span>{t('cas-stats-blobs', { count: casStats.blob_count })}</span>
                <span>{t('cas-stats-size', { size: formatBytes(casStats.total_size_bytes) })}</span>
                <span>{t('cas-stats-reflinks', { count: casStats.link_kinds?.reflinks ?? 0 })}</span>
                <span>{t('cas-stats-hardlinks', { count: casStats.link_kinds?.hardlink ?? 0 })}</span>
                <span>{t('cas-stats-junctions', { count: casStats.link_kinds?.junction ?? 0 })}</span>
                <span>{t('cas-stats-symlinks', { count: casStats.link_kinds?.symlink ?? 0 })}</span>
                <span>{t('cas-stats-copies', { count: casStats.link_kinds?.copy ?? 0 })}</span>
              </div>
              <p class="mt-2 text-[11px] text-(--text-muted)">{t('cas-cross-filesystem-note')}</p>
            {/if}
            <div class="mt-3 flex flex-wrap gap-2">
              <button
                class="rounded border border-(--border) px-3 py-1.5 text-[12px] text-(--text-muted) hover:border-(--accent) hover:text-(--text-main) disabled:opacity-40"
                disabled={casBusy}
                onclick={refreshCasStats}
              >
                {t('cas-refresh')}
              </button>
              <button
                class="rounded border border-(--border) px-3 py-1.5 text-[12px] text-(--text-muted) hover:border-(--accent) hover:text-(--text-main) disabled:opacity-40"
                disabled={casBusy}
                onclick={runCasDeduplicate}
              >
                {t('cas-optimize')}
              </button>
              <button
                class="rounded border border-(--border) px-3 py-1.5 text-[12px] text-(--text-muted) hover:border-(--accent) hover:text-(--text-main) disabled:opacity-40"
                disabled={casBusy}
                onclick={runCasGc}
              >
                {t('cas-gc')}
              </button>
            </div>
            {#if casMsg}
              <p role="status" class="mt-3 text-[11px] text-(--accent)">{casMsg}</p>
            {/if}
          </div>

          <div class="mt-4 rounded border border-(--border) bg-(--bg-subtle) p-4">
            <div class="flex flex-wrap items-center justify-between gap-3">
              <div class="min-w-0 flex-1">
                <div class="text-[12px] font-medium">{t('settings-horizon-folders-card')}</div>
                <p class="mt-1 flex items-center gap-1.5 font-mono text-[11px] text-(--text-muted)">
                  <span
                    class="inline-block h-1.5 w-1.5 shrink-0 rounded-full {horizonConfigured ? 'bg-emerald-400' : 'bg-rose-400'}"
                  ></span>
                  <span class="truncate" title={horizonPath}>
                    {horizonConfigured ? horizonPath : t('settings-horizon-not-configured')}
                  </span>
                </p>
              </div>
              <div class="flex shrink-0 flex-wrap gap-2">
                <button
                  class="rounded border border-(--border) px-3 py-1.5 text-[12px] text-(--text-main) hover:border-(--accent) disabled:opacity-40"
                  disabled={horizonBusy}
                  onclick={() => { section = 'horizon'; void loadHorizonReleases(); }}
                >
                  {t('settings-horizon-check-download')}
                </button>
                <button
                  class="rounded border border-(--border) px-3 py-1.5 text-[12px] text-(--text-muted) hover:border-(--accent) hover:text-(--text-main) disabled:opacity-40"
                  disabled={horizonBusy}
                  onclick={browseHorizon}
                >
                  {t('settings-horizon-browse')}
                </button>
              </div>
            </div>
          </div>
        {/if}
      {:else if section === 'apikeys'}
        <h2 class="text-[16px] font-semibold">{t('settings-api-title')}</h2>
        <p class="mt-1 text-[12px] text-(--text-muted)">
          {t('settings-api-desc')}
        </p>

        <!-- ============= Services ============= -->
        <section class="mt-6 rounded border border-(--border) bg-(--bg-subtle) p-4">
          <h3 class="text-[13px] font-semibold">{t('security-section')}</h3>
          <p class="mt-0.5 text-[11px] text-(--text-muted)">{t('security-offline-note')}</p>
          <label class="mt-2 flex items-center gap-2 text-[12px]">
            <input type="checkbox" class="h-3.5 w-3.5 accent-(--accent)" bind:checked={modgradeMalwareFeedEnabled}
              onchange={async () => { try { await tauriInvoke('set_modgrade_malware_feed_enabled', { enabled: modgradeMalwareFeedEnabled }); } catch {} }} />
            {t('modgrade-malware-feed-enabled')}
          </label>
          <label class="mt-2 flex items-center gap-2 text-[12px]">
            <input type="checkbox" class="h-3.5 w-3.5 accent-(--accent)" bind:checked={modgradeLiveLookupEnabled}
              onchange={async () => { try { await tauriInvoke('set_modgrade_live_lookup_enabled', { enabled: modgradeLiveLookupEnabled }); } catch {} }} />
            {t('modgrade-live-lookup-enabled')}
          </label>
          <label class="mt-2 flex items-center gap-2 text-[12px]">
            <input type="checkbox" class="h-3.5 w-3.5 accent-(--accent)" bind:checked={modrinthHashCheckEnabled}
              onchange={async () => { try { await tauriInvoke('set_modrinth_hash_check_enabled', { enabled: modrinthHashCheckEnabled }); } catch {} }} />
            {t('modrinth-hash-check-enabled')}
          </label>
          <p class="mt-2 text-[10px] text-(--text-muted)">{t('security-attribution')} <a class="text-(--accent) hover:underline" href="https://modgrade.com" target="_blank" rel="noreferrer" onclick={(e)=>{e.preventDefault(); tauriInvoke('open_external_url',{url:'https://modgrade.com'}).catch(()=>{});}}>https://modgrade.com</a></p>
        </section>

        <section class="mt-6 rounded border border-(--border) bg-(--bg-subtle) p-4">
          <h3 class="text-[13px] font-semibold">{t('settings-services-pastebin')}</h3>
          <p class="mt-0.5 text-[11px] text-(--text-muted)">{t('settings-services-pastebin-desc')}</p>
          <div class="mt-3 grid grid-cols-1 gap-2 sm:grid-cols-2">
            <label class="block">
              <span class="text-[10px] font-semibold uppercase tracking-wide text-(--text-muted)">{t('settings-pastebin-type')}</span>
              <select class="mt-1 h-9 w-full rounded border border-(--border) bg-(--bg-canvas) px-2.5 text-[12px] outline-none focus:border-(--accent)" bind:value={services.pastebinType}>
                <option value="mclo.gs">mclo.gs</option>
                <option value="0x0.st">0x0.st</option>
                <option value="paste.ee">paste.ee</option>
                <option value="hastebin">hastebin</option>
                <option value="custom">{t('settings-pastebin-type-custom')}</option>
              </select>
            </label>
            <label class="block">
              <span class="text-[10px] font-semibold uppercase tracking-wide text-(--text-muted)">{t('settings-pastebin-base-url')}</span>
              <input class="mt-1 h-9 w-full rounded border border-(--border) bg-(--bg-canvas) px-2.5 text-[12px] outline-none focus:border-(--accent)" placeholder={t('settings-use-default')} bind:value={services.pastebinBaseUrl} spellcheck="false" />
            </label>
            <label class="block sm:col-span-2">
              <span class="text-[10px] font-semibold uppercase tracking-wide text-(--text-muted)">{t('settings-pastebin-token')} <span class="font-normal text-(--text-muted)">{services.pastebinApiTokenConfigured ? t('settings-cf-configured') : t('settings-cf-not-set')}</span></span>
              <input type="password" class="mt-1 h-9 w-full rounded border border-(--border) bg-(--bg-canvas) px-2.5 font-mono text-[12px] outline-none focus:border-(--accent)" placeholder={t('settings-pastebin-token-placeholder')} bind:value={pastebinApiToken} spellcheck="false" autocomplete="off" />
            </label>
          </div>
        </section>

        <section class="mt-4 rounded border border-(--border) bg-(--bg-subtle) p-4">
          <h3 class="text-[13px] font-semibold">{t('settings-services-servers')}</h3>
          <div class="mt-3 grid grid-cols-1 gap-2">
            <label class="block">
              <span class="text-[10px] font-semibold uppercase tracking-wide text-(--text-muted)">{t('settings-metadata-server')}</span>
              <input class="mt-1 h-9 w-full rounded border border-(--border) bg-(--bg-canvas) px-2.5 text-[12px] outline-none focus:border-(--accent)" placeholder={t('settings-use-default')} bind:value={services.metaBaseUrl} spellcheck="false" />
              <span class="mt-0.5 block text-[10px] text-(--text-muted)">{t('settings-metadata-server-desc')}</span>
            </label>
            <label class="block">
              <span class="text-[10px] font-semibold uppercase tracking-wide text-(--text-muted)">{t('settings-assets-server')}</span>
              <input class="mt-1 h-9 w-full rounded border border-(--border) bg-(--bg-canvas) px-2.5 text-[12px] outline-none focus:border-(--accent)" placeholder="https://resources.download.minecraft.net" bind:value={services.assetsBaseUrl} spellcheck="false" />
            </label>
            <label class="block">
              <span class="text-[10px] font-semibold uppercase tracking-wide text-(--text-muted)">{t('settings-fml-libraries-server')}</span>
              <input class="mt-1 h-9 w-full rounded border border-(--border) bg-(--bg-canvas) px-2.5 text-[12px] outline-none focus:border-(--accent)" placeholder={t('settings-use-default')} bind:value={services.legacyFmlLibrariesBaseUrl} spellcheck="false" />
              <span class="mt-0.5 block text-[10px] text-(--text-muted)">{t('settings-fml-libraries-server-desc')}</span>
            </label>
            <label class="block">
              <span class="text-[10px] font-semibold uppercase tracking-wide text-(--text-muted)">{t('settings-liteloader-mirror')}</span>
              <input class="mt-1 h-9 w-full rounded border border-(--border) bg-(--bg-canvas) px-2.5 text-[12px] outline-none focus:border-(--accent)" placeholder={t('settings-use-default')} bind:value={services.liteloaderMirrorUrl} spellcheck="false" />
              <span class="mt-0.5 block text-[10px] text-(--text-muted)">{t('settings-liteloader-mirror-desc')}</span>
            </label>
            <label class="block">
              <span class="text-[10px] font-semibold uppercase tracking-wide text-(--text-muted)">{t('settings-user-agent')}</span>
              <input class="mt-1 h-9 w-full rounded border border-(--border) bg-(--bg-canvas) px-2.5 font-mono text-[12px] outline-none focus:border-(--accent)" placeholder={t('settings-use-default')} bind:value={services.userAgent} spellcheck="false" />
            </label>
          </div>
        </section>

        <section class="mt-4 rounded border border-(--border) bg-(--bg-subtle) p-4">
          <h3 class="text-[13px] font-semibold">{t('settings-services-api-keys')}</h3>

        <label class="mt-4 flex items-center gap-2 text-[12px]" for="cf-enabled-toggle">
          <input
            id="cf-enabled-toggle"
            type="checkbox"
            class="h-4 w-4 accent-(--accent)"
            checked={cfEnabled}
            onchange={toggleCfEnabled}
          />
          <span>{t('settings-cf-enabled')}</span>
        </label>
        <p class="mt-1 text-[11px] text-(--text-muted)">{t('settings-cf-enabled-hint')}</p>

        <div class="mt-6 rounded border border-(--border) bg-(--bg-subtle) p-4">
          <div class="text-[12px] font-medium">
            {t('settings-cf-key')}
            <span class="font-normal text-(--text-muted)">{apiKeyConfigured ? t('settings-cf-configured') : t('settings-cf-not-set')}</span>
          </div>
          <p class="mt-0.5 text-[11px] text-(--text-muted)">
            {t('settings-cf-desc')}
          </p>
          <div class="mt-3 flex gap-2">
            <input
              type="password"
              class="h-9 min-w-0 flex-1 rounded border border-(--border) bg-(--bg-canvas) px-2.5 font-mono text-[12px] outline-none placeholder:text-(--text-muted) focus:border-(--accent)"
              placeholder={apiKeyConfigured ? t('settings-cf-placeholder-saved') : t('settings-cf-placeholder')}
              bind:value={apiKey}
              aria-label={t('settings-cf-key')}
              spellcheck="false"
            />
            <button
              class="rounded bg-(--accent) px-4 text-[12px] font-medium text-(--on-accent) hover:bg-(--accent-hover)"
              title={t('settings-cf-save-title')}
              onclick={saveApiKey}
            >
              {t('common-save')}
            </button>
          </div>
          {#if apiKeyMsg}
            <p class="mt-2 text-[11px] text-green-500">{apiKeyMsg}</p>
          {/if}
          {#if apiKeyError}
            <p class="mt-2 text-[11px] text-rose-400">{apiKeyError}</p>
          {/if}
          <button class="mt-2 text-[11px] text-(--accent) hover:underline" onclick={() => onopenurl?.('https://console.curseforge.com/#/api-keys')}>
            ↗ {t('settings-cf-get-key')}
          </button>
        </div>
          <div class="mt-3 grid grid-cols-1 gap-2">
            <label class="block">
              <span class="text-[10px] font-semibold uppercase tracking-wide text-(--text-muted)">{t('settings-msa-client-id')}</span>
              <input class="mt-1 h-9 w-full rounded border border-(--border) bg-(--bg-canvas) px-2.5 font-mono text-[12px] outline-none focus:border-(--accent)" placeholder={t('settings-use-default')} bind:value={services.msaClientId} spellcheck="false" />
              <span class="mt-0.5 block text-[10px] text-(--text-muted)">{t('settings-msa-client-id-desc')}</span>
            </label>
            <label class="block">
              <span class="text-[10px] font-semibold uppercase tracking-wide text-(--text-muted)">{t('settings-modrinth-token')} <span class="font-normal text-(--text-muted)">{services.modrinthTokenConfigured ? t('settings-cf-configured') : t('settings-cf-not-set')}</span></span>
              <input type="password" class="mt-1 h-9 w-full rounded border border-(--border) bg-(--bg-canvas) px-2.5 font-mono text-[12px] outline-none focus:border-(--accent)" placeholder={t('settings-modrinth-token-placeholder')} bind:value={modrinthToken} spellcheck="false" autocomplete="off" />
              <span class="mt-0.5 block text-[10px] text-(--text-muted)">{t('settings-modrinth-token-desc')}</span>
            </label>
            <label class="block">
              <span class="text-[10px] font-semibold uppercase tracking-wide text-(--text-muted)">{t('settings-technic-key')} <span class="font-normal text-(--text-muted)">{services.technicApiKeyConfigured ? t('settings-cf-configured') : t('settings-cf-not-set')}</span></span>
              <input type="password" class="mt-1 h-9 w-full rounded border border-(--border) bg-(--bg-canvas) px-2.5 font-mono text-[12px] outline-none focus:border-(--accent)" placeholder={t('settings-use-default')} bind:value={technicApiKey} spellcheck="false" autocomplete="off" />
            </label>
            <label class="block">
              <span class="text-[10px] font-semibold uppercase tracking-wide text-(--text-muted)">{t('settings-technic-api-base')}</span>
              <input class="mt-1 h-9 w-full rounded border border-(--border) bg-(--bg-canvas) px-2.5 text-[12px] outline-none focus:border-(--accent)" placeholder="https://api.technicpack.net" bind:value={services.technicApiBaseUrl} spellcheck="false" />
            </label>
          </div>
        </section>

        <section class="mt-4 rounded border border-(--border) bg-(--bg-subtle) p-4">
          <h3 class="text-[13px] font-semibold">{t('settings-polyplus')}</h3>
          <label class="mt-2 block">
            <span class="text-[10px] font-semibold uppercase tracking-wide text-(--text-muted)">{t('settings-polyplus-url')}</span>
            <input class="mt-1 h-9 w-full rounded border border-(--border) bg-(--bg-canvas) px-2.5 text-[12px] outline-none focus:border-(--accent)" placeholder={t('settings-use-default')} bind:value={services.polyplusBaseUrl} spellcheck="false" />
          </label>
        </section>

        <div class="mt-4 flex items-center gap-2">
          <button class="rounded bg-(--accent) px-4 py-1.5 text-[12px] font-medium text-(--on-accent) hover:bg-(--accent-hover)" onclick={saveServices}>{t('common-save')}</button>
          {#if servicesMsg}<span class="text-[11px] text-green-500">{servicesMsg}</span>{/if}
          {#if servicesError}<span class="text-[11px] text-rose-400">{servicesError}</span>{/if}
        </div>

      {:else if section === 'accessibility'}
        <h2 class="text-[16px] font-semibold">{t('settings-a11y-title')}</h2>
        <p class="mt-1 text-[12px] text-(--text-muted)">
          {t('settings-a11y-desc')}
        </p>

        <div class="mt-6 flex items-center justify-between gap-4 rounded border border-(--border) bg-(--bg-subtle) p-4">
          <div class="min-w-0">
            <div class="text-[12px] font-medium">{t('settings-blind-title')}</div>
            <p class="mt-1 text-[11px] text-(--text-muted)">
              {t('settings-blind-desc')}
            </p>
          </div>
          <button
            type="button"
            role="switch"
            aria-checked={blindMode}
            class="relative h-6 w-11 shrink-0 rounded-full border transition-colors {blindMode
              ? 'border-transparent bg-(--accent)'
              : 'border-(--border) bg-(--bg-surface)'}"
            aria-label={t('settings-blind-aria')}
            title={t('settings-blind-toggle')}
            onclick={() => (blindMode = !blindMode)}
          >
            <span
              class="absolute top-[2px] left-[2px] h-[18px] w-[18px] rounded-full bg-white shadow transition-transform {blindMode
                ? 'translate-x-[20px]'
                : ''}"
              aria-hidden="true"
            ></span>
          </button>
        </div>

        <div class="mt-4 flex items-center justify-between gap-4 rounded border border-(--border) bg-(--bg-subtle) p-4">
          <div class="min-w-0">
            <div class="text-[12px] font-medium">{t('settings-deaf-title')}</div>
            <p class="mt-1 text-[11px] text-(--text-muted)">
              {t('settings-deaf-desc')}
            </p>
          </div>
          <button
            type="button"
            role="switch"
            aria-checked={deafMode}
            class="relative h-6 w-11 shrink-0 rounded-full border transition-colors {deafMode
              ? 'border-transparent bg-(--accent)'
              : 'border-(--border) bg-(--bg-surface)'}"
            aria-label={t('settings-deaf-aria')}
            title={t('settings-deaf-toggle')}
            onclick={() => (deafMode = !deafMode)}
          >
            <span
              class="absolute top-[2px] left-[2px] h-[18px] w-[18px] rounded-full bg-white shadow transition-transform {deafMode
                ? 'translate-x-[20px]'
                : ''}"
              aria-hidden="true"
            ></span>
          </button>
        </div>

        <p class="mt-4 text-[11px] text-(--text-muted)" aria-live="polite">
          {t('settings-a11y-status', {
            blind: blindMode ? t('common-on') : t('common-off'),
            deaf: deafMode ? t('common-on') : t('common-off'),
          })}
        </p>
      {:else if section === 'about'}
        <h2 class="text-[16px] font-semibold">{t('settings-about-title')}</h2>
        <p class="mt-1 text-[12px] text-(--text-muted)">{t('settings-about-desc')}</p>

        <!-- Identity & build information -->
        <div class="mt-5 rounded border border-(--border) bg-(--bg-subtle) p-4">
          <div class="flex items-start gap-3">
            <img src="/logo.png" alt="" draggable="false" class="h-12 w-12 shrink-0 rounded" />
            <div class="min-w-0 flex-1">
              <div class="flex flex-wrap items-center gap-2">
                <span class="text-[14px] font-semibold">
                  {buildInfo?.display_label ?? t('about-brand-title', { channel: (buildInfo?.stage_badge ?? t('app-channel')), version })}
                </span>
                {#if buildInfo?.stage_badge}
                  <span class="rounded bg-(--accent-star)/15 px-1.5 py-0.5 text-[10px] font-medium text-(--accent-star)">
                    {buildInfo.stage_badge}
                  </span>
                {/if}
                {#if devSettings.devMode}
                  <span class="rounded bg-(--accent)/15 px-1.5 py-0.5 text-[10px] font-medium text-(--accent)">
                    {t('dev-mode-active')}
                  </span>
                {/if}
              </div>
              <button
                type="button"
                class="mt-1 flex flex-wrap items-center gap-x-3 gap-y-0.5 text-left text-[11px] text-(--text-muted) hover:text-(--text-main)"
                title={devSettings.devMode ? t('settings-dev-title') : t('settings-dev-hint')}
                onclick={onVersionClick}
              >
                <span>{t('about-workspace', { version })}</span>
                {#if commitLabel}
                  <span class="font-mono">{t('about-commit', { commit: commitLabel })}</span>
                {/if}
                <span>{t('about-host', { os: HOST.os, arch: HOST.arch })}</span>
              </button>
              {#if versionClicks >= 3 && !devSettings.devMode}
                <p class="mt-1 text-[11px] text-(--accent)" aria-live="polite">{tapHint}</p>
              {/if}
            </div>
          </div>
        </div>

        <!-- Official download sources: warn against repacks and unofficial mirrors -->
        <div class="mt-5 rounded border border-amber-500/40 bg-amber-500/10 p-4 text-[12px] leading-relaxed">
          <div class="font-semibold text-amber-500">{t('about-official-sources-title')}</div>
          <p class="mt-1 text-(--text-muted)">{t('about-official-sources-desc')}</p>
          <ul class="mt-2 list-disc space-y-1 pl-5 text-[11px]">
            <li>
              {t('about-official-sources-website')}
              <button
                type="button"
                class="font-mono text-(--accent) hover:underline"
                onclick={() => onopenurl?.(WEBSITE)}
              >
                twilightmc.blackcatofficial.dpdns.org
              </button>
            </li>
            <li>
              {t('about-official-sources-github')}
              <button
                type="button"
                class="font-mono text-(--accent) hover:underline"
                onclick={() => onopenurl?.(`${REPO}/releases`)}
              >
                github.com/BlackCatOfficialytb/TwilightMC-OSS/releases
              </button>
            </li>
            <li>
              {t('about-official-sources-aur')}
              <span class="font-mono">twilightmc-bin, twilightmc-star-bin, twilightmc-bolide-bin, twilightmc-snapshot-bin, twilightmc-git</span>
            </li>
            <li>
              {t('about-official-sources-repo')}
              <button
                type="button"
                class="font-mono text-(--accent) hover:underline"
                onclick={() => onopenurl?.('https://blackcatofficialytb.github.io/TwilightMC-OSS/packages/')}
              >
                blackcatofficialytb.github.io/TwilightMC-OSS/packages/
              </button>
            </li>
            <li>
              {t('about-official-sources-maintained')}
              <button
                type="button"
                class="font-mono text-(--accent) hover:underline"
                onclick={() => onopenurl?.('https://github.com/BlackCatOfficialytb/scoop-twilightmc')}
              >
                BlackCatOfficialytb/scoop-twilightmc
              </button>,
              <button
                type="button"
                class="font-mono text-(--accent) hover:underline"
                onclick={() => onopenurl?.('https://github.com/BlackCatOfficialytb/homebrew-twilightmc')}
              >
                BlackCatOfficialytb/homebrew-twilightmc
              </button>
            </li>
            <li>
              {t('about-official-sources-tangled')}
              <button
                type="button"
                class="font-mono text-(--accent) hover:underline"
                onclick={() => onopenurl?.(TANGLED)}
              >
                quanvm0501.tngl.sh/TwilightMC-OSS
              </button>
              (<span class="font-mono">did:plc:umos2sv23c6dhocw5kp7em6x</span>)
            </li>
          </ul>
          <p class="mt-2 text-[11px] font-medium text-amber-500">{t('about-official-sources-warning')}</p>
        </div>

        <!-- Updates: manual and opt-in only - no background polling anywhere -->
        <h3 class="mt-6 text-[12px] font-semibold uppercase tracking-wide text-(--text-muted)">
          {t('about-updates-title')}
        </h3>
        <div class="mt-2 rounded border border-(--border) bg-(--bg-subtle) p-4 text-[12px] leading-relaxed">
          <p class="text-(--text-muted)">{t('about-updates-desc')}</p>
          <div class="mt-3 flex flex-wrap items-center gap-2">
            <label for="update-channel-select" class="text-[12px]">{t('about-update-channel')}</label>
            <select
              id="update-channel-select"
              class="h-8 rounded border border-(--border) bg-(--bg-canvas) px-2 text-[12px] outline-none focus:border-(--accent)"
              value={updateChannel}
              onchange={onUpdateChannelChange}
            >
              <option value="bolide">{t('about-channel-bolide')}</option>
              <option value="star">{t('about-channel-star')}</option>
              <option value="stable">{t('about-channel-stable')}</option>
              <option value="snapshot">{t('about-channel-snapshot')}</option>
            </select>
            <button
              class="rounded bg-(--accent) px-3 py-1.5 text-[12px] font-medium text-(--on-accent) hover:bg-(--accent-hover) disabled:opacity-50"
              disabled={updateBusy}
              onclick={runUpdateCheck}
            >
              {updateBusy ? t('about-update-checking') : t('about-update-check')}
            </button>
          </div>
          <label class="mt-3 flex items-start gap-2" for="auto-check-updates-toggle">
            <input
              id="auto-check-updates-toggle"
              type="checkbox"
              class="mt-0.5 h-4 w-4 accent-(--accent)"
              checked={autoCheckUpdates}
              onchange={onAutoCheckToggle}
            />
            <span>
              <span class="block">{t('about-update-auto-check')}</span>
              <span class="block text-[11px] text-(--text-muted)">{t('about-update-auto-check-desc')}</span>
            </span>
          </label>
          <p class="mt-2 text-[11px] text-(--text-muted)">
            {t('about-update-current', { version: buildInfo?.display_label ?? version })}
          </p>
          {#if updateInfo}
            <div class="mt-2 space-y-1">
              <p>{t('about-update-latest', { channel: updateInfo.channel, tag: updateInfo.latestTag })}</p>
              <p class={updateInfo.isNewer ? 'text-amber-400' : 'text-green-500'}>
                {t(updateInfo.isNewer ? 'about-update-newer' : 'about-update-current-ok')}
              </p>
              {#if updateInfo.releaseNotes}
                <details class="rounded border border-(--border) bg-(--bg-canvas) p-2">
                  <summary class="cursor-pointer text-[11px]">{t('about-update-notes')}</summary>
                  <pre class="mt-1 max-h-40 overflow-auto whitespace-pre-wrap text-[11px] text-(--text-muted)">{updateInfo.releaseNotes}</pre>
                </details>
              {/if}
              <button
                class="text-[12px] text-(--accent) hover:underline"
                onclick={() => onopenurl?.(updateInfo.releaseUrl)}
              >
                ↗ {t('about-update-open')}
              </button>
              <p class="text-[11px] text-(--text-muted)">{t('about-update-checksums')}</p>
            </div>
          {/if}
          {#if updateError}
            <p class="mt-2 text-[11px] text-rose-400">
              {t('about-update-error', { error: updateError })}
            </p>
          {/if}
          <button
            class="mt-3 rounded border border-(--border) px-3 py-1.5 text-(--text-muted) hover:border-(--accent) hover:text-(--text-main)"
            onclick={() => onopenurl?.(`${REPO}/releases`)}
          >
            ↗ {t('settings-releases')}
          </button>
        </div>

        <!-- Crash reporting: strictly opt-in, preview shown before any send -->
        <h3 class="mt-6 text-[12px] font-semibold uppercase tracking-wide text-(--text-muted)">
          {t('settings-crash-title')}
        </h3>
        {#if crashConfigLoaded}
          <div class="mt-2 rounded border border-(--border) bg-(--bg-subtle) p-4 text-[12px] leading-relaxed">
            <p class="text-(--text-muted)">{t('settings-crash-desc')}</p>
            <label class="mt-3 flex items-center gap-2" for="crash-enabled-toggle">
              <input
                id="crash-enabled-toggle"
                type="checkbox"
                class="h-4 w-4 accent-(--accent)"
                bind:checked={crashConfig.enabled}
              />
              <span>{t('settings-crash-enabled')}</span>
            </label>
            <label class="mt-3 flex items-center gap-2" for="crash-prompt-toggle">
              <input
                id="crash-prompt-toggle"
                type="checkbox"
                class="h-4 w-4 accent-(--accent)"
                bind:checked={crashConfig.promptEnabled}
              />
              <span>{t('settings-crash-prompt')}</span>
            </label>
            <label class="mt-3 block" for="crash-endpoint-input">
              <span class="text-[11px] text-(--text-muted)">{t('settings-crash-endpoint')}</span>
              <input
                id="crash-endpoint-input"
                type="url"
                class="mt-1 h-9 w-full rounded border border-(--border) bg-(--bg-canvas) px-2 font-mono text-[11px] outline-none placeholder:text-(--text-muted) focus:border-(--accent)"
                placeholder="https://…"
                bind:value={crashConfig.endpoint}
                spellcheck="false"
              />
            </label>
            <p class="mt-1 text-[11px] text-(--text-muted)">{t('settings-crash-endpoint-hint')}</p>
            <button
              class="mt-3 rounded bg-(--accent) px-3 py-1.5 text-[12px] font-medium text-(--on-accent) hover:bg-(--accent-hover)"
              onclick={saveCrashConfig}
            >
              {t('common-save')}
            </button>
            {#if crashConfigMsg}
              <p class="mt-2 text-[11px] text-green-500">{crashConfigMsg}</p>
            {/if}
            {#if crashConfigError}
              <p role="alert" class="mt-2 text-[11px] text-rose-400">{crashConfigError}</p>
            {/if}
          </div>
        {/if}

        <!-- Channel taxonomy -->
        <h3 class="mt-6 text-[12px] font-semibold uppercase tracking-wide text-(--text-muted)">
          {t('about-channels-title')}
        </h3>
        <div class="mt-2 grid grid-cols-1 gap-2 text-[11px] sm:grid-cols-2">
          <div class="rounded border border-(--border) bg-(--bg-subtle) p-3">
            <div class="font-semibold">{t('about-channel-stable')}</div>
            <p class="mt-0.5 text-(--text-muted)">{t('about-channel-stable-desc')}</p>
          </div>
          <div class="rounded border border-(--border) bg-(--bg-subtle) p-3">
            <div class="font-semibold">{t('about-channel-star')}</div>
            <p class="mt-0.5 text-(--text-muted)">{t('about-channel-star-desc')}</p>
          </div>
          <div class="rounded border border-(--border) bg-(--bg-subtle) p-3">
            <div class="font-semibold">{t('about-channel-bolide')}</div>
            <p class="mt-0.5 text-(--text-muted)">{t('about-channel-bolide-desc')}</p>
          </div>
          <div class="rounded border border-(--border) bg-(--bg-subtle) p-3">
            <div class="font-semibold">{t('about-channel-snapshot')}</div>
            <p class="mt-0.5 text-(--text-muted)">{t('about-channel-snapshot-desc')}</p>
          </div>
        </div>

        <!-- Ecosystem -->
        <h3 class="mt-6 text-[12px] font-semibold uppercase tracking-wide text-(--text-muted)">
          {t('about-ecosystem-title')}
        </h3>
        <div class="mt-2 flex flex-wrap gap-2 text-[12px]">
          <button class="rounded border border-(--border) px-3 py-1.5 text-(--text-muted) hover:border-(--accent) hover:text-(--text-main)" onclick={() => onopenurl?.(REPO)}>
            ↗ {t('settings-github')}
          </button>
          <button class="rounded border border-(--border) px-3 py-1.5 text-(--text-muted) hover:border-(--accent) hover:text-(--text-main)" onclick={() => onopenurl?.(TANGLED)}>
            ↗ {t('about-link-tangled')}
          </button>
          <button class="rounded border border-(--border) px-3 py-1.5 text-(--text-muted) hover:border-(--accent) hover:text-(--text-main)" onclick={() => onopenurl?.(`${REPO}/issues`)}>
            ↗ {t('about-link-issues')}
          </button>
          <button class="rounded border border-(--border) px-3 py-1.5 text-(--text-muted) hover:border-(--accent) hover:text-(--text-main)" onclick={() => onopenurl?.(CROWDIN)}>
            ↗ {t('about-link-crowdin')}
          </button>
          <button class="rounded border border-(--border) px-3 py-1.5 text-(--text-muted) hover:border-(--accent) hover:text-(--text-main)" onclick={() => onopenurl?.(CAS_CRATE)}>
            ↗ {t('about-link-cas')}
          </button>
          <button class="rounded border border-(--border) px-3 py-1.5 text-(--text-muted) hover:border-(--accent) hover:text-(--text-main)" onclick={() => onopenurl?.(DISCORD)}>
            ↗ {t('about-link-discord')}
          </button>
        </div>

        <!-- Voluntary support -->
        <h3 class="mt-6 text-[12px] font-semibold uppercase tracking-wide text-(--text-muted)">
          {t('about-support-title')}
        </h3>
        <div class="mt-2 rounded border border-(--border) bg-(--bg-subtle) p-4 text-[12px] leading-relaxed">
          <p class="text-(--text-muted)">{t('about-support-desc')}</p>
          <button class="mt-3 rounded border border-(--accent)/50 px-3 py-1.5 text-(--accent) hover:bg-(--accent)/10" onclick={() => onopenurl?.('https://ko-fi.com/quanvm0501alt1')}>
            ↗ {t('settings-kofi')}
          </button>
        </div>

        <!-- Security, licensing and credits -->
        <h3 class="mt-6 text-[12px] font-semibold uppercase tracking-wide text-(--text-muted)">
          {t('about-security-title')}
        </h3>
        <div class="mt-2 space-y-2 rounded border border-(--border) bg-(--bg-subtle) p-4 text-[12px] leading-relaxed">
          <p>{t('about-security-desc')}</p>
          <p>{t('about-license-desc')}</p>
          <p>{t('about-credits-desc')}</p>
          <p>{t('about-credits-emoji')}</p>
          <button class="text-[12px] text-(--accent) hover:underline" onclick={() => onopenurl?.(SABATANK)}>
            ↗ {t('about-credits-discord')}
          </button>
          <p class="text-(--text-muted)">{t('settings-about-footer')}</p>
        </div>
      {:else if section === 'developer'}
        <h2 class="text-[16px] font-semibold">{t('settings-dev-title')}</h2>
        <p class="mt-1 text-[12px] text-(--text-muted)">{t('settings-dev-desc')}</p>

        <div class="mt-5 rounded border border-(--accent)/50 bg-(--accent)/5 p-4">
          <div class="flex items-center justify-between gap-3">
            <div>
              <div class="text-[12px] font-semibold text-(--accent)">{t('settings-dev-master')}</div>
              <div class="mt-0.5 text-[11px] text-(--text-muted)">{t('settings-dev-master-desc')}</div>
            </div>
            <button
              role="switch"
              aria-checked={devSettings.devMode}
              aria-label={t('settings-dev-master')}
              class="relative h-6 w-11 shrink-0 rounded-full border transition-colors {devSettings.devMode
                ? 'border-(--accent) bg-(--accent)'
                : 'border-(--border) bg-(--bg-subtle)'}"
              onclick={() => setDevMode(!devSettings.devMode)}
            >
              <span
                class="absolute top-[2px] left-[2px] h-[18px] w-[18px] rounded-full bg-white transition-transform {devSettings.devMode
                  ? 'translate-x-5'
                  : ''}"
              ></span>
            </button>
          </div>
          <button
            class="mt-3 rounded border border-(--border) px-3 py-1.5 text-[12px] text-(--text-muted) hover:border-(--accent) hover:text-(--text-main)"
            onclick={openDevtools}
          >
            {t('settings-dev-open-devtools')}
          </button>
        </div>

        <h3 class="mt-6 text-[12px] font-semibold uppercase tracking-wide text-(--text-muted)">
          {t('settings-dev-debugging')}
        </h3>
        <div class="mt-2 space-y-2 rounded border border-(--border) bg-(--bg-subtle) p-4">
          <label class="flex items-center gap-2 text-[12px]">
            <input type="checkbox" bind:checked={devSettings.jdwpEnabled} />
            {t('settings-dev-jdwp')}
          </label>
          <label class="flex items-center gap-2 text-[12px]">
            <span class="text-(--text-muted)">{t('settings-dev-jdwp-port')}</span>
            <input
              type="number"
              min="0"
              max="65535"
              class="h-7 w-24 rounded border border-(--border) bg-(--bg-subtle) px-2 font-mono text-[12px] outline-none focus:border-(--accent)"
              bind:value={devSettings.jdwpPort}
            />
          </label>
          <label class="flex items-center gap-2 text-[12px]">
            <input type="checkbox" bind:checked={devSettings.mixinDebug} />
            {t('settings-dev-mixin')}
          </label>
        </div>

        <h3 class="mt-6 text-[12px] font-semibold uppercase tracking-wide text-(--text-muted)">
          {t('settings-dev-horizon')}
        </h3>
        <div class="mt-2 space-y-2 rounded border border-(--border) bg-(--bg-subtle) p-4">
          <p class="text-[11px] leading-relaxed text-(--text-muted)">
            {t('settings-dev-horizon-desc')}
          </p>
          <label class="flex items-start gap-2 text-[12px]">
            <input type="checkbox" bind:checked={devSettings.horizonDevOffline} />
            <span class="font-mono text-[11px]">{t('settings-dev-horizon-offline')}</span>
          </label>
          <label class="flex items-start gap-2 text-[12px]">
            <input type="checkbox" bind:checked={devSettings.horizonDevSinglePlayer} />
            <span class="font-mono text-[11px]">{t('settings-dev-horizon-single-player')}</span>
          </label>
          <label class="flex items-start gap-2 text-[12px]">
            <input type="checkbox" bind:checked={devSettings.horizonAllowUnsignedLocal} />
            <span>{t('settings-dev-horizon-allow-unsigned')}</span>
          </label>
        </div>

        <h3 class="mt-6 text-[12px] font-semibold uppercase tracking-wide text-(--text-muted)">
          {t('settings-dev-debug-protocol')}
        </h3>
        <div class="mt-2 space-y-3 rounded border border-amber-500/40 bg-amber-500/5 p-4">
          <p class="text-[11px] leading-relaxed text-amber-300">{t('settings-dev-debug-protocol-warning')}</p>

          {#if devSettings.debugHttpEnabled && !devSettings.debugHttpTls}
            <p role="alert" class="rounded border border-amber-500/50 bg-amber-500/10 p-2 text-[11px] text-amber-200">
              {t('settings-dev-debug-http-plain-warning')}
            </p>
          {/if}
          {#if (devSettings.debugHttpEnabled || devSettings.debugMcpEnabled) && (!devSettings.debugRequireApiKey || !devSettings.debugApiKey)}
            <p role="alert" class="rounded border border-rose-500/50 bg-rose-500/10 p-2 text-[11px] text-rose-200">
              {t('settings-dev-debug-no-auth-warning')}
            </p>
          {/if}

          <div class="grid gap-3 md:grid-cols-2">
            <div class="space-y-2 rounded border border-(--border) bg-(--bg-surface) p-3">
              <label class="flex items-center gap-2 text-[12px]">
                <input type="checkbox" bind:checked={devSettings.debugHttpEnabled} />
                {t('settings-dev-debug-http-enabled')}
              </label>
              <label class="flex items-center gap-2 text-[12px]">
                <span class="text-(--text-muted)">{t('settings-dev-debug-protocol-port')}</span>
                <input type="number" min="1" max="65535" class="h-7 w-24 rounded border border-(--border) bg-(--bg-subtle) px-2 font-mono text-[12px]" bind:value={devSettings.debugHttpPort} />
              </label>
              <label class="flex items-center gap-2 text-[12px]">
                <input type="checkbox" bind:checked={devSettings.debugHttpTls} />
                {t('settings-dev-debug-http-tls')}
              </label>
              <p class="text-[11px] text-(--text-muted)">{t('settings-dev-debug-http-bind')}</p>
            </div>
            <div class="space-y-2 rounded border border-(--border) bg-(--bg-surface) p-3">
              <label class="flex items-center gap-2 text-[12px]">
                <input type="checkbox" bind:checked={devSettings.debugMcpEnabled} />
                {t('settings-dev-debug-mcp-enabled')}
              </label>
              <label class="flex items-center gap-2 text-[12px]">
                <span class="text-(--text-muted)">{t('settings-dev-debug-mcp-port')}</span>
                <input type="number" min="1" max="65535" class="h-7 w-24 rounded border border-(--border) bg-(--bg-subtle) px-2 font-mono text-[12px]" bind:value={devSettings.debugMcpPort} />
              </label>
              <p class="text-[11px] text-(--text-muted)">{t('settings-dev-debug-mcp-bind')}</p>
            </div>
          </div>

          <div class="space-y-2 rounded border border-(--border) bg-(--bg-surface) p-3">
            <label class="flex items-center gap-2 text-[12px]">
              <input type="checkbox" bind:checked={devSettings.debugRequireApiKey} />
              {t('settings-dev-debug-require-key')}
            </label>
            <div class="flex flex-wrap items-center gap-2">
              <input type="password" readonly value={devSettings.debugApiKey ?? ''} placeholder={t('settings-dev-debug-no-key')} class="h-8 min-w-[220px] flex-1 rounded border border-(--border) bg-(--bg-subtle) px-2 font-mono text-[11px]" />
              <button class="rounded border border-(--border) px-2 py-1 text-[11px]" onclick={generateDebugApiKey}>{t('settings-dev-debug-generate-key')}</button>
              <button class="rounded border border-(--border) px-2 py-1 text-[11px]" onclick={clearDebugApiKey}>{t('settings-dev-debug-clear-key')}</button>
              <button class="rounded border border-(--border) px-2 py-1 text-[11px]" onclick={copyDebugApiKey} disabled={!devSettings.debugApiKey}>{t('settings-dev-debug-copy-key')}</button>
            </div>
            <div class="flex flex-wrap items-center gap-2 text-[11px]">
              <span class="text-(--text-muted)">{t('settings-dev-debug-cert')}:</span>
              <code class="rounded bg-(--bg-subtle) px-1 py-0.5">{debugCertPath ?? t('settings-dev-debug-cert-pending')}</code>
              <button class="rounded border border-(--border) px-2 py-1" onclick={copyDebugCertPath} disabled={!debugCertPath}>{t('settings-dev-debug-copy-cert')}</button>
            </div>
          </div>

          <div class="space-y-3 rounded border border-(--border) bg-(--bg-surface) p-3">
            <div class="space-y-2">
              <div class="text-[12px] font-medium">{t('settings-dev-debug-scopes')}</div>
              <div class="grid gap-1 text-[12px] sm:grid-cols-2">
                <label class="flex items-center gap-2"><input type="checkbox" bind:checked={devSettings.debugPermissions.readState} />read_state</label>
                <label class="flex items-center gap-2"><input type="checkbox" bind:checked={devSettings.debugPermissions.readEvents} />read_events</label>
                <label class="flex items-center gap-2"><input type="checkbox" bind:checked={devSettings.debugPermissions.readLogs} />read_logs</label>
                <label class="flex items-center gap-2"><input type="checkbox" bind:checked={devSettings.debugPermissions.readInstances} />read_instances</label>
                <label class="flex items-center gap-2"><input type="checkbox" bind:checked={devSettings.debugPermissions.readConfig} />read_config</label>
              </div>
            </div>
            <div class="space-y-2 border-t border-(--border) pt-2">
              <div class="text-[12px] font-medium">{t('settings-dev-debug-write-scopes')}</div>
              <div class="grid gap-1 text-[12px] sm:grid-cols-2">
                <label class="flex items-center gap-2"><input type="checkbox" bind:checked={devSettings.debugPermissions.writeSettings} />{t('settings-dev-debug-write-settings')}</label>
                <label class="flex items-center gap-2"><input type="checkbox" bind:checked={devSettings.debugPermissions.writeInstances} />{t('settings-dev-debug-write-instances')}</label>
                <label class="flex items-center gap-2"><input type="checkbox" bind:checked={devSettings.debugPermissions.writeServers} />{t('settings-dev-debug-write-servers')}</label>
              </div>
              <div class="mt-2 space-y-1.5 rounded border border-amber-500/40 bg-amber-500/10 p-2.5">
                <div class="flex flex-wrap items-center justify-between gap-2">
                  <label class="flex items-center gap-2 text-[12px] font-medium text-amber-300">
                    <input type="checkbox" bind:checked={devSettings.debugPermissions.controlGui} />
                    <svg class="h-4 w-4 shrink-0 text-amber-400" aria-hidden="true" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                      <path d="M10.29 3.86 1.82 18a2 2 0 0 0 1.71 3h16.94a2 2 0 0 0 1.71-3L13.71 3.86a2 2 0 0 0-3.42 0Z" />
                      <line x1="12" y1="9" x2="12" y2="13" />
                      <line x1="12" y1="17" x2="12.01" y2="17" />
                    </svg>
                    <span>{t('settings-dev-debug-control-gui')}</span>
                  </label>
                  {#if devSettings.debugPermissions.controlGui && devSettings.debugApiKey?.trim()}
                    <span class="rounded bg-amber-500/20 px-2 py-0.5 text-[11px] font-medium text-amber-200">
                      {t('settings-dev-debug-control-gui-active')}
                    </span>
                  {/if}
                </div>
                <p class="text-[11px] leading-relaxed text-amber-200/90">
                  {t('settings-dev-debug-control-gui-warning')}
                </p>
              </div>
              {#if (devSettings.debugPermissions.writeSettings || devSettings.debugPermissions.writeInstances || devSettings.debugPermissions.writeServers || devSettings.debugPermissions.controlGui) && !devSettings.debugApiKey?.trim()}
                <div role="alert" class="rounded border border-rose-500/50 bg-rose-500/15 px-2.5 py-2 text-[11px] font-medium text-rose-200">
                  {t('settings-dev-debug-write-requires-key')}
                </div>
              {/if}
            </div>
          </div>

          <div class="flex flex-wrap gap-2">
            <button class="rounded border border-(--border) px-3 py-1.5 text-[12px]" onclick={copyMcpConfig}>{t('settings-dev-debug-copy-mcp')}</button>
            <button class="rounded border border-(--border) px-3 py-1.5 text-[12px]" onclick={refreshDebugTrace}>{t('settings-dev-debug-protocol-refresh')}</button>
            <button class="rounded border border-(--border) px-3 py-1.5 text-[12px]" onclick={exportDebugTrace}>{t('settings-dev-debug-protocol-export')}</button>
          </div>
          <p class="text-[11px] text-(--text-muted)">{t('settings-dev-debug-skill-path')}: <code>.agents/skills/twilight-debug/SKILL.md</code></p>

          <div class="max-h-56 overflow-auto rounded border border-(--border) bg-(--bg-surface) p-2 font-mono text-[10px] leading-relaxed">
            {#if debugTrace.length === 0}
              <div class="text-(--text-muted)">{t('settings-dev-debug-protocol-empty')}</div>
            {:else}
              {#each debugTrace.slice(-200) as ev}
                <div class="border-b border-(--border)/40 py-1">
                  <span class="text-(--text-muted)">#{ev.seq}</span>
                  <span class="ml-2 text-(--accent)">{ev.kind}</span>
                  <span class="ml-2">{ev.source}</span>
                  {#if ev.duration_ms != null}<span class="ml-2 text-(--text-muted)">{ev.duration_ms}ms</span>{/if}
                  <div class="truncate text-(--text-muted)" title={ev.summary}>{ev.summary}</div>
                </div>
              {/each}
            {/if}
          </div>
        </div>

        <h3 class="mt-6 text-[12px] font-semibold uppercase tracking-wide text-(--text-muted)">
          {t('settings-dev-filesystem')}
        </h3>
        <div class="mt-2 rounded border border-(--border) bg-(--bg-subtle) p-4 text-[12px] leading-relaxed">
          <div class="flex justify-between gap-3">
            <span class="text-(--text-muted)">{t('settings-dev-symlinks')}</span>
            <span class="font-mono">
              {devDiagnostics?.posixSymlinks
                ? t('settings-dev-symlinks-posix')
                : devDiagnostics?.unprivilegedSymlinks === null
                  ? t('settings-dev-symlinks-na')
                  : devDiagnostics?.unprivilegedSymlinks
                    ? t('common-on')
                    : t('common-off')}
            </span>
          </div>
          <div class="mt-1 flex justify-between gap-3">
            <span class="text-(--text-muted)">{t('settings-dev-cas-root')}</span>
            <span class="min-w-0 truncate font-mono" title={devDiagnostics?.casRoot}>
              {devDiagnostics?.casRoot ?? '—'}
            </span>
          </div>
          <div class="mt-1 flex justify-between gap-3">
            <span class="text-(--text-muted)">{t('settings-dev-link-strategy')}</span>
            <span class="font-mono">{devDiagnostics?.linkStrategy ?? '—'}</span>
          </div>
          <div class="mt-1 flex justify-between gap-3">
            <span class="text-(--text-muted)">{t('settings-dev-rss')}</span>
            <span class="font-mono">{formatBytes(devDiagnostics?.launcherRssBytes ?? 0)}</span>
          </div>
          <div class="mt-1 flex justify-between gap-3">
            <span class="text-(--text-muted)">{t('settings-dev-cas-blobs')}</span>
            <span class="font-mono">{devDiagnostics?.casBlobCount ?? 0}</span>
          </div>
          <div class="mt-1 flex justify-between gap-3">
            <span class="text-(--text-muted)">{t('settings-dev-cas-size')}</span>
            <span class="font-mono">{formatBytes(devDiagnostics?.casTotalSizeBytes ?? 0)}</span>
          </div>

          {#if devDiagnostics?.lastLaunch}
            <div class="mt-2 border-t border-(--border) pt-2">
              <div class="flex justify-between gap-3">
                <span class="text-(--text-muted)">{t('settings-dev-last-launch')}</span>
                <span class="truncate font-mono">{devDiagnostics.lastLaunch.instanceId}</span>
              </div>
              <div class="mt-1 grid grid-cols-2 gap-x-3">
                <span>{t('settings-dev-phase-preflight')}</span>
                <span class="font-mono">{t('settings-dev-ms', { value: devDiagnostics.lastLaunch.preflightMs })}</span>
                <span>{t('settings-dev-phase-assets')}</span>
                <span class="font-mono">{t('settings-dev-ms', { value: devDiagnostics.lastLaunch.assetsMs })}</span>
                <span>{t('settings-dev-phase-natives')}</span>
                <span class="font-mono">{t('settings-dev-ms', { value: devDiagnostics.lastLaunch.nativesMs })}</span>
                <span>{t('settings-dev-phase-spawn')}</span>
                <span class="font-mono">{t('settings-dev-ms', { value: devDiagnostics.lastLaunch.spawnMs })}</span>
                <span class="font-medium">{t('settings-dev-phase-total')}</span>
                <span class="font-mono">{t('settings-dev-ms', { value: devDiagnostics.lastLaunch.totalMs })}</span>
              </div>
            </div>
          {:else}
            <p class="mt-2 text-[11px] text-(--text-muted)">{t('settings-dev-no-launch')}</p>
          {/if}

          <button
            class="mt-3 rounded border border-(--border) px-3 py-1.5 text-[12px] text-(--text-muted) hover:border-(--accent) hover:text-(--text-main) disabled:opacity-50"
            disabled={devBusy}
            onclick={loadDevDiagnostics}
          >
            {t('settings-dev-refresh')}
          </button>
        </div>

        <h3 class="mt-6 text-[12px] font-semibold uppercase tracking-wide text-(--text-muted)">
          {t('settings-dev-storage')}
        </h3>
        <div class="mt-2 rounded border border-(--border) bg-(--bg-subtle) p-4">
          <button
            class="rounded border border-(--border) px-3 py-1.5 text-[12px] text-(--text-muted) hover:border-(--accent) hover:text-(--text-main)"
            onclick={inspectConfig}
          >
            {t('settings-dev-inspect-config')}
          </button>
        </div>

        {#if devConfigOpen}
          <div class="mt-4 rounded border border-(--border) bg-(--bg-subtle) p-3">
            <div class="flex items-center justify-between gap-2">
              <span class="text-[12px] font-medium">{t('settings-dev-config-title')}</span>
              <button class="text-[12px] text-(--accent) hover:underline" onclick={() => (devConfigOpen = false)}>
                {t('settings-dev-close')}
              </button>
            </div>
            <p class="mt-1 text-[11px] text-(--text-muted)">{t('settings-dev-config-redacted')}</p>
            <pre class="mt-2 max-h-72 overflow-auto whitespace-pre-wrap break-all font-mono text-[11px] text-(--text-muted)">{devConfig}</pre>
          </div>
        {/if}

        <h3 class="mt-6 text-[12px] font-semibold uppercase tracking-wide text-(--text-muted)">
          {t('settings-dev-history')}
        </h3>
        <div class="mt-2 rounded border border-(--border) bg-(--bg-subtle) p-4 text-[12px]">
          <div class="flex items-center justify-between gap-3">
            <span class="text-[11px] text-(--text-muted)">{t('settings-dev-history-desc')}</span>
            <button
              class="shrink-0 rounded border border-(--border) px-3 py-1.5 text-[12px] text-(--text-muted) hover:border-(--accent) hover:text-(--text-main) disabled:opacity-50"
              disabled={devRecords.length === 0}
              onclick={clearDevRecords}
            >
              {t('settings-dev-history-clear')}
            </button>
          </div>
          {#if devRecords.length === 0}
            <p class="mt-2 text-[11px] text-(--text-muted)">{t('settings-dev-history-empty')}</p>
          {:else}
            <div class="mt-2 max-h-64 space-y-1 overflow-auto">
              {#each devRecords as record}
                <div class="rounded border border-(--border) bg-(--bg-surface) p-2 text-[11px]">
                  <div class="flex items-center justify-between gap-2">
                    <span class="truncate font-mono">{record.instanceId}</span>
                    <span class="shrink-0 text-(--text-muted)">{formatDate(record.timestamp * 1000)}</span>
                  </div>
                  <div class="mt-0.5 text-(--text-muted)">
                    {record.engineOrLoader} · {record.binaryOrVersion}
                  </div>
                  <div class="mt-0.5">
                    <span class="rounded bg-(--accent)/15 px-1.5 py-0.5 font-mono text-[10px] text-(--accent)">
                      {t('dev-provenance')}: {record.provenance}
                    </span>
                  </div>
                  {#if record.flagsUsed.length > 0}
                    <div class="mt-0.5 break-all font-mono text-[10px] text-(--text-muted)">
                      {t('settings-dev-history-flags')}: {record.flagsUsed.join(' ')}
                    </div>
                  {/if}
                </div>
              {/each}
            </div>
          {/if}
        </div>
      {/if}

      {#if javaMsg || storageMsg}
        <p class="mt-5 text-[12px] {javaMsg ? 'text-(--accent)' : 'text-(--text-muted)'}">{javaMsg || storageMsg}</p>
      {/if}
    </div>
  </div>
</div>