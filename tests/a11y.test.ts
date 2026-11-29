import { existsSync, readFileSync } from "node:fs";
import { describe, expect, it } from "vitest";

const css = readFileSync("src/app/[locale]/globals.css", "utf8");
const header = readFileSync("src/components/site-header.tsx", "utf8");
const layout = readFileSync("src/app/[locale]/layout.tsx", "utf8");

function contrast(a: string, b: string) {
  const lum = (h: string) => {
    const [r, g, bl] = [1, 3, 5].map((i) => parseInt(h.slice(i, i + 2), 16) / 255).map((v) => (v <= 0.03928 ? v / 12.92 : ((v + 0.055) / 1.055) ** 2.4));
    return 0.2126 * r + 0.7152 * g + 0.0722 * bl;
  };
  const [x, y] = [lum(a), lum(b)].sort((m, n) => n - m);
  return (x + 0.05) / (y + 0.05);
}

describe("accesibilidad", () => {
  it("el dorado de texto sobre fondos claros cumple AA (4,5:1)", () => {
    const deep = css.match(/--gold-deep:\s*(#[0-9a-f]{6})/i)![1];
    for (const bg of ["#ffffff", "#fdf1dd", "#f5f6f8"]) expect(contrast(deep, bg)).toBeGreaterThanOrEqual(4.5);
  });
  it("hay enlace para saltar al contenido y <main id=main>", () => {
    expect(header).toContain('href="#main"');
    expect(layout).toContain('id="main"');
  });
  it("hay menú para móvil con todas las secciones", () => {
    expect(header).toContain("<MobileNav");
    for (const s of ["/move", "/listings", "/news", "/community", "/plans", "/partners", "/contact"]) expect(header).toContain(s);
  });
  it("la 404 está traducida y dentro del layout del idioma", () => {
    expect(existsSync("src/app/[locale]/not-found.tsx")).toBe(true);
    expect(readFileSync("src/app/[locale]/[...rest]/page.tsx", "utf8")).toContain("notFound()");
    for (const l of ["es", "en", "fr", "de", "pt"]) expect(readFileSync(`src/i18n/dictionaries/${l}.ts`, "utf8")).toMatch(/notFound: \{\n\s+meta:/);
  });
  it("no se usan <h4> (saltos de nivel en los encabezados)", async () => {
    const { execSync } = await import("node:child_process");
    expect(execSync("grep -rl '<h4' src || true").toString().trim()).toBe("");
  });
});
