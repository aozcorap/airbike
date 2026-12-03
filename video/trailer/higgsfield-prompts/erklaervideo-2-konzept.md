# Erklärvideo 2 „Warum Periodisierung?“ (Konzept, Entwurf 3)

Stand: 03.12.2026. Noch nicht freigegeben. Kein Prompt, keine Erzeugung. Ablauf wie bei Erklärvideo 1 (Higgsfield, Seedance, 9:16, 30 s).

Thema: Was Periodisierung ist, warum man das Training in Phasen plant, und wie Nonstop Boxing das für den Boxer umsetzt. Das Video soll auch für Zuschauer ohne Vorwissen verständlich sein.

## Was die App wirklich zeigt

Die App hat vier Phasen, nicht drei. Quelle: `data.js`, `PHASES`.

| Phase | Wochen | Name in der App | Kernaussage in der App |
|---|---|---|---|
| 1 | 1–2 | Tempo aufbauen | Stufen-Intervalle und 20-s-Sprints bauen die Basis auf |
| 2 | 3–5 | Maximale Sprints | Maximale 30-s-, 20-s- und 10-s-Sprints |
| 3 | 6–8 | Belastbarkeit | Kontrollierte Intervalle, Belastung 7–8 von 10 |
| 4 | 9–10 | Kampfrunden & Feinschliff | Kampfrunden, kurze Sprints, frisch zum Kampf |

Die Wochenbalken im Plan zeigen die Belastung farbig (grün niedrig, rot hoch, `app.js` Zeile 490). Die Kampfwoche (Woche 10) hat nur eine leichte Sprint-Einheit.

**Achtung:** Die Regeln für Wochenzahl und Auswahl sind laut `plan.js` Annahmen, nicht wissenschaftlich belegt oder von einem Fachtrainer geprüft. Das Video darf deshalb keine wissenschaftlichen Aussagen machen („bewiesen“, „Studien zeigen“). Es erklärt die Idee, nicht die Wirkung im Einzelnen.

## Vorschlag für die Szenen (30 s)

- **0–4 s, Frage:** Boxer am Airbike, erschöpft. Text im Bild: „Warum ändert sich dein Training jede Woche?“
- **4–11 s, Was Periodisierung ist:** Grafik mit den vier Phasen als Balken, die nacheinander erscheinen. Ruhiger Schnitt, kein Bildschirm.
- **11–19 s, Die App:** Plan-Ausschnitt mit „Phase 2 · Maximale Sprints“ und den farbigen Wochenbalken. Harte Sprints auf dem Airbike.
- **19–25 s, Kampfwoche:** Kampftermin-Bildschirm, dann ein frischer Boxer, ruhig.
- **25–30 s, Endkarte:** wie Erklärvideo 1 (App-Icon, „NONSTOP BOXING“, „Download Now“, beide Abzeichen).

## Sprechtext (Entwurf, englisch, noch nicht freigegeben)

Sprechertempo: ruhig und deutlich, höchstens etwa 2 Wörter pro Sekunde, mit kurzen Pausen zwischen den Sätzen.

| Zeit | Englisch | Wörter | Deutsch (zum Vergleich) |
|---|---|---|---|
| 0–4 s | Why does your training change every week? | 7 | Warum ändert sich dein Training jede Woche? |
| 4–11 s | It's called periodization: you train in phases, each with its own goal. | 13 | Das nennt man Periodisierung: Du trainierst in Phasen, jede mit eigenem Ziel. |
| 11–19 s | The base comes first, then harder work, then a lighter week before the fight. | 15 | Erst kommt die Basis, dann härtere Arbeit, dann eine leichtere Woche vor dem Kampf. |
| 19–25 s | Nonstop Boxing plans these phases for you, up to fight night. | 10 | Nonstop Boxing plant diese Phasen für dich, bis zum Kampftag. |
| 25–30 s | Nonstop Boxing. Download now. | 4 | Nonstop Boxing. Jetzt laden. |

Gesamt: 49 Wörter in 30 Sekunden.

## Offene Fragen an den Betreiber

1. Der Sprechtext ist ein Entwurf. Freigabe nötig, wie bei Erklärvideo 1.
2. Die Timer-Funktion (Runden, Pausen, Watt) ist in diesem Video nicht drin. Soll sie in Erklärvideo 2 oder später in einem eigenen Video vorkommen?
3. Die Grafik mit den vier Phasen in Szene 2 muss neu gebaut werden, sie gibt es noch nicht.
4. Plan-Screenshot: `referenzen/app-plan-v2.png` zeigt „Phase 2 · Maximale Sprints“ und die Belastung „Mittel“ bei Woche 3. Für Phase 1 und 4 wäre eine neue Aufnahme über die Testumgebung nötig.
5. Der Google-Play-Abzeichen-Pfad ist aus Erklärvideo 1 noch offen.
