# AGENT_LOOKUP — Bewerbung

## Purpose
Welche Phase für welche Absicht?

## Agent Instructions
1. Absicht erkennen
2. Passende Phase wählen
3. Skill-Datei ausführen: `~/.claude/skills/bewerbung/SKILL.md`

## Absicht → Phase

| Absicht | Phase / Aktion |
|---|---|
| Erstnutzung / Profil anlegen | Phase 0 — Interview, speichern in profil/profil.md |
| Profil ändern | Phase 0 — profil.md aktualisieren |
| Jobs suchen | Phase 1 — WebSearch CH-Boards |
| Stelle bewerten / Vorschläge | Phase 2 — Match-Score + Lücken |
| CV + Anschreiben erstellen | Phase 3 — Dokumente, DE/EN, CH-Standard |
| Word-Datei (.docx) | Phase 3 — Skill anthropic-skills:docx nutzen |
| E-Mail Entwurf erstellen | Phase 3 Schritt 7 — Gmail MCP prüfen → create_draft oder Textblock |
| Gmail verbunden? | Phase 3 Schritt 7a — list_labels als Probe, dann create_draft |
| Bewerbung per Mail schicken | Phase 3 Schritt 7 — Entwurf in Gmail oder Textblock zum Kopieren |
| Bewerbungsübersicht / Status | Phase 4 — profil/bewerbungen.md |

## Vorlagen
`~/.claude/skills/bewerbung/templates/` (profil-vorlage, cv-ch, anschreiben)

## Skill-Datei
`~/.claude/skills/bewerbung/SKILL.md`
