import { defineConfig } from 'vite';
import wasm from 'vite-plugin-wasm';

export default defineConfig({
  base: process.env.GITHUB_ACTIONS ? '/folio-designs/' : '/',
  plugins: [wasm()],
  build: { target: 'esnext' }
});
