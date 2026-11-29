import { existsSync, readFileSync } from "node:fs";
import { describe, expect, it } from "vitest";

const sql = readFileSync("supabase/migrations/20261208000000_news_nov2026.sql", "utf8");

describe("SEO, iconos y redes sociales", () => {
  it("hay imagen para compartir, iconos y manifiesto", () => {
    for (const f of ["src/app/[locale]/opengraph-image.jpg", "src/app/[locale]/twitter-image.jpg", "src/app/[locale]/icon.png",
      "src/app/[locale]/apple-icon.png", "public/favicon.ico", "public/brand/icon-512.png", "src/app/manifest.ts", "src/app/robots.ts", "src/app/sitemap.ts"])
      expect(existsSync(f), f).toBe(true);
    expect(readFileSync("src/app/[locale]/layout.tsx", "utf8")).toContain("metadataBase");
  });
  it("las páginas privadas no se indexan", () => {
    for (const f of ["dashboard", "favorites", "messages", "listings/new", "listings/mine", "dashboard/account"])
      expect(readFileSync(`src/app/[locale]/${f}/page.tsx`, "utf8"), f).toContain("index: false");
  });
  it.each(["es", "en", "fr", "de", "pt"])("descripciones propias en %s", (l) => {
    expect(readFileSync(`src/i18n/dictionaries/${l}.ts`, "utf8")).toMatch(/seo: \{\n\s+plans:/);
  });
});

describe("noticias de noviembre 2026", () => {
  it("6 artículos publicados, con portada existente y repetibles", () => {
    const imgs = [...sql.matchAll(/'\/news\/2026\/([a-z-]+)\.webp'/g)].map((m) => m[1]);
    expect(imgs).toHaveLength(6);
    for (const s of imgs) expect(existsSync(`public/news/2026/${s}.webp`)).toBe(true);
    expect(sql).toContain("on conflict (id) do nothing");
    expect(sql).toMatch(/enable trigger news_articles_before_write;\s*$/);
  });
});
