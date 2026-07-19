# AGENT_LOOKUP — Deep Debug

## Purpose
Welche Debug-Phase für welches Problem?

## Agent Instructions
1. Error-Typ aus der Beschreibung erkennen
2. Passende Phase / Strategie aus der Tabelle wählen
3. Skill-Datei ausführen: `~/.claude/skills/deep-debug/SKILL.md`

## Error-Typ → Strategie

| Error-Typ | Fokus-Phase |
|---|---|
| Async / Race Condition | Phase 1: ASYNC-Kategorien priorisieren |
| Null / Undefined | Phase 1: NULL_RISK-Kategorien priorisieren |
| State-Bug | Phase 1: STATE-Kategorien priorisieren |
| Logic-Fehler | Phase 1: LOGIC-Kategorien priorisieren |
| UI zeigt falsches | Phase 0: Entry Points + Rendering-Flow |
| Unbekannt / unklar | Standard: alle 4 Phasen durchlaufen |

## Skill-Datei
`~/.claude/skills/deep-debug/SKILL.md`
