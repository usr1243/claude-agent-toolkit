# 🤖 Claude Agent Toolkit

**Eine Sammlung selbstgebauter KI-Agenten & Skills für Claude Code — inklusive mehrschichtiger Orchestrierung, bei der ein Agent weitere Sub-Agenten parallel steuert.**
_A collection of self-built AI agents & skills for Claude Code — including multi-layer orchestration where one agent coordinates a swarm of sub-agents in parallel._

![Multi-Agent Orchestration](assets/cover.svg)

---

## 🇩🇪 Worum geht's?

Das sind **10 KI-Agenten**, die ich für [Claude Code](https://claude.com/claude-code) gebaut habe — vom einfachen Text-Skill bis zu **mehrschichtigen Systemen, in denen ein Orchestrator-Agent mehrere spezialisierte Sub-Agenten gleichzeitig loslässt** und deren Ergebnisse zusammenführt.

Das Spannende ist die **Architektur**: Statt einem einzigen Agenten, der alles versucht, koordiniert ein Orchestrator ein Team von Spezialisten, die parallel und token-effizient arbeiten. Genau dieses Muster zeige ich hier.

> ℹ️ Dies ist die **kuratierte, veröffentlichbare Fassung**: Die eigentlichen Wissensbasen mancher Agenten (z. B. gesammelte Fachinhalte) und private Daten sind bewusst **nicht** enthalten — gezeigt wird die Architektur und Logik, nicht das proprietäre Wissen.

## 🇬🇧 What is this?

These are **10 AI agents** I built for [Claude Code](https://claude.com/claude-code) — from a simple text skill to **multi-layer systems where an orchestrator agent fans out to several specialised sub-agents at once** and merges their results.

The interesting part is the **architecture**: instead of one agent trying to do everything, an orchestrator coordinates a team of specialists working in parallel and token-efficiently. That pattern is what this repo showcases.

> ℹ️ This is the **curated, publishable version**: the actual knowledge bases of some agents and any private data are deliberately **excluded** — what's shown is the architecture and logic, not the proprietary knowledge.

---

## 🧠 Das Kernmuster: mehrschichtige Orchestrierung / The core pattern: multi-layer orchestration

### 1) `coaches` — Orchestrator mit parallelen Sub-Agenten

Ein Befehl (`/coaches`) startet **drei Spezial-Agenten gleichzeitig**. Jeder beantwortet dieselbe Frage unabhängig — und jeder lädt dabei **nur** sein eigenes Wissen (nicht alles), was Tokens spart und die Antworten fokussiert hält.
_One command spawns three specialist agents in parallel. Each answers independently and loads only its own knowledge, saving tokens and keeping answers focused._

```mermaid
flowchart TD
    U["User: /coaches Frage"] --> O["Orchestrator-Agent"]
    O -->|parallel| H["Sub-Agent: Hamza<br/>(Disziplin/Fitness)"]
    O -->|parallel| M["Sub-Agent: Marcus<br/>(Business/Sales)"]
    O -->|parallel| N["Sub-Agent: Nero<br/>(Mindset)"]
    H --> HK["liest NUR eigene<br/>Wissensbasis"]
    M --> MK["liest NUR eigene<br/>Wissensbasis"]
    N --> NK["liest NUR eigene<br/>Wissensbasis"]
    HK --> R["3 unabhängige Perspektiven<br/>zusammengeführt"]
    MK --> R
    NK --> R
```

### 2) `deep-debug` — Fan-out über 5 Phasen

Ein noch stärkeres Beispiel: Fehlersuche als Schwarm. Erst kartografiert **ein** Agent den Code, dann analysiert ein **Schwarm** parallel je einen Aspekt, dann behebt ein **zweiter Schwarm** die Bugs (ein Agent pro Bug). Jeder Agent liest nur die für ihn relevanten Zeilen — maximale Parallelität, minimale Tokens.
_An even stronger example: debugging as a swarm. One agent maps the code, a swarm analyses one aspect each in parallel, then a second swarm fixes the bugs (one agent per bug). Each agent reads only its relevant lines._

```mermaid
flowchart TD
    U["Bug-Report"] --> P1["Phase 1 · Kartograph-Agent<br/>erstellt Code-Map"]
    P1 --> P2["Phase 2 · Analyse-Schwarm (parallel)"]
    P2 --> A1["code-logic"]
    P2 --> A2["data-flow"]
    P2 --> A3["edge-cases"]
    P2 --> A4["ui-visual"]
    P2 --> A5["test-runner"]
    A1 --> RPT["Phase 3 · Bug-Report<br/>dedupliziert & sortiert"]
    A2 --> RPT
    A3 --> RPT
    A4 --> RPT
    A5 --> RPT
    RPT --> P4["Phase 4 · Fix-Schwarm<br/>1 Agent pro Bug (parallel)"]
    P4 --> V["Phase 5 · Verifikation"]
```

Die vollständige Logik steht in [`orchestrators/deep-debug/SKILL.md`](orchestrators/deep-debug/SKILL.md) und [`orchestrators/coaches/SKILL.md`](orchestrators/coaches/SKILL.md).

---

## 📂 Die 10 Agenten / The 10 agents

### Orchestrators (mehrschichtig / multi-layer)
| Agent | Was er macht / What it does |
|---|---|
| [`coaches`](orchestrators/coaches) | Startet 3 Wissens-Coaches parallel, sammelt 3 Perspektiven / spawns 3 knowledge coaches in parallel |
| [`deep-debug`](orchestrators/deep-debug) | 5-Phasen-Fehlersuche mit Analyse- & Fix-Schwarm / 5-phase debugging with analysis & fix swarms |

### Knowledge-Agenten (Lookup-Muster / lookup pattern)
| Agent | Was er macht / What it does |
|---|---|
| [`seo`](knowledge-agents/seo) | SEO-Spezialist; lädt via `AGENT_LOOKUP.md` nur die relevanten Wissensdateien / SEO specialist with targeted knowledge lookup |
| [`debug-agent`](knowledge-agents/debug-agent) | Backend-/Systems-Wissen (TCP, I/O, Transaktionen), destilliert in `PRINCIPLES.md` / distilled systems knowledge |
| [`bewerbung`](knowledge-agents/bewerbung) | Schweizer Bewerbungs-Assistent: Job-Suche → Match → CV + Anschreiben / Swiss job-application assistant |

### Utility-Skills
| Agent | Was er macht / What it does |
|---|---|
| [`agent-generator`](utility-skills/agent-generator) | Meta-Skill: baut neue Wissens-Agenten (die „Agenten-Fabrik") / meta-skill that builds new agents |
| [`prompt-improver`](utility-skills/prompt-improver) | Verbessert Prompts in 6 Dimensionen, kalibriert aufs Modell / improves prompts across 6 dimensions |
| [`humanizer`](utility-skills/humanizer) | Entfernt typische KI-Schreibmuster aus Texten / removes AI writing patterns |
| [`security-audit`](utility-skills/security-audit) | Read-only Red-Team-Audit des KI-Setups (Prompt Injection, Secret-Leaks) / read-only red-team audit |

---

## 🗂️ Aufbau eines Agenten / Anatomy of an agent
Jeder Agent folgt demselben schlanken Muster / each agent follows the same lean pattern:
- **`config.json`** — Metadaten & Trigger / metadata & triggers
- **`expert.md`** — Rolle, Prinzipien, Vorgehen / role, principles, method
- **`AGENT_LOOKUP.md`** — Karte „welche Frage → welche Wissensdatei" (token-effizientes Laden) / a map from question → knowledge file (token-efficient loading)
- **`SKILL.md`** — die ausführbare Logik / the executable logic

## Tech
`Claude Code` · `Claude Agent SDK` · `Multi-Agent Orchestration` · `Anthropic API`
