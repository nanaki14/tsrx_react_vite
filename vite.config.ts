import { defineConfig } from "vite";
import react from "@vitejs/plugin-react";
import { tsrxReact } from "@tsrx/vite-plugin-react";
import { TanStackRouterVite } from "@tanstack/router-vite-plugin";

export default defineConfig({
  plugins: [
    TanStackRouterVite({ routesDirectory: "./src/routes" }),
    tsrxReact(),
    react(),
  ],
});
