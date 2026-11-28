// Envía supabase/config.toml a Supabase usando las variables de .env.local
// (la contraseña del correo, SMTP_PASS), leídas igual que las lee la web.
// Uso: npm run supabase:push
import { spawn } from "node:child_process";
import nextEnv from "@next/env";

const { loadEnvConfig } = nextEnv;
loadEnvConfig(process.cwd(), false, { info() {}, error: console.error });

if (!process.env.SMTP_PASS) {
  console.error("\n✗ Falta SMTP_PASS en el fichero .env.local (la contraseña de info@sportsmanagerconnect.es).\n");
  process.exit(1);
}
console.log(`Usando el buzón ${process.env.SMTP_USER ?? "(sin SMTP_USER)"} para los emails de Supabase…\n`);
const child = spawn("npx", ["supabase", "config", "push", ...process.argv.slice(2)], { stdio: "inherit", env: process.env });
child.on("exit", (code) => process.exit(code ?? 1));
