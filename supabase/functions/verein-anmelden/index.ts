import { createClient } from 'jsr:@supabase/supabase-js@2';

// Anmeldung mit Vereinscode (Version 1.2, siehe docs/DB-VEREINSCODE-LOGIN.sql).
//   Eingabe (nicht angemeldet): { email, code }
//   Ausgabe: { token_hash } (Code passt zum Konto: die App meldet damit an)
//            { erstmals: true } (Code gültig, Platz noch frei: die App holt erst den E-Mail-Code und löst den Code danach ein)
//            { fehler: '...' }
// Der Server prüft Code und E-Mail in der Datenbank (gym_code_login, höchstens 10 Versuche pro Stunde und E-Mail-Adresse)
// und stellt nur dann eine Anmeldung aus, wenn der Platz schon zu genau diesem Konto gehört.
// Veröffentlichen ohne JWT-Prüfung (verify_jwt aus), weil der Nutzer noch nicht angemeldet ist: supabase functions deploy verein-anmelden --no-verify-jwt
const CORS = {
  'Access-Control-Allow-Origin': '*',
  'Access-Control-Allow-Headers': 'authorization, x-client-info, apikey, content-type',
  'Access-Control-Allow-Methods': 'POST, OPTIONS',
};
const json = (obj: unknown) => new Response(JSON.stringify(obj), { status: 200, headers: { ...CORS, 'Content-Type': 'application/json' } });

const db = createClient(Deno.env.get('SUPABASE_URL')!, Deno.env.get('SUPABASE_SERVICE_ROLE_KEY')!, { auth: { persistSession: false } });

Deno.serve(async (req) => {
  if (req.method === 'OPTIONS') return new Response('ok', { headers: CORS });
  try {
    const { email, code } = await req.json();
    const mail = String(email ?? '').trim().toLowerCase();
    if (!/^\S+@\S+\.\S+$/.test(mail) || String(code ?? '').length > 30) return json({ fehler: 'Bitte gib E-Mail-Adresse und Vereinscode ein.' });

    const { data, error } = await db.rpc('gym_code_login', { p_email: mail, p_code: String(code ?? '') });
    if (error) return json({ fehler: 'Die Anmeldung ist gerade nicht möglich. Bitte versuche es später noch einmal.' });
    if (data?.fehler) return json({ fehler: data.fehler });
    if (data?.erstmals) return json({ erstmals: true });
    if (!data?.ok) return json({ fehler: 'Der Code passt nicht zu dieser E-Mail-Adresse.' });

    // Anmelde-Link nur erzeugen, nicht verschicken: Die App löst den Schlüssel selbst ein (verifyOtp mit token_hash)
    const { data: link, error: e2 } = await db.auth.admin.generateLink({ type: 'magiclink', email: mail });
    const hash = link?.properties?.hashed_token;
    if (e2 || !hash) return json({ fehler: 'Die Anmeldung ist gerade nicht möglich. Bitte versuche es später noch einmal.' });
    return json({ token_hash: hash });
  } catch {
    return json({ fehler: 'Die Anmeldung ist gerade nicht möglich. Bitte versuche es später noch einmal.' });
  }
});
