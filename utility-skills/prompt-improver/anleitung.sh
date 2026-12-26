#!/bin/bash
# Gibt den Pfad zur lokal gespeicherten Prompting-Anleitung eines Claude-Modells aus.
# Fehlt sie, wird sie einmal bei Anthropic geholt und gespeichert.
# Je Modellreihe bleiben nur die zwei neuesten Anleitungen liegen.
#
# Aufruf:  anleitung.sh <modell-id> [--neu]     z. B. anleitung.sh claude-opus-5-6
# Exit:    0 = Pfad ausgegeben, 2 = falscher Aufruf, 3 = keine Anleitung für dieses Modell (404), 4 = nicht erreichbar
set -u
ORDNER="${PROMPT_IMPROVER_CACHE:-$HOME/.claude/cache/prompt-improver}"
BASIS="https://platform.claude.com/docs/en/build-with-claude/prompt-engineering"
BEHALTEN=2

# Zusätze wie [1m] oder ein Datum weglassen; Mythos teilt sich die Anleitung mit Fable
id=$(printf '%s' "${1:-}" | tr 'A-Z.' 'a-z-' | sed -E 's/\[.*\]$//; s/-20[0-9]{6}$//; s/^claude-mythos-/claude-fable-/')
if ! printf '%s' "$id" | grep -Eq '^claude-[a-z]+-[0-9]+(-[0-9]+)*$'; then
  echo "Ungültige Modell-ID: ${1:-(leer)}" >&2; exit 2
fi
datei="$ORDNER/prompting-$id.md"

if [ -s "$datei" ] && [ "${2:-}" != "--neu" ]; then echo "$datei"; exit 0; fi

mkdir -p "$ORDNER" || exit 4
tmp=$(mktemp "$ORDNER/.laden.XXXXXX") || exit 4
trap 'rm -f "$tmp"' EXIT
# .md ist Pflicht: ohne die Endung antwortet die Seite auch bei erfundenen Modellen mit 200
code=$(curl -sL --max-time 30 -o "$tmp" -w '%{http_code}' "$BASIS/prompting-$id.md")
if [ "$code" = 404 ]; then echo "Keine eigene Anleitung für $id (404)" >&2; exit 3; fi
if [ "$code" != 200 ] || [ ! -s "$tmp" ] || head -c 200 "$tmp" | grep -qi '<html\|<!doctype'; then
  # Beim Neuladen ist die alte Fassung besser als keine
  if [ -s "$datei" ]; then echo "Neu laden fehlgeschlagen, alte Fassung bleibt" >&2; echo "$datei"; exit 0; fi
  echo "Anleitung nicht erreichbar (Status $code)" >&2; exit 4
fi
mv "$tmp" "$datei"

# Aufräumen: ältere Anleitungen derselben Modellreihe löschen, die eben gebrauchte bleibt
reihe=$(printf '%s' "$id" | cut -d- -f2)
ls "$ORDNER" | grep -E "^prompting-claude-$reihe-[0-9-]+\.md$" | sed 's/\.md$//' | sort -rV | tail -n +$((BEHALTEN + 1)) |
while read -r alt; do [ "$alt" = "prompting-$id" ] || rm -f "$ORDNER/$alt.md"; done
echo "$datei"
