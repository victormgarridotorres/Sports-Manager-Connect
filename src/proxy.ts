import { NextResponse, type NextRequest } from "next/server";
import {
  LOCALE_COOKIE,
  hasLocale,
  localeFromPathname,
  negotiateLocale,
} from "@/i18n/config";
import { isLegalSlug } from "@/content/legal";
import { legacyNewsSlugs } from "@/content/legacy-news";
import { roles } from "@/lib/auth/permissions";
import { isForumCategory } from "@/lib/forum/options";
import { markNoIndex, previewLock } from "@/lib/preview-lock";
import { redirectWithCookies, updateSession } from "@/lib/supabase/proxy";

// Rutas (sin el prefijo de idioma) que exigen sesión.
const PROTECTED = ["/dashboard", "/reset-password", "/move", "/favorites", "/listings", "/messages", "/community", "/news/editor", "/admin", "/welcome"];
// Rutas sólo para usuarios sin sesión.
const GUEST_ONLY = ["/login", "/signup", "/forgot-password"];

const matches = (path: string, list: string[]) =>
  list.some((p) => path === p || path.startsWith(`${p}/`));

export async function proxy(request: NextRequest) {
  // Web aún privada (SITE_PASSWORD): primero el candado.
  const locked = await previewLock(request);
  if (locked) return locked;
  return markNoIndex(await route(request));
}

async function route(request: NextRequest): Promise<NextResponse> {
  const { pathname, search } = request.nextUrl;

  // /auth/* (callbacks de Supabase) no lleva idioma; sólo refrescamos la sesión.
  if (pathname.startsWith("/auth/")) {
    return (await updateSession(request)).response;
  }

  // 0) Direcciones de la web anterior (WordPress): redirección permanente a la nueva.
  const legacy = legacyRedirect(pathname);
  if (legacy) {
    const url = request.nextUrl.clone();
    url.pathname = legacy;
    url.search = "";
    return NextResponse.redirect(url, 301);
  }

  // 1) Sin idioma en la URL -> redirigimos al preferido (cookie o Accept-Language).
  const locale = localeFromPathname(pathname);
  if (!locale) {
    const cookieLocale = request.cookies.get(LOCALE_COOKIE)?.value;
    const target = hasLocale(cookieLocale)
      ? cookieLocale
      : negotiateLocale(request.headers.get("accept-language"));
    const url = request.nextUrl.clone();
    url.pathname = `/${target}${pathname === "/" ? "" : pathname}`;
    return NextResponse.redirect(url);
  }

  // Tipo de perfil inexistente en /signup/<rol> o /roles/<rol> -> volver a elegir perfil.
  const signupRole = pathname.match(new RegExp(`^/${locale}/(?:signup|roles)/([^/]+)`))?.[1];
  if (signupRole && !(roles as readonly string[]).includes(signupRole)) {
    const url = request.nextUrl.clone();
    url.pathname = `/${locale}/signup`;
    return NextResponse.redirect(url);
  }

  // Documento legal inexistente -> aviso legal.
  const legalDoc = pathname.match(new RegExp(`^/${locale}/legal/([^/]+)`))?.[1];
  if (legalDoc && !isLegalSlug(legalDoc)) {
    const url = request.nextUrl.clone();
    url.pathname = `/${locale}/legal/legal-notice`;
    return NextResponse.redirect(url);
  }

  // Categoría del foro inexistente -> portada de Comunidad.
  const forumCat = pathname.match(new RegExp(`^/${locale}/community/([^/]+)/?$`))?.[1];
  if (forumCat && forumCat !== "new" && !isForumCategory(forumCat)) {
    const url = request.nextUrl.clone();
    url.pathname = `/${locale}/community`;
    url.search = "";
    return NextResponse.redirect(url);
  }

  // 2) Refrescar sesión y proteger rutas. Es una primera barrera de UX:
  //    las páginas vuelven a comprobar la sesión (DAL) y la BD aplica RLS.
  const { response, isAuthenticated } = await updateSession(request);
  const rest = pathname.slice(locale.length + 1) || "/";

  if (!isAuthenticated && matches(rest, PROTECTED)) {
    const url = request.nextUrl.clone();
    if (rest.startsWith("/reset-password")) {
      url.pathname = `/${locale}/forgot-password`;
      url.search = "?error=linkInvalid";
    } else {
      url.pathname = `/${locale}/login`;
      url.search = `?next=${encodeURIComponent(pathname + search)}`;
    }
    return redirectWithCookies(url, response);
  }

  if (isAuthenticated && matches(rest, GUEST_ONLY)) {
    const url = request.nextUrl.clone();
    url.pathname = `/${locale}/dashboard`;
    url.search = "";
    return redirectWithCookies(url, response);
  }

  if (request.cookies.get(LOCALE_COOKIE)?.value !== locale) {
    response.cookies.set(LOCALE_COOKIE, locale, { path: "/", maxAge: 60 * 60 * 24 * 365, sameSite: "lax" });
  }
  return response;
}

const legacyPages: Record<string, string> = {
  "politica-privacidad": "/es/legal/privacy",
  "politica-de-privacidad": "/es/legal/privacy",
  "aviso-legal": "/es/legal/legal-notice",
  "politica-de-cookies": "/es/legal/cookies",
  "noticias": "/es/news",
  "blog": "/es/news",
  "ofertas": "/es/listings",
  "contacto": "/es/contact",
  "jugadores": "/es/move",
  "clubes": "/es/move",
  "profesionales": "/es/move",
};
const legacySections: Record<string, string> = {
  jugador: "/es/move",
  club: "/es/move",
  profesionales: "/es/move",
  oferta: "/es/listings",
  category: "/es/news",
};

function legacyRedirect(pathname: string): string | null {
  const parts = pathname.split("/").filter(Boolean);
  if (parts.length === 1) {
    const slug = decodeURIComponent(parts[0]).toLowerCase();
    if (legacyNewsSlugs.has(slug)) return "/es/news";
    if (legacyPages[slug]) return legacyPages[slug];
  }
  if (parts.length >= 2 && legacySections[parts[0]]) return legacySections[parts[0]];
  return null;
}

export const config = {
  matcher: [
    // Todo excepto estáticos, imágenes y ficheros con extensión.
    "/((?!_next/static|_next/image|favicon.ico|.*\\.(?:svg|png|jpg|jpeg|gif|webp|ico|txt|xml|webmanifest)$).*)",
  ],
};
