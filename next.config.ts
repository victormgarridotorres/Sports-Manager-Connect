import type { NextConfig } from "next";

const nextConfig: NextConfig = {
  /* config options here */
  cacheComponents: true,
  // Envío de emails: nodemailer usa módulos de red de Node y debe cargarse tal cual.
  serverExternalPackages: ["nodemailer"],
  experimental: {
    // Adjuntos de mensajes: hasta 5 MB (+ margen del formulario).
    serverActions: { bodySizeLimit: "6mb" },
  },
  partialPrefetching: true,
  turbopack: {
    rules: {
      "*.css": {
        loaders: ["@tailwindcss/turbopack"],
        as: "*.css",
      },
    },
  },
};

export default nextConfig;
