-- Vereinspakete über Apple (iPhone-App): Laufzeit und Ablauf der Plätze
--
-- Ergänzt docs/DB-KAUF.sql. Keine Änderung an bestehenden Funktionen: Der Zugang richtet sich weiter nach gyms.seats.
-- Läuft ein Apple-Paket ab, setzt gym_pakete_ablaufen() die Plätze auf 0. Dann gilt derselbe Zustand wie „kein Paket“:
-- die Codes bleiben gültig, die Boxer trainieren mit Werbung oder Abo, und ein neuer Kauf bringt die Plätze sofort zurück.
--   gyms.paket_bis      Ende der bezahlten Laufzeit (leer bei Testpaketen von Admins)
--   gyms.paket_quelle   'apple' oder 'test'; nur 'apple' läuft automatisch ab
--   apple_pakete        ordnet ein Apple-Paket (original_id) genau einem Konto zu; geschrieben nur von der Edge Function kauf-pruefen
--   gym_paket_status()  liefert dem Trainer Plätze, Ablaufdatum und Quelle seines Pakets (für die Anzeige in der App)
--   gym_pakete_ablaufen()  setzt abgelaufene Apple-Pakete auf 0 Plätze; läuft stündlich (pg_cron, Zeile unten, erst mit Okay einrichten)
--
-- Rückgängig machen (nur solange kein echtes Paket gekauft wurde):
--   select cron.unschedule('pakete-ablaufen');
--   drop function if exists public.gym_paket_status(), public.gym_pakete_ablaufen();
--   drop table if exists public.apple_pakete;
--   alter table public.gyms drop column if exists paket_bis, drop column if exists paket_quelle;

alter table public.gyms add column if not exists paket_bis timestamptz;
alter table public.gyms add column if not exists paket_quelle text check (paket_quelle in ('apple', 'test'));

create table if not exists public.apple_pakete (
  original_id text primary key,
  user_id uuid not null references auth.users (id) on delete cascade,
  plaetze int not null check (plaetze in (3, 5, 10)),
  umgebung text not null default '',
  geaendert timestamptz not null default now()
);
create index if not exists apple_pakete_user_idx on public.apple_pakete (user_id);
alter table public.apple_pakete enable row level security;
revoke all on public.apple_pakete from anon, authenticated;

create or replace function public.gym_paket_status()
returns jsonb
language plpgsql
security definer
stable
set search_path to ''
as $function$
declare
  uid uuid := (select auth.uid());
  g public.gyms;
begin
  if uid is null then raise exception 'Nicht angemeldet' using errcode = '42501'; end if;
  select * into g from public.gyms where owner_id = uid;
  if not found then return jsonb_build_object('plaetze', 0); end if;
  return jsonb_build_object('plaetze', g.seats, 'bis', g.paket_bis, 'quelle', g.paket_quelle);
end
$function$;

create or replace function public.gym_pakete_ablaufen()
returns int
language plpgsql
security definer
set search_path to ''
as $function$
declare
  n int;
begin
  update public.gyms set seats = 0 where paket_quelle = 'apple' and paket_bis < now() and seats > 0;
  get diagnostics n = row_count;
  return n;
end
$function$;

revoke all on function public.gym_paket_status(), public.gym_pakete_ablaufen() from public, anon, authenticated;
grant execute on function public.gym_paket_status() to authenticated;

-- Stündlicher Auftrag (erst einrichten, wenn die Pakete live sind):
-- select cron.schedule('pakete-ablaufen', '17 * * * *', $$select public.gym_pakete_ablaufen()$$);
