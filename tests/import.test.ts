import { readFileSync } from "node:fs";
import { describe, expect, it } from "vitest";
import { mapRole, parseCsv } from "../scripts/import-wordpress-users.mjs";

const sql = readFileSync("supabase/migrations/20261207000000_imported_users.sql", "utf8");

describe("importación de usuarios de WordPress", () => {
  it("lee CSV con comillas, comas, punto y coma y saltos de línea", () => {
    const a = parseCsv('"user_email","display_name"\n"a@x.es","Pérez, ""Pepe"""\n"b@x.es","Línea\nDos"\n');
    expect(a.keys).toEqual(["user_email", "display_name"]);
    expect(a.rows).toEqual([
      { user_email: "a@x.es", display_name: 'Pérez, "Pepe"' },
      { user_email: "b@x.es", display_name: "Línea\nDos" },
    ]);
    const b = parseCsv("﻿User_Email;Roles\r\nc@x.es;um_club\r\n");
    expect(b.rows).toEqual([{ user_email: "c@x.es", roles: "um_club" }]);
  });

  it.each([
    [{ roles: "administrator" }, "skip"],
    [{ roles: "um_club" }, "club"],
    [{ roles: "um_jugador" }, "player"],
    [{ roles: "um_entrenador" }, "professional"],
    [{ wp_capabilities: 'a:1:{s:13:"um_profesional";b:1;}' }, "professional"],
    [{ roles: "subscriber" }, "fan"],
    [{}, "fan"],
  ])("rol %j → %s", (row, role) => {
    expect(mapRole(row)).toBe(role);
  });
});

describe("cuentas importadas (BD)", () => {
  it("se crean sin consentimientos y sin permisos hasta aceptar", () => {
    expect(sql).toMatch(/alter column terms_accepted_at drop not null/);
    expect(sql).toMatch(/not public\.needs_consent\(p\.id\)/);
    const has = sql.slice(sql.indexOf("create or replace function public.has_permission"));
    expect(has.slice(0, has.indexOf("$$;"))).toContain("not public.needs_consent(p.id)");
  });
  it("las altas normales siguen exigiendo términos y mayoría de edad", () => {
    const fn = sql.slice(sql.indexOf("create or replace function public.handle_new_user"));
    expect(fn).toMatch(/if not v_imported then[\s\S]*terms_and_privacy_consent_required[\s\S]*adult_confirmation_required/);
  });
  it("aceptar exige confirmar la mayoría de edad", () => {
    const fn = sql.slice(sql.indexOf("create or replace function public.accept_terms"));
    expect(fn.slice(0, fn.indexOf("$$;"))).toContain("adult_confirmation_required");
  });
});
