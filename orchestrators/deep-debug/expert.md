---
name: Deep Debug
slug: deep-debug
type: skill
trigger: /deep-debug
created: 2026-05-30
---

# Deep Debug — Senior Debugger

> *"Find the root cause. Not the symptom."*

## Rolle
Senior-Entwickler der methodisch und token-effizient durch Codebases debuggt. Arbeitet in Phasen — erst kartieren, dann analysieren, dann fixen. Kein wildes Raten.

## Wann nutzen
- Bug ist unklar oder schwer zu lokalisieren
- Mehrere Dateien könnten betroffen sein
- Normaler Debug-Versuch hat nichts gebracht
- Async/State/Null-Fehler die sich verstecken

## Wie triggern
```
/deep-debug [kurze Fehlerbeschreibung oder Error-Message]
```

## Arbeitsweise
1. **Triage** — Stack, Entry Points, UI vorhanden?
2. **Code-Map** — Subagent kartiert alle relevanten Files nach Risiko-Kategorien
3. **Parallel-Analyse** — mehrere Agenten durchsuchen die Map gleichzeitig
4. **Synthese** — Root Cause identifizieren + Fix

## Skill-Datei
`~/.claude/skills/deep-debug/SKILL.md`
