// Project Fluent runtime for the launcher UI.
//
// en-US is imported eagerly: it is the authoritative baseline and the per-key
// fallback for every other catalog, so the first paint never shows a raw key.
// Every other catalog is a lazy `?raw` chunk, so `locales/` can grow to 100+
// Crowdin languages without enlarging the main JS chunk or startup RAM. The
// launcher still needs no network: each chunk ships inside the app bundle.
// `activeLocale` is a Svelte 5 rune: every `t()` call reads it, so switching
// languages re-renders all visible messages as soon as the catalog is ready.
import { FluentBundle, FluentResource, type FluentVariable } from '@fluent/bundle';
import enUSSource from '../../../../../locales/en-US/main.ftl?raw';
import { reportUiDebug, tauriInvoke } from './tauri';

export const SUPPORTED_LOCALES = [
  { id: 'en-US', label: 'language-en-US' },
  { id: 'vi-VN', label: 'language-vi-VN' },
] as const;

export type Locale = (typeof SUPPORTED_LOCALES)[number]['id'];
export type MessageArgs = Record<string, FluentVariable>;

const FALLBACK_LOCALE: Locale = 'en-US';
const STORAGE_KEY = 'twilight_locale';
const CATALOG_ROOT = '../../../../../locales';

// One lazy loader per catalog directory; en-US is excluded because it is the
// static import above and is created eagerly below.
const catalogLoaders = import.meta.glob(
  ['../../../../../locales/*/main.ftl', '!../../../../../locales/en-US/main.ftl'],
  { eager: false, query: '?raw', import: 'default' },
) as Record<string, () => Promise<string>>;

function catalogPath(locale: Locale): string {
  return `${CATALOG_ROOT}/${locale}/main.ftl`;
}

function isLocale(value: unknown): value is Locale {
  return SUPPORTED_LOCALES.some((locale) => locale.id === value);
}

function detectLocale(): Locale {
  // ponytail: first launch always starts canonical en-US â€” no navigator
  // auto-switch. Upgrade path: re-add detection once vi-VN passes Crowdin
  // review, keyed off the catalog status header.
  try {
    const saved = localStorage.getItem(STORAGE_KEY);
    if (isLocale(saved)) return saved;
  } catch {
    // localStorage can be unavailable (privacy modes); fall through.
  }
  return FALLBACK_LOCALE;
}

function createBundle(locale: Locale, source: string): FluentBundle {
  const bundle = new FluentBundle(locale, { useIsolating: false });
  const errors = bundle.addResource(new FluentResource(source));
  if (errors.length) {
    console.error(`[i18n] ${locale} catalog errors`, errors);
  }
  return bundle;
}

// en-US is the authoritative baseline: created with the module and always used
// as the final fallback, regardless of the active locale.
const baseline = createBundle(FALLBACK_LOCALE, enUSSource);
const bundles = new Map<Locale, FluentBundle>([[FALLBACK_LOCALE, baseline]]);
const pending = new Set<Locale>();

/** Locales whose catalog is in memory; reactive so a late load re-renders. */
let loaded = $state.raw<ReadonlySet<Locale>>(new Set([FALLBACK_LOCALE]));

const numberFormats = new Map<Locale, Intl.NumberFormat>();
const dateFormats = new Map<Locale, Intl.DateTimeFormat>();

const initialLocale = detectLocale();
let activeLocale = $state<Locale>(initialLocale);

if (typeof document !== 'undefined') {
  // reactive: keeps <html lang> in sync on every locale switch
  $effect.root(() => {
    $effect(() => {
      document.documentElement.lang = activeLocale;
    });
  });
}

/**
 * Loads one catalog on demand. Returns `null` when the locale has no bundled
 * catalog or the chunk fails: en-US then stays in charge through the per-key
 * fallback in `t()`.
 */
async function ensureBundle(locale: Locale): Promise<FluentBundle | null> {
  const cached = bundles.get(locale);
  if (cached) return cached;
  const loader = catalogLoaders[catalogPath(locale)];
  if (!loader) return null;
  try {
    const source = await loader();
    const bundle = createBundle(locale, source);
    bundles.set(locale, bundle);
    loaded = new Set([...loaded, locale]);
    return bundle;
  } catch (error) {
    console.error(`[i18n] cannot load the ${locale} catalog`, error);
    return null;
  } finally {
    pending.delete(locale);
  }
}

/** Starts a background load; `t()` re-renders when the chunk arrives. */
function requestBundle(locale: Locale): void {
  if (locale === FALLBACK_LOCALE || bundles.has(locale) || pending.has(locale)) return;
  if (!catalogLoaders[catalogPath(locale)]) return;
  pending.add(locale);
  void ensureBundle(locale);
}

/** Current UI locale (reactive when read inside components). */
export function getLocale(): Locale {
  return activeLocale;
}

/**
 * Restores the locale persisted in `settings.json` and warms its catalog.
 * Best-effort: a missing bridge or a rejected read never throws; an
 * unsupported stored value falls back to the browser language.
 */
export async function initLocale(): Promise<void> {
  let stored: unknown;
  try {
    stored = await tauriInvoke<string>('get_locale_config');
  } catch {
    // no bridge (plain web preview): fall through to browser detection
  }
  const useBrowserLocale = (): void => {
    try {
      const base = (navigator.language.split('-')[0] ?? '').toLowerCase();
      activeLocale = base === 'vi' ? 'vi-VN' : FALLBACK_LOCALE;
    } catch {
      activeLocale = FALLBACK_LOCALE;
    }
  };
  if (isLocale(stored)) {
    // settings.json wins. When it holds the fallback and there is no explicit
    // user choice in localStorage, negotiate from the browser/OS language
    // (vi -> vi-VN, everything else -> en-US) before first paint settles.
    if (stored === FALLBACK_LOCALE) {
      let mirrored: string | null = null;
      try {
        mirrored = localStorage.getItem(STORAGE_KEY);
      } catch {
        // localStorage unavailable (privacy mode)
      }
      if (isLocale(mirrored)) {
        activeLocale = stored;
      } else {
        useBrowserLocale();
      }
    } else {
      activeLocale = stored;
    }
  } else {
    // Unsupported/absent stored value: use the navigator language base tag.
    useBrowserLocale();
  }
  requestBundle(activeLocale);
}

/**
 * Loads the catalog, switches the UI language and remembers it for the next
 * launch. Awaiting the load means the switch never flashes raw English keys
 * for a locale that is already bundled.
 */
export async function setLocale(locale: Locale): Promise<void> {
  if (!isLocale(locale)) return;
  await ensureBundle(locale);
  activeLocale = locale;
  try {
    localStorage.setItem(STORAGE_KEY, locale);
  } catch {
    // Persistence is best-effort; the switch still applies for this session.
  }
  void tauriInvoke('set_locale_config', { locale }).catch(() => {
    // no bridge / rejected write: the switch still applies for this session.
  });
}

function formatWith(bundle: FluentBundle, id: string, args?: MessageArgs): string | null {
  const message = bundle.getMessage(id);
  if (!message || message.value === null) return null;
  const errors: Error[] = [];
  const text = bundle.formatPattern(message.value, args ?? {}, errors);
  if (errors.length) {
    console.warn(`[i18n] ${bundle.locales.join(',')} failed to format "${id}"`, errors);
    return null;
  }
  return text;
}

/** The active catalog, or the en-US baseline while it is still loading. */
function activeBundle(): FluentBundle {
  // `loaded` is read on purpose: a catalog that arrives after the switch must
  // re-render every visible message.
  const bundle = loaded.has(activeLocale) ? bundles.get(activeLocale) : undefined;
  return bundle ?? baseline;
}

const warnedMissing = new Set<string>();

/**
 * Translate a message id. A key missing in the active locale (or failing to
 * format there) always falls back to canonical en-US, so a translated UI can
 * never show a raw Fluent id while English has a string for it. If en-US is
 * also missing/broken, warn once through the console + debug protocol â€”
 * `check:locales` should have caught this before the build.
 */
export function t(id: string, args?: MessageArgs): string {
  const bundle = activeBundle();
  const formatted = formatWith(bundle, id, args);
  if (formatted !== null) return formatted;
  if (bundle !== baseline) {
    const fallback = formatWith(baseline, id, args);
    if (fallback !== null) return fallback;
  }
  if (!warnedMissing.has(id)) {
    warnedMissing.add(id);
    console.warn(`[i18n] Missing en-US key: ${id}`);
    reportUiDebug('i18n_missing_key', 'en-US', id);
  }
  return id;
}

/** True when the active locale or the en-US baseline can render the key. */
export function hasMessage(id: string): boolean {
  return activeBundle().getMessage(id) !== undefined || baseline.getMessage(id) !== undefined;
}

function numberFormat(): Intl.NumberFormat {
  let format = numberFormats.get(activeLocale);
  if (!format) {
    format = new Intl.NumberFormat(activeLocale);
    numberFormats.set(activeLocale, format);
  }
  return format;
}

/** Format a number with the active locale's grouping rules. */
export function formatNumber(value: number): string {
  return numberFormat().format(value);
}

/**
 * Format a timestamp for "last played" style labels. Accepts epoch
 * milliseconds, a Date, or an ISO string.
 */
export function formatDate(
  value: number | Date | string | null | undefined,
  options: Intl.DateTimeFormatOptions = { dateStyle: 'medium', timeStyle: 'short' },
): string {
  if (value === null || value === undefined || value === '') return '';
  const date = value instanceof Date ? value : new Date(value);
  if (Number.isNaN(date.getTime())) return '';
  let format = dateFormats.get(activeLocale);
  if (!format) {
    format = new Intl.DateTimeFormat(activeLocale, options);
    dateFormats.set(activeLocale, format);
  }
  return format.format(date);
}

/**
 * Human-readable playtime using Fluent plural selectors. Hours and minutes
 * are combined for durations above an hour (e.g. "2 hours 5 minutes").
 */
export function formatDuration(totalSeconds: number): string {
  const seconds = Math.max(0, Math.floor(Number(totalSeconds) || 0));
  if (seconds < 60) {
    return t('duration-seconds', { seconds });
  }
  const totalMinutes = Math.floor(seconds / 60);
  if (totalMinutes < 60) {
    return t('duration-minutes', { minutes: totalMinutes });
  }
  const hours = Math.floor(totalMinutes / 60);
  const minutes = totalMinutes % 60;
  const hourText = t('duration-hours', { hours });
  if (minutes === 0) return hourText;
  return `${hourText} ${t('duration-minutes', { minutes })}`;
}

// Warm the selected catalog right away: a saved non-English choice loads its
// chunk during startup instead of waiting for the first language switch.
requestBundle(initialLocale);
