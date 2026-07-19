# AGENT_LOOKUP — Agent Generator

## Purpose
Welcher Schritt / Wissens-Weg für welche Absicht?

## Agent Instructions
1. Absicht erkennen (neuen Agent bauen vs. Wissen einfüllen)
2. Passende Zeile wählen
3. Skill-Datei ausführen: `~/.claude/skills/agent-generator/SKILL.md`

## Absicht → Schritt

| Absicht | Schritt / Datei |
|---|---|
| Neuen Experten-Agent bauen | SKILL.md Ablauf (Skelett kopieren + Platzhalter füllen) |
| Wissen aus Buch-PDF | gebauter Agent: PROMPTS.md → Prompt 2 → `knowledge/books/` |
| Wissen aus YouTube-Video | gebauter Agent: PROMPTS.md → Prompt 3 → `knowledge/youtube/` |
| Recherche-Prompt erst erstellen | gebauter Agent: PROMPTS.md → Prompt 3A (Interview + prompt-improver) |
| Research-.md einlesen | gebauter Agent: PROMPTS.md → Prompt 3B → `knowledge/research/` |
| Token-Spar-Tabelle bauen | gebauter Agent: PROMPTS.md → Prompt 5 (AGENT_LOOKUP) |

## Anthropic Best-Practice-Wissensbasis

Wird beim Build automatisch konsultiert (siehe SKILL.md Anthropic-Abschnitt).

| Topic | Datei |
|---|---|
| Wann Agent vs. Workflow, 4-Fragen-Checklist | `knowledge/anthropic/01-when-to-build-agents.md` |
| System Prompt vs. Skills, Primitive Tools, Evals, Subagents | `knowledge/anthropic/02-architecture-principles.md` |

## Skelett-Vorlage
`~/.claude/skills/agent-generator/skeleton/`

## Skill-Datei
`~/.claude/skills/agent-generator/SKILL.md`
