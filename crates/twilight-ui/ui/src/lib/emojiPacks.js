// Emoji pack catalog and persisted selection.
//
// Twemoji remains the default and the universal fallback: picking another
// pack only changes which vendored artwork paints a glyph, and `emojiAsset()`
// in `twemoji.js` resolves any missing Noto/Fluent glyph back to Twemoji.
// This module stays plain JavaScript (no runes) so `twemoji.js` can read the
// selected pack without an import cycle; mounted renderers subscribe through
// `onEmojiPackChange()`.

/** Selector options shown in Settings → Appearance. */
export const EMOJI_PACKS = [
  { id: 'twemoji', label: 'Twemoji' },
  { id: 'noto', label: 'Noto Color Emoji' },
  { id: 'fluent-3d', label: 'Fluent 3D' },
  { id: 'fluent-color', label: 'Fluent Color' },
  { id: 'fluent-flat', label: 'Fluent Flat' },
  { id: 'fluent-high-contrast', label: 'Fluent High Contrast' },
];

export const EMOJI_PACK_STORAGE_KEY = 'twilight-emoji-pack';
export const DEFAULT_EMOJI_PACK = 'twemoji';

const PACK_IDS = new Set(EMOJI_PACKS.map((pack) => pack.id));
const listeners = new Set();

let currentPack = null;

/** The persisted pack id (`twemoji` until the user picks otherwise). */
export function getEmojiPack() {
  if (currentPack) return currentPack;
  try {
    const stored = localStorage.getItem(EMOJI_PACK_STORAGE_KEY);
    currentPack = PACK_IDS.has(stored ?? '') ? stored : DEFAULT_EMOJI_PACK;
  } catch {
    currentPack = DEFAULT_EMOJI_PACK;
  }
  return currentPack;
}

/** Persists the pack choice and notifies every mounted emoji renderer. */
export function setEmojiPack(id) {
  if (!PACK_IDS.has(id)) return;
  currentPack = id;
  try {
    localStorage.setItem(EMOJI_PACK_STORAGE_KEY, id);
  } catch {
    // Storage can be unavailable in hardened webviews; the in-memory choice
    // still applies for this session.
  }
  for (const fn of listeners) fn();
}

/** Subscribes to emoji-pack changes; returns the unsubscribe function. */
export function onEmojiPackChange(fn) {
  listeners.add(fn);
  return () => listeners.delete(fn);
}
