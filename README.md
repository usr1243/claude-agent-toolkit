# Claude Agent Toolkit

Acht Arbeitsanleitungen für die KI Claude Code, die ich für mich gebaut habe und selbst benutze. Jede übernimmt eine bestimmte Aufgabe, zum Beispiel Fehler suchen oder ein grösseres Programm planen.

_Eight sets of working instructions for the AI tool Claude Code. I built them for myself and use them. Each takes over a specific job, such as finding bugs or planning a larger program._

Eine solche Anleitung heisst „Skill“. Sie ist eine Textdatei, in der steht, wie die KI vorgehen soll, was sie prüfen muss und wo sie auf ein Ja warten soll. / Such a set of instructions is called a skill: a text file that says how the AI should proceed, what it has to check and where it must wait for a yes.

Gesammeltes Fachwissen und private Daten fehlen hier absichtlich. Skills, die darauf zugreifen, können ohne eigene Dateien weniger. / Collected knowledge and private data are left out on purpose. Skills that rely on them do less without your own files.

## Deutsch

### Mehrere Helfer gleichzeitig

**[`deep-debug`](orchestrators/deep-debug/SKILL.md)** sucht Fehler, deren Ursache unklar ist. Ein Helfer macht zuerst eine Karte des Codes. Danach suchen bis zu fünf gleichzeitig, jeder nur in seinem Teil. Am Schluss wird geprüft, ob die Fehler wirklich weg sind und keine neuen dazugekommen sind.

**[`coaches`](orchestrators/coaches/SKILL.md)** beantwortet eine Frage aus drei Blickwinkeln, die nichts voneinander wissen. So sieht man, wo sie sich widersprechen, und das hilft vor einer Entscheidung mehr als eine einzelne glatte Antwort.

### Einzelne Aufgaben

**[`bewerbung`](knowledge-agents/bewerbung/SKILL.md)** begleitet eine Stellensuche in der Schweiz: Stellen finden, die Firma nachschlagen, Lebenslauf und Schreiben anpassen, den Stand festhalten. Er darf nichts erfinden und schickt nichts selbst ab.

**[`prompt-improver`](utility-skills/prompt-improver/SKILL.md)** macht aus einer hingeworfenen Zeile einen brauchbaren Auftrag an die KI. Ist das Ziel unklar, fragt er zuerst nach. Er richtet sich nach der offiziellen Anleitung von Anthropic für das jeweilige Modell.

**[`video-prompt`](utility-skills/video-prompt/SKILL.md)** tut dasselbe für KI-Videos.

**[`nutzungswache`](utility-skills/nutzungswache/SKILL.md)** achtet auf das Nutzungslimit. Kurz vor dem Ende schreibt sie auf, wo die Arbeit steht, und macht weiter, sobald das Limit zurückgesetzt ist.

## English

### Several helpers at once

**[`deep-debug`](orchestrators/deep-debug/SKILL.md)** looks for bugs with an unclear cause. One helper first maps the code. Then up to five search at the same time, each in its own part only. At the end it checks whether the bugs are really gone and no new ones have appeared.

**[`coaches`](orchestrators/coaches/SKILL.md)** answers a question from three viewpoints that know nothing of each other. You see where they disagree, which helps more before a decision than one smooth answer.

### Single jobs

**[`bewerbung`](knowledge-agents/bewerbung/SKILL.md)** supports a job search in Switzerland: finding openings, looking up the company, adapting CV and letter, keeping track. It may not invent anything and never sends anything by itself.

**[`prompt-improver`](utility-skills/prompt-improver/SKILL.md)** turns a quick line into a usable instruction for the AI. If the goal is unclear, it asks first. It follows Anthropic's official guide for the model in use.

**[`video-prompt`](utility-skills/video-prompt/SKILL.md)** does the same for AI videos.

**[`nutzungswache`](utility-skills/nutzungswache/SKILL.md)** watches the usage limit. Shortly before the end it writes down where the work stands, and it carries on once the limit has been reset.

## Installieren / Install

Geben Sie Claude Code diesen Auftrag / Give Claude Code this instruction:

```
Installiere die Skills aus https://github.com/usr1243/claude-agent-toolkit, Ordner utility-skills/prompt-improver und utility-skills/video-prompt. Kopiere beide Ordner mit allen Dateien nach ~/.claude/skills/.
```

Für einen anderen Skill tauschen Sie die Ordner aus. Kopieren Sie immer den ganzen Ordner, `SKILL.md` allein reicht nicht. / For another skill, change the folders. Always copy the whole folder, because `SKILL.md` alone is not enough.
