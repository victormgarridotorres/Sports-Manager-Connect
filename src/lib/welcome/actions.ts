"use server";

import { redirect } from "next/navigation";
import { hasLocale } from "@/i18n/config";
import type { FormState } from "@/lib/auth/form-state";
import { safeNextPath } from "@/lib/auth/safe-redirect";
import { createClient } from "@/lib/supabase/server";

/** Cuentas importadas: aceptar las condiciones nuevas y confirmar la mayoría de edad. */
export async function acceptTerms(_prev: FormState, fd: FormData): Promise<FormState> {
  const terms = fd.get("terms") === "on";
  const adult = fd.get("adult") === "on";
  if (!terms || !adult) {
    return { status: "error", error: !terms ? "consentRequired" : "adultRequired", fields: { ...(terms ? {} : { terms: "required" }), ...(adult ? {} : { adult: "required" }) } };
  }
  const supabase = await createClient();
  const { error } = await supabase.rpc("accept_terms", { p_adult: true, p_marketing: fd.get("marketing") === "on" });
  if (error) {
    console.error("[welcome:accept]", error.code, error.message);
    return { status: "error", error: error.code === "42501" ? "sessionExpired" : "generic" };
  }
  const l = String(fd.get("locale") ?? "es");
  const locale = hasLocale(l) ? l : "es";
  redirect(safeNextPath(String(fd.get("next") ?? ""), `/${locale}/dashboard?welcome=1`));
}
