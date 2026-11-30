-- Freischaltung für ausgewählte Vereine (30.11.2026, Wunsch des Betreibers).
-- STATUS: ausgeführt in Supabase (last-round) am 30.11.2026, nach dem "Ja, ausführen" des Betreibers. Spalte, drei Funktionen und gym_laden() geprüft.
--
-- Regel: Der Admin schaltet einen Verein frei. Der Trainer und 3 Boxer trainieren dann ohne Werbung und ohne Bezahlen,
-- so lange, wie der Admin es bestimmt (Datum). Die Freischaltung ersetzt für diesen Verein die Standard-Testwoche.
--   - Alle anderen Vereine behalten die Standard-Testwoche (Paket nach Wahl, 7 Tage, der Trainer startet sie selbst).
--   - Nach Ablauf: wie nach einer Testwoche. Mit gekauftem Paket läuft alles weiter, ohne Paket Werbung oder Abo.
--   - Der Trainer kann danach keine Testwoche mehr starten (test_bis ist gesetzt), es gibt keine zweite Gratisphase.
-- Technik: Die Freischaltung nutzt dieselben Felder wie die Testwoche (test_bis, test_plaetze = 3). Dadurch gelten Zugang,
-- Werbefreiheit und Platzgrenze ohne weitere Änderung. Neu ist nur die Markierung gyms.frei und drei Funktionen für den Admin.
--
-- Rückgängig machen:
--   drop function if exists public.admin_verein_freischalten(uuid, timestamptz), public.admin_verein_frei_beenden(uuid), public.admin_verein_frei_status(uuid);
--   alter table public.gyms drop column if exists frei;
--   danach gym_laden() aus docs/DB-TESTWOCHE.sql erneut ausführen.

alter table public.gyms add column if not exists frei boolean not null default false;

-- Eigenen Verein laden: wie bisher, dazu 'frei' (true, wenn der Admin den Verein freigeschaltet hat und kein Paket gekauft ist)
create or replace function public.gym_laden()
returns jsonb
language plpgsql
stable
security definer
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
    'plaetze_erlaubt', case when g.seats > 0 then g.seats when g.test_bis > now() then coalesce(g.test_plaetze, 0) else 0 end,
    'test_plaetze', g.test_plaetze,
    'frei', g.seats = 0 and g.frei,
    'plaetze', coalesce((
      select jsonb_agg(jsonb_build_object('id', s.id, 'name', s.name, 'code', s.code, 'belegt', s.member_id is not null) order by s.created_at)
      from public.gym_seats s where s.gym_id = g.id
    ), '[]'::jsonb)
  );
end
$function$;

-- Admin: Stand der Freischaltung eines Vereins
create or replace function public.admin_verein_frei_status(p_gym uuid)
returns jsonb
language plpgsql
stable
security definer
set search_path to ''
as $function$
declare
  g public.gyms;
begin
  if not public.is_admin() then raise exception 'Kein Zugriff' using errcode = '42501'; end if;
  select * into g from public.gyms where id = p_gym;
  if not found then raise exception 'Verein nicht gefunden'; end if;
  return jsonb_build_object(
    'name', g.name,
    'paket', g.seats,
    'frei', g.frei,
    'bis', g.test_bis,
    'aktiv', g.frei and g.seats = 0 and g.test_bis is not null and g.test_bis > now(),
    'testwoche', not g.frei and g.test_bis is not null,
    'plaetze_angelegt', (select count(*) from public.gym_seats where gym_id = g.id)
  );
end
$function$;

-- Admin: Verein bis zu einem Zeitpunkt freischalten (Trainer und 3 Boxer, ohne Werbung und ohne Geld). Auch zum Verlängern.
create or replace function public.admin_verein_freischalten(p_gym uuid, p_bis timestamptz)
returns jsonb
language plpgsql
security definer
set search_path to ''
as $function$
declare
  g public.gyms;
begin
  if not public.is_admin() then raise exception 'Kein Zugriff' using errcode = '42501'; end if;
  if p_bis is null or p_bis <= now() then raise exception 'Das Datum muss in der Zukunft liegen'; end if;
  select * into g from public.gyms where id = p_gym for update;
  if not found then raise exception 'Verein nicht gefunden'; end if;
  if g.seats > 0 then raise exception 'Der Verein hat schon ein Paket gekauft'; end if;
  if (select count(*) from public.gym_seats where gym_id = g.id) > 3 then raise exception 'Der Verein hat schon mehr als 3 Boxer angelegt'; end if;
  update public.gyms set test_bis = p_bis, test_plaetze = 3, frei = true where id = g.id;
  return public.admin_verein_frei_status(g.id);
end
$function$;

-- Admin: Freischaltung sofort beenden (der Verein verhält sich danach wie nach einer abgelaufenen Testwoche)
create or replace function public.admin_verein_frei_beenden(p_gym uuid)
returns jsonb
language plpgsql
security definer
set search_path to ''
as $function$
declare
  g public.gyms;
begin
  if not public.is_admin() then raise exception 'Kein Zugriff' using errcode = '42501'; end if;
  select * into g from public.gyms where id = p_gym for update;
  if not found then raise exception 'Verein nicht gefunden'; end if;
  if not g.frei then raise exception 'Der Verein ist nicht freigeschaltet'; end if;
  update public.gyms set test_bis = now() - interval '1 second' where id = g.id;
  return public.admin_verein_frei_status(g.id);
end
$function$;

revoke all on function public.admin_verein_frei_status(uuid), public.admin_verein_freischalten(uuid, timestamptz), public.admin_verein_frei_beenden(uuid) from public, anon;
grant execute on function public.admin_verein_frei_status(uuid), public.admin_verein_freischalten(uuid, timestamptz), public.admin_verein_frei_beenden(uuid) to authenticated;
