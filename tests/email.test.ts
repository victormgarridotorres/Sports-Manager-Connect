import { readFileSync } from "node:fs";
import { afterEach, describe, expect, it, vi } from "vitest";

vi.mock("server-only", () => ({}));
const { describeError, escapeHtml, mailConfig } = await import("@/lib/email/mailer");

const sql = readFileSync("supabase/migrations/20261204000000_contact.sql", "utf8");
const config = readFileSync("supabase/config.toml", "utf8");

afterEach(() => {
  vi.unstubAllEnvs();
});

describe("correo de la web", () => {
  it("sin contraseña no se considera configurado", () => {
    vi.stubEnv("SMTP_HOST", "smtp.ionos.es");
    vi.stubEnv("SMTP_USER", "info@sportsmanagerconnect.es");
    vi.stubEnv("SMTP_PASS", "");
    expect(mailConfig()).toBeNull();
    vi.stubEnv("SMTP_PASS", "x");
    expect(mailConfig()).toMatchObject({ port: 587, contactTo: "info@sportsmanagerconnect.es" });
  });

  it("explica los errores habituales de IONOS y nunca muestra la contraseña", () => {
    vi.stubEnv("SMTP_PASS", "SuperSecreta$9");
    expect(describeError({ code: "EAUTH", responseCode: 535, response: "535 Authentication failed for SuperSecreta$9" })).toBe("auth_failed: EAUTH 535 535 Authentication failed for ***");
    expect(describeError({ code: "ETIMEDOUT", message: "Timeout" })).toMatch(/^connection_failed:/);
    expect(describeError({ responseCode: 553, response: "Sender not allowed" })).toMatch(/^rejected:/);
    expect(describeError(new Error("algo raro"))).toMatch(/^other:/);
  });

  it("escapa el HTML de lo que escribe la gente", () => {
    expect(escapeHtml(`<img src=x onerror="a">&'`)).toBe("&lt;img src=x onerror=&quot;a&quot;&gt;&amp;&#39;");
  });
});

describe("contacto (BD)", () => {
  it("nadie puede leer los mensajes salvo la administración", () => {
    expect(sql).toMatch(/revoke all on public\.contact_messages from anon, authenticated/);
    expect(sql).not.toMatch(/grant select[^;]*contact_messages/);
    const list = sql.slice(sql.indexOf("create function public.admin_contact_messages"));
    expect(list.slice(0, list.indexOf("$$;"))).toContain("perform public.admin_require();");
  });
  it("tiene límite antispam y no guarda la IP, solo un resumen", () => {
    expect(sql).toContain("hint = 'rate_limited'");
    expect(sql).not.toMatch(/\bip\s+(inet|text)/);
    expect(sql).toContain("ip_hash");
  });
});

describe("configuración de Supabase", () => {
  it("la contraseña del correo nunca está escrita en config.toml", () => {
    expect(config).toMatch(/pass = "env\(SMTP_PASS\)"/);
    expect(config).toMatch(/user = "info@sportsmanagerconnect\.es"/);
  });
});
