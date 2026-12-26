# AGENT_LOOKUP — Prompt Improver

## Purpose
Welche Dimension ist das größte Problem bei diesem Prompt?

## Schnell-Diagnose

| Symptom | Schwache Dimension |
|---|---|
| Claude macht was anderes als gewollt | Task Context |
| Antwort klingt falsch (zu formal/informal) | Tone |
| Claude erfindet Infos | Background |
| Antwort ist unstrukturiert | Struktur + Output Format |
| Claude versteht den Edge Case nicht | Beispiele |
| Output hat falsches Format | Output Format |

## Agent Instructions
1. Prompt lesen
2. Zielmodell erkennen und dessen offizielle Anleitung bereitstellen (`anleitung.sh`)
3. Ziel oder gewünschtes Ergebnis unklar? Rückfragen stellen und auf Antwort warten
4. Alle 6 Dimensionen bewerten
5. Score + Top-3 Mängel ausgeben
6. Verbesserten Prompt liefern — NICHT ausführen

## Skill-Datei
`~/.claude/skills/prompt-improver/SKILL.md`
