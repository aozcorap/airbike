-- Die alte 14-Tage-Testwoche für Vereine gibt es nicht mehr (Entscheidung des Betreibers, 04.12.2026: zwei freie Einheiten statt Testzeit).
-- Die App bietet sie nicht mehr an. Damit niemand sie direkt über die Datenbank startet, dürfen sie nur noch Admin und Testkonten starten.
-- Die Store-App 1.1 ruft diese Funktion nicht auf. Ausgeführt in Supabase am 04.12.2026 (Migration testwoche_nur_admin).

create or replace function public.gym_testwoche_starten(p_plaetze integer)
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
  if not (public.is_admin() or public.ist_testkonto()) then raise exception 'Kein Zugriff' using errcode = '42501'; end if;
  if p_plaetze is null or p_plaetze not in (3, 5, 10) then raise exception 'Bitte ein Paket wählen (3, 5 oder 10 Boxer)'; end if;
  select * into g from public.gyms where owner_id = uid for update;
  if not found then raise exception 'Kein Verein angelegt'; end if;
  if g.seats > 0 then raise exception 'Das Paket ist schon gekauft'; end if;
  if g.test_bis is not null then raise exception 'Die Testzeit wurde schon genutzt'; end if;
  update public.gyms set test_plaetze = 10, test_bis = now() + interval '14 days' where id = g.id;
  return public.gym_laden();
end
$function$;
