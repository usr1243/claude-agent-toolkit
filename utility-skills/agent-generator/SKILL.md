---
name: agent-generator
description: >
  Baut einen neuen wissensbasierten KI-Experten-Agenten direkt in Claude-Brain — inklusive echtem YouTube-Wissen (Titel scrapen → relevante auswählen → Transkripte ziehen → als .md speichern). Trigger auf: /agent-generator, "baue mir einen Agenten", "neuen Wissens-Agenten bauen", "Experten-Agent erstellen", "Agent-Skelett für X", "bau einen Agenten für [Person]".
---

# Build Agent — Wissens-Experten-Agent in Claude-Brain bauen

Dieser Skill baut einen vollständigen, sofort nutzbaren Experten-Agenten **mit echtem Wissen**
direkt in Claude-Brain. Vorbild ist die bewährte Hamza/Marcus/Nero-Struktur.

---

## Anthropic-Wissensbasis (IMMER zuerst lesen)

**Vor jedem Build** diese zwei Dateien lesen:
- `agents/agent-generator/knowledge/anthropic/01-when-to-build-agents.md`
- `agents/agent-generator/knowledge/anthropic/02-architecture-principles.md`

**Zweck:** Diese Dateien enthalten Anthropic-interne Best Practices. Beim Bauen aktiv prüfen ob der User-Wunsch damit übereinstimmt.

**Feedback-Regel:** Wenn etwas vom User-Wunsch von diesen Prinzipien abweicht, **sofort Feedback geben** — mit konkreter Quellenangabe:

> ⚠️ **Anthropic-Hinweis** (aus `02-architecture-principles.md`):
> Dein System Prompt ist 400+ Zeilen — laut Anthropic gehören alles was nur "manchmal" gebraucht wird in Skills, nicht in den System Prompt. Ich würde das anders strukturieren: ~50 Zeilen System Prompt + Skills für Forecasting/Bestellregeln.

**Wann Feedback geben (Beispiele):**
- User will langen System Prompt → auf System Prompt vs. Skills Regel hinweisen
- User will viele Custom Tools → Primitive Tools First vorschlagen
- User beschreibt klar definierten Prozess als "Agent" → prüfen ob Workflow besser wäre (4-Fragen-Checklist)
- User plant viele Subagenten → Output-Kontrakt-Problem ansprechen
- Agent soll "alles können" → Scope-Frage stellen (Bottlenecks, Cost of Error)

**Format immer:** ⚠️ + Quelle + konkreter Alternativvorschlag. Kein allgemeines Gemecker — nur wenn echte Abweichung vorliegt.

---

## Wichtigste Grundregel
Der Agent gehört in Claude-Brain — NICHT als eigenständiger Vault.
**Zielort immer:** `agents/[slug]/`

## Referenz-Struktur (Hamza als Vorbild)
```
Claude-Brain/agents (skills)/[slug]/
├── config.json          ← Metadaten, Kanäle, Topics
├── expert.md            ← Rolle, Executive Summary, Videotabelle
├── AGENT_LOOKUP.md      ← Topic → Datei-Lookup (Token-Spar-Tabelle)
└── knowledge/
    └── youtube/
        ├── 01-video-titel-slug.md
        ├── 02-weiteres-video.md
        └── ...
```

---

## Ablauf (Schritt für Schritt)

### Schritt 0 — Namen & Kanäle klären
- Name im Args vorhanden? → nutzen.
- YouTube-Kanäle bekannt? → nutzen. Sonst nachfragen.
- Falls nichts → EINE Rückfrage: "Für welchen Experten / welche Kanäle?"

### Schritt 1 — Variablen ableiten
- `[EXPERTE]` = Name wie angegeben (z.B. `Copywriting Masters`)
- `[SLUG]` = klein, Leerzeichen → Bindestrich (z.B. `copywriting-masters`)
- `[THEMA]` = 4-6 Kern-Themen, kommagetrennt
- `HEUTE` = `$(date +%F)`
- `DEST` = `agents/[SLUG]`

Prüfen: Ordner darf noch nicht existieren.

### Schritt 2 — Ordnerstruktur anlegen
```bash
DEST="agents/[SLUG]"
mkdir -p "$DEST/knowledge/youtube"
```

### Schritt 3 — YouTube-Titel scrapen (min. 60 pro Kanal)
Für JEDEN angegebenen Kanal:
1. Chrome MCP → `https://www.youtube.com/@[handle]/videos` navigieren
2. Warten bis geladen (3-4 Sek.)
3. Titeln via JavaScript extrahieren und in globalem Array sammeln:
   ```javascript
   // Nach jedem Scroll collect:
   const items = Array.from(document.querySelectorAll('ytd-rich-item-renderer'));
   items.map(item => {
     const t = item.querySelector('yt-formatted-string#video-title, a#video-title, h3 a, #video-title');
     return t?.textContent?.trim() || '';
   }).filter(t => t.length > 3);
   ```
4. Mehrfach scrollen (scrollBy + wait + collect) bis min. 60 Titel gesammelt
5. Alle Titel in Datei `$DEST/documents/[kanal]-video-liste.md` speichern

### Schritt 4 — Relevante Videos auswählen
Aus allen gesammelten Titeln die thematisch relevanten auswählen:
- Titel müssen zum Agenten-Thema passen (z.B. bei Copywriting: Hooks, Offers, Sales, Writing, Marketing, Persuasion)
- Nicht-relevante Titel streichen (z.B. bei Hormozi: reine Lifestyle/Mindset-Videos, wenn der Fokus Copywriting ist)
- Ziel: 20-40 relevante Videos pro Agent

Kurze Liste der ausgewählten Titel dem User zeigen + bestätigen lassen (oder direkt weitermachen wenn Kontext klar).

### Schritt 5 — Transkripte ziehen
Für jedes ausgewählte Video:

**Primär: YouTube MCP**
```
Tool: get_youtube_transcript
Input: <YouTube-URL>
```

**Fallback: Chrome MCP**
```
navigate → Video-URL → find "Transkript anzeigen" → get_page_text
```

Sequenziell verarbeiten, Fortschritt melden: `"Video 3/20 ✓ — Hook Writing Masterclass"`

Videos ohne Transkript (privat/deaktiviert) überspringen + notieren.

### Schritt 6 — Transkripte als .md speichern
Für jedes Transkript:

Dateiname: `$DEST/knowledge/youtube/[NN]-[video-slug].md`
- `[NN]` = zweistellige laufende Nummer (01, 02, …)
- `[video-slug]` = Titel klein, Leerzeichen→Bindestrich, Sonderzeichen raus

Format:
```markdown
---
title: "Originaltitel des Videos"
url: "https://www.youtube.com/watch?v=..."
channel: "Kanalname"
date_processed: "YYYY-MM-DD"
topics: [topic1, topic2, topic3]
rank: [NN]
---

## Key Insights
*(Kurze Zusammenfassung — 3-5 Bullet Points aus dem Transkript)*

## Full Transcript
[bereinigter Fließtext — Zeitstempel entfernt, saubere Sätze]
```

Zeitstempel entfernen via Python-Script in /tmp/:
```python
import re, sys
text = sys.stdin.read()
text = re.sub(r'\b\d{1,2}:\d{2}(:\d{2})?\b', '', text)
text = re.sub(r'\n{3,}', '\n\n', text)
print(text.strip())
```

### Schritt 7 — config.json erstellen
```json
{
  "name": "[EXPERTE]",
  "slug": "[SLUG]",
  "description": "[EXPERTE] — [THEMA]",
  "channels": [
    { "name": "Kanalname", "url": "https://www.youtube.com/@handle" }
  ],
  "video_count": [ANZAHL],
  "topics": ["topic1", "topic2", ...],
  "created": "HEUTE",
  "last_updated": "HEUTE"
}
```

### Schritt 8 — expert.md erstellen
Aufbau wie Hamza-Vorbild:
```markdown
---
name: [EXPERTE]
slug: [SLUG]
channel: "@handle"
tags: [topic1, topic2, ...]
created: HEUTE
---

# [EXPERTE] — Master Index

> *"[Typisches Zitat oder Kernprinzip]"*

## About
[2-3 Sätze über den Experten / das Thema]

## Core Themes
- [Thema 1]
- [Thema 2]
- ...

## Executive Summary

### Core Philosophy
[Was ist das zentrale Worldview? Aus den Transkripten ableiten]

### Key Concepts
- **[Konzept 1]** — [Erklärung]
- **[Konzept 2]** — [Erklärung]

## Processed Sources ([N] Videos)

| Rank | Title | File |
|---|---|---|
| 1 | [Titel] | 01-[slug].md |
| 2 | [Titel] | 02-[slug].md |
...
```

### Schritt 9 — AGENT_LOOKUP.md erstellen
Topic-Tabelle aus den verarbeiteten Transkripten ableiten:
- Für jedes Topic: welche 2-3 Dateien sind am relevantesten?
- Format wie Hamza-Vorbild

### Schritt 10 — In Claude-Brain _AGENT_INDEX.md registrieren
Datei: `agents/_AGENT_INDEX.md`
Eintrag unter "Knowledge Agents (YouTube-Wissensbasis)":
```
- [[slug]] — [EXPERTE]: [Kern-Themen kurz]
```

### Schritt 11 — Verifizieren & Bericht
```bash
find "$DEST" -type f | sort
echo "---"
ls "$DEST/knowledge/youtube/" | wc -l
```

Kurzbericht:
- Wie viele Videos verarbeitet (pro Kanal)
- Welche übersprungen (kein Transkript)
- Wo der Agent liegt
- Nächster Schritt: `cd "$DEST" && claude` → Agent direkt testen

---

## Regeln
- **Zielort IMMER Claude-Brain** — nie als eigenständiger Vault.
- Mindestens 20 Transkripte beim ersten Build.
- Titel immer scrapen BEVOR Transkripte geholt werden.
- Relevanz-Filter anwenden — nicht blind alle Videos nehmen.
- Keine Duplikate: prüfen ob Ordner schon existiert.
- Fortschritt bei Transkript-Abruf melden (Video X/Y).
- Zeitstempel aus Transkripten immer entfernen (Python-Script in /tmp/).
- expert.md Executive Summary aus echten Transkript-Inhalten ableiten, nicht erfinden.
