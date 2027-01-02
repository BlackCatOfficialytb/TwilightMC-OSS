<script>
  import {
    tauriInvoke,
    tauriListen,
    installDebugErrorCapture,
    setDebugCaptureEnabled,
  } from './lib/tauri';
  import { onMount } from 'svelte';
  import { installDebugGuiBridge } from './lib/debugControl';
  import InstanceGrid from './lib/InstanceGrid.svelte';
  import EditInstancePage from './lib/EditInstancePage.svelte';
  import MrpackInstallModal from './lib/MrpackInstallModal.svelte';
  import NewInstanceModal from './lib/NewInstanceModal.svelte';
  import InstanceContextPanel from './lib/InstanceContextPanel.svelte';
  import TwpackInstallModal from './lib/TwpackInstallModal.svelte';
  import SettingsPage from './lib/SettingsPage.svelte';
  import AccountManagerModal from './lib/AccountManagerModal.svelte';
  import AccountsPage from './lib/AccountsPage.svelte';
  import ClientModePage from './lib/ClientModePage.svelte';
  import LauncherHomePage from './lib/LauncherHomePage.svelte';
  import ServersPage from './lib/ServersPage.svelte';
  import SkinFace from './lib/SkinFace.svelte';
  import LauncherIcon from './lib/LauncherIcon.svelte';
  import Twemoji from './lib/Twemoji.svelte';
  import AlertDialog from './lib/AlertDialog.svelte';
  import BareBonesGateModal from './lib/BareBonesGateModal.svelte';
  import CrashReportModal from './lib/CrashReportModal.svelte';
  import JavaDownloadModal from './lib/JavaDownloadModal.svelte';
  import ToastContainer from './lib/ToastContainer.svelte';
  import ProgressBar from './lib/ProgressBar.svelte';
  import BackgroundTasksWidget from './lib/BackgroundTasksWidget.svelte';
  import SequentialTaskModal from './lib/SequentialTaskModal.svelte';
  import NetworkErrorModal from './lib/NetworkErrorModal.svelte';
  import MultiTaskProgressModal from './lib/MultiTaskProgressModal.svelte';
  import {
    taskState,
    initTasks,
    collapseWidgetOnEscape,
  } from './lib/tasks.svelte.ts';
  import { toast, promptAlert } from './lib/alerts.svelte.js';
  import { formatExitCodeLine } from './lib/exit-code.js';
  import { topOverlay } from './lib/overlays.js';
  import { isDarkTheme, loadSavedAccent, normalizeThemeId, applyTheme, applySeasonalTheme, unlockHiddenTheme } from './lib/theme';
  import { syncIconTheme } from './lib/icons';
  import { loadWallpaper, saveWallpaper, wallpaperImage } from './lib/wallpaper';
  import { initLocale, t } from './lib/i18n.svelte.ts';
  // shared account state: one store drives the sidebar chip, the client
  // dashboard and the account manager modal
  import {
    accounts as accountStore,
    refreshAccounts,
    skinSource,
  } from './lib/accounts.svelte.js';

  let version = $state('…');
  let buildInfo = $state(null);
  // The backend formats the identity once: brand + optional commit, never a
  // duplicate `TwilightMC` or a SHA the snapshot/dev label already contains.
  let versionLine = $derived(buildInfo?.version_line ?? t('app-version', { version }));
  // Landing view. `home` is mode-aware (client dashboard vs launcher hub);
  // every other route — including Instances — is independent of `mode`.
  let active = $state('home');
  let settingsSection = $state('appearance');

  // Theme preset: persisted locally (fast first paint) with legacy
  // "dark"/"light" values mapped; settings.json keeps recording just the
  // light/dark ground so the backend contract stays unchanged. The opt-in
  // December seasonal switch runs once here, before the first paint.
  function initialTheme() {
    const base =
      normalizeThemeId(localStorage.getItem('twilight-theme')) ??
      (matchMedia('(prefers-color-scheme: light)').matches
        ? 'twilight-light'
        : 'twilight-dark');
    return applySeasonalTheme(base);
  }
  let theme = $state(initialTheme());

  $effect(() => {
    applyTheme(theme); // dark/light ground + preset-* token classes
    localStorage.setItem('twilight-theme', theme);
    // fluent-auto icons flip packs with the theme ground
    syncIconTheme(theme);
    window.__TAURI__?.core
      .invoke('set_theme_config', { theme: isDarkTheme(theme) ? 'dark' : 'light' })
      .catch(() => {});
  });

  // ---- Wallpaper: app background choice, persisted locally ---------------
  let wallpaper = $state(loadWallpaper());

  $effect(() => {
    saveWallpaper(wallpaper);
  });

  let wallpaperBg = $derived(wallpaperImage(wallpaper));
  let wallpaperActive = $derived(wallpaperBg !== '');

  // ---- Bad Apple!! secret: activated from the app search bar (not the
  //      Custom Theme name field). Type `badapple` in search to unlock. ----
  let badAppleOpen = $state(false);
  let BadAppleEgg = $state(null);

  async function openBadApple() {
    badAppleOpen = true;
    if (BadAppleEgg) return;
    try {
      const mod = await import('./lib/BadAppleEgg.svelte');
      BadAppleEgg = mod.default;
    } catch {
      badAppleOpen = false;
    }
  }

  function triggerBadApple() {
    unlockHiddenTheme('badapple');
    theme = 'badapple';
    void openBadApple();
  }

  let _badAppleSeen = '';
  $effect(() => {
    const q = instanceQuery.trim().toLowerCase();
    if (q === 'badapple') {
      // fire once per query entry
      if (_badAppleSeen !== q) {
        _badAppleSeen = q;
        instanceQuery = '';
        triggerBadApple();
      }
    } else {
      _badAppleSeen = '';
    }
  });

  // Restore the user's accent color pick before first interactive paint.
  loadSavedAccent();

  // No crutch states or animations: a busy desktop reads one crisp status word.
  // Statuses hold a message key + arguments (not a frozen string) so a live
  // language switch also re-renders the header and client dashboard.
  let status = $state({ key: 'status-ready', args: {} });
  const statusText = $derived(status.key ? t(status.key, status.args) : status.text);

  function setStatus(key, args = {}) {
    status = { key, args };
  }

  function setStatusError(error) {
    status = { key: null, args: {}, text: String(error) };
  }

  // ---- sidebar / navigation ----
  let sidebarExpanded = $state(false);

  // Launcher (full library) vs Client (minimal dashboard) mode; persisted in
  // localStorage for fast first paint and mirrored into settings.json.
  let mode = $state(
    localStorage.getItem('twilight-mode') === 'client' ? 'client' : 'launcher'
  );

  $effect(() => {
    localStorage.setItem('twilight-mode', mode);
    window.__TAURI__?.core.invoke('set_mode_config', { mode }).catch(() => {});
  });

  // Accessibility profiles: Blind Mode (screen reader & audio navigation) and
  // Deaf Mode (closed captions & visual sound cues); same local-first +
  // settings.json mirror pattern as the launcher/client mode above.
  let blindMode = $state(localStorage.getItem('twilight-blind-mode') === 'true');
  let deafMode = $state(localStorage.getItem('twilight-deaf-mode') === 'true');

  // App Developer Mode: unlocked in Settings → About, persisted in settings.json.
  let devSettings = $state({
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
  });
  // Maps a `get_dev_settings` backend response onto the dev state shape.
  // Shared by loadPrefs and the immediate mount-time hydration.
  function applyDevSettings(dev) {
    devSettings = {
      devMode: dev.devMode ?? false,
      horizonDevOffline: dev.horizonDevOffline ?? false,
      horizonDevSinglePlayer: dev.horizonDevSinglePlayer ?? false,
      horizonAllowUnsignedLocal: dev.horizonAllowUnsignedLocal ?? false,
      jdwpEnabled: dev.jdwpEnabled ?? false,
      jdwpPort: dev.jdwpPort ?? 5005,
      mixinDebug: dev.mixinDebug ?? false,
      debugHttpEnabled: dev.debugHttpEnabled ?? dev.debugProtocolEnabled ?? false,
      debugHttpPort: dev.debugHttpPort ?? dev.debugProtocolPort ?? 28445,
      debugHttpTls: dev.debugHttpTls ?? true,
      debugMcpEnabled: dev.debugMcpEnabled ?? false,
      debugMcpPort: dev.debugMcpPort ?? 28446,
      debugApiKey: dev.debugApiKey ?? null,
      debugRequireApiKey: dev.debugRequireApiKey ?? true,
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
        ...(dev.debugPermissions ?? {}),
      },
    };
  }
  // Hydrates the dev settings from the backend and marks hydration
  // complete. Called from loadPrefs (Settings visit) and immediately on
  // mount so the Developer Mode warning banner shows on first load
  // without opening Settings.
  async function hydrateDevSettings() {
    try {
      const dev = await api('get_dev_settings');
      applyDevSettings(dev);
    } catch {
      // plain web build: developer tools stay off
    } finally {
      // hydration complete: only now allow writing dev settings back
      devHydrated = true;
    }
  }
  let devMode = $derived(devSettings.devMode);
  let debugCaptureEnabled = $derived(
    devSettings.devMode && (devSettings.debugHttpEnabled || devSettings.debugMcpEnabled),
  );

  // True once persisted dev settings have been hydrated from settings.json.
  // Until then the `$effect` must NOT write defaults back over the saved
  // `dev_mode=true` (the reset-on-startup bug).
  let devHydrated = $state(false);

  $effect(() => {
    localStorage.setItem('twilight-dev-mode', String(devSettings.devMode));
    // never overwrite persisted settings with the pre-hydration defaults
    if (!devHydrated) return;
    window.__TAURI__?.core
      .invoke('set_dev_settings', { settings: devSettings })
      .catch(() => {});
  });

  $effect(() => {
    setDebugCaptureEnabled(debugCaptureEnabled);
  });

  $effect(() => {
    localStorage.setItem('twilight-blind-mode', String(blindMode));
    localStorage.setItem('twilight-deaf-mode', String(deafMode));
    window.__TAURI__?.core
      .invoke('set_accessibility_config', { blindMode, deafMode })
      .catch(() => {});
  });

  // Navigation is a surface selector only. Switching Launcher | Client mode
  // never changes the selected surface — it only changes what Home shows.
  const nav = [
    { id: 'home', label: 'nav-home', icon: 'home' },
    { id: 'instances', label: 'nav-instances', icon: 'instances' },
    { id: 'worlds', label: 'nav-servers', icon: 'worlds' },
    { id: 'accounts', label: 'nav-accounts', icon: 'accounts' },
    { id: 'settings', label: 'nav-settings', icon: 'settings' },
  ];

  const sections = {
    home: ['page-home-title', 'page-home-subtitle'],
    instances: ['page-instances-title', 'page-instances-subtitle'],
    worlds: ['page-servers-title', 'page-servers-subtitle'],
  };

  // ---- auth state ----

  // `accountStore` (lib/accounts.svelte.js) owns the list + active pointer;
  // everything reads it through this derived alias.
  const activeAccount = $derived(accountStore.active);
  let modalOpen = $state(false);

  // ---- java discovery state ----
  let runtimes = $state([]);
  let scanning = $state(false);
  let javaScanned = $state(false);
  let javaError = $state('');

  // ---- new instance wizard (layout lives in NewInstanceModal) ----
  let wizardOpen = $state(false);
  let wizardImportPath = $state('');

  // ---- install modpack modal (path/URL + drop target) ----
  let modpackOpen = $state(false);
  let modpackTarget = $state('');
  let modpackBusy = $state(false);
  let modpackError = $state('');

  // ---- edit instance (full-page view on the `edit` route) ----
  let editFor = $state(null);
  let editSection = $state('components');

  // View routing: the sidebar nav selects a surface; an open editor takes
  // over the whole main column ('instances' | 'settings' | 'edit').
  let currentView = $derived(editFor ? 'edit' : active);

  // ---- global .mrpack / .twpack drag-and-drop ----
  let mrpackFor = $state(null);
  let twpackFor = $state(null);

  // ---- BareBones gate (Cleanroom launches blocked by the pre-flight check) ----
  let barebonesFor = $state(null);

  // ---- Java recovery: missing compatible major -> Adoptium one-click install ----
  let javaRecovery = $state(null); // { instanceId, majors }

  // ---- Crash review: non-zero exit; sending only on an explicit click ----
  let crashReport = $state(null); // { report, canSend, config }
  let crashPromptDisabled = $state(false);
  let crashPromptedLaunch = null; // prevent double-trigger (reject + launch-exit)

  function recentConsoleTail(maxLines = 200) {
    return logLines.slice(-maxLines).map((entry) => `[${entry.stream}] ${entry.line}`);
  }

  async function offerCrashReport(instanceId, exitCode, killedByUser = false) {
    if (crashPromptDisabled || killedByUser || exitCode === 0 || !Number.isFinite(exitCode))
      return;
    const key = `${instanceId}:${exitCode}:${killedByUser ? 1 : 0}`;
    if (crashPromptedLaunch === key) return;
    crashPromptedLaunch = key;
    try {
      const config = await api('get_crash_report_config');
      if (!config.promptEnabled) return;
      const prepared = await api('prepare_crash_report', {
        instanceId,
        exitCode,
        killedByUser,
        tailLines: recentConsoleTail(),
      });
      if (!prepared) return;
      crashReport = {
        report: prepared.report,
        canSend: Boolean(config.enabled && config.endpoint),
        config,
      };
    } catch (e) {
      // A preview failure must never crash the launcher shell.
      console.warn('[crash] preview unavailable:', e);
    }
  }

  async function offerJavaDownload(errorText, instanceId) {
    const text = String(errorText);
    if (!text.includes('no compatible Java runtime found')) return false;
    const match = text.match(/\[([0-9,\s]+)\]/);
    const majors = match
      ? match[1]
          .split(',')
          .map((part) => Number(part.trim()))
          .filter((major) => [8, 17, 21, 25].includes(major))
      : [];
    javaRecovery = { instanceId, majors: majors.length ? majors : [21] };
    return true;
  }

  // ---- settings page state (full-page view on the `settings` nav route) ----
  let storage = $state(null);
  let storageBusy = $state(false);
  let storageMsg = $state('');
  let javaPrefs = $state(null);
  let javaPath = $state('');
  let javaCustomPaths = $state([]);
  let minMem = $state(0);
  let maxMem = $state(0);
  let showTerminalOnLaunch = $state(false);
  let gcPreset = $state('Default');
  let customGcFlags = $state([]);
  let extraJvmArgs = $state('');
  let javaMsg = $state('');

  async function api(cmd, args) {
    return tauriInvoke(cmd, args);
  }

  // ---- Opt-in update banner ------------------------------------------------
  // The backend enforces the 24 h cooldown and persistence; the banner only
  // offers an external link to the release page (never downloads/installs).
  let autoCheckUpdates = $state(false);
  let dismissedUpdateTag = $state('');
  let updateBanner = $state(null);

  function shouldShowUpdateBanner(info) {
    if (!autoCheckUpdates || !info?.isNewer) return false;
    if (dismissedUpdateTag && dismissedUpdateTag === info.latestTag) return false;
    return true;
  }

  async function hydrateUpdatePrefs() {
    try {
      const prefs = await api('get_update_prefs');
      autoCheckUpdates = Boolean(prefs?.autoCheckUpdates);
      dismissedUpdateTag = prefs?.dismissedUpdateTag ?? '';
    } catch {
      // plain web build: keep the banner off
    }
  }

  async function runAutoUpdateCheck() {
    try {
      const info = await api('auto_check_for_updates');
      if (info && shouldShowUpdateBanner(info)) updateBanner = info;
    } catch {
      // offline or rate-limited: no banner, retry respects the 24 h cooldown
    }
  }

  async function initUpdateBanner() {
    await hydrateUpdatePrefs();
    if (autoCheckUpdates) await runAutoUpdateCheck();
  }

  async function onAutoCheckChange(enabled) {
    autoCheckUpdates = Boolean(enabled);
    if (!autoCheckUpdates) {
      updateBanner = null;
      return;
    }
    await runAutoUpdateCheck();
  }

  function onUpdateInfo(info) {
    if (!info) return;
    if (shouldShowUpdateBanner(info)) updateBanner = info;
    else if (!info.isNewer) updateBanner = null;
  }

  async function dismissUpdateBanner() {
    const tag = updateBanner?.latestTag ?? '';
    updateBanner = null;
    if (!tag) return;
    dismissedUpdateTag = tag;
    try {
      await api('dismiss_update_banner', { tag });
    } catch {
      // local dismissal still hides the banner for this session
    }
  }

  // ---- theme / chrome ----

  async function scanJava() {
    if (scanning) return;
    scanning = true;
    javaError = '';
    try {
      runtimes = await api('discover_java_installations');
      javaScanned = true;
    } catch (e) {
      javaError = String(e);
    } finally {
      scanning = false;
    }
  }

  // Mode only decides what Home renders. It never navigates away from the
  // surface the user is on — Instances, Servers, Accounts, Settings and Edit
  // all stay put when the topbar toggle changes.
  function setMode(next) {
    mode = next;
  }

  // ---- wizard flow ----

  function openWizard() {
    wizardImportPath = '';
    wizardOpen = true;
  }

  async function installFromWizard() {
    if (!modpackTarget.trim()) return;
    modpackBusy = true;
    modpackError = '';
    try {
      const id = await api('install_modpack', { pathOrUrl: modpackTarget.trim() });
      modpackOpen = false;
      modpackTarget = '';
      await loadInstances();
      if (id) selectedId = id;
      setStatus('status-modpack-installed');
    } catch (e) {
      modpackError = String(e);
    } finally {
      modpackBusy = false;
    }
  }

  // ---- console drawer state ----
  let consoleLines = $state([]);
  let drawerOpen = $state(false);
  let gameRunning = $state(false);
  let consoleEl = $state(null);
  let downloadProgress = $state(null);

  // Keep the newest line in view while the game streams output.
  $effect(() => {
    consoleLines.length;
    if (consoleEl) consoleEl.scrollTop = consoleEl.scrollHeight;
  });

  function logLine(entry) {
    consoleLines.push(entry);
    if (consoleLines.length > 5000) consoleLines.splice(0, consoleLines.length - 5000);
  }

  // Both launch-exit and the command return path can report the same process;
  // collapse the duplicate instead of printing the termination line twice.
  // Interleaved console lines must not defeat the check, so remember the last
  // rendered exit line until the next launch starts.
  let lastExitLine = '';
  function logExitLine(code) {
    const line = formatExitCodeLine(t, code);
    if (line === lastExitLine) return;
    lastExitLine = line;
    logLine({ stream: 'stdout', line });
  }

  function clearLogs() {
    consoleLines = [];
  }

  // Minecraft log levels (`[time] [thread/LEVEL]:`) beat the raw stream.
  function lineClass(entry) {
    if (entry.stream === 'stderr' || entry.line.includes('/ERROR]')) return 'text-rose-400';
    if (entry.line.includes('/WARN]')) return 'text-(--accent-star)';
    if (entry.line.includes('/INFO]')) return 'text-(--accent)/80';
    return 'text-(--text-main)';
  }

  async function copyLogs() {
    const text = consoleLines.map((l) => l.line).join('\n');
    try {
      await navigator.clipboard.writeText(text);
      toast('Logs copied to clipboard.', 'success');
    } catch {
      const area = document.createElement('textarea');
      area.value = text;
      document.body.append(area);
      area.select();
      document.execCommand('copy');
      area.remove();
    }
  }

  async function killGame() {
    if (!gameRunning) return;
    try {
      await api('kill_instance');
      logLine({ stream: 'stdout', line: t('console-kill-requested') });
    } catch (e) {
      logLine({ stream: 'stderr', line: String(e) });
    } finally {
      // a killed process shows no progress
      downloadProgress = null;
    }
  }

  // ---- instance grid state ----
  let instances = $state([]);
  let instancesError = $state('');
  let menuFor = $state(null);
  let instanceQuery = $state('');
  let selectedId = $state(null);
  // delete confirmation modal (targets the id being removed)
  let deleteFor = $state(null);
  let deleteError = $state('');
  let deleteBusy = $state(false);

  function visibleInstances() {
    const q = instanceQuery.trim().toLowerCase();
    if (!q) return instances;
    return instances.filter(
      (i) =>
        i.name.toLowerCase().includes(q) ||
        i.minecraft_version.toLowerCase().includes(q) ||
        i.id.toLowerCase().includes(q),
    );
  }

  async function loadInstances() {
    try {
      instances = await api('scan_instances');
      instancesError = '';
    } catch (e) {
      instancesError = String(e);
    }
  }

  function selectInstance(id) {
    selectedId = id;
  }

  async function launchInstance(id, server = null, world = null, launchMode = 'normal') {
    if (gameRunning) return;
    const inst = instances.find((i) => i.id === id);
    const label = inst ? inst.name : id;
    let instSettings = null;
    try {
      instSettings = await api('get_instance_settings', { instanceId: id });
    } catch {
      instSettings = null;
    }
    const hideConsole = Boolean(instSettings?.override_misc && instSettings?.show_console === false);
    const autoCloseConsole = Boolean(
      instSettings?.override_misc && instSettings?.auto_close_console === true,
    );
    gameRunning = true;
    crashPromptedLaunch = null;
    lastExitLine = '';
    if (world) setStatus('status-launching-world', { name: label, world });
    else if (server) setStatus('status-launching-server', { name: label, server });
    else setStatus('status-launching', { name: label });
    if (!hideConsole) drawerOpen = true;
    let launchFailed = false;
    try {
      const code = await api('launch_instance', { instanceId: id, server, world, launchMode });
      logExitLine(code);
      await loadInstances();
      if (autoCloseConsole && Number(code) === 0) {
        drawerOpen = false;
      }
      // launch-exit event carries killedByUser; keep this as fallback.
      await offerCrashReport(id, Number(code), false);
    } catch (e) {
      // every backend failure surfaces here: bright red in the auto-opened
      // drawer, never a silent no-op
      launchFailed = true;
      drawerOpen = true;
      console.error('Launch failed:', e);
      logLine({ stream: 'stderr', line: `[ERROR] ${t('status-launch-failed')}: ${e}` });
      if (String(e).includes('BareBones Template')) {
        // the mandatory Cleanroom gate: offer the install flows in a dialog
        // instead of a bare toast
        barebonesFor = id;
      } else if (!(await offerJavaDownload(e, id))) {
        toast(t('toast-launch-failed', { error: String(e) }), 'error');
      }
      setStatus('status-launch-failed');
      await offerCrashReport(id, 1, false);
    } finally {
      gameRunning = false;
      downloadProgress = null;
      if (!launchFailed) setStatus('status-ready');
    }
  }

  function openInstanceDir() {
    if (!storage) return;
    api('open_path', { path: storage.instances_dir }).catch((e) => setStatusError(e));
  }

  function openInstanceFolder(id) {
    if (!storage) return;
    api('open_path', { path: [storage.instances_dir.replace(/\\/g, '/'), id].join('/') }).catch(
      (e) => setStatusError(e),
    );
  }

  function requestDelete(id) {
    deleteError = '';
    deleteFor = id;
  }

  async function confirmDelete(toTrash) {
    if (!deleteFor || deleteBusy) return;
    deleteBusy = true;
    deleteError = '';
    try {
      await api('delete_instance', { instanceId: deleteFor, toTrash });
      if (selectedId === deleteFor) selectedId = null;
      deleteFor = null;
      await loadInstances();
      setStatus(toTrash ? 'status-instance-trash' : 'status-instance-deleted');
    } catch (e) {
      deleteError = String(e);
    } finally {
      deleteBusy = false;
    }
  }

  // ---- Prism-order context panel actions ----

  // Groups live in the root's shared `instgroups.json`; the wizard and panel
  // both read the labels straight off the scanned rows.
  const groupList = $derived(
    [...new Set(instances.map((i) => i.group).filter(Boolean))].sort((a, b) => a.localeCompare(b))
  );

  async function changeGroup(group) {
    if (!selectedInst) return;
    const label = selectedInst.name;
    try {
      await api('set_instance_group', { instanceId: selectedInst.id, group });
      await loadInstances();
      if (group) setStatus('status-moved-group', { name: label, group });
      else setStatus('status-ungrouped', { name: label });
    } catch (e) {
      setStatusError(e);
    }
  }

  async function copyInstance() {
    if (!selectedInst) return;
    const label = selectedInst.name;
    try {
      const row = await api('duplicate_instance', { instanceId: selectedInst.id });
      await loadInstances();
      selectedId = row.id;
      toast(t('status-copied', { name: label }), 'success');
      setStatus('status-copied', { name: label });
    } catch (e) {
      setStatusError(e);
      toast(t('status-copy-failed', { error: String(e) }), 'error');
    }
  }

  async function renameInstance(target) {
    // the context panel sends the new value directly; the card menu sends
    // the instance row and gets the native prompt first
    const inst = typeof target === 'string' ? selectedInst : target;
    if (!inst) return;
    let value = typeof target === 'string' ? target : null;
    if (value == null) {
      value = await promptAlert({
        title: t('prompt-rename-title'),
        message: t('prompt-rename-message', { name: inst.name }),
        value: inst.name,
        placeholder: t('prompt-rename-placeholder'),
        confirmLabel: t('prompt-rename-confirm'),
      });
      if (value == null || !value.trim() || value.trim() === inst.name) return;
    }
    const label = inst.name;
    try {
      const row = await api('rename_instance', {
        instanceId: inst.id,
        newName: value,
      });
      await loadInstances();
      // keep the panel on this instance with its fresh row
      selectedId = row.id;
      setStatus('status-renamed', { name: label, newName: row.name });
      toast(t('toast-renamed', { name: row.name }), 'success');
    } catch (e) {
      setStatusError(e);
      toast(t('toast-rename-failed', { error: String(e) }), 'error');
    }
  }

  async function exportInstance() {
    if (!selectedInst) return;
    const save = window.__TAURI__?.dialog?.save;
    if (!save) {
      setStatus('status-file-picker-unavailable');
      return;
    }
    try {
      const dest = await save({
        title: t('dialog-export-instance'),
        defaultPath: `${selectedInst.name.replace(/[\\/:*?"<>|]/g, '_')}.zip`,
        filters: [{ name: t('filter-zip-archive'), extensions: ['zip'] }],
      });
      if (!dest) return;
      const path = await api('export_instance_zip', {
        instanceId: selectedInst.id,
        destPath: dest,
      });
      setStatus('status-exported', { path });
    } catch (e) {
      setStatusError(e);
    }
  }

  async function exportInstanceTwpack() {
    if (!selectedInst) return;
    const save = window.__TAURI__?.dialog?.save;
    if (!save) {
      setStatus('status-file-picker-unavailable');
      return;
    }
    try {
      const dest = await save({
        title: t('dialog-export-twpack'),
        defaultPath: `${selectedInst.name.replace(/[\\/:*?"<>|]/g, '_')}.twpack`,
        filters: [{ name: t('filter-twilight-pack'), extensions: ['twpack'] }],
      });
      if (!dest) return;
      setStatus('status-packing');
      const path = await api('export_instance_twpack', {
        instanceId: selectedInst.id,
        destPath: dest,
      });
      setStatus('status-exported', { path });
      toast(t('toast-exported-twpack', { name: selectedInst.name }), 'success');
    } catch (e) {
      setStatusError(e);
      toast(t('toast-export-failed', { error: String(e) }), 'error');
    }
  }

  async function shortcutInstance() {
    if (!selectedInst) return;
    try {
      const path = await api('create_desktop_shortcut', { instanceId: selectedInst.id });
      toast(t('toast-shortcut-created', { path }), 'success');
      setStatus('status-shortcut-created', { path });
    } catch (e) {
      setStatusError(e);
      toast(t('toast-shortcut-failed', { error: String(e) }), 'error');
    }
  }

  async function onWizardCreated(row, warning) {
    wizardOpen = false;
    await loadInstances();
    if (row?.id) selectedId = row.id;
    if (warning) setStatusError(warning);
    else setStatus('status-instance-created', { name: row?.name ?? '' });
  }

  // ---- edit instance (version components) ----

  function openEdit(inst) {
    editFor = inst;
    editSection = 'components';
  }

  // The grid card's Logs action opens the selected instance's real Logs tab
  // (the console drawer below is reserved for live launch output).
  function viewInstanceLogs(inst) {
    if (!inst) return;
    editFor = inst;
    editSection = 'logs';
  }
  // ---- right context panel (Yardarm grammar: selection drives it) ----

  const selectedInst = $derived(instances.find((i) => i.id === selectedId) ?? null);
  const deleteTarget = $derived(instances.find((i) => i.id === deleteFor) ?? null);
  let ctxMods = $state(null);
  let ctxModsToken = 0;
  $effect(() => {
    const inst = selectedInst;
    editFor; // re-run when the edit modal closes to refresh the count
    const token = ++ctxModsToken;
    ctxMods = null;
    if (!inst) return;
    api('list_instance_mods', { instanceId: inst.id })
      .then((mods) => {
        if (token === ctxModsToken) ctxMods = mods.length;
      })
      .catch(() => {
        if (token === ctxModsToken) ctxMods = null;
      });
  });

  // ---- java / memory prefs ----

  async function loadPrefs() {
    try {
      javaPrefs = await api('get_java_prefs');
      javaPath = javaPrefs.java_path ?? '';
      javaCustomPaths = javaPrefs.custom_java_paths ?? [];
      minMem = javaPrefs.min_memory_mb;
      maxMem = javaPrefs.max_memory_mb;
      showTerminalOnLaunch = javaPrefs.show_terminal_on_launch ?? false;
      javaMsg = '';
      try {
        const gc = await api('get_gc_prefs');
        gcPreset = gc.gc_preset ?? 'Default';
        customGcFlags = gc.custom_gc_flags ?? [];
        extraJvmArgs = gc.extra_jvm_args ?? '';
      } catch {
        // plain web build
      }
      await hydrateDevSettings();
      // lazy, once: the first Settings visit may kick off the disk scan, but
      // the page renders instantly and later visits reuse the cached list
      if (!javaScanned && runtimes.length === 0) void scanJava();
    } catch {
      // plain web build: no backend
    }
  }

  async function savePrefs() {
    javaMsg = '';
    try {
      await api('set_java_prefs', {
        javaPath: javaPath.trim() || null,
        minMemoryMb: Number(minMem) || 0,
        maxMemoryMb: Number(maxMem) || 0,
        showTerminalOnLaunch: Boolean(showTerminalOnLaunch),
      });
      await api('set_gc_prefs', {
        gcPreset,
        customGcFlags,
        extraJvmArgs,
      });
      javaMsg = 'Java settings saved.';
    } catch (e) {
      javaMsg = String(e);
    }
  }

  // Registers a probed custom Java executable and returns the saved list.
  async function addCustomJava(path) {
    javaCustomPaths = await api('add_custom_java', { path });
    return javaCustomPaths;
  }

  // Applies (or clears) the runtime launches use.
  async function applyJavaRuntime(path) {
    await api('apply_java_runtime', { path: path || null });
    javaPath = path || '';
    javaMsg = '';
  }

  // ---- folders settings ----

  async function loadStorage() {
    storageBusy = true;
    try {
      storage = await api('get_storage');
    } catch (e) {
      storageMsg = String(e);
    } finally {
      storageBusy = false;
    }
  }

  // Saves one Folders-page entry. Instances/shared changes move the grid:
  // rescan and drop a selection that no longer exists.
  async function saveFolder(kind, value) {
    storageBusy = true;
    storageMsg = '';
    try {
      await api('set_folder_dir', { kind, path: value?.trim() || null });
      storage = await api('get_storage');
      storageMsg = 'Folders updated.';
      if (kind === 'instances' || kind === 'shared') {
        await loadInstances();
        if (selectedId && !instances.some((i) => i.id === selectedId)) selectedId = null;
      }
    } catch (e) {
      storageMsg = String(e);
    } finally {
      storageBusy = false;
    }
  }

  function openFolder(path) {
    api('open_path', { path }).catch((e) => setStatusError(e));
  }

  async function cleanStaging() {
    storageBusy = true;
    storageMsg = '';
    try {
      await api('clean_staging');
      storageMsg = 'Staging cleaned.';
    } catch (e) {
      storageMsg = String(e);
    } finally {
      storageBusy = false;
    }
  }

  function typeLabel(account) {
    return t(
      {
        offline: 'account-type-offline',
        microsoft: 'account-type-microsoft',
        ely_by: 'account-type-elyby',
      }[account.account_type.type] ?? 'account-type-yggdrasil'
    );
  }

  // Keep the window title and <html lang> in sync with live language changes.
  $effect(() => {
    document.title = buildInfo?.window_title ?? t('app-document-title');
  });

  onMount(() => {
    const unlisteners = [];
    const removeDebugCapture = installDebugErrorCapture();
    const removeGuiBridge = installDebugGuiBridge({
      getState: () => ({
        view: editFor ? 'edit-instance' : active,
        active,
        mode,
        editInstanceId: editFor?.id ?? null,
        settingsSection: active === 'settings' ? settingsSection : null,
      }),
      navigate: (target) => {
        const raw = String(target || '').trim();
        const lower = raw.toLowerCase();
        if (lower.startsWith('settings:')) {
          editFor = null;
          active = 'settings';
          settingsSection = raw.slice('settings:'.length) || 'appearance';
          return;
        }
        if (lower.startsWith('instance:')) {
          const id = raw.slice('instance:'.length).trim();
          if (id) {
            active = 'instances';
            // Keep the object identity: every edit tab reads `instance.id`
            // and `instance.name`, not a bare id string.
            editFor = instances.find((i) => i.id === id) ?? null;
          }
          return;
        }
        // The canonical route id is 'worlds' (it mounts ServersPage); the
        // debug/MCP name for the same page is 'servers'.
        const mapped = lower === 'servers' ? 'worlds' : lower;
        if (['home', 'instances', 'worlds', 'accounts', 'settings'].includes(mapped)) {
          editFor = null;
          active = mapped;
        }
      },
      applyTheme: (next) => {
        theme = normalizeThemeId(next) ?? next;
      },
      applyWallpaper: (next) => {
        if (next && typeof next === 'object') wallpaper = next;
      },
      applyMode: (next) => {
        if (next === 'client' || next === 'launcher') setMode(next);
      },
      getTheme: () => theme,
    });
    const onKey = (e) => {
      if (e.key === 'Escape') {
        // frontend modals own their closers; pop the frontmost one
        const top = topOverlay();
        if (top) {
          top();
          return;
        }
        if (menuFor) menuFor = null;
        else if (deleteFor) (deleteFor = null), (deleteError = '');
        else if (editFor) editFor = null;
        else if (selectedId) selectedId = null;
        else if (modalOpen) modalOpen = false;
        else if (modpackOpen) modpackOpen = false;
        else if (collapseWidgetOnEscape()) return;
        else if (drawerOpen) drawerOpen = false;
        return;
      }
      // arrow-key grid navigation while the desktop is the active surface:
      // no modal/menu open and focus not inside a text field or a select.
      if (
        menuFor ||
        deleteFor ||
        modalOpen ||
        modpackOpen ||
        editFor ||
        drawerOpen ||
        topOverlay()
      )
        return;
      const field = e.target?.closest?.('input, textarea, select, [contenteditable]');
      if (field) return;
      const rows = visibleInstances();
      if (!rows.length) return;
      const cur = rows.findIndex((i) => i.id === selectedId);
      let next = null;
      if (e.key === 'ArrowDown' || e.key === 'ArrowRight') next = cur + 1;
      else if (e.key === 'ArrowUp' || e.key === 'ArrowLeft') next = cur < 0 ? 0 : cur - 1;
      else if (e.key === 'Enter' && cur >= 0 && document.activeElement === document.body) {
        e.preventDefault();
        launchInstance(rows[cur].id);
        return;
      }
      if (next != null && rows[next]) {
        e.preventDefault();
        selectedId = rows[next].id;
      }
    };
    window.addEventListener('keydown', onKey);
    (async () => {
      // Hydrate the background task registry and follow `task-event`.
      initTasks();
      // Hydrate dev settings immediately on first load so the Developer
      // Mode warning banner renders without visiting Settings.
      void hydrateDevSettings();
      // Opt-in only: get_update_prefs + auto_check_for_updates are no-ops
      // until the user enables automatic checks (max once per 24 h).
      void initUpdateBanner();
      // restore the persisted language in the background; local first paint
      // already has a valid locale from detectLocale()
      void initLocale();
      try {
        version = await api('get_version');
      } catch {
        version = 'dev';
      }
      try {
        buildInfo = await api('get_build_info');
      } catch {
        buildInfo = null;
      }
      try {
        unlisteners.push(
          await tauriListen('launch-log', (e) => logLine(e.payload)),
        );
        unlisteners.push(
          await tauriListen('launch-exit', (e) => {
            const payload = e.payload ?? {};
            const instanceId = String(payload.instanceId ?? '');
            const exitCode = Number(payload.exitCode);
            const killedByUser = Boolean(payload.killedByUser);
            // a process exited (or was killed): clear any lingering launch progress
            downloadProgress = null;
            logExitLine(exitCode);
            // Authoritative exit signal; overrides the fallback return-path prompt.
            crashPromptedLaunch = null;
            void offerCrashReport(instanceId, exitCode, killedByUser);
          }),
        );
        unlisteners.push(
          await tauriListen('download-progress', (e) => {
            const payload = e.payload ?? null;
            const done =
              payload?.percent === 100 || payload?.stage === 'done';
            // hide the progress bar immediately once the download completes
            if (done) downloadProgress = null;
            else downloadProgress = payload;
          }),
        );
        unlisteners.push(
          await tauriListen('tauri://drag-drop', (e) => {
            const path = e.payload?.paths?.[0];
            if (!path) return;
            const lower = path.toLowerCase();
            if (lower.endsWith('.mrpack')) {
              // install modal open: it owns the path; anywhere else:
              // intercept into the dedicated install modal
              if (modpackOpen) modpackTarget = path;
              else mrpackFor = path;
            } else if (lower.endsWith('.twpack')) {
              twpackFor = path;
            } else if (lower.endsWith('.zip')) {
              // Prism/MultiMC and CurseForge exports: open the wizard's
              // Import tab, which inspects the archive before installing.
              wizardImportPath = path;
              wizardOpen = true;
            }
          }),
        );
      } catch {
        // plain web build: no event pane
      }
      await Promise.all([refreshAccounts(), loadInstances(), loadStorage()]);
      // desktop shortcut boot: auto-launch the instance the shortcut names
      try {
        const pending = await api('get_startup_launch');
        if (pending && instances.some((i) => i.id === pending)) launchInstance(pending);
      } catch {
        // plain web build: no startup flag
      }
    })();
    return () => {
      removeDebugCapture();
      removeGuiBridge();
      unlisteners.forEach((off) => off());
    };
  });
</script>

<div class="relative flex h-full {wallpaperActive ? '' : 'bg-(--bg-canvas)'} text-sm text-(--text-main)">
  {#if wallpaperActive}
    <!-- wallpaper: custom scene or image behind the shell, plus a scrim -->
    <div aria-hidden="true" style="position:absolute; inset:0; z-index:-1; overflow:hidden; pointer-events:none;">
      <div
        style="position:absolute; inset:-24px; background-image:{wallpaperBg}; background-size:cover; background-position:center; background-repeat:no-repeat; filter:blur({wallpaper.blur}px); transform:scale(1.04);"
      ></div>
      <div style="position:absolute; inset:0; background:color-mix(in srgb, var(--bg-canvas) {wallpaper.dim}%, transparent);"></div>
    </div>
  {/if}

  <!-- ==================== SIDEBAR ==================== -->
  <nav
    class="group/nav relative flex w-16 shrink-0 flex-col border-r border-(--border) bg-(--bg-subtle) p-2 transition-[width] duration-150 {sidebarExpanded
      ? 'w-60'
      : 'w-16'}"
  >
    <div
      class="flex h-10 cursor-pointer items-center gap-2 border-b border-(--border) px-1 select-none"
      role="button"
      tabindex="0"
      aria-expanded={sidebarExpanded}
      ondblclick={() => (sidebarExpanded = !sidebarExpanded)}
      onkeydown={(e) => {
        if (e.key === 'Enter' || e.key === ' ') {
          e.preventDefault();
          sidebarExpanded = !sidebarExpanded;
        }
      }}
    >
      <img src="/logo.png" alt={t('app-name')} draggable="false" class="h-7 w-7 shrink-0" />
      {#if sidebarExpanded}
        <span class="flex min-w-0 items-center gap-1.5">
          <span class="truncate text-[13px] font-semibold">{t('app-name')}</span>
          {#if buildInfo?.stage_badge}<span class="shrink-0 rounded bg-(--accent-star)/15 px-1 py-0.5 text-[10px] font-medium text-(--accent-star)">{buildInfo.stage_badge}</span>{/if}
        </span>
      {/if}
    </div>

    <div class="mt-1 flex flex-1 flex-col gap-0.5">
      {#each nav as item (item.id)}
        <button
          class="flex h-9 items-center gap-2.5 rounded px-2.5 text-left {sidebarExpanded ? '' : 'justify-center'} {active
          === item.id
            ? 'bg-(--accent) font-medium text-(--on-accent)'
            : 'text-(--text-muted) hover:bg-(--bg-subtle) hover:text-(--text-main)'}"
          title={t(item.label)}
          onclick={() => {
            active = item.id;
            editFor = null;
            if (item.id === 'settings') {
              loadPrefs();
              if (!storage) loadStorage();
            }
          }}
        >
          <span class="flex w-5 shrink-0 items-center justify-center">
            <LauncherIcon name={item.icon} size={15} />
          </span>
          {#if sidebarExpanded}
            <span class="truncate text-[13px]">{t(item.label)}</span>
          {/if}
        </button>
      {/each}
    </div>

    <!-- account card: navigates to the dedicated Accounts page -->
    <button
      class="mt-2 flex items-center gap-2 rounded border border-(--border) bg-(--bg-surface) p-2 {sidebarExpanded
        ? ''
        : 'justify-center'}"
      title={activeAccount ? activeAccount.username : t('nav-manage-accounts')}
      onclick={() => {
        active = 'accounts';
        editFor = null;
      }}
    >
      <SkinFace
        source={skinSource(activeAccount)}
        size={28}
        letter={activeAccount ? activeAccount.username[0]?.toUpperCase() : '?'}
        class="rounded bg-(--accent)/20 text-(--accent)"
      />
      {#if sidebarExpanded}
        <span class="min-w-0 flex-1 text-left">
          <span class="block truncate text-[12px] font-medium">{activeAccount ? activeAccount.username : t('nav-accounts')}</span>
          <span class="block text-[10px] text-(--text-muted)">
            {activeAccount ? typeLabel(activeAccount) : t('nav-manage-signin')}
          </span>
        </span>
      {/if}
    </button>

    {#if devMode}
      <div
        class="mt-2 flex items-center justify-center gap-1 rounded border border-(--accent)/50 bg-(--accent)/10 px-2 py-1 text-[10px] text-(--accent)"
        title={t('dev-mode-active')}
      >
        <span aria-hidden="true">🛠</span>
        {#if sidebarExpanded}
          <span class="truncate">{t('dev-mode-badge')}</span>
        {/if}
      </div>
    {/if}

    <!-- collapse (expanded) / expand-on-hover (compact) trigger at the logo edge -->
    <button
      class="absolute top-1.5 -right-3 z-20 flex h-6 w-6 items-center justify-center rounded-full border border-(--border) bg-(--bg-surface) text-[9px] text-(--text-muted) transition-opacity duration-100 hover:text-(--text-main) {sidebarExpanded
        ? ''
        : 'opacity-0 group-hover/nav:opacity-100'}"
      onclick={() => (sidebarExpanded = !sidebarExpanded)}
      title={sidebarExpanded ? t('nav-collapse-sidebar') : t('nav-expand-sidebar')}
      aria-label={sidebarExpanded ? t('nav-collapse-sidebar') : t('nav-expand-sidebar')}
    >
      {sidebarExpanded ? '«' : '»'}
    </button>
  </nav>

  <!-- ==================== RIGHT COLUMN ==================== -->
  <div class="flex min-h-0 min-w-0 flex-1 flex-col overflow-hidden">
    <header class="flex h-11 shrink-0 items-center justify-between border-b border-(--border) bg-(--bg-subtle) px-4">
      <div class="flex min-w-0 items-center gap-2.5">
        {#if currentView === 'edit'}
          <button
            class="rounded px-2.5 py-1 text-[12px] font-medium text-(--text-muted) hover:bg-(--bg-surface) hover:text-(--text-main)"
            title={t('nav-back-home-title')}
            onclick={() => {
              editFor = null;
              active = 'home';
            }}
          >
            ← {t('header-back-home')}
          </button>
          <span class="truncate text-[12px] font-medium text-(--text-muted)" title={editFor?.name}>{editFor?.name}</span>
        {:else}
          <span class="rounded bg-(--accent)/15 px-2 py-0.5 text-xs font-medium text-(--accent)">{versionLine}</span>
          {#if buildInfo?.stage_badge}
            <span class="rounded bg-(--accent-star)/15 px-1.5 py-0.5 text-[10px] font-medium text-(--accent-star)">{buildInfo.stage_badge}</span>
          {/if}
          <!-- Launcher | Client mode toggle -->
          <div class="ml-2 flex overflow-hidden rounded border border-(--border)" role="tablist">
            {#each [['launcher', 'mode-launcher'], ['client', 'mode-client']] as [id, label]}
              <button
                class="px-3 py-1 text-[11px] font-semibold tracking-wide {mode === id
                  ? 'bg-(--accent) text-(--on-accent)'
                  : 'text-(--text-muted) hover:bg-(--bg-subtle) hover:text-(--text-main)'}"
                role="tab"
                aria-selected={mode === id}
                onclick={() => setMode(id)}
              >
                {t(label)}
              </button>
            {/each}
          </div>
        {/if}
      </div>
      {#if devMode}
        <span class="shrink-0 rounded bg-(--accent)/15 px-1.5 py-0.5 text-[10px] font-medium text-(--accent)">
          {t('dev-mode-active')}
        </span>
      {/if}
      <span class="text-xs text-(--text-muted)" aria-live="polite">{statusText}</span>
    </header>

    {#if devMode}
      <div
        role="alert"
        class="flex shrink-0 items-center gap-2 border-b border-amber-500/40 bg-amber-500/10 px-4 py-1.5 text-[11.5px] leading-snug text-amber-500"
      >
        <span aria-hidden="true">⚠</span>
        <span>{t('dev-warning-banner')}</span>
      </div>
    {/if}

    {#if updateBanner}
      <div
        role="status"
        class="flex shrink-0 flex-wrap items-center gap-2 border-b border-(--accent)/40 bg-(--accent)/10 px-4 py-1.5 text-[11.5px] leading-snug text-(--text-main)"
      >
        <span class="font-medium">
          {t('update-banner-available', { version: updateBanner.latestVersion || updateBanner.latestTag })}
        </span>
        <span class="text-(--text-muted)" aria-hidden="true">—</span>
        <button
          type="button"
          class="rounded px-1.5 py-0.5 font-medium text-(--accent) hover:bg-(--accent)/15"
          onclick={() => api('open_external_url', { url: updateBanner.releaseUrl }).catch((e) => setStatusError(e))}
        >
          {t('update-banner-view-release')}
        </button>
        <button
          type="button"
          class="rounded px-1.5 py-0.5 text-(--text-muted) hover:bg-(--bg-subtle) hover:text-(--text-main)"
          onclick={dismissUpdateBanner}
        >
          {t('update-banner-dismiss')}
        </button>
      </div>
    {/if}

    <!-- full-page views own their scroll containers: an outer scroller here
         would add a second scrollbar (and detach the rail from the top) -->
    <div class="relative flex min-h-0 min-w-0 flex-1 flex-col">
    <main
      class="min-h-0 min-w-0 flex-1 p-6 {currentView === 'accounts' ||
      currentView === 'edit' ||
      active === 'settings' ||
      active === 'worlds'
        ? 'overflow-hidden'
        : 'overflow-y-auto'}"
    >
      {#if currentView === 'accounts'}
        <!-- dedicated accounts page: shows in both launcher and client modes -->
        <AccountsPage onback={() => (active = 'home')} onrefresh={refreshAccounts} />
      {:else if currentView === 'edit' && editFor}
        <!-- full-page instance editor: grid and context panel stay behind -->
        <EditInstancePage
          instance={editFor}
          {storage}
          {blindMode}
          {deafMode}
          {devMode}
          bind:section={editSection}
          onback={() => (editFor = null)}
          onopenconsole={() => (drawerOpen = true)}
          onlaunch={launchInstance}
        />
      {:else if active === 'settings'}
        <!-- full-page settings: the grid and context panel stay behind -->
        <SettingsPage
          {version}
          bind:theme
          bind:wallpaper
          bind:section={settingsSection}
          bind:blindMode
          bind:deafMode
          bind:devSettings
          {storage}
          {runtimes}
          {scanning}
          {javaError}
          bind:javaPath
          bind:javaCustomPaths
          bind:minMem
          bind:maxMem
          bind:showTerminalOnLaunch
          bind:gcPreset
          bind:customGcFlags
          bind:extraJvmArgs
          {storageBusy}
          {storageMsg}
          {javaMsg}
          {gameRunning}
          onback={() => (active = 'home')}
          onautocheckchange={onAutoCheckChange}
          onupdateinfo={onUpdateInfo}
          onscanjava={scanJava}
          ondownloadjava={() => (javaRecovery = { instanceId: null, majors: [] })}
          onsaveprefs={savePrefs}
          onaddjava={addCustomJava}
          onapplyjava={applyJavaRuntime}
          onsavefolder={saveFolder}
          oninstancessource={async (s) => { await api('set_instances_source', { source: s }); storage = await api('get_storage'); await loadInstances(); }}
          onopenfolder={openFolder}
          oncleanstaging={cleanStaging}
          onopenaccounts={() => {
            active = 'accounts';
            mode = 'launcher';
          }}
          onopenurl={(url) => api('open_external_url', { url }).catch((e) => setStatusError(e))}
        />
      {:else if active === 'instances'}
        <!-- action toolbar -->
        <div class="mb-4 flex items-center gap-2">
          <button
            class="flex items-center gap-1.5 rounded bg-(--accent) px-3 py-1.5 text-[12px] font-medium text-(--on-accent) hover:bg-(--accent-hover)"
            onclick={openWizard}
          >
            <LauncherIcon name="new" size={13} /> {t('action-add-instance')}
          </button>
          <button
            class="flex items-center gap-1.5 rounded px-2.5 py-1.5 text-[12px] text-(--text-muted) hover:bg-(--bg-subtle) hover:text-(--text-main) disabled:opacity-40"
            disabled={!storage}
            title={storage ? storage.instances_dir : ''}
            onclick={openInstanceDir}
          >
            <LauncherIcon name="folder" size={14} /> {t('action-instance-folder')}
          </button>
          <button
            class="flex items-center gap-1.5 rounded px-2.5 py-1.5 text-[12px] text-(--text-muted) hover:bg-(--bg-subtle) hover:text-(--text-main)"
            onclick={() => {
              active = 'settings';
              loadPrefs();
              if (!storage) loadStorage();
            }}
          >
            <LauncherIcon name="settings" size={14} /> {t('action-settings')}
          </button>
          <input
            class="h-8 w-64 rounded border border-(--border) bg-(--bg-subtle) px-2.5 text-[12px] outline-none placeholder:text-(--text-muted) focus:border-(--accent)"
            placeholder={t('filter-instances')}
            bind:value={instanceQuery}
          />
        </div>

        <!-- instance grid -->
        <InstanceGrid
          instances={visibleInstances()}
          error={instancesError}
          query={instanceQuery}
          {selectedId}
          {gameRunning}
          {menuFor}
          onselect={selectInstance}
          onplay={launchInstance}
          ontogglemenu={(id) => (menuFor = menuFor === id ? null : id)}
          onedit={openEdit}
          onrename={renameInstance}
          onopenfolder={openInstanceFolder}
          onviewlogs={(inst) => viewInstanceLogs(inst ?? selectedInst)}
          ondelete={requestDelete}
          onclosemenu={() => (menuFor = null)}
          onadd={openWizard}
        />
      {:else if active === 'worlds'}
        <ServersPage />
      {:else if active === 'home' && mode === 'client'}
        <!-- client-mode Home: minimal quick-launch / skin dashboard -->
        <ClientModePage
          instances={instances}
          active={activeAccount}
          {gameRunning}
          {statusText}
          onlaunch={launchInstance}
          onopenconsole={() => (drawerOpen = true)}
          onrefresh={refreshAccounts}
          onopenaccounts={() => (active = 'accounts')}
        />
      {:else if active === 'home'}
        <!-- launcher-mode Home: ad-free Modrinth-style welcome dashboard -->
        <LauncherHomePage
          username={activeAccount?.username ?? ''}
          {instances}
          {storage}
          {gameRunning}
          {statusText}
          onlaunch={launchInstance}
          onopenfolder={openFolder}
          onopeninstances={() => (active = 'instances')}
          onopenservers={() => (active = 'worlds')}
          onopenfolders={() => {
            active = 'settings';
            loadPrefs();
            if (!storage) loadStorage();
          }}
          onopensettings={() => {
            active = 'settings';
            settingsSection = 'java';
            loadPrefs();
            if (!storage) loadStorage();
          }}
          oninstallmodpack={() => (modpackOpen = true)}
          onopenurl={(url) => api('open_external_url', { url }).catch((e) => setStatusError(e))}
        />
      {:else}
        <h2 class="text-lg font-semibold">{t(sections[active]?.[0] ?? 'page-home-title')}</h2>
        <p class="mt-1 text-(--text-muted)">{t(sections[active]?.[1] ?? 'page-home-subtitle')}</p>
      {/if}
    </main>
    <BackgroundTasksWidget />
    </div>

    <!-- always-present collapsible console drawer: h-10 bar ⇄ h-48 terminal -->
    <section
      class="flex shrink-0 flex-col overflow-hidden border-t border-(--border) bg-(--bg-subtle) transition-[height] duration-150 {drawerOpen
        ? 'h-48'
        : 'h-10'}"
    >
      <div class="flex h-10 shrink-0 items-center gap-2 px-3">
        <button
          class="flex min-w-0 shrink-0 items-center gap-2 text-left text-[11px] font-semibold uppercase tracking-wide text-(--text-muted) hover:text-(--text-main)"
          title={drawerOpen ? t('console-collapse') : t('console-expand')}
          onclick={() => (drawerOpen = !drawerOpen)}
        >
          <span
            class="h-2 w-2 shrink-0 rounded-full {gameRunning ? 'animate-pulse bg-green-500' : 'bg-(--border)'}"
          ></span>
          <LauncherIcon name="log" size={13} />
          <span class="truncate">{t('console-title')}</span>
          {#if gameRunning}
            <span class="shrink-0 text-[10px] font-medium normal-case tracking-normal text-green-500">{t('console-running')}</span>
          {/if}
        </button>

        <!-- flexible middle: progress never collides with the action buttons -->
        <div class="mx-1 min-w-0 flex-1">
          {#if downloadProgress}
            <div class="w-full max-w-[360px] min-w-0">
              <ProgressBar
                label={downloadProgress.label ?? ''}
                percent={downloadProgress.percent ?? null}
                indeterminate={downloadProgress.indeterminate ?? true}
                stage={downloadProgress.stage ?? ''}
                detail={`${downloadProgress.completed_files ?? 0}/${downloadProgress.total_files ?? 0}`}
              />
            </div>
          {/if}
        </div>

        <div class="flex shrink-0 items-center gap-2 text-[11px]">
          <button
            class="text-(--text-muted) hover:text-(--text-main) disabled:opacity-40"
            disabled={!consoleLines.length}
            onclick={(e) => {
              e.stopPropagation();
              clearLogs();
            }}
          >
            {t('console-clear')}
          </button>
          <button
            class="text-(--text-muted) hover:text-(--text-main) disabled:opacity-40"
            disabled={!consoleLines.length}
            onclick={(e) => {
              e.stopPropagation();
              copyLogs();
            }}
          >
            {t('console-copy')}
          </button>
          <button
            class="text-rose-400 hover:text-rose-300 disabled:opacity-40"
            disabled={!gameRunning}
            title={t('console-kill-title')}
            onclick={(e) => {
              e.stopPropagation();
              killGame();
            }}
          >
            {t('console-kill')}
          </button>
          {#if drawerOpen}
            <button
              class="text-(--text-muted) hover:text-(--text-main)"
              title={t('console-collapse-short')}
              onclick={() => (drawerOpen = false)}
            >
              {t('console-hide')}
            </button>
          {/if}
        </div>
      </div>
      <div bind:this={consoleEl} class="min-h-0 flex-1 overflow-y-auto px-3 py-2 font-mono text-[11px] leading-5">
        {#each consoleLines as entry, i (i)}
          <div class="whitespace-pre-wrap break-all {lineClass(entry)}">
            {entry.line}
          </div>
        {:else}
          <div class="text-(--text-muted)">{t('console-empty')}</div>
        {/each}
      </div>
    </section>
  </div>

  <!-- Yardarm-style right context panel: selection drives it, Escape clears -->
  {#if currentView === 'instances' && selectedInst}
    <InstanceContextPanel
      instance={selectedInst}
      {storage}
      {gameRunning}
      {devMode}
      modsCount={ctxMods}
      groups={groupList}
      onlaunch={(mode) => launchInstance(selectedInst.id, null, null, mode)}
      onkill={killGame}
      onedit={() => openEdit(selectedInst)}
      onchangegroup={changeGroup}
      onopenfolder={() => openInstanceFolder(selectedInst.id)}
      onopensettings={() => {
        active = 'settings';
        settingsSection = 'java';
        loadPrefs();
        if (!storage) loadStorage();
      }}
      oncopy={copyInstance}
      ondelete={() => requestDelete(selectedInst.id)}
      onshortcut={shortcutInstance}
      onrename={renameInstance}
      onclose={() => (selectedId = null)}
    />
  {/if}

  {#if mrpackFor}
    <MrpackInstallModal
      path={mrpackFor}
      onclose={() => (mrpackFor = null)}
      oninstalled={async (id) => {
        mrpackFor = null;
        await loadInstances();
        selectedId = id;
        setStatus('status-modpack-installed');
      }}
    />
  {/if}

  {#if twpackFor}
    <TwpackInstallModal
      path={twpackFor}
      onclose={() => (twpackFor = null)}
      oninstalled={async (id) => {
        twpackFor = null;
        await loadInstances();
        selectedId = id;
        setStatus('status-twpack-imported');
      }}
    />
  {/if}

  {#if modalOpen}
    <AccountManagerModal
      accounts={accountStore.list}
      active={activeAccount}
      onclose={() => {
        modalOpen = false;
        // resync: texture edits and sign-ins inside the modal update the
        // shared store, but a fresh read guarantees consistency
        refreshAccounts();
      }}
      onrefresh={refreshAccounts}
    />
  {/if}

  {#if wizardOpen}
    <NewInstanceModal
      groups={groupList}
      {blindMode}
      {deafMode}
      importPath={wizardImportPath}
      onclose={() => (wizardOpen = false)}
      oncreated={onWizardCreated}
    />
  {/if}

  {#if modpackOpen}
    <!-- Install Modpack: drop target + path/URL -->
    <div
      class="fixed inset-0 z-50 flex items-center justify-center bg-black/60"
      role="presentation"
      onclick={(e) => {
        if (e.target === e.currentTarget && !modpackBusy) modpackOpen = false;
      }}
      onkeydown={(e) => {
        if (e.key === 'Escape' && !modpackBusy) modpackOpen = false;
      }}
    >
      <div class="w-[480px] rounded-lg border border-(--border) bg-(--bg-surface) shadow-2xl">
        <div class="flex items-center justify-between border-b border-(--border) px-4 py-3">
          <h3 class="text-sm font-semibold">{t('install-modpack-title')}</h3>
          <button
            class="text-(--text-muted) hover:text-(--text-main)"
            onclick={() => (modpackOpen = false)}>✕</button
          >
        </div>
        <div class="p-4">
          <div
            class="flex h-36 flex-col items-center justify-center rounded border border-dashed border-(--border) text-center text-(--text-muted) hover:border-(--accent)"
            role="region"
            aria-label={t('install-modpack-drop')}
            ondragover={(e) => e.preventDefault()}
            ondrop={(e) => {
              e.preventDefault();
              const path = e.dataTransfer?.files?.[0]?.path;
              if (path) modpackTarget = path;
            }}
          >
            <span class="text-xl">⤓</span>
            <span class="mt-2 text-[12px]">{t('install-modpack-drop')}</span>
            <span class="text-[11px]">{t('install-modpack-or-paste')}</span>
          </div>
          <input
            class="mt-3 h-8 w-full rounded border border-(--border) bg-(--bg-subtle) px-2.5 text-[13px] outline-none placeholder:text-(--text-muted) focus:border-(--accent)"
            placeholder={t('install-modpack-placeholder')}
            bind:value={modpackTarget}
          />
          {#if modpackError}
            <p class="mt-2 text-[12px] text-red-400">{modpackError}</p>
          {/if}
        </div>
        <div class="flex items-center justify-end gap-2 border-t border-(--border) px-4 py-3">
          <button
            class="rounded px-3 py-1.5 text-[12px] text-(--text-muted) hover:text-(--text-main)"
            onclick={() => (modpackOpen = false)}
          >
            {t('common-cancel')}
          </button>
          <button
            class="rounded bg-(--accent) px-4 py-1.5 text-[12px] font-medium text-(--on-accent) hover:bg-(--accent-hover) disabled:opacity-40"
            disabled={modpackBusy || !modpackTarget.trim()}
            onclick={installFromWizard}
          >
            {modpackBusy ? t('install-modpack-installing') : t('install-modpack-install')}
          </button>
        </div>
      </div>
    </div>
  {/if}

  {#if deleteFor}
    <!-- Delete instance confirmation -->
    <div
      class="fixed inset-0 z-50 flex items-center justify-center bg-black/60"
      role="presentation"
      onclick={(e) => {
        if (e.target === e.currentTarget && !deleteBusy) deleteFor = null;
      }}
      onkeydown={(e) => {
        if (e.key === 'Escape' && !deleteBusy) deleteFor = null;
      }}
    >
      <div class="w-[380px] rounded-lg border border-(--border) bg-(--bg-surface) p-5 shadow-2xl">
        <h3 class="text-[14px] font-semibold">{t('delete-title')}</h3>
        <p class="mt-2 text-[12px] text-(--text-muted)">
          {t('delete-body', { name: deleteTarget?.name ?? deleteFor })}
        </p>
        {#if deleteError}
          <p class="mt-2 rounded border border-rose-500/40 bg-rose-500/10 px-2 py-1 text-[11px] text-rose-400">{deleteError}</p>
        {/if}
        <div class="mt-4 flex justify-end gap-2">
          <button
            class="rounded px-3 py-1.5 text-[12px] text-(--text-muted) hover:bg-(--bg-subtle) hover:text-(--text-main) disabled:opacity-40"
            disabled={deleteBusy}
            onclick={() => (deleteFor = null)}
          >
            {t('common-cancel')}
          </button>
          <button
            class="rounded border border-(--accent-star)/40 bg-(--accent-star)/10 px-3 py-1.5 text-[12px] font-medium text-(--accent-star) hover:bg-(--accent-star)/20 disabled:opacity-40"
            disabled={deleteBusy}
            title={t('delete-move-trash-title')}
            onclick={() => confirmDelete(true)}
          >
            <Twemoji emoji="♻" /> {t('delete-move-trash')}
          </button>
          <button
            class="rounded bg-rose-600 px-3 py-1.5 text-[12px] font-medium text-white hover:bg-rose-500 disabled:opacity-40"
            disabled={deleteBusy}
            title={t('delete-permanently-title')}
            onclick={() => confirmDelete(false)}
          >
            ✕ {t('delete-permanently')}
          </button>
        </div>
      </div>
    </div>
  {/if}

  {#if taskState.manager}
    {#key `${taskState.manager.taskId}:${taskState.manager.mode}`}
      {#if taskState.manager.mode === 'sequential'}
        <SequentialTaskModal taskId={taskState.manager.taskId} />
      {:else if taskState.manager.mode === 'network'}
        <NetworkErrorModal taskId={taskState.manager.taskId} />
      {:else}
        <MultiTaskProgressModal taskId={taskState.manager.taskId} />
      {/if}
    {/key}
  {/if}

  <!-- the one mounted alert dialog + toast stack (alerts.svelte.js drives both) -->
  <AlertDialog />
  {#if barebonesFor}
    <BareBonesGateModal
      instanceId={barebonesFor}
      onclose={() => (barebonesFor = null)}
      onlaunch={(iid) => {
        barebonesFor = null;
        launchInstance(iid);
      }}
    />
  {/if}
  {#if javaRecovery}
    <JavaDownloadModal
      majors={javaRecovery.majors}
      initialVendor={javaRecovery.vendor ?? "adoptium"}
      initialImageType={javaRecovery.imageType ?? "jre"}
      onclose={() => (javaRecovery = null)}
      oninstalled={async () => {
        const instanceId = javaRecovery?.instanceId ?? null;
        await scanJava();
        await loadPrefs();
        if (instanceId) {
          javaRecovery = null;
          launchInstance(instanceId);
        } else {
          setStatus('status-ready');
        }
      }}
    />
  {/if}
  {#if crashReport}
    <CrashReportModal
      report={crashReport.report}
      canSend={crashReport.canSend}
      onclose={() => (crashReport = null)}
      ondisable={async () => {
        crashPromptDisabled = true;
        const config = crashReport.config;
        try {
          await api('set_crash_report_config', {
            enabled: config.enabled,
            endpoint: config.endpoint,
            promptEnabled: false,
          });
        } catch (e) {
          console.warn('[crash] could not persist dialog preference:', e);
        }
      }}
    />
  {/if}
  <ToastContainer />

  {#if badAppleOpen && BadAppleEgg}
    <BadAppleEgg onclose={() => (badAppleOpen = false)} />
  {/if}
</div>