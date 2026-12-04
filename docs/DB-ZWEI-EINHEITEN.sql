-- Zwei freie Einheiten statt Testzeit, Paket erst nach dem ersten Boxer (Entscheidung des Betreibers, 04.12.2026)
-- Ausgeführt in Supabase am 04.12.2026 nach dem Okay des Betreibers (Migration zwei_einheiten_geplant).
--
-- Was sich ändert:
-- 1. Neue Spalte gyms.geplant: Der Trainer gibt nach der Registrierung an, wie viele Boxer mitmachen sollen (3, 5 oder 10).
-- 2. Neue Funktion gym_geplant_setzen: setzt diese Zahl (nur der Trainer, nur solange kein Paket gekauft ist).
-- 3. gym_platz_anlegen: Ohne Paket darf der Trainer so viele Boxer anlegen, wie er geplant hat.
-- 4. gym_laden: gibt zusätzlich 'geplant' und 'zwei_einheiten' zurück. 'zwei_einheiten' ist wahr, sobald ein Boxer
--    des Vereins zwei Einheiten erledigt hat. Dann zeigt die App dem Trainer „Paket kaufen“.
--
-- Was gleich bleibt:
-- - Die Store-App 1.1 setzt nie 'geplant'. Für sie ändert sich nichts (Freischaltung durch den Admin wie bisher).
-- - gym_mein_zugang bleibt: Ein Boxer mit Platz in einem Verein ohne Paket bekommt weiter 'probe_vorbei'.
--   Die neue App liest das als „Verein hat noch kein Paket“ und gibt ihm die zwei freien Einheiten.
-- - Die zwei freien Einheiten zählt die App im Konto des Nutzers (user_state, Feld test.n), nicht die Datenbank.

alter table public.gyms add column if not exists geplant integer;
alter table public.gyms drop constraint if exists gyms_geplant_check;
alter table public.gyms add constraint gyms_geplant_check check (geplant is null or geplant in (3, 5, 10));

create or replace function public.gym_geplant_setzen(p_plaetze integer)
 returns jsonb
 language plpgsql
 security definer
 set search_path to ''
as $function$
declare
  uid uuid := (select auth.uid());
  g public.gyms;
begin
  if uid is null then raise exception 'Nicht angemeldet' using errcode = '42501'; end if;
  if p_plaetze is null or p_plaetze not in (3, 5, 10) then raise exception 'Bitte 3, 5 oder 10 Boxer wählen'; end if;
  select * into g from public.gyms where owner_id = uid for update;
  if not found then raise exception 'Kein Verein angelegt'; end if;
  if g.seats > 0 then raise exception 'Das Paket ist schon gekauft'; end if;
  if (select count(*) from public.gym_seats where gym_id = g.id) > p_plaetze then
    raise exception 'Du hast schon mehr Boxer angelegt. Lösche zuerst einen Boxer';
  end if;
  update public.gyms set geplant = p_plaetze where id = g.id;
  return public.gym_laden();
end
$function$;
revoke all on function public.gym_geplant_setzen(integer) from public, anon;
grant execute on function public.gym_geplant_setzen(integer) to authenticated;

create or replace function public.gym_laden()
 returns jsonb
 language plpgsql
 stable security definer
 set search_path to ''
as $function$
declare
  uid uuid := (select auth.uid());
  g public.gyms;
begin
  if uid is null then raise exception 'Nicht angemeldet' using errcode = '42501'; end if;
  select * into g from public.gyms where owner_id = uid;
  if not found then return null; end if;
  return jsonb_build_object(
    'name', g.name,
    'plaetze_gesamt', g.seats,
    'probe', case when g.seats > 0 then null when g.test_bis is null then 'keine' when g.test_bis > now() then 'laeuft' else 'vorbei' end,
    'test_bis', case when g.seats = 0 then g.test_bis else null end,
    'plaetze_erlaubt', case when g.seats > 0 then g.seats when g.test_bis > now() then coalesce(g.test_plaetze, 0) else coalesce(g.geplant, 0) end,
    'test_plaetze', g.test_plaetze,
    'frei', g.seats = 0 and g.frei,
    'geplant', g.geplant,
    'zwei_einheiten', exists (
      select 1
      from public.gym_seats s
      join public.user_state st on st.user_id = s.member_id
      where s.gym_id = g.id
        and jsonb_typeof(st.state -> 'done') = 'object'
        and (select count(*) from jsonb_object_keys(st.state -> 'done')) >= 2
    ),
    'plaetze', coalesce((
      select jsonb_agg(jsonb_build_object('id', s.id, 'name', s.name, 'code', s.code, 'belegt', s.member_id is not null) order by s.created_at)
      from public.gym_seats s where s.gym_id = g.id
    ), '[]'::jsonb)
  );
end
$function$;

create or replace function public.gym_platz_anlegen(p_name text)
 returns jsonb
 language plpgsql
 security definer
 set search_path to ''
as $function$
declare
  uid uuid := (select auth.uid());
  g public.gyms;
  erlaubt int;
  neu text;
  roh text;
begin
  if uid is null then raise exception 'Nicht angemeldet' using errcode = '42501'; end if;
  if p_name is null or char_length(btrim(p_name)) = 0 then raise exception 'Bitte einen Namen eingeben'; end if;
  select * into g from public.gyms where owner_id = uid for update;
  if not found then raise exception 'Kein Verein angelegt'; end if;
  erlaubt := case when g.seats > 0 then g.seats when public.gym_test_laeuft(g.id) then coalesce(g.test_plaetze, 0) else coalesce(g.geplant, 0) end;
  if erlaubt = 0 and g.test_bis is not null then raise exception 'Die Testwoche ist vorbei. Für weitere Boxer brauchst du ein Paket'; end if; -- wie bisher (Store-App 1.1)
  if erlaubt = 0 then raise exception 'Gib zuerst an, wie viele Boxer mitmachen sollen'; end if;
  if (select count(*) from public.gym_seats where gym_id = g.id) >= erlaubt then raise exception 'Alle Plätze sind vergeben'; end if;
  loop
    roh := upper(substr(replace(gen_random_uuid()::text, '-', ''), 1, 12));
    neu := substr(roh, 1, 4) || '-' || substr(roh, 5, 4) || '-' || substr(roh, 9, 4);
    exit when not exists (select 1 from public.gym_seats where code = neu);
  end loop;
  insert into public.gym_seats (gym_id, name, code) values (g.id, left(btrim(p_name), 60), neu);
  return public.gym_laden();
end
$function$;
