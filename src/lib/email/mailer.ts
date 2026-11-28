import "server-only";
import nodemailer from "nodemailer";

/*
 * Envío de emails desde la propia web (formulario de contacto y, más adelante,
 * avisos), con el buzón de IONOS. Los datos salen de las variables de entorno
 * de .env.local; la contraseña nunca está en el código.
 */

export type MailConfig = { host: string; port: number; user: string; pass: string; contactTo: string };

export function mailConfig(): MailConfig | null {
  const host = process.env.SMTP_HOST?.trim();
  const user = process.env.SMTP_USER?.trim();
  const pass = process.env.SMTP_PASS;
  if (!host || !user || !pass) return null;
  const port = Number(process.env.SMTP_PORT ?? 587) || 587;
  return { host, port, user, pass, contactTo: process.env.CONTACT_TO?.trim() || user };
}

let cached: { key: string; transport: nodemailer.Transporter } | null = null;

function transport(c: MailConfig) {
  const key = `${c.host}:${c.port}:${c.user}`;
  if (cached?.key === key) return cached.transport;
  const t = nodemailer.createTransport({
    host: c.host,
    port: c.port,
    secure: c.port === 465, // 465 = SSL directo; 587 = STARTTLS
    requireTLS: c.port !== 465,
    auth: { user: c.user, pass: c.pass },
    connectionTimeout: 15_000,
    greetingTimeout: 15_000,
    socketTimeout: 20_000,
    // Diagnóstico opcional: SMTP_DEBUG=1 muestra la conversación con el servidor (sin contraseñas).
    logger: process.env.SMTP_DEBUG === "1",
    debug: process.env.SMTP_DEBUG === "1",
  });
  cached = { key, transport: t };
  return t;
}

export type Mail = { to: string; subject: string; text: string; html?: string; replyTo?: string | { name: string; address: string } };

/** Envía un email. Devuelve un error legible (sin datos sensibles) si falla. */
export async function sendMail(mail: Mail): Promise<{ ok: true } | { ok: false; error: string }> {
  const c = mailConfig();
  if (!c) return { ok: false, error: "not_configured" };
  try {
    await transport(c).sendMail({
      from: { name: "Sports Manager Connect", address: c.user },
      to: mail.to,
      replyTo: mail.replyTo,
      subject: mail.subject,
      text: mail.text,
      html: mail.html,
    });
    return { ok: true };
  } catch (e) {
    return { ok: false, error: describeError(e) };
  }
}

/** Traduce los errores de SMTP más habituales a algo que se entienda. */
export function describeError(e: unknown): string {
  const err = e as { code?: string; responseCode?: number; response?: string; message?: string };
  const raw = `${err.code ?? ""} ${err.responseCode ?? ""} ${err.response ?? err.message ?? ""}`.trim();
  const pass = process.env.SMTP_PASS;
  const safe = (pass ? raw.split(pass).join("***") : raw).slice(0, 300);
  if (err.code === "EAUTH" || err.responseCode === 535) return `auth_failed: ${safe}`;
  if (err.code === "ETIMEDOUT" || err.code === "ECONNECTION" || err.code === "ESOCKET" || err.code === "ECONNREFUSED") return `connection_failed: ${safe}`;
  if (err.code === "EENVELOPE" || err.responseCode === 550 || err.responseCode === 553) return `rejected: ${safe}`;
  return `other: ${safe}`;
}

export const escapeHtml = (s: string) => s.replace(/[&<>"']/g, (c) => ({ "&": "&amp;", "<": "&lt;", ">": "&gt;", '"': "&quot;", "'": "&#39;" })[c]!);

/** Mismo diseño que las plantillas de Supabase (cabecera azul, botón dorado). */
export function emailLayout(title: string, bodyHtml: string, footer: string) {
  return `<!DOCTYPE html><html><body style="margin:0;padding:0;background:#f5f6f8">
<table role="presentation" width="100%" cellpadding="0" cellspacing="0" style="background:#f5f6f8;padding:24px 12px"><tr><td align="center">
<table role="presentation" width="100%" cellpadding="0" cellspacing="0" style="max-width:560px;background:#fff;border-radius:16px;overflow:hidden;font-family:Arial,Helvetica,sans-serif;color:#16223a">
<tr><td style="background:#16223a;padding:22px 32px"><span style="font-size:16px;font-weight:bold;letter-spacing:.04em;color:#fff">SPORTS MANAGER</span><br><span style="font-size:11px;font-weight:bold;letter-spacing:.2em;color:#e2a233">CONNECT</span></td></tr>
<tr><td style="padding:30px 32px 20px"><h1 style="margin:0 0 12px;font-size:21px;line-height:1.3">${title}</h1>${bodyHtml}</td></tr>
<tr><td style="padding:20px 32px 24px;font-size:12px;line-height:1.6;color:#6b6f7b;border-top:1px solid #e6e7eb">${footer}</td></tr>
</table></td></tr></table></body></html>`;
}
