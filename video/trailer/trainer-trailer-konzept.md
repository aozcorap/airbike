# Trainer-Trailer (30 Sekunden), Konzept

Stand: 29.11.2026. Zielgruppe: Trainer und Gym-Inhaber. Gegenstück zum Boxer-Trailer (`higgsfield/prompts/trailer-prompt.md`). Noch kein Prompt, noch nichts generiert.

**Veröffentlichung:** Erst, wenn die App in den Stores erhältlich ist und das Verein-Paket bezahlt werden kann. Bis dahin unveröffentlicht.

## Idee

Ein Trainer in seiner eigenen Halle zeigt, dass er mit der App mehrere Boxer gleichzeitig im Blick hat. Er ist die Hauptfigur, nicht der Boxer. Gleicher Look wie der Boxer-Trailer: dunkel, Gegenlicht, Film-Look, Herzschlag am Anfang.

## Szenen (Plan)

| Zeit | Szene | Was man sieht | Was man versteht |
|---|---|---|---|
| 0–3 s | Frühmorgens, leere Halle. Der Trainer steht am Ring und schaut in sein Tablet. | Ruhiger Start, Herzschlag | „Du hast viele Boxer. Behalte den Überblick.“ |
| 3–8 s | Drei verschiedene Boxer trainieren gleichzeitig, am Sandsack, am Airbike, beim Seilspringen. | Keine Gesichter wiederholen, unterschiedliche Typen | Viele Boxer, ein Trainer |
| 8–13 s | App-Screen „Deine Boxer“ (Vollbild): drei Namen, je ein Code, Status „Eingelöst“. | Echte Oberfläche | Jeder Boxer bekommt einen eigenen Zugang |
| 13–18 s | App-Screen „Übersicht“ (Vollbild): Woche, erledigte Einheiten, „Heute voll trainiert“. | Wer trainiert gerade und wie weit ist er | Der Trainer sieht den Stand jedes Boxers |
| 18–22 s | App-Screen mit „Aufmerksamkeit nötig: seit 5 Tagen nicht trainiert“. Der Trainer tippt und ruft den Boxer an. | Die Warnung ist der stärkste Beleg | Er erkennt, wer abfällt, bevor es zu spät ist |
| 22–26 s | Wettkampfabend in seiner Halle, Boxer im Ring, Publikum. | Der Trainer bereitet seine Boxer vor | Das Ziel: der eigene Kampfabend |
| 26–30 s | Abspann: App-Icon, „Download Now“, App-Store- und Google-Play-Abzeichen. | Wie beim Boxer-Trailer | Download |

## Features, die der Trailer zeigen soll (in der App vorhanden)

- Trainer legt Boxer an („Deine Boxer“), jeder Boxer bekommt einen eigenen Code. Einladung kopierbar.
- Jeder Boxer hat seinen eigenen Plan, abhängig von seinem Fitness-Test (Watt-Werte).
- Übersicht: Woche, erledigte Einheiten, wer heute trainiert hat.
- Warnung „Aufmerksamkeit nötig“, wenn ein Boxer seit mehreren Tagen nicht trainiert.
- Der Trainer trainiert selbst ohne Werbung mit.

Nicht zeigen: Preise und Paketgrößen im Video (die Käufe sind in der App noch nicht gebaut, `KAUF_AKTIV = false`).

## Screens

- Vorhandene Trainer-Screens: `nonstop-boxing-info/img/t1_deine_boxer.png`, `t2_uebersicht.png`, `t3_einheiten.png`. Sie sind nur etwa 360 Pixel breit und reichen für den Trailer nicht.
- Neu aufnehmen in 1440 × 2560 mit `Store - Apple und Google/gemeinsam/app-bilder/aufnehmen.js` (Trainerkonto, Beispielnamen wie „Max Muster“, „Jonas Probe“, keine echten Personen).

## Offene Fragen

1. **Trainer-Figur:** Neue Figur mit eigenem Element (Alter, Aussehen), oder ohne festen Look?
2. **Sprache:** Englische Erzählung wie beim Boxer-Trailer, deutsche Stimme später im Schnitt?
3. **Preise:** Bestätigt, dass keine Preise im Video stehen?
4. **Namen auf den Screens:** Beispielnamen bleiben?
5. **Abspann:** Gleicher Abspann wie beim Boxer-Trailer, oder eigener Text für Trainer („Für Trainer und Gyms“)?
