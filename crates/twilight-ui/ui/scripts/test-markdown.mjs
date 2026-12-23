// XSS and formatting cover for the dependency-free Markdown renderer used by
// Modrinth/CurseForge description panes.
import test from 'node:test';
import assert from 'node:assert/strict';
import { renderInline, renderSafeMarkdown } from '../src/lib/markdown.js';

test('renders headings, emphasis, code, lists, quotes and fences', () => {
  const html = renderSafeMarkdown(
    [
      '# Sodium',
      '',
      'Fast **rendering** with *Sodium* and `code` plus ~~old~~ text.',
      '',
      '- one',
      '- two',
      '  - nested',
      '',
      '1. first',
      '2. second',
      '',
      '> quoted **line**',
      '',
      '```js',
      'const x = "<script>";',
      '```',
    ].join('\n'),
  );
  assert.match(html, /<h1>Sodium<\/h1>/);
  assert.match(html, /<strong>rendering<\/strong>/);
  assert.match(html, /<em>Sodium<\/em>/);
  assert.match(html, /<code>code<\/code>/);
  assert.match(html, /<del>old<\/del>/);
  assert.match(html, /<ul><li>one<\/li><li>two<ul><li>nested<\/li><\/ul><\/li><\/ul>/);
  assert.match(html, /<ol><li>first<\/li><li>second<\/li><\/ol>/);
  assert.match(html, /<blockquote><p>quoted <strong>line<\/strong><\/p><\/blockquote>/);
  assert.match(html, /<pre><code class="language-js">const x = &quot;&lt;script&gt;&quot;;<\/code><\/pre>/);
  assert.doesNotMatch(html, /<script/i);
});

test('renders safe Markdown links and images with validated HTTPS URLs', () => {
  const html = renderSafeMarkdown(
    '![Sodium icon](https://cdn.modrinth.com/data/icon.png) and [Project](https://modrinth.com/mod/sodium)',
  );
  assert.match(
    html,
    /<img src="https:\/\/cdn\.modrinth\.com\/data\/icon\.png" alt="Sodium icon" loading="lazy" referrerpolicy="no-referrer">/,
  );
  assert.match(
    html,
    /<a href="https:\/\/modrinth\.com\/mod\/sodium" data-md-href="https:\/\/modrinth\.com\/mod\/sodium" rel="noopener noreferrer nofollow">Project<\/a>/,
  );
  assert.equal(
    renderInline('[relative](/mod/sodium)'),
    '<a href="https://modrinth.com/mod/sodium" data-md-href="https://modrinth.com/mod/sodium" rel="noopener noreferrer nofollow">relative</a>',
  );
});

test('renders harmless author HTML without dumping raw tags', () => {
  const html = renderSafeMarkdown(
    [
      '<center>',
      '<img src="https://cdn.modrinth.com/data/banner.png" alt="Banner" />',
      '</center>',
      '<p align="center">Hello <b>world</b><br>second line</p>',
    ].join('\n'),
  );
  assert.match(html, /<p class="md-center"><img src="https:\/\/cdn\.modrinth\.com\/data\/banner\.png" alt="Banner" loading="lazy" referrerpolicy="no-referrer"><\/p>/);
  assert.match(html, /<p class="md-center">Hello <strong>world<\/strong><br>second line<\/p>/);
  assert.doesNotMatch(html, /<(?:center|b)\b/i);
  assert.doesNotMatch(html, /&lt;\/?(?:center|p|img|b)\b/i);
});

test('strips unsafe HTML, attributes, and dangerous URL schemes', () => {
  const cases = [
    '<img src="x" onerror="alert(1)">',
    '<img src="javascript:alert(1)" alt="bad">',
    '<a href="javascript:alert(1)">click</a>',
    '<script>alert(1)</script>',
    '<iframe src="https://evil.example"></iframe>',
    '<svg onload="alert(1)"><text>svg</text></svg>',
    '<div style="background:url(javascript:alert(1))" onclick="alert(1)">styled</div>',
    '[link](javascript:alert(1))',
    '[link](data:text/html,<script>alert(1)</script>)',
    '![bad](data:image/svg+xml,<svg onload=alert(1)>)',
    '![bad](http://cdn.example/x.png)',
    '[<img src=x onerror=alert(1)>](https://example.com)',
  ];
  for (const source of cases) {
    const html = renderSafeMarkdown(source);
    assert.doesNotMatch(html, /<(?:script|iframe|svg|style)\b/i, source);
    assert.doesNotMatch(html, /\son[a-z]+\s*=/i, source);
    assert.doesNotMatch(html, /style\s*=/i, source);
    assert.doesNotMatch(html, /(?:src|href|data-md-href)\s*=\s*["']?\s*(?:javascript|data|vbscript):/i, source);
  }
  const img = renderSafeMarkdown('<img src="x" onerror="alert(1)">');
  assert.doesNotMatch(img, /onerror/i);
  assert.match(img, /<img src="https:\/\/modrinth\.com\/x" alt="" loading="lazy" referrerpolicy="no-referrer">/);
  assert.equal(renderInline('[link](javascript:alert)'), 'link');
  assert.equal(renderInline('![bad](data:image/png;base64,AAAA)'), 'bad');
});

test('decodes entities only as escaped text, never as live markup', () => {
  const html = renderSafeMarkdown('&lt;script&gt;alert(1)&lt;/script&gt; &amp; &copy;');
  assert.doesNotMatch(html, /<script/i);
  assert.match(html, /&lt;script&gt;alert\(1\)&lt;\/script&gt;/);
  assert.match(html, /&amp;/);
  assert.match(html, /©/);
});

test('handles nested formatting, task lists, and malformed input safely', () => {
  assert.match(
    renderInline('**bold [link](https://example.com)**'),
    /<strong>bold <a href="https:\/\/example\.com\/" data-md-href="https:\/\/example\.com\/" rel="noopener noreferrer nofollow">link<\/a><\/strong>/,
  );
  assert.match(renderSafeMarkdown('- [x] done\n- [ ] todo'), /<input type="checkbox" disabled checked> done/);
  assert.match(renderSafeMarkdown('- [ ] todo'), /<input type="checkbox" disabled> todo/);
  assert.doesNotThrow(() => renderSafeMarkdown('<'.repeat(10000)));
  assert.doesNotThrow(() => renderSafeMarkdown('['.repeat(5000) + ']('.repeat(5000)));
  assert.equal(renderSafeMarkdown(''), '');
  assert.equal(renderSafeMarkdown(null), '');
});
