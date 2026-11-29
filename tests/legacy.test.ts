import { readFileSync } from "node:fs";
import { describe, expect, it } from "vitest";
import { legacyNewsSlugs } from "@/content/legacy-news";

const imported = readFileSync("supabase/migrations/20261205000000_legacy_news.sql", "utf8");
const cleanup = readFileSync("supabase/migrations/20261209000000_news_cleanup.sql", "utf8");
const proxy = readFileSync("src/proxy.ts", "utf8");

describe("noticias de la web anterior (retiradas)", () => {
  it("se borran las 72 que se importaron", () => {
    const ids = [...imported.matchAll(/^\s*\('([0-9a-f-]{36})', 'published'/gm)].map((m) => m[1]);
    expect(ids).toHaveLength(72);
    for (const id of ids) expect(cleanup).toContain(`'${id}'`);
    expect(cleanup).toMatch(/^delete from public\.news_articles/m);
  });
  it("sus direcciones antiguas llevan a la sección Noticias", () => {
    expect(legacyNewsSlugs.size).toBe(72);
    expect(proxy).toContain('if (legacyNewsSlugs.has(slug)) return "/es/news";');
  });
  it("no se borra ninguna de las noticias nuevas", () => {
    const fresh = readFileSync("supabase/migrations/20261208000000_news_nov2026.sql", "utf8");
    const del = cleanup.slice(0, cleanup.indexOf(");"));
    for (const [, id] of fresh.matchAll(/^\s*\('([0-9a-f-]{36})'/gm)) expect(del).not.toContain(id);
  });
});
