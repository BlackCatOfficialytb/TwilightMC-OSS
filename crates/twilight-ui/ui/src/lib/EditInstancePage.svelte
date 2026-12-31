<script>
  import { tauriInvoke } from './tauri';
  // Full-page edit-instance view (SettingsPage grammar): left navigation
  // rail over eight sections and a spacious content column. The mods tab is
  // fully live (list/toggle/delete/add + Modrinth browser); worlds manage
  // zip backups and restores with quick-play launch; resource/shader packs
  // list/add/delete/browse Modrinth; screenshots open in a lightbox with
  // copy/delete; logs browse the instance's game folders through the new
  // listing commands; components and settings keep their milestone
  // placeholders.
  import { onMount, untrack } from 'svelte';
  import Twemoji from './Twemoji.svelte';
  import { pushOverlay, popOverlay } from './overlays.js';
  import { iconKeyAsset } from './twemoji.js';
  import { toast, confirmAlert } from './alerts.svelte.js';
  import InstanceIconPicker from './InstanceIconPicker.svelte';
  import ModrinthBrowserModal from './ModrinthBrowserModal.svelte';
  import ContentUpdatesModal from './ContentUpdatesModal.svelte';
  import VersionComponents from './VersionComponents.svelte';
  import SecurityBadge from './SecurityBadge.svelte';
  import InstanceSettingsTab from './InstanceSettingsTab.svelte';
  import ExportModpackModal from './ExportModpackModal.svelte';
  import { t, formatDate } from './i18n.svelte.ts';

  let {
    instance,
    storage = null,
    blindMode = false,
    deafMode = false,
    devMode = false,
    section = $bindable('components'),
    onback,
    onopenconsole,
    onlaunch,
  } = $props();

  const sections = [
    { id: 'components', label: 'edit-components', icon: '🧱' },
    { id: 'mods', label: 'edit-mods', icon: '🧩' },
    { id: 'worlds', label: 'edit-worlds', icon: '🌍' },
    { id: 'resourcepacks', label: 'edit-resourcepacks', icon: '🎨' },
    { id: 'shaderpacks', label: 'edit-shaderpacks', icon: '✨' },
    { id: 'screenshots', label: 'edit-screenshots', icon: '🖼' },
    { id: 'logs', label: 'edit-logs', icon: '📜' },
    { id: 'settings', label: 'edit-settings', icon: '⚙' },
  ];
  // ---- security (malware_detector + Modgrade + Modrinth) ----
  let security = $state({}); // key -> SecurityReport
  let scanBusy = $state(false);
  let modgradeBusy = $state(false);

  // Verdicts are keyed by `(filename, sha1)` so replacing a file's contents
  // can never inherit the previous file's badge. Empty/unreadable hashes
  // never match a stored verdict.
  function secKey(fileName, sha1) {
    const name = String(fileName ?? '');
    const hash = String(sha1 ?? '').trim().toLowerCase();
    if (!name || !hash) return null;
    return `${encodeURIComponent(name)}:${hash}`;
  }

  function securityLookup(keyPrefix, fileName, sha1) {
    const key = secKey(fileName, sha1);
    return key ? security[keyPrefix + key] : undefined;
  }

  function modSecurity(mod) {
    return securityLookup('mod:', mod?.filename, mod?.sha1);
  }

  function packSecurity(p) {
    return securityLookup(`pack:${packKind}:`, p?.filename ?? p?.name, p?.sha1);
  }

  // A fresh report's status kind ('passed', 'warning', 'not_checked', …).
  // Backend statuses arrive internally tagged: { status: 'passed' }.
  function securityStatusKind(report) {
    const s = report?.status;
    const raw = s && typeof s === 'object' ? (s.status ?? '') : (s ?? '');
    return String(raw).toLowerCase().replace(/[\s-]+/g, '_');
  }

  function isNotCheckedReport(report) {
    const kind = securityStatusKind(report);
    return kind === '' || kind === 'not_checked' || kind === 'notchecked';
  }

  // Merges fresh reports into the badge map WITHOUT downgrading a checked
  // verdict: a Modgrade Lookup "Safe" must survive a later offline Scan
  // Safety pass that only reports not_checked for that file (and vice
  // versa). Checked verdicts always overwrite; not_checked never does.
  // Entries for the same filename with a different/absent sha1 are dropped so
  // replaced or unreadable files never inherit an old verdict.
  function mergeSecurityReports(reports, keyPrefix) {
    const next = { ...security };
    const dropStale = (fileName, keepKey = null) => {
      for (const [key, value] of Object.entries(next)) {
        if (
          key !== keepKey &&
          key.startsWith(keyPrefix) &&
          String(value?.filename ?? '') === fileName
        ) {
          delete next[key];
        }
      }
    };
    for (const r of reports ?? []) {
      const fileName = String(r?.filename ?? '');
      const suffix = secKey(fileName, r?.sha1);
      const key = suffix ? keyPrefix + suffix : null;
      if (key && isNotCheckedReport(r) && next[key] && !isNotCheckedReport(next[key])) {
        dropStale(fileName, key);
        continue;
      }
      dropStale(fileName);
      if (!key) continue;
      next[key] = r;
    }
    security = next;
  }

  async function scanSecurityFolder(subdir, keyPrefix, { silent = false } = {}) {
    if (!storage || scanBusy) return;
    scanBusy = true;
    try {
      // Resolve through the backend game-dir layout (minecraft/,
      // .minecraft/, or bare) instead of guessing `minecraft/<subdir>`.
      const path = await gamePath(subdir);
      const reports = await tauriInvoke('security_check_folder', {
        path,
        runLiveChecks: false,
        source: null,
      });
      mergeSecurityReports(reports, keyPrefix);
      if (!silent) toast(t('security-scanned'), 'info');
    } catch (e) { toast(t('security-scan-failed') + ': ' + String(e), 'error'); }
    finally { scanBusy = false; }
  }

  async function lookupModgradeFolder(subdir, keyPrefix) {
    if (!storage || modgradeBusy) return;
    modgradeBusy = true;
    try {
      const path = await gamePath(subdir);
      const reports = await tauriInvoke('modgrade_project_lookup_folder', {
        path,
        source: null,
      });
      mergeSecurityReports(reports, keyPrefix);
      toast(t('security-modgrade-lookup-done', { count: (reports ?? []).length }), 'info');
    } catch (e) { toast(t('security-modgrade-lookup-failed') + ': ' + String(e), 'error'); }
    finally { modgradeBusy = false; }
  }

  async function scanSafetyMods() { await scanSecurityFolder('mods', 'mod:'); }
  async function lookupModgradeMods() { await lookupModgradeFolder('mods', 'mod:'); }
  async function scanSafetyPacks() { await scanSecurityFolder(packKind, `pack:${packKind}:`); }
  async function lookupModgradePacks() { await lookupModgradeFolder(packKind, `pack:${packKind}:`); }

  // ---- content updates (isolated per folder & keyed by `(filename, sha1)`) ----
  let updateResultsByFolder = $state({ mods: null, resourcepacks: null, shaderpacks: null });
  let updateBusyFolder = $state(null);
  let updateModalFolder = $state(null);
  let updatesInstanceId = $state('');
  let modsComponents = $state([]);
  let modsComponentsLoaded = $state(false);
  let modsComponentsRequest = 0;

  $effect(() => {
    const id = instance?.id ?? '';
    if (id !== updatesInstanceId) {
      updatesInstanceId = id;
      updateResultsByFolder = { mods: null, resourcepacks: null, shaderpacks: null };
      updateModalFolder = null;
      updateBusyFolder = null;
      modsComponents = [];
      modsComponentsLoaded = false;
      modsComponentsRequest += 1;
    }
  });

  async function loadModsComponents() {
    const request = ++modsComponentsRequest;
    try {
      const rows = await tauriInvoke('list_instance_components', { instanceId: instance.id });
      if (request !== modsComponentsRequest) return;
      modsComponents = Array.isArray(rows) ? rows : [];
      modsComponentsLoaded = true;
    } catch {
      // Foreign/legacy instances may not have a component stack; keep the banner hidden.
    }
  }

  function updateCount(folder) {
    return updateResultsByFolder[folder]?.updates?.length ?? 0;
  }

  function findItemUpdate(folder, fileName, sha1) {
    const target = secKey(fileName, sha1);
    if (!target) return null;
    const list = updateResultsByFolder[folder]?.updates ?? [];
    return list.find((u) => secKey(u?.old_filename, u?.old_sha1) === target) ?? null;
  }

  async function checkUpdatesFor(folder) {
    if (updateBusyFolder) return;
    if (folder === 'mods' && isVanilla) return;
    updateBusyFolder = folder;
    try {
      const res = await tauriInvoke('check_content_updates', {
        instanceId: instance.id,
        folder,
      });
      updateResultsByFolder = { ...updateResultsByFolder, [folder]: res };
      if ((res?.updates?.length ?? 0) > 0) {
        updateModalFolder = folder;
      } else if ((res?.errors?.length ?? 0) > 0) {
        toast(`${t('content-update-check-failed')}: ${res.errors[0]}`, 'error');
      } else {
        toast(t('content-update-no-updates'), 'info');
      }
    } catch (e) {
      toast(`${t('content-update-check-failed')}: ${String(e)}`, 'error');
    } finally {
      updateBusyFolder = null;
    }
  }

  async function handleUpdatesApplied(folder, appliedResults) {
    const updatedNames = new Set(
      (appliedResults ?? [])
        .filter((r) => r?.status === 'updated')
        .map((r) => String(r.old_filename ?? '')),
    );
    const prev = updateResultsByFolder[folder];
    if (prev && updatedNames.size > 0) {
      updateResultsByFolder = {
        ...updateResultsByFolder,
        [folder]: {
          ...prev,
          updates: (prev.updates ?? []).filter((u) => !updatedNames.has(u.old_filename)),
        },
      };
    }
    if (folder === 'mods') {
      await listMods();
      await scanSecurityFolder('mods', 'mod:', { silent: true });
    } else {
      await listPacks();
      await scanSecurityFolder(folder, `pack:${folder}:`, { silent: true });
    }
  }

  // ---- mods state ----
  let mods = $state([]);
  let modsBusy = $state(false);
  let modsMsg = $state('');
  let modsQuery = $state('');
  let browserOpen = $state(false);
  // Prism-style: sort + `show incompatible` + selected row details
  let sortKey = $state('name');
  let sortDir = $state('asc');
  let showIncompatible = $state(false);
  let selectedMod = $state(null);

  function isVanillaOrHorizon(inst) {
    const t = String(inst?.loader_type ?? '').trim().toLowerCase();
    return t === '' || t === 'vanilla' || t === 'horizon';
  }
  const isVanilla = $derived(isVanillaOrHorizon(instance));
  const canDownloadMods = $derived(!isVanilla);

  // Loader switching in Version Components (metadata only; artifacts resolve
  // at launch).
  const LOADER_OPTIONS = [
    { token: '', label: 'loader-none' },
    { token: 'fabric', label: 'loader-fabric' },
    { token: 'quilt', label: 'loader-quilt' },
    { token: 'forge', label: 'loader-forge' },
    { token: 'neoforge', label: 'loader-neoforge' },
    { token: 'ornithe', label: 'loader-ornithe' },
    { token: 'liteloader', label: 'loader-liteloader' },
    { token: 'legacyfabric', label: 'loader-legacy-fabric' },
    { token: 'cleanroom', label: 'loader-cleanroom' },
  ];

  function loaderTokenOf(display) {
    const tag = String(display ?? '').trim().toLowerCase();
    if (tag === '' || tag === 'vanilla' || tag === 'none' || tag === 'no-loader') return '';
    if (tag === 'legacy fabric' || tag === 'legacyfabric') return 'legacyfabric';
    if (tag === 'ornithemc') return 'ornithe';
    if (tag === 'cleanroommc') return 'cleanroom';
    return LOADER_OPTIONS.some((o) => o.token === tag) ? tag : tag;
  }

  function loaderDisplay(token) {
    if (!token) return t('install-vanilla');
    return t(`loader-${token === 'legacyfabric' ? 'legacy-fabric' : token}`);
  }

  let loaderDraft = $state('');
  let loaderVersionDraft = $state('');
  let loaderBusy = $state(false);
  let loaderNotice = $state('');

  // Keep the drafts in sync when the edited instance changes; typing only
  // touches the drafts, so keystrokes survive the sync.
  $effect(() => {
    loaderDraft = loaderTokenOf(instance.loader_type);
    loaderVersionDraft = instance.loader_version ?? '';
  });

  const loaderIsHorizon = $derived(loaderTokenOf(instance.loader_type) === 'horizon');
  const loaderIsLiteLoader = $derived(loaderTokenOf(instance.loader_type) === 'liteloader');
  const hasForgeComponents = $derived(
    modsComponents.some(
      (c) => c?.enabled !== false && /forge|fml/i.test(`${c?.uid ?? ''} ${c?.name ?? ''}`),
    ),
  );
  const modsHaveJarFiles = $derived(
    mods.some((m) => /\.jar(\.disabled)?$/i.test(String(m?.filename ?? ''))),
  );
  const showLiteloaderJarWarning = $derived(
    loaderIsLiteLoader && modsComponentsLoaded && !hasForgeComponents && modsHaveJarFiles,
  );

  async function installLoader() {
    if (loaderBusy || loaderIsHorizon) return;
    loaderBusy = true;
    loaderNotice = '';
    try {
      await tauriInvoke('set_instance_mod_loader', {
        instanceId: instance.id,
        loader: loaderDraft,
        loaderVersion: loaderVersionDraft.trim() || null,
      });
      instance.loader_type = loaderDisplay(loaderDraft);
      instance.loader_version = loaderVersionDraft.trim() || null;
      loaderNotice = t('edit-loader-saved');
      toast(t('edit-loader-saved'), 'success');
      await listMods();
      await loadModsComponents();
    } catch (e) {
      loaderNotice = String(e);
      toast(String(e), 'error');
    } finally {
      loaderBusy = false;
    }
  }

  function modIsIncompatible(m) {
    const mc = String(m?.mc_version ?? '').trim().toLowerCase();
    const wanted = String(instance?.minecraft_version ?? '').trim().toLowerCase();
    if (!mc || !wanted) return false;
    if (mc === wanted) return false;
    // tolerate the common declaration forms: `1.21.x`, ranges and lists
    if (mc.endsWith('.x') && wanted.startsWith(mc.slice(0, -2) + '.')) return false;
    if (mc.split(/[,;\s]+/).includes(wanted)) return false;
    const lower = mc.match(/(?:>=|>|~|\^)\s*([0-9][^\s,;]*)/);
    if (lower && wanted >= lower[1]) return false;
    return true;
  }

  function cmpMods(a, b, key) {
    const dir = sortDir === 'desc' ? -1 : 1;
    if (key === 'enabled') return (a.is_enabled === b.is_enabled ? 0 : a.is_enabled ? -1 : 1) * dir;
    if (key === 'version') return String(a.version ?? '').localeCompare(String(b.version ?? '')) * dir;
    if (key === 'size') return (a.file_size - b.file_size) * dir;
    if (key === 'modified') return (a.modified - b.modified) * dir;
    return a.name.toLowerCase().localeCompare(b.name.toLowerCase()) * dir;
  }

  // ---- icon state ----
  let iconPickerOpen = $state(false);
  let iconKey = $state('');
  let iconNotice = $state('');

  // keep the icon draft in sync when the edited instance changes (picking
  // only touches iconKey, so a choice in flight is never clobbered)
  $effect(() => {
    iconKey = instance.icon_key ?? '';
  });

  // ---- export state ----
  let exportNotice = $state('');
  let exportBusy = $state(false);
  let exportMenuOpen = $state(false);
  let exportModalFormat = $state(null);

  function openExport(format) {
    exportMenuOpen = false;
    exportModalFormat = format;
  }

  async function exportAs(kind) {
    const save = window.__TAURI__?.dialog?.save;
    if (!save) {
      exportNotice = t('status-file-picker-unavailable');
      return;
    }
    exportBusy = true;
    exportNotice = '';
    try {
      const base = instance.name.replace(/[\\/:*?"<>|]/g, '_');
      const ext = kind === 'twpack' ? 'twpack' : (kind === 'mrpack' ? 'mrpack' : 'zip');
      const dest = await save({
        title: kind === 'twpack' ? t('dialog-export-twpack') : (kind === 'mrpack' ? t('dialog-export-mrpack') : t('dialog-export-zip')),
        defaultPath: `${base}.${ext}`,
        filters: [
          {
            name: kind === 'twpack' ? t('filter-twilight-pack') : (kind === 'mrpack' ? t('filter-mrpack') : t('filter-zip-archive')),
            extensions: [ext],
          },
        ],
      });
      if (!dest) return;
      const cmd = kind === 'twpack' ? 'export_instance_twpack' : (kind === 'mrpack' ? 'export_instance_mrpack' : 'export_instance_zip');
      const path = await tauriInvoke(cmd, {
        instanceId: instance.id,
        destPath: dest,
      });
      exportNotice = t('status-exported', { path });
    } catch (e) {
      exportNotice = String(e);
    } finally {
      exportBusy = false;
    }
  }

  // ---- rename state ----
  let draftName = $state('');
  let nameNotice = $state('');

  // sync the rename draft when the edited instance changes; typing only
  // touches draftName, so keystrokes survive the sync
  $effect(() => {
    draftName = instance.name;
  });

  async function commitNameEdit() {
    const value = draftName.trim();
    if (!value || value === instance.name) return;
    nameNotice = '';
    try {
      const row = await tauriInvoke('rename_instance', {
        instanceId: instance.id,
        newName: value,
      });
      // the parent grid re-reads on navigation; mirror the accepted name
      instance.name = row.name;
      draftName = row.name;
      nameNotice = t('status-renamed', { name: instance.name, newName: row.name });
    } catch (e) {
      nameNotice = String(e);
    }
  }

  function iconSrc() {
    const bundled = iconKeyAsset(iconKey);
    if (bundled) return bundled;
    return instance.icon_path ? assetSrc(instance.icon_path) : '/logo.png';
  }

  async function applyIconKey(key) {
    iconNotice = '';
    try {
      await tauriInvoke('set_instance_icon_key', {
        instanceId: instance.id,
        iconKey: key,
      });
      iconKey = key;
      instance.icon_key = key;
      instance.icon_path = null;
    } catch (e) {
      iconNotice = String(e);
    }
  }

  async function applyCustomIcon() {
    const open = window.__TAURI__?.dialog?.open;
    if (!open) throw new Error(t('status-file-picker-unavailable'));
    const picked = await open({
      multiple: false,
      title: t('wizard-choose-icon'),
      filters: [{ name: t('filter-images'), extensions: ['png', 'jpg', 'jpeg', 'webp', 'ico'] }],
    });
    if (!picked) return null;
    const path = await tauriInvoke('set_instance_icon', {
      instanceId: instance.id,
      imagePath: String(picked),
    });
    iconKey = '';
    instance.icon_key = null;
    instance.icon_path = path;
    return path;
  }

  // ---- screenshots / logs state ----
  let screenshots = $state([]);
  let logs = $state([]);
  let filesBusy = $state(false);
  let filesMsg = $state('');
  let filesRequest = 0;

  // Bundled/custom icon image URL (the icon may be an absolute file path).
  function assetSrc(path) {
    const convert = window.__TAURI__?.core?.convertFileSrc;
    return convert ? convert(path) : path;
  }

  // Canonical game paths are resolved by the backend (minecraft/, .minecraft/
  // or the bare instance root); the UI never guesses a game-dir layout.
  async function gamePath(sub, name) {
    try {
      return await tauriInvoke('instance_game_path', {
        instanceId: instance.id,
        sub,
        fileName: name ?? null,
      });
    } catch {
      const root = storage ? storage.instances_dir.replace(/\\/g, '/') : '';
      return [root, instance.id, 'minecraft', sub, name].filter(Boolean).join('/');
    }
  }

  async function openGameFolder(sub, name) {
    try {
      await tauriInvoke('open_instance_game_folder', {
        instanceId: instance.id,
        sub,
        fileName: name ?? null,
      });
    } catch (e) {
      filesMsg = String(e);
      toast(String(e), 'error');
    }
  }

  // Screenshot bytes arrive as data URIs through IPC: reliable in Tauri v2
  // regardless of asset-protocol scope or drive letter.
  let screenshotUris = $state({});
  let gameDirDisplay = $state('');

  async function loadGameDirDisplay() {
    gameDirDisplay = await gamePath('');
  }

  async function loadScreenshotUris(rows) {
    const pairs = await Promise.all(
      rows.map(async (row) => {
        try {
          const uri = await tauriInvoke('read_instance_screenshot', {
            instanceId: instance.id,
            fileName: row.name,
          });
          return [row.name, uri];
        } catch {
          return [row.name, ''];
        }
      }),
    );
    screenshotUris = Object.fromEntries(pairs);
  }

  // the backups folder sits next to minecraft, not inside it
  function backupsPath() {
    const root = storage ? storage.instances_dir.replace(/\\/g, '/') : '';
    return [root, instance.id, 'backups'].filter(Boolean).join('/');
  }

  function fmtSize(bytes) {
    if (bytes >= 1024 * 1024) return `${(bytes / 1024 / 1024).toFixed(1)} MB`;
    if (bytes >= 1024) return `${(bytes / 1024).toFixed(1)} KB`;
    return `${bytes} B`;
  }

  function fmtTime(unixSeconds) {
    if (!unixSeconds) return '';
    return formatDate(unixSeconds * 1000);
  }

  function visibleMods() {
    const q = modsQuery.trim().toLowerCase();
    let rows = mods;
    if (q) {
      rows = rows.filter(
        (m) =>
          m.name.toLowerCase().includes(q) ||
          m.filename.toLowerCase().includes(q) ||
          String(m.version ?? '').toLowerCase().includes(q) ||
          String(m.description ?? '').toLowerCase().includes(q),
      );
    }
    if (!showIncompatible) rows = rows.filter((m) => !modIsIncompatible(m));
    // `Array.prototype.sort` (stable Timsort) + backend `slice::sort_by`
    return [...rows].sort((a, b) => cmpMods(a, b, sortKey));
  }

  function toggleSort(key) {
    if (sortKey === key) sortDir = sortDir === 'asc' ? 'desc' : 'asc';
    else {
      sortKey = key;
      sortDir = 'asc';
    }
  }

  async function enableSelected() {
    if (selectedMod && !selectedMod.is_enabled) await toggleMod(selectedMod);
  }
  async function disableSelected() {
    if (selectedMod && selectedMod.is_enabled) await toggleMod(selectedMod);
  }
  async function deleteSelected() {
    if (selectedMod) await deleteMod(selectedMod);
  }
  function viewConfigs() {
    void openGameFolder('config');
  }
  function openDownloadMods() {
    if (!canDownloadMods) return;
    browserOpen = true;
  }

  async function listMods() {
    modsBusy = true;
    try {
      const keep = selectedMod?.filename;
      mods = await tauriInvoke('list_instance_mods', {
        instanceId: instance.id,
      });
      selectedMod = keep ? (mods.find((m) => m.filename === keep) ?? null) : null;
      modsMsg = '';
    } catch (e) {
      modsMsg = String(e);
    } finally {
      modsBusy = false;
    }
  }

  // ---- accessibility (Blind/Deaf Mode) ----

  const ASSIST_LABELS = { 'minecraft-access': 'Minecraft Access', echosight: 'EchoSight' };

  // key mods of each active profile that are missing from the mods folder
  const missingKeyMods = $derived([
    ...(blindMode && !mods.some((m) => m.filename.toLowerCase().includes('minecraft-access'))
      ? ['minecraft-access']
      : []),
    ...(deafMode && !mods.some((m) => m.filename.toLowerCase().includes('echosight'))
      ? ['echosight']
      : []),
  ]);

  let assistInstalling = $state(false);

  async function installKeyMods() {
    assistInstalling = true;
    try {
      for (const projectId of missingKeyMods) {
        await tauriInvoke('install_mod_with_deps', {
          instanceId: instance.id,
          projectId,
          gameVersion: instance.minecraft_version,
          loader: instance.loader_type.toLowerCase(),
        });
      }
      modsMsg = t('edit-assist-installed');
    } catch (e) {
      modsMsg = String(e);
    } finally {
      assistInstalling = false;
    }
    await listMods();
  }

  async function toggleMod(mod) {
    modsBusy = true;
    try {
      await tauriInvoke('toggle_mod', {
        instanceId: instance.id,
        filename: mod.filename,
        enable: !mod.is_enabled,
      });
      if (modsMsg) modsMsg = '';
    } catch (e) {
      modsMsg = String(e);
    } finally {
      modsBusy = false;
    }
    await listMods();
  }

  async function deleteMod(mod) {
    modsBusy = true;
    try {
      await tauriInvoke('delete_mod', {
        instanceId: instance.id,
        filename: mod.filename,
      });
      modsMsg = '';
    } catch (e) {
      modsMsg = String(e);
    } finally {
      modsBusy = false;
    }
    await listMods();
  }

  // Native OS picker (tauri-plugin-dialog); choices go straight into the mods dir.
  async function addMod() {
    const open = window.__TAURI__?.dialog?.open;
    if (!open) {
      modsMsg = t('status-file-picker-unavailable');
      return;
    }
    let picked;
    try {
      picked = await open({
        multiple: true,
        title: t('edit-add-mods-title'),
        filters: [{ name: t('filter-mods'), extensions: ['jar', 'litemod'] }],
      });
    } catch (e) {
      modsMsg = String(e);
      return;
    }
    const paths = picked ? [].concat(picked) : [];
    if (!paths.length) return;
    modsBusy = true;
    try {
      for (const path of paths) {
        await tauriInvoke('import_mod', { instanceId: instance.id, jarPath: path });
      }
      modsMsg = '';
    } catch (e) {
      modsMsg = String(e);
    } finally {
      modsBusy = false;
    }
    await listMods();
  }

  let materializingMods = $state(false);

  async function copyModsAsRealFiles() {
    if (materializingMods || modsBusy) return;
    materializingMods = true;
    modsMsg = '';
    try {
      const report = await tauriInvoke('materialize_instance_mods', {
        instanceId: instance.id,
      });
      await listMods();
      // Re-hash the now-regular files so security badges stay keyed by the
      // current file identity without stacking a second scan toast.
      await scanSecurityFolder('mods', 'mod:', { silent: true });
      const copied = Number(report?.copied ?? 0);
      const failed = Number(report?.failed ?? 0);
      if (failed > 0) {
        toast(t('edit-copy-mods-partial', { copied, failed }), 'error');
      } else {
        toast(t('edit-copy-mods-done', { count: copied }), 'success');
      }
    } catch (e) {
      modsMsg = String(e);
      toast(t('edit-copy-mods-failed', { error: String(e) }), 'error');
    } finally {
      materializingMods = false;
    }
  }

  async function listFiles(which) {
    // Screenshots and Logs share request/busy state, so guard against a
    // slow response for the tab the user already left overwriting the
    // active tab's list or clearing its spinner.
    const request = ++filesRequest;
    const isShots = which === 'list_screenshots';
    if (isShots) screenshots = [];
    else logs = [];
    filesBusy = true;
    filesMsg = '';
    try {
      const rows = await tauriInvoke(which, { instanceId: instance.id });
      if (request !== filesRequest) return;
      if (isShots) {
        screenshots = rows;
        await loadScreenshotUris(rows);
      } else {
        logs = rows;
      }
    } catch (e) {
      if (request === filesRequest) {
        filesMsg = String(e);
        toast(String(e), 'error');
      }
    } finally {
      if (request === filesRequest) filesBusy = false;
    }
  }

  // ---- worlds / backups state ----
  let worlds = $state([]);
  let worldBackups = $state([]);
  let worldsBusy = $state(false);
  let worldsBrowserOpen = $state(false);
  let worldsMsg = $state('');

  async function listWorlds() {
    worldsBusy = true;
    try {
      worlds = await tauriInvoke('list_instance_worlds', { instanceId: instance.id });
      worldBackups = await tauriInvoke('list_world_backups', { instanceId: instance.id });
      worldsMsg = '';
    } catch (e) {
      worldsMsg = String(e);
    } finally {
      worldsBusy = false;
    }
  }

  async function backupWorld(w) {
    worldsBusy = true;
    try {
      const path = await tauriInvoke('backup_instance_world', {
        instanceId: instance.id,
        worldName: w.name,
      });
      toast(t('worlds-backup-done', { name: w.name, path }), 'success');
      await listWorlds();
    } catch (e) {
      worldsMsg = String(e);
      worldsBusy = false;
      return;
    }
    worldsBusy = false;
  }

  async function restoreWorldBackup(b) {
    const ok = await confirmAlert({
      title: t('worlds-restore-confirm-title'),
      message: t('worlds-restore-confirm', { name: b.name }),
      confirmText: t('common-restore'),
    });
    if (!ok) return;
    worldsBusy = true;
    try {
      const name = await tauriInvoke('restore_world_backup', {
        instanceId: instance.id,
        backupName: b.name,
      });
      toast(t('worlds-restore-done', { name }), 'success');
      await listWorlds();
    } catch (e) {
      worldsMsg = String(e);
      worldsBusy = false;
      return;
    }
    worldsBusy = false;
  }

  function launchWorld(w) {
    onlaunch?.(instance.id, null, w.name);
  }

  // ---- resource/shader packs state ----
  let packs = $state([]);
  let packsBusy = $state(false);
  let packsMsg = $state('');
  let packBrowseOpen = $state(false);
  // The active tab is the single source of truth for every pack action.
  // Browsing, listing, importing, deleting, scanning and opening the
  // folder all read this derived value, so they can never target the
  // other tab's directory.
  let packKind = $derived(section === 'shaderpacks' ? 'shaderpacks' : 'resourcepacks');
  let packProjectType = $derived(packKind === 'shaderpacks' ? 'shader' : 'resourcepack');
  // The kind the current `packs` rows were loaded for. Rendering through
  // this guard means a tab switch can never paint the other folder's rows
  // while the new list request is in flight.
  let packsKind = $state('resourcepacks');
  let visiblePacks = $derived(packsKind === packKind ? packs : []);
  // A slow list for the previous tab must not overwrite the list for the
  // tab the user is looking at now.
  let packsRequest = 0;

  async function listPacks() {
    const request = ++packsRequest;
    const kind = packKind;
    const projectType = packProjectType;
    packsBusy = true;
    packs = [];
    packsKind = kind;
    packsMsg = '';
    try {
      const rows = await tauriInvoke('list_instance_packs', {
        instanceId: instance.id,
        projectType,
      });
      if (request !== packsRequest) return;
      packs = rows;
    } catch (e) {
      if (request === packsRequest) packsMsg = String(e);
    } finally {
      if (request === packsRequest) packsBusy = false;
    }
  }

  async function addPack() {
    const open = window.__TAURI__?.dialog?.open;
    if (!open) {
      packsMsg = t('status-file-picker-unavailable');
      return;
    }
    let picked;
    try {
      picked = await open({
        multiple: true,
        title: t('packs-add-title'),
        filters: [{ name: t('filter-zip-archive'), extensions: ['zip'] }],
      });
    } catch (e) {
      packsMsg = String(e);
      return;
    }
    const paths = picked ? [].concat(picked) : [];
    if (!paths.length) return;
    // Capture the tab the user invoked Import from; the native picker can
    // outlive a section change, but the chosen archives belong to this tab.
    const projectType = packProjectType;
    packsBusy = true;
    try {
      packsMsg = '';
      for (const path of paths) {
        const name = String(path).split(/[\\/]/).pop() || String(path);
        const args = {
          instanceId: instance.id,
          projectType,
          filePath: path,
        };
        const outcome = await tauriInvoke('import_pack', args);
        if (!outcome?.requiresConfirmation) continue;
        // Minecraft2Shell: the backend refused to copy a font-bearing pack
        // until this explicit confirmation; it re-scans again on the retry.
        const fontNames = Array.isArray(outcome.fontEntries) ? outcome.fontEntries : [];
        const listed = fontNames.slice(0, 8).join(', ');
        const fonts = fontNames.length > 8 ? `${listed}, …` : listed;
        const ok = await confirmAlert({
          variant: 'warning',
          title: t('packs-fonts-confirm-title'),
          message: t('packs-fonts-confirm', {
            name,
            count: fontNames.length,
            fonts,
          }),
          confirmText: t('packs-fonts-confirm-action'),
        });
        if (!ok) {
          packsMsg = t('packs-fonts-cancelled', { name });
          continue;
        }
        const confirmed = await tauriInvoke('import_pack', {
          ...args,
          confirmFonts: true,
        });
        if (confirmed?.requiresConfirmation) {
          packsMsg = t('packs-fonts-cancelled', { name });
        }
      }
    } catch (e) {
      packsMsg = String(e);
    } finally {
      packsBusy = false;
    }
    await listPacks();
  }

  async function deletePack(p) {
    const ok = await confirmAlert({
      title: t('packs-delete-confirm-title'),
      message: t('packs-delete-confirm', { name: p.name }),
      confirmText: t('common-delete'),
    });
    if (!ok) return;
    const projectType = packProjectType;
    packsBusy = true;
    try {
      await tauriInvoke('delete_pack', {
        instanceId: instance.id,
        projectType,
        fileName: p.name,
      });
      packsMsg = '';
    } catch (e) {
      packsMsg = String(e);
    } finally {
      packsBusy = false;
    }
    await listPacks();
  }

  // ---- screenshots lightbox ----
  let lightbox = $state(null); // the open FileEntry (or null)

  function openLightbox(shot) {
    lightbox = shot;
  }

  function closeLightbox() {
    lightbox = null;
  }

  async function copyText(text, key) {
    try {
      await navigator.clipboard.writeText(text);
      toast(t(key), 'success');
    } catch (e) {
      toast(String(e), 'error');
    }
  }

  async function copyLightboxImage() {
    try {
      const uri = screenshotUris[lightbox.name];
      if (!uri) throw new Error(t('screenshots-copy-image-error'));
      const resp = await fetch(uri);
      const blob = await resp.blob();
      await navigator.clipboard.write([new ClipboardItem({ [blob.type]: blob })]);
      toast(t('screenshots-copied-image'), 'success');
    } catch (e) {
      toast(String(e), 'error');
    }
  }

  async function copyScreenshotPath() {
    await copyText(await gamePath('screenshots', lightbox.name), 'screenshots-copied-path');
  }

  async function deleteScreenshot(shot) {
    const ok = await confirmAlert({
      title: t('screenshots-delete-confirm-title'),
      message: t('screenshots-delete-confirm', { name: shot.name }),
      confirmText: t('common-delete'),
    });
    if (!ok) return;
    try {
      await tauriInvoke('delete_screenshot', {
        instanceId: instance.id,
        fileName: shot.name,
      });
      if (lightbox?.name === shot.name) lightbox = null;
      await listFiles('list_screenshots');
      toast(t('screenshots-deleted'), 'success');
    } catch (e) {
      toast(String(e), 'error');
    }
  }

  async function deleteLightbox() {
    if (lightbox) await deleteScreenshot(lightbox);
  }

  async function openFolder(target) {
    const path = typeof target === 'string' ? target : await target;
    try {
      await tauriInvoke('open_path', { path });
    } catch (e) {
      filesMsg = String(e);
      toast(String(e), 'error');
    }
  }

  // ---- log viewer ----
  let selectedLog = $state(null); // FileEntry
  let logText = $state('');
  let logTextBusy = $state(false);
  let logTextMsg = $state('');

  async function selectLog(entry) {
    selectedLog = entry;
    logTextBusy = true;
    logTextMsg = '';
    try {
      logText = await tauriInvoke('read_instance_log', {
        instanceId: instance.id,
        fileName: entry.name,
        source: entry.source || 'logs',
      });
    } catch (e) {
      logText = '';
      logTextMsg = String(e);
      toast(String(e), 'error');
    } finally {
      logTextBusy = false;
    }
  }

  async function copySelectedLog() {
    if (!selectedLog) return;
    if (!logText) await selectLog(selectedLog);
    await copyText(logText, 'logs-copied-log');
  }

  async function copyDevValue(value, message) {
    try {
      await navigator.clipboard.writeText(value);
      toast(t(message), 'success');
    } catch (e) {
      toast(String(e), 'error');
    }
  }

  async function copyRawLaunchCommand(unredacted = false) {
    if (unredacted && !window.confirm(t('dev-unredacted-warning'))) return;
    try {
      const command = await tauriInvoke('get_raw_launch_command', {
        instanceId: instance.id,
        unredacted,
      });
      await copyDevValue(command, unredacted ? 'dev-copied-command-unredacted' : 'dev-copied-command');
    } catch (e) {
      toast(String(e), 'error');
    }
  }

  // lazy per-tab loads: mods, worlds, packs, screenshots and logs fetch on
  // open. Mods is refreshed on each entry too, so external changes are not
  // hidden behind a list loaded once at mount. The loaders run untracked:
  // listMods() reads the selected row, and tracking that from the effect
  // would make a selection re-trigger the list in a loop.
  $effect(() => {
    if (section === 'mods') untrack(() => {
      listMods();
      loadModsComponents();
    });
    else if (section === 'worlds') untrack(() => listWorlds());
    else if (section === 'resourcepacks' || section === 'shaderpacks') untrack(() => listPacks());
    else if (section === 'screenshots') untrack(() => listFiles('list_screenshots'));
    else if (section === 'logs') untrack(() => listFiles('list_logs'));
    // A lightbox belongs to the screenshots tab only.
    if (section !== 'screenshots') lightbox = null;
  });

  onMount(() => {
    loadGameDirDisplay();
  });
</script>

<div class="flex h-full min-h-0 overflow-hidden">
  <!-- left navigation rail -->
  <nav
    class="flex h-full min-h-0 w-56 shrink-0 flex-col overflow-y-auto border-r border-(--border) bg-(--bg-subtle) p-3"
    aria-label={t('edit-sections-aria')}
  >
    <button
      class="mb-3 flex h-9 items-center gap-2 rounded px-2.5 text-left text-[13px] font-medium text-(--text-muted) hover:bg-(--bg-surface) hover:text-(--text-main)"
      title={t('settings-back-title')}
      onclick={onback}
    >
      <span class="w-5 shrink-0 text-center text-[15px]">←</span>
      <span class="truncate">{t('edit-back')}</span>
    </button>
    <div class="mb-3 border-b border-(--border) px-2.5 pb-3">
      <div class="truncate text-[13px] font-semibold" title={instance.name}>{instance.name}</div>
      <div class="mt-0.5 truncate text-[11px] text-(--text-muted)">
        {instance.minecraft_version} · {instance.loader_type}
      </div>
    </div>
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
  </nav>

  <!-- content column -->
  <div class="min-h-0 min-w-0 flex-1 overflow-y-auto">
    <div class="mx-auto max-w-6xl p-8">
      {#if section === 'components'}
        <VersionComponents {instance} />
      {:else if section === 'mods'}
        <h2 class="text-[16px] font-semibold">{t('edit-mods')}</h2>
        <p class="mt-1 text-[12px] text-(--text-muted)">
          {t('edit-mods-desc')}
        </p>

        {#if isVanilla}
          <div
            class="mt-4 rounded border border-amber-500/30 bg-amber-500/10 p-3"
            role="alert"
          >
            <p class="text-[12px] font-semibold text-amber-500">{t('edit-vanilla-title')}</p>
            <p class="mt-1 text-[12px] text-amber-500/90">{t('edit-vanilla-desc')}</p>
            <button
              class="mt-2 rounded border border-amber-500/40 px-3 py-1.5 text-[12px] font-medium text-amber-500 hover:bg-amber-500/20"
              onclick={() => (section = 'components')}
            >
              {t('edit-vanilla-install')}
            </button>
          </div>
        {/if}

        {#if showLiteloaderJarWarning}
          <div
            class="mt-4 rounded border border-amber-500/30 bg-amber-500/10 p-3"
            role="status"
            aria-live="polite"
          >
            <p class="text-[12px] font-semibold text-amber-500">{t('edit-liteloader-jar-title')}</p>
            <p class="mt-1 text-[12px] text-amber-500/90">{t('edit-liteloader-jar-desc')}</p>
          </div>
        {/if}

        {#if (blindMode || deafMode) && (instance.loader_type === 'Fabric' || instance.loader_type === 'Quilt') && missingKeyMods.length}
          <div
            class="mt-4 rounded border border-amber-500/30 bg-amber-500/10 p-3"
            role="status"
            aria-live="polite"
          >
            <p class="text-[12px] text-amber-400">
              <strong>{missingKeyMods.map((id) => ASSIST_LABELS[id] ?? id).join(' and ')}</strong>
              {t('edit-assist-missing', {
                mods: missingKeyMods.map((id) => ASSIST_LABELS[id] ?? id).join(' and '),
                count: missingKeyMods.length,
              })}
            </p>
            <button
              class="mt-2 rounded border border-amber-500/40 px-3 py-1.5 text-[12px] font-medium text-amber-400 hover:bg-amber-500/20 disabled:opacity-40"
              disabled={modsBusy || assistInstalling}
              onclick={installKeyMods}
            >
              {assistInstalling ? t('edit-assist-installing') : t('edit-assist-install')}
            </button>
          </div>
        {/if}

        <!-- Prism-style filter bar -->
        <div class="mt-6 flex flex-wrap items-center gap-2">
          <span class="text-[11px] font-semibold uppercase tracking-wide text-(--text-muted)">
            {t('edit-mods-installed', { count: mods.length })}
          </span>
          <input
            class="h-9 min-w-0 flex-1 rounded border border-(--border) bg-(--bg-subtle) px-2.5 text-[12px] outline-none placeholder:text-(--text-muted) focus:border-(--accent)"
            placeholder={t('edit-filter-mods')}
            bind:value={modsQuery}
            aria-label={t('edit-filter-mods')}
          />
          <label
            class="flex h-9 shrink-0 cursor-pointer items-center gap-1.5 rounded border border-(--border) bg-(--bg-subtle) px-2.5 text-[11px] text-(--text-muted) hover:text-(--text-main)"
          >
            <input
              type="checkbox"
              class="h-3.5 w-3.5 accent-(--accent)"
              bind:checked={showIncompatible}
            />
            {t('edit-show-incompatible')}
          </label>
          <button
            class="h-9 shrink-0 rounded border border-(--border) px-2.5 text-[12px] text-(--text-muted) hover:bg-(--bg-subtle) hover:text-(--text-main) disabled:opacity-40"
            disabled={modsBusy}
            onclick={listMods}
          >
            ↻ {t('common-refresh')}
          </button>
        </div>

        <div class="mt-3 flex items-start gap-4">
          <div class="min-w-0 flex-1 overflow-x-auto rounded border border-(--border) bg-(--bg-subtle)">
            <table class="w-full text-[12px]">
              <thead>
                <tr class="border-b border-(--border) text-left text-[10px] font-semibold uppercase tracking-wide text-(--text-muted)">
                  <th
                    class="w-10 px-2 py-2"
                    aria-sort={sortKey === 'enabled' ? (sortDir === 'asc' ? 'ascending' : 'descending') : 'none'}
                  >
                    <button class="hover:text-(--text-main)" onclick={() => toggleSort('enabled')}>
                      {t('edit-sort-enabled')}{sortKey === 'enabled' ? (sortDir === 'asc' ? ' ▲' : ' ▼') : ''}
                    </button>
                  </th>
                  <th
                    class="min-w-40 px-2 py-2"
                    aria-sort={sortKey === 'name' ? (sortDir === 'asc' ? 'ascending' : 'descending') : 'none'}
                  >
                    <button class="hover:text-(--text-main)" onclick={() => toggleSort('name')}>
                      {t('edit-sort-name')}{sortKey === 'name' ? (sortDir === 'asc' ? ' ▲' : ' ▼') : ''}
                    </button>
                  </th>
                  <th
                    class="w-28 px-2 py-2"
                    aria-sort={sortKey === 'version' ? (sortDir === 'asc' ? 'ascending' : 'descending') : 'none'}
                  >
                    <button class="hover:text-(--text-main)" onclick={() => toggleSort('version')}>
                      {t('edit-sort-version')}{sortKey === 'version' ? (sortDir === 'asc' ? ' ▲' : ' ▼') : ''}
                    </button>
                  </th>
                  <th
                    class="w-20 px-2 py-2 text-right"
                    aria-sort={sortKey === 'size' ? (sortDir === 'asc' ? 'ascending' : 'descending') : 'none'}
                  >
                    <button class="hover:text-(--text-main)" onclick={() => toggleSort('size')}>
                      {t('edit-sort-size')}{sortKey === 'size' ? (sortDir === 'asc' ? ' ▲' : ' ▼') : ''}
                    </button>
                  </th>
                  <th
                    class="w-28 px-2 py-2"
                    aria-sort={sortKey === 'modified' ? (sortDir === 'asc' ? 'ascending' : 'descending') : 'none'}
                  >
                    <button class="hover:text-(--text-main)" onclick={() => toggleSort('modified')}>
                      {t('edit-sort-modified')}{sortKey === 'modified' ? (sortDir === 'asc' ? ' ▲' : ' ▼') : ''}
                    </button>
                  </th>
                  <th class="w-28 px-2 py-2">{t('security-section').split(' ')[0] ?? 'Security'}</th>
                  <th class="w-9 px-2 py-2"><span class="sr-only">{t('common-delete')}</span></th>
                </tr>
              </thead>
              <tbody>
                {#each visibleMods() as mod (mod.filename)}
                  {@const sec = modSecurity(mod)}
                  <tr
                    role="button"
                    tabindex="0"
                    aria-pressed={selectedMod?.filename === mod.filename ? 'true' : 'false'}
                    class="cursor-pointer border-b border-(--border) last:border-b-0 {selectedMod?.filename ===
                    mod.filename
                      ? 'bg-(--brand-tint)'
                      : 'hover:bg-(--bg-canvas)'} {mod.is_enabled ? '' : 'opacity-60'}"
                    onclick={() => (selectedMod = mod)}
                    onkeydown={(e) => {
                      if (e.key === 'Enter' || e.key === ' ') {
                        e.preventDefault();
                        selectedMod = mod;
                      }
                    }}
                  >
                    <td class="px-2 py-2">
                      <input
                        type="checkbox"
                        class="h-3.5 w-3.5 accent-(--accent)"
                        checked={mod.is_enabled}
                        disabled={modsBusy}
                        aria-label={mod.is_enabled ? t('edit-disable') : t('edit-enable')}
                        onclick={(e) => {
                          e.stopPropagation();
                          toggleMod(mod);
                        }}
                        onkeydown={(e) => e.stopPropagation()}
                      />
                    </td>
                    <td class="min-w-0 px-2 py-2">
                      <div class="flex items-center gap-1.5">
                        <span class="truncate font-semibold">{mod.name}</span>
                        {#if findItemUpdate('mods', mod.filename, mod.sha1)}
                          <button
                            type="button"
                            class="shrink-0 rounded bg-(--brand-tint) px-1.5 py-0.5 text-[9px] font-semibold uppercase tracking-wide text-(--accent) hover:underline"
                            onclick={(e) => {
                              e.stopPropagation();
                              updateModalFolder = 'mods';
                            }}
                            onkeydown={(e) => e.stopPropagation()}
                          >{t('content-update-badge')}</button>
                        {/if}
                        {#if modIsIncompatible(mod)}
                          <span
                            class="shrink-0 rounded bg-amber-500/15 px-1.5 py-0.5 text-[9px] font-semibold uppercase tracking-wide text-amber-500"
                          >{t('edit-mod-incompatible-badge')}</span>
                        {/if}
                      </div>
                      <div class="truncate text-[10px] text-(--text-muted)" title={mod.filename}>
                        {mod.filename}
                      </div>
                    </td>
                    <td class="truncate px-2 py-2 text-(--text-muted)">{mod.version || '—'}</td>
                    <td class="px-2 py-2 text-right tabular-nums text-(--text-muted)">{fmtSize(mod.file_size)}</td>
                    <td class="px-2 py-2 text-(--text-muted)">{fmtTime(mod.modified) || '—'}</td>
                    <td class="px-2 py-2">
                      <SecurityBadge
                        status={sec?.status ?? 'not_checked'}
                        reason={sec?.reason ?? ''}
                        modgradeUrl={sec?.modgrade_url ?? 'https://modgrade.com'}
                        modrinthVerified={sec?.modrinth_verified ?? false}
                        compact={true}
                      />
                    </td>
                    <td class="px-2 py-2">
                      <button
                        class="rounded px-1.5 py-0.5 text-rose-400 hover:bg-rose-500/10 disabled:opacity-40"
                        title={t('edit-delete-mod', { name: mod.name })}
                        aria-label={t('edit-delete-mod', { name: mod.name })}
                        disabled={modsBusy}
                        onclick={(e) => {
                          e.stopPropagation();
                          deleteMod(mod);
                        }}
                      >
                        ✕
                      </button>
                    </td>
                  </tr>
                {:else}
                  <tr>
                    <td colspan="6" class="px-3 py-3 text-(--text-muted)">
                      {#if modsBusy}
                        {t('edit-mods-loading')}
                      {:else if mods.length}
                        {t('edit-mods-no-match')}
                      {:else}
                        {t('edit-mods-empty')}
                      {/if}
                    </td>
                  </tr>
                {/each}
              </tbody>
            </table>
          </div>

          <!-- right action rail (Prism grammar): selection drives it -->
          <aside class="sticky top-0 w-72 shrink-0 rounded border border-(--border) bg-(--bg-subtle) p-4 text-[12px]">
            {#if selectedMod}
              <div class="flex items-start justify-between gap-2">
                <h3 class="min-w-0 break-words font-semibold">{selectedMod.name}</h3>
                <span
                  class="shrink-0 rounded px-1.5 py-0.5 text-[9px] font-semibold uppercase tracking-wide {selectedMod.is_enabled
                    ? 'bg-green-500/15 text-green-500'
                    : 'bg-(--bg-canvas) text-(--text-muted)'}"
                >
                  {selectedMod.is_enabled ? t('edit-mod-enabled') : t('edit-mod-disabled')}
                </span>
              </div>
              <p class="mt-2 text-[11px] leading-relaxed text-(--text-muted)">
                {selectedMod.description || t('edit-mod-description-empty')}
              </p>
              <dl class="mt-3 space-y-1 text-[11px]">
                <div class="flex gap-2">
                  <dt class="w-20 shrink-0 text-(--text-muted)">{t('edit-sort-version')}</dt>
                  <dd class="min-w-0 break-words">{selectedMod.version || '—'}</dd>
                </div>
                <div class="flex gap-2">
                  <dt class="w-20 shrink-0 text-(--text-muted)">{t('edit-sort-size')}</dt>
                  <dd>{fmtSize(selectedMod.file_size)}</dd>
                </div>
                <div class="flex gap-2">
                  <dt class="w-20 shrink-0 text-(--text-muted)">{t('edit-sort-modified')}</dt>
                  <dd>{fmtTime(selectedMod.modified) || '—'}</dd>
                </div>
                <div class="flex gap-2">
                  <dt class="w-20 shrink-0 text-(--text-muted)">{t('edit-mod-mc-version')}</dt>
                  <dd>{selectedMod.mc_version || '—'}</dd>
                </div>
                <div class="flex gap-2">
                  <dt class="w-20 shrink-0 text-(--text-muted)">{t('edit-mod-filename')}</dt>
                  <dd class="min-w-0 break-all">{selectedMod.filename}</dd>
                </div>
              </dl>
              {#if modIsIncompatible(selectedMod)}
                <p class="mt-2 rounded border border-amber-500/30 bg-amber-500/10 p-2 text-[11px] text-amber-500">
                  {t('edit-mod-incompatible-version', { version: instance.minecraft_version })}
                </p>
              {/if}
              <div class="mt-3 flex gap-2">
                <button
                  class="flex-1 rounded border border-(--border) px-2.5 py-1.5 text-[11px] font-medium text-(--text-muted) hover:bg-(--bg-canvas) hover:text-(--text-main) disabled:opacity-40"
                  disabled={modsBusy}
                  onclick={() => (selectedMod.is_enabled ? disableSelected() : enableSelected())}
                >
                  {selectedMod.is_enabled ? t('edit-disable') : t('edit-enable')}
                </button>
                <button
                  class="rounded px-2.5 py-1.5 text-[11px] text-rose-400 hover:bg-rose-500/10 disabled:opacity-40"
                  disabled={modsBusy}
                  onclick={deleteSelected}
                >
                  {t('common-delete')}
                </button>
              </div>
            {:else}
              <h3 class="font-semibold">{t('edit-mod-details')}</h3>
              <p class="mt-2 text-[11px] leading-relaxed text-(--text-muted)">{t('edit-select-mod-hint')}</p>
            {/if}

            <div class="mt-4 flex flex-col gap-2 border-t border-(--border) pt-3">
              <button
                class="rounded bg-(--accent) px-3 py-1.5 text-[12px] font-medium text-(--on-accent) hover:bg-(--accent-hover) disabled:opacity-40"
                disabled={modsBusy}
                onclick={addMod}
              >
                ＋ {t('edit-add-mod')}
              </button>
              <button
                class="rounded border border-(--border) px-3 py-1.5 text-[12px] font-medium text-(--text-muted) hover:bg-(--bg-canvas) hover:text-(--text-main) disabled:opacity-40"
                disabled={!canDownloadMods}
                title={canDownloadMods ? t('edit-get-more-mods-title') : t('edit-download-mods-vanilla')}
                onclick={openDownloadMods}
              >
                ⤓ {t('edit-get-more-mods')}
              </button>
              <button
                class="rounded border border-(--border) px-3 py-1.5 text-[12px] font-medium text-(--text-muted) hover:bg-(--bg-canvas) hover:text-(--text-main) disabled:opacity-40"
                disabled={isVanilla || modsBusy || updateBusyFolder === 'mods'}
                title={isVanilla ? t('content-update-unavailable-vanilla') : t('content-update-check')}
                onclick={() => checkUpdatesFor('mods')}
              >
                {updateBusyFolder === 'mods' ? t('content-update-checking') : t('content-update-check')}
              </button>
              {#if updateCount('mods') > 0}
                <button
                  class="rounded bg-(--brand-tint) px-3 py-1.5 text-[12px] font-medium text-(--accent) hover:underline"
                  onclick={() => (updateModalFolder = 'mods')}
                >
                  {t('content-update-review', { count: updateCount('mods') })}
                </button>
              {/if}
              <button
                class="rounded border border-(--border) px-3 py-1.5 text-[12px] font-medium text-(--text-muted) hover:bg-(--bg-canvas) hover:text-(--text-main) disabled:opacity-40"
                disabled={scanBusy || modgradeBusy || !storage}
                onclick={scanSafetyMods}
              >
                {scanBusy ? t('security-scanning') : t('security-scan-safety')}
              </button>
              <button
                class="rounded border border-(--border) px-3 py-1.5 text-[12px] font-medium text-(--text-muted) hover:bg-(--bg-canvas) hover:text-(--text-main) disabled:opacity-40"
                disabled={modgradeBusy || scanBusy || !storage}
                title={t('security-modgrade-lookup-title')}
                onclick={lookupModgradeMods}
              >
                {modgradeBusy ? t('security-modgrade-looking-up') : t('security-modgrade-lookup')}
              </button>
              <button
                class="rounded px-2.5 py-1.5 text-[11px] text-(--text-muted) hover:bg-(--bg-canvas) hover:text-(--text-main) disabled:opacity-40"
                disabled={!storage}
                title={storage ? t('edit-open-mods-title') : t('common-unknown')}
                onclick={() => openGameFolder('mods')}
              >
                <Twemoji emoji="📂" /> {t('edit-open-mods')}
              </button>
              <button
                class="rounded border border-(--border) px-3 py-1.5 text-[12px] font-medium text-(--text-muted) hover:bg-(--bg-canvas) hover:text-(--text-main) disabled:opacity-40"
                disabled={materializingMods || modsBusy || scanBusy}
                title={t('edit-copy-mods-title')}
                onclick={copyModsAsRealFiles}
              >
                {materializingMods ? t('edit-copy-mods-busy') : t('edit-copy-mods')}
              </button>
              <button
                class="rounded px-2.5 py-1.5 text-[11px] text-(--text-muted) hover:bg-(--bg-canvas) hover:text-(--text-main)"
                title={t('edit-view-configs-title')}
                onclick={viewConfigs}
              >
                {t('edit-view-configs')}
              </button>
            </div>
          </aside>
        </div>
        {#if modsMsg}
          <p role="alert" class="mt-2 text-[12px] text-rose-400">{modsMsg}</p>
        {/if}
      {:else if section === 'worlds'}
        <h2 class="text-[16px] font-semibold">{t('edit-worlds-title')}</h2>
        <p class="mt-1 text-[12px] text-(--text-muted)">
          {t('edit-worlds-desc')}
        </p>

        <div class="mt-6 flex items-center justify-between">
          <span class="text-[11px] font-semibold uppercase tracking-wide text-(--text-muted)">{t('worlds-installed', { count: worlds.length })}</span>
          <div class="flex items-center gap-2">
            <button class="rounded border border-(--border) px-2.5 py-1 text-[11px] text-(--text-muted) hover:bg-(--bg-subtle) hover:text-(--text-main)" onclick={() => (worldsBrowserOpen = true)}>{t('worlds-browse-curseforge')}</button>
            <button class="text-[12px] text-(--text-muted) hover:text-(--text-main) disabled:opacity-40" disabled={worldsBusy} onclick={listWorlds}>
              ↻ {t('common-refresh')}
            </button>
          </div>
        </div>
        {#if worldsMsg}
          <p class="mt-2 text-[11px] text-(--text-muted)">{worldsMsg}</p>
        {/if}

        <table class="mt-2 w-full overflow-hidden rounded border border-(--border) bg-(--bg-subtle) text-[12px]">
          <thead>
            <tr class="border-b border-(--border) text-left text-[10px] font-semibold uppercase tracking-wide text-(--text-muted)">
              <th class="px-3 py-2">{t('edit-sort-name')}</th>
              <th class="w-20 px-2 py-2 text-right">{t('edit-sort-size')}</th>
              <th class="w-32 px-2 py-2">{t('edit-sort-modified')}</th>
              <th class="w-36 px-2 py-2"><span class="sr-only">{t('edit-mod-actions')}</span></th>
            </tr>
          </thead>
          <tbody>
            {#each worlds as w (w.name)}
              <tr class="border-b border-(--border) last:border-b-0 hover:bg-(--bg-canvas)">
                <td class="min-w-0 px-3 py-2">
                  <div class="truncate" title={w.name}>{w.name}</div>
                </td>
                <td class="px-2 py-2 text-right tabular-nums text-(--text-muted)">{fmtSize(w.size)}</td>
                <td class="px-2 py-2 text-(--text-muted)">{fmtTime(w.modified)}</td>
                <td class="whitespace-nowrap px-2 py-2 text-right">
                  <button
                    class="rounded px-2 py-1 text-[11px] font-medium text-(--accent) hover:bg-(--brand-tint) disabled:opacity-40"
                    title={t('worlds-launch-title', { name: w.name })}
                    disabled={worldsBusy}
                    onclick={() => launchWorld(w)}
                  >
                    ▶ {t('worlds-launch')}
                  </button>
                  <button
                    class="rounded px-2 py-1 text-[11px] text-(--text-muted) hover:bg-(--bg-canvas) hover:text-(--text-main) disabled:opacity-40"
                    title={t('worlds-backup-title', { name: w.name })}
                    disabled={worldsBusy}
                    onclick={() => backupWorld(w)}
                  >
                    {t('worlds-backup')}
                  </button>
                </td>
              </tr>
            {:else}
              <tr>
                <td colspan="4" class="px-3 py-3 text-(--text-muted)">
                  {#if worldsBusy}
                    {t('worlds-loading')}
                  {:else}
                    {t('worlds-empty')}
                  {/if}
                </td>
              </tr>
            {/each}
          </tbody>
        </table>

        <div class="mt-6 flex items-center justify-between">
          <span class="text-[11px] font-semibold uppercase tracking-wide text-(--text-muted)">{t('worlds-backups', { count: worldBackups.length })}</span>
          <button
            class="text-[12px] text-(--text-muted) hover:text-(--text-main) disabled:opacity-40"
            title={storage ? t('worlds-open-backups-title') : t('common-unknown')}
            disabled={!storage}
            onclick={() => openFolder(backupsPath())}
          >
            <Twemoji emoji="📂" /> {t('worlds-open-backups')}
          </button>
        </div>
        <table class="mt-2 w-full overflow-hidden rounded border border-(--border) bg-(--bg-subtle) text-[12px]">
          <thead>
            <tr class="border-b border-(--border) text-left text-[10px] font-semibold uppercase tracking-wide text-(--text-muted)">
              <th class="px-3 py-2">{t('edit-sort-name')}</th>
              <th class="w-20 px-2 py-2 text-right">{t('edit-sort-size')}</th>
              <th class="w-32 px-2 py-2">{t('edit-sort-modified')}</th>
              <th class="w-24 px-2 py-2"><span class="sr-only">{t('edit-mod-actions')}</span></th>
            </tr>
          </thead>
          <tbody>
            {#each worldBackups as b (b.name)}
              <tr class="border-b border-(--border) last:border-b-0 hover:bg-(--bg-canvas)">
                <td class="min-w-0 px-3 py-2">
                  <div class="truncate" title={b.name}>{b.name}</div>
                </td>
                <td class="px-2 py-2 text-right tabular-nums text-(--text-muted)">{fmtSize(b.size)}</td>
                <td class="px-2 py-2 text-(--text-muted)">{fmtTime(b.modified)}</td>
                <td class="px-2 py-2 text-right">
                  <button
                    class="rounded px-2 py-1 text-[11px] font-medium text-(--accent) hover:bg-(--brand-tint) disabled:opacity-40"
                    title={t('worlds-restore-title', { name: b.name })}
                    disabled={worldsBusy}
                    onclick={() => restoreWorldBackup(b)}
                  >
                    {t('common-restore')}
                  </button>
                </td>
              </tr>
            {:else}
              <tr>
                <td colspan="4" class="px-3 py-3 text-(--text-muted)">
                  {#if worldsBusy}
                    {t('worlds-loading')}
                  {:else}
                    {t('worlds-backups-empty')}
                  {/if}
                </td>
              </tr>
            {/each}
          </tbody>
        </table>
        {#if worldsMsg}
          <p class="mt-2 text-[12px] text-rose-400">{worldsMsg}</p>
        {/if}
      {:else if section === 'resourcepacks' || section === 'shaderpacks'}
        <h2 class="text-[16px] font-semibold">
          {t(section === 'shaderpacks' ? 'edit-shaderpacks-title' : 'edit-resourcepacks-title')}
        </h2>
        <p class="mt-1 text-[12px] text-(--text-muted)">
          {t(section === 'shaderpacks' ? 'edit-shaderpacks-desc' : 'edit-resourcepacks-desc')}
        </p>

        <div class="mt-6 flex items-center justify-between">
          <span class="text-[11px] font-semibold uppercase tracking-wide text-(--text-muted)">{t('packs-installed', { count: packs.length })}</span>
          <button class="text-[12px] text-(--text-muted) hover:text-(--text-main) disabled:opacity-40" disabled={packsBusy} onclick={listPacks}>
            ↻ {t('common-refresh')}
          </button>
        </div>
        <button
          class="mt-2 w-full rounded border border-(--border) bg-(--bg-subtle) px-3 py-2 text-[12px] text-(--text-muted) hover:bg-(--bg-canvas) hover:text-(--text-main)"
          title={t('packs-browse-title')}
          onclick={() => {
            packBrowseOpen = true;
          }}
        >
          ⤓ {t(section === 'shaderpacks' ? 'packs-browse-shaders' : 'packs-browse-packs')}
        </button>
        <table class="mt-3 w-full overflow-hidden rounded border border-(--border) bg-(--bg-subtle) text-[12px]">
          <thead>
            <tr class="border-b border-(--border) text-left text-[10px] font-semibold uppercase tracking-wide text-(--text-muted)">
              <th class="px-3 py-2">{t('edit-sort-name')}</th>
              <th class="w-20 px-2 py-2 text-right">{t('edit-sort-size')}</th>
              <th class="w-32 px-2 py-2">{t('edit-sort-modified')}</th>
              <th class="w-24 px-2 py-2">Security</th>
              <th class="w-9 px-2 py-2"><span class="sr-only">{t('common-delete')}</span></th>
            </tr>
          </thead>
          <tbody>
            {#each visiblePacks as p (p.name)}
              {@const sec = packSecurity(p)}
              <tr class="border-b border-(--border) last:border-b-0 hover:bg-(--bg-canvas)">
                <td class="min-w-0 px-3 py-2">
                  <div class="flex items-center gap-1.5">
                    <span class="truncate" title={p.name}>{p.name}</span>
                    {#if findItemUpdate(packKind, p.name, p.sha1)}
                      <button
                        type="button"
                        class="shrink-0 rounded bg-(--brand-tint) px-1.5 py-0.5 text-[9px] font-semibold uppercase tracking-wide text-(--accent) hover:underline"
                        onclick={() => (updateModalFolder = packKind)}
                      >{t('content-update-badge')}</button>
                    {/if}
                  </div>
                </td>
                <td class="px-2 py-2 text-right tabular-nums text-(--text-muted)">{fmtSize(p.size)}</td>
                <td class="px-2 py-2 text-(--text-muted)">{fmtTime(p.modified)}</td>
                <td class="px-2 py-2">
                  <SecurityBadge status={sec?.status ?? 'not_checked'} reason={sec?.reason ?? ''} modgradeUrl={sec?.modgrade_url ?? 'https://modgrade.com'} modrinthVerified={sec?.modrinth_verified ?? false} compact={true} />
                </td>
                <td class="px-2 py-2">
                  <button
                    class="rounded px-1.5 py-0.5 text-rose-400 hover:bg-rose-500/10 disabled:opacity-40"
                    title={t('packs-delete-title', { name: p.name })}
                    aria-label={t('packs-delete-title', { name: p.name })}
                    disabled={packsBusy}
                    onclick={() => deletePack(p)}
                  >
                    ✕
                  </button>
                </td>
              </tr>
            {:else}
              <tr>
                <td colspan="5" class="px-3 py-3 text-(--text-muted)">
                  {#if packsBusy || packsKind !== packKind}
                    {t('packs-loading')}
                  {:else}
                    {t('packs-empty')}
                  {/if}
                </td>
              </tr>
            {/each}
          </tbody>
        </table>
        {#if packsMsg}
          <p class="mt-2 text-[12px] text-rose-400">{packsMsg}</p>
        {/if}
        <div class="mt-3 flex flex-wrap items-center gap-2">
          <button
            class="rounded bg-(--accent) px-3 py-1.5 text-[12px] font-medium text-(--on-accent) hover:bg-(--accent-hover) disabled:opacity-40"
            disabled={packsBusy}
            onclick={addPack}
          >
            ＋ {t('packs-add')}
          </button>
          <button
            class="rounded border border-(--border) px-3 py-1.5 text-[12px] font-medium text-(--text-muted) hover:bg-(--bg-subtle) hover:text-(--text-main) disabled:opacity-40"
            disabled={packsBusy || updateBusyFolder === packKind}
            onclick={() => checkUpdatesFor(packKind)}
          >
            {updateBusyFolder === packKind ? t('content-update-checking') : t('content-update-check')}
          </button>
          {#if updateCount(packKind) > 0}
            <button
              class="rounded bg-(--brand-tint) px-3 py-1.5 text-[12px] font-medium text-(--accent) hover:underline"
              onclick={() => (updateModalFolder = packKind)}
            >
              {t('content-update-review', { count: updateCount(packKind) })}
            </button>
          {/if}
          <button
            class="rounded border border-(--border) px-3 py-1.5 text-[12px] font-medium text-(--text-muted) hover:bg-(--bg-subtle) hover:text-(--text-main) disabled:opacity-40"
            disabled={scanBusy || modgradeBusy || !storage}
            onclick={scanSafetyPacks}
          >
            {scanBusy ? t('security-scanning') : t('security-scan-safety')}
          </button>
          <button
            class="rounded border border-(--border) px-3 py-1.5 text-[12px] font-medium text-(--text-muted) hover:bg-(--bg-subtle) hover:text-(--text-main) disabled:opacity-40"
            disabled={modgradeBusy || scanBusy || !storage}
            title={t('security-modgrade-lookup-title')}
            onclick={lookupModgradePacks}
          >
            {modgradeBusy ? t('security-modgrade-looking-up') : t('security-modgrade-lookup')}
          </button>
          <button
            class="rounded px-2.5 py-1.5 text-[12px] text-(--text-muted) hover:bg-(--bg-subtle) hover:text-(--text-main) disabled:opacity-40"
            disabled={!storage}
            title={storage ? (section === 'shaderpacks' ? t('packs-open-shaders-title') : t('packs-open-packs-title')) : t('common-unknown')}
            onclick={() => openGameFolder(packKind)}
          >
            <Twemoji emoji="📂" /> {t(section === 'shaderpacks' ? 'packs-open-shaders' : 'packs-open-packs')}
          </button>
        </div>
      {:else if section === 'screenshots'}
        <div class="flex items-start justify-between gap-3">
          <div>
            <h2 class="text-[16px] font-semibold">{t('edit-screenshots-title')}</h2>
            <p class="mt-1 text-[12px] text-(--text-muted)">
              {t('edit-screenshots-desc')}
            </p>
          </div>
          <button
            class="shrink-0 rounded px-2.5 py-1.5 text-[12px] text-(--text-muted) hover:bg-(--bg-subtle) hover:text-(--text-main) disabled:opacity-40"
            disabled={filesBusy}
            title={t('common-refresh')}
            onclick={() => listFiles('list_screenshots')}
          >
            ↻ {t('common-refresh')}
          </button>
        </div>

        <div class="mt-6 grid grid-cols-2 gap-3 sm:grid-cols-3">
          {#each screenshots as shot (shot.name)}
            <div
              class="group relative overflow-hidden rounded border border-(--border) bg-(--bg-subtle) hover:border-(--accent)"
              role="button"
              tabindex="0"
              title="{shot.name} · {fmtSize(shot.size)} · {fmtTime(shot.modified)}"
              onclick={() => openLightbox(shot)}
              onkeydown={(e) => {
                if (e.key === 'Enter' || e.key === ' ') {
                  e.preventDefault();
                  openLightbox(shot);
                }
              }}
            >
              {#if screenshotUris[shot.name]}
                <img
                  src={screenshotUris[shot.name]}
                  alt={shot.name}
                  loading="lazy"
                  class="aspect-video w-full object-contain"
                />
              {:else}
                <div class="flex aspect-video w-full items-center justify-center px-2 text-center text-[11px] text-(--text-muted)">
                  {t('screenshots-preview-unavailable')}
                </div>
              {/if}
              <div class="truncate px-2 py-1.5 text-[11px] text-(--text-muted)" title={shot.name}>
                {shot.name}
              </div>
              <div class="flex items-center gap-1 border-t border-(--border) px-1.5 py-1">
                <button
                  class="rounded px-1.5 py-0.5 text-[10px] text-(--text-muted) hover:bg-(--bg-canvas) hover:text-(--text-main)"
                  title={t('screenshots-copy-path')}
                  onclick={async (e) => {
                    e.stopPropagation();
                    await copyText(await gamePath('screenshots', shot.name), 'screenshots-copied-path');
                  }}>{t('screenshots-copy-path')}</button
                >
                <button
                  class="rounded px-1.5 py-0.5 text-[10px] text-(--text-muted) hover:bg-(--bg-canvas) hover:text-(--text-main)"
                  title={t('screenshots-open-folder')}
                  onclick={(e) => {
                    e.stopPropagation();
                    openGameFolder('screenshots', shot.name);
                  }}>{t('common-open')}</button
                >
                <button
                  class="ml-auto rounded px-1.5 py-0.5 text-[10px] text-rose-400 hover:bg-rose-500/10"
                  title={t('common-delete')}
                  onclick={async (e) => {
                    e.stopPropagation();
                    await deleteScreenshot(shot);
                  }}>{t('common-delete')}</button
                >
              </div>
            </div>
          {:else}
            <p class="col-span-full rounded border border-(--border) bg-(--bg-subtle) p-4 text-[12px] text-(--text-muted)">
              {#if filesBusy}
                {t('edit-screenshots-loading')}
              {:else}
                {t('edit-screenshots-empty')}
              {/if}
            </p>
          {/each}
        </div>
        {#if filesMsg}
          <p class="mt-2 text-[12px] text-rose-400">{filesMsg}</p>
        {/if}
        <button
          class="mt-3 rounded px-2.5 py-1.5 text-[12px] text-(--text-muted) hover:bg-(--bg-subtle) hover:text-(--text-main)"
          title={t('edit-open-screenshots-title')}
          onclick={() => openGameFolder('screenshots')}
        >
          <Twemoji emoji="📂" /> {t('edit-open-screenshots')}
        </button>
      {:else if section === 'logs'}
        <div class="flex items-start justify-between gap-3">
          <div>
            <h2 class="text-[16px] font-semibold">{t('edit-logs-title')}</h2>
            <p class="mt-1 text-[12px] text-(--text-muted)">
              {t('edit-logs-desc')}
            </p>
          </div>
          <button
            class="shrink-0 rounded px-2.5 py-1.5 text-[12px] text-(--text-muted) hover:bg-(--bg-subtle) hover:text-(--text-main) disabled:opacity-40"
            disabled={filesBusy}
            title={t('common-refresh')}
            onclick={() => listFiles('list_logs')}
          >
            ↻ {t('common-refresh')}
          </button>
        </div>

        <div class="mt-6 grid gap-4 lg:grid-cols-[minmax(0,1fr)_minmax(0,1.2fr)]">
          <table class="w-full overflow-hidden rounded border border-(--border) bg-(--bg-subtle) text-[12px]">
            <thead>
              <tr class="border-b border-(--border) text-left text-[10px] font-semibold uppercase tracking-wide text-(--text-muted)">
                <th class="px-3 py-2">{t('edit-sort-name')}</th>
                <th class="w-20 px-2 py-2 text-right">{t('edit-sort-size')}</th>
                <th class="w-32 px-2 py-2">{t('edit-sort-modified')}</th>
                <th class="w-16 px-2 py-2"><span class="sr-only">{t('common-open')}</span></th>
              </tr>
            </thead>
            <tbody>
              {#each logs as log (log.source + '/' + log.name)}
                <tr
                  class="cursor-pointer border-b border-(--border) last:border-b-0 {selectedLog?.name ===
                  log.name && selectedLog?.source === log.source
                    ? 'bg-(--accent)/10'
                    : 'hover:bg-(--bg-canvas)'}"
                  onclick={() => selectLog(log)}
                  onkeydown={(e) => {
                    if (e.key === 'Enter' || e.key === ' ') {
                      e.preventDefault();
                      selectLog(log);
                    }
                  }}
                  role="button"
                  tabindex="0"
                >
                  <td class="min-w-0 px-3 py-2">
                    <div class="truncate" title={log.name}>{log.name}</div>
                    <div class="text-[10px] text-(--text-muted)">{log.source || 'logs'}</div>
                  </td>
                  <td class="px-2 py-2 text-right tabular-nums text-(--text-muted)">{fmtSize(log.size)}</td>
                  <td class="px-2 py-2 text-(--text-muted)">{fmtTime(log.modified)}</td>
                  <td class="px-2 py-2 text-right">
                    <button
                      class="rounded px-2 py-1 text-[11px] text-(--text-muted) hover:bg-(--bg-canvas) hover:text-(--text-main)"
                      title={t('edit-open-log-title')}
                      onclick={(e) => {
                        e.stopPropagation();
                        openGameFolder(log.source || 'logs', log.name);
                      }}
                    >
                      {t('common-open')}
                    </button>
                  </td>
                </tr>
              {:else}
                <tr>
                  <td colspan="4" class="px-3 py-3 text-(--text-muted)">
                    {#if filesBusy}
                      {t('edit-logs-loading')}
                    {:else}
                      {t('edit-logs-empty')}
                    {/if}
                  </td>
                </tr>
              {/each}
            </tbody>
          </table>

          <div class="min-w-0 rounded border border-(--border) bg-(--bg-subtle) p-3">
            {#if selectedLog}
              <div class="flex items-center justify-between gap-2">
                <span class="truncate text-[12px] font-medium" title={selectedLog.name}>{selectedLog.name}</span>
                <button
                  class="shrink-0 rounded px-2 py-1 text-[11px] text-(--text-muted) hover:bg-(--bg-canvas) hover:text-(--text-main)"
                  disabled={logTextBusy}
                  onclick={copySelectedLog}>{t('logs-copy-log')}</button
                >
              </div>
              {#if logTextMsg}
                <p role="alert" class="mt-1 text-[11px] text-rose-400">{logTextMsg}</p>
              {/if}
              <pre
                class="mt-2 max-h-72 overflow-auto whitespace-pre-wrap break-all rounded bg-(--bg-canvas) p-2 font-mono text-[11px] leading-5">{#if logTextBusy}{t('edit-logs-loading')}{:else}{logText || t('logs-empty-content')}{/if}</pre>
            {:else}
              <p class="text-[12px] text-(--text-muted)">{t('logs-select-hint')}</p>
            {/if}
          </div>
        </div>
        {#if filesMsg}
          <p class="mt-2 text-[12px] text-rose-400">{filesMsg}</p>
        {/if}
        <div class="mt-3 flex items-center gap-2">
          <button
            class="rounded bg-(--accent) px-3 py-1.5 text-[12px] font-medium text-(--on-accent) hover:bg-(--accent-hover)"
            onclick={() => onopenconsole?.()}
          >
            ▤ {t('edit-open-console')}
          </button>
          <button
            class="rounded px-2.5 py-1.5 text-[12px] text-(--text-muted) hover:bg-(--bg-subtle) hover:text-(--text-main)"
            title={t('edit-open-logs-title')}
            onclick={() => openGameFolder('logs')}
          >
            <Twemoji emoji="📂" /> {t('edit-open-logs')}
          </button>
          <button
            class="rounded px-2.5 py-1.5 text-[12px] text-(--text-muted) hover:bg-(--bg-subtle) hover:text-(--text-main)"
            title={t('edit-open-crash-reports-title')}
            onclick={() => openGameFolder('crash-reports')}
          >
            <Twemoji emoji="📂" /> {t('edit-open-crash-reports')}
          </button>
        </div>
      {:else}
        <h2 class="text-[16px] font-semibold">{t('edit-settings-title')}</h2>
        <p class="mt-1 text-[12px] text-(--text-muted)">{t('edit-settings-desc')}</p>

        <div class="mt-6 rounded border border-(--border) bg-(--bg-subtle) p-4 text-[12px]">
          <div class="font-medium">{t('edit-name')}</div>
          <p class="mt-1 text-[11px] text-(--text-muted)">
            {t('edit-name-desc')}
          </p>
          <div class="mt-3 flex items-center gap-2">
            <input
              class="h-8 min-w-0 flex-1 rounded border border-(--border) bg-(--bg-2) px-2.5 text-(--step-body) text-(--fg-1) outline-none focus:border-(--accent-1)"
              bind:value={draftName}
              aria-label={t('edit-name')}
              onkeydown={(e) => {
                if (e.key === 'Enter') commitNameEdit();
              }}
            />
            <button
              type="button"
              class="rounded bg-(--accent-1) px-3 py-1.5 font-medium text-(--on-accent) hover:bg-(--accent-1-hover) disabled:opacity-40"
              disabled={!draftName.trim() || draftName.trim() === instance.name}
              onclick={commitNameEdit}
            >
              {t('common-rename')}
            </button>
          </div>
          {#if nameNotice}
            <p class="mt-2 text-[11px] text-(--fg-2)">{nameNotice}</p>
          {/if}
          <div class="mt-2 space-y-1 font-mono text-[11px] text-(--text-muted)" title={gameDirDisplay}>
            <div class="break-all">{t('edit-game-folder', { path: gameDirDisplay })}</div>
            <div class="break-all">{t('edit-mods-folder', { path: `${gameDirDisplay}/mods` })}</div>
          </div>
        </div>

        <div class="mt-4 rounded border border-(--border) bg-(--bg-subtle) p-4 text-[12px]">
          <div class="font-medium">{t('edit-icon-title')}</div>
          <p class="mt-1 text-[11px] text-(--text-muted)">
            {t('edit-icon-desc')}
          </p>
          <div class="mt-3 flex items-center gap-3">
            <span
              class="flex h-14 w-14 shrink-0 items-center justify-center overflow-hidden rounded border border-(--border) bg-(--accent)/10"
            >
              <img src={iconSrc()} alt="" draggable="false" class="h-full w-full object-cover" />
            </span>
            <button
              type="button"
              class="rounded border border-(--accent) bg-(--accent)/15 px-3 py-1.5 text-[12px] font-medium text-(--accent) hover:bg-(--accent)/25"
              onclick={() => (iconPickerOpen = true)}
            >
              {t('edit-change-icon')}
            </button>
            {#if iconKey}
              <button
                type="button"
                class="rounded px-2.5 py-1.5 text-[11px] text-(--text-muted) hover:bg-(--bg-surface) hover:text-(--text-main)"
                onclick={() => applyIconKey('')}
              >
                {t('common-reset')}
              </button>
            {/if}
          </div>
          {#if iconNotice}
            <p role="alert" class="mt-2 text-[11px] text-red-400">{iconNotice}</p>
          {/if}
        </div>

        <div class="mt-4 rounded border border-(--border) bg-(--bg-subtle) p-4 text-[12px]">
          <div class="font-medium">{t('edit-export-title')}</div>
          <p class="mt-1 text-[11px] text-(--text-muted)">
            {t('edit-export-desc')}
          </p>
          <div class="relative mt-3 flex flex-wrap items-center gap-2">
            <div class="relative inline-flex">
              <button
                type="button"
                class="rounded-l border border-(--accent) bg-(--accent)/15 px-3 py-1.5 text-[12px] font-medium text-(--accent) hover:bg-(--accent)/25 disabled:opacity-50"
                disabled={exportBusy}
                onclick={() => openExport('twpack')}
              >
                {t('action-export')}
              </button>
              <button
                type="button"
                class="rounded-r border border-l-0 border-(--accent) bg-(--accent)/15 px-2 py-1.5 text-[11px] text-(--accent) hover:bg-(--accent)/25 disabled:opacity-50"
                disabled={exportBusy}
                aria-label={t('export-options-menu')}
                title={t('export-options-menu')}
                onclick={() => (exportMenuOpen = !exportMenuOpen)}
              >
                ▾
              </button>
              {#if exportMenuOpen}
                <div
                  class="absolute top-full left-0 z-30 mt-1 w-60 rounded border border-(--border) bg-(--bg-surface) p-1 shadow-xl"
                  role="menu"
                >
                  <button
                    type="button"
                    role="menuitem"
                    class="block w-full rounded px-2.5 py-1.5 text-left text-[12px] hover:bg-(--bg-subtle)"
                    onclick={() => openExport('mrpack')}
                  >
                    {t('export-format-mrpack')}
                  </button>
                  <button
                    type="button"
                    role="menuitem"
                    class="block w-full rounded px-2.5 py-1.5 text-left text-[12px] hover:bg-(--bg-subtle)"
                    onclick={() => openExport('twpack')}
                  >
                    {t('export-format-twpack')}
                  </button>
                  <button
                    type="button"
                    role="menuitem"
                    class="block w-full rounded px-2.5 py-1.5 text-left text-[12px] hover:bg-(--bg-subtle)"
                    onclick={() => openExport('packwiz')}
                  >
                    {t('export-format-packwiz')}
                  </button>
                  <div class="my-1 border-t border-(--border)"></div>
                  <button
                    type="button"
                    role="menuitem"
                    class="block w-full rounded px-2.5 py-1.5 text-left text-[12px] text-(--text-muted) hover:bg-(--bg-subtle)"
                    disabled={exportBusy}
                    onclick={() => {
                      exportMenuOpen = false;
                      exportAs('zip');
                    }}
                  >
                    {t('edit-export-zip')}
                  </button>
                </div>
              {/if}
            </div>
          </div>
          {#if exportNotice}
            <p class="mt-2 break-all text-[11px] text-(--text-muted)">{exportNotice}</p>
          {/if}
        </div>

        {#if instance.loader_type === 'Cleanroom'}
          <div
            role="alert"
            class="mt-4 rounded border border-red-500/40 bg-red-500/10 p-3 text-[11px] leading-relaxed text-red-300"
          >
            <p class="font-semibold text-red-400">{t('edit-cleanroom-title')}</p>
            <p class="mt-1">
              {t('edit-cleanroom-body')}
            </p>
          </div>
        {/if}

        {#if devMode}
          <div class="mt-4 rounded border border-(--accent)/40 bg-(--accent)/5 p-4 text-[12px]">
            <p class="font-medium text-(--accent)">{t('dev-actions-title')}</p>
            <div class="mt-2 flex flex-wrap gap-2">
              <button
                class="rounded border border-(--border) px-3 py-1.5 text-(--text-muted) hover:border-(--accent) hover:text-(--text-main)"
                onclick={copyRawLaunchCommand}
              >
                {t('dev-copy-command')}
              </button>
              <button
                class="rounded border border-(--border) px-3 py-1.5 text-(--text-muted) hover:border-(--accent) hover:text-(--text-main)"
                title={t('dev-unredacted-warning')}
                onclick={() => copyRawLaunchCommand(true)}
              >
                {t('dev-copy-command-unredacted')}
              </button>
              <button
                class="rounded border border-(--border) px-3 py-1.5 text-(--text-muted) hover:border-(--accent) hover:text-(--text-main)"
                onclick={() => copyDevValue(instance.id, 'dev-copied-id')}
              >
                {t('dev-copy-id')}
              </button>
              <button
                class="rounded border border-(--border) px-3 py-1.5 text-(--text-muted) hover:border-(--accent) hover:text-(--text-main)"
                onclick={() =>
                  copyDevValue(gameDirDisplay.replace(/\/minecraft$/, ''), 'dev-copied-path')}
              >
                {t('dev-copy-path')}
              </button>
            </div>
          </div>
        {/if}

        <InstanceSettingsTab {instance} />
      {/if}
    </div>
  </div>

  {#if iconPickerOpen}
    <InstanceIconPicker
      currentKey={iconKey}
      currentPath={iconKey ? '' : iconSrc()}
      onpick={(key) => {
        applyIconKey(key);
        iconPickerOpen = false;
      }}
      oncustom={applyCustomIcon}
      onclose={() => (iconPickerOpen = false)}
    />
  {/if}

  {#if browserOpen}
    <!-- stacked above the page; Escape pops this one first -->
    <ModrinthBrowserModal
      {instance}
      onclose={() => (browserOpen = false)}
      oninstalled={() => listMods()}
    />
  {/if}

  {#if packBrowseOpen}
    <!-- pack browsing: resourcepack/shader searches run without loader pins -->
    <ModrinthBrowserModal
      {instance}
      projectType={packProjectType}
      onclose={() => (packBrowseOpen = false)}
      oninstalled={() => listPacks()}
    />
  {/if}

  {#if worldsBrowserOpen}
    <!-- CurseForge worlds: 3-pane search + version inspector, installs into saves/ -->
    <ModrinthBrowserModal
      {instance}
      projectType="world"
      onclose={() => (worldsBrowserOpen = false)}
      oninstalled={() => listWorlds()}
    />
  {/if}

  {#if updateModalFolder && updateResultsByFolder[updateModalFolder]}
    <ContentUpdatesModal
      {instance}
      folder={updateModalFolder}
      result={updateResultsByFolder[updateModalFolder]}
      onclose={() => (updateModalFolder = null)}
      onapplied={(res) => handleUpdatesApplied(updateModalFolder, res)}
    />
  {/if}

  {#if lightbox}
    <!-- screenshots lightbox: the clicked image at full size -->
    <div
      role="presentation"
      class="fixed inset-0 z-50 flex flex-col items-center justify-center p-8"
      style="background: var(--scrim)"
      onclick={(e) => {
        if (e.target === e.currentTarget) closeLightbox();
      }}
      onkeydown={(e) => e.key === 'Escape' && closeLightbox()}
    >
      {#if screenshotUris[lightbox.name]}
        <img
          src={screenshotUris[lightbox.name]}
          alt={lightbox.name}
          class="max-h-full max-w-full rounded border border-(--border-1) object-contain shadow-2xl"
          draggable="false"
        />
      {:else}
        <p class="rounded border border-(--border-1) bg-(--bg-subtle) px-4 py-3 text-[12px] text-(--text-muted)">
          {t('screenshots-preview-unavailable')}
        </p>
      {/if}
      <div class="mt-3 max-w-full truncate text-[12px] text-(--fg-2)" title={lightbox.name}>
        {lightbox.name}
      </div>
      <div class="mt-2 flex flex-wrap items-center justify-center gap-2">
        <button
          class="rounded bg-(--accent-1) px-3 py-1.5 text-[12px] font-medium text-(--on-accent) hover:bg-(--accent-1-hover)"
          onclick={copyLightboxImage}
        >
          {t('screenshots-copy-image')}
        </button>
        <button
          class="rounded border border-(--border-1) px-3 py-1.5 text-[12px] text-(--fg-2) hover:text-(--fg-1)"
          onclick={copyScreenshotPath}
        >
          {t('screenshots-copy-path')}
        </button>
        <button
          class="rounded border border-(--border-1) px-3 py-1.5 text-[12px] text-(--fg-2) hover:text-(--fg-1)"
          onclick={() => openGameFolder('screenshots', lightbox.name)}
        >
          {t('screenshots-open-folder')}
        </button>
        <button
          class="rounded px-3 py-1.5 text-[12px] text-rose-400 hover:bg-rose-500/10"
          onclick={deleteLightbox}
        >
          {t('common-delete')}
        </button>
        <button
          class="rounded border border-(--border-1) px-3 py-1.5 text-[12px] text-(--fg-2) hover:text-(--fg-1)"
          onclick={closeLightbox}
        >
          {t('common-close')}
        </button>
      </div>
    </div>
  {/if}

  {#if exportModalFormat}
    <ExportModpackModal
      {instance}
      initialFormat={exportModalFormat}
      onclose={() => (exportModalFormat = null)}
      onexported={(path) => (exportNotice = t('export-done', { path }))}
    />
  {/if}
</div>
