import { NextRequest } from "next/server";
import { afterEach, describe, expect, it } from "vitest";
import { previewLock } from "@/lib/preview-lock";

const req = (path: string, init?: { method?: string; body?: string; cookie?: string }) =>
  new NextRequest(`https://smc.example${path}`, {
    method: init?.method ?? "GET",
    body: init?.body,
    headers: { ...(init?.body ? { "content-type": "application/x-www-form-urlencoded" } : {}), ...(init?.cookie ? { cookie: init.cookie } : {}) },
  });

afterEach(() => {
  delete process.env.SITE_PASSWORD;
});

describe("candado de pre-lanzamiento", () => {
  it("sin SITE_PASSWORD la web está abierta", async () => {
    expect(await previewLock(req("/es"))).toBeNull();
  });
  it("con SITE_PASSWORD pide contraseña y no se indexa", async () => {
    process.env.SITE_PASSWORD = "secreta";
    const r = await previewLock(req("/es/news?x=1"));
    expect(r?.status).toBe(401);
    expect(r?.headers.get("x-robots-tag")).toContain("noindex");
    expect(await r?.text()).toContain('value="/es/news?x=1"');
  });
  it("la contraseña correcta deja entrar y recuerda el navegador", async () => {
    process.env.SITE_PASSWORD = "secreta";
    const ok = await previewLock(req("/__preview", { method: "POST", body: "password=secreta&next=%2Fes%2Fnews" }));
    expect(ok?.status).toBe(303);
    expect(ok?.headers.get("location")).toBe("https://smc.example/es/news");
    const cookie = ok!.cookies.get("smc_preview")!;
    expect(cookie.httpOnly).toBe(true);
    expect(await previewLock(req("/es", { cookie: `smc_preview=${cookie.value}` }))).toBeNull();
  });
  it("una contraseña incorrecta o una redirección externa no sirven", async () => {
    process.env.SITE_PASSWORD = "secreta";
    expect((await previewLock(req("/__preview", { method: "POST", body: "password=mala" })))?.status).toBe(401);
    const ext = await previewLock(req("/__preview", { method: "POST", body: "password=secreta&next=%2F%2Fevil.com" }));
    expect(ext?.headers.get("location")).toBe("https://smc.example/");
    expect(await previewLock(req("/es", { cookie: "smc_preview=inventada" }))).not.toBeNull();
  });
});
