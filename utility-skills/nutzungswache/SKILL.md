---
name: nutzungswache
description: Nutzungswache: passt auf das 5-Stunden-Limit auf, hört kurz vor dem Ende sauber auf und macht nach dem Reset von selbst weiter (Weck-Auftrag per CronCreate). Trigger auf /nutzungswache, "Nutzungswache", "pass auf mein Limit auf", "mach nach dem Reset weiter", "wenn das Limit voll ist, später weitermachen", "Usage Limit überwachen".
---

# Nutzungswache

Werkzeuge (per ToolSearch laden, falls nicht da): `mcp__ccd_session_mgmt__get_usage`, `CronCreate`, `CronList`, `CronDelete`.

## Beim Start (einmal)

1. `get_usage` lesen: 5-Stunden-Limit (`percentUsed`, `resetsAt`). `resetsAt` ist UTC: mit `date` in Ortszeit umrechnen, **plus 3 Minuten**.
2. Sofort, noch vor der Arbeit: `CronCreate` mit `recurring: false`, festes Datum und feste Minute (nicht :00/:30). Das fängt auch den Fall ab, dass ein großer Schritt das Limit aufbraucht, bevor die Wache bei 90 % stoppen kann.
   Auftrag: "Nutzungswache: Das 5-Stunden-Limit sollte zurückgesetzt sein. Prüfe es mit get_usage. Lies die Stand-Notiz und setze die offene Arbeit genau dort fort. Plane vorher den nächsten Weck-Auftrag für den nächsten Reset (gleiche Regeln). Ist nichts mehr offen, melde das kurz und plane nichts Neues."
3. Dem Nutzer in einer Zeile sagen, wann der Weck-Auftrag feuert.

## Während der Arbeit

- `get_usage` vor jedem größeren Schritt, mindestens etwa alle 10 Werkzeugaufrufe.
- **Ab 90 %** beim 5-Stunden-Limit: nichts Neues beginnen. Laufenden kleinen Schritt sauber beenden, Stand-Notiz in eine Datei schreiben (erledigt, offen, nächster Schritt, wichtige Pfade und IDs), mit `CronList` prüfen, dass der Weck-Auftrag zur aktuellen Reset-Zeit steht, dem Nutzer sagen, wann es weitergeht, und die Antwort beenden. Der Auftrag feuert nur, wenn die Sitzung untätig ist.
- Wochenlimit über 95 %: nichts planen, dem Nutzer Bescheid geben.

## Am Ende

Aufgabe fertig: Weck-Auftrag mit `CronDelete` löschen.

## Grenzen (dem Nutzer bei Bedarf sagen)

- Die Claude-App muss offen und der Chat darf nicht archiviert sein; der Weck-Auftrag lebt nur in der laufenden Sitzung.
- Der Mac darf nicht schlafen ("Keep computer awake" im Menü am Chat-Titel, Deckel offen).
- Wartet der Chat auf eine Freigabe, bleibt er dort stehen.
- Der Weck-Auftrag erlaubt nur, die bestehende Aufgabe fortzusetzen. Kosten-Fragen und Freigaben gelten weiter: nichts Bezahltes oder Unwiderrufliches ohne Ja des Nutzers.
