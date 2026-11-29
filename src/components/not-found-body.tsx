"use client";

import Link from "next/link";
import { useParams } from "next/navigation";
import { useEffect } from "react";
import { hasLocale, type Locale } from "@/i18n/config";
import { Rich } from "./rich-text";

export type NotFoundTexts = { meta: string; eyebrow: string; title: string; lead: string; home: string; links: { href: string; label: string }[] };

export function NotFoundBody({ texts }: { texts: Record<Locale, NotFoundTexts> }) {
  const params = useParams<{ locale?: string }>();
  const locale: Locale = params?.locale && hasLocale(params.locale) ? params.locale : "es";
  const t = texts[locale];
  useEffect(() => {
    document.title = `${t.meta} · Sports Manager Connect`;
  }, [t.meta]);
  return (
    <section className="subhero flex-1">
      <div className="wrap py-10 text-center">
        <span className="eyebrow-dark">{t.eyebrow}</span>
        <h1>
          <Rich text={t.title} />
        </h1>
        <p className="mx-auto">{t.lead}</p>
        <ul className="mx-auto mt-7 flex max-w-[640px] flex-wrap justify-center gap-2.5">
          {t.links.map((l) => (
            <li key={l.href}>
              <Link href={`/${locale}${l.href}`} className="btn btn-ghost btn-sm">
                {l.label}
              </Link>
            </li>
          ))}
        </ul>
        <Link href={`/${locale}`} className="btn btn-gold mt-8">
          {t.home}
        </Link>
      </div>
    </section>
  );
}
