// Christmas seasonal switching, kept DOM-free so node:test can verify the
// dark/light polarity and the restore rules without a browser. `theme.ts`
// owns the localStorage side and calls these pure planners.

export const CHRISTMAS_DARK = 'christmas-dark';
export const CHRISTMAS_LIGHT = 'christmas-light';

/** JS `Date#getMonth()` value for December. */
export function isDecember(month) {
  return month === 11;
}

export function isChristmasTheme(id) {
  return id === CHRISTMAS_DARK || id === CHRISTMAS_LIGHT;
}

/** The Christmas preset matching the current ground's polarity. */
export function christmasThemeFor(dark) {
  return dark ? CHRISTMAS_DARK : CHRISTMAS_LIGHT;
}

/**
 * Decides what a startup/toggle check should do.
 *
 * - enabled + December + non-Christmas theme: apply the matching Christmas
 *   preset and remember the current theme as `preSeasonalTheme`.
 * - enabled + outside December: restore a previously remembered theme.
 * - disabled: restore a previously remembered theme (if any).
 * - already on a Christmas theme in December: leave it alone.
 *
 * Returns `{ kind: 'apply', theme, preSeasonalTheme }`,
 * `{ kind: 'restore', theme }`, or `{ kind: 'none' }`.
 */
export function planSeasonalTheme({
  enabled,
  month,
  currentTheme,
  dark,
  preSeasonalTheme = null,
}) {
  if (!enabled) {
    return preSeasonalTheme
      ? { kind: 'restore', theme: preSeasonalTheme }
      : { kind: 'none' };
  }
  if (isDecember(month)) {
    if (isChristmasTheme(currentTheme)) return { kind: 'none' };
    // Never remember a Christmas theme as the "original" - that would make
    // the restore a no-op (or bounce between the two festive presets).
    const previous =
      preSeasonalTheme && !isChristmasTheme(preSeasonalTheme)
        ? preSeasonalTheme
        : currentTheme;
    return {
      kind: 'apply',
      theme: christmasThemeFor(dark),
      preSeasonalTheme: previous,
    };
  }
  return preSeasonalTheme
    ? { kind: 'restore', theme: preSeasonalTheme }
    : { kind: 'none' };
}

/** Whether the opt-in December suggestion banner should render. */
export function shouldShowDecemberBanner({
  month,
  enabled,
  currentTheme,
  dismissed,
}) {
  return (
    isDecember(month) &&
    !enabled &&
    !isChristmasTheme(currentTheme) &&
    !dismissed
  );
}
