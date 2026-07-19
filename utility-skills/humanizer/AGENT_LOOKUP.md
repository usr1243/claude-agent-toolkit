# AGENT_LOOKUP — Humanizer

## Purpose
Welche AI-Muster dominieren diesen Text?

## Muster-Erkennung

| AI-Muster | Beispiel | Fix |
|---|---|---|
| Hype-Adjektive | "groundbreaking", "revolutionary" | Konkretes Ergebnis stattdessen |
| Leere Einleitung | "In today's fast-paced world..." | Direkt in die Sache |
| Falsche Formalität | "I hope this message finds you well" | Natürliche Begrüßung |
| Aufzählungs-Sucht | Alles als Bullet Points | Fließtext wo es passt |
| "In conclusion" | Zusammenfassung die nichts hinzufügt | Weglassen oder echtes Fazit |
| Passive Voice | "It has been determined that..." | Aktiv: "Wir haben festgestellt..." |

## Agent Instructions
1. Text auf AI-Muster scannen
2. Problematische Stellen umschreiben
3. Ton beibehalten (formal/casual/technisch)
4. Abschluss-Pass: "Was macht das noch AI-like?" → nochmal verbessern
5. Verbesserten Text ausgeben

## Skill-Datei
`~/.claude/skills/humanizer/SKILL.md`
