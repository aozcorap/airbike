# Trailer-Setting „Nonstop Boxing“

Zweck: Feste Vorlage für alle Higgsfield-Prompts des Trailers. Damit sehen alle Videos gleich aus und klingen gleich. Bei jedem neuen Prompt werden die Teile unten unverändert übernommen. Die Prompts selbst stehen in `prompts/higgsfield-prompts.md`, der Ablauf in `storyboard.md`, der Stand in `STAND.md`.

## Elements in Higgsfield (einmal anlegen, dann mit @ verweisen)

| Element | Referenzbild | Verweis im Prompt | Stand |
|---|---|---|---|
| Airbike | eigenes Foto (Referenzbild 1), offen | `@airbike_v1` | angelegt, aber mit Herstellerfoto, ersetzen oder löschen (offen) |
| Held | Gesicht aus der Umkleide-Szene (Referenzbild 2) | `@char_held_v1` | angelegt, Performer prüfen (sollte nicht Ahmet sein) |
| Gegner | Standbild vom Sandsack (Referenzbild 3) | `@char_gegner_v1` | angelegt |

Credits beim Anlegen: kein Verbrauch (Test am 28.11.2026).

Die Reihenfolge der Referenzbilder muss in Higgsfield stimmen, sonst passen die Nummern im Prompt nicht.

## Figuren (fest, nicht ändern)

- **Held:** schlanker Boxer, Ende 20, kurze dunkle Haare, Stoppelbart, athletischer Körperbau, schwarze Hose, weiße Bandagen. Immer dieselbe Figur. Er gewinnt am Ende.
- **Gegner:** groß, extrem muskulös, Glatze, Gesicht meist im Schatten. Er verliert am Ende. Nicht auf dem Airbike.
- **Airbike:** stationäres Luftfahrrad (Lüfterrad im Käfig, zwei Push-Pull-Griffe, Konsole, schwerer Stahlrahmen). Kein Fahrrad, kein Rennrad, kein Spinning-Rad.
- **Es gibt nur einen dunkelhaarigen Helden.** Der Gegner ist immer der Glatzkopf und verliert.

## Atmosphäre und Look (fest)

Fotorealistisch, dunkle Halle, Gegenlicht, Staub und Dampf im Licht, Glut, rote und orange Lichtakzente. Entsättigte Teal- und Stahltöne mit warmen orangenen Highlights. 35-mm-Filmkorn, Anamorphot, flache Schärfentiefe. Hochformat 9:16, enge Bildkomposition.

## Musik und Ton (fest)

- Herzschlag am Anfang, sehr laut und klar (in CapCut zusätzlich nachlegen, siehe `STAND.md`).
- Danach treibender Beat, im Hintergrund.
- Herzschlag und Beat bleiben im ganzen Video gleich.

## Stimme (fest, Entscheidung offen wegen Sprache)

- Männlich, ruhig, tief (Entscheidung des Betreibers). Erzähler, kurze Sätze.
- Sprache: deutsch (Entscheidung des Betreibers). Die Prompts sind auf Englisch, die Sprechzeilen für die Stimme stehen in `prompts/higgsfield-prompts.md`.

## Botschaft (fest)

„Mehr Kondition bis zur letzten Runde.“ Der Held trainiert auf dem Airbike, besiegt den Gegner und geht in die letzte Runde. Das Airbike ist das Werkzeug, mit dem der Held gewinnt.

## Format (fest)

- Modell: Seedance (Version wird in Higgsfield geprüft)
- Modus: Omni Reference
- Format: 9:16
- Dauer: 25 s (Abspann separat, 5 s)
- Ton: an
- Entwurf 480p, Endfassung später

## Gestrichen (nicht wieder einbauen)

- Ahmet im Bild, weder als Trainer noch als Boxer.
- Die Szene „Runde 3, Held erschöpft an den Seilen“.
- Glatzkopf als Held, zweiter Held, Held auf den Seilen.

## Abspann (separat, nicht in Higgsfield)

- Logo, „Nonstop Boxing“, Satz „Mehr Kondition bis zur letzten Runde“.
- Button-Text: „Download now“, mit Hinweis auf App Store (und später Google Play).
- Webadresse und Store-Link: offen, siehe `STAND.md`.

## Avoid (immer in den Prompt)

bicycle, road bike, different faces, two heroes, bald hero, hero exhausted on the ropes, air bike cropped or out of frame, portrait close-up only on the air bike, bare fists in the ring, only hand wraps in the ring, quiet or faint heartbeat, cartoon, illustration, 3D render, animation, comic style, plastic skin, garbled text, changed app text, invented screens, subtitles, logos, watermark.

## Offene Punkte

1. Deutsche Sprechzeilen: Die Stimme wird in Higgsfield mit den deutschen Zeilen erzeugt (Entscheidung des Betreibers). Die deutschen Zeilen stehen in `prompts/higgsfield-prompts.md` unter „Deutsche Sprechzeilen“. In den Prompts stehen noch die englischen Zeilen, sie müssen ersetzt werden.
