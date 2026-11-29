import Link from "next/link";
import { Suspense } from "react";
import type { Locale } from "@/i18n/config";
import type { Messages } from "@/i18n/dictionaries/es";
import { getAccount } from "@/lib/auth/dal";
import { unreadCount } from "@/lib/messages/queries";
import { AccountMenu } from "./account-menu";
import { Brand } from "./brand";
import { LanguageMenu } from "./language-menu";
import { MobileNav } from "./mobile-nav";

export function SiteHeader({ locale, dict }: { locale: Locale; dict: Messages }) {
  const links = [
    { href: `/${locale}/move`, label: "Move" },
    { href: `/${locale}/listings`, label: dict.listings.crumb },
    { href: `/${locale}/news`, label: dict.news.crumb },
    { href: `/${locale}/community`, label: dict.community.crumb },
    { href: `/${locale}/plans`, label: dict.nav.plans, wide: true },
  ];
  const mobileLinks = [
    { href: `/${locale}`, label: dict.nav.home },
    ...links,
    { href: `/${locale}/partners`, label: dict.partnersPage.crumb },
    { href: `/${locale}/contact`, label: dict.contact.crumb },
  ];
  return (
    <>
    <a href="#main" className="skip-link">
      {dict.nav.skip}
    </a>
    <header className="sticky top-0 z-50 border-b border-white/5 bg-[rgba(18,19,26,.92)] backdrop-blur-md">
      <div className="wrap flex h-[76px] items-center justify-between gap-2 sm:gap-3">
        <Brand locale={locale} title={dict.meta.title} />
        <div className="flex flex-none items-center gap-2 sm:gap-3">
          <nav aria-label={dict.nav.menu} className="hidden items-center gap-2 md:flex lg:gap-3">
            {links.map((l) => (
              <Link key={l.href} href={l.href} className={`text-sm font-semibold text-[#c6c8d2] hover:text-white ${l.wide ? "hidden lg:inline" : ""}`}>
                {l.label}
              </Link>
            ))}
          </nav>
          <div className="max-sm:hidden">
            <LanguageMenu locale={locale} label={dict.nav.language} />
          </div>
          {/* La sesión se lee en tiempo de petición: va en Suspense para no bloquear la página. */}
          <Suspense fallback={<span className="w-10" />}>
            <AuthNav locale={locale} dict={dict} />
          </Suspense>
          <MobileNav locale={locale} label={dict.nav.menu} languageLabel={dict.nav.language} items={mobileLinks} />
        </div>
      </div>
    </header>
    </>
  );
}

async function AuthNav({ locale, dict }: { locale: Locale; dict: Messages }) {
  const account = await getAccount();

  if (!account) {
    return (
      <>
        <Link href={`/${locale}/login`} className="btn btn-ghost btn-sm whitespace-nowrap max-sm:!px-3 max-[420px]:!text-[12.5px]">
          {dict.nav.login}
        </Link>
        <Link href={`/${locale}/signup`} className="btn btn-gold btn-sm hidden sm:inline-flex">
          {dict.nav.join}
        </Link>
      </>
    );
  }

  const unread = account.permissions.includes("messages.send") ? await unreadCount() : 0;
  const role = dict.roles[account.role].name;
  const status = account.verificationStatus === "not_required" ? "" : ` · ${dict.verification[account.verificationStatus]}`;
  return (
    <>
    {account.permissions.includes("messages.send") ? (
      <Link
        href={`/${locale}/messages`}
        className="relative flex size-10 items-center justify-center rounded-full border border-white/15 text-base hover:border-white/30"
        aria-label={unread ? `${dict.messages.crumb} (${unread})` : dict.messages.crumb}
      >
        <span aria-hidden>✉️</span>
        {unread ? <span className="nav-badge">{unread > 9 ? "9+" : unread}</span> : null}
      </Link>
    ) : null}
    <AccountMenu
      locale={locale}
      name={account.displayName}
      subtitle={role + status}
      userId={account.id}
      isAdmin={account.isAdmin}
      labels={{
        menu: dict.nav.account,
        dashboard: dict.nav.dashboard,
        logout: dict.nav.logout,
        profile: dict.profile.nav.profile,
        viewPublic: dict.profile.nav.viewPublic,
        account: dict.profile.nav.account,
        favorites: dict.favorites.crumb,
        listings: dict.listings.crumb,
        community: dict.community.crumb,
        news: dict.news.crumb,
        messages: dict.messages.crumb,
        admin: dict.admin.crumb,
      }}
    />
    </>
  );
}
