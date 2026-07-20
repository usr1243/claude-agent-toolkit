# 🤖 Claude Agent Toolkit

**Fünf selbstgebaute KI-Agenten für Claude Code — jeder hier im Detail erklärt: was er macht und wie er aufgebaut ist. Vom mehrschichtigen Orchestrator bis zum sandboxed Security-Scanner.**
_Five self-built AI agents for Claude Code — each explained in detail here: what it does and how it's built. From multi-layer orchestrators to a sandboxed security scanner._

![Multi-Agent Orchestration](assets/cover.svg)

> ℹ️ **Kuratierte Fassung:** Gezeigt werden Aufbau und Logik der Agenten. Die gesammelten **Wissensbasen** (z. B. Fachinhalte) und **private Daten** sind bewusst nicht enthalten. / **Curated version:** architecture and logic are shown; the collected knowledge bases and private data are deliberately excluded.

Jeder Agent besteht aus vier schlanken Bausteinen / each agent is made of four lean building blocks:
`config.json` (Metadaten & Trigger) · `expert.md` (Rolle, Prinzipien, Methode) · `AGENT_LOOKUP.md` (Karte „Frage → Wissensdatei" für token-effizientes Laden) · `SKILL.md` (die ausführbare Logik).

---

## 1. `coaches` — Orchestrator mit parallelen Sub-Agenten

**Was er macht:** Ein Befehl (`/coaches`) beantwortet eine Frage aus **drei Experten-Perspektiven gleichzeitig**.
**Wie er aufgebaut ist:** Der Orchestrator startet über das Agent-Tool **drei Sub-Agenten in einer einzigen Nachricht — also echt parallel**. Jeder Coach ist an ein eigenes Wissensverzeichnis gebunden und liest über seine `AGENT_LOOKUP.md` **nur die 2–3 relevanten Dateien** zur Frage (nicht die ganze Wissensbasis → spart Tokens, hält Antworten fokussiert). Jeder Coach hat eine harte Regel: **nur aus dem eigenen Wissen antworten, nichts erfinden.** Am Ende führt der Orchestrator die drei Antworten zusammen.

_One command answers a question from three expert perspectives at once. The orchestrator spawns three sub-agents in a single message (truly parallel); each reads only the 2–3 relevant knowledge files via its lookup map, answers strictly from its own knowledge, and the orchestrator merges the results._

```mermaid
flowchart TD
    U["/coaches Frage"] --> O["Orchestrator"]
    O -->|parallel| A["Coach A"]
    O -->|parallel| B["Coach B"]
    O -->|parallel| C["Coach C"]
    A --> AK["liest NUR eigene<br/>Wissensdateien"]
    B --> BK["liest NUR eigene<br/>Wissensdateien"]
    C --> CK["liest NUR eigene<br/>Wissensdateien"]
    AK --> R["3 Perspektiven zusammengeführt"]
    BK --> R
    CK --> R
```

## 2. `deep-debug` — Fehlersuche als Schwarm (5 Phasen)

**Was er macht:** Findet und behebt Bugs in einem Projekt — token-effizient über einen ganzen Schwarm von Agenten statt eines einzelnen.
**Wie er aufgebaut ist — 5 Phasen:**
1. **Kartograph** (1 Agent) erstellt eine *Code-Map*: markiert pro Datei exakte Zeilenbereiche nach Kategorie (async, null-risk, state, logic, input, ui).
2. **Analyse-Schwarm** (bis zu 5 Agenten **parallel**): `code-logic`, `data-flow`, `edge-cases`, `ui-visual`, `test-runner`. Jeder liest **nur seine gemappten Zeilen** (via `sed`), nie ganze Dateien.
3. **Report:** alle Funde dedupliziert und nach Schwere sortiert (Crash > falsches Verhalten > Edge-Case > visuell).
4. **Fix-Schwarm:** **ein Agent pro Bug, alle parallel** — jeder behebt genau einen Bug, minimaler Eingriff.
5. **Verifikation:** erneuter Scan der geänderten Stellen — behoben? neue Bugs eingeführt?

_Finds and fixes bugs via a swarm: a cartographer maps the code, a parallel analysis swarm inspects one aspect each (reading only its mapped lines), a deduped report is produced, then a fix swarm repairs the bugs one agent per bug, followed by a verification pass._

```mermaid
flowchart TD
    U["Bug-Report"] --> P1["Phase 1 · Kartograph<br/>Code-Map"]
    P1 --> P2["Phase 2 · Analyse-Schwarm (parallel)"]
    P2 --> A1["code-logic"]
    P2 --> A2["data-flow"]
    P2 --> A3["edge-cases"]
    P2 --> A4["ui-visual"]
    P2 --> A5["test-runner"]
    A1 --> RPT["Phase 3 · Report<br/>dedupliziert & sortiert"]
    A2 --> RPT
    A3 --> RPT
    A4 --> RPT
    A5 --> RPT
    RPT --> P4["Phase 4 · Fix-Schwarm<br/>1 Agent pro Bug"]
    P4 --> V["Phase 5 · Verifikation"]
```

## 3. `bewerbung` — Schweizer Job- & Bewerbungs-Assistent

**Was er macht:** Deckt den **kompletten Bewerbungs-Workflow** ab — Profil erfassen → Stellen suchen → begründet vorschlagen → recherchieren → maßgeschneiderten CV + Anschreiben erstellen → Bewerbungen tracken.
**Wie er aufgebaut ist:**
- **Persistentes Profil:** wird einmal per strukturiertem Interview (Kontakt, Werdegang, Skills, **Stärken-Beweise**, ehrlich benannte Schwächen mit Gegenargument, **Schreibstil-Probe**) erfasst und wiederverwendet.
- **Live-Jobsuche** über angebundene Tools (JobSpy für LinkedIn/Indeed/Glassdoor, TheirStack für 207 Mio. Stellen), inkl. geführtem MCP-Setup und regionalen Quellen (CH/DACH, EU, USA mit Visa-Sponsoring-Filter).
- **Recherche vor dem Schreiben:** Branchenstandard + Firma + Inserat-Keywords, optional tiefe Perplexity-Recherche (immer erst mit Kosten-Hinweis).
- **Region-spezifische Dokumente:** CH-CV, US-Style-Resume, Europass … je nach Zielland; **verkettet andere Skills** (`mein-schreibstil` für die persönliche Stimme, `humanizer` gegen KI-Sprache, `docx` für Word-Export).
- **Leitplanken:** Wahrheitspflicht (nichts erfinden), Datenschutz (Profil bleibt lokal), kein Auto-Absenden.

_Covers the entire job-application workflow for the Swiss market: a persistent profile captured once, live job search via connected tools, pre-writing research, region-specific CV + cover letter (chaining other skills for personal voice, de-AI-ing and Word export), plus application tracking — with strict truthfulness and no auto-sending._

> Dieser Agent wurde als eigenständiger Skill auch an einen Nutzer verkauft. / This agent was also sold as a standalone skill.

## 4. `prompt-improver` — verbessert Prompts, kalibriert aufs Modell

**Was er macht:** Nimmt einen rohen Prompt und gibt eine **optimierte Version** zurück (führt sie nicht aus).
**Wie er aufgebaut ist — als Orchestrator mit Weichen:**
1. **Typ-Erkennung:** Ist es ein **Video-KI-Prompt** (Veo, Sora, Kling …)? → delegiert an den spezialisierten `video-prompt`-Skill.
2. **Modell-Erkennung:** erkennt das aktive Claude-Modell (Sonnet 5 / Opus 4.8 / Fable 5) und lädt dessen Profil.
3. **Kosten-Gate (nur bei Fable):** prüft anhand von 4 Kriterien, ob die teure Modell-Klasse überhaupt gerechtfertigt ist — sonst empfiehlt er ein günstigeres Modell und stoppt.
4. **Unknowns-Reflexion:** findet blinde Flecken (was ist unentschieden? was wird stillschweigend vorausgesetzt?) und stellt gezielte Rückfragen.
5. **Verbesserung** in 6 Dimensionen (Kontext, Ton, Hintergrund, Struktur, Beispiele, Output-Format) — **kalibriert auf das erkannte Modell**.

_Takes a raw prompt and returns an optimised version (without running it): it routes video prompts to a specialised skill, detects the active Claude model, applies a cost gate for the expensive tier, surfaces blind spots, then improves the prompt across 6 dimensions calibrated to that model._

## Tech
