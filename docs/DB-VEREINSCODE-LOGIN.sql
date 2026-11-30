-- Anmeldung mit Vereinscode (Version 1.2, Web-Version).
-- Wer schon einen Platz im Verein belegt, meldet sich mit E-Mail und Vereinscode an, ohne E-Mail-Code von Supabase.
-- Der Code bleibt gültig, solange der Platz besteht (Trainer löscht den Platz oder den Verein, oder der Boxer verlässt den Verein: dann ist er ungültig).
-- Beim allerersten Mal (Platz noch nicht belegt) bleibt der E-Mail-Code Pflicht: Sonst könnte jeder mit irgendeinem gültigen Code
-- in ein fremdes Konto, dessen E-Mail-Adresse er kennt. Danach löst die App den Code ein (gym_code_einloesen) und ab dann genügt der Code.
--
-- Nur der Server ruft diese Funktion auf (Edge Function verein-anmelden, mit dem Dienstschlüssel). Nutzer und anonyme Besucher haben keinen Zugriff.
-- Zurückdrehen: drop function public.gym_code_login(text, text); drop table public.gym_login_versuche;

create table if not exists public.gym_login_versuche (
  email text not null,
  at timestamptz not null default now()
);
create index if not exists gym_login_versuche_idx on public.gym_login_versuche (email, at);
alter table public.gym_login_versuche enable row level security; -- keine Regeln: nur der Server kommt heran

create or replace function public.gym_code_login(p_email text, p_code text)
returns jsonb
language plpgsql
security definer
set search_path to ''
as $function$
declare
  mail text := lower(btrim(coalesce(p_email, '')));
  roh text := upper(regexp_replace(coalesce(p_code, ''), '[^A-Za-z0-9]', '', 'g'));
  uid uuid;
  s public.gym_seats;
  n int;
begin
  delete from public.gym_login_versuche where at < now() - interval '1 day';
  select count(*) into n from public.gym_login_versuche where email = mail and at > now() - interval '1 hour';
  if n >= 10 then return jsonb_build_object('fehler', 'Zu viele Versuche. Bitte warte eine Stunde.'); end if;
  insert into public.gym_login_versuche (email) values (mail); -- jeder Aufruf zählt

  select id into uid from auth.users where lower(email) = mail limit 1;
  if uid is not null and char_length(roh) = 12 then
    select * into s from public.gym_seats
      where code = substr(roh, 1, 4) || '-' || substr(roh, 5, 4) || '-' || substr(roh, 9, 4);
  end if;

  -- gleiche Antwort für „kein Konto“, „falscher Code“ und „Code gehört zu einem anderen Konto“
  if uid is null or s.id is null or (s.member_id is not null and s.member_id <> uid) then
    return jsonb_build_object('fehler', 'Der Code passt nicht zu dieser E-Mail-Adresse.');
  end if;
  if s.member_id = uid then return jsonb_build_object('ok', true); end if;
  return jsonb_build_object('erstmals', true); -- Code gültig, Platz noch frei: einmal mit E-Mail-Code anmelden
end
$function$;

revoke all on function public.gym_code_login(text, text) from public, anon, authenticated;
grant execute on function public.gym_code_login(text, text) to service_role;
