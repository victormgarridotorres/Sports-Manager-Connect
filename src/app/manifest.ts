import type { MetadataRoute } from "next";

/** Permite «Añadir a pantalla de inicio» en el móvil con el icono y colores de la marca. */
export default function manifest(): MetadataRoute.Manifest {
  return {
    name: "Sports Manager Connect",
    short_name: "SMC",
    description: "La comunidad global que conecta jugadores, profesionales y clubes de balonmano.",
    start_url: "/es",
    display: "standalone",
    background_color: "#0f1728",
    theme_color: "#16223a",
    icons: [
      { src: "/brand/icon-512.png", sizes: "512x512", type: "image/png" },
      { src: "/brand/icon-512.png", sizes: "512x512", type: "image/png", purpose: "maskable" },
    ],
  };
}
