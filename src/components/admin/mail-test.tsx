"use client";

import { useActionState } from "react";
import type { Messages } from "@/i18n/dictionaries/es";
import { testEmail, type MailTestState } from "@/lib/admin/actions";

/** Botón «Probar el correo»: envía un email de prueba y explica el error si lo hay. */
export function MailTest({ t, configured, account }: { t: Messages["admin"]["mail"]; configured: boolean; account: string | null }) {
  const [state, action, pending] = useActionState<MailTestState, FormData>(testEmail, { status: "idle" });
  const reasons = t.reasons as Record<string, string>;
  return (
    <form action={action} className="flex flex-col gap-3">
      <p className="text-[13.5px] text-muted">
        {configured ? (
          <>
            {t.configured} <b className="break-all text-ink">{account}</b>
          </>
        ) : (
          t.notConfigured
        )}
      </p>
      <div>
        <button type="submit" className="btn btn-gold btn-sm" disabled={pending} aria-busy={pending}>
          {pending ? t.sending : `✉️ ${t.test}`}
        </button>
      </div>
      {state.status === "ok" ? (
        <p role="status" className="rounded-[10px] bg-[#e7f6ec] p-3 text-[13px] text-[#1f5c33]">
          ✓ {t.ok.replace("{to}", state.to)}
        </p>
      ) : state.status === "error" ? (
        <div role="alert" className="rounded-[10px] bg-[#fdf5f4] p-3 text-[13px] text-danger">
          <b>{reasons[state.reason] ?? reasons.other}</b>
          {state.detail ? <p className="mt-1 font-mono text-[11.5px] break-all text-muted">{state.detail}</p> : null}
        </div>
      ) : null}
    </form>
  );
}
