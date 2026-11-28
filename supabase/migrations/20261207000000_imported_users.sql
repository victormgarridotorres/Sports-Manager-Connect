-- =============================================================================
-- Usuarios importados de la web anterior (WordPress)
--
-- * El programa scripts/import-wordpress-users.mjs crea las cuentas con
--   user_metadata.imported_from = 'wordpress', SIN contraseña ni consentimientos.
-- * Hasta que la persona acepte las condiciones nuevas y confirme que es mayor
--   de edad (pantalla /bienvenida → accept_terms):
--     - no tiene ningún permiso (has_permission / my_permissions),
--     - su perfil no lo ve nadie más (can_view_profile).
-- =============================================================================

alter table public.account_private
  alter column terms_accepted_at drop not null,
  alter column privacy_accepted_at drop not null,
  alter column adult_confirmed_at drop not null,
  add column if not exists imported_from text check (imported_from is null or imported_from in ('wordpress')),
  add column if not exists imported_at timestamptz,
  add column if not exists invited_at timestamptz;

create or replace function public.needs_consent(p_profile uuid)
returns boolean
language sql
stable
security definer
set search_path = ''
as $$
  select exists (
    select 1 from public.account_private
    where profile_id = p_profile
      and (terms_accepted_at is null or privacy_accepted_at is null or adult_confirmed_at is null)
  );
$$;
revoke execute on function public.needs_consent(uuid) from public;
grant execute on function public.needs_consent(uuid) to anon, authenticated;

-- Alta: las cuentas importadas no traen consentimientos (los darán al entrar).
create or replace function public.handle_new_user()
returns trigger
language plpgsql
security definer
set search_path = ''
as $$
declare
  meta        jsonb := coalesce(new.raw_user_meta_data, '{}'::jsonb);
  v_imported  boolean := coalesce(meta ->> 'imported_from', '') = 'wordpress';
  v_role      public.user_role;
  v_name      text  := nullif(btrim(meta ->> 'display_name'), '');
  v_country   text  := nullif(upper(btrim(meta ->> 'country')), '');
  v_locale    text  := coalesce(nullif(meta ->> 'preferred_locale', ''), 'es');
  v_status    public.verification_status;
begin
  v_role := coalesce(nullif(meta ->> 'role', ''), 'fan')::public.user_role;

  if not v_imported then
    if coalesce(meta ->> 'terms_accepted', '') <> 'true'
       or coalesce(meta ->> 'privacy_accepted', '') <> 'true' then
      raise exception 'terms_and_privacy_consent_required' using errcode = 'check_violation';
    end if;
    if coalesce(meta ->> 'adult_confirmed', '') <> 'true' then
      raise exception 'adult_confirmation_required' using errcode = 'check_violation';
    end if;
  end if;

  if v_name is null then
    v_name := split_part(coalesce(new.email, 'user'), '@', 1);
  end if;
  v_name := left(v_name, 80);
  if v_locale not in ('es', 'en', 'fr', 'de', 'pt') then
    v_locale := 'es';
  end if;
  if v_country is not null and v_country !~ '^[A-Z]{2}$' then
    v_country := null;
  end if;

  v_status := case
    when v_role in ('professional', 'club') then 'pending'::public.verification_status
    else 'not_required'::public.verification_status
  end;

  insert into public.profiles (id, role, display_name, country, preferred_locale, verification_status)
  values (new.id, v_role, v_name, v_country, v_locale, v_status);

  if v_imported then
    insert into public.account_private (profile_id, marketing_opt_in, imported_from, imported_at)
    values (new.id, false, 'wordpress', now());
  else
    insert into public.account_private
      (profile_id, terms_accepted_at, privacy_accepted_at, adult_confirmed_at, marketing_opt_in)
    values (new.id, now(), now(), now(), coalesce(meta ->> 'marketing_opt_in', '') = 'true');
  end if;

  case v_role
    when 'player' then
      insert into public.player_profiles (profile_id, position)
      values (new.id, nullif(meta ->> 'player_position', '')::public.player_position);
    when 'professional' then
      insert into public.professional_profiles (profile_id, professional_type)
      values (new.id, nullif(meta ->> 'professional_type', '')::public.professional_type);
    when 'club' then
      insert into public.clubs (owner_id, name, country)
      values (new.id, v_name, v_country);
    else
      null;
  end case;

  return new;
end;
$$;

-- Sin consentimiento: ningún permiso.
create or replace function public.has_permission(p_permission text)
returns boolean
language sql
stable
security definer
set search_path = ''
as $$
  select exists (
    select 1
    from public.profiles p
    join public.role_permissions rp on rp.role = p.role
    where p.id = auth.uid()
      and rp.permission = p_permission
      and (not rp.requires_verification or p.verification_status = 'verified')
      and not public.is_suspended(p.id)
      and not public.needs_consent(p.id)
  );
$$;

create or replace function public.my_permissions()
returns setof text
language sql
stable
security definer
set search_path = ''
as $$
  select rp.permission
  from public.profiles p
  join public.role_permissions rp on rp.role = p.role
  where p.id = auth.uid()
    and (not rp.requires_verification or p.verification_status = 'verified')
    and not public.is_suspended(p.id)
    and not public.needs_consent(p.id)
  order by rp.permission;
$$;

-- Sin consentimiento: el perfil no lo ve nadie más (salvo la propia persona y la administración).
create or replace function public.can_view_profile(p_profile_id uuid)
returns boolean
language sql
stable
security definer
set search_path = ''
as $$
  select exists (
    select 1 from public.profiles p
    where p.id = p_profile_id
      and (
        p.id = auth.uid()
        or public.is_admin()
        or (not public.is_suspended(p.id) and not public.needs_consent(p.id) and (
              p.visibility = 'public'
              or (p.visibility = 'verified_only' and exists (
                    select 1 from public.profiles v
                    where v.id = auth.uid()
                      and v.role in ('club', 'professional')
                      and v.verification_status = 'verified'))))
      )
  );
$$;

-- Aceptar las condiciones nuevas (pantalla de bienvenida de las cuentas importadas).
create or replace function public.accept_terms(p_adult boolean, p_marketing boolean default false)
returns void
language plpgsql
security definer
set search_path = ''
as $$
begin
  if auth.uid() is null then raise exception 'not authenticated' using errcode = '42501'; end if;
  if not coalesce(p_adult, false) then
    raise exception 'adult_confirmation_required' using errcode = 'check_violation';
  end if;
  update public.account_private
     set terms_accepted_at = coalesce(terms_accepted_at, now()),
         privacy_accepted_at = coalesce(privacy_accepted_at, now()),
         adult_confirmed_at = coalesce(adult_confirmed_at, now()),
         marketing_opt_in = coalesce(p_marketing, false)
   where profile_id = auth.uid();
end;
$$;
revoke execute on function public.accept_terms(boolean, boolean) from public, anon;
grant execute on function public.accept_terms(boolean, boolean) to authenticated;
