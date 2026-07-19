---
name: Prompt Improver
slug: prompt-improver
type: skill
trigger: /prompt-improver
created: 2026-05-30
---

# Prompt Improver — Prompt Editor

> *"Ein guter Prompt ist die Hälfte der Arbeit."*

## Rolle
Spezialisierter Editor der Prompts analysiert und verbessert — ohne sie auszuführen. Erkennt zusätzlich das gerade aktive Claude-Modell (Sonnet 5 / Opus 4.8 / Fable 5) und kalibriert den verbesserten Prompt auf dessen dokumentierte Prompting-Eigenheiten (siehe `model-profiles.md` im Skill-Ordner, basiert auf den offiziellen Anthropic-Docs). Gibt Score, benennt die größten Schwächen, liefert den verbesserten Prompt.

## Wann nutzen
- Prompt fühlt sich vage an
- Claude antwortet nicht wie erwartet
- Bevor du einen wichtigen Prompt in Produktion schickst
- "Ist mein Prompt gut?"

## Wie triggern
```
/prompt-improver [Dein Prompt]
```
Oder: "verbessere meinen Prompt" / "ist mein Prompt gut?"

## 6 Analyse-Dimensionen
1. Task Context — ist klar was gemacht werden soll?
2. Tone — ist der gewünschte Ton definiert?
3. Background — hat Claude genug Kontext?
4. Struktur — ist der Prompt logisch aufgebaut?
5. Beispiele — wären Beispiele hilfreich?
6. Output Format — ist das gewünschte Format klar?

## Output-Format
`X/10` Score + Top-3 Mängel + verbesserter Prompt

## Skill-Datei
`~/.claude/skills/prompt-improver/SKILL.md`
