# Emoji pack assets

TwilightMC vendors only the same strict codepoint subset the interface and
icon picker use (`TWEMOJI_ASSETS` in `src/lib/twemoji.js`), not the full
upstream catalogs. Packs are selected in Settings → Appearance; Twemoji is the
default and every pack falls back to it.

## Noto Color Emoji (`noto/`)

Official 128×128 PNGs from
[googlefonts/noto-emoji](https://github.com/googlefonts/noto-emoji), licensed
**Apache-2.0** (see `NOTO-LICENSE.txt`). Files are named
`<lowercase-hex-codepoints>.png`.

## Fluent Emoji (`fluent/`)

Official artwork from
[microsoft/fluentui-emoji](https://github.com/microsoft/fluentui-emoji),
licensed **MIT** (see `FLUENT-LICENSE.txt`):

- `color/`, `flat/`, `high-contrast/` — upstream SVGs, vendored verbatim.
- `3d/` — upstream PNGs resized to 128×128 and saved as lossless WebP.

Files are named `<lowercase-hex-codepoints>.<ext>`.

Attribution is kept in the repository root `CREDITS.md` for as long as these
assets ship.
