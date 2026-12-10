# Trailer „Nonstop Boxing" – Arbeitsstand (18.11.2026)

Zweck dieser Datei: Alles, was für die Weiterarbeit gebraucht wird, an einem Ort. Die Prompts selbst stehen in `higgsfield/prompts/higgsfield-prompts.md` (Abschnitt „Ein-Prompt-Fassung"), der Ablauf in `Trailer 01 - Fight Night/storyboard.md`.

## Erklärvideo 2 „Warum Periodisierung?“ (Konzept Entwurf 3, 03.12.2026, nicht freigegeben)

- **Konzept:** `higgsfield/prompts/erklaervideo-2-konzept.md` (30 s, englische Erzählung, 49 Wörter, ca. 2 Wörter pro Sekunde). Noch kein Prompt, keine Erzeugung.
- **Offen:** Freigabe des Sprechtexts, ob die Timer-Funktion vorkommt, Phasen-Grafik in Szene 2 neu bauen, Plan-Bild für Phase 1 und 4 (Testumgebung), Google-Play-Abzeichen-Pfad.

## Store-Bilder für die Suche (03.12.2026)

- Fünf Querformat-Bilder (3:2, 1920×1280) aus den Store-Originalen 1.0 erstellt, in der Inhalts-Mediathek hochgeladen und zur Prüfung an Apple übermittelt. Die Hochformat-Bilder in `Store - Apple und Google/app-store/screenshots-hochformat/` sind für die Suche nicht geeignet, sondern für die Bildschirmfotos. Die fertigen Querformat-Bilder liegen in `Store - Apple und Google/app-store/querformat/` (`querformat-1.jpg` bis `querformat-5.jpg`), erzeugt mit `Store - Apple und Google/app-store/querformat/querformat.py`.

## Erklärvideo 1 „Was ist Nonstop Boxing?“ (Stand 03.12.2026)

- **Prompt:** `higgsfield/prompts/erklaervideo-1-prompt.md` (30 s, englische Erzählung, Endkarte mit „Download Now“ und beiden Abzeichen). Die Datei enthält auch die Elemente und den Sprechtext mit deutscher Vorlage.
- **Elemente in Higgsfield:** neu `@app_kampftermin_v1` (`referenzen/app-kampftermin.png`). Ersetzt: `@app_plan_v1` und `@app_timer_v1` (Bilder `app-plan-v2.png` und `app-timer-v2.png`, aufgenommen am 03.12.2026 in 1440 × 2560).
- **Fertige Videos** (lokal, nicht im Git, liegen in `video/trailer/Trailer 03 - Was ist Nonstop Boxing/`):
  - `Trailer 03 - Was ist Nonstop Boxing - Englisch.mp4`: Original mit englischer Erzählung.
  - `Trailer 03 - Was ist Nonstop Boxing - Deutsch.mp4`: deutsche Fassung.
  - `Trailer 03 - Was ist Nonstop Boxing - Deutsch - Nur Audio benutzen.mp4`: deutsche Tonspur, die über das englische Video gelegt wird. Im Schnitt nur den Ton daraus nehmen.
- **Bekannter Fehler:** Im Timer-Bild (21 bis 26 s) laufen die Zahlen auf dem Bildschirm zu schnell, Higgsfield bewegt den Bildschirminhalt. Der Prompt verbietet das jetzt. Liegt es im Video trotzdem vor, wird das Bild im Schnitt als Standbild eingesetzt (`referenzen/app-timer-v2.png`).
- **Offen:** Google-Play-Abzeichen (`nonstop-boxing-info/img/badge-google-play.png` nicht gefunden, Datei hochladen oder `Store - Apple und Google/google-play/abzeichen/google-play-deutsch.png` nehmen). Prüfen, ob die Abzeichen in Higgsfield unverändert ankommen. Video nach dem Schnitt vom Betreiber abnehmen lassen.

## Aktueller Stand (29.11.2026, neuer Abschnitt, geht vor dem alten Stand unten)

- **Aktueller Prompt:** `higgsfield/prompts/trailer-prompt.md` (englische Erzählung, Abspann mit App-Icon und zwei Store-Abzeichen, „Download Now“). Vorlage für das Generieren in Higgsfield.
- **Element `app_icon_v1`** (Requisit) ist in Higgsfield angelegt. Die Abzeichen `badge_appstore_v1` und `badge_googleplay_v1` sind noch **nicht** angelegt.
- **Deutsche Sprechzeilen** mit Zeitangaben: `higgsfield/prompts/sprechzeilen-deutsch.md`.
- **Endkarte geändert (29.11.):** Die Musik und der Jubel aus dem K.o. laufen unter dem Abspann weiter, kein ruhiges Klavier. Der Herzschlag klingt erst am Ende aus. Prompt: `higgsfield/prompts/trailer-prompt.md`.
- **Zeile 8,5 bis 10 s:** „You need a gas tank like a machine. The air bike helps you build it.“ Die deutsche Übersetzung „Ausdauer wie eine Maschine“ für „gas tank“ ist noch nicht entschieden.
- **Deutsche Version in Higgsfield:** Der Betreiber hat die englische Version in Higgsfield ins Deutsche übersetzen lassen (Dubbing, nicht neu erzeugt). Die Datei liegt in seinem Konto, nicht im Repo. Aus dem früheren Test bekannt: Lippen bewegen sich bei sichtbaren Gesichtern, die Übersetzung ist wörtlich. Die Zeilen in `higgsfield/prompts/sprechzeilen-deutsch.md` sind dann nicht die Sprache im Video, deshalb gegen das fertige Video prüfen. Stimme noch nicht erfasst.
- **Die englische Prompt-Datei `higgsfield/prompts/higgsfield-prompts-30s-englisch.md` ist veraltet** und wird nicht mehr verwendet. Gültig ist `higgsfield/prompts/trailer-prompt.md`.
- **Deutsche Stimmen in Higgsfield (Text to Speech, ElevenLabs-Engine), vom Betreiber erzeugt:**
  - **Vlad**
  - **Gideon**
  - Entscheidung, welche Stimme in den Schnitt kommt, ist noch offen.
- **Trailer-Teil ist damit für den Betreiber abgeschlossen.** Offen bleibt der Schnitt: Herzschlag lauter, deutsche Zeilen auf das fertige Video legen, Abspann-Clip bauen, Abzeichen-Entscheidung.
- **Credits:** Guthaben am 29.11. laut Anschluss: 2087,5 (Ultra-Tarif). Die Zahl oben im alten Stand (3010 am 18.11.) ist überholt.

## Trainer-Trailer (Stand 02.12.2026: Higgsfield-Teil abgeschlossen)

- **Fertiger Prompt (freigegeben, Video generiert, vom Betreiber als gut bewertet):** `higgsfield/prompts/trainer-trailer-prompt.md`. Englische Erzählung, 30 s, 9:16. Ablauf: Trainer am Ringrand mit trainierenden Boxern im Hintergrund, Trainingsplan auf dem Handy, Held auf dem Airbike, Traineransicht auf dem Handy mit dem Helden im Hintergrund, K.o. im Ring (der Held gewinnt, der Gegner liegt am Boden), Nicken des Trainers, Abspann „Download Now“.
- **Elemente in Higgsfield:** `@char_trainer_v1` (Bild `referenzen/trainer-gesicht.jpg`, Jacke mit erfundenem Logo, bleibt so), `@char_held_v1`, `@char_gegner_v1` (`referenzen/gegner-sandsack.jpg`), `@szene_airbike_v1`, `@szene_ring_v1`, `@app_plan_v1`, `@app_profil_v1` (`referenzen/trainer-profil.png`, Testdaten mit fiktiven Namen), `@app_icon_v1`, beide Abzeichen. Die Tabelle mit allen Dateien steht im Prompt.
- **Vertonung:** Die Higgsfield-Übersetzung (Dubbing) ist verworfen, sie bewegt die Lippen und klingt amerikanisch. Stattdessen wird die deutsche Tonspur des übersetzten Videos über das englische Video gelegt (Betreiber, 02.12.2026). Die englische Erzählung ist dann nicht mehr zu hören.
- **Fertiges Video (02.12.2026, Betreiber bestätigt):** `Trailer 02 - Du bist Boxtrainer - Deutsch.mp4` in `video/trailer/Trailer 02 - Du bist Boxtrainer/` (lokal, nicht im Git). Hochformat 720 × 1280, 25 s, deutsche Tonspur über dem englischen Video. Für die Store-Nutzung wäre 1080 × 1920 besser, das ist offen. Die Länge weicht von den 30 s des Prompts ab (von Higgsfield so ausgegeben). Alle Dateien liegen im Ordner `video/trailer/Trailer 02 - Du bist Boxtrainer/` (lokal auf dem Mac, nicht im Git, wegen der Größe): `Nonstop Boxing Trailer_Gym_Englisch.mp4` (Original, Hochformat, 480 × 854, 25 s), `Nonstop Boxing Trailer_Gym_Deutsch - Nur Audiospur verwenden.mp4` (Zwischenstand, Hochformat, 480 × 854, deutscher Ton, nicht mehr nötig), `Trailer 02 - Du bist Boxtrainer - Deutsch.mp4` (fertig, siehe oben).
- **Offen:** Namen auf dem Screen (`Max Muster`, `Jonas Probe`) so lassen oder unkenntlich machen. Veröffentlichung erst, wenn die Vereinspakete bezahlt werden können und das Verein-Paket in der Store-Version ist.
- **Ältere Stände:** Konzept `Trailer 02 - Du bist Boxtrainer/trainer-trailer-konzept.md`, Sprechtext Version 3 `Trailer 02 - Du bist Boxtrainer/trainer-trailer-v3-sprechtext.md` (dort steht noch der Satz mit der 14-tägigen Testzeit, der im Video nicht mehr vorkommt).
- Trainer-Screens (`t1_deine_boxer`, `t2_uebersicht`, `t3_einheiten`) sind zu klein, müssen neu aufgenommen werden (1440 × 2560).

## Offene Punkte (Stand 29.11., für morgen)

**Boxer-Trailer**
1. Schnitt: Herzschlag lauter (CapCut). Deutsche Dubbing-Version aus Higgsfield übernehmen (Lippen und Wortwahl prüfen, Stimme erfassen). Zeiten an das Video anpassen.
2. **Abzeichen (30.11., entschieden):** Die Abzeichen entstehen nicht in Higgsfield, sondern werden im Schnitt als Bild auf die Endkarte gelegt (ab 25,6 s, unter „Download Now“, Ton unverändert). Dateien: `Store - Apple und Google/app-store/abzeichen/app-store-deutsch.png`, `Store - Apple und Google/google-play/abzeichen/google-play-deutsch.png` (Original: `Store - Apple und Google/gemeinsam/abzeichen/abzeichen-original.jpg`). Entwürfe `Trailer_Englisch_Entwurf_mit_Abzeichen.mp4` und `Trailer_Deutsch_Entwurf_mit_Abzeichen.mp4` im Download-Ordner des Betreibers, vom Betreiber abgenommen. Offen: Auf der Endkarte des deutschen Videos steht noch englischer Text („Endurance until the last round.“, „Download Now“). Abzeichen erst veröffentlichen, wenn die App in DE/AT erhältlich ist (Google Play geparkt).
3. Abspann-Clip: nicht mehr nötig, die Endkarte kommt aus Higgsfield.
4. Musik-Prüfung und Lizenz, Untertitel, Export.

**Trainer-Trailer**
5. Fragen aus `Trailer 02 - Du bist Boxtrainer/trainer-trailer-konzept.md` beantworten (Figur, Sprache, Preise, Namen, Abspann).
6. Trainer-Screens neu aufnehmen (1440 × 2560).
7. Prompt schreiben, Elemente anlegen, generieren.

**Rechtliches und allgemein (aus dem alten Stand, weiter offen)**
8. Rechte am Plan (gekauftes PDF), Marke „Nonstop Boxing“, Airbike-Foto (Herstellermarke), KI-Kennzeichnung prüfen.
9. Webadresse für den Abspann festlegen (`aozcorap.github.io/airbike` ist nur der aktuelle Test).
10. Store-Veröffentlichung: App muss in beiden Stores sein, bevor Abzeichen und „Download Now“ öffentlich laufen.

## Wo wir stehen (alter Stand, 18.11.)

- **Story-Video (25 s) ist in Higgsfield erzeugt** (Entwurf, 480p). Ablauf, Held, Gegner, App-Bilder und Airbike gefallen dem Betreiber.
- **Offen am fertigen Video:** der Herzschlag am Anfang ist zu leise. Lösung: in **CapCut** eine eigene Herzschlag-Tonspur lauter darüberlegen (Betreiber hat CapCut eingerichtet).
- **Noch nicht gemacht:** deutsche Stimme, Abspann (5 s), Untertitel, Musik-Prüfung, Export.

## Festgelegter Ablauf (nicht ohne Rückfrage ändern)

1. Held in der Umkleide, **lauter Herzschlag**, Gegner als Schatten (0–3,5 s)
2. Brutaler, glatzköpfiger Gegner am Sandsack (3,5–6,5 s)
3. Held auf dem Airbike am Limit, **Airbike komplett im Bild** (seitliche Totale, dann Nahaufnahme Lüfterrad) (6,5–10 s)
4. App mit 3 Bildern: Fitness-Test, Plan, Timer mit Watt-Zahl (10–20 s)
5. Held gewinnt, **beide mit Boxhandschuhen** (Held schwarz, Gegner rot) (20–25 s)
6. Abspann mit Logo und Adresse (25–30 s, **separat bauen**, nicht in Higgsfield)

**Gestrichen (nicht wieder einbauen):** Ahmet im Bild (weder als Trainer noch als Boxer), die Szene „Runde 3, Held erschöpft an den Seilen".

## Einstellungen in Higgsfield

- Modell **Seedance 2.5**, Modus „Omni Reference", Format **9:16**, Dauer **25 s** (nicht 30), **Ton „An"**, Qualität 480p als Entwurf (Bitrate hoch). Unbegrenzt-Modus aus.
- Kosten: ein 25–30-s-Entwurf kostet ca. **75–90 Credits**, **Dubbing (Übersetzen) kostet ca. 75 Credits**. Startguthaben am 18.11.: 3010 Credits.
- Der Higgsfield-Anschluss in Claude kann **nur lesen** (Guthaben, Modelle, fertige Clips). Er erzeugt nichts. Die Clip-Adressen sind in der Claude-Sitzung vom Netzwerk gesperrt, deshalb kann Claude die fertigen Videos nicht ansehen. Zum Prüfen Bildschirmfotos schicken.

## Referenzbilder (Reihenfolge ist wichtig, die Nummern im Prompt hängen daran)

1. **Airbike** (eigenes Foto, keine Herstellerfotos wegen Rechten)
2. **Held** (Gesicht aus dem Umkleide-Clip)
3. **Gegner** (Standbild vom Sandsack, Glatze, im Gegenlicht, Gesicht im Schatten)
4. **Fitness-Test** → `Store - Apple und Google/gemeinsam/app-bilder/b2_fitnesstest.png`
5. **Timer** → `Store - Apple und Google/gemeinsam/app-bilder/b5_timer.png`
6. **Plan** → `Store - Apple und Google/gemeinsam/app-bilder/b3_plan.png`

Stimmt die Reihenfolge in Higgsfield nicht, müssen die Nummern im Prompt angepasst werden (so ist es heute passiert).

## App-Bilder (echte Aufnahmen, Hochformat 1080×1920)

Liegen in `Store - Apple und Google/gemeinsam/app-bilder/` (`b1_kampftermin`, `b2_fitnesstest`, `b3_plan`, `b4_alter`, `b5_timer`, `b6a_fortschritt`, `b6b_kalender`). Verwendet werden im Trailer nur b2, b3, b5. Neu aufnehmen mit `Store - Apple und Google/gemeinsam/app-bilder/aufnehmen.js` (Playwright, simuliertes Konto, Alter 40–49, Test-Watt 1000). Die Aufnahmen stammen aus Chromium im Handyformat, nicht vom iPhone.
**Nicht verwenden:** die Startseite der App. Das Heldenfoto dort hat ein iStock-Wasserzeichen.

## Entscheidungen und Erfahrungen (damit sie nicht verloren gehen)

- **Airbike:** Das Wort „bike" lässt Videomodelle ein normales Fahrrad zeichnen. Deshalb im Prompt das Gerät genau beschreiben (Lüfterrad im Käfig, Push-Pull-Griffe, kein Vorderrad) und das echte Foto als Referenz mitgeben. Wenn das nicht reicht: erst ein Standbild mit Nano Banana erzeugen (1,5 Credits pro Bild) und dieses als Startbild für das Video nehmen.
- **Held über mehrere Szenen gleich halten:** immer das Gesichts-Standbild aus der Umkleide als Referenz, im Prompt „keep his face identical".
- **Kein „ein Prompt für 58 s":** Die Modelle schaffen höchstens 30 s. Deshalb 25 s Higgsfield plus 5 s Abspann separat.
- **Texte und Zahlen** der App im Video nur als Referenzbild „exakt und unverändert". Text im Bild erzeugt die KI schlecht. Untertitel entstehen im Schnitt.
- **Sprache:** zuerst Englisch erzeugen. Deutsche Zeilen stehen in `higgsfield/prompts/higgsfield-prompts.md`.
- **Alte Prompts (Einzelszenen)** liegen am Ende von `higgsfield/prompts/higgsfield-prompts.md` nur als Reserve.

## Für morgen offen

1. **Herzschlag** in CapCut lauter machen (eigene Spur über die ersten 6 s, Originalton in den ersten 4 s leiser). Auf Lizenz der Herzschlag-Datei achten (kommerzielle Nutzung).
2. **Deutsche Stimme.** Drei Wege: (a) „Dubbing" in Higgsfield (ca. 75 Credits, erst auf das fertige Video, Frage ob Herzschlag und Musik erhalten bleiben), (b) eigene Stimme mit dem Handy aufnehmen und in CapCut legen, (c) neu erzeugen mit deutschen Zeilen im Prompt. Entscheidung offen.
3. **Abspann (5 s):** Logo, „Mehr Kondition bis zur letzten Runde", Adresse. **Die Webadresse ist noch nicht festgelegt** (aktuell läuft die App unter `aozcorap.github.io/airbike`). Claude kann die Endkarte bauen, sobald Adresse und Gestaltung klar sind.
4. **Wie kommt der Nutzer an die App?** Der Betreiber will **nicht über den App Store**. Die App ist eine Web-App und wird über die Adresse im Browser geöffnet und zum Home-Bildschirm hinzugefügt. Das muss im Abspann und in der Beschreibung klar und einfach erklärt werden (z. B. Adresse oder QR-Code). Betreiber macht sich dazu noch Gedanken.
5. **Untertitel** im Schnitt (Deutsch, evtl. zusätzlich Englisch).
6. **Musik:** Wenn die KI-Musik im Video bleibt, Nutzungsrechte klären. Bei eigener Musik Lizenz prüfen.
7. **Rechtliches vor Veröffentlichung:** Rechte am Plan aus dem gekauften PDF, Marke „Nonstop Boxing", Airbike-Foto und Herstellermarke (nur eigene Fotos, nichts aus Händlershops), KI-Kennzeichnung des Videos prüfen.

## Abspann: „Download now“ und Store-Hinweis (Gespräch vom 19.11., nicht entschieden, nichts gebaut)

- **Wunsch des Betreibers:** Im Abspann soll ein „Download now“ stehen, mit Hinweis auf App Store und Google Play.
- **Links:** Im Video selbst gibt es keinen klickbaren Link. Klickbar wird es nur über die Plattform: Beschreibung, Profil (Instagram, TikTok) oder Knopf bei bezahlter Werbung. Ein QR-Code hilft nur, wenn das Video auf einem anderen Bildschirm läuft (Fernseher, PC), auf dem Handy nicht. Auf dem Handy braucht es die kurze Adresse im Bild und den Link in der Beschreibung.
- **Ein Link statt zwei (Vorschlag):** Eine Seite, die das Gerät erkennt: iPhone zum App Store, Android zu Google Play, sonst zur Web-App. Das ist die Landingpage aus `OFFENE-PUNKTE.md` (Technik 15), noch nicht gebaut, die Webadresse fehlt.
- **Was der Nutzer im Store tut:** Per Link landet er auf der Store-Seite und tippt „Laden“ bzw. „Installieren“. Wer nur das Video sieht, sucht nach dem Namen. Im Abspann deshalb **„Nonstop Boxing“** und das App-Symbol groß zeigen, dazu ein kurzer Satz wie „Jetzt im App Store und bei Google Play“.
- **Voraussetzungen:** Die App muss in beiden Stores veröffentlicht sein (bei Apple offen, Hauptrisiko Regel 4.2). Es dürfen nur die offiziellen Abzeichen von Apple und Google nach deren Vorgaben genutzt werden (Vorgaben nicht geprüft). Bis dahin zeigt der Abspann nur „Jetzt starten“ mit der Web-Adresse.
- **Risiko Suche (Vermutung):** Der Name „Nonstop Boxing“ ist nicht auf Marke und Store-Konflikte geprüft (`OFFENE-PUNKTE.md`, Rechtlich 5). Eine ähnlich benannte App könnte die Suche stören.
- **Entschieden (19.11.):** Der Store-Weg gilt (Test über ein Jahr, siehe Werbemodell in `OFFENE-PUNKTE.md`). Für den Trailer wird angenommen, dass Name und Stores verfügbar sind, damit das Gesamtpaket gezeigt werden kann. Abzeichen nur intern nutzen, bis die App wirklich in den Stores steht.

## Zusätzlich für morgen (vom Betreiber, 18.11. abends)

- **ERLEDIGT am 19.11.: App-Bilder neu aufgenommen, 1440×2560** (Skript auf `deviceScaleFactor: 4`, vom Betreiber auf seinem Mac aufgenommen, Fitness-Test, Plan und Timer geprüft und für gut befunden). Das Timer-Bild zeigt „Erweitertes Warm-up, Runde 1 von 4“ mit 540–810 W, bewusst so gelassen. Die neuen Dateien liegen auf dem Mac des Betreibers (`~/trailer-bilder/app`), nicht im Repo (die Bilder in `Store - Apple und Google/gemeinsam/app-bilder/` sind noch die alten). Noch offen: in Higgsfield die Referenzbilder 4 bis 6 ersetzen (Fitness-Test, Timer, Plan).
- *(Ursprünglicher Auftrag, erledigt)* **App-Bilder neu aufnehmen, schärfer.** Die drei verwendeten Bilder (Fitness-Test, Plan, Timer) sind in der Auflösung nicht scharf genug. Neu aufnehmen mit höherer Auflösung, z. B. Seitenverhältnis 9:16 bei mindestens 1440×2560 (im Skript `Store - Apple und Google/gemeinsam/app-bilder/aufnehmen.js` den Wert `deviceScaleFactor` von 3 auf 4 erhöhen oder größeres Fenster nehmen), danach in Higgsfield als Referenzbilder 4 bis 6 ersetzen. Der Prompt bleibt gleich.
- **„Die Seite entsprechend bauen"** (Wortlaut des Betreibers): Gemeint ist vermutlich die **Webseite mit dem Knopf „Jetzt installieren"** (Landingpage) für den Trailer. Beim Start morgen kurz bestätigen, was genau gemeint ist, bevor gebaut wird.
- **Installation ohne App Store:** Auf Android ein echter Installieren-Knopf, auf dem iPhone eine geführte Anleitung (Teilen, Zum Home-Bildschirm). Siehe `OFFENE-PUNKTE.md`, Abschnitt Geschäftsmodell und Technik.

## Prompt in Kurzform (Quelle: `higgsfield/prompts/higgsfield-prompts.md`)

Der vollständige, gültige Prompt steht dort im Abschnitt „EIN-PROMPT-FASSUNG". Er enthält Sound-Design mit lautem Herzschlag, die drei Figuren-Beschreibungen (Airbike, Held, Gegner), die Szenen mit Zeiten und Sprechertext (Englisch), die App-Beats und die Liste „Avoid".
