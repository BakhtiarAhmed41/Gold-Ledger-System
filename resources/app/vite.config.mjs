import { defineConfig } from "vite";

/**
 * This repo ships a prebuilt renderer in ./dist (no Vite sources here).
 * This config only satisfies `npm run build` until you add a real src/ tree.
 * Electron-builder packages ./dist + ./dist-electron unchanged.
 */
export default defineConfig({
  build: {
    lib: {
      entry: "scripts/vite-entry.js",
      name: "goldLedgerBuildStub",
      formats: ["es"],
      fileName: () => "noop.js",
    },
    outDir: ".vite-build",
    emptyOutDir: true,
    reportCompressedSize: false,
  },
});
