// Safe, dependency-free Markdown + allowlisted HTML renderer for project
// descriptions. Every user-supplied string is escaped; only tags and
// attributes constructed by this module are emitted, so the result is safe
// for Svelte's {@html}. Raw HTML is reduced to a small allowlist (formatting,
// links, images, line breaks, and centered wrappers); everything else is
// stripped rather than shown as source text.

const ESCAPES = {
  '&': '&amp;',
  '<': '&lt;',
  '>': '&gt;',
  '"': '&quot;',
  "'": '&#39;',
};

const NAMED_ENTITIES = {
  amp: '&',
  apos: "'",
  bull: '\u2022',
  copy: '\u00a9',
  deg: '\u00b0',
  emdash: '\u2014',
  endash: '\u2013',
  euro: '\u20ac',
  gt: '>',
  hellip: '\u2026',
  laquo: '\u00ab',
  ldquo: '\u201c',
  lsquo: '\u2018',
  lt: '<',
  mdash: '\u2014',
  middot: '\u00b7',
  nbsp: '\u00a0',
  ndash: '\u2013',
  pound: '\u00a3',
  quot: '"',
  raquo: '\u00bb',
  rdquo: '\u201d',
  reg: '\u00ae',
  rsquo: '\u2019',
  times: '\u00d7',
  trade: '\u2122',
  yen: '\u00a5',
};

const FORMAT_TAGS = {
  b: ['strong', 'strong'],
  strong: ['strong', 'strong'],
  i: ['em', 'em'],
  em: ['em', 'em'],
  u: ['u', 'u'],
  s: ['del', 'del'],
  strike: ['del', 'del'],
  del: ['del', 'del'],
  code: ['code', 'code'],
  kbd: ['kbd', 'kbd'],
  mark: ['mark', 'mark'],
  sub: ['sub', 'sub'],
  sup: ['sup', 'sup'],
};

export function escapeHtml(value) {
  return String(value ?? '').replace(/[&<>"']/g, (ch) => ESCAPES[ch]);
}

function decodeEntityMatch(match) {
  const dec = match[1];
  const hex = match[2];
  const name = match[3];
  if (dec) return decodeCodePoint(Number(dec));
  if (hex) return decodeCodePoint(parseInt(hex, 16));
  if (name) {
    const key = name.toLowerCase();
    return Object.prototype.hasOwnProperty.call(NAMED_ENTITIES, key) ? NAMED_ENTITIES[key] : null;
  }
  return null;
}

function decodeCodePoint(cp) {
  if (!Number.isInteger(cp) || cp <= 0 || cp > 0x10ffff) return null;
  if (cp >= 0xd800 && cp <= 0xdfff) return null;
  return String.fromCodePoint(cp);
}

function decodeEntities(value) {
  return String(value ?? '').replace(
    /&(?:#(\d{1,7})|#[xX]([0-9a-fA-F]{1,6})|([a-zA-Z][a-zA-Z0-9]{1,31}));/g,
    (match, dec, hex, name) => {
      const decoded = decodeEntityMatch([match, dec, hex, name]);
      return decoded === null ? match : decoded;
    },
  );
}

function safeUrl(raw, { image = false } = {}) {
  let value = decodeEntities(String(raw ?? '').trim());
  if (value.startsWith('<') && value.endsWith('>')) value = value.slice(1, -1).trim();
  if (!value || /[\u0000-\u001f\u007f]/.test(value)) return '';
  let parsed;
  try {
    parsed = new URL(value, 'https://modrinth.com/');
  } catch {
    return '';
  }
  const protocol = parsed.protocol.toLowerCase();
  if (image) {
    // Remote description images must be HTTPS (CSP img-src allows https:).
    if (protocol !== 'https:') return '';
  } else if (protocol !== 'https:' && protocol !== 'http:') {
    return '';
  }
  return parsed.href;
}

function parseAttrs(raw) {
  const attrs = {};
  const re =
    /([a-zA-Z_:][-a-zA-Z0-9_:.]*)\s*=\s*(?:"([^"]*)"|'([^']*)'|([^\s"'=<>`]+))/g;
  let match;
  while ((match = re.exec(raw))) {
    const name = match[1].toLowerCase();
    if (!(name in attrs)) attrs[name] = match[2] ?? match[3] ?? match[4] ?? '';
  }
  return attrs;
}

function anchorOpenTag(url) {
  const safe = escapeHtml(url);
  return `<a href="${safe}" data-md-href="${safe}" rel="noopener noreferrer nofollow">`;
}

function anchorHtml(url, labelHtml) {
  return `${anchorOpenTag(url)}${labelHtml}</a>`;
}

function imageHtml(url, alt) {
  return `<img src="${escapeHtml(url)}" alt="${escapeHtml(alt)}" loading="lazy" referrerpolicy="no-referrer">`;
}

function renderRawTag(name, closing, attrText, allowLinks, anchorStack) {
  if (name === 'br') return closing ? '' : '<br>';
  if (name === 'img' && !closing) {
    const attrs = parseAttrs(attrText);
    const url = safeUrl(attrs.src ?? '', { image: true });
    const alt = decodeEntities(attrs.alt ?? '');
    if (!url) return alt ? escapeHtml(alt) : '';
    return imageHtml(url, alt);
  }
  if (name === 'a') {
    if (closing) {
      if (!anchorStack.length) return '';
      return anchorStack.pop() ? '</a>' : '';
    }
    if (!allowLinks) {
      anchorStack.push(false);
      return '';
    }
    const attrs = parseAttrs(attrText);
    const url = safeUrl(attrs.href ?? '');
    if (!url) {
      anchorStack.push(false);
      return '';
    }
    anchorStack.push(true);
    return anchorOpenTag(url);
  }
  if (name === 'hr') return closing ? '' : '<hr>';
  if (Object.prototype.hasOwnProperty.call(FORMAT_TAGS, name)) {
    const [open, close] = FORMAT_TAGS[name];
    return closing ? `</${close}>` : `<${open}>`;
  }
  // Harmless wrapper tags are dropped; all other raw tags (script, iframe,
  // svg, style, event-handler carrying tags, ...) are stripped too, and
  // their text content is escaped as ordinary text by the caller.
  return '';
}

function findClosingDelimiter(text, delim, from) {
  let idx = text.indexOf(delim, from);
  while (idx !== -1) {
    if (text[idx - 1] !== '\\' && idx > from && !/\s/.test(text[idx - 1])) return idx;
    idx = text.indexOf(delim, idx + 1);
  }
  return -1;
}

function findSingleClosing(text, ch, from) {
  let idx = text.indexOf(ch, from);
  while (idx !== -1) {
    const prev = text[idx - 1];
    const next = text[idx + 1];
    if (
      prev !== '\\' &&
      idx > from &&
      !/\s/.test(prev) &&
      !(ch === '_' && next && /[A-Za-z0-9]/.test(next)) &&
      next !== ch
    ) {
      return idx;
    }
    idx = text.indexOf(ch, idx + 1);
  }
  return -1;
}

const IMAGE_RE = /^!\[([^\]]*)\]\(\s*(<[^>]*>|[^)\s]+)(?:\s+(?:"[^"]*"|'[^']*'))?\s*\)/;
const LINK_RE = /^\[([^\]]+)\]\(\s*(<[^>]*>|[^)\s]+)(?:\s+(?:"[^"]*"|'[^']*'))?\s*\)/;
const AUTOLINK_RE = /^<(https?:\/\/[^\s<>]+)>/i;
const TAG_RE = /^<(\/?)([a-zA-Z][a-zA-Z0-9-]*)((?:"[^"]*"|'[^']*'|[^"'<>])*)>/;
const ENTITY_RE = /^&(?:#(\d{1,7})|#[xX]([0-9a-fA-F]{1,6})|([a-zA-Z][a-zA-Z0-9]{1,31}));/;

export function renderInline(input, depth = 0, allowLinks = true) {
  const text = String(input ?? '');
  if (!text) return '';
  if (depth > 16) return escapeHtml(text);
  let out = '';
  let i = 0;
  const anchorStack = [];
  const lastCloseParen = text.lastIndexOf(')');

  while (i < text.length) {
    const ch = text[i];

    if (ch === '\\' && i + 1 < text.length && /[\\`*_{}\[\]()#+\-.!~|>]/.test(text[i + 1])) {
      out += escapeHtml(text[i + 1]);
      i += 2;
      continue;
    }

    if (ch === '`') {
      let run = 0;
      while (text[i + run] === '`') run++;
      const ticks = '`'.repeat(run);
      const close = text.indexOf(ticks, i + run);
      if (close !== -1) {
        const inner = text.slice(i + run, close).replace(/\n/g, ' ');
        out += `<code>${escapeHtml(inner)}</code>`;
        i = close + run;
      } else {
        out += escapeHtml(ticks);
        i += run;
      }
      continue;
    }

    if (ch === '!' && text[i + 1] === '[') {
      const closeBracket = text.indexOf(']', i + 2);
      if (
        closeBracket !== -1 &&
        text[closeBracket + 1] === '(' &&
        lastCloseParen > closeBracket + 1
      ) {
        const match = IMAGE_RE.exec(text.slice(i));
        if (match) {
          const url = safeUrl(match[2], { image: true });
          const alt = decodeEntities(match[1]);
          out += url ? imageHtml(url, alt) : escapeHtml(alt);
          i += match[0].length;
          continue;
        }
      }
    }

    if (ch === '[' && allowLinks) {
      const closeBracket = text.indexOf(']', i + 1);
      if (
        closeBracket !== -1 &&
        text[closeBracket + 1] === '(' &&
        lastCloseParen > closeBracket + 1
      ) {
        const match = LINK_RE.exec(text.slice(i));
        if (match) {
          const label = renderInline(match[1], depth + 1, false);
          const url = safeUrl(match[2]);
          out += url ? anchorHtml(url, label) : label;
          i += match[0].length;
          continue;
        }
      }
    }

    if (ch === '<') {
      const rest = text.slice(i);
      if (rest.startsWith('<!--')) {
        const end = rest.indexOf('-->');
        if (end !== -1) {
          i += end + 3;
          continue;
        }
      }
      if (allowLinks) {
        const auto = AUTOLINK_RE.exec(rest);
        if (auto) {
          const url = safeUrl(auto[1]);
          if (url) {
            out += anchorHtml(url, escapeHtml(auto[1]));
            i += auto[0].length;
            continue;
          }
        }
      }
      const tag = TAG_RE.exec(rest);
      if (tag) {
        const closing = tag[1] === '/';
        const name = tag[2].toLowerCase();
        let attrText = tag[3] || '';
        if (/\/\s*$/.test(attrText)) attrText = attrText.replace(/\/\s*$/, '');
        out += renderRawTag(name, closing, attrText, allowLinks, anchorStack);
        i += tag[0].length;
        continue;
      }
      out += '&lt;';
      i++;
      continue;
    }

    if (ch === '&') {
      const ent = ENTITY_RE.exec(text.slice(i));
      if (ent) {
        const decoded = decodeEntityMatch(ent);
        if (decoded !== null) {
          out += escapeHtml(decoded);
          i += ent[0].length;
          continue;
        }
      }
      out += '&amp;';
      i++;
      continue;
    }

    if ((ch === '*' || ch === '_') && text[i + 1] === ch) {
      const delim = ch + ch;
      const after = text[i + 2];
      if (after && !/\s/.test(after)) {
        const close = findClosingDelimiter(text, delim, i + 2);
        if (close !== -1) {
          out += `<strong>${renderInline(text.slice(i + 2, close), depth + 1, allowLinks)}</strong>`;
          i = close + 2;
          continue;
        }
      }
    }

    if (ch === '~' && text[i + 1] === '~') {
      const after = text[i + 2];
      if (after && !/\s/.test(after)) {
        const close = findClosingDelimiter(text, '~~', i + 2);
        if (close !== -1) {
          out += `<del>${renderInline(text.slice(i + 2, close), depth + 1, allowLinks)}</del>`;
          i = close + 2;
          continue;
        }
      }
    }

    if ((ch === '*' || ch === '_') && !(ch === '_' && /[A-Za-z0-9]/.test(text[i - 1] || ''))) {
      const after = text[i + 1];
      if (after && !/\s/.test(after) && after !== ch) {
        const close = findSingleClosing(text, ch, i + 1);
        if (close !== -1) {
          out += `<em>${renderInline(text.slice(i + 1, close), depth + 1, allowLinks)}</em>`;
          i = close + 1;
          continue;
        }
      }
    }

    if (ch === '\n') {
      out += '<br>';
      i++;
      continue;
    }

    out += escapeHtml(ch);
    i++;
  }

  while (anchorStack.length) {
    if (anchorStack.pop()) out += '</a>';
  }
  return out;
}

function centerClass(center) {
  return center ? ' class="md-center"' : '';
}

function centerDirective(trimmed) {
  const text = trimmed.trim();
  if (/^<center\s*>$/i.test(text)) return 'center-open';
  if (/^<\/center\s*>$/i.test(text)) return 'center-close';
  const open = /^<(p|div)\b([^>]*)>$/i.exec(text);
  if (open) {
    return /align\s*=\s*["']?center\b/i.test(open[2]) ? 'center-open' : 'skip';
  }
  if (/^<\/(p|div)\s*>$/i.test(text)) return 'center-close';
  if (/^<hr\b[^>]*\/?>$/i.test(text)) return 'hr';
  return null;
}

function singleLineCenter(trimmed) {
  const text = trimmed.trim();
  let match = /^<center\s*>([\s\S]*)<\/center\s*>$/i.exec(text);
  if (match) return match[1];
  match = /^<(?:p|div)\b([^>]*)>([\s\S]*)<\/(?:p|div)\s*>$/i.exec(text);
  if (match && /align\s*=\s*["']?center\b/i.test(match[1])) return match[2];
  return null;
}

function matchListItem(line) {
  const match = /^(\s*)([-+*]|\d+[.)])\s+(.*)$/.exec(line);
  if (!match) return null;
  return {
    indent: match[1].length,
    ordered: /^\d/.test(match[2]),
    text: match[3],
  };
}

function renderListItemText(text) {
  const task = /^\[([ xX])\]\s+(.*)$/.exec(text);
  if (task) {
    const checked = task[1].toLowerCase() === 'x';
    return `<input type="checkbox" disabled${checked ? ' checked' : ''}> ${renderInline(task[2])}`;
  }
  return renderInline(text);
}

function isBlockStarter(line) {
  const trimmed = line.trim();
  if (!trimmed) return true;
  if (/^(`{3,}|~{3,})/.test(trimmed)) return true;
  if (/^#{1,6}\s+/.test(trimmed)) return true;
  if (/^([-*_])(?:\s*\1){2,}\s*$/.test(trimmed)) return true;
  if (/^\s{0,3}>/.test(line)) return true;
  if (matchListItem(line)) return true;
  if (centerDirective(trimmed)) return true;
  if (singleLineCenter(trimmed) !== null) return true;
  return false;
}

function parseList(lines, start, depth) {
  const first = matchListItem(lines[start]);
  if (!first) return { html: '', next: start };
  const ordered = first.ordered;
  const baseIndent = first.indent;
  const items = [];
  let i = start;

  while (i < lines.length) {
    const current = matchListItem(lines[i]);
    if (!current || current.ordered !== ordered || current.indent < baseIndent) break;
    if (current.indent > baseIndent) {
      if (!items.length) break;
      items[items.length - 1].lines.push(lines[i]);
      i++;
      continue;
    }
    const item = { text: current.text, lines: [] };
    items.push(item);
    i++;

    while (i < lines.length) {
      const line = lines[i];
      const trimmed = line.trim();
      if (!trimmed) {
        const next = lines[i + 1];
        if (next && (/^\s+\S/.test(next) || matchListItem(next))) {
          item.lines.push('');
          i++;
          continue;
        }
        break;
      }
      const nextItem = matchListItem(line);
      if (nextItem && nextItem.indent <= baseIndent) break;
      if (!nextItem && !/^\s+/.test(line) && isBlockStarter(line)) break;
      item.lines.push(line);
      i++;
    }

    if (i >= lines.length) break;
    const next = matchListItem(lines[i]);
    if (!next || next.indent !== baseIndent || next.ordered !== ordered) break;
  }

  const rendered = items
    .map((item) => {
      let body = renderListItemText(item.text);
      if (item.lines.length) {
        const nestedStart = item.lines.findIndex((line) => matchListItem(line));
        const before = nestedStart === -1 ? item.lines : item.lines.slice(0, nestedStart);
        const nested = nestedStart === -1 ? [] : item.lines.slice(nestedStart);
        const extra = before.join('\n').trim();
        if (extra) body += `<br>${renderInline(extra)}`;
        if (nested.length) {
          const nestedBlocks = renderBlocks(nested.join('\n'), depth + 1);
          if (nestedBlocks) body += nestedBlocks;
        }
      }
      return `<li>${body}</li>`;
    })
    .join('');

  return { html: ordered ? `<ol>${rendered}</ol>` : `<ul>${rendered}</ul>`, next: i };
}

function renderBlocks(text, depth = 0) {
  const lines = text.replace(/\r\n?/g, '\n').split('\n');
  const out = [];
  let center = false;
  let i = 0;

  if (depth > 16) return escapeHtml(text);

  while (i < lines.length) {
    const rawLine = lines[i];
    const trimmed = rawLine.trim();

    if (!trimmed) {
      i++;
      continue;
    }

    const directive = centerDirective(trimmed);
    if (directive === 'center-open') {
      center = true;
      i++;
      continue;
    }
    if (directive === 'center-close') {
      center = false;
      i++;
      continue;
    }
    if (directive === 'skip') {
      i++;
      continue;
    }
    if (directive === 'hr') {
      out.push('<hr>');
      i++;
      continue;
    }

    const singleCenter = singleLineCenter(trimmed);
    if (singleCenter !== null) {
      const inner = singleCenter.trim();
      if (inner) {
        const html = renderInline(inner);
        if (html) out.push(`<p class="md-center">${html}</p>`);
      }
      i++;
      continue;
    }

    const fence = /^(`{3,}|~{3,})\s*([A-Za-z0-9_+.-]*)\s*$/.exec(trimmed);
    if (fence) {
      const marker = fence[1][0];
      const min = fence[1].length;
      const lang = fence[2];
      const code = [];
      i++;
      while (i < lines.length) {
        const closing = /^(`{3,}|~{3,})\s*$/.exec(lines[i].trim());
        if (closing && closing[1][0] === marker && closing[1].length >= min) {
          i++;
          break;
        }
        code.push(lines[i]);
        i++;
      }
      const langClass = /^[A-Za-z0-9_+.-]+$/.test(lang)
        ? ` class="language-${escapeHtml(lang)}"`
        : '';
      out.push(
        `<pre${centerClass(center)}><code${langClass}>${escapeHtml(code.join('\n'))}</code></pre>`,
      );
      continue;
    }

    const heading = /^(#{1,6})\s+(.+?)\s*#*\s*$/.exec(trimmed);
    if (heading) {
      const level = heading[1].length;
      out.push(`<h${level}${centerClass(center)}>${renderInline(heading[2])}</h${level}>`);
      i++;
      continue;
    }

    if (/^([-*_])(?:\s*\1){2,}\s*$/.test(trimmed)) {
      out.push('<hr>');
      i++;
      continue;
    }

    if (/^\s{0,3}>/.test(rawLine)) {
      const quoteLines = [];
      while (i < lines.length && /^\s{0,3}>/.test(lines[i])) {
        quoteLines.push(lines[i].replace(/^\s{0,3}>\s?/, ''));
        i++;
      }
      const inner = renderBlocks(quoteLines.join('\n'), depth + 1);
      out.push(`<blockquote${centerClass(center)}>${inner}</blockquote>`);
      continue;
    }

    if (matchListItem(rawLine)) {
      const parsed = parseList(lines, i, depth);
      if (parsed.html) {
        out.push(
          parsed.html.replace(/^<(ul|ol)>/, `<$1${centerClass(center)}>`),
        );
      }
      i = parsed.next > i ? parsed.next : i + 1;
      continue;
    }

    // Paragraph: gather until a blank line or another block construct.
    const buf = [];
    while (i < lines.length) {
      const line = lines[i];
      const t = line.trim();
      if (!t) break;
      if (buf.length > 0 && isBlockStarter(line)) break;
      if (/^<\/(?:p|div|center)\s*>$/i.test(t) || /^<(?:p|div)\b[^>]*>\s*$/i.test(t)) {
        if (buf.length > 0) break;
        // Standalone plain wrapper line: skip it.
        i++;
        continue;
      }
      buf.push(line);
      i++;
    }
    if (buf.length) {
      const html = renderInline(buf.join('\n'));
      if (html) out.push(`<p${centerClass(center)}>${html}</p>`);
    } else if (i < lines.length) {
      // Defensive progress guarantee (should not be reached).
      i++;
    }
  }

  return out.join('\n');
}

export function renderSafeMarkdown(source) {
  if (source === null || source === undefined) return '';
  return renderBlocks(String(source));
}
