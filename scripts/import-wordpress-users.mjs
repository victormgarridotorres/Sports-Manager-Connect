// =============================================================================
// Importa los usuarios registrados de la web anterior (WordPress) a Supabase.
//
// Se ejecuta en TU ordenador: el fichero con los datos no sale de él.
//
//   1) Analizar (no crea nada; muestra un resumen sin datos personales):
//        npm run import:users -- imports/usuarios.csv
//   2) Crear las cuentas:
//        npm run import:users -- imports/usuarios.csv --apply
//   3) Al publicar la web, enviar el email de bienvenida (de 50 en 50):
//        npm run import:users -- --invite --site https://sportsmanagerconnect.es --max 50
//
// Necesita en .env.local: NEXT_PUBLIC_SUPABASE_URL, SUPABASE_SECRET_KEY
// (Supabase → Project Settings → API Keys → «secret»), y para el paso 3 los
// datos SMTP_* del correo. Las contraseñas de WordPress no se pueden traer:
// cada persona crea una nueva desde el enlace del email de bienvenida.
// =============================================================================
import { readFileSync } from "node:fs";
import nextEnv from "@next/env";
import { createClient } from "@supabase/supabase-js";

nextEnv.loadEnvConfig(process.cwd(), false, { info() {}, error: console.error });

const args = process.argv.slice(2);
const flag = (name) => args.includes(name);
const opt = (name, def) => {
  const i = args.indexOf(name);
  return i >= 0 && args[i + 1] ? args[i + 1] : def;
};
const file = args.find((a, i) => !a.startsWith("--") && !["--site", "--max"].includes(args[i - 1]));

// ---------- CSV (comillas, comas y saltos de línea dentro de campos) ----------
export function parseCsv(text) {
  const rows = [];
  let row = [], field = "", quoted = false;
  const sep = (text.split("\n")[0].match(/;/g)?.length ?? 0) > (text.split("\n")[0].match(/,/g)?.length ?? 0) ? ";" : ",";
  for (let i = 0; i < text.length; i++) {
    const c = text[i];
    if (quoted) {
      if (c === '"' && text[i + 1] === '"') { field += '"'; i++; }
      else if (c === '"') quoted = false;
      else field += c;
    } else if (c === '"') quoted = true;
    else if (c === sep) { row.push(field); field = ""; }
    else if (c === "\n" || c === "\r") {
      if (c === "\r" && text[i + 1] === "\n") i++;
      row.push(field); rows.push(row); row = []; field = "";
    } else field += c;
  }
  if (field || row.length) { row.push(field); rows.push(row); }
  const [header, ...data] = rows.filter((r) => r.some((v) => v.trim() !== ""));
  const keys = header.map((h) => h.replace(/^﻿/, "").trim().toLowerCase());
  return { keys, rows: data.map((r) => Object.fromEntries(keys.map((k, i) => [k, (r[i] ?? "").trim()]))) };
}

const pick = (r, ...names) => {
  for (const n of names) if (r[n]) return r[n];
  return "";
};

// Rol de Ultimate Member / WordPress → rol de la web nueva.
export function mapRole(r) {
  const raw = [r.role, r.roles, r.um_role, r.wp_capabilities, r["wp_user_level"], r.tipo_perfil, r.tipo, r.perfil, r.account_type]
    .filter(Boolean).join(" ").toLowerCase();
  if (/administrator|administrador/.test(raw)) return "skip";
  if (/club/.test(raw)) return "club";
  if (/jugador|player|deportista/.test(raw)) return "player";
  if (/profesional|professional|entrenador|coach|agente|agent|fisio|preparador|ojeador|scout|arbitr/.test(raw)) return "professional";
  return "fan";
}

const EMAIL = /^[^@\s]+@[^@\s]+\.[^@\s]+$/;

function prepare(rows) {
  const seen = new Set();
  const out = [], stats = { filas: rows.length, sinEmail: 0, duplicados: 0, administradores: 0, inactivos: 0 };
  for (const r of rows) {
    const email = pick(r, "user_email", "email", "correo", "e-mail").toLowerCase();
    if (!EMAIL.test(email)) { stats.sinEmail++; continue; }
    if (seen.has(email)) { stats.duplicados++; continue; }
    seen.add(email);
    const role = mapRole(r);
    if (role === "skip") { stats.administradores++; continue; }
    const status = pick(r, "account_status", "um_account_status", "status").toLowerCase();
    if (/rejected|inactive|rechaz|inactiv|deleted/.test(status)) { stats.inactivos++; continue; }
    const name = pick(r, "display_name", "nombre_completo") ||
      [pick(r, "first_name", "nombre"), pick(r, "last_name", "apellidos")].filter(Boolean).join(" ") ||
      pick(r, "user_login", "nickname") || email.split("@")[0];
    out.push({ email, role, name: name.slice(0, 80), registered: pick(r, "user_registered", "fecha_registro") || null });
  }
  return { users: out, stats };
}

function summary(keys, prepared, rows) {
  const byRole = prepared.users.reduce((a, u) => ((a[u.role] = (a[u.role] ?? 0) + 1), a), {});
  // Etiquetas de rol tal como vienen de WordPress (no son datos personales): sirven para ajustar la conversión.
  const rawRoles = rows.reduce((a, r) => {
    const k = [r.role, r.roles, r.um_role, r.wp_capabilities].filter(Boolean).join(" | ").replace(/a:\d+:\{|s:\d+:|b:1;|[";{}]/g, " ").replace(/\s+/g, " ").trim().slice(0, 60) || "(vacío)";
    a[k] = (a[k] ?? 0) + 1;
    return a;
  }, {});
  console.log("Roles en WordPress:", JSON.stringify(rawRoles, null, 2));
  console.log("\nColumnas encontradas:", keys.join(", "));
  console.log("Resumen (sin datos personales):", JSON.stringify({ ...prepared.stats, aImportar: prepared.users.length, porTipo: byRole }, null, 2));
}

function admin() {
  const url = process.env.NEXT_PUBLIC_SUPABASE_URL, key = process.env.SUPABASE_SECRET_KEY;
  if (!url || !key) {
    console.error("\n✗ Falta SUPABASE_SECRET_KEY en .env.local (Supabase → Project Settings → API Keys → secret).\n");
    process.exit(1);
  }
  return createClient(url, key, { auth: { persistSession: false, autoRefreshToken: false } });
}

const sleep = (ms) => new Promise((r) => setTimeout(r, ms));

async function apply(users) {
  const sb = admin();
  let created = 0, existing = 0, failed = 0;
  for (const [i, u] of users.entries()) {
    const { error } = await sb.auth.admin.createUser({
      email: u.email,
      email_confirm: true,
      user_metadata: { imported_from: "wordpress", role: u.role, display_name: u.name, preferred_locale: "es", wp_registered: u.registered },
    });
    if (!error) created++;
    else if (/already|registered|exists/i.test(error.message)) existing++;
    else { failed++; console.error(`  ✗ fila ${i + 2}: ${error.message}`); }
    if ((i + 1) % 25 === 0) console.log(`  … ${i + 1}/${users.length}`);
    await sleep(150);
  }
  console.log(`\n✓ Cuentas creadas: ${created} · ya existían: ${existing} · con error: ${failed}`);
}

async function invite() {
  const site = opt("--site", "").replace(/\/$/, "");
  if (!/^https:\/\//.test(site)) {
    console.error("\n✗ Indica la dirección de la web publicada: --site https://sportsmanagerconnect.es\n");
    process.exit(1);
  }
  const max = Number(opt("--max", "50")) || 50;
  const sb = admin();
  const { data: pending, error } = await sb.from("account_private").select("profile_id").eq("imported_from", "wordpress").is("invited_at", null).limit(max);
  if (error) { console.error(error.message); process.exit(1); }
  if (!pending.length) { console.log("✓ No queda nadie por invitar."); return; }

  const nodemailer = (await import("nodemailer")).default;
  const { SMTP_HOST, SMTP_PORT = "587", SMTP_USER, SMTP_PASS } = process.env;
  if (!SMTP_HOST || !SMTP_USER || !SMTP_PASS) { console.error("✗ Faltan los datos SMTP_* en .env.local"); process.exit(1); }
  const port = Number(SMTP_PORT);
  const mailer = nodemailer.createTransport({ host: SMTP_HOST, port, secure: port === 465, requireTLS: port !== 465, auth: { user: SMTP_USER, pass: SMTP_PASS } });

  let sent = 0;
  for (const { profile_id } of pending) {
    const { data: u } = await sb.auth.admin.getUserById(profile_id);
    const email = u?.user?.email;
    const name = u?.user?.user_metadata?.display_name ?? "";
    if (!email) continue;
    const link = `${site}/es/forgot-password?email=${encodeURIComponent(email)}`;
    try {
      await mailer.sendMail({
        from: { name: "Sports Manager Connect", address: SMTP_USER },
        to: email,
        subject: "Estrenamos web: activa tu cuenta en Sports Manager Connect",
        text: `Hola${name ? `, ${name}` : ""}:\n\nSports Manager Connect estrena web, con Move, ofertas, mensajes, noticias y comunidad en 5 idiomas. Tu cuenta ya está en la nueva plataforma.\n\nPara entrar, crea una contraseña nueva aquí (la anterior no se ha trasladado por seguridad):\n${link}\n\nAl entrar por primera vez te pediremos que aceptes las nuevas condiciones. Si no quieres seguir, responde a este correo y borraremos tu cuenta.\n\nSports Manager Connect · ${SMTP_USER}`,
        html: `<div style="font-family:Arial,Helvetica,sans-serif;max-width:560px;margin:auto;color:#16223a">
<div style="background:#16223a;padding:22px 28px;border-radius:16px 16px 0 0"><b style="color:#fff;letter-spacing:.04em">SPORTS MANAGER</b><br><b style="color:#e2a233;font-size:11px;letter-spacing:.2em">CONNECT</b></div>
<div style="background:#fff;padding:28px;border:1px solid #e6e7eb;border-top:0;border-radius:0 0 16px 16px">
<h1 style="font-size:21px;margin:0 0 12px">¡Estrenamos web${name ? `, ${escape(name)}` : ""}!</h1>
<p style="font-size:15px;line-height:1.6">Sports Manager Connect estrena plataforma: Move, ofertas, mensajes, noticias y comunidad, en 5 idiomas. <b>Tu cuenta ya está en la nueva web.</b></p>
<p style="font-size:15px;line-height:1.6">Para entrar, crea una contraseña nueva (la anterior no se ha trasladado por seguridad):</p>
<p><a href="${link}" style="display:inline-block;padding:14px 26px;background:#e2a233;color:#16223a;border-radius:999px;font-weight:bold;text-decoration:none">Crear mi contraseña</a></p>
<p style="font-size:12.5px;color:#6b6f7b;line-height:1.6">Al entrar por primera vez te pediremos que aceptes las nuevas condiciones. Si no quieres seguir, responde a este correo y borraremos tu cuenta.</p>
</div></div>`,
      });
      await sb.from("account_private").update({ invited_at: new Date().toISOString() }).eq("profile_id", profile_id);
      sent++;
      process.stdout.write(`\r  enviados ${sent}/${pending.length}`);
      await sleep(4000); // sin prisas: evita que IONOS lo tome por spam
    } catch (e) {
      console.error(`\n✗ Error enviando (se reintentará la próxima vez): ${e.code ?? ""} ${e.message}`);
      break;
    }
  }
  console.log(`\n✓ Invitaciones enviadas: ${sent}. Vuelve a ejecutar el comando para el siguiente lote.`);
}
function escape(s) {
  return String(s).replace(/[&<>"']/g, (c) => ({ "&": "&amp;", "<": "&lt;", ">": "&gt;", '"': "&quot;", "'": "&#39;" })[c]);
}

async function main() {
  if (flag("--invite")) return invite();
  if (!file) {
    console.error("\nUso: npm run import:users -- imports/usuarios.csv [--apply]\n");
    process.exit(1);
  }
  const { keys, rows } = parseCsv(readFileSync(file, "utf8"));
  const prepared = prepare(rows);
  summary(keys, prepared, rows);
  if (!flag("--apply")) {
    console.log("\nEsto ha sido solo un análisis: no se ha creado nada. Si el resumen es correcto, repite el comando añadiendo --apply\n");
    return;
  }
  await apply(prepared.users);
}

if (import.meta.url === `file://${process.argv[1]}`) main();
