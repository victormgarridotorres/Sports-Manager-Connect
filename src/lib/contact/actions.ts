"use server";

import { createHash } from "node:crypto";
import { headers } from "next/headers";
import { after } from "next/server";
import { z } from "zod";
import { hasLocale } from "@/i18n/config";
import { getDictionary } from "@/i18n/get-dictionary";
import type { FieldErrorKey, FormState } from "@/lib/auth/form-state";
import { emailLayout, escapeHtml, mailConfig, sendMail } from "@/lib/email/mailer";
import { getSiteUrl } from "@/lib/supabase/env";
import { createClient } from "@/lib/supabase/server";
import { contactTopics } from "./options";

const schema = z.object({
  topic: z.enum(contactTopics),
  name: z.string().trim().min(2).max(100),
  email: z.string().trim().toLowerCase().pipe(z.email().max(254)),
  message: z.string().trim().min(10).max(5000),
  consent: z.literal("on"),
});

/** Resumen de la IP (no se guarda la IP): sirve solo para el límite antispam. */
async function ipHash() {
  const h = await headers();
  const ip = h.get("x-forwarded-for")?.split(",")[0]?.trim() || h.get("x-real-ip") || "";
  if (!ip) return null;
  return createHash("sha256").update(`${ip}|${process.env.NEXT_PUBLIC_SUPABASE_URL ?? ""}`).digest("hex").slice(0, 32);
}

export async function submitContact(_prev: FormState, fd: FormData): Promise<FormState> {
  // Campo trampa: los robots lo rellenan, las personas no lo ven.
  if (String(fd.get("website") ?? "") !== "") return { status: "success" };

  const parsed = schema.safeParse(Object.fromEntries(fd.entries()));
  if (!parsed.success) {
    const fields: Record<string, FieldErrorKey> = {};
    for (const i of parsed.error.issues) {
      const f = String(i.path[0]);
      fields[f] = f === "email" ? "email" : f === "message" ? "contactMessage" : f === "name" || f === "consent" ? "required" : "invalid";
    }
    return { status: "error", error: "invalidForm", fields };
  }
  const localeRaw = String(fd.get("locale") ?? "es");
  const locale = hasLocale(localeRaw) ? localeRaw : "es";
  const d = parsed.data;

  const supabase = await createClient();
  const { data: id, error } = await supabase.rpc("submit_contact", {
    p_topic: d.topic,
    p_name: d.name,
    p_email: d.email,
    p_message: d.message,
    p_locale: locale,
    p_ip_hash: await ipHash(),
  });
  if (error || !id) {
    if (error?.hint === "rate_limited") return { status: "error", error: "rateLimited" };
    console.error("[contact:save]", error?.code, error?.message);
    return { status: "error", error: "generic" };
  }

  // Los emails se envían DESPUÉS de responder: la persona ve «Mensaje enviado» al
  // momento aunque el servidor de correo tarde. El mensaje ya está guardado.
  const cfg = mailConfig();
  if (cfg) after(async () => {
    const es = (await getDictionary("es")).contact;
    const topic = es.topics[d.topic];
    // 1) A info@: con «Responder» se contesta directamente a quien escribió.
    const toUs = await sendMail({
      to: cfg.contactTo,
      replyTo: { name: d.name, address: d.email },
      subject: `[${es.mailTag} · ${topic}] ${d.name}`,
      text: `${es.mailIntro}\n\n${es.fields.name}: ${d.name}\n${es.fields.email}: ${d.email}\n${es.fields.topic}: ${topic}\n${es.mailLanguage}: ${locale.toUpperCase()}\n\n${d.message}\n\n— ${getSiteUrl()}/es/admin/contact`,
      html: emailLayout(
        escapeHtml(`${topic} · ${d.name}`),
        `<p style="margin:0 0 12px;font-size:14px;color:#33353f"><b>${escapeHtml(es.fields.email)}:</b> <a href="mailto:${escapeHtml(d.email)}" style="color:#c8841c">${escapeHtml(d.email)}</a><br><b>${escapeHtml(es.mailLanguage)}:</b> ${locale.toUpperCase()}</p>
         <div style="padding:14px 16px;background:#f5f6f8;border-radius:10px;font-size:14px;line-height:1.6;white-space:pre-line">${escapeHtml(d.message)}</div>`,
        escapeHtml(es.mailFooter),
      ),
    });
    if (toUs.ok) await supabase.rpc("contact_mark_sent", { p_id: id });
    else console.error("[contact:mail]", toUs.error);

    // 2) Acuse de recibo a quien escribió, en su idioma y SIN copiar su mensaje
    //    (así el formulario no sirve para enviar spam a terceros).
    const t = (await getDictionary(locale)).contact;
    const ack = await sendMail({
      to: d.email,
      subject: t.ackSubject,
      text: `${t.ackHello.replace("{name}", d.name)}\n\n${t.ackBody}\n\nSports Manager Connect · ${cfg.contactTo}`,
      html: emailLayout(
        escapeHtml(t.ackHello.replace("{name}", d.name)),
        `<p style="margin:0;font-size:15px;line-height:1.6;color:#33353f">${escapeHtml(t.ackBody)}</p>`,
        `Sports Manager Connect · <a href="mailto:${escapeHtml(cfg.contactTo)}" style="color:#c8841c">${escapeHtml(cfg.contactTo)}</a>`,
      ),
    });
    if (!ack.ok) console.error("[contact:ack]", ack.error);
  });
  else {
    console.warn("[contact] SMTP sin configurar: el mensaje se ha guardado en el panel, pero no se ha enviado por email.");
  }
  return { status: "success" };
}
