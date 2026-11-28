"use client";

import Link from "next/link";
import type { Locale } from "@/i18n/config";
import type { Messages } from "@/i18n/dictionaries/es";
import { acceptTerms } from "@/lib/welcome/actions";
import { Alert, SubmitButton, useAuthForm } from "../auth/form-ui";

export function WelcomeForm({ locale, next, t, errors }: { locale: Locale; next: string; t: Messages["welcome"]; errors: Messages["auth"]["errors"] }) {
  const { state, pending, onSubmit, fields } = useAuthForm(acceptTerms);
  const legal = (slug: string, label: string) => (
    <Link href={`/${locale}/legal/${slug}`} target="_blank" className="font-semibold text-gold-deep underline">
      {label}
    </Link>
  );
  return (
    <form onSubmit={onSubmit} className="card-box flex flex-col gap-4" noValidate>
      <input type="hidden" name="locale" value={locale} />
      <input type="hidden" name="next" value={next} />
      {state.status === "error" ? <Alert tone="error">{errors[state.error]}</Alert> : null}
      <label className="flex items-start gap-2.5 text-[14px] leading-relaxed">
        <input type="checkbox" name="terms" className="mt-1 size-4 flex-none accent-[var(--gold)]" aria-invalid={!!fields.terms} />
        <span>
          {t.terms} {legal("legal-notice", t.legalNotice)} {t.and} {legal("privacy", t.privacy)}.
        </span>
      </label>
      <label className="flex items-start gap-2.5 text-[14px] leading-relaxed">
        <input type="checkbox" name="adult" className="mt-1 size-4 flex-none accent-[var(--gold)]" aria-invalid={!!fields.adult} />
        <span>{t.adult}</span>
      </label>
      <label className="flex items-start gap-2.5 text-[13.5px] leading-relaxed text-muted">
        <input type="checkbox" name="marketing" className="mt-1 size-4 flex-none accent-[var(--gold)]" />
        <span>{t.marketing}</span>
      </label>
      <div>
        <SubmitButton pending={pending}>{t.accept}</SubmitButton>
      </div>
    </form>
  );
}
