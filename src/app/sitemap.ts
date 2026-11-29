import type { MetadataRoute } from "next";
import { cacheLife } from "next/cache";
import { locales } from "@/i18n/config";
import { legalSlugs } from "@/content/legal";
import { anonClient } from "@/lib/supabase/anon";
import { getSiteUrl } from "@/lib/supabase/env";

const PAGES = ["", "/move", "/listings", "/news", "/community", "/plans", "/partners", "/contact", "/signup", "/login",
  "/roles/player", "/roles/professional", "/roles/club", "/roles/fan"];

/** Mapa del sitio para buscadores: páginas públicas en los 5 idiomas y las noticias publicadas. */
export default async function sitemap(): Promise<MetadataRoute.Sitemap> {
  "use cache";
  cacheLife("hours");
  const base = getSiteUrl();
  const alt = (path: string) => ({ languages: Object.fromEntries(locales.map((l) => [l, `${base}/${l}${path}`])) });
  const out: MetadataRoute.Sitemap = [];
  for (const p of [...PAGES, ...legalSlugs.map((s) => `/legal/${s}`)])
    for (const l of locales) out.push({ url: `${base}/${l}${p}`, alternates: alt(p), changeFrequency: p ? "weekly" : "daily", priority: p ? 0.6 : 1 });
  try {
    const { data } = await anonClient().from("news_articles").select("id, updated_at").eq("status", "published").order("published_at", { ascending: false }).limit(2000);
    for (const n of data ?? []) out.push({ url: `${base}/es/news/${n.id}`, lastModified: n.updated_at, alternates: alt(`/news/${n.id}`), priority: 0.5 });
  } catch {
    // Sin base de datos (p. ej. en la compilación) el mapa sale solo con las páginas fijas.
  }
  return out;
}
