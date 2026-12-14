// Attrappe für cloud.js: kein Netz, kein echtes Konto, keine echten Daten. Nur für Tests der Web-Version (siehe README.md in diesem Ordner).
// Der Test-Server (server.py) liefert diese Datei anstelle der echten /cloud.js. Die Datei gehört nicht zur App und wird nicht ausgeliefert.
//
// Schalter stehen in localStorage 'stub.cfg' (JSON):
//   admin: true        → Konto ist Admin
//   tester: true       → Konto ist Testkonto (gespielter Kauf)
//   abo: true          → „Ohne Werbung“-Abo ist aktiv
//   trFrei: true       → (mit club: 'trainer') der Verein ist vom Admin freigeschaltet; testBis: ISO-Datum des Endes
//   abgemeldet: true   → Anmeldeseite statt Konto; vereinAntwort: Antwort der Anmeldung mit Vereinscode ({erstmals:true}, {token_hash:'x'}, {fehler:'…'}), Aufrufe in window.__vereinCalls
//   club: 'trainer'    → Konto ist Trainer eines Vereins „Testverein“ (ohne Paket); probe: 'laeuft' | 'keine' | 'vorbei'; geplant: 3|5|10; zwei: true (ein Boxer hat zwei Einheiten)
//   club: 'boxer'      → Konto ist Boxer im „Testverein“; art: 'probe_vorbei' (Verein ohne Paket, Standard) | 'verein' (mit Paket)
// Zähler zum Prüfen: window.__buyCalls (Testkäufe), window.__gymCreate (Verein angelegt), window.__push (Push-Aufrufe, anmErr: true lässt die Anmeldung scheitern).
// Hilfe: boxer: true zeigt drei Beispiel-Boxer in der Trainer-Ansicht (Deine Boxer) und Beispieldaten zum Fortschritt (Profil).
// Hilfe: window.__setze(cfg, state) setzt Schalter und Stand (localStorage 'redline.v1'), räumt eine unterbrochene Einheit weg und lädt neu.
const cfg = () => { try { return JSON.parse(localStorage.getItem('stub.cfg') || '{}'); } catch { return {}; } };
window.__buyCalls = 0; window.__rpc = [];
// wie die echte Supabase-Abfrage: nur then, kein catch (so fällt .catch auf einer Abfrage auch hier auf)
const ok = (data = null) => ({ then: (res, rej) => Promise.resolve({ data, error: null }).then(res, rej) });
export const INITIAL_HASH = '';
const chain = { select(){return this;}, eq(){return this;}, insert(){return ok();}, update(){return this;}, maybeSingle(){return ok(null);}, single(){return ok(null);}, then(r){return r({data:null,error:null});} };
export const client = { from: () => chain, rpc: () => ok(null), auth: { getSession: () => Promise.resolve({data:{session:null}}), getUser: () => Promise.resolve({data:{user:{id:'stub-user',user_metadata:{birth_year:1990}}}}) } };
export const redirectUrl = () => location.origin + location.pathname;
export const hasStoredSession = () => !cfg().abgemeldet; // abgemeldet: true zeigt die Anmeldeseite
const user = { id: 'stub-user', email: 'stub@example.invalid', user_metadata: { birth_year: 1990 }, created_at: '2020-01-01T00:00:00Z' };
export const currentUser = async () => (cfg().abgemeldet ? null : { ...user, ...(cfg().seit ? { email_confirmed_at: cfg().seit } : {}) }); // seit: ISO-Zeit der Kontobestätigung (für die Erinnerungen zum Start)
export const signOut = async () => {};
export const sendCode = async () => ({ error: null });
export const verifyCode = async () => ({ data: null, error: { message: 'stub' } });
window.__vereinCalls = [];
export const vereinLogin = async (email, code) => { window.__vereinCalls.push({ email, code }); return { data: cfg().vereinAntwort || { fehler: 'Der Code passt nicht zu dieser E-Mail-Adresse.' }, error: null }; }; // vereinAntwort: {erstmals:true} | {token_hash:'x'} | {fehler:'…'}
export const verifyHash = async () => ({ data: null, error: { message: 'stub' } });
export const signInPassword = async () => ({ data: null, error: { message: 'stub' } });
export const onAuth = () => ({ data: { subscription: { unsubscribe(){} } } });
export const isAdmin = async () => !!cfg().admin;
export const isTestAccount = async () => !!cfg().tester;
// Beispieldaten (fiktiv) für die Admin-Ansicht, nur mit Schalter admin: true; Abo-Felder wie in docs/DB-ADMIN-ABO.sql
export const adminOverview = () => ok(cfg().admin ? {
  summary: { konten_gesamt: 5, bestaetigt: 5, nie_genutzt: 1, aktiv_3_tage: 2, aktiv_7_tage: 3, einrichtung_fertig: 4, mit_test_watt: 4, mit_erledigter_einheit: 3, einheiten_gesamt: 17, mit_abo: 2, abo_monat: 1, abo_jahr: 1, abo_apple: 1, abo_test: 1, ohne_abo: 3 },
  users: [
    { user_id: 'u1', email: 'jahr@example.invalid', bestaetigt: true, ist_admin: false, aktivitaet: 'aktiv', einheiten_erledigt: 9, test_watt: 850, meldungen: 0, zuletzt_gespeichert: '2026-12-14T08:00:00Z', letzte_anmeldung: '2026-12-13T10:00:00Z', abo_art: 'jahr', abo_bis: '2027-12-13T10:00:00Z', abo_quelle: 'apple' },
    { user_id: 'u2', email: 'test@example.invalid', bestaetigt: true, ist_admin: false, aktivitaet: 'ruhig', einheiten_erledigt: 5, test_watt: 700, meldungen: 1, zuletzt_gespeichert: '2026-12-08T08:00:00Z', letzte_anmeldung: '2026-12-01T10:00:00Z', abo_art: 'monat', abo_bis: '2027-01-08T10:00:00Z', abo_quelle: 'test' },
    { user_id: 'u3', email: 'ohne@example.invalid', bestaetigt: true, ist_admin: false, aktivitaet: 'inaktiv', einheiten_erledigt: 3, test_watt: null, meldungen: 0, zuletzt_gespeichert: '2026-11-20T08:00:00Z', letzte_anmeldung: '2026-11-20T10:00:00Z', abo_art: null, abo_bis: null, abo_quelle: null },
  ],
} : []);
export const adminDeleteUser = () => ok();
// Beispiel-Boxer (fiktiv) nur mit Schalter boxer: true, für Screenshots der Trainer-Ansicht
const BEISPIEL = [{ name:'Max Muster', code:'MAX-7K2Q', belegt:true }, { name:'Lena Beispiel', code:'LENA-4PXR', belegt:false }, { name:'Jonas Probe', code:'JONAS-9TMW', belegt:true }];
const TR = () => ({ name:'Testverein', plaetze_gesamt:(cfg().boxer?3:0), plaetze_erlaubt:3, probe:(cfg().probe||'laeuft'), test_bis:(cfg().testBis||null), frei:!!cfg().trFrei, geplant:(cfg().geplant||null), zwei_einheiten:!!cfg().zwei, plaetze:(cfg().boxer?BEISPIEL:[]), trainer:true, ist_trainer:true, rolle:'trainer', verein:true, id:'00000000-0000-0000-0000-000000000001', gym_id:'00000000-0000-0000-0000-000000000001' });
window.__gymCreate = 0;
export const gymLoad = () => ok(cfg().club==='trainer' ? TR() : null);
export const gymCreate = () => { window.__gymCreate++; return ok(); };
window.__gymAdd = [];
export const gymAddSeat = (name) => { window.__gymAdd.push(name); return ok(); };
export const gymDeleteSeat = () => ok();
export const gymRedeem = () => ok();
export const adminClubs = () => ok([]);
export const adminClubOverview = () => ok();
// Freischaltung (Admin): Stand liegt in stub.cfg.frei; Schalter frei: {aktiv, bis} lässt auch die Trainer-Ansicht „freigeschaltet“ zeigen
const FREI0 = { name: 'Boxring Wetterau', paket: 0, frei: false, bis: null, aktiv: false, testwoche: false, plaetze_angelegt: 1 };
const freiSave = (f) => { const c = cfg(); c.frei = f; localStorage.setItem('stub.cfg', JSON.stringify(c)); return ok(f); };
export const adminClubFree = () => ok({ ...FREI0, ...(cfg().frei || {}) });
export const adminClubFreeSet = (id, bis) => (window.__rpc.push(['frei-set', bis]), freiSave({ ...FREI0, frei: true, bis, aktiv: true }));
export const adminClubFreeEnd = () => (window.__rpc.push(['frei-end']), freiSave({ ...FREI0, frei: true, bis: new Date(Date.now() - 1000).toISOString(), aktiv: false }));
export const aboStatus = () => ok(cfg().abo ? { aktiv: true, art: 'jahr', bis: '2027-11-27T00:00:00Z' } : { aktiv: false });
export const aboTestBuy = (art) => { window.__buyCalls++; return ok(); };
export const aboApple = () => ok();
export const gymPaketStatus = () => ok({ plaetze: 0 });
export const aboTestEnd = () => ok();
export const gymLeave = () => ok();
export const gymAccess = () => ok(cfg().club==='boxer' ? { art:(cfg().art||'probe_vorbei'), verein:'Testverein' } : cfg().club==='trainer' ? { trainer:true, ist_trainer:true, name:'Testverein', plaetze_gesamt:0, probe:(cfg().probe||'laeuft') } : null);
export const gymTestWeek = () => ok();
export const gymTestWeekSet = () => ok();
export const gymTestPackage = () => ok();
export const gymPlan = (n) => { window.__rpc.push(['plan', n]); return ok(); };
// Trainer-Ansicht mit Beispieldaten (fiktiv), nur mit Schalter boxer: true. Zeiten sind relativ zu heute (Berlin), damit die Ampeln stimmen.
const TRAINER_DATEN = () => {
  const heute = new Date().toLocaleDateString('sv-SE', { timeZone: 'Europe/Berlin' });
  const vor = (tage, h = 17) => new Date(Date.parse(heute + 'T00:00:00Z') - tage * 864e5 + h * 36e5).toISOString();
  const lauf = (tage, t, plan, act, x = {}) => ({ s: vor(tage), t, plan, act, fin: true, skip: 0, pz: 0, pzs: 0, bg: 0, bgs: 0, res: 0, sv: vor(tage, 18), ...x });
  return {
    verein: 'Testverein', heute, plaetze: 3,
    boxer: [
      { platz: 'p1', name: 'Max Muster', belegt: true, test_watt: 940, test_datum: vor(14), zuletzt_gespeichert: vor(0, 9), letzte_anmeldung: vor(0, 9), erledigt: {},
        ti: { week: 3, phase: 'Tempo aufbauen', done: 7, total: 27, at: vor(0, 9), last: vor(1), next: { title: 'Sprints · Tempo-Ausdauer', day: heute }, today: { id: 'w3s2', title: 'Sprints · Tempo-Ausdauer', secs: 780 } },
        runs: {
          w3s2: lauf(0, 'Sprints · Tempo-Ausdauer', 780, 780),
          w3s1: lauf(1, 'Aktive Erholung', 3480, 3480),
          w2s3: lauf(4, 'Sprints · Tempo-Ausdauer', 780, 780),
          w2s2: lauf(6, 'Aktive Erholung', 3480, 3420, { skip: 1 }),
          w2s1: lauf(8, 'Stufen-Intervalle', 960, 960),
        } },
      { platz: 'p3', name: 'Jonas Probe', belegt: true, test_watt: 860, test_datum: vor(20), zuletzt_gespeichert: vor(5, 19), letzte_anmeldung: vor(5, 19), erledigt: {},
        ti: { week: 2, phase: 'Tempo aufbauen', done: 3, total: 27, at: vor(5, 19), last: vor(5), next: { title: 'Aktive Erholung', day: vor(4).slice(0, 10) }, missed: vor(4).slice(0, 10), today: null },
        runs: {
          w2s1: lauf(5, 'Stufen-Intervalle', 960, 720, { fin: false }),
          w1s3: lauf(8, 'Sprints · Tempo-Ausdauer', 780, 780, { pz: 1, pzs: 45 }),
          w1s2: lauf(10, 'Aktive Erholung', 3480, 3480),
        } },
    ],
  };
};
export const gymTrainer = () => ok(cfg().club==='trainer' ? (cfg().boxer ? TRAINER_DATEN() : TR()) : []);
export const pullState = async () => ({ state: {}, updated_at: 'v1' });
export const ensureStateRow = async () => {};
export const pushStateIf = async () => ({ ok: true, updated_at: 'v' + Date.now() });
export const deleteAccount = async () => {};
export const sendFeedback = async () => ({ error: null, data: {} });
window.__push = { key: 0, anm: 0, abm: 0, anmArgs: null, abmArgs: null, anmErr: false };
export const pushKey = async () => { window.__push.key++; return { data: { key: 'BDZOGoJAedFNhPNl51kU0_THBBy3x-dpajYqXY5ch7IrWFRMWwS5QoAwwOJHwTAf9YZ9ETrUR8Eua7lE7-8PoDk' }, error: null }; };
export const pushAnmelden = async (...a) => { window.__push.anm++; window.__push.anmArgs = JSON.parse(JSON.stringify(a)); return window.__push.anmErr ? { data: null, error: { message: 'x' } } : { data: null, error: null }; };
export const pushAbmelden = async (...a) => { window.__push.abm++; window.__push.abmArgs = JSON.parse(JSON.stringify(a)); return { data: null, error: null }; };

window.__setze = (cfg, state) => {
  localStorage.setItem('stub.cfg', JSON.stringify(cfg || {}));
  localStorage.setItem('redline.v1', JSON.stringify(state || { onboarded: true }));
  localStorage.removeItem('redline.run');
  location.hash = '#/';
  location.reload();
};
