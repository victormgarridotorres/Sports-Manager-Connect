-- =============================================================================
-- Formulario de contacto
--
-- * Los mensajes se guardan aquí (además de enviarse por email a info@), así
--   no se pierde ninguno aunque falle el correo.
-- * Cualquiera puede escribir (también sin cuenta), con límites antispam.
--   De la IP solo se guarda un resumen (hash), nunca la IP.
-- * Solo la administración puede leerlos y marcarlos como atendidos.
-- =============================================================================

create type public.contact_topic as enum ('general', 'support', 'partners', 'press', 'privacy');

create table public.contact_messages (
  id          uuid primary key default gen_random_uuid(),
  topic       public.contact_topic not null default 'general',
  name        text not null check (char_length(btrim(name)) between 2 and 100),
  email       text not null check (char_length(email) <= 254 and email ~ '^[^@\s]+@[^@\s]+\.[^@\s]+$'),
  message     text not null check (char_length(btrim(message)) between 10 and 5000),
  locale      text not null default 'es' check (locale ~ '^[a-z]{2}$'),
  user_id     uuid references public.profiles (id) on delete set null,
  ip_hash     text check (ip_hash is null or char_length(ip_hash) <= 128),
  email_sent  boolean not null default false,
  created_at  timestamptz not null default now(),
  handled_at  timestamptz,
  handled_by  uuid references public.profiles (id) on delete set null
);
create index contact_messages_recent on public.contact_messages (created_at desc);
create index contact_messages_ip on public.contact_messages (ip_hash, created_at desc);

alter table public.contact_messages enable row level security;
revoke all on public.contact_messages from anon, authenticated;

create function public.submit_contact(
  p_topic public.contact_topic, p_name text, p_email text, p_message text, p_locale text, p_ip_hash text
)
returns uuid
language plpgsql
security definer
set search_path = ''
as $$
declare
  v_id uuid;
  v_email text := lower(btrim(p_email));
begin
  if (select count(*) from public.contact_messages where created_at > now() - interval '1 hour'
        and (email = v_email or (p_ip_hash is not null and ip_hash = p_ip_hash))) >= 5
     or (select count(*) from public.contact_messages where created_at > now() - interval '1 hour') >= 200 then
    raise exception 'rate limited' using errcode = 'P0001', hint = 'rate_limited';
  end if;
  insert into public.contact_messages (topic, name, email, message, locale, user_id, ip_hash)
  values (p_topic, btrim(p_name), v_email, btrim(p_message),
          case when p_locale ~ '^[a-z]{2}$' then p_locale else 'es' end, auth.uid(), p_ip_hash)
  returning id into v_id;
  return v_id;
end;
$$;

-- Lo marca la propia web tras enviar el email a info@ (solo ese mensaje, recién creado).
create function public.contact_mark_sent(p_id uuid)
returns void
language sql
security definer
set search_path = ''
as $$
  update public.contact_messages set email_sent = true
   where id = p_id and created_at > now() - interval '5 minutes';
$$;

create function public.admin_contact_messages(p_handled boolean default false, p_limit integer default 100)
returns table (id uuid, topic public.contact_topic, name text, email text, message text, locale text,
               user_id uuid, email_sent boolean, created_at timestamptz, handled_at timestamptz, handled_by_name text)
language plpgsql
stable
security definer
set search_path = ''
as $$
begin
  perform public.admin_require();
  return query
  select c.id, c.topic, c.name, c.email, c.message, c.locale, c.user_id, c.email_sent, c.created_at, c.handled_at, h.display_name
  from public.contact_messages c
  left join public.profiles h on h.id = c.handled_by
  where (c.handled_at is not null) = coalesce(p_handled, false)
  order by c.created_at desc
  limit least(greatest(coalesce(p_limit, 100), 1), 500);
end;
$$;

create function public.admin_contact_handle(p_id uuid, p_handled boolean)
returns void
language plpgsql
security definer
set search_path = ''
as $$
begin
  perform public.admin_require();
  update public.contact_messages
     set handled_at = case when p_handled then now() end,
         handled_by = case when p_handled then auth.uid() end
   where id = p_id;
  insert into public.admin_log (actor_id, action, target_id, details)
  values (auth.uid(), case when p_handled then 'contact_handled' else 'contact_reopened' end, null, jsonb_build_object('message', p_id));
end;
$$;

revoke execute on function public.submit_contact(public.contact_topic, text, text, text, text, text) from public;
revoke execute on function public.contact_mark_sent(uuid) from public;
grant execute on function public.submit_contact(public.contact_topic, text, text, text, text, text) to anon, authenticated;
grant execute on function public.contact_mark_sent(uuid) to anon, authenticated;
revoke execute on function public.admin_contact_messages(boolean, integer), public.admin_contact_handle(uuid, boolean) from public, anon;
grant execute on function public.admin_contact_messages(boolean, integer), public.admin_contact_handle(uuid, boolean) to authenticated;

-- El resumen del panel cuenta también los mensajes de contacto sin atender.
create function public.admin_contact_open()
returns bigint
language plpgsql
stable
security definer
set search_path = ''
as $$
begin
  perform public.admin_require();
  return (select count(*) from public.contact_messages where handled_at is null);
end;
$$;
revoke execute on function public.admin_contact_open() from public, anon;
grant execute on function public.admin_contact_open() to authenticated;
