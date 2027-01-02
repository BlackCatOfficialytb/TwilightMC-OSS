// Mock Tauri bridge for the GitHub Pages demo. It reuses the real UI code but
// serves static data and no-op actions so the app can render as a website preview.

try { localStorage.setItem('twilight-icon-pack', 'twemoji'); } catch {}

type Handler = (event: { payload: unknown }) => void;
const listeners = new Map<string, Set<Handler>>();

export function setDebugCaptureEnabled(_enabled: boolean) {}
export function installDebugErrorCapture() { return () => {}; }

const DEMO_INSTANCES = [
  {
    id: 'oneclient-1-8-9-ornithe',
    name: 'OneClient 1.8.9 (Ornithe)',
    minecraft_version: '1.8.9',
    loader_type: 'Ornithe',
    loader_version: null,
    icon_path: null,
    icon_key: 'twemoji:2b50',
    last_played: Math.floor(Date.now() / 1000) - 1800,
    total_play_time_seconds: 12420,
  },
  {
    id: 'horizon-26-4-1',
    name: 'Horizon 26.4.1',
    minecraft_version: '26.4.1',
    loader_type: 'Fabric',
    loader_version: '0.16.10',
    icon_path: null,
    icon_key: 'twemoji:1f680',
    last_played: Math.floor(Date.now() / 1000) - 7200,
    total_play_time_seconds: 8640,
  },
  {
    id: 'vanilla-latest',
    name: 'Vanilla Latest',
    minecraft_version: '1.21.4',
    loader_type: 'Vanilla',
    loader_version: null,
    icon_path: null,
    icon_key: 'twemoji:1f331',
    last_played: Math.floor(Date.now() / 1000) - 3600,
    total_play_time_seconds: 4820,
  },
  {
    id: 'fabric-performance',
    name: 'Fabric Performance',
    minecraft_version: '1.21.1',
    loader_type: 'Fabric',
    loader_version: '0.16.10',
    icon_path: null,
    icon_key: 'twemoji:1f525',
    last_played: Math.floor(Date.now() / 1000) - 86400,
    total_play_time_seconds: 19320,
  },
  {
    id: 'neoforge-mods',
    name: 'NeoForge Modded',
    minecraft_version: '1.21.1',
    loader_type: 'NeoForge',
    loader_version: '21.1.80',
    icon_path: null,
    icon_key: 'twemoji:1f48e',
    last_played: Math.floor(Date.now() / 1000) - 172800,
    total_play_time_seconds: 7200,
  },
  {
    id: 'oneclient-1-8-9',
    name: 'OneClient 1.8.9',
    minecraft_version: '1.8.9',
    loader_type: 'Ornithe',
    loader_version: null,
    icon_path: null,
    icon_key: 'twemoji:2b50',
    last_played: Math.floor(Date.now() / 1000) - 259200,
    total_play_time_seconds: 5400,
  },
];

const DEMO_ACCOUNTS = [
  {
    id: 'demo-ms',
    username: 'BlackCat',
    uuid: '00000000-0000-0000-0000-000000000001',
    account_type: { type: 'microsoft' },
    skin: null,
  },
  {
    id: 'demo-offline',
    username: 'OfflinePlayer',
    uuid: '00000000-0000-0000-0000-000000000002',
    account_type: { type: 'offline' },
    skin: null,
  },
];

const DEMO_SERVERS = [
  {
    id: 'srv-1',
    name: 'PumpkinMC Survival',
    software: 'pumpkin',
    version: '1.21.4',
    port: 25565,
    status: 'stopped',
    path: '/servers/pumpkinmc-survival',
    connect_enabled: true,
  },
];

let activeAccount = DEMO_ACCOUNTS[0];
let backgroundTasksCorner = 'bottom-right';

function emit(event: string, payload: unknown) {
  for (const fn of listeners.get(event) ?? []) fn({ payload });
}

function ok<T>(value: T): Promise<T> { return Promise.resolve(value); }

export function tauriInvoke<T = unknown>(command: string, args?: Record<string, unknown>): Promise<T> {
  switch (command) {
    case 'scan_instances':
    case 'get_instances':
      return ok(DEMO_INSTANCES as T);
    case 'get_accounts':
      return ok(DEMO_ACCOUNTS as T);
    case 'get_active_account':
      return ok(activeAccount as T);
    case 'set_active_account': {
      const id = String(args?.id ?? args?.accountId ?? '');
      activeAccount = DEMO_ACCOUNTS.find((a) => a.id === id) ?? activeAccount;
      return ok(activeAccount as T);
    }
    case 'get_locale_config': return ok('en-US' as T);
    case 'get_theme_config': return ok('dark' as T);
    case 'get_mode_config': return ok('launcher' as T);
    case 'get_accessibility_config': return ok({ blindMode: false, deafMode: false } as T);
    case 'get_dev_settings': return ok({ devMode: false } as T);
    case 'get_horizon_prefs': return ok({ enabled: true, autoUpdate: true } as T);
    case 'detect_horizon': return ok({ installed: false } as T);
    case 'list_horizon_releases': return ok([] as T);
    case 'get_storage_settings': return ok({ casEnabled: true, dedupe: true } as T);
    case 'get_cas_stats': return ok({ blobCount: 1284, totalBytes: 734003200, reclaimedBytes: 0 } as T);
    case 'get_java_prefs': return ok({ javaPath: null, minMemoryMb: 1024, maxMemoryMb: 4096, gcPreset: 'Default', customGcFlags: [], extraJvmArgs: '' } as T);
    case 'discover_java_installations': return ok([] as T);
    case 'get_crash_report_config': return ok({ enabled: false, promptEnabled: false, endpoint: '' } as T);
    case 'get_update_channel': return ok('release' as T);
    case 'get_curseforge_enabled': return ok(false as T);
    case 'get_curseforge_api_key': return ok('' as T);
    case 'get_launcher_version': return ok('0.8.0-demo' as T);
    case 'scan_servers':
    case 'list_servers':
      return ok(DEMO_SERVERS as T);
    case 'get_server_status':
      return ok({ status: 'stopped' } as T);
    case 'list_server_backups':
    case 'list_dev_launch_records':
    case 'list_debug_trace':
      return ok([] as T);
    case 'get_dev_diagnostics':
      return ok({ appVersion: '0.8.0-demo', platform: 'web-preview' } as T);
    case 'get_raw_config_json':
      return ok('{"demo":true}' as T);
    case 'get_debug_protocol_config':
      return ok({ httpEnabled: false, mcpEnabled: false, httpPort: 28445, mcpPort: 28446 } as T);
    case 'check_for_updates':
      return ok({ available: false } as T);
    case 'proxy_skin_png':
      return ok(args?.source as T);
    case 'read_instance_log':
      return ok('Demo preview: logs are unavailable in the web build.' as T);
    case 'list_instance_mods':
    case 'list_instance_packs':
    case 'list_instance_screenshots':
    case 'list_world_backups':
    case 'list_server_files':
      return ok([] as T);
    case 'search_modrinth':
    case 'get_modrinth_versions':
      return ok([] as T);
    case 'open_external_url':
      if (typeof args?.url === 'string') window.open(args.url, '_blank', 'noopener,noreferrer');
      return ok(undefined as T);
    case 'open_path':
    case 'open_instance_game_folder':
    case 'set_theme_config':
    case 'set_mode_config':
    case 'set_accessibility_config':
    case 'set_locale_config':
    case 'set_dev_settings':
    case 'set_horizon_prefs':
    case 'set_update_channel':
    case 'set_curseforge_enabled':
    case 'set_curseforge_api_key':
    case 'set_cas_links':
    case 'set_crash_report_config':
      return ok(undefined as T);
    case 'launch_instance':
      emit('launch-log', { stream: 'stdout', line: '[demo] Launch is disabled in the web preview.' });
      return ok(undefined as T);
    case 'kill_instance':
      return ok(undefined as T);
    case 'list_tasks':
      return ok([] as T);
    case 'cancel_task':
    case 'retry_failed_task':
      return Promise.reject(new Error('No such task in the web preview.'));
    case 'clear_completed_tasks':
      return ok(0 as T);
    case 'get_background_tasks_corner':
      return ok(backgroundTasksCorner as T);
    case 'set_background_tasks_corner': {
      const corner = String(args?.corner ?? '').trim().toLowerCase();
      if (!['bottom-right', 'bottom-left', 'top-right', 'top-left'].includes(corner)) {
        return Promise.reject(new Error('Invalid background tasks corner.'));
      }
      backgroundTasksCorner = corner;
      return ok(corner as T);
    }
    default:
      console.info('[pages-demo] unhandled invoke', command, args);
      return ok(undefined as T);
  }
}

export async function tauriListen<T = unknown>(
  event: string,
  handler: (event: { payload: T }) => void,
): Promise<() => void> {
  const set = listeners.get(event) ?? new Set<Handler>();
  set.add(handler as Handler);
  listeners.set(event, set);
  return () => { set.delete(handler as Handler); };
}
