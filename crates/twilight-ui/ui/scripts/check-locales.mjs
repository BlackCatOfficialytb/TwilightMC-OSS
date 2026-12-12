// Locale gate — en-US is the authoritative source of truth.
//
//  1. Scan every .svelte/.ts/.js file in src/ for static t('key') calls and for
//     explicitly declared dynamic key families, and FAIL if a UI key is not
//     defined in locales/en-US/main.ftl. This is the check that catches the
//     raw-Fluent-key bug: comparing only en-US to vi-VN passes when *both*
//     catalogs forgot a key that the UI actually uses.
//  2. Validate Fluent syntax (and duplicate ids) across every locales/*/.ftl.
//  3. Require shipped translations (vi-VN) to cover en-US; report the backlog
//     of the other catalogs without blocking the build.
import { readFileSync, readdirSync, statSync } from 'node:fs';
import { fileURLToPath } from 'node:url';
import { dirname, join, relative } from 'node:path';
import { FluentBundle, FluentResource } from '@fluent/bundle';

const here = dirname(fileURLToPath(import.meta.url));
const locales = join(here, '../../../../locales');
const src = join(here, '../src');
const shipped = ['en-US', 'vi-VN'];

let failed = false;
function fail(message) {
  console.error(message);
  failed = true;
}

function parseCatalog(loc) {
  const raw = readFileSync(join(locales, loc, 'main.ftl'), 'utf8').replace(/^\uFEFF/, '');
  const resource = new FluentResource(raw);
  const starts = raw
    .split(/\r?\n/)
    .filter((line) => /^-?[A-Za-z][A-Za-z0-9_-]*[ \t]*=/.test(line)).length;
  if (starts !== resource.body.length) {
    fail(`${loc}/main.ftl: ${starts} message start(s) but ${resource.body.length} parsed — Fluent syntax error(s) present.`);
  }
  const ids = new Set();
  const duplicates = new Set();
  for (const entry of resource.body) {
    if (ids.has(entry.id)) duplicates.add(entry.id);
    ids.add(entry.id);
  }
  if (duplicates.size) {
    fail(`${loc}/main.ftl: duplicate key(s):\n  ${[...duplicates].join('\n  ')}`);
  }
  const bundle = new FluentBundle(loc, { useIsolating: false });
  const errors = bundle.addResource(resource);
  if (errors.length) {
    fail(`${loc}/main.ftl: Fluent bundle error(s):\n  ${errors.map(String).join('\n  ')}`);
  }
  return { ids, count: ids.size };
}

const catalogs = {};
for (const entry of readdirSync(locales)) {
  const dir = join(locales, entry);
  if (!statSync(dir).isDirectory()) continue;
  try {
    catalogs[entry] = parseCatalog(entry);
  } catch (error) {
    fail(`${entry}/main.ftl: cannot read/parse: ${error}`);
  }
}
if (!catalogs['en-US']) {
  fail('locales/en-US/main.ftl is required as the canonical baseline.');
  process.exit(1);
}

function sourceFiles(dir) {
  const out = [];
  for (const entry of readdirSync(dir)) {
    const path = join(dir, entry);
    if (statSync(path).isDirectory()) out.push(...sourceFiles(path));
    else if (/\.(svelte|ts|js)$/.test(entry)) out.push(path);
  }
  return out;
}

// Dynamic key families are declared explicitly: these prefixes cover the
// arrays/maps and t(variable) call sites that a static literal scan cannot
// resolve. Any kebab-case string literal in src/ using one of them is treated
// as a required key, so a new family member cannot silently render raw.
const dynamicPrefixes = [
  'status-', 'nav-', 'page-', 'mode-', 'client-', 'home-', 'cas-',
  'common-', 'action-', 'install-', 'toast-', 'prompt-', 'dialog-',
  'filter-', 'delete-', 'logs-', 'browser-search-', 'modrinth-category-',
  'modrinth-sort-', 'wizard-import-', 'server-state-', 'theme-preset-',
  'icon-pack-', 'pack-hint-', 'emoji-pack-', 'settings-token-', 'settings-folder-',
];
// DOM ids / CSS-ish literals that happen to look like key ids.
const ignoredLiterals = new Set([
  'cas-links-toggle',
  'wizard-import-source',
  'wizard-import-name',
  'wizard-import-group',
]);

const usedKeys = new Set();
const missingAt = new Map();
let dynamicCalls = 0;
for (const file of sourceFiles(src)) {
  const text = readFileSync(file, 'utf8');
  for (const match of text.matchAll(/\bt\(\s*(['"])([^'"\n$]+?)\1\s*[,)]/g)) {
    usedKeys.add(match[2]);
    if (!missingAt.has(match[2])) missingAt.set(match[2], relative(src, file));
  }
  dynamicCalls += [...text.matchAll(/\bt\(\s*(?!['"`])/g)].length;
  for (const match of text.matchAll(/['"`]([a-z][a-z0-9]*(?:-[a-z0-9]+)+)['"`]/g)) {
    const key = match[1];
    if (ignoredLiterals.has(key)) continue;
    if (dynamicPrefixes.some((prefix) => key.startsWith(prefix))) usedKeys.add(key);
  }
}

const missingInEnglish = [...usedKeys].filter((key) => !catalogs['en-US'].ids.has(key)).sort();
if (missingInEnglish.length) {
  fail(
    `UI uses ${missingInEnglish.length} key(s) missing from locales/en-US/main.ftl:\n  ` +
      missingInEnglish.map((key) => `${key} (${missingAt.get(key) ?? 'dynamic family'})`).join('\n  '),
  );
}

for (const loc of shipped.slice(1)) {
  const ids = catalogs[loc]?.ids;
  if (!ids) {
    fail(`${loc}/main.ftl is missing (shipped catalog).`);
    continue;
  }
  const missing = [...catalogs['en-US'].ids].filter((key) => !ids.has(key)).sort();
  if (missing.length) {
    fail(`${loc}/main.ftl is missing ${missing.length} en-US key(s):\n  ${missing.join('\n  ')}`);
  }
  const extra = [...ids].filter((key) => !catalogs['en-US'].ids.has(key)).sort();
  if (extra.length) {
    console.warn(`[i18n] ${loc}/main.ftl has ${extra.length} key(s) not in en-US: ${extra.slice(0, 8).join(', ')}`);
  }
}

const backlog = [];
for (const [loc, catalog] of Object.entries(catalogs)) {
  if (loc === 'en-US' || shipped.includes(loc)) continue;
  const missing = [...catalogs['en-US'].ids].filter((key) => !catalog.ids.has(key));
  if (missing.length) backlog.push(`${loc}: ${missing.length}`);
}
if (backlog.length) {
  console.warn(`[i18n] Crowdin backlog (untranslated en-US key counts): ${backlog.join(', ')}`);
}


// ---- raw-emoji / Twemoji asset checks (no tofu boxes) ----
// Raw Unicode emoji must not appear in locale strings; glyphs render through
// <LauncherIcon /> / <Twemoji />. U+FE0F is normalized, never standalone.
const EMOJI_RE = /[\u{1F000}-\u{1FAFF}\u{1F300}-\u{1F64F}\u{1F680}-\u{1F6FF}\u{2600}-\u{27BF}\u{2B00}-\u{2BFF}\uFE0F\uFE0E]/u;
const FE0F_RE = /\uFE0F/g;
function stripFE0F(s) { return String(s ?? '').replace(FE0F_RE, ''); }

for (const [loc, catalog] of Object.entries(catalogs)) {
  const ftlPath = join(locales, loc, 'main.ftl');
  let raw = '';
  try { raw = readFileSync(ftlPath, 'utf8'); } catch { continue; }
  for (const [i, line] of raw.replace(/^\uFEFF/, '').split(/\r?\n/).entries()) {
    if (EMOJI_RE.test(line)) fail(`${loc}/main.ftl:${i + 1}: raw emoji in locale string (route through Twemoji/LauncherIcon, no tofu): ${line.trim()}`);
    if (/\uFE0F|\uFE0E/.test(line)) fail(`${loc}/main.ftl:${i + 1}: standalone variation selector U+FE0F/U+FE0E (normalize before rendering): ${line.trim()}`);
  }
}

// every vendored Twemoji asset named in twemoji.js must exist as an SVG
const twemojiSrc = readFileSync(join(src, 'lib', 'twemoji.js'), 'utf8');
const assetBlock = twemojiSrc.match(/TWEMOJI_ASSETS = new Set\(\[([\s\S]*?)\]\)/);
if (assetBlock) {
  const keys = [...assetBlock[1].matchAll(/'([0-9a-f-]+)'/g)].map((m) => m[1]);
  const twemojiDir = join(here, '..', 'public', 'twemoji');
  let vendored = new Set();
  try { vendored = new Set(readdirSync(twemojiDir).filter((f) => f.endsWith('.svg')).map((f) => f.replace(/\.svg$/, ''))); } catch { /* dir missing */ }
  for (const key of keys) {
    const norm = stripFE0F(key);
    if (!vendored.has(norm)) fail(`Twemoji asset '${norm}.svg' listed in TWEMOJI_ASSETS but not vendored under public/twemoji/`);
  }

  // the optional emoji packs must cover the same strict subset; the runtime
  // would fall back to Twemoji, but shipping a half-filled pack is a bug.
  const optionalPacks = [
    ['emoji/noto', 'png'],
    ['emoji/fluent/3d', 'webp'],
    ['emoji/fluent/color', 'svg'],
    ['emoji/fluent/flat', 'svg'],
    ['emoji/fluent/high-contrast', 'svg'],
  ];
  for (const [rel, ext] of optionalPacks) {
    const dir = join(here, '..', 'public', rel);
    let files = new Set();
    try { files = new Set(readdirSync(dir)); } catch { /* dir missing */ }
    for (const key of keys) {
      const norm = stripFE0F(key);
      if (!files.has(`${norm}.${ext}`)) {
        fail(`emoji pack asset '${rel}/${norm}.${ext}' missing for TWEMOJI_ASSETS entry '${norm}'`);
      }
    }
  }
}
if (failed) process.exit(1);
console.log(
  `locales OK: ${catalogs['en-US'].count} en-US keys, ${usedKeys.size} UI keys used in code ` +
    `(${dynamicCalls} dynamic t() sites), ${shipped.length} shipped catalogs complete, ` +
    `${Object.keys(catalogs).length} catalogs parsed, 0 parse errors.`,
);
