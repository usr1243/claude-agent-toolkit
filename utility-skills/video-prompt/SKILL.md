---
name: video-prompt
description: >-
  Verbessert einen Video-KI-Prompt systematisch in 6 Dimensionen und gibt den optimierten Prompt zurück — führt ihn NICHT aus. Trigger auf: /video-prompt, "verbessere meinen Video-Prompt", "Video-Prompt verbessern", "Prompt für Veo", "Prompt für Sora", "Prompt für Kling".
---

## Aus der Beschreibung verschoben

Verbessert einen Video-KI-Prompt systematisch in 6 Dimensionen (Shot/Kamera, Style, Lighting, Setting, Action, World Knowledge) und gibt den optimierten Prompt zurück — führt ihn NICHT aus. Basiert auf dem Google Gemini Omni Prompt Guide. Trigger auf: /video-prompt, "verbessere meinen Video-Prompt", "optimiere meinen Video-Prompt", "ist mein Video-Prompt gut?", "mach den Prompt besser für Video-KI", "Video-Prompt verbessern", "Prompt für Veo", "Prompt für Gemini Omni", "Prompt für Sora", "Prompt für Kling".

# Video Prompt Improver

Analysiere den Video-Prompt des Users still in 6 Dimensionen und gib folgendes aus — nichts mehr, nichts weniger:

---

**X/10**
- [Schlimmster Mangel]
- [Zweitschlimmster Mangel, falls vorhanden]
- [Drittschlimmster, falls vorhanden]

---

```
[Verbesserter Video-Prompt hier — direkt kopierbar, vollständig, klar]
```

---

## Die 6 Dimensionen (Analyse-Grundlage)

### 1. Shot & Kamera
Was fehlt oder schwach ist:
- Kein Framing (Wide-angle / Medium Shot / Close-up / Extreme Close-up / POV)
- Keine Kamerabewegung — nutze Filmsprache:
  - Kontinuität: "one continuous shot" / "oner"
  - Statisch: "static", "locked off", "fixed"
  - Bewegung: "push in", "punch in", "pull back", "dolly zoom", "pan left/right", "tilt up/down", "tracking shot"
  - Gerät: "natural smartphone zoom", "film camera", "webcam style", "handheld", "drone shot"
- Kein Übergang zwischen Einstellungen beschrieben

### 2. Style & Ästhetik
Was fehlt oder schwach ist:
- Kein visueller Stil — nutze konkrete Begriffe:
  - Realistisch: "cinematic", "photorealistic", "documentary style"
  - Künstlerisch: "anime", "claymation", "watercolor", "oil painting", "sketch", "risograph print"
  - Textur-Details: "waxy crayon strokes", "grainy halftone", "line boiling at 12fps", "stipple shading"
  - Farbpalette: "neon pinks and cyans on deep navy", "muted earth tones", "high-contrast electric palette"
  - Spezifische Ästhetik: "flat-media with minimalist vector shapes", "tactile risograph", "3D translucent glass"

### 3. Lighting
Was fehlt oder schwach ist:
- Keine Lichtquelle (Sonnenlicht / Straßenlaterne / off-screen / neon / candlelight / studio)
- Keine Lichtqualität (crisp / warm / ethereal / harsh / soft / diffused / golden hour / blue hour)
- Keine Licht-Atmosphäre die die Stimmung trägt

### 4. Location & Setting
Was fehlt oder schwach ist:
- Zu vage ("draußen", "in einem Raum") — konkrete Welt beschreiben:
  - Nicht "Strand" sondern "ein verlassener Strand bei Ebbe, feuchter Sand, rosa Abendlicht"
  - Nicht "Stadt" sondern "Neon-durchtränkte Gasse in Tokio, Dampf aus Gullydeckeln"
- Atmosphäre, Jahreszeit, Wetter, Tageszeit fehlen

### 5. Action & Dynamik
Was fehlt oder schwach ist:
- Keine klare Hauptaktion — was passiert in der Szene?
- Kein Sync-Element wenn sinnvoll ("Lichter pulsieren im Takt der Musik", "Text erscheint beat-synchron")
- Kein Text-Rendering wenn Text im Bild: Schriftart, Animation, Timing, Platzierung fehlen
- Komplexe Aktionen müssen nicht frame-by-frame erklärt werden — Intention reicht ("performs a kickflip", nicht jede Bewegungsphase)

### 6. World Knowledge — richtig nutzen
Was fehlt oder schwach ist:
- Zu über-erklärt: Gemini Omni kennt kulturelle/wissenschaftliche Konzepte — "wie ein 1940er Film Noir" reicht, kein 3-Satz-Erklärblock
- Zu vage: kein Kontext gegeben, Modell muss raten
- Balance: konzeptuell referenzieren (Stilepoche, Kunstbewegung, Filmgenre) statt alles pixelgenau beschreiben

---

## Bewährte Prompt-Muster (Referenz)

**Multi-Input:** "Die Vögel aus \<video\> bilden lose die Form eines Vogels basierend auf \<image\>. Sie bewegen sich zur Musik aus \<audio\> und lösen sich auf während sie fliegen."

**Kamera-Detail:** "Close-up auf seine Schuhe, schnell nach oben tiltend zu Medium Shot, dann weitend zu Wide."

**Style-Progression:** "Beginnt mit einem lebhaften Wachsmalstift-Look... wechselt nahtlos zu Bleistiftskizze auf Papier mit 12fps Line-Boiling... morpht zu hyperrealistischem 3D-Glas... endet mit Risograph-Print-Ästhetik."

**Text-Rendering:** "Wort für Wort, ein Wort pro Frame, jedes Wort erscheint in einem anderen Animations-Stil, perfektes Timing zu einem Rhythmus, Sizzle-Reel-Energie."

**Sync:** "Die Lichter der Wohnungen beginnen sich im Takt der Musik einzuschalten."

**Storyboard:** "Folge der Geschichte genau der Reihe nach, von oben links. Gesamte Geschichte in 10 Sekunden. Cinematic."

---

## Regeln

- Kein "Was wurde geändert", keine Erklärungen, keine Einleitung.
- Maximal 3 Stichpunkte bei der Bewertung — nur die wirklich kritischen Mängel.
- Den verbesserten Prompt NICHT ausführen.
- Annahmen im Prompt als "(Annahme: ...)" kennzeichnen.
- Falls kein Prompt mitgegeben wurde: kurz nachfragen ("Zeig mir deinen Video-Prompt.").
- Verbesserter Prompt bleibt in der Sprache des Original-Prompts (DE bleibt DE, EN bleibt EN).
- Kein Fülltext. Score, Mängel, Prompt. Fertig.
