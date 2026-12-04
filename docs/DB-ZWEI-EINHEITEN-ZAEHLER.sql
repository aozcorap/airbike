-- Nachtrag zu DB-ZWEI-EINHEITEN.sql (Entscheidung des Betreibers, 04.12.2026): 'zwei_einheiten' zählt wie die App die GESTARTETEN Einheiten
-- (Zähler test.n im gespeicherten Stand des Boxers), nicht mehr die erledigten. So bekommt der Trainer „Paket kaufen“ genau dann,
-- wenn der Boxer gesperrt wird. Ausgeführt in Supabase am 04.12.2026 (Migration zwei_einheiten_gestartet).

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
        and jsonb_typeof(st.state -> 'test' -> 'n') = 'number'
        and (st.state -> 'test' ->> 'n')::numeric >= 2
    ),
    'plaetze', coalesce((
      select jsonb_agg(jsonb_build_object('id', s.id, 'name', s.name, 'code', s.code, 'belegt', s.member_id is not null) order by s.created_at)
      from public.gym_seats s where s.gym_id = g.id
    ), '[]'::jsonb)
  );
end
$function$;
