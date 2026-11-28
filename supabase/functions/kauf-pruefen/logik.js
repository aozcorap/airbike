// Reine Logik für die Prüfung eines Apple-Kaufs (ohne Netzwerk, damit sie sich testen lässt). Siehe index.ts.
// Produkt-IDs: müssen genau so in App Store Connect angelegt sein (Abonnements, eine Abo-Gruppe „Ohne Werbung“).
export const BUNDLE = 'de.ozcorapci.nonstopboxing';
// typ 'abo' = „Ohne Werbung“ für Privatpersonen, typ 'verein' = Vereinspaket (Jahresabo mit 3, 5 oder 10 Plätzen, eigene Abo-Gruppe „Vereinspaket“).
export const PRODUKTE = {
  'de.ozcorapci.nonstopboxing.abo.monat': { typ: 'abo', art: 'monat' },
  'de.ozcorapci.nonstopboxing.abo.jahr': { typ: 'abo', art: 'jahr' },
  'de.ozcorapci.nonstopboxing.verein3': { typ: 'verein', plaetze: 3 },
  'de.ozcorapci.nonstopboxing.verein5': { typ: 'verein', plaetze: 5 },
  'de.ozcorapci.nonstopboxing.verein10': { typ: 'verein', plaetze: 10 },
};

// Liest den Inhalt eines signierten Apple-Textes (JWS). Die Echtheit stammt daraus, dass der Text direkt von Apples Server kommt (TLS, eigener Schlüssel).
export function jwsInhalt(jws) {
  const teile = String(jws || '').split('.');
  if (teile.length !== 3) throw new Error('Ungültiger Apple-Text');
  const b64 = teile[1].replace(/-/g, '+').replace(/_/g, '/');
  const bin = atob(b64 + '='.repeat((4 - (b64.length % 4)) % 4));
  return JSON.parse(new TextDecoder().decode(Uint8Array.from(bin, (c) => c.charCodeAt(0))));
}

// info = Inhalt der Transaktion von Apple. jetzt = aktuelle Zeit in ms.
// Ergebnis: { typ, art | plaetze, bis (ISO), originalId, umgebung, widerrufen } oder { fehler }
export function pruefeTransaktion(info, jetzt = Date.now()) {
  if (!info || typeof info !== 'object') return { fehler: 'Keine Daten' };
  if (info.bundleId !== BUNDLE) return { fehler: 'Falsche App' };
  const produkt = PRODUKTE[info.productId];
  if (!produkt) return { fehler: 'Unbekanntes Produkt' };
  if (!info.originalTransactionId) return { fehler: 'Keine Kennung' };
  const widerrufen = Boolean(info.revocationDate);
  const ablauf = Number(info.expiresDate);
  if (!Number.isFinite(ablauf) || ablauf <= 0) return { fehler: 'Kein Ablaufdatum' };
  // Widerrufen (zurückerstattet): sofort beenden
  const bis = widerrufen ? new Date(Math.min(ablauf, jetzt)).toISOString() : new Date(ablauf).toISOString();
  return { ...produkt, bis, originalId: String(info.originalTransactionId), umgebung: info.environment || '', widerrufen };
}
