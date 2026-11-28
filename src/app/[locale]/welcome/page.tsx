import type { Metadata } from "next";
import { notFound, redirect } from "next/navigation";
import { Suspense } from "react";
import { PageBody, SubHero } from "@/components/page-shell";
import { WelcomeForm } from "@/components/welcome/welcome-form";
import { hasLocale, type Locale } from "@/i18n/config";
import type { Messages } from "@/i18n/dictionaries/es";
import { getDictionary } from "@/i18n/get-dictionary";
import { getAccount } from "@/lib/auth/dal";
import { safeNextPath } from "@/lib/auth/safe-redirect";
import { signOut } from "@/lib/auth/actions";

type Props = PageProps<"/[locale]/welcome">;

export async function generateMetadata({ params }: Props): Promise<Metadata> {
  const { locale } = await params;
  if (!hasLocale(locale)) return {};
  return { title: (await getDictionary(locale)).welcome.crumb, robots: { index: false } };
}

export default async function WelcomePage({ params, searchParams }: Props) {
  const { locale } = await params;
  if (!hasLocale(locale)) notFound();
  const dict = await getDictionary(locale);
  const t = dict.welcome;
  return (
    <>
      <SubHero crumbs={[{ label: dict.nav.home, href: `/${locale}` }, { label: t.crumb }]} eyebrow={t.eyebrow} title={t.title} lead={t.lead} />
      <PageBody narrow>
        <Suspense fallback={<p className="text-on-dark">{dict.common.loading}</p>}>
          <Welcome locale={locale} dict={dict} searchParams={searchParams} />
        </Suspense>
      </PageBody>
    </>
  );
}

async function Welcome({ locale, dict, searchParams }: { locale: Locale; dict: Messages; searchParams: Props["searchParams"] }) {
  const account = await getAccount();
  if (!account) redirect(`/${locale}/login?next=${encodeURIComponent(`/${locale}/welcome`)}`);
  const sp = await searchParams;
  const next = safeNextPath(typeof sp.next === "string" ? sp.next : "", `/${locale}/dashboard?welcome=1`);
  if (!account.needsConsent) redirect(next);
  const t = dict.welcome;
  return (
    <div className="flex flex-col gap-5">
      <div className="card-box text-[14px] leading-relaxed">
        <p className="mb-2 font-bold">{t.whatChanged}</p>
        <ul className="list-disc pl-5 text-muted">
          {t.points.map((p) => (
            <li key={p}>{p}</li>
          ))}
        </ul>
      </div>
      <WelcomeForm locale={locale} next={next} t={t} errors={dict.auth.errors} />
      <div className="text-[13px] text-on-dark">
        <p>
          {t.notInterested}{" "}
          <a href="mailto:info@sportsmanagerconnect.es?subject=Borrar%20mi%20cuenta" className="font-semibold text-gold underline">
            info@sportsmanagerconnect.es
          </a>
          .
        </p>
        <form action={signOut} className="mt-2">
          <input type="hidden" name="locale" value={locale} />
          <button type="submit" className="text-on-dark-muted underline">
            {dict.nav.logout}
          </button>
        </form>
      </div>
    </div>
  );
}
