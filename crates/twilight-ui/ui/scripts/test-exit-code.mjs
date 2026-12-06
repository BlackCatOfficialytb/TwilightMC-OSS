// Exit-code formatting tests: Fluent must never thousand-group a technical
// status code, and the hex form must match Windows' unsigned_abs convention.
import test from 'node:test';
import assert from 'node:assert/strict';
import { readFileSync } from 'node:fs';
import { FluentBundle, FluentResource } from '@fluent/bundle';
import { formatExitCodeArgs, formatExitCodeLine } from '../src/lib/exit-code.js';

// Match i18n.svelte.ts: no bidi isolation marks around placeables.
const fallback = new FluentBundle('en-US', { useIsolating: false });
const resource = new FluentResource(
  readFileSync(
    new URL('../../../../locales/en-US/main.ftl', import.meta.url),
    'utf8',
  ),
);
const errors = fallback.addResource(resource);
assert.deepEqual(errors, [], 'en-US main.ftl must parse cleanly');

function translate(id, args) {
  const message = fallback.getMessage(id);
  assert.ok(message?.value, `missing ${id}`);
  const formatErrors = [];
  return fallback.formatPattern(message.value, args, formatErrors);
}

test('negative Windows status keeps its digits and unsigned hex', () => {
  const args = formatExitCodeArgs(-1073741510);
  assert.deepEqual(args, { code: '-1073741510', hex: '3FFFFEC6' });
  assert.equal(
    formatExitCodeLine(translate, -1073741510),
    'Launcher discovered that the process had terminated, with exit code -1073741510, or 0x3FFFFEC6.',
  );
});

test('zero and positive codes stay compact', () => {
  assert.equal(
    formatExitCodeLine(translate, 0),
    'Launcher discovered that the process had terminated, with exit code 0, or 0x0.',
  );
  assert.equal(
    formatExitCodeLine(translate, 1),
    'Launcher discovered that the process had terminated, with exit code 1, or 0x1.',
  );
});

test('the placeholder receives strings, never bare numbers', () => {
  const args = formatExitCodeArgs(-1073741510);
  assert.equal(typeof args.code, 'string');
  assert.equal(typeof args.hex, 'string');
});
