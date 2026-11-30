// Project Fluent runtime for the launcher UI.
//
// The catalogs are compiled into the bundle with Vite `?raw` imports, so the
// launcher never fetches translations at runtime and works fully offline.
// `activeLocale` is a Svelte 5 rune: every `t()` call reads it, so switching
// languages re-renders all visible messages immediately.
import { FluentBundle, FluentResource, type FluentVariable } from '@fluent/bundle';
import enUSSource from '../../../../../locales/en-US/main.ftl?raw';
import viVNSource from '../../../../../locales/vi-VN/main.ftl?raw';
import { reportUiDebug, tauriInvoke } from './tauri';

export const SUPPORTED_LOCALES = [
  { id: 'en-US', label: 'language-en-US' },
  { id: 'vi-VN', label: 'language-vi-VN' },
] as const;

export type Locale = (typeof SUPPORTED_LOCALES)[number]['id'];
export type MessageArgs = Record<string, FluentVariable>;

const FALLBACK_LOCALE: Locale = 'en-US';
const STORAGE_KEY = 'twilight_locale';
const SOURCES: Record<Locale, string> = {
  'en-US': enUSSource,
  'vi-VN': viVNSource,
};

function isLocale(value: unknown): value is Locale {
  return SUPPORTED_LOCALES.some((locale) => locale.id === value);
}

function detectLocale(): Locale {
  // ponytail: first launch always starts canonical en-US — no navigator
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

function createBundle(locale: Locale): FluentBundle {
  const bundle = new FluentBundle(locale, { useIsolating: false });
  const errors = bundle.addResource(new FluentResource(SOURCES[locale]));
  if (errors.length) {
    console.error(`[i18n] ${locale} catalog errors`, errors);
  }
  return bundle;
}

const bundles: Record<Locale, FluentBundle> = {
  'en-US': createBundle('en-US'),
  'vi-VN': createBundle('vi-VN'),
};

const numberFormats = new Map<Locale, Intl.NumberFormat>();
const dateFormats = new Map<Locale, Intl.DateTimeFormat>();

let activeLocale = $state<Locale>(detectLocale());

if (typeof document !== 'undefined') {
  // reactive: keeps <html lang> in sync on every locale switch
  $effect.root(() => {
    $effect(() => {
      document.documentElement.lang = activeLocale;
    });
  });
}

/** Current UI locale (reactive when read inside components). */
export function getLocale(): Locale {
  return activeLocale;
}

/**
 * Restores the locale persisted in `settings.json`. Best-effort: a missing
 * bridge or a rejected read never throws; an unsupported stored value falls
 * back to the browser language.
 */
export async function initLocale(): Promise<void> {
  let stored: unknown;
  try {
    stored = await tauriInvoke<string>('get_locale_config');
  } catch {
    // no bridge (plain web preview): fall through to browser detection
  }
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
      if (!isLocale(mirrored)) {
        try {
          const base = (navigator.language.split('-')[0] ?? '').toLowerCase();
          activeLocale = base === 'vi' ? 'vi-VN' : FALLBACK_LOCALE;
        } catch {
          activeLocale = FALLBACK_LOCALE;
        }
        return;
      }
    }
    activeLocale = stored;
    return;
  }
  // Unsupported/absent stored value: use the navigator language base tag.
  try {
    const base = (navigator.language.split('-')[0] ?? '').toLowerCase();
    activeLocale = base === 'vi' ? 'vi-VN' : FALLBACK_LOCALE;
  } catch {
    activeLocale = FALLBACK_LOCALE;
  }
}

/** Switch the UI language immediately and remember it for the next launch. */
export function setLocale(locale: Locale): void {
  if (!isLocale(locale)) return;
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

// en-US is the authoritative baseline: it is created eagerly with the module
// and always used as the final fallback, regardless of the active locale.
const baseline = bundles[FALLBACK_LOCALE];
const warnedMissing = new Set<string>();

/**
 * Translate a message id. A key missing in the active locale (or failing to
 * format there) always falls back to canonical en-US, so a translated UI can
 * never show a raw Fluent id while English has a string for it. If en-US is
 * also missing/broken, warn once through the console + debug protocol —
 * `check:locales` should have caught this before the build.
 */
export function t(id: string, args?: MessageArgs): string {
  const formatted = formatWith(bundles[activeLocale] ?? baseline, id, args);
  if (formatted !== null) return formatted;
  if (activeLocale !== FALLBACK_LOCALE) {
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
  return (
    bundles[activeLocale]?.getMessage(id) !== undefined ||
    baseline.getMessage(id) !== undefined
  );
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
