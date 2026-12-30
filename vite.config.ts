import { defineConfig } from "vite";
import { VitePWA } from "vite-plugin-pwa";

export default defineConfig({
  // Caminhos relativos: funciona na raiz de um domínio ou numa subpasta.
  base: "./",
  plugins: [
    VitePWA({
      // Uma versão nova espera. O registo e a ativação ficam em src/main.ts.
      registerType: "prompt",
      injectRegister: false,
      manifest: {
        name: "Terço",
        short_name: "Terço",
        lang: "pt",
        display: "standalone",
        theme_color: "#ffffff",
        background_color: "#ffffff",
        start_url: "./",
        scope: "./",
        icons: [
          { src: "icone-192.png", sizes: "192x192", type: "image/png" },
          { src: "icone-512.png", sizes: "512x512", type: "image/png" },
        ],
      },
      // Só ficheiros da própria aplicação. Sem runtimeCaching.
      workbox: {
        globPatterns: ["**/*.{html,js,css,json,png,svg,ico,webp,woff,woff2,webmanifest}"],
        cleanupOutdatedCaches: true,
        runtimeCaching: [],
      },
    }),
  ],
});
