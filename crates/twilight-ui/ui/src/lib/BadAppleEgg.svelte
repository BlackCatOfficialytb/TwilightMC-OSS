<script>
  // Lazy-loaded Bad Apple!! easter egg: a crisp 1-bit monochrome silhouette
  // loop drawn procedurally (no bundled audio, no copyrighted frames). The
  // component is only fetched by SettingsPage on the first unlock, so the
  // main bundle stays untouched until someone finds the secret.
  import { onMount } from 'svelte';
  import { t } from './i18n.svelte.ts';

  let { onclose } = $props();

  const W = 128;
  const H = 96;
  const FRAME_MS = 150;
  // 4x4 ordered-dither matrix used for the dissolve between shots.
  const BAYER = [0, 8, 2, 10, 12, 4, 14, 6, 3, 11, 1, 9, 15, 7, 13, 5];

  let canvas = $state(null);
  let playing = $state(true);
  let frameNo = $state(0);

  let elapsed = 0;
  let offA = null;
  let offB = null;

  function fill(ctx, color) {
    ctx.fillStyle = color;
    ctx.fillRect(0, 0, W, H);
  }

  function ellipse(ctx, x, y, rx, ry, rot = 0) {
    ctx.beginPath();
    ctx.ellipse(x, y, rx, ry, rot, 0, Math.PI * 2);
    ctx.fill();
  }

  function polygon(ctx, points) {
    ctx.beginPath();
    ctx.moveTo(points[0][0], points[0][1]);
    for (let i = 1; i < points.length; i += 1) ctx.lineTo(points[i][0], points[i][1]);
    ctx.closePath();
    ctx.fill();
  }

  // Shot 1: the apple silhouette is bitten away from the right edge.
  function appleScene(ctx, bite) {
    fill(ctx, '#fff');
    ctx.fillStyle = '#000';
    ellipse(ctx, 55, 58, 27, 29);
    ellipse(ctx, 74, 58, 27, 29);
    ctx.fillRect(63, 18, 4, 14);
    ellipse(ctx, 74, 22, 12, 5, -0.45);
    ctx.fillStyle = '#fff';
    ellipse(ctx, 64, 31, 3, 6);
    const bites = Math.min(5, Math.max(0, bite));
    for (let i = 0; i < bites; i += 1) {
      ctx.beginPath();
      ctx.arc(99 - i * 1.2, 35 + i * 10, 9.5, 0, Math.PI * 2);
      ctx.fill();
    }
  }

  // Shot 2/3: a shrine-maiden silhouette waving a gohei (and its inverse).
  function girlScene(ctx, frame, inverted = false) {
    fill(ctx, inverted ? '#000' : '#fff');
    ctx.fillStyle = inverted ? '#fff' : '#000';
    const wave = Math.sin(frame * 0.9) * 0.45;
    polygon(ctx, [
      [52, 47],
      [76, 47],
      [93, 93],
      [35, 93],
    ]);
    ctx.save();
    ctx.translate(49, 50);
    ctx.rotate(0.55);
    ctx.fillRect(-3, 0, 6, 25);
    ctx.restore();
    ctx.save();
    ctx.translate(79, 50);
    ctx.rotate(-1.15 + wave);
    ctx.fillRect(-3, 0, 6, 27);
    ctx.restore();
    ctx.save();
    ctx.translate(90, 28);
    ctx.rotate(-0.75 + wave);
    ctx.fillRect(-1.5, -24, 3, 36);
    ctx.fillRect(-8, -28, 16, 4);
    ctx.restore();
    ellipse(ctx, 64, 34, 15, 16);
    ellipse(ctx, 47, 44, 6, 15);
    ellipse(ctx, 81, 44, 6, 15);
    ctx.save();
    ctx.translate(64, 15);
    ctx.rotate(-0.18);
    ellipse(ctx, -10, 0, 10, 6);
    ellipse(ctx, 10, 0, 10, 6);
    ctx.restore();
    ctx.fillRect(45, 93, 11, 3);
    ctx.fillRect(72, 93, 11, 3);
  }

  // Shot 4: inverted danmaku ring around a small apple glyph.
  function danmakuScene(ctx, frame) {
    fill(ctx, '#000');
    ctx.fillStyle = '#fff';
    ellipse(ctx, 60, 50, 9, 10);
    ellipse(ctx, 68, 50, 9, 10);
    ctx.fillRect(63, 36, 2, 5);
    const spin = frame * 0.22;
    for (let i = 0; i < 16; i += 1) {
      const angle = spin + (i * Math.PI) / 8;
      const radius = 32 + (i % 2) * 10;
      ctx.beginPath();
      ctx.arc(
        64 + Math.cos(angle) * radius,
        49 + Math.sin(angle) * radius,
        i % 4 === 0 ? 2.6 : 1.4,
        0,
        Math.PI * 2,
      );
      ctx.fill();
    }
    ctx.fillRect(20, 18, 12, 1.5);
    ctx.fillRect(96, 74, 12, 1.5);
    ctx.fillRect(18, 74, 1.5, 12);
    ctx.fillRect(108, 18, 1.5, 12);
  }

  const SHOTS = [
    { frames: 8, draw: (ctx, i) => appleScene(ctx, i) },
    { frames: 4, draw: (ctx) => appleScene(ctx, 5) },
    {
      frames: 5,
      transition: true,
      a: (ctx) => appleScene(ctx, 5),
      b: (ctx, i) => girlScene(ctx, i),
    },
    { frames: 10, draw: (ctx, i) => girlScene(ctx, i) },
    { frames: 6, draw: (ctx, i) => girlScene(ctx, i, true) },
    {
      frames: 5,
      transition: true,
      a: (ctx, i) => girlScene(ctx, i, true),
      b: (ctx, i) => danmakuScene(ctx, i),
    },
    { frames: 8, draw: (ctx, i) => danmakuScene(ctx, i) },
    {
      frames: 5,
      transition: true,
      a: (ctx, i) => danmakuScene(ctx, i),
      b: (ctx) => appleScene(ctx, 0),
    },
  ];

  const FRAMES = [];
  for (const shot of SHOTS) {
    for (let i = 0; i < shot.frames; i += 1) FRAMES.push({ shot, i });
  }
  const LOOP_MS = FRAMES.length * FRAME_MS;

  // Collapse every anti-aliased edge to pure black or pure white.
  function threshold(ctx) {
    const image = ctx.getImageData(0, 0, W, H);
    const data = image.data;
    for (let i = 0; i < data.length; i += 4) {
      const lum = (data[i] * 299 + data[i + 1] * 587 + data[i + 2] * 114) / 1000;
      const value = lum < 128 ? 0 : 255;
      data[i] = value;
      data[i + 1] = value;
      data[i + 2] = value;
      data[i + 3] = 255;
    }
    ctx.putImageData(image, 0, 0);
  }

  // Ordered-dither dissolve: scene A flips to scene B tile by tile, so the
  // transition itself stays 1-bit instead of greying out.
  function transitionScene(ctx, shot, index) {
    if (!offA || !offB) return;
    const ca = offA.getContext('2d');
    const cb = offB.getContext('2d');
    shot.a(ca, index);
    shot.b(cb, index);
    const a = ca.getImageData(0, 0, W, H).data;
    const b = cb.getImageData(0, 0, W, H).data;
    const out = ctx.createImageData(W, H);
    const progress = (index + 1) / (shot.frames + 1);
    for (let y = 0; y < H; y += 1) {
      for (let x = 0; x < W; x += 1) {
        const i = (y * W + x) * 4;
        const src = progress * 16 > BAYER[(y % 4) * 4 + (x % 4)] ? b : a;
        const lum = (src[i] * 299 + src[i + 1] * 587 + src[i + 2] * 114) / 1000;
        const value = lum < 128 ? 0 : 255;
        out.data[i] = value;
        out.data[i + 1] = value;
        out.data[i + 2] = value;
        out.data[i + 3] = 255;
      }
    }
    ctx.putImageData(out, 0, 0);
  }

  function renderFrame(ctx, index) {
    const { shot, i } = FRAMES[index % FRAMES.length];
    if (shot.transition) {
      transitionScene(ctx, shot, i);
      return;
    }
    shot.draw(ctx, i);
    threshold(ctx);
  }

  onMount(() => {
    const ctx = canvas?.getContext('2d');
    if (!ctx) return undefined;
    ctx.imageSmoothingEnabled = false;
    offA = document.createElement('canvas');
    offA.width = W;
    offA.height = H;
    offB = document.createElement('canvas');
    offB.width = W;
    offB.height = H;

    let raf = 0;
    let last = performance.now();
    let lastDrawn = -1;

    if (window.matchMedia?.('(prefers-reduced-motion: reduce)').matches) {
      playing = false;
    }

    const tick = (now) => {
      const dt = Math.min(120, Math.max(0, now - last));
      last = now;
      if (playing) elapsed = (elapsed + dt) % LOOP_MS;
      const frame = Math.floor(elapsed / FRAME_MS) % FRAMES.length;
      if (frame !== lastDrawn) {
        lastDrawn = frame;
        frameNo = frame;
        renderFrame(ctx, frame);
      }
      raf = requestAnimationFrame(tick);
    };

    renderFrame(ctx, 0);
    raf = requestAnimationFrame(tick);
    return () => cancelAnimationFrame(raf);
  });

  function togglePlay() {
    playing = !playing;
  }

  function reset() {
    elapsed = 0;
    playing = true;
  }
</script>

<svelte:window
  onkeydown={(e) => {
    if (e.key === 'Escape') {
      e.preventDefault();
      onclose?.();
    }
  }}
/>

<div
  class="fixed inset-0 z-50 flex items-center justify-center bg-black/80 p-4"
  role="dialog"
  aria-modal="true"
  aria-label={t('badapple-title')}
>
  <div class="w-full max-w-xl rounded border-2 border-white bg-black p-4 text-white shadow-2xl">
    <div class="flex items-center justify-between gap-3">
      <h2 class="text-[14px] font-semibold uppercase tracking-[0.2em]">{t('badapple-title')}</h2>
      <button
        type="button"
        class="flex h-7 w-7 items-center justify-center rounded border border-white/30 text-[12px] text-white/70 hover:border-white hover:text-white"
        aria-label={t('badapple-close')}
        onclick={onclose}
      >
        ✕
      </button>
    </div>

    <canvas
      bind:this={canvas}
      width={W}
      height={H}
      class="mt-3 w-full rounded-sm border border-white/20 bg-white"
      style="image-rendering: pixelated;"
      aria-label={t('badapple-canvas-label')}
    ></canvas>

    <div class="mt-3 flex flex-wrap items-center justify-between gap-2">
      <div class="flex gap-2">
        <button
          type="button"
          class="rounded border border-white/40 px-3 py-1.5 text-[11px] font-medium uppercase tracking-widest text-white hover:bg-white hover:text-black"
          onclick={togglePlay}
        >
          {playing ? t('badapple-pause') : t('badapple-play')}
        </button>
        <button
          type="button"
          class="rounded border border-white/40 px-3 py-1.5 text-[11px] font-medium uppercase tracking-widest text-white/70 hover:border-white hover:text-white"
          onclick={reset}
        >
          {t('badapple-reset')}
        </button>
      </div>
      <span class="font-mono text-[10px] uppercase tracking-widest text-white/40">
        {frameNo + 1} / {FRAMES.length}
      </span>
    </div>

    <p class="mt-2 text-[10px] text-white/40">{t('badapple-note')}</p>
  </div>
</div>
