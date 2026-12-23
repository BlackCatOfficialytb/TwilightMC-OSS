<script>
  import { renderSafeMarkdown } from './markdown.js';

  let { source = '', compact = false, className = '', onopen = null } = $props();

  const html = $derived(renderSafeMarkdown(source));

  function follow(anchor) {
    const url = anchor.getAttribute('data-md-href');
    if (!url) return;
    if (typeof onopen === 'function') {
      onopen(url);
      return;
    }
    const core = window.__TAURI__?.core;
    if (core?.invoke) {
      core.invoke('open_external_url', { url }).catch(() => {});
      return;
    }
    window.open(url, '_blank', 'noopener,noreferrer');
  }

  function linkDelegate(node) {
    const onClick = (event) => {
      const target = event.target;
      const anchor =
        target && typeof target.closest === 'function'
          ? target.closest('a[data-md-href]')
          : null;
      if (!anchor) return;
      event.preventDefault();
      follow(anchor);
    };
    node.addEventListener('click', onClick);
    return {
      destroy() {
        node.removeEventListener('click', onClick);
      },
    };
  }
</script>

{#if html}
  <div
    use:linkDelegate
    class="md-content {compact ? 'md-compact' : ''} {className}"
  >
    {@html html}
  </div>
{/if}

<style>
  .md-content {
    line-height: 1.55;
    overflow-wrap: anywhere;
  }

  .md-content.md-compact {
    line-height: 1.45;
  }

  .md-content :global(p) {
    margin: 0.55em 0;
  }

  .md-content :global(p:first-child) {
    margin-top: 0;
  }

  .md-content :global(p:last-child) {
    margin-bottom: 0;
  }

  .md-content :global(h1),
  .md-content :global(h2),
  .md-content :global(h3),
  .md-content :global(h4),
  .md-content :global(h5),
  .md-content :global(h6) {
    margin: 0.9em 0 0.35em;
    color: var(--fg-1, inherit);
    font-weight: 600;
    line-height: 1.3;
  }

  .md-content :global(h1) {
    font-size: 1.35em;
  }

  .md-content :global(h2) {
    font-size: 1.2em;
  }

  .md-content :global(h3) {
    font-size: 1.08em;
  }

  .md-content :global(h4),
  .md-content :global(h5),
  .md-content :global(h6) {
    font-size: 1em;
  }

  .md-content :global(a) {
    color: var(--accent-1, #7c9cff);
    text-decoration: underline;
    text-underline-offset: 2px;
    cursor: pointer;
  }

  .md-content :global(strong) {
    color: var(--fg-1, inherit);
    font-weight: 600;
  }

  .md-content :global(ul),
  .md-content :global(ol) {
    margin: 0.5em 0;
    padding-left: 1.4em;
  }

  .md-content :global(ul) {
    list-style: disc;
  }

  .md-content :global(ol) {
    list-style: decimal;
  }

  .md-content :global(li) {
    margin: 0.15em 0;
  }

  .md-content :global(li > ul),
  .md-content :global(li > ol) {
    margin: 0.2em 0;
  }

  .md-content :global(blockquote) {
    margin: 0.6em 0;
    padding: 0.1em 0 0.1em 0.8em;
    border-left: 3px solid var(--border-1, rgba(127, 127, 127, 0.4));
    color: var(--fg-2, inherit);
  }

  .md-content :global(code) {
    padding: 0.1em 0.3em;
    border-radius: 4px;
    background: var(--bg-3, rgba(127, 127, 127, 0.14));
    font-family: ui-monospace, SFMono-Regular, Menlo, Consolas, monospace;
    font-size: 0.92em;
  }

  .md-content :global(pre) {
    margin: 0.6em 0;
    padding: 0.65em 0.75em;
    overflow-x: auto;
    border: 1px solid var(--border-1, rgba(127, 127, 127, 0.3));
    border-radius: 6px;
    background: var(--bg-3, rgba(127, 127, 127, 0.12));
  }

  .md-content :global(pre code) {
    padding: 0;
    background: transparent;
    font-size: 0.9em;
    white-space: pre;
  }

  .md-content :global(img) {
    display: inline-block;
    max-width: 100%;
    height: auto;
    border-radius: 4px;
    vertical-align: middle;
  }

  .md-content :global(hr) {
    margin: 0.8em 0;
    border: 0;
    border-top: 1px solid var(--border-1, rgba(127, 127, 127, 0.3));
  }

  .md-content :global(.md-center) {
    text-align: center;
  }

  .md-content :global(.md-center img) {
    margin-right: auto;
    margin-left: auto;
  }

  .md-content :global(input[type='checkbox']) {
    margin-right: 0.3em;
    vertical-align: middle;
  }
</style>
