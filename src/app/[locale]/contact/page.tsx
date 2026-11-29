import type { Metadata } from "next";
import { notFound } from "next/navigation";
import { Suspense } from "react";
import { ContactForm } from "@/components/contact/contact-form";
import { PageBody, SubHero } from "@/components/page-shell";
import { hasLocale, type Locale } from "@/i18n/config";
import type { Messages } from "@/i18n/dictionaries/es";
import { getDictionary } from "@/i18n/get-dictionary";
import { getAccount } from "@/lib/auth/dal";
import { isContactTopic } from "@/lib/contact/options";

type Props = PageProps<"/[locale]/contact">;

export async function generateMetadata({ params }: Props): Promise<Metadata> {
  const { locale } = await params;
  if (!hasLocale(locale)) return {};
  const t = (await getDictionary(locale)).contact;
  return { title: t.crumb, description: t.lead };
}

export default async function ContactPage({ params, searchParams }: Props) {
  const { locale } = await params;
  if (!hasLocale(locale)) notFound();
  const dict = await getDictionary(locale);
  const t = dict.contact;
  return (
    <>
      <SubHero crumbs={[{ label: dict.nav.home, href: `/${locale}` }, { label: t.crumb }]} eyebrow={t.eyebrow} title={t.title} lead={t.lead} />
      <PageBody>
        <div className="profile-layout">
          <div className="min-w-0">
            <Suspense fallback={<p className="text-on-dark">{dict.common.loading}</p>}>
              <Form locale={locale} dict={dict} searchParams={searchParams} />
            </Suspense>
          </div>
          <aside className="flex flex-col">
            <div className="side-card">
              <h2>{t.directTitle}</h2>
              <p className="mb-2 text-[13.5px] text-muted">{t.directText}</p>
              <a href="mailto:info@sportsmanagerconnect.es" className="font-bold break-all text-gold-deep">
                info@sportsmanagerconnect.es
              </a>
            </div>
            <div className="side-card">
              <h2>{t.timeTitle}</h2>
              <p className="text-[13.5px] text-muted">{t.timeText}</p>
            </div>
          </aside>
        </div>
      </PageBody>
    </>
  );
}

async function Form({ locale, dict, searchParams }: { locale: Locale; dict: Messages; searchParams: Props["searchParams"] }) {
  const sp = await searchParams;
  const account = await getAccount();
  return (
    <ContactForm
      locale={locale}
      topic={isContactTopic(sp.topic) ? sp.topic : "general"}
      name={account?.displayName}
      email={account?.email ?? undefined}
      t={dict.contact}
      errors={dict.auth.errors}
      fe={dict.auth.fieldErrors}
    />
  );
}
