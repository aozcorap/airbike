# Regeln für dieses Projekt

- **Neue Sitzung: zuerst `docs/EINSTIEG.md` lesen.** Dort stehen Arbeitsweise des Betreibers, Technik-Hinweise und die Verweise auf `OFFENE-PUNKTE.md` und `video/trailer/STAND.md`. Der Gesprächsverlauf früherer Sitzungen steht nicht zur Verfügung.

- **Jede Änderung an der App erhöht die Version**, damit Nutzer den Hinweis „Neu laden“ automatisch sehen: `APP_BUILD` in `app.js` und `CACHE = 'redline-vNN'` in `sw.js` um 1 erhöhen, beide gleich. Das gilt für jede Änderung an `app.js`, `styles.css`, `data.js`, `plan.js`, `cloud.js`, `index.html` oder anderen App-Dateien.
- **Neuigkeiten pflegen:** Liste `NEUES` in `app.js`: je Version nur wenige Stichpunkte (kurz, Deutsch), nur was für Nutzer offensichtlich neu ist. Keine Kleinigkeiten wie Knopffarben oder interne Schritte (Betreiber, 05.12.2026). Lieber einen bestehenden Punkt anpassen als einen neuen anhängen. `APP_VERSION` (z. B. `'1.1'`) ändert sich nur, wenn bei Apple eine neue Version erscheint (1.0.1 Fehlerbehebung, 1.1 Neues, 2.0 Großes). Dann auch die Version in Xcode (Marketing-Version) setzen und im App Store Connect das Feld „Was ist neu in dieser Version“ mit denselben Stichpunkten füllen. Die App zeigt „Version 1.0 (106)“ unten unter „Mehr“ und die Liste unter „Das ist neu“.
- Die App zeigt bei neuer Version den Hinweis mit dem Knopf „Neu laden“. Sie lädt nie stillschweigend neu.
- Auf ein Handy-Layout prüfen (390 × 844), bevor etwas als erledigt gemeldet wird.
- Texte für Nutzer auf Deutsch, kurz und ohne Fachsprache.


## Allgemeine Verhaltensregeln

Behavioral guidelines to reduce common LLM coding mistakes. Merge with project-specific instructions as needed.

**Tradeoff:** These guidelines bias toward caution over speed. For trivial tasks, use judgment.

## 1. Think Before Coding

**Don't assume. Don't hide confusion. Surface tradeoffs.**

Before implementing:
- State your assumptions explicitly. If uncertain, ask.
- If multiple interpretations exist, present them - don't pick silently.
- If a simpler approach exists, say so. Push back when warranted.
- If something is unclear, stop. Name what's confusing. Ask.

## 2. Simplicity First

**Minimum code that solves the problem. Nothing speculative.**

- No features beyond what was asked.
- No abstractions for single-use code.
- No "flexibility" or "configurability" that wasn't requested.
- No error handling for impossible scenarios.
- If you write 200 lines and it could be 50, rewrite it.

Ask yourself: "Would a senior engineer say this is overcomplicated?" If yes, simplify.

## 3. Surgical Changes

**Touch only what you must. Clean up only your own mess.**

When editing existing code:
- Don't "improve" adjacent code, comments, or formatting.
- Don't refactor things that aren't broken.
- Match existing style, even if you'd do it differently.
- If you notice unrelated dead code, mention it - don't delete it.

When your changes create orphans:
- Remove imports/variables/functions that YOUR changes made unused.
- Don't remove pre-existing dead code unless asked.

The test: Every changed line should trace directly to the user's request.

## 4. Goal-Driven Execution

**Define success criteria. Loop until verified.**

Transform tasks into verifiable goals:
- "Add validation" → "Write tests for invalid inputs, then make them pass"
- "Fix the bug" → "Write a test that reproduces it, then make it pass"
- "Refactor X" → "Ensure tests pass before and after"

For multi-step tasks, state a brief plan:
```
1. [Step] → verify: [check]
2. [Step] → verify: [check]
3. [Step] → verify: [check]
```

Strong success criteria let you loop independently. Weak criteria ("make it work") require constant clarification.

---

**These guidelines are working if:** fewer unnecessary changes in diffs, fewer rewrites due to overcomplication, and clarifying questions come before implementation rather than after mistakes.
