# Higgsfield-Prompts, 30 Sekunden, englische Stimme

**VERALTET (29.11.2026):** Diese Fassung enthält alte Zeilen („On the air bike“, „That's how you walk into the last round“) und die ruhige Endkarte. Gültig ist `trailer-prompt.md`. Diese Datei nicht mehr verwenden.

Stand: 29.11.2026. Übersetzung der deutschen Fassung (`higgsfield-prompts-30s.md`). Die Erzählerzeilen sind auf Englisch, die Stimme kommt aus dem Modell. Die Element-Namen und die Referenznummern bleiben gleich.

**Veröffentlichung:** Erst, wenn die App im jeweiligen Store erhältlich ist. Bis dahin unveröffentlicht.

---

## Prompt 1: nur App Store

```
Photorealistic 30-second boxing trailer, vertical 9:16, real humans, natural skin with pores, sweat, 35mm film grain, dark low-key lighting, strong backlight, desaturated teal and steel tones with warm orange highlights. No subtitles, no watermark.

Sound: At the start, three very loud, deep heartbeats in the first 2 seconds, felt in the chest. From the second scene on, driving cinematic music. A deep, calm, male narrator speaks the lines below slowly and clearly, with short pauses between the words, without rushing.

Characters:
- @char_held_v1 is the hero: lean boxer, late twenties, short dark hair, short stubble, athletic build, black pants, white hand wraps. Always the same face.
- @char_gegner_v1 is the opponent: tall, extremely muscular, bald, face mostly in shadow. He loses at the end.
- @szene_airbike_v1 is the air bike: stationary training machine with two push-pull handles, a console and a heavy steel frame. Not a bicycle.

0–3.5 s: Black screen, three loud heartbeats. Then the locker room with flickering neon light. @char_held_v1 sits on a bench and slowly wraps white tape around his hands, sweat on his skin. Close-up of his hands, then a slow tilt up to his focused, tense face. In the blurred background the opponent stands in the doorway as a dark silhouette.
Narrator: "Fight night is coming."

3.5–6.5 s: Dark, empty boxing gym at night. @char_gegner_v1, backlit, hammers a heavy bag with brutal, machine-like power. The bag jerks on its chain with every punch, sweat flying, steam and dust in the beam of light, face in deep shadow.
Narrator: "He trains like a machine."

6.5–10 s: @szene_airbike_v1 is central in this scene and must be fully visible.
6.5–8.5 s: Wide side shot at hip height, the entire air bike in frame, the handles moving back and forth. @char_held_v1 sits on it in profile, all-out effort, legs and arms pumping, sweat flying sideways.
8.5–10 s: Close-up of the handles and the console of the air bike, the hero's straining face behind them.
Narrator: "You need a gas tank like a machine. On the air bike."

10–20 s: App screens, three separate scenes one after another, about 3 seconds each. Each scene shows exactly one phone screen as a full frame in vertical format, without a border. No split screen, no collage, no tiles, never two screens at the same time. Reproduce each screen exactly and unchanged, sharp and readable, no redrawn text, no changed numbers, only a very slow push-in.
10–13 s: The fitness test screen, @app_fitnesstest_v1, full frame. Narrator: "Your fitness test shows where you stand."
13–16 s: The plan screen, @app_plan_v1, full frame. Narrator: "You get a plan, week by week, until your fight."
16–20 s: The timer screen with the large watt figure, @app_timer_v1, full frame. Narrator: "A training plan, made especially for you."

20–25 s: Boxing match in a real ring, arena atmosphere, based on @szene_ring_v1. Medium close-up from the side, close to the ring, so both boxers are large in frame and clearly visible, facing each other face to face, gloves up. Under bright spotlights, the crowd is blurred in the dark background, on their feet, cheering loudly.
20–22 s: Close-up of both boxers facing each other. The hero throws a fast combination, the opponent's head snaps back.
22–24 s: Slow motion, close-up: the hero's black glove lands a hard hook directly on the opponent's head, sweat and drops flying. The opponent is knocked out: his legs give out instantly, he collapses backward onto the canvas, out cold, not moving. Then a medium shot of the referee stepping in and waving the fight off.
24–25 s: Medium close-up of the hero: he stands upright, wearing both black gloves the whole time, and raises both gloved fists into the air in victory, arms fully raised. The gloves stay on his hands, nothing is taken off or thrown away. Golden light, dust in the air, the crowd cheering behind him.
Narrator: "That's how you walk into the last round."

25–30 s: End card on a dark background, calm. The heartbeat fades out. Large title "NONSTOP BOXING", below it in smaller text "Endurance until the last round.", below that an app icon and the text "Download on the App Store".
Narrator: "Available on the App Store."

Avoid: collage, split screen, several screenshots at once, bicycle, road bike, other faces, two heroes, bald hero, hero exhausted on the ropes, air bike cropped or out of frame, close-up only of the air bike, extra logos, subtitles, watermark, cartoon, 3D render, plastic skin, garbled text, changed app text, gloves taken off or thrown away.
```

---

## Prompt 2: App Store und Google Play

Identisch mit Prompt 1, nur die letzte Szene ist anders:

```
25–30 s: End card on a dark background, calm. The heartbeat fades out. Large title "NONSTOP BOXING", below it in smaller text "Endurance until the last round.", below that an app icon, the text "Download on the App Store" and the text "Download on Google Play".
Narrator: "Available on the App Store and on Google Play."
```

---

## Hinweise

- Die Schrift im Abspann erzeugt die KI oft fehlerhaft. Dann wird der Abspann im Schnitt ersetzt, mit den offiziellen Abzeichen aus `nonstop-boxing-info/img/` (`badge-app-store.svg`, `badge-google-play.png`).
- Die Referenzbilder 4, 5 und 6 (Fitness-Test, Timer, Plan) bei der Generierung in dieser Reihenfolge hochladen.
- Die Stimme ist auf Englisch. Die deutsche Fassung der Zeilen liegt in `higgsfield-prompts-30s.md`.
