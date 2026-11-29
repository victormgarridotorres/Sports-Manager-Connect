import type { MetadataRoute } from "next";
import { getSiteUrl } from "@/lib/supabase/env";

/** Las zonas privadas ya llevan noindex; aquí además se evita que se rastreen. */
export default function robots(): MetadataRoute.Robots {
  const privateAreas = ["dashboard", "messages", "favorites", "admin", "news/editor", "welcome", "reset-password", "auth"];
  return {
    rules: { userAgent: "*", allow: "/", disallow: privateAreas.flatMap((p) => (p === "auth" ? ["/auth/"] : [`/*/${p}`])) },
    sitemap: `${getSiteUrl()}/sitemap.xml`,
  };
}
