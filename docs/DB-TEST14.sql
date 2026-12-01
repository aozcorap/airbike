-- Testzeit für Vereine in Version 1.2: 14 Tage mit dem vollen Paket (Regel des Betreibers, 01.12.2026).
-- STATUS: ausgeführt in Supabase am 01.12.2026 (nach „Ja, ausführen“ des Betreibers, Migration test14_vereine).
--
-- Regel: Ein Verein testet 14 Tage das volle Paket (bis zu 10 Boxer), Trainer und Boxer trainieren in dieser Zeit ohne Werbung.
--   - Keine Grenze bei den Einheiten. Es zählt nur die Zeit.
--   - Nach den 14 Tagen ohne Kauf: Der Verein sieht keine Boxer-Fortschritte und legt keine neuen Boxer an. Die Boxer trainieren
--     mit Werbung oder wechseln auf ihr eigenes Konto (dort gilt ihre eigene Testzeit, siehe App). Die Codes bleiben gültig.
--   - Jeder Verein testet nur einmal (test_bis wird nur einmal gesetzt).
--   - Bereits laufende Testwochen und Freischaltungen des Betreibers bleiben unverändert. Gekaufte Pakete bleiben unverändert.
-- Die Funktion behält Namen und Aufrufart, damit ältere App-Versionen (Aufruf mit 3, 5 oder 10) weiter funktionieren.
-- Das Paket der Testzeit ist immer das volle (10 Plätze), egal welche Zahl die App schickt.
--
-- Zurückdrehen: die Funktionen gym_testwoche_starten und gym_test_woche_setzen aus docs/DB-TESTWOCHE.sql erneut ausführen.

create or replace function public.gym_testwoche_starten(p_plaetze int)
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
  if p_plaetze is null or p_plaetze not in (3, 5, 10) then raise exception 'Bitte ein Paket wählen (3, 5 oder 10 Boxer)'; end if;
  select * into g from public.gyms where owner_id = uid for update;
  if not found then raise exception 'Kein Verein angelegt'; end if;
  if g.seats > 0 then raise exception 'Das Paket ist schon gekauft'; end if;
  if g.test_bis is not null then raise exception 'Die Testzeit wurde schon genutzt'; end if;
  update public.gyms set test_plaetze = 10, test_bis = now() + interval '14 days' where id = g.id;
  return public.gym_laden();
end
$function$;

-- Nur für Admins und Testkonten (Tage verschieben, zum Prüfen). Ohne Angabe bleibt es beim vollen Paket.
create or replace function public.gym_test_woche_setzen(p_tage int)
returns jsonb
language plpgsql
security definer
set search_path to ''
as $function$
declare
  uid uuid := (select auth.uid());
  g public.gyms;
begin
  if not (public.is_admin() or public.ist_testkonto()) then raise exception 'Kein Zugriff' using errcode = '42501'; end if;
  select * into g from public.gyms where owner_id = uid for update;
  if not found then raise exception 'Kein Verein angelegt'; end if;
  update public.gyms set test_bis = now() + make_interval(days => p_tage), test_plaetze = coalesce(test_plaetze, 10) where id = g.id;
  return public.gym_laden();
end
$function$;

revoke all on function public.gym_testwoche_starten(int), public.gym_test_woche_setzen(int) from public, anon;
grant execute on function public.gym_testwoche_starten(int), public.gym_test_woche_setzen(int) to authenticated;
