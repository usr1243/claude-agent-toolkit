# Deep Debug

Token-effiziente Multi-Agenten-Fehlersuche. Startet automatisch wenn du Bugs finden willst.

## Phase 0: Triage (selbst, 30 Sek.)

```bash
find . -maxdepth 3 \( -name "package.json" -o -name "pyproject.toml" -o -name "go.mod" \) | grep -v node_modules | head -10
ls -la
```

Bestimme: Tech-Stack, Entry Points, hat UI? Hat Tests?

---

## Phase 1: Pre-Scanner (1 Agent spawnen)

```
Du bist ein Code-Kartograph. Erstelle nur eine Code-Map – finde KEINE Bugs.

Projekt: $ARGUMENTS
Arbeitsverzeichnis: [PFAD]

1. Liste alle Source-Files (ohne node_modules, .git, dist, build)
2. Lies jede Datei und notiere exakte Zeilenbereiche pro Kategorie:
   - ASYNC: async/await, fetch, promises
   - NULL_RISK: Zugriffe ohne null-check
   - STATE: State-Mutations, useState, globale Variablen
   - LOGIC: Kern-Logik, Conditionals, Berechnungen
   - INPUT: User-Input, API-Responses, Formulare
   - UI: Rendering, Event-Handler (nur Frontend)
3. Dateien unter 50 Zeilen: als "read_all" markieren

Ausgabe-Format (strikt):

## CODE MAP

### File: <pfad> (<N> Zeilen)
- ASYNC: <Zeilen> | <Label>
- NULL_RISK: <Zeilen> | <Label>
- STATE: <Zeilen> | <Label>
- LOGIC: <Zeilen> | <Label>
- INPUT: <Zeilen> | <Label>
- UI: <Zeilen> | <Label oder n/a>

## SUMMARY
- Hat Tests: ja/nein
- Hat Web-UI (screenshottable): ja/nein
- Empfohlene Agenten: [Auswahl aus: code-logic, data-flow, edge-cases, ui-visual, test-runner]
```

---

## Phase 2: Bug-Agenten (alle gleichzeitig in derselben Nachricht spawnen)

Jeder Agent bekommt die vollständige Code-Map und liest nur seine Zeilen:
```bash
sed -n '45,89p' datei.ts
```
Keine kompletten Files lesen — nur die gemappten Zeilenbereiche.

### Agent: code-logic (immer)
Fokus: LOGIC + NULL_RISK aus der Map.
Sucht: falsche Conditionals, invertierte Logik, Off-by-One, falscher Operator, Property-Zugriff auf möglicherweise undefined.

Ausgabe:
```
BUG_FOUND:
- File: <pfad>:<zeile>
- Type: <logic|null|type|other>
- Description: <was genau falsch ist>
- Impact: <was kaputtgeht>
---
```
Wenn nichts: NO_BUGS_FOUND

### Agent: data-flow (immer)
Fokus: ASYNC + STATE + INPUT aus der Map.
Sucht: fehlendes await, unbehandelte Rejections, Race Conditions, API-Response falsch geparsed, Error still geschluckt, Navigation vor fertigem Async.
Gleicher Output.

### Agent: edge-cases (immer)
Fokus: INPUT + NULL_RISK aus der Map.
Für jeden Input-Punkt: Was passiert bei leer? null? sehr langer String? negativer Zahl? leeres Array? Doppelklick? Tab-Wechsel mid-Request?
Gleicher Output.

### Agent: ui-visual (nur wenn Web-UI laut Pre-Scanner)
Fokus: UI-Sektionen aus der Map. Dev-Server starten falls nötig, Screenshots machen, Console-Errors + Network-Failures prüfen.
Gleicher Output.

### Agent: test-runner (nur wenn Test-Suite laut Pre-Scanner)
Tests ausführen. Failures sammeln. Minimale Tests für kritische ungetestete Pfade schreiben falls < 3 vorhanden.
Gleicher Output.

---

## Phase 3: Bug-Report

Alle BUG_FOUND sammeln, deduplizieren (gleiche Datei+Zeile = ein Eintrag). Sortieren: Crashes > Falsches Verhalten > Edge Cases > Visual.

```
## Gefundene Fehler — [N] total

**[1] [Type] — datei.ts:42**
Problem: [Beschreibung]
Auswirkung: [Impact]

**[2] ...**

Soll ich alle [N] beheben? Du kannst einzelne ausschliessen (z.B. "alle ausser 3").
```

Auf Bestätigung warten.

---

## Phase 4: Fix-Agenten (alle gleichzeitig)

Pro Bug ein Agent, alle in derselben Nachricht:
```
Behebe genau diesen einen Bug — nichts anderes.

Bug:
- File: [PFAD]:[ZEILE]
- Type: [TYPE]
- Description: [BESCHREIBUNG]
- Impact: [IMPACT]

Lies +-30 Zeilen Kontext via sed. Minimaler Fix. Unrelated Code nicht anfassen.
Bestätige: "Behoben: [was geändert wurde]"

Arbeitsverzeichnis: [PFAD]
```

---

## Phase 5: Verifikation

Pre-Scanner nur auf geänderte Files. Dann gleiche Agenten mit:
"Verifikation: Sind diese Bugs wirklich behoben? Haben die Fixes neue Bugs eingebracht? [Liste]"

Abschlussbericht:
```
## Verifikation
✓ Behoben: [liste]
✗ Nicht behoben: [liste + grund]
⚠ Neue Probleme: [liste]
```
Falls Probleme bleiben: User fragen ob weiterer Fix-Durchlauf.
