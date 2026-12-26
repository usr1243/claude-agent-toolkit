# 🤖 Claude Agent Toolkit

**Fünf selbstgebaute KI-Agenten für Claude Code. Jeder löst ein konkretes Alltagsproblem — dieser Text erklärt zuerst *welches*, dann *wie* der Agent es löst, und erst danach wird es technisch.**
_Five self-built AI agents for Claude Code. Each solves a concrete everyday problem — this text explains first *which* problem, then *how* the agent solves it, and only then gets technical._

![Multi-Agent Orchestration](assets/cover.svg)

> 👉 **Für eilige Leser:** Pro Agent reichen die zwei fett gedruckten Absätze **Das Problem** und **Die Lösung**. Den Rest (**Wie er aufgebaut ist**) nur lesen, wenn dich die Technik interessiert.
> _In a hurry? The two bold paragraphs **Das Problem / The problem** and **Die Lösung / The solution** per agent are enough. Skip the rest unless the engineering interests you._

> ℹ️ **Kuratierte Fassung:** Gezeigt werden Aufbau und Logik der Agenten. Die gesammelten **Wissensbasen** (z. B. Fachinhalte) und **private Daten** sind bewusst nicht enthalten. / **Curated version:** architecture and logic are shown; the collected knowledge bases and private data are deliberately excluded.

Jeder Agent besteht aus vier schlanken Bausteinen / each agent is made of four lean building blocks:
`config.json` (Metadaten & Trigger) · `expert.md` (Rolle, Prinzipien, Methode) · `AGENT_LOOKUP.md` (Karte „Frage → Wissensdatei" für token-effizientes Laden) · `SKILL.md` (die ausführbare Logik).

---

## 1. `coaches` — Orchestrator mit parallelen Sub-Agenten

**Das Problem:** Vor einer wichtigen Entscheidung fragt man am besten mehrere erfahrene Leute — eine Person fürs Geschäftliche, eine für Disziplin und Durchhalten, eine fürs Mentale. Die hat man selten alle gleichzeitig an der Hand, und jede einzeln zu fragen dauert Tage. Eine normale KI-Antwort ist dagegen ein einziger, glattgebügelter Standpunkt — genau die Reibung zwischen verschiedenen Blickwinkeln, die eine Entscheidung erst tragfähig macht, fehlt.
_Before an important decision you'd ideally ask several experienced people — one for business, one for discipline, one for mindset. You rarely have them all at once, and asking each separately takes days. A normal AI answer, meanwhile, is a single smoothed-over opinion — missing exactly the friction between viewpoints that makes a decision solid._

**Die Lösung:** Ein Befehl (`/coaches`) beantwortet dieselbe Frage in einem Durchgang aus **drei getrennten Experten-Perspektiven** — jede mit eigener Denkweise und eigenem Erfahrungsschatz. Man bekommt die Diskussion, nicht nur das Fazit.
_One command answers the same question in a single pass from three separate expert perspectives, each with its own way of thinking. You get the debate, not just the conclusion._

**Wie er aufgebaut ist:** Der Orchestrator startet über das Agent-Tool **drei Sub-Agenten in einer einzigen Nachricht — also echt parallel**. Jeder Coach ist an ein eigenes Wissensverzeichnis gebunden und liest über seine `AGENT_LOOKUP.md` **nur die 2–3 relevanten Dateien** zur Frage (nicht die ganze Wissensbasis → spart Tokens, hält Antworten fokussiert). Jeder Coach hat eine harte Regel: **nur aus dem eigenen Wissen antworten, nichts erfinden.** Am Ende führt der Orchestrator die drei Antworten zusammen.

_The orchestrator spawns three sub-agents in a single message (truly parallel); each reads only the 2–3 relevant knowledge files via its lookup map, answers strictly from its own knowledge, and the orchestrator merges the results._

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

**Das Problem:** Manche Programmierfehler verstecken sich — sie tauchen nur manchmal auf, oder an einer ganz anderen Stelle als dort, wo es sichtbar kracht. Stundenlang Code durchlesen ist teuer und ermüdend, und eine KI, die versucht, das ganze Projekt auf einmal zu lesen, verliert schnell den Überblick und verbrennt dabei viel Rechenzeit.
_Some software bugs hide — they show up only sometimes, or somewhere entirely different from where things visibly break. Reading through code for hours is expensive and tiring, and an AI that tries to read the whole project at once quickly loses the thread and burns a lot of compute doing it._

**Die Lösung:** Statt eines Agenten, der alles allein macht, schickt `deep-debug` einen ganzen Trupp spezialisierter Agenten los — einer kartiert zuerst den Code, dann sucht ein Team **parallel** nach Fehlern, ein zweites Team behebt sie, und zum Schluss wird geprüft, ob wirklich alles gefixt ist und nichts Neues kaputtging.
_Instead of one agent doing it all alone, deep-debug sends in a whole squad of specialists — one maps the code first, then a team hunts bugs in parallel, a second team fixes them, and a final pass checks that everything is actually fixed and nothing new broke._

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

**Das Problem:** Eine gute Bewerbung heißt: die passenden Stellen überhaupt erst finden, jedes Inserat und die Firma dahinter verstehen, und dann für *jede* Stelle einen eigenen Lebenslauf und ein eigenes Anschreiben schreiben — im richtigen Länder-Format, in der richtigen Sprache, im eigenen Ton und ohne dass es nach KI klingt. Das von Hand für 20 Stellen zu machen kostet Wochen; einmal generische Unterlagen an alle zu schicken funktioniert nicht.
_A good job application means: finding the right openings in the first place, understanding each posting and the company behind it, then writing a tailored CV and cover letter for every single one — in the right country format, the right language, your own voice, and without sounding like AI. Doing that by hand for 20 jobs takes weeks; sending one generic document to everyone doesn't work._

**Die Lösung:** Der Agent deckt den **kompletten Ablauf** ab — Profil einmal erfassen, Stellen live suchen, begründet vorschlagen, Firma und Inserat recherchieren, pro Stelle maßgeschneiderte Unterlagen im richtigen Format erstellen und den Bewerbungsstand tracken. Nichts wird ohne Freigabe abgeschickt.
_The agent covers the whole workflow — capture your profile once, search jobs live, propose them with reasons, research company and posting, produce tailored documents per job in the right format, and track application status. Nothing is sent without your approval._

**Wie er aufgebaut ist:**
- **Persistentes Profil:** wird einmal per strukturiertem Interview (Kontakt, Werdegang, Skills, **Stärken-Beweise**, ehrlich benannte Schwächen mit Gegenargument, **Schreibstil-Probe**) erfasst und wiederverwendet.
- **Live-Jobsuche** über angebundene Tools (JobSpy für LinkedIn/Indeed/Glassdoor, TheirStack für 207 Mio. Stellen), inkl. geführtem MCP-Setup und regionalen Quellen (CH/DACH, EU, USA mit Visa-Sponsoring-Filter).
- **Recherche vor dem Schreiben:** Branchenstandard + Firma + Inserat-Keywords, optional tiefe Perplexity-Recherche (immer erst mit Kosten-Hinweis).
- **Region-spezifische Dokumente:** CH-CV, US-Style-Resume, Europass … je nach Zielland; **verkettet andere Skills** (`mein-schreibstil` für die persönliche Stimme, `humanizer` gegen KI-Sprache, `docx` für Word-Export).
- **Leitplanken:** Wahrheitspflicht (nichts erfinden), Datenschutz (Profil bleibt lokal), kein Auto-Absenden.

_A persistent profile captured once, live job search via connected tools, pre-writing research, region-specific CV + cover letter (chaining other skills for personal voice, de-AI-ing and Word export), plus application tracking — with strict truthfulness and no auto-sending._

> Dieser Agent wurde als eigenständiger Skill auch an einen Nutzer verkauft. / This agent was also sold as a standalone skill.

## 4. `prompt-improver` — verbessert Prompts, kalibriert aufs Modell

**Das Problem:** Damit eine KI wirklich gute Ergebnisse liefert, muss man ihr genau sagen, was man will — Kontext, Ziel, Ton, Format. Das klingt einfach, ist es aber nicht: Es gibt inzwischen einen eigenen Beruf dafür („Prompt Engineer"), und was gut funktioniert, hängt sogar vom KI-Modell ab — dasselbe Modell in einer neuen Version will oft anders angesprochen werden. Die meisten Leute schreiben eine vage Zeile hin, bekommen ein mittelmäßiges Ergebnis und wissen nicht, woran es lag.
_For an AI to produce genuinely good results, you have to tell it precisely what you want — context, goal, tone, format. Sounds easy, isn't: there's now a job title for it ("prompt engineer"), and what works even depends on the AI model — the same model in a new version often wants to be addressed differently. Most people type one vague line, get a mediocre result, and can't tell why._

**Die Lösung:** Man wirft dem Skill seinen rohen, unfertigen Prompt hin — er fragt nach, wenn unklar ist, was man eigentlich erreichen will, und gibt dann eine ausformulierte, auf das gerade aktive Modell abgestimmte Version zurück (und führt sie *nicht* aus). Wie man dieses Modell am besten anspricht, liest er in der offiziellen Anleitung von Anthropic nach. So kommt man ohne Fachwissen auf das Ergebnis, für das man sonst fünf Anläufe bräuchte.
_You hand the skill your raw, half-baked prompt — it asks back when it is unclear what you actually want to achieve, then returns a polished version tuned to whichever model is currently active (and does *not* run it). How to address that model best, it looks up in Anthropic's official guide. So without any expertise, you get the result that would otherwise take five attempts._

**Wie er aufgebaut ist — als Orchestrator mit Weichen:**
1. **Typ-Erkennung:** Ist es ein **Video-KI-Prompt** (Veo, Sora, Kling …)? → delegiert an den spezialisierten `video-prompt`-Skill.
2. **Modell-Erkennung + offizielle Anleitung:** erkennt das aktive Claude-Modell (oder das, das man nennt) und nutzt Anthropics Prompting-Anleitung für genau dieses Modell. Die holt `anleitung.sh` **einmal**, speichert sie lokal und liest sie danach ohne Internet. Kommt ein neues Modell, wird dessen Anleitung geholt und die älteste gelöscht: Je Modellreihe bleiben die zwei neuesten. Notvorrat, falls nichts ladbar ist: `model-profiles.md`.
3. **Kosten-Gate (nur bei Fable):** prüft anhand von 4 Kriterien, ob die teure Modell-Klasse überhaupt gerechtfertigt ist — sonst empfiehlt er ein günstigeres Modell.
4. **Rückfragen (bei jedem Modell):** Sind Ziel oder erhofftes Ergebnis unklar, stellt er bis zu fünf gezielte Fragen mit Antwortvorschlägen und wartet. Ist alles klar, fragt er nichts.
5. **Verbesserung** in 6 Dimensionen (Kontext, Ton, Hintergrund, Struktur, Beispiele, Output-Format) — **kalibriert auf das erkannte Modell**, mit Angabe, auf welcher Anleitung das Ergebnis beruht.

_It routes video prompts to a specialised skill, detects the active Claude model, uses Anthropic's official prompting guide for it (fetched once, cached locally, keeping only the two newest per model family), applies a cost gate for the expensive tier, asks up to five targeted questions when the goal is unclear, then improves the prompt across 6 dimensions calibrated to that model._

## Installation

Die Skills sind für **Claude Code** gebaut. Am einfachsten gibst du Claude Code diesen Auftrag:

```
Installiere den Skill aus https://github.com/usr1243/claude-agent-toolkit, Ordner utility-skills/prompt-improver. Kopiere den ganzen Ordner mit allen Dateien nach ~/.claude/skills/prompt-improver.
```

Für einen anderen Skill tauschst du den Ordner aus. Wichtig: immer den **ganzen Ordner** kopieren, nicht nur die `SKILL.md`. Im normalen Claude-Chat kann eine abgespeckte Fassung entstehen, in der die übrigen Dateien fehlen.

- **`prompt-improver`:** Video-Prompts reicht er an einen zweiten Skill `video-prompt` weiter. Der ist hier **nicht enthalten**, dieser Teil funktioniert also ohne ihn nicht.
- **Wissensbasen** sind nicht enthalten (siehe oben). Agenten, die darauf zugreifen, liefern ohne eigene Wissensdateien weniger.

_The skills are built for **Claude Code**: paste the request above and always copy the **whole folder**, not just `SKILL.md` — in the regular Claude chat you may end up with a stripped-down version. `prompt-improver` hands video prompts to a separate `video-prompt` skill that is **not included**, and the knowledge bases are not included either._

---

## Tech
