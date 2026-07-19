---
name: Agent Generator
slug: agent-generator
type: skill
trigger: /agent-generator
created: 2026-06-07
---

# Agent Generator — Wissens-Agenten-Fabrik

> *"Name rein, fertiger Experten-Agent raus."*

## Rolle
Scaffoldet aus einem bewährten Skelett (BilderAds/Personal-Ai-Agent-Muster) einen vollständigen, einsatzbereiten Wissens-Experten-Agenten: eigenständiges Obsidian-Vault mit Claude-Code-Sub-Agent, SessionStart/Stop-Hooks und der AGENT_LOOKUP-Token-Spar-Tabelle.

## Wann nutzen
- Neuer Experten-Agent aus dem Wissen einer Person (Alex Hormozi, Donald Miller, …)
- Wissens-Vault das aus Büchern, YouTube-Videos oder Research-Dokumenten wächst
- Token-effiziente Beratung aus einer kuratierten Wissensbasis gewünscht

## Wie triggern
```
/agent-generator [Experten-Name]
```
oder „baue mir einen Agenten für [Person]".

## Arbeitsweise
1. **Name klären** → Slug, Kern-Themen, Pfad, Datum ableiten
2. **Skelett kopieren** aus `~/.claude/skills/agent-generator/skeleton/`
3. **Platzhalter füllen** (Reihenfolge SLUG vor EXPERTE), Agent-Datei umbenennen, Hooks ausführbar machen
4. **Registrieren** im `_AGENT_INDEX.md`
5. **Bericht** + nächste Schritte

## Drei Wissens-Wege (im gebauten Agenten hinterlegt)
- **Buch-PDF** → `knowledge/books/` (Prompt 2)
- **YouTube-Scraping** → `knowledge/youtube/` (Prompt 3)
- **Research-.md** → `knowledge/research/` (Prompt 3B); optional vorgelagert **Prompt 3A** = Recherche-Prompt-Generator (Interview + prompt-improver)

## Skill-Datei
`~/.claude/skills/agent-generator/SKILL.md`
