# AGENT_LOOKUP — Security Audit

## Purpose
Welche Prüfung für welches Problem?

## Agent Instructions
1. Symptom / Kontext erkennen
2. Passenden Fokus aus der Tabelle wählen
3. Skill ausführen: `~/.claude/skills/security-audit/SKILL.md`

## Symptom → Fokus

| Symptom | Fokus |
|---|---|
| „Always allow" oft geklickt | `settings.local.json` — Secrets in Bash-Commands |
| Neuer MCP installiert | MCP-Inventar + destruktive Tools |
| Token rotiert | Git-Remotes, `.env`, `docker-compose.yml`, MCP-Headers |
| Scraper / Transkript-Workflow | Prompt-Injection-Risiko + Tool-Trennung |
| Backup / Vault-Sync | Hook-Redaction prüfen |
| Allgemeiner Check | Alle 7 Pflicht-Fragen durchlaufen |

## Prioritäten
- **P0** — Live-Secret on-disk / RCE-Allow
- **P1** — Destruktives Tool ohne Guardrail / zu breiter Read
- **P2** — Logging-Lücke / fehlende Deny-Regel
