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
  const escaped = resolveThemeName('\\samekosaba');
  assert.equal(escaped.kind, 'custom');
  assert.equal(escaped.name, 'samekosaba');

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

test('registry stays extensible with two unique secrets', () => {
  assert.equal(HIDDEN_THEMES.length, 2);
  assert.equal(new Set(HIDDEN_THEMES.map((theme) => theme.id)).size, 2);
  const sameko = HIDDEN_THEMES.find((theme) => theme.id === 'samekosaba');
  const badapple = HIDDEN_THEMES.find((theme) => theme.id === 'badapple');
  assert.equal(sameko.iconPack, 'fluent_dark');
  assert.equal(sameko.tokens.accent1, '#5ce1e6');
  assert.equal(badapple.egg, 'badapple');
  assert.equal(badapple.tokens.bg1, '#000000');
  assert.equal(badapple.tokens.accent1, '#ffffff');
});
