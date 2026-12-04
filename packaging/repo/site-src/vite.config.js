import { createRequire } from 'module';
import { resolve } from 'path';

const uiRoot = resolve(__dirname, '../../../crates/twilight-ui/ui');
const mockTauri = resolve(__dirname, 'mock-tauri.ts');
const require = createRequire(resolve(uiRoot, 'package.json'));

const { defineConfig } = require('vite');
const { svelte } = require('@sveltejs/vite-plugin-svelte');
const tailwindcss = require('@tailwindcss/vite').default ?? require('@tailwindcss/vite');

export default defineConfig({
  root: uiRoot,
  base: '/TwilightMC-OSS/demo/',
  plugins: [svelte(), tailwindcss()],
  resolve: {
    alias: {
      // Intercept the real Tauri bridge with a static demo mock for GH Pages.
      [resolve(uiRoot, 'src/lib/tauri.ts')]: mockTauri,
      [resolve(uiRoot, 'src/lib/tauri')]: mockTauri,
    },
  },
  publicDir: resolve(__dirname, 'public'),
  build: {
    outDir: resolve(__dirname, '../site-dist'),
    emptyOutDir: true,
    chunkSizeWarningLimit: 700,
    rollupOptions: {
      output: {
        manualChunks(id) {
          if (id.includes('node_modules/three')) return 'vendor-three';
          if (id.includes('node_modules/skinview3d')) return 'vendor-skinview3d';
        },
      },
    },
  },
});
