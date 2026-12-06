// Pure-logic tests for the hidden-theme easter eggs. Run with:
//   npm --prefix crates/twilight-ui/ui run test:theme
// No DOM, no bundler: the registry lives in theme-eggs.js precisely so the
// backslash opt-out and alias rules stay testable.
import test from 'node:test';
import assert from 'node:assert/strict';
import {
  HIDDEN_THEMES,
  mergeUnlockedTheme,
  resolveThemeName,
  unlockedHiddenThemes,
} from '../src/lib/theme-eggs.js';

test('a leading backslash saves a literal theme and never triggers the egg', () => {
  for (const name of [
    'samekosaba',
    'samekosabawinter',
    'badapple',
    'taote',
    'táo tệ',
    'hatsunemiku',
    'kurageuroa',
    'mintfantome',
  ]) {
    const escaped = resolveThemeName(`\\${name}`);
    assert.equal(escaped.kind, 'custom', name);
    assert.equal(escaped.name, name, name);
  }

  const double = resolveThemeName('\\\\foo');
  assert.equal(double.kind, 'custom');
  assert.equal(double.name, '\\foo');
});

test('samekosaba unlocks the hidden theme case-insensitively', () => {
  for (const name of ['samekosaba', 'SamekoSaba', '  SAMEKOSABA  ']) {
    const resolved = resolveThemeName(name);
    assert.equal(resolved.kind, 'hidden');
    assert.equal(resolved.theme.id, 'samekosaba');
  }
});

test('badapple / taote / táo tệ all unlock Bad Apple!!', () => {
  const names = ['badapple', 'BadApple', 'taote', 'táo tệ', 'táo tệ'.normalize('NFD')];
  for (const name of names) {
    const resolved = resolveThemeName(name);
    assert.equal(resolved.kind, 'hidden', name);
    assert.equal(resolved.theme.id, 'badapple', name);
  }
});

test('samekosabawinter aliases unlock the Winter Outfit theme', () => {
  for (const name of [
    'samekosabawinter',
    'SamekoSabaWinter',
    'samekosaba-winter',
    '  SAMEKOSABA-WINTER  ',
    'sabawinter',
  ]) {
    const resolved = resolveThemeName(name);
    assert.equal(resolved.kind, 'hidden', name);
    assert.equal(resolved.theme.id, 'samekosaba-winter', name);
  }
  // The existing summer outfit keeps its own trigger.
  assert.equal(resolveThemeName('samekosaba').theme.id, 'samekosaba');
});

test('hatsunemiku, kurageuroa and mintfantome unlock their secrets', () => {
  const cases = [
    ['hatsunemiku', 'hatsunemiku'],
    ['HatsuneMiku', 'hatsunemiku'],
    ['kurageuroa', 'kurageuroa'],
    ['KURAGEUROA', 'kurageuroa'],
    ['mintfantome', 'mintfantome'],
    ['MintFantome', 'mintfantome'],
  ];
  for (const [name, id] of cases) {
    const resolved = resolveThemeName(name);
    assert.equal(resolved.kind, 'hidden', name);
    assert.equal(resolved.theme.id, id, name);
  }
});

test('ordinary names stay custom themes', () => {
  assert.deepEqual(resolveThemeName('My Theme'), { kind: 'custom', name: 'My Theme' });
  assert.deepEqual(resolveThemeName(''), { kind: 'custom', name: '' });
});

test('unlock state dedupes and filters unknown ids', () => {
  const once = mergeUnlockedTheme([], 'samekosaba');
  assert.deepEqual(once, ['samekosaba']);
  assert.deepEqual(mergeUnlockedTheme(once, 'samekosaba'), ['samekosaba']);

  const both = mergeUnlockedTheme(mergeUnlockedTheme([], 'badapple'), 'samekosaba');
  assert.deepEqual(
    unlockedHiddenThemes([...both, 'not-a-theme']).map((theme) => theme.id),
    ['samekosaba', 'badapple'],
  );
});

test('registry stays extensible with six unique secrets', () => {
  assert.equal(HIDDEN_THEMES.length, 6);
  assert.equal(new Set(HIDDEN_THEMES.map((theme) => theme.id)).size, 6);
  for (const id of [
    'samekosaba',
    'samekosaba-winter',
    'hatsunemiku',
    'kurageuroa',
    'mintfantome',
  ]) {
    assert.equal(HIDDEN_THEMES.find((theme) => theme.id === id).iconPack, 'fluent_dark', id);
  }

  const sameko = HIDDEN_THEMES.find((theme) => theme.id === 'samekosaba');
  const winter = HIDDEN_THEMES.find((theme) => theme.id === 'samekosaba-winter');
  const badapple = HIDDEN_THEMES.find((theme) => theme.id === 'badapple');
  const miku = HIDDEN_THEMES.find((theme) => theme.id === 'hatsunemiku');
  const kurage = HIDDEN_THEMES.find((theme) => theme.id === 'kurageuroa');
  const mint = HIDDEN_THEMES.find((theme) => theme.id === 'mintfantome');

  assert.equal(sameko.tokens.accent1, '#5ce1e6');
  assert.equal(winter.label, 'Sameko Saba (Winter Outfit)');
  assert.deepEqual(winter.tokens, {
    bg1: '#0e1726',
    bg2: '#16243a',
    bg3: '#1f314d',
    border1: '#2f486e',
    fg1: '#f8fafc',
    fg2: '#cbd5e1',
    accent1: '#d92638',
    accent2: '#38bdf8',
  });
  assert.deepEqual(winter.swatch, ['#0e1726', '#1f314d', '#d92638']);
  assert.deepEqual(winter.suggested, [
    { name: 'Crimson Scarf', hex: '#d92638' },
    { name: 'Saba Cyan', hex: '#38bdf8' },
    { name: 'Brass Lantern', hex: '#e0a943' },
    { name: 'Sailor Navy', hex: '#3b82f6' },
    { name: 'Ribbon Rose', hex: '#fb7185' },
  ]);
  assert.equal(badapple.egg, 'badapple');
  assert.equal(badapple.tokens.bg1, '#000000');
  assert.equal(badapple.tokens.border1, '#333333');
  assert.equal(badapple.tokens.accent1, '#ffffff');
  assert.equal(miku.tokens.bg1, '#11181c');
  assert.equal(miku.tokens.accent1, '#39c5bb');
  assert.equal(miku.tokens.accent2, '#e12885');
  assert.equal(kurage.tokens.bg1, '#0d0f1e');
  assert.equal(kurage.tokens.accent1, '#7dd3fc');
  assert.equal(kurage.tokens.accent2, '#a78bfa');
  assert.equal(mint.tokens.bg1, '#0e1b18');
  assert.equal(mint.tokens.accent1, '#5eead4');
  assert.equal(mint.tokens.accent2, '#fde68a');
});
