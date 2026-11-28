import { readFileSync, existsSync } from "node:fs";
import { describe, expect, it } from "vitest";
import { legacyNews } from "@/content/legacy-news";

const sql = readFileSync("supabase/migrations/20261205000000_legacy_news.sql", "utf8");

describe("noticias de la web anterior", () => {
  it("las 72 direcciones antiguas apuntan a una noticia importada", () => {
    const ids = Object.values(legacyNews);
    expect(ids).toHaveLength(72);
    for (const id of ids) expect(sql).toContain(`'${id}'`);
  });
  it("la importación se puede repetir sin duplicar y conserva las fechas", () => {
    expect(sql).toContain("on conflict (id) do nothing");
    expect(sql).toMatch(/disable trigger news_articles_before_write[\s\S]*enable trigger news_articles_before_write/);
  });
  it("todas las fotos referenciadas existen", () => {
    const imgs = [...sql.matchAll(/'(\/news\/legacy\/\d+\.webp)'/g)].map((m) => m[1]);
    expect(imgs.length).toBeGreaterThan(60);
    for (const i of imgs) expect(existsSync(`public${i}`), i).toBe(true);
  });
});
