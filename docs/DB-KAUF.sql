-- Kauf „Ohne Werbung“ über Apple (iPhone-App), Privatpersonen
--
-- Eine neue Tabelle. Keine Änderung an bestehenden Tabellen, Daten oder Funktionen.
--   apple_abos   ordnet ein Apple-Abo (original_id = Kennung des ersten Kaufs) genau einem Konto zu. Verhindert, dass dasselbe Abo
--                auf zwei Konten läuft. Geschrieben nur von der Edge Function kauf-pruefen (supabase/functions/kauf-pruefen),
--                die das Abo in public.abos mit quelle = 'apple' einträgt.
-- Die Tabelle ist von außen weder lesbar noch beschreibbar. Wird ein Konto gelöscht, verschwindet der Eintrag mit.
--
-- Rückgängig machen: drop table if exists public.apple_abos;

create table if not exists public.apple_abos (
  original_id text primary key,
  user_id uuid not null references auth.users (id) on delete cascade,
  art text not null check (art in ('monat', 'jahr')),
  umgebung text not null default '',
  geaendert timestamptz not null default now()
);
create index if not exists apple_abos_user_idx on public.apple_abos (user_id);
alter table public.apple_abos enable row level security;
revoke all on public.apple_abos from anon, authenticated;
