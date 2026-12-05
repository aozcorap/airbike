import { createClient } from 'jsr:@supabase/supabase-js@2';
import { SignJWT, importPKCS8 } from 'npm:jose@5.9.6';
import { jwsInhalt, pruefeTransaktion } from './logik.js';

// Prüft einen Kauf der iPhone-App bei Apple und trägt das Jahresabo oder das Vereinspaket ein (siehe docs/DB-KAUF.sql, docs/DB-PAKET.sql).
//   Eingabe (angemeldet): { transactionId }  Ausgabe: { typ, aktiv, bis, art | plaetze }
// Die App schickt nur die Nummer der Transaktion. Der Server fragt sie bei Apple ab (App Store Server API) und glaubt nur dieser Antwort.
// Geheime Werte (Supabase, Edge Functions, Secrets; nie ins Repo): APPLE_KEY_ID, APPLE_ISSUER_ID, APPLE_PRIVATE_KEY (Inhalt der .p8-Datei).
// Veröffentlicht mit JWT-Prüfung (verify_jwt an): nur angemeldete Nutzer.
const CORS = {
  'Access-Control-Allow-Origin': '*',
  'Access-Control-Allow-Headers': 'authorization, x-client-info, apikey, content-type',
  'Access-Control-Allow-Methods': 'POST, OPTIONS',
};
const json = (obj: unknown, status = 200) => new Response(JSON.stringify(obj), { status, headers: { ...CORS, 'Content-Type': 'application/json' } });

const db = createClient(Deno.env.get('SUPABASE_URL')!, Deno.env.get('SUPABASE_SERVICE_ROLE_KEY')!, { auth: { persistSession: false } });

async function appleToken() {
  const key = await importPKCS8(Deno.env.get('APPLE_PRIVATE_KEY')!.replace(/\\n/g, '\n'), 'ES256');
  return await new SignJWT({ bid: 'de.ozcorapci.nonstopboxing' })
    .setProtectedHeader({ alg: 'ES256', kid: Deno.env.get('APPLE_KEY_ID')!, typ: 'JWT' })
    .setIssuer(Deno.env.get('APPLE_ISSUER_ID')!)
    .setIssuedAt()
    .setExpirationTime('10m')
    .setAudience('appstoreconnect-v1')
    .sign(key);
}

// Erst die echte Umgebung fragen, bei „nicht gefunden“ die Testumgebung (Käufe aus TestFlight und Sandbox).
// 401 heißt: Apple lehnt den Schlüssel ab (Schlüssel-ID, Aussteller-ID oder .p8 passen nicht zusammen). Das wird nicht als „nicht gefunden“ verschluckt.
async function holeTransaktion(id: string) {
  const token = await appleToken();
  const antworten: string[] = [];
  for (const host of ['api.storekit.itunes.apple.com', 'api.storekit-sandbox.itunes.apple.com']) {
    const r = await fetch(`https://${host}/inApps/v1/transactions/${encodeURIComponent(id)}`, { headers: { Authorization: `Bearer ${token}` } });
    if (r.ok) return (await r.json()).signedTransactionInfo as string;
    const text = (await r.text().catch(() => '')).slice(0, 200); // Apples Fehlercode (enthält keine geheimen Werte)
    antworten.push(`${host.includes('sandbox') ? 'Sandbox' : 'Produktion'} ${r.status} ${text}`.trim());
    if (r.status === 401) throw new Error(`Apple lehnt den Schlüssel ab (401, ${antworten.join(' | ')})`);
    if (r.status !== 404) throw new Error(`Apple ${antworten.join(' | ')}`);
  }
  throw new Error(`Transaktion nicht gefunden (${antworten.join(' | ')})`);
}

Deno.serve(async (req) => {
  if (req.method === 'OPTIONS') return new Response('ok', { headers: CORS });
  try {
    const { data: u } = await createClient(Deno.env.get('SUPABASE_URL')!, Deno.env.get('SUPABASE_ANON_KEY')!, {
      global: { headers: { Authorization: req.headers.get('Authorization') ?? '' } },
      auth: { persistSession: false },
    }).auth.getUser();
    const uid = u?.user?.id;
    if (!uid) return json({ fehler: 'Nicht angemeldet' }, 401);

    const { transactionId } = await req.json();
    if (!/^\d{5,20}$/.test(String(transactionId ?? ''))) return json({ fehler: 'Ungültige Nummer' }, 400);

    const t = pruefeTransaktion(jwsInhalt(await holeTransaktion(String(transactionId))));
    if (t.fehler) return json({ fehler: t.fehler }, 422);

    const jetzt = new Date().toISOString();
    const aktiv = new Date(t.bis).getTime() > Date.now();

    if (t.typ === 'verein') {
      // Vereinspaket: gehört zu genau einem Konto, setzt die Plätze des Vereins dieses Trainers bis zum Ablaufdatum
      const { data: vorhanden } = await db.from('apple_pakete').select('user_id').eq('original_id', t.originalId).maybeSingle();
      if (vorhanden && vorhanden.user_id !== uid) return json({ fehler: 'Dieses Paket gehört zu einem anderen Konto' }, 409);
      const { data: g } = await db.from('gyms').select('id').eq('owner_id', uid).maybeSingle();
      if (!g) return json({ fehler: 'Kein Verein angelegt' }, 409);
      const plaetze = aktiv ? t.plaetze : 0;
      const { count } = await db.from('gym_seats').select('id', { count: 'exact', head: true }).eq('gym_id', g.id);
      if ((count ?? 0) > plaetze && aktiv) return json({ fehler: 'Es sind schon mehr Plätze angelegt' }, 409);
      await db.from('apple_pakete').upsert({ original_id: t.originalId, user_id: uid, plaetze: t.plaetze, umgebung: t.umgebung, geaendert: jetzt });
      const { error: ge } = await db.from('gyms').update({ seats: plaetze, paket_bis: t.bis, paket_quelle: 'apple' }).eq('id', g.id);
      if (ge) throw ge;
      return json({ typ: 'verein', aktiv, plaetze: t.plaetze, bis: t.bis });
    }

    // Ein Apple-Abo gehört zu genau einem Konto
    const { data: vorhanden } = await db.from('apple_abos').select('user_id').eq('original_id', t.originalId).maybeSingle();
    if (vorhanden && vorhanden.user_id !== uid) return json({ fehler: 'Dieses Abo gehört zu einem anderen Konto' }, 409);
    await db.from('apple_abos').upsert({ original_id: t.originalId, user_id: uid, art: t.art, umgebung: t.umgebung, geaendert: jetzt });
    const { error } = await db.from('abos').upsert({ user_id: uid, art: t.art, bis: t.bis, quelle: 'apple', geaendert: jetzt });
    if (error) throw error;
    return json({ typ: 'abo', aktiv, art: t.art, bis: t.bis });
  } catch (e) {
    console.error('kauf-pruefen', String((e as Error)?.message || e));
    return json({ fehler: 'Prüfung nicht möglich' }, 500);
  }
});
