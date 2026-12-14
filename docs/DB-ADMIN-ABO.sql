-- Admin-Übersicht mit Abos der Privatpersonen (Betreiber, 14.12.2026)
--
-- Die Funktion admin_overview() liefert zusätzlich:
--   summary: mit_abo, abo_monat, abo_jahr, abo_apple, abo_test, ohne_abo (nur Abos, die noch laufen: bis > jetzt)
--   users:   abo_art (monat/jahr), abo_bis, abo_quelle (test/apple/google), jeweils leer ohne laufendes Abo
-- Alles andere bleibt wie in DB-NACHBESSERUNG.sql. Die Tabelle abos bleibt von außen unlesbar, gelesen wird nur in dieser Admin-Funktion.
-- Alte App-Stände ignorieren die neuen Felder.
--
-- Rückgängig machen: Funktion admin_overview() aus DB-NACHBESSERUNG.sql (Teil 2) erneut ausführen.

create or replace function public.admin_overview()
returns jsonb
language plpgsql
security definer
stable
set search_path to ''
as $function$
begin
  if not public.is_admin() then
    raise exception 'Kein Zugriff' using errcode = '42501';
  end if;
  return jsonb_build_object(
    'summary', (
      select to_jsonb(t) from (
        select
          count(*)::int as konten_gesamt,
          (count(*) filter (where u.email_confirmed_at is not null))::int as bestaetigt,
          (count(*) filter (where s.state = '{}'::jsonb or s.state is null))::int as nie_genutzt,
          (count(*) filter (where s.state <> '{}'::jsonb and s.updated_at > now() - interval '3 days'))::int as aktiv_3_tage,
          (count(*) filter (where s.state <> '{}'::jsonb and s.updated_at > now() - interval '7 days'))::int as aktiv_7_tage,
          (count(*) filter (where coalesce(public.safe_bool(s.state ->> 'onboarded'), false)))::int as einrichtung_fertig,
          (count(*) filter (where coalesce(public.safe_int(s.state ->> 'maxW'), 0) > 0))::int as mit_test_watt,
          (count(*) filter (where jsonb_typeof(s.state -> 'done') = 'object' and s.state -> 'done' <> '{}'::jsonb))::int as mit_erledigter_einheit,
          coalesce(sum(case when jsonb_typeof(s.state -> 'done') = 'object' then (select count(*) from jsonb_object_keys(s.state -> 'done')) else 0 end), 0)::int as einheiten_gesamt,
          (count(*) filter (where a.user_id is not null))::int as mit_abo,
          (count(*) filter (where a.art = 'monat'))::int as abo_monat,
          (count(*) filter (where a.art = 'jahr'))::int as abo_jahr,
          (count(*) filter (where a.quelle = 'apple'))::int as abo_apple,
          (count(*) filter (where a.quelle = 'test'))::int as abo_test,
          (count(*) filter (where a.user_id is null))::int as ohne_abo
        from auth.users u
        left join public.user_state s on s.user_id = u.id
        left join public.abos a on a.user_id = u.id and a.bis > now()
      ) t
    ),
    'users', (
      select coalesce(jsonb_agg((to_jsonb(x) - 'sort_key') order by x.sort_key desc), '[]'::jsonb) from (
        select
          u.id as user_id,
          u.email,
          (u.email_confirmed_at is not null) as bestaetigt,
          public.is_admin_id(u.id) as ist_admin,
          u.last_sign_in_at as letzte_anmeldung,
          case when jsonb_typeof(s.state -> 'done') = 'object' then (select count(*) from jsonb_object_keys(s.state -> 'done')) else 0 end::int as einheiten_erledigt,
          nullif(public.safe_int(s.state ->> 'maxW'), 0) as test_watt,
          case when jsonb_typeof(s.state -> 'reports') = 'object' then (select count(*) from jsonb_object_keys(s.state -> 'reports')) else 0 end::int as meldungen,
          s.updated_at as zuletzt_gespeichert,
          case
            when s.updated_at is null or s.state = '{}'::jsonb then 'nie genutzt'
            when s.updated_at > now() - interval '3 days' then 'aktiv'
            when s.updated_at > now() - interval '14 days' then 'ruhig'
            else 'inaktiv'
          end as aktivitaet,
          a.art as abo_art,
          a.bis as abo_bis,
          a.quelle as abo_quelle,
          coalesce(s.updated_at, u.created_at) as sort_key
        from auth.users u
        left join public.user_state s on s.user_id = u.id
        left join public.abos a on a.user_id = u.id and a.bis > now()
      ) x
    )
  );
end
$function$;
revoke all on function public.admin_overview() from public, anon;
grant execute on function public.admin_overview() to authenticated;
