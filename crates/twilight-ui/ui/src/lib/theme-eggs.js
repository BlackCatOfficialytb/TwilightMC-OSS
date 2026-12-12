// Hidden theme / easter-egg registry. Pure data + name resolution, kept
// DOM-free so `node --test` can exercise the escape rules without a browser.
//
// Adding a secret theme later: append one entry here. `aliases` are matched
// case-insensitively against the Custom Theme name field after Unicode NFC
// normalization; a leading backslash always opts out of the egg and saves a
// literal custom theme instead.

export const HIDDEN_THEMES = [
  {
    id: 'samekosaba',
    label: 'Sameko Saba',
    aliases: ['samekosaba'],
    dark: true,
    // Fluent (Auto) is remapped to the dark pack while this theme is active.
    iconPack: 'fluent_dark',
    egg: null,
    tokens: {
      bg1: '#0b1626',
      bg2: '#13233b',
      bg3: '#1b3152',
      border1: '#294670',
      fg1: '#f0f9ff',
      fg2: '#93c5fd',
      accent1: '#5ce1e6',
      accent2: '#facc15',
    },
    swatch: ['#0b1626', '#1b3152', '#5ce1e6'],
    accent: '#5ce1e6',
    suggested: [
      { name: 'Shark Aqua', hex: '#5ce1e6' },
      { name: 'Sky Fin', hex: '#38bdf8' },
      { name: 'Star Gold', hex: '#facc15' },
      { name: 'Coral Blush', hex: '#fb7185' },
      { name: 'Seafoam', hex: '#2dd4bf' },
    ],
  },
  {
    id: 'samekosaba-winter',
    label: 'Sameko Saba (Winter Outfit)',
    aliases: ['samekosabawinter', 'samekosaba-winter', 'sabawinter'],
    dark: true,
    // Fluent (Auto) is remapped to the dark pack while this theme is active.
    iconPack: 'fluent_dark',
    egg: null,
    tokens: {
      bg1: '#0e1726',
      bg2: '#16243a',
      bg3: '#1f314d',
      border1: '#2f486e',
      fg1: '#f8fafc',
      fg2: '#cbd5e1',
      accent1: '#d92638',
      accent2: '#38bdf8',
    },
    swatch: ['#0e1726', '#1f314d', '#d92638'],
    accent: '#d92638',
    suggested: [
      { name: 'Crimson Scarf', hex: '#d92638' },
      { name: 'Saba Cyan', hex: '#38bdf8' },
      { name: 'Brass Lantern', hex: '#e0a943' },
      { name: 'Sailor Navy', hex: '#3b82f6' },
      { name: 'Ribbon Rose', hex: '#fb7185' },
    ],
  },
  {
    id: 'badapple',
    label: 'Bad Apple!!',
    aliases: ['badapple', 'taote', 'táo tệ'],
    dark: true,
    iconPack: null,
    egg: 'badapple',
    tokens: {
      bg1: '#000000',
      bg2: '#0a0a0a',
      bg3: '#171717',
      border1: '#333333',
      fg1: '#ffffff',
      fg2: '#a3a3a3',
      accent1: '#ffffff',
      accent2: '#d4d4d4',
    },
    swatch: ['#000000', '#171717', '#ffffff'],
    accent: '#ffffff',
    suggested: [
      { name: 'Ink White', hex: '#ffffff' },
      { name: 'Ash', hex: '#a3a3a3' },
    ],
  },
  {
    id: 'hatsunemiku',
    label: 'Hatsune Miku',
    aliases: ['hatsunemiku'],
    dark: true,
    iconPack: 'fluent_dark',
    egg: null,
    tokens: {
      bg1: '#11181c',
      bg2: '#1a242a',
      bg3: '#24323a',
      border1: '#314652',
      fg1: '#f0fdfa',
      fg2: '#99c2c4',
      accent1: '#39c5bb',
      accent2: '#e12885',
    },
    swatch: ['#11181c', '#24323a', '#39c5bb'],
    accent: '#39c5bb',
    suggested: [
      { name: 'Miku Teal', hex: '#39c5bb' },
      { name: 'Magenta', hex: '#e12885' },
      { name: 'Electric Cyan', hex: '#00e5ff' },
      { name: 'Sky Blue', hex: '#7dd3fc' },
      { name: 'Pink', hex: '#f472b6' },
    ],
  },
  {
    id: 'kurageuroa',
    label: 'Kurage Uroa',
    aliases: ['kurageuroa'],
    dark: true,
    iconPack: 'fluent_dark',
    egg: null,
    tokens: {
      bg1: '#0d0f1e',
      bg2: '#151830',
      bg3: '#1e2345',
      border1: '#2e3666',
      fg1: '#f1f5ff',
      fg2: '#9ba8d9',
      accent1: '#7dd3fc',
      accent2: '#a78bfa',
    },
    swatch: ['#0d0f1e', '#1e2345', '#7dd3fc'],
    accent: '#7dd3fc',
    suggested: [
      { name: 'Bioluminescent Cyan', hex: '#7dd3fc' },
      { name: 'Jellyfish Lavender', hex: '#a78bfa' },
      { name: 'Deep Sea Blue', hex: '#60a5fa' },
      { name: 'Wisteria', hex: '#c4b5fd' },
      { name: 'Sky Glow', hex: '#38bdf8' },
    ],
  },
  {
    id: 'mintfantome',
    label: 'Mint Fantôme',
    aliases: ['mintfantome'],
    dark: true,
    iconPack: 'fluent_dark',
    egg: null,
    tokens: {
      bg1: '#0e1b18',
      bg2: '#152823',
      bg3: '#1d362f',
      border1: '#2b4e44',
      fg1: '#ecfdf5',
      fg2: '#99ccb8',
      accent1: '#5eead4',
      accent2: '#fde68a',
    },
    swatch: ['#0e1b18', '#1d362f', '#5eead4'],
    accent: '#5eead4',
    suggested: [
      { name: 'Phantom Mint', hex: '#5eead4' },
      { name: 'Spectral Gold', hex: '#fde68a' },
      { name: 'Seafoam', hex: '#6ee7b7' },
      { name: 'Teal Wisp', hex: '#2dd4bf' },
      { name: 'Rose Spirit', hex: '#f472b6' },
    ],
  },
];

/** Registry lookup by id; null for an unknown secret. */
export function hiddenThemeById(id) {
  return HIDDEN_THEMES.find((theme) => theme.id === id) ?? null;
}

function normalizeEggName(name) {
  return String(name ?? '')
    .normalize('NFC')
    .trim()
    .toLowerCase();
}

/**
 * Splits the optional backslash opt-out from a builder name. Exactly one
 * leading `\` is stripped; `\samekosaba` becomes the literal `samekosaba`
 * and `\\foo` becomes `\foo`.
 */
export function splitThemeNameEscape(name) {
  const raw = String(name ?? '');
  return raw.startsWith('\\')
    ? { escaped: true, name: raw.slice(1) }
    : { escaped: false, name: raw };
}

/** The hidden theme whose id/alias matches `name`, or null. */
export function matchHiddenTheme(name) {
  const needle = normalizeEggName(name);
  if (!needle) return null;
  return (
    HIDDEN_THEMES.find((theme) =>
      theme.aliases.some((alias) => normalizeEggName(alias) === needle),
    ) ?? null
  );
}

/**
 * The one decision the Custom Theme builder needs: a hidden theme to unlock
 * (only without a leading `\`) or a literal custom-theme name.
 */
export function resolveThemeName(name) {
  const { escaped, name: literal } = splitThemeNameEscape(name);
  if (!escaped) {
    const hidden = matchHiddenTheme(literal);
    if (hidden) return { kind: 'hidden', theme: hidden };
  }
  return { kind: 'custom', name: literal };
}

/** Adds `id` to an unlock list once, preserving discovery order. */
export function mergeUnlockedTheme(current, id) {
  const list = Array.isArray(current)
    ? current.filter((entry) => typeof entry === 'string')
    : [];
  return list.includes(id) ? list : [...list, id];
}

/** Filters an unlock list down to registered secrets, registry order. */
export function unlockedHiddenThemes(ids) {
  const unlocked = new Set(Array.isArray(ids) ? ids : []);
  return HIDDEN_THEMES.filter((theme) => unlocked.has(theme.id));
}
