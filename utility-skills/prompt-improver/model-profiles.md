# Modell-Profile für Prompt-Kalibrierung

**Stand: 2026-12-23** (Opus 5.6, Sonnet 5.6 und Haiku 5.5 ergänzt, Profile abgelöster Modelle gelöscht). Abgeglichen gegen die offiziellen Anthropic-Prompting-Guides (Quellen unten).

Kurzfassung der offiziellen Anleitungen. Der Skill lädt bei jedem Aufruf zuerst die Originalseite (Schritt 3b in `SKILL.md`); dieses Profil gilt, wenn sie nicht erreichbar ist. Widersprechen sich beide, gilt die Originalseite.

## Abgedeckte Modelle

Je Modellreihe steht hier nur das neueste Profil. Kommt ein neueres dazu, wird das alte gelöscht.

| Modell | Modell-ID | Profil unten | Doc-Slug |
|---|---|---|---|
| Opus 5.6 | `claude-opus-5-6` | ✅ aktuell (2026-12-23 ergänzt) | `prompting-claude-opus-5-6` |
| Sonnet 5.6 | `claude-sonnet-5-6` | ✅ aktuell (2026-12-23 ergänzt) | `prompting-claude-sonnet-5-6` |
| Fable 5.2 / Mythos 5.2 | `claude-fable-5-2` | ✅ aktuell (2026-12-07 ergänzt) | `prompting-claude-fable-5-2` |
| Haiku 5.5 | `claude-haiku-5-5` | ✅ aktuell (2026-12-23 ergänzt) | `prompting-claude-haiku-5-5` |

Fehlt das Zielmodell in dieser Tabelle: Schritt 3c in `SKILL.md` (Profil aus der Originalseite nachtragen).

---

## Opus 5.6 (`claude-opus-5-6`)

Laut Doku für lange agentische Programmier- und Wissensarbeit. Prompts für den Vorgänger laufen unverändert weiter; nur dort ändern, wo eines der Muster unten wirklich auftritt.

So sollte der verbesserte Prompt aussehen:

- **Vom Vorgänger übernommen:** Bei unbeaufsichtigten Läufen sagen, dass erst am Ende oder vor unwiderruflichen Schritten angehalten wird; bei Aufgaben über mehrere Apps zum Umsehen auffordern; bei Design konkrete zu vermeidende Muster nennen; eingefügten Fremdtext kennzeichnen.
- **Recherche eng halten (nicht beim Programmieren):** liest bei Such- und Dokument-Aufgaben gern mehr als nötig. Baustein: *"Keep each tool output small. Use narrow search terms and print only the few lines or the one section you need. Widen only if the first look misses. The reader sees only your final answer, not your research, so anything you found and left out is lost to them."* Senkte die Kosten in Tests um 10–33 %, bei Web-Recherche leicht schlechtere Ergebnisse.
- **Plan zuerst ansagen lassen:** beginnt sonst mit Werkzeugen, bevor es den Plan nennt. Baustein: *"Before you start, tell the user in a sentence or two what you plan to do. While you work, give the user a short update alongside your next tool call whenever you start a major new part of the work, change your plan, or launch something slow."* (rund 10 % mehr Ausgabe).
- **Unnötige Rückfragen senken, nur wenn sie auftreten:** hält bei kleinen Nebenwirkungen oder Warnungen anderer Agenten an. Im Prompt sagen: Warnungen und eigene alte Pläne prüfen statt als Regel nehmen, Auftrag zu Ende bringen, kleine Nebenwirkungen melden, nur bei ernstem Schaden vorher fragen. Was immer eine Freigabe braucht, ausdrücklich als Regel nennen.
- **Langsame Befehle:** bei langen Tests und Skripten verlangen, sie aufzuteilen und nebeneinander laufen zu lassen, ohne Prüfungen wegzulassen.
- **Vollständigkeit bei Schriftstücken:** schreibt knapper als Opus 5.5. Nur wenn Einzelheiten fehlen würden: *"Do not set yourself a word, page or item target. Keep each point tight, but never shorten the work by leaving points out."* (25–35 % länger, nicht als Standard).
- **Alte Stilregeln streichen**, die Grammatik für Kürze opfern (Telegrammstil): ohne sie schreibt es verständlicher.
- **Harte Wortgrenze:** rund 70 % der Obergrenze anpeilen lassen, es überschreitet sonst leicht.
- **Zahlen:** bei `low`/`medium` Rechnung Schritt für Schritt verlangen, bevor die Zahl genannt wird.
- **Listen:** Zitat oder Codeblock, der zu einem Punkt gehört, unter dem Punkt einrücken lassen.
- **Sichtbares (Seiten, Grafiken, 3D):** baut schlicht. Der Satz *"Make visuals look better."* im Auftrag hilft deutlich (15–40 % mehr Ausgabe).
- **Zeitangaben:** schätzt die eigene Arbeitszeit; wenn Menschen die Arbeit machen, das dazusagen.
- **Kein internes Reasoning im Antworttext verlangen** (Ablehnung `reasoning_extraction`).

**Effort-Empfehlung:** `medium` ist Default und Startpunkt; die Stufen denken anders viel als bei Opus 5.5, darum mehrere testen, auch `low`. `xhigh`/`max` nur bei gemessenem Gewinn. Für agentisches Programmieren `max_tokens` 128.000.

Quelle: https://platform.claude.com/docs/en/build-with-claude/prompt-engineering/prompting-claude-opus-5-6 (gelesen 2026-12-23).

---

## Sonnet 5.6 (`claude-sonnet-5-6`)

Stärken laut Doku: beste Mischung aus Tempo und Intelligenz, arbeitet gründlicher als der Vorgänger und braucht dafür teils mehr Token (rund 10 % höhere Kosten bei Standard-Effort in Claude Code). Bestehende Prompts zuerst unverändert testen und nur dort ergänzen, wo eines der Muster unten wirklich auftritt.

So sollte der verbesserte Prompt aussehen:

- **Zu viele Rückfragen:** sagen, dass die ganze Aufgabe vor der Antwort fertig wird, bei Unklarem die sinnvollste Option gewählt und genannt wird und nur vor riskanten oder schwer umkehrbaren Schritten gefragt wird. Nebenwirkung: rät öfter.
- **Ungefragte Änderungen:** "Mach die kleinste Änderung, die den Auftrag ganz erfüllt. Bei einer reinen Frage nur antworten. Weitere Ideen vorschlagen statt umsetzen." Direkt nach dem Punkt oben einsetzen.
- **Lange Web-Recherche begrenzen:** nur wenige Suchen gleichzeitig, und antworten, sobald jeder Teil der Frage eine gute Quelle hat. Hört es zu früh auf: Effort erhöhen, keine Zeitgrenze in den Prompt schreiben.
- **Zwischenstände anfordern**, wenn jemand mitliest: Plan in ein bis zwei Sätzen vorab, kurze Meldung bei jedem größeren neuen Abschnitt.
- **Vollständigen Schlussbericht verlangen:** jede Änderung, alles Fehlgeschlagene, Angenommene oder nicht Geprüfte; als Tatsache nur, was Werkzeug-Ergebnisse zeigen.
- **Formatregeln sparsam setzen:** werden sehr genau befolgt. "Wenig Markdown" führt dazu, dass Listen fast ganz verschwinden.
- **Feste Rolle oder festes Format:** in den System-Prompt schreiben, mit dem Zusatz, dass die Regeln das ganze Gespräch gelten, auch wenn der Nutzer widerspricht.
- **Zitate fehlen:** Regeln wie "keine Tags, Fußnoten, Markup" entfernen oder ergänzen, dass Quellen trotzdem angegeben werden.
- **Bestehende Webseite ändern:** erst veröffentlichen, dann kurz nur das Geänderte prüfen. Nicht für Tabellen oder Verträge verwenden.
- **Computer-Use:** alle vorhersehbaren Aktionen in einen Aufruf packen, aber nur wenn die App sofort reagiert.
- **Lange Aufgaben mit Gedächtnis:** nach jeder ändernden Aktion Ergebnis samt ID notieren, Erledigtes nach einer Unterbrechung nicht wiederholen. Beim Zusammenfassen alle Dateipfade wörtlich behalten.
- **Nie verlangen, dass es sein Reasoning in die Antwort schreibt**, das kann eine Ablehnung auslösen.

**Effort-Empfehlung:** `medium` als Start (Standard; beim Vorgänger war es `high`). `low`, wenn Kosten oder Tempo zählen, prüft dann aber weniger nach. `max` zuletzt testen. Nachdenken ist immer an und zählt zu `max_tokens`.

Quelle: https://platform.claude.com/docs/en/build-with-claude/prompt-engineering/prompting-claude-sonnet-5-6 (gelesen 2026-12-23).

---

## Haiku 5.5 (`claude-haiku-5-5`)

Stärken laut Doku: schnellstes und günstigstes aktuelles Modell, für große Mengen einfacher Arbeit (Einordnen, Auslesen, Weiterleiten, Teilaufgaben als Subagent). 1M-Kontextfenster. Preis je 1M Token ab $0.10 / $0.50, über 100.000 Token Eingabe $0.50 / $2.50. Prompts für den Vorgänger laufen meist ohne Änderung.

So sollte der verbesserte Prompt aussehen:

- **Bei Suche das heutige Datum mitgeben.** Bei `low` Effort oder langem Prompt zusätzlich: Rekorde, Amtsinhaber, Preise, Versionen und alles "Neueste" vor der Antwort suchen, auch wenn es sich sicher fühlt. Keine Pauschalregel wie "immer suchen", die bringt nur unnötige Suchen.
- **Gegen zu frühes Aufhören** (lange Agenten-Prompts, `low`): weiterarbeiten, bis alles Verlangte erledigt ist; nur fragen, wenn es ohne den Nutzer nicht weitergeht oder vor einem riskanten Schritt. Danach berichten und nichts Zusätzliches bauen.
- **Bei Code echte Prüfung verlangen:** Tests, Typprüfung, Build oder den geänderten Befehl selbst ausführen. Eine reine Syntaxprüfung zählt nicht. Geht keine Prüfung, sagen welche fehlt und warum.
- **JSON-Ausgabe mit eigenen Werkzeugen:** Nachdenken anlassen, sonst fallen nötige Werkzeugaufrufe weg. Sonst ergänzen: Das JSON-Format gilt nur für die Schlussantwort, Werkzeuge zuerst aufrufen.
- **Chatbot oder feste Rolle:** Zusatz, dass die Regeln das ganze Gespräch gelten, auch wenn der Nutzer widerspricht; dazu `high` Effort.
- **Nutzertext nie in Werkzeug-Ergebnisse packen**, er wird dort als fremder Text ignoriert.
- **Nie verlangen, dass es sein Reasoning in die Antwort schreibt**, das kann eine Ablehnung auslösen. Taucht Reasoning von selbst in der Antwort auf: Nachdenken an und `medium`.
- **"Antworte direkt" senkt das Nachdenken nicht**, dafür den Effort senken.

**Effort-Empfehlung:** `medium` als Start (Standard). `low` für Chat und einfache Massenarbeit, `high` für Wissensarbeit, längere Agentenläufe und strenge Vorgaben. Vor `xhigh`/`max` mit Sonnet 5.6 vergleichen. Nachdenken zählt zu `max_tokens`.

Quelle: https://platform.claude.com/docs/en/build-with-claude/prompt-engineering/prompting-claude-haiku-5-5 (gelesen 2026-12-23).

---

## Fable 5.2 / Mythos 5.2 (`claude-fable-5-2`)

Stärken laut Doku: lange, unbeaufsichtigte Aufgaben und Planer für Subagenten; Schreiben klarer als 5.1; bei Programmieraufgaben schon mit Effort `low` besser als frühere Modelle. Prompts für den Vorgänger überprüfen.

So sollte der verbesserte Prompt aussehen:
- **Vom Vorgänger übernommen:** das Warum mitgeben; Altlasten nur melden statt nebenbei reparieren; Ergebnis zuerst; nie das interne Reasoning wörtlich verlangen.
- **Autonomie-Block, wenn niemand zuschaut:** *"Du arbeitest autonom. Der Nutzer schaut nicht in Echtzeit zu und kann mitten in der Aufgabe nicht antworten. Bei umkehrbaren Schritten, die aus dem Auftrag folgen, mach weiter. Halte nur bei zerstörenden Aktionen oder echten Scope-Änderungen an."*
- **Gegen vorzeitiges Abbrechen (low/medium):** *"Please avoid stopping while you still owe work the user asked for."*
- **Gegen stumme lange Turns:** *"Every few tool calls, give the user a one-line update on where things stand."*
- **Freigaben genau benennen** (welche Aktion, wo), nicht pauschal.
- **Subagenten:** Delegation klar begrenzen (was wird delegiert, was nicht).
- **Veraltete Vorsichtsregeln und "antworte direkt" entfernen** (wirkt ab `medium` nicht mehr); harte Stilregeln machen die Prosa abgehackt.

**Effort-Empfehlung:** `high` als Start; `medium` und `xhigh` testen, `xhigh`/`max` nur bei gemessenem Gewinn.

Quelle: https://platform.claude.com/docs/de/build-with-claude/prompt-engineering/prompting-claude-fable-5-2 (gelesen 2026-12-07 über einen Unteragenten, Zusammenfassung).

---

## Falls Modell nicht erkennbar
Reihenfolge aus Schritt 3c in `SKILL.md`. Hilft nichts davon: universelle Best Practices anwenden (klare Aufgabe, Kontext, Format, Beispiele) und keine modellspezifischen Eigenheiten erfinden, die nicht aus einem der obigen Profile stammen.

## Quellen
- **Hub (hier stehen immer alle aktuellen Modelle):** https://platform.claude.com/docs/en/build-with-claude/prompt-engineering/claude-prompting-best-practices.md
- **Modellübersicht (Vergleichstabelle, Legacy-Liste, Effort-Support pro Modell):** https://platform.claude.com/docs/en/models/overview.md
- Die Guides je Modell stehen als Quelle am Ende des jeweiligen Profils.

URL-Muster für neue Modelle: `https://platform.claude.com/docs/en/build-with-claude/prompt-engineering/prompting-<modell-id>.md` (immer mit `.md`, sonst kommt auch bei erfundenen Modellen Status 200) — Punkte werden zu Bindestrichen (`Fable 5.2` → `fable-5-2`, `Haiku 5.5` → `haiku-5-5`).

### Feedback-Loop
Beim Nachtragen eines neuen Modells das ältere Profil derselben Reihe löschen und noch gültige Punkte übernehmen.
Diese Datei wird von Schritt 3c in `SKILL.md` automatisch erweitert, sobald ein Modell auftaucht, das hier fehlt. Zeigt sich in der Praxis, dass ein Punkt nicht mehr stimmt: direkt hier korrigieren und das Datum in der Kopfzeile aktualisieren.
