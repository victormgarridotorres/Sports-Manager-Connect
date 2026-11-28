"use client";

import Link from "next/link";
import type { Locale } from "@/i18n/config";
import type { Messages } from "@/i18n/dictionaries/es";
import { submitContact } from "@/lib/contact/actions";
import { contactTopics, type ContactTopic } from "@/lib/contact/options";
import { Alert, Field, SubmitButton, useAuthForm } from "../auth/form-ui";

export function ContactForm({
  locale,
  topic,
  name,
  email,
  t,
  errors,
  fe,
}: {
  locale: Locale;
  topic: ContactTopic;
  name?: string;
  email?: string;
  t: Messages["contact"];
  errors: Messages["auth"]["errors"];
  fe: Messages["auth"]["fieldErrors"];
}) {
  const { state, pending, onSubmit, fields } = useAuthForm(submitContact);
  const err = (k: string) => (fields[k] ? fe[fields[k]] : undefined);

  if (state.status === "success") {
    return (
      <div className="card-box flex flex-col items-start gap-3">
        <h2 className="!m-0 text-[20px] font-extrabold">✓ {t.sentTitle}</h2>
        <p className="text-[14.5px] text-muted">{t.sentText}</p>
        <Link href={`/${locale}`} className="btn btn-gold btn-sm">
          {t.backHome}
        </Link>
      </div>
    );
  }

  return (
    <form onSubmit={onSubmit} className="card-box flex flex-col gap-4" noValidate>
      <input type="hidden" name="locale" value={locale} />
      {/* Campo trampa para robots: oculto a las personas y a los lectores de pantalla. */}
      <div aria-hidden className="absolute -left-[9999px] h-px w-px overflow-hidden">
        <label htmlFor="website">Website</label>
        <input id="website" name="website" tabIndex={-1} autoComplete="off" />
      </div>
      {state.status === "error" ? <Alert tone="error">{errors[state.error]}</Alert> : null}
      <div className="form-row">
        <Field label={t.fields.topic} htmlFor="topic" full>
          <select id="topic" name="topic" defaultValue={topic}>
            {contactTopics.map((x) => (
              <option key={x} value={x}>
                {t.topics[x]}
              </option>
            ))}
          </select>
        </Field>
        <Field label={t.fields.name} htmlFor="name" error={err("name")}>
          <input id="name" name="name" defaultValue={name} autoComplete="name" maxLength={100} required aria-invalid={!!fields.name} />
        </Field>
        <Field label={t.fields.email} htmlFor="email" error={err("email")}>
          <input id="email" name="email" type="email" defaultValue={email} autoComplete="email" maxLength={254} required aria-invalid={!!fields.email} />
        </Field>
        <Field label={t.fields.message} htmlFor="message" full error={err("message")}>
          <textarea id="message" name="message" rows={7} maxLength={5000} required aria-invalid={!!fields.message} placeholder={t.messagePlaceholder} />
        </Field>
      </div>
      <label className="flex items-start gap-2.5 text-[13px] leading-relaxed">
        <input type="checkbox" name="consent" className="mt-1 size-4 flex-none accent-[var(--gold)]" aria-invalid={!!fields.consent} />
        <span>
          {t.consent}{" "}
          <Link href={`/${locale}/legal/privacy`} className="font-semibold text-gold-deep underline" target="_blank">
            {t.privacyLink}
          </Link>
          .
        </span>
      </label>
      {fields.consent ? <p className="form-error -mt-2">{t.consentRequired}</p> : null}
      <div>
        <SubmitButton pending={pending}>{t.send}</SubmitButton>
      </div>
    </form>
  );
}
