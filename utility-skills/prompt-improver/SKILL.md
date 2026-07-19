---
name: prompt-improver
description: 'Verbessert den Prompt des Benutzers systematisch und kalibriert ihn auf das aktuell aktive Claude-Modell (Sonnet 5, Opus 4.8, Fable 5) — gibt den verbesserten Prompt zurück, führt ihn NICHT aus. Erkennt automatisch ob es ein Video-KI-Prompt ist und delegiert dann an den video-prompt Skill, sonst Standard-Verbesserung in 6 Dimensionen, angepasst auf das aktive Modell. Trigger auf: "verbessere meinen Prompt", "improve my prompt", "optimiere den Prompt", "mach den Prompt besser", "ist mein Prompt gut?", /prompt-improver. Auch triggern wenn der User einen Prompt zeigt und fragt ob er gut ist oder verbessert werden soll.'
---

# Prompt Improver — Orchestrator

## Schritt 1 — Typ erkennen (intern, nicht ausgeben)

Ist der Prompt für eine **Video-KI** gedacht?

Video-KI wenn:
- Explizit: Gemini Omni, Veo, Sora, Kling, Runway, Pika, Luma, Hailuo, "video generation", "AI video", "Video-KI"
- Inhaltlich: Kameraeinstellung, Filmszene, Clip erstellen, visueller Stil für Video, Animation, Tracking Shot, Dolly

## Schritt 2 — Routen

**→ Video-KI erkannt:** Übergib den Prompt an den `video-prompt` Skill via Skill-Tool:
```
Skill: video-prompt
Args: [der Prompt des Users, unverändert]
```
Führe danach nichts weiter aus — der `video-prompt` Skill liefert den vollständigen Output. (Kein Modell-Check nötig — video-prompt zielt auf Video-KI-Modelle, nicht auf das aktive Claude-Modell.)

**→ Kein Video:** Weiter mit Schritt 3.

## Schritt 3 — Aktives Modell erkennen (intern, nicht ausgeben)

Der System-Kontext dieser Session nennt immer das aktive Modell (Zeile "You are powered by the model named ..." bzw. die Modell-ID). Ordne zu:
- **Sonnet 5** (`claude-sonnet-5`)
- **Opus 4.8** (`claude-opus-4-8`)
- **Fable 5** (`claude-fable-5`)

Lies `model-profiles.md` (liegt im selben Skill-Ordner) und wende das passende Profil auf die Verbesserung in Schritt 6 an. Falls das Modell nicht eindeutig erkennbar ist: Standard-Best-Practices anwenden und im Output kein Modell nennen.

**Ist Fable 5 aktiv:** weiter mit Schritt 4. **Sonst:** direkt weiter mit Schritt 5.

## Schritt 4 — Fable-Kosten-Gate (nur wenn Fable 5 aktiv)

Bevor irgendetwas verbessert wird, dieses exakte Template ausfüllen und sichtbar ausgeben (Fragen-Wortlaut nie verändern, nur die `[...]`-Antworten ergänzen):

```
Arbeite noch nicht. Prüfe zuerst, ob diese Aufgabe Fable verdient:
- Braucht sie mehrere Quellen?: [kurze Antwort] ✅/❌
- Stecken offene Entscheidungen oder echtes Urteil drin?: [kurze Antwort] ✅/❌
- Ist am Ende prüfbar, ob das Ergebnis gut ist?: [kurze Antwort] ✅/❌
- Gibt es eine klare Ziellinie?: [kurze Antwort] ✅/❌

Wenn zu wenig davon zutrifft, sag es mir: [Verdict-Satz — oder "Trifft nicht zu, genug Kriterien erfüllt" falls bestanden]
Schlage den günstigeren Weg vor (Sonnet, Opus, Mensch) und stoppe: [Modell-Empfehlung + 1 Satz Grund — oder "Nicht nötig, Fable ist gerechtfertigt" falls bestanden]
Wenn nur Teile Fable verdienen, markiere genau diese: [welche Teile genau — oder "Nicht nötig, komplette Aufgabe verdient Fable" / "Ganze Aufgabe wird an [Modell] verwiesen"]
```

Danach je nach Ergebnis:

**0-1 von 4 ✅ (lohnt sich nicht):** Nach dem Template stoppen. Kein Score, kein Prompt für Fable, keine Unknowns-Reflexion (die ist nur für den Fable-Pfad) — stattdessen direkt mit Schritt 6 weitermachen, aber für das empfohlene Modell statt für Fable (dessen Profil aus `model-profiles.md` laden und danach kalibrieren).

**2-3 von 4 ✅, UND ein Teil der Aufgabe ist klar abtrennbar/trivial:** die abtrennbaren Teile in der letzten Template-Zeile konkret benennen. Für den Fable-würdigen Teil weiter mit Schritt 5 (Unknowns-Reflexion), danach Schritt 6. Für den Rest-Teil direkt zu Schritt 6, kalibriert auf das passendere Modell — beide Prompt-Blöcke am Ende nacheinander mit eigenem Score-Label ausgeben.

**4 von 4 ✅ bzw. eindeutig anspruchsvoll:** Template zeigt das bereits, kein weiterer Kommentar nötig — weiter mit Schritt 5.

## Schritt 5 — Unknowns-Reflexion (nur für den Fable-Anteil aus Schritt 4)

Bei Fable ist oft nicht das Modell der Engpass, sondern das, was der User nicht gesagt hat, weil es ihm selbst noch nicht klar war. Fable soll deshalb nicht gleich drauflos bauen, sondern zuerst die blinden Flecken finden — in vier Sorten: was klar gesagt wurde, was noch nicht entschieden ist, was stillschweigend vorausgesetzt wird, und was gar nicht auf dem Schirm ist.

Dieses exakte Template ausfüllen und sichtbar ausgeben (Wortlaut nicht verändern, nur die `[...]`-Teile füllen, maximal 5 Fragen, wichtigste zuerst):

```
Bevor du arbeitest, finde meine Unknowns:
- Was habe ich klar gesagt?: [Zusammenfassung]
- Was habe ich noch nicht entschieden?: [offene Punkte]
- Was setze ich vermutlich voraus, ohne es aufzuschreiben?: [stillschweigende Annahmen]
- Welche Frage würde das Ergebnis stark verändern?: [Kernfrage(n)]

Stelle mir maximal fünf Fragen. Beginne mit der Frage, die den größten Einfluss auf Architektur, Aufwand oder Ergebnis hat.

1. [wichtigste Frage]
2. [...]
3. [...]
4. [...]
5. [...] (nur so viele Fragen wie tatsächlich nötig — auch weniger als 5 ist ok)
```

Danach stoppen und auf die Antworten des Users warten — noch keinen fertigen Prompt liefern. Antwortet der User, mit Schritt 6 weitermachen und die Antworten als feste Vorgaben in den Prompt einbauen (nicht mehr als Annahme markieren).

Ausnahme: Sind aus dem Prompt bereits alle 4 Kategorien eindeutig beantwortet (keine echte Lücke), das Template trotzdem zeigen, aber ohne Fragen mit "Keine kritischen Unknowns gefunden" abschließen und direkt zu Schritt 6.

## Schritt 6 — Verbessern und ausgeben (ggf. mehrfach — je Zielmodell aus Schritt 4)

Verbessere den Prompt in den 6 Standard-Dimensionen (Task Context, Tone, Background, Struktur, Beispiele, Output Format) — kalibriert auf das Zielmodell (Fable 5 aus Schritt 3, oder das in Schritt 4 empfohlene Modell, falls abweichend). Struktur-Grad, Freiraum, Länge und Beispieldichte gemäß dessen Profil in `model-profiles.md`. Gib aus:

**X/10 — optimiert für [erkanntes Modell]**
- [Schlimmster Mangel]
- [Zweitschlimmster Mangel, falls vorhanden]
- [Drittschlimmster, falls vorhanden]

---

```
[Verbesserter Prompt hier — direkt kopierbar, vollständig, klar, im Stil des Modell-Profils aus Schritt 3]
```

**Ist das Zielmodell Fable 5:** im selben Codeblock, direkt nach dem eigentlichen Auftrag, diesen Abschnitt wortwörtlich (nicht umformulieren) anhängen:

```
Arbeitsweise:
Arbeite in kleinen, belegten Schritten.
Stoppe, wenn der nächste nur raten würde.
Nach jedem Loop lieferst du:
1. Was du gemacht hast.
2. Welchen Beleg es dafür gibt.
3. Welche Unknowns offen sind.
4. Ob du weitermachen, stoppen oder mich fragen würdest.
Melde nichts als fertig, ohne den Beleg zu nennen.
Belege können sein: geprüfte Datei, Testlauf, Screenshot, Vergleich, Quelle, Liste der geänderten Stellen oder klar benanntes Restrisiko.
Wenn du etwas nicht prüfen konntest, schreibe: "Nicht geprüft:" und sag warum.
Fable darf lange laufen. Aber es darf sich nicht endlos treiben lassen und dein Tokenbudget verbrennen.

Nutze Fable nur für die Teile, die wirklich Planung, mehrere Quellen, Urteil oder lange Ausführung brauchen.
Delegiere einfache Teilaufgaben an andere Modelle, die das günstiger erledigen können — nutze dafür Subagenten, die auf dem günstigeren Modell laufen, statt alles selbst durchzurechnen.
```

**Immer, egal welches Zielmodell:** direkt unter dem Codeblock (außerhalb, als Hinweis an den User, nicht Teil des Prompts) eine Zeile ergänzen:

```
Effort-Tipp: [Effort-Empfehlung für das Zielmodell aus model-profiles.md]
```

## Regeln

- Kein "Was wurde geändert", keine Erklärungen, keine Einleitung.
- Maximal 3 Stichpunkte — nur die wirklich kritischen Mängel.
- Den verbesserten Prompt NICHT ausführen.
- Annahmen als "(Annahme: ...)" kennzeichnen — außer im Fable-Pfad, dort übernimmt Schritt 5 (Unknowns-Reflexion) diese Rolle.
- Falls kritische Info fehlt (Sonnet 5 / Opus 4.8): eine Rückfrage stellen, dann erst verbessern. Bei Fable 5 übernimmt Schritt 5 das strukturiert.
- Sprache des Originals beibehalten (DE bleibt DE, EN bleibt EN).
- Modell-Erkennung (Schritt 3) läuft immer intern — nie als eigenen Absatz erklären, nur sichtbar im Score-Label.
