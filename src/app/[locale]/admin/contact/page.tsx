import type { Metadata } from "next";
import Link from "next/link";
import { notFound } from "next/navigation";
import { Suspense } from "react";
import { AdminBody, AdminFrame, AdminHero } from "@/components/admin/shell";
import { hasLocale, type Locale } from "@/i18n/config";
import type { Messages } from "@/i18n/dictionaries/es";
import { getDictionary } from "@/i18n/get-dictionary";
import { markContact } from "@/lib/admin/actions";
import { adminContact } from "@/lib/admin/queries";

type Props = PageProps<"/[locale]/admin/contact">;

export async function generateMetadata({ params }: Props): Promise<Metadata> {
  const { locale } = await params;
  if (!hasLocale(locale)) return {};
  return { title: (await getDictionary(locale)).admin.tabs.contact, robots: { index: false } };
}

export default async function AdminContactPage({ params, searchParams }: Props) {
  const { locale } = await params;
  if (!hasLocale(locale)) notFound();
  const dict = await getDictionary(locale);
  return (
    <>
      <AdminHero locale={locale} dict={dict} current={dict.admin.tabs.contact} />
      <AdminBody>
        <Suspense fallback={<p className="text-on-dark">{dict.common.loading}</p>}>
          <AdminFrame locale={locale} dict={dict} tab="contact" next={`/${locale}/admin/contact`}>
            <Inbox locale={locale} dict={dict} searchParams={searchParams} />
          </AdminFrame>
        </Suspense>
      </AdminBody>
    </>
  );
}

async function Inbox({ locale, dict, searchParams }: { locale: Locale; dict: Messages; searchParams: Props["searchParams"] }) {
  const t = dict.admin.contact;
  const handled = (await searchParams).show === "handled";
  const rows = await adminContact(handled);
  const base = `/${locale}/admin/contact`;
  return (
    <div className="flex flex-col gap-4">
      <p className="max-w-[760px] text-[13.5px] text-on-dark">{t.lead}</p>
      <div className="flex gap-2">
        <Link href={base} className={`chip ${!handled ? "active" : ""}`} aria-current={!handled ? "page" : undefined}>
          {t.open}
        </Link>
        <Link href={`${base}?show=handled`} className={`chip ${handled ? "active" : ""}`} aria-current={handled ? "page" : undefined}>
          {t.handled}
        </Link>
      </div>
      {rows.length === 0 ? <div className="card-box text-[14px] text-muted">{handled ? t.emptyHandled : t.empty}</div> : null}
      {rows.map((m) => (
        <article key={m.id} className="card-box flex flex-col gap-3">
          <div className="flex flex-wrap items-center gap-2 text-[12.5px] text-muted">
            <span className="status-pill">{dict.contact.topics[m.topic]}</span>
            <span>{new Date(m.created_at).toLocaleString(locale, { day: "numeric", month: "short", hour: "2-digit", minute: "2-digit", timeZone: "Europe/Madrid" })}</span>
            <span>· {m.locale.toUpperCase()}</span>
            {m.email_sent ? <span className="status-pill ok">{t.emailed}</span> : <span className="status-pill err">{t.notEmailed}</span>}
            {m.user_id ? (
              <Link href={`/${locale}/admin/users/${m.user_id}`} className="font-semibold text-gold-deep">
                {t.member} →
              </Link>
            ) : null}
          </div>
          <div>
            <p className="font-bold">
              {m.name} · <span className="font-normal break-all">{m.email}</span>
            </p>
            <p className="mt-2 rounded-[10px] bg-paper-soft p-3 text-[13.5px] whitespace-pre-line text-ink">{m.message}</p>
            {m.handled_at ? (
              <p className="mt-1 text-[12px] text-muted">
                ✓ {t.handledBy} {m.handled_by_name ?? "—"} · {new Date(m.handled_at).toLocaleDateString(locale, { day: "numeric", month: "short" })}
              </p>
            ) : null}
          </div>
          <div className="flex flex-wrap gap-2">
            <a href={`mailto:${m.email}?subject=${encodeURIComponent(`Re: Sports Manager Connect`)}`} className="btn btn-gold btn-sm">
              ✉️ {t.reply}
            </a>
            <form action={markContact}>
              <input type="hidden" name="id" value={m.id} />
              <input type="hidden" name="handled" value={m.handled_at ? "0" : "1"} />
              <button type="submit" className="btn btn-ghost-light btn-sm">
                {m.handled_at ? t.reopen : t.markHandled}
              </button>
            </form>
          </div>
        </article>
      ))}
    </div>
  );
}
