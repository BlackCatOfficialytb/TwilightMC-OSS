<script>
  // Renders emoji artwork from the selected pack so iconography stays
  // pixel-identical across every OS and distro (and works fully offline).
  // Twemoji is the default; Noto/Fluent glyphs that are not vendored fall
  // back to Twemoji, and a glyph no pack has falls back to the raw character.
  //
  // Usage: <Twemoji emoji="⚙" /> or <Twemoji emoji="📂" size={16} />.
  // Sizing is em-relative by default (`1em`) so icons align with surrounding
  // text of any size; `size` pins an exact pixel box. `pack` forces a specific
  // selector for previews (Settings → Appearance pack cards); Icon Pack →
  // Twemoji passes `pack="twemoji"` so `/twemoji/` is used regardless of the
  // separate Emoji Pack preference.
  import { onDestroy } from 'svelte';
  import { emojiAsset } from './twemoji.js';
  import { onEmojiPackChange } from './emojiPacks.js';

  let { emoji = '', size = null, alt = '', class: klass = '', pack = null } = $props();

  // bumped by the pack engine so every mounted glyph repaints on a flip
  let revision = $state(0);
  const stop = onEmojiPackChange(() => (revision += 1));
  onDestroy(stop);

  // Candidate chain: selected pack → Twemoji → raw character. Missing assets
  // and failed loads step down instead of leaving a broken image.
  const candidates = $derived.by(() => {
    revision; // dependency: pack changes re-resolve
    const primary = emojiAsset(emoji, pack);
    const fallback = emojiAsset(emoji, 'twemoji');
    if (!primary) return [];
    return fallback && fallback !== primary ? [primary, fallback] : [primary];
  });

  // Reset the fallback position whenever the glyph or pack changes.
  let stage = $state(0);
  $effect(() => {
    candidates;
    stage = 0;
  });

  const src = $derived(candidates[stage] ?? null);
  const label = $derived(alt || emoji);
  const box = $derived(size ? `${size}px` : '1em');
</script>

{#if src}
  <img
    {src}
    alt={label}
    title={alt || undefined}
    class="inline-block shrink-0 select-none align-[-0.125em] {klass}"
    style="width: {box}; height: {box};"
    draggable="false"
    aria-hidden={alt ? undefined : 'true'}
    onerror={() => (stage += 1)}
  />
{:else}
  <span class="inline-block {klass}" aria-hidden={alt ? undefined : 'true'} title={alt || undefined}>
    {emoji}
  </span>
{/if}
