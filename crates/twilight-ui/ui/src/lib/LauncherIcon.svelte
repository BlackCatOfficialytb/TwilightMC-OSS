<script>
  // One icon everywhere: resolves a logical name through the icon pack
  // engine (SVG pack → Twemoji → raw character) and re-resolves live when
  // the pack or theme changes. `pack` forces a specific selector for
  // previews (Settings → Appearance pack cards).
  //
  // Icon Pack → Twemoji is strictly `/twemoji/<codepoint>.svg`: the glyph is
  // rendered with `pack="twemoji"` so the separate Emoji Pack selection
  // (Fluent, Noto, …) can never bleed into the icon pack.
  import { onDestroy } from 'svelte';
  import { getIconPack, onIconPackChange, resolveIcon } from './icons';
  import Twemoji from './Twemoji.svelte';

  let {
    name = '',
    pack = null,
    size = null,
    alt = '',
    class: klass = '',
  } = $props();

  // bumped by the engine's pub/sub so `$derived` re-runs on pack/theme flips
  let revision = $state(0);
  const stop = onIconPackChange(() => (revision += 1));
  onDestroy(stop);

  const selector = $derived(pack ?? getIconPack());

  const resolved = $derived.by(() => {
    revision; // dependency: pack/theme changes re-resolve
    return resolveIcon(name, selector);
  });

  // same glyph resolved against the strict Twemoji pack for missing SVGs
  const twemojiFallback = $derived(resolveIcon(name, 'twemoji'));

  const box = $derived(size ? `${size}px` : '1em');
  const label = $derived(alt || name);

  // a missing pack SVG (never expected, always planned for) falls back to
  // the same Twemoji path the engine would have chosen
  let svgBroken = $state(false);
  $effect(() => {
    resolved?.kind;
    svgBroken = false;
  });
</script>

{#if resolved?.kind === 'svg' && !svgBroken}
  {#key resolved.src}
    <img
      src={resolved.src}
      alt={label}
      title={alt || undefined}
      class="shrink-0 select-none {klass}"
      style="width:{box};height:{box};object-fit:contain"
      draggable="false"
      aria-hidden={alt ? undefined : 'true'}
      onerror={() => (svgBroken = true)}
    />
  {/key}
{:else if resolved?.kind === 'emoji'}
  <Twemoji
    emoji={resolved.emoji}
    pack={selector === 'twemoji' ? 'twemoji' : null}
    {size}
    alt={alt || undefined}
    class={klass}
  />
{:else if svgBroken && twemojiFallback?.kind === 'emoji'}
  <!-- missing pack SVG: fall back to the genuine Twemoji asset, never the
       separately selected Emoji Pack -->
  <Twemoji emoji={twemojiFallback.emoji} pack="twemoji" {size} alt={alt || undefined} class={klass} />
{:else}
  <!-- unknown name: invisible spacer keeps layouts intact -->
  <span class="inline-block shrink-0 {klass}" style="width:{box};height:{box}"></span>
{/if}
