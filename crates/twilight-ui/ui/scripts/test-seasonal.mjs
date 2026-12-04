// Pure-logic tests for the opt-in December seasonal switch. Run with:
//   npm --prefix crates/twilight-ui/ui run test:theme
import test from 'node:test';
import assert from 'node:assert/strict';
import {
  CHRISTMAS_DARK,
  CHRISTMAS_LIGHT,
  christmasThemeFor,
  isChristmasTheme,
  planSeasonalTheme,
  shouldShowDecemberBanner,
} from '../src/lib/seasonal.js';

test('December maps dark to christmas-dark and light to christmas-light', () => {
  assert.deepEqual(
    planSeasonalTheme({ enabled: true, month: 11, currentTheme: 'nord', dark: true }),
    { kind: 'apply', theme: CHRISTMAS_DARK, preSeasonalTheme: 'nord' },
  );
  assert.deepEqual(
    planSeasonalTheme({
      enabled: true,
      month: 11,
      currentTheme: 'twilight-light',
      dark: false,
    }),
    { kind: 'apply', theme: CHRISTMAS_LIGHT, preSeasonalTheme: 'twilight-light' },
  );
});

test('outside December restores the remembered original theme', () => {
  assert.deepEqual(
    planSeasonalTheme({
      enabled: true,
      month: 2,
      currentTheme: CHRISTMAS_DARK,
      dark: true,
      preSeasonalTheme: 'nord',
    }),
    { kind: 'restore', theme: 'nord' },
  );
});

test('disabling restores the remembered original theme', () => {
  assert.deepEqual(
    planSeasonalTheme({
      enabled: false,
      month: 11,
      currentTheme: CHRISTMAS_LIGHT,
      dark: false,
      preSeasonalTheme: 'tokyo-night',
    }),
    { kind: 'restore', theme: 'tokyo-night' },
  );
});

test('already being on a Christmas theme is left alone in December', () => {
  assert.deepEqual(
    planSeasonalTheme({
      enabled: true,
      month: 11,
      currentTheme: CHRISTMAS_LIGHT,
      dark: false,
    }),
    { kind: 'none' },
  );
});

test('a Christmas theme is never remembered as the original', () => {
  assert.deepEqual(
    planSeasonalTheme({
      enabled: true,
      month: 11,
      currentTheme: 'nord',
      dark: true,
      preSeasonalTheme: CHRISTMAS_LIGHT,
    }),
    { kind: 'apply', theme: CHRISTMAS_DARK, preSeasonalTheme: 'nord' },
  );
});

test('no remembered theme means nothing to restore', () => {
  assert.deepEqual(
    planSeasonalTheme({ enabled: true, month: 5, currentTheme: CHRISTMAS_DARK, dark: true }),
    { kind: 'none' },
  );
  assert.deepEqual(
    planSeasonalTheme({ enabled: false, month: 11, currentTheme: 'nord', dark: true }),
    { kind: 'none' },
  );
});

test('the December banner respects enablement, active theme and dismissal', () => {
  assert.equal(
    shouldShowDecemberBanner({ month: 11, enabled: false, currentTheme: 'nord', dismissed: false }),
    true,
  );
  assert.equal(
    shouldShowDecemberBanner({ month: 11, enabled: true, currentTheme: 'nord', dismissed: false }),
    false,
  );
  assert.equal(
    shouldShowDecemberBanner({
      month: 11,
      enabled: false,
      currentTheme: CHRISTMAS_DARK,
      dismissed: false,
    }),
    false,
  );
  assert.equal(
    shouldShowDecemberBanner({ month: 11, enabled: false, currentTheme: 'nord', dismissed: true }),
    false,
  );
  assert.equal(
    shouldShowDecemberBanner({ month: 0, enabled: false, currentTheme: 'nord', dismissed: false }),
    false,
  );
});

test('Christmas helpers match the preset ids', () => {
  assert.equal(christmasThemeFor(true), CHRISTMAS_DARK);
  assert.equal(christmasThemeFor(false), CHRISTMAS_LIGHT);
  assert.equal(isChristmasTheme(CHRISTMAS_DARK), true);
  assert.equal(isChristmasTheme(CHRISTMAS_LIGHT), true);
  assert.equal(isChristmasTheme('nord'), false);
});
