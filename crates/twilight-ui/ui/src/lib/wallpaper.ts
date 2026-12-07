// Wallpaper settings: a CSS-gradient preset or a local image behind the app
// shell. Stored in localStorage next to the theme so the choice survives
// reloads without changing the backend settings contract.

export type WallpaperKind = 'none' | 'preset' | 'custom';

export type Wallpaper = {
  kind: WallpaperKind;
  /** Preset id when `kind === 'preset'`. */
  id: string;
  /** Local image path when `kind === 'custom'`. */
  path: string;
  /** Canvas-tint strength, 0-90 percent. */
  dim: number;
  /** Background blur radius, 0-24 pixels. */
  blur: number;
};

export type WallpaperPreset = {
  id: string;
  gradient: string;
  swatch: string;
};

const WALLPAPER_KEY = 'twilight-wallpaper';
const MAX_DIM = 90;
const MAX_BLUR = 24;

export const DEFAULT_WALLPAPER: Wallpaper = {
  kind: 'none',
  id: '',
  path: '',
  dim: 55,
  blur: 0,
};

export const WALLPAPER_PRESETS: WallpaperPreset[] = [
  {
    id: 'aurora',
    gradient:
      'radial-gradient(ellipse at 15% 20%, #0ea5e9 0%, transparent 55%), radial-gradient(ellipse at 85% 15%, #8b5cf6 0%, transparent 50%), linear-gradient(160deg, #07111f 0%, #0f172a 55%, #052e2b 100%)',
    swatch: '#0ea5e9',
  },
  {
    id: 'dusk',
    gradient:
      'radial-gradient(ellipse at 20% 80%, #f97316 0%, transparent 55%), radial-gradient(ellipse at 80% 20%, #db2777 0%, transparent 50%), linear-gradient(150deg, #1f1020 0%, #3b1129 55%, #0f172a 100%)',
    swatch: '#db2777',
  },
  {
    id: 'ocean',
    gradient:
      'radial-gradient(ellipse at 25% 15%, #22d3ee 0%, transparent 52%), radial-gradient(ellipse at 80% 85%, #2563eb 0%, transparent 55%), linear-gradient(180deg, #04121f 0%, #082f49 55%, #0b1120 100%)',
    swatch: '#22d3ee',
  },
  {
    id: 'forest',
    gradient:
      'radial-gradient(ellipse at 18% 75%, #16a34a 0%, transparent 55%), radial-gradient(ellipse at 82% 20%, #84cc16 0%, transparent 48%), linear-gradient(160deg, #06130d 0%, #0f2418 55%, #0b1120 100%)',
    swatch: '#84cc16',
  },
];

const PRESET_IDS = new Set(WALLPAPER_PRESETS.map((preset) => preset.id));

function clampNumber(value: unknown, min: number, max: number, fallback: number): number {
  const number = typeof value === 'number' ? value : Number(value);
  if (!Number.isFinite(number)) return fallback;
  return Math.min(max, Math.max(min, Math.round(number)));
}

/** Defensive localStorage read: unknown keys and malformed data fall back. */
export function normalizeWallpaper(raw: unknown): Wallpaper {
  if (!raw || typeof raw !== 'object') return { ...DEFAULT_WALLPAPER };
  const value = raw as Partial<Wallpaper>;
  const id = typeof value.id === 'string' && PRESET_IDS.has(value.id) ? value.id : '';
  const path = typeof value.path === 'string' ? value.path.trim() : '';
  let kind: WallpaperKind = 'none';
  if (value.kind === 'preset' && id) kind = 'preset';
  else if (value.kind === 'custom' && path) kind = 'custom';
  return {
    kind,
    id: kind === 'preset' ? id : '',
    path: kind === 'custom' ? path : '',
    dim: clampNumber(value.dim, 0, MAX_DIM, DEFAULT_WALLPAPER.dim),
    blur: clampNumber(value.blur, 0, MAX_BLUR, DEFAULT_WALLPAPER.blur),
  };
}

export function loadWallpaper(): Wallpaper {
  try {
    const saved = localStorage.getItem(WALLPAPER_KEY);
    return normalizeWallpaper(saved ? JSON.parse(saved) : null);
  } catch {
    return { ...DEFAULT_WALLPAPER };
  }
}

export function saveWallpaper(value: Wallpaper): void {
  try {
    localStorage.setItem(WALLPAPER_KEY, JSON.stringify(normalizeWallpaper(value)));
  } catch {
    /* storage full or disabled: keep the in-memory choice for this session */
  }
}

/** CSS `background-image` value for the active wallpaper, or `''`. */
export function wallpaperImage(value: Wallpaper): string {
  if (value.kind === 'preset') {
    return WALLPAPER_PRESETS.find((preset) => preset.id === value.id)?.gradient ?? '';
  }
  if (value.kind !== 'custom' || !value.path) return '';
  const global = globalThis as typeof globalThis & {
    __TAURI__?: { core?: { convertFileSrc?: (path: string) => string } };
  };
  const convert = global.__TAURI__?.core?.convertFileSrc;
  if (!convert) return '';
  try {
    return `url(${JSON.stringify(convert(value.path))})`;
  } catch {
    return '';
  }
}
