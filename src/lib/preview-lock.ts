import { NextResponse, type NextRequest } from "next/server";

/**
 * Candado de pre-lanzamiento. Si existe la variable SITE_PASSWORD, toda la web
 * pide esa contraseña (una vez por navegador, 30 días) y se marca como «no
 * indexar». Para abrir la web al público basta con borrar la variable.
 */
const COOKIE = "smc_preview";
const UNLOCK_PATH = "/__preview";

async function token(password: string) {
  const data = new TextEncoder().encode(`smc-preview:${password}`);
  const hash = await crypto.subtle.digest("SHA-256", data);
  return Array.from(new Uint8Array(hash), (b) => b.toString(16).padStart(2, "0")).join("");
}

function safeNext(value: FormDataEntryValue | string | null) {
  const v = typeof value === "string" ? value : "";
  return v.startsWith("/") && !v.startsWith("//") && !v.startsWith(UNLOCK_PATH) ? v : "/";
}

const escapeHtml = (s: string) => s.replace(/[&<>"']/g, (c) => ({ "&": "&amp;", "<": "&lt;", ">": "&gt;", '"': "&quot;", "'": "&#39;" })[c]!);

function page(next: string, error: boolean) {
  const html = `<!DOCTYPE html>
<html lang="es"><head><meta charset="utf-8"><meta name="viewport" content="width=device-width,initial-scale=1">
<meta name="robots" content="noindex, nofollow"><title>Sports Manager Connect · Acceso privado</title>
<link rel="icon" href="/favicon.ico">
<style>
*{box-sizing:border-box}body{margin:0;min-height:100vh;display:grid;place-items:center;padding:24px;font-family:system-ui,-apple-system,"Segoe UI",sans-serif;color:#fff;
background:linear-gradient(160deg,#24314f,#0f1728 60%)}
.card{width:100%;max-width:400px;background:rgba(255,255,255,.04);border:1px solid rgba(255,255,255,.1);border-radius:20px;padding:32px}
img{width:56px;height:56px}h1{font-size:22px;margin:16px 0 6px}p{color:#c6c8d2;font-size:14.5px;line-height:1.55;margin:0 0 20px}
label{display:block;font-size:13px;font-weight:600;margin-bottom:6px}
input{width:100%;padding:12px 14px;border-radius:10px;border:1px solid rgba(255,255,255,.2);background:#0f1728;color:#fff;font-size:16px}
input:focus{outline:2px solid #e2a233;outline-offset:1px}
button{margin-top:16px;width:100%;padding:13px;border:0;border-radius:999px;background:linear-gradient(135deg,#e2a233,#c8841c);color:#16223a;font-weight:800;font-size:15px;cursor:pointer}
button:focus-visible{outline:2px solid #fff;outline-offset:2px}
.err{color:#ffb4a8;font-size:13.5px;margin:10px 0 0}
</style></head><body><main class="card">
<img src="/brand/logo.png" alt=""><h1>Acceso privado</h1>
<p>Estamos preparando la nueva web de Sports Manager Connect. Introduce la contraseña para verla.</p>
<form method="post" action="${UNLOCK_PATH}"><input type="hidden" name="next" value="${escapeHtml(next)}">
<label for="pw">Contraseña</label><input id="pw" name="password" type="password" autocomplete="current-password" required autofocus>
${error ? '<p class="err" role="alert">Contraseña incorrecta.</p>' : ""}
<button type="submit">Entrar</button></form></main></body></html>`;
  return new NextResponse(html, {
    status: 401,
    headers: { "content-type": "text/html; charset=utf-8", "x-robots-tag": "noindex, nofollow", "cache-control": "no-store" },
  });
}

/** Devuelve la respuesta del candado, o null si la petición puede seguir. */
export async function previewLock(request: NextRequest): Promise<NextResponse | null> {
  const password = process.env.SITE_PASSWORD;
  if (!password) return null;
  const expected = await token(password);
  const { pathname, search } = request.nextUrl;

  if (pathname === UNLOCK_PATH && request.method === "POST") {
    const form = await request.formData().catch(() => null);
    const next = safeNext(form?.get("next") ?? null);
    if (form && (await token(String(form.get("password") ?? ""))) === expected) {
      const res = NextResponse.redirect(new URL(next, request.url), 303);
      res.cookies.set(COOKIE, expected, { httpOnly: true, secure: request.nextUrl.protocol === "https:", sameSite: "lax", path: "/", maxAge: 60 * 60 * 24 * 30 });
      return res;
    }
    await new Promise((r) => setTimeout(r, 800)); // frena los intentos a ciegas
    return page(next, true);
  }
  if (request.cookies.get(COOKIE)?.value === expected) return null;
  return page(pathname === UNLOCK_PATH ? "/" : pathname + search, false);
}

/** Cabecera «no indexar» para todas las respuestas mientras la web esté cerrada. */
export function markNoIndex(response: NextResponse) {
  if (process.env.SITE_PASSWORD) response.headers.set("x-robots-tag", "noindex, nofollow");
  return response;
}
