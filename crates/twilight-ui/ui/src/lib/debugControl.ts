import { tauriInvoke, tauriListen } from './tauri';
import { isDarkTheme, normalizeThemeId, setSeasonalThemeEnabled } from './theme';
import { setIconPack } from './icons';
import { setEmojiPack } from './emojiPacks.js';
import { setLocale, type Locale } from './i18n.svelte.ts';
import { saveWallpaper } from './wallpaper';

export interface DebugSettingsSyncPayload {
  theme?: string;
  iconPack?: string;
  emojiPack?: string;
  wallpaper?: unknown;
  seasonalAutoChristmas?: boolean;
  locale?: string;
  mode?: string;
}

export interface DebugGuiBridgeHandlers {
  getState: () => {
    view: string;
    active: string;
    mode: string;
    editInstanceId: string | null;
    settingsSection?: string | null;
  };
  navigate: (target: string) => Promise<void> | void;
  applyTheme?: (themeId: string) => void;
  applyWallpaper?: (wallpaper: unknown) => void;
  applyMode?: (mode: string) => void;
  getTheme?: () => string;
}

interface GuiActionEventPayload {
  requestId: string;
  action: Record<string, unknown>;
}

const VALID_INTERACTIVE_SELECTOR =
  'button, a, input, select, textarea, [role="button"], [role="tab"], [role="switch"], [data-debug-id]';

function isVisible(el: Element): boolean {
  const rect = el.getBoundingClientRect();
  if (rect.width <= 0 && rect.height <= 0) return false;
  const style = window.getComputedStyle(el);
  return style.visibility !== 'hidden' && style.display !== 'none';
}

function elementLabel(el: Element): string {
  const htmlEl = el as HTMLElement;
  const aria = el.getAttribute('aria-label')?.trim();
  if (aria) return aria;
  const title = el.getAttribute('title')?.trim();
  if (title) return title;
  const placeholder = el.getAttribute('placeholder')?.trim();
  if (placeholder) return placeholder;
  return (htmlEl.innerText ?? el.textContent ?? '').replace(/\s+/g, ' ').trim();
}

function findElement(action: Record<string, unknown>): HTMLElement | null {
  const debugId = typeof action.debugId === 'string' ? action.debugId.trim() : '';
  if (debugId) {
    for (const el of document.querySelectorAll('[data-debug-id]')) {
      if (el.getAttribute('data-debug-id') === debugId && isVisible(el)) {
        return el as HTMLElement;
      }
    }
  }

  const selector = typeof action.selector === 'string' ? action.selector.trim() : '';
  if (selector) {
    try {
      const matched = document.querySelector(selector);
      if (matched && isVisible(matched)) return matched as HTMLElement;
    } catch {
      // Fall through to label/text match cleanly rather than throwing syntax errors.
    }
  }

  const label = typeof action.label === 'string' ? action.label.trim().toLowerCase() : '';
  const text = typeof action.text === 'string' ? action.text.trim().toLowerCase() : '';
  const needle = label || text;
  if (!needle) return null;

  const candidates = Array.from(document.querySelectorAll(VALID_INTERACTIVE_SELECTOR)).filter(
    isVisible,
  );
  // Prefer exact match before substring match.
  for (const el of candidates) {
    if (elementLabel(el).toLowerCase() === needle) return el as HTMLElement;
  }
  for (const el of candidates) {
    if (elementLabel(el).toLowerCase().includes(needle)) return el as HTMLElement;
  }
  return null;
}

function buildSnapshot(handlers: DebugGuiBridgeHandlers) {
  const state = handlers.getState();
  const activeModals = Array.from(document.querySelectorAll('[role="dialog"], .fixed.inset-0'))
    .filter(isVisible)
    // P3-23: a backdrop wrapper matching `.fixed.inset-0` contains the real
    // dialog — drop ancestors so each modal is listed exactly once.
    .filter((el) => !el.querySelector('[role="dialog"], .fixed.inset-0'))
    .map((el) => {
      const heading = el.querySelector('h1, h2, h3');
      return (heading?.textContent ?? el.getAttribute('aria-label') ?? 'modal').trim();
    })
    .filter((label, index, all) => label && all.indexOf(label) === index)
    .slice(0, 12);

  const alerts = Array.from(document.querySelectorAll('[role="alert"]'))
    .filter(isVisible)
    .map((el) => (el.textContent ?? '').replace(/\s+/g, ' ').trim())
    .filter(Boolean)
    .slice(0, 20);

  const elements = Array.from(document.querySelectorAll(VALID_INTERACTIVE_SELECTOR))
    .filter(isVisible)
    .slice(0, 120)
    .map((el) => {
      const input = el as HTMLInputElement;
      const isPassword = el.tagName === 'INPUT' && input.type === 'password';
      return {
        tag: el.tagName.toLowerCase(),
        role: el.getAttribute('role') || null,
        debugId: el.getAttribute('data-debug-id') || null,
        ariaLabel: el.getAttribute('aria-label') || null,
        text: (el.textContent ?? '').replace(/\s+/g, ' ').trim().slice(0, 120),
        type: el.tagName === 'INPUT' ? input.type : null,
        disabled: Boolean((el as HTMLButtonElement).disabled),
        checked:
          el.tagName === 'INPUT' && (input.type === 'checkbox' || input.type === 'radio')
            ? input.checked
            : el.getAttribute('aria-checked') === 'true'
              ? true
              : null,
        value:
          el.tagName === 'INPUT' || el.tagName === 'TEXTAREA' || el.tagName === 'SELECT'
            ? isPassword
              ? '[REDACTED]'
              : String(input.value ?? '').slice(0, 160)
            : null,
      };
    });

  return {
    ...state,
    activeModals,
    alerts,
    elements,
  };
}

function setNativeInputValue(
  el: HTMLInputElement | HTMLTextAreaElement | HTMLSelectElement,
  value: string,
) {
  if (el instanceof HTMLSelectElement) {
    el.value = value;
    el.dispatchEvent(new Event('input', { bubbles: true }));
    el.dispatchEvent(new Event('change', { bubbles: true }));
    return;
  }
  const proto =
    el instanceof HTMLTextAreaElement
      ? window.HTMLTextAreaElement.prototype
      : window.HTMLInputElement.prototype;
  const descriptor = Object.getOwnPropertyDescriptor(proto, 'value');
  if (descriptor?.set) {
    descriptor.set.call(el, value);
  } else {
    el.value = value;
  }
  el.dispatchEvent(new Event('input', { bubbles: true }));
  el.dispatchEvent(new Event('change', { bubbles: true }));
}

async function executeTypedAction(
  action: Record<string, unknown>,
  handlers: DebugGuiBridgeHandlers,
): Promise<unknown> {
  const kind = typeof action.action === 'string' ? action.action.trim().toLowerCase() : '';
  switch (kind) {
    case 'snapshot':
      return buildSnapshot(handlers);

    case 'navigate': {
      const target = typeof action.target === 'string' ? action.target.trim() : '';
      if (!target) throw new Error('navigate requires a non-empty target');
      await handlers.navigate(target);
      await new Promise((r) => setTimeout(r, 40));
      return buildSnapshot(handlers);
    }

    case 'click': {
      const el = findElement(action);
      if (!el) throw new Error('click target not found or not visible');
      if ((el as HTMLButtonElement).disabled) {
        throw new Error('click target is disabled');
      }
      el.scrollIntoView({ block: 'nearest' });
      el.click();
      await new Promise((r) => setTimeout(r, 40));
      return { clicked: elementLabel(el).slice(0, 80), snapshot: buildSnapshot(handlers) };
    }

    case 'fill': {
      const el = findElement(action);
      if (!el) throw new Error('fill target not found or not visible');
      if (
        !(el instanceof HTMLInputElement) &&
        !(el instanceof HTMLTextAreaElement) &&
        !(el instanceof HTMLSelectElement)
      ) {
        throw new Error('fill target is not a form control');
      }
      if (el instanceof HTMLInputElement && el.type === 'password') {
        throw new Error('refusing to fill password/secret field via debug GUI bridge');
      }
      if (el.disabled) throw new Error('fill target is disabled');
      const value = typeof action.value === 'string' ? action.value : String(action.value ?? '');
      el.focus();
      setNativeInputValue(el, value);
      await new Promise((r) => setTimeout(r, 40));
      return { filled: elementLabel(el).slice(0, 80), snapshot: buildSnapshot(handlers) };
    }

    case 'press_key': {
      const key = typeof action.key === 'string' ? action.key.trim() : '';
      if (!key) throw new Error('press_key requires a key name');
      const targetEl = findElement(action) ?? (document.activeElement as HTMLElement | null) ?? window;
      const ev = new KeyboardEvent('keydown', { key, bubbles: true, cancelable: true });
      targetEl.dispatchEvent(ev);
      await new Promise((r) => setTimeout(r, 40));
      return { pressed: key, snapshot: buildSnapshot(handlers) };
    }

    default:
      throw new Error(`unsupported debug GUI action: ${kind || '(empty)'}`);
  }
}

export function installDebugGuiBridge(handlers: DebugGuiBridgeHandlers): () => void {
  const unlisteners: Array<() => void> = [];

  void tauriListen<GuiActionEventPayload>('twilight-debug-gui-action', async (event) => {
    const payload = event?.payload;
    const requestId = payload?.requestId;
    if (!requestId) return;
    try {
      const result = await executeTypedAction(payload.action ?? {}, handlers);
      await tauriInvoke('submit_debug_gui_result', {
        requestId,
        ok: true,
        result,
        error: null,
      });
    } catch (err) {
      await tauriInvoke('submit_debug_gui_result', {
        requestId,
        ok: false,
        result: null,
        error: err instanceof Error ? err.message : String(err),
      }).catch(() => {});
    }
  })
    .then((u) => unlisteners.push(u))
    .catch(() => {});

  void tauriListen<DebugSettingsSyncPayload>('twilight-debug-settings-sync', (event) => {
    const payload = event?.payload;
    if (!payload) return;
    if (typeof payload.theme === 'string' && payload.theme.trim()) {
      const normalized = normalizeThemeId(payload.theme);
      const nextTheme = normalized ?? (isDarkTheme(payload.theme) ? 'twilight-dark' : 'twilight-light');
      handlers.applyTheme?.(nextTheme);
    }
    if (typeof payload.iconPack === 'string' && payload.iconPack.trim()) {
      setIconPack(payload.iconPack.trim());
    }
    if (typeof payload.emojiPack === 'string' && payload.emojiPack.trim()) {
      setEmojiPack(payload.emojiPack.trim());
    }
    if (payload.wallpaper !== undefined) {
      saveWallpaper(payload.wallpaper as Parameters<typeof saveWallpaper>[0]);
      handlers.applyWallpaper?.(payload.wallpaper);
    }
    if (typeof payload.seasonalAutoChristmas === 'boolean') {
      const cur = handlers.getTheme?.() ?? 'twilight-dark';
      const next = setSeasonalThemeEnabled(payload.seasonalAutoChristmas, cur);
      handlers.applyTheme?.(next);
    }
    if (typeof payload.locale === 'string' && (payload.locale === 'en-US' || payload.locale === 'vi-VN')) {
      void setLocale(payload.locale as Locale);
    }
    if (typeof payload.mode === 'string' && (payload.mode === 'launcher' || payload.mode === 'client')) {
      handlers.applyMode?.(payload.mode);
    }
  })
    .then((u) => unlisteners.push(u))
    .catch(() => {});

  return () => {
    for (const u of unlisteners) {
      try {
        u();
      } catch {
        // ignore listener cleanup errors
      }
    }
  };
}
