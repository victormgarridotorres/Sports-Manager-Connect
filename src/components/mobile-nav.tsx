"use client";

import Link from "next/link";
import type { Locale } from "@/i18n/config";
import { LanguagePills } from "./language-menu";
import { useDismissable } from "./use-dismiss";

type Item = { href: string; label: string };

/**
 * Menú principal en pantallas estrechas: en el móvil la barra no cabe y sin
 * esto no habría forma de llegar a Noticias, Comunidad, Move o Planes.
 */
export function MobileNav({ locale, label, languageLabel, items }: { locale: Locale; label: string; languageLabel: string; items: Item[] }) {
  const { open, setOpen, ref } = useDismissable<HTMLDivElement>();
  return (
    <div ref={ref} className="relative md:hidden">
      <button
        type="button"
        onClick={() => setOpen(!open)}
        aria-expanded={open}
        aria-controls="mobile-nav"
        aria-label={label}
        className="flex size-10 items-center justify-center rounded-full border border-white/15 text-white hover:border-white/30"
      >
        <svg aria-hidden width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2.2" strokeLinecap="round">
          {open ? <path d="M6 6l12 12M18 6L6 18" /> : <path d="M4 7h16M4 12h16M4 17h16" />}
        </svg>
      </button>
      {open ? (
        <nav id="mobile-nav" aria-label={label} className="menu-panel mobile-nav-panel">
          <ul>
            {items.map((i) => (
              <li key={i.href}>
                <Link href={i.href} className="menu-item" onClick={() => setOpen(false)}>
                  {i.label}
                </Link>
              </li>
            ))}
          </ul>
          {/* En el móvil el selector de idioma de la barra se oculta y vive aquí. */}
          <div className="mx-1 mt-1.5 border-t border-line px-2 pt-3 pb-1.5 sm:hidden">
            <p className="mb-2 text-[11.5px] font-bold tracking-[.06em] text-muted uppercase">{languageLabel}</p>
            <div className="text-[13px]">
              <LanguagePills locale={locale} light />
            </div>
          </div>
        </nav>
      ) : null}
    </div>
  );
}
