#!/usr/bin/env bash
# PostToolUse auf Edit|Write: Stilpruefung fuer alle Markdown-Dateien im Family Office.
# Exit 2 blockiert nicht. stderr geht an Claude mit der Anweisung, im selben Zug zu korrigieren.
set -u

input=$(cat | tr -d '\n')
fp=$(printf '%s' "$input" | sed -n 's/.*"file_path"[[:space:]]*:[[:space:]]*"\([^"]*\)".*/\1/p')
[ -z "$fp" ] && exit 0

# Windows-Pfade kommen JSON-escaped (doppelte Backslashes): jeden Backslash (oktal 134) zu Slash, doppelte Slashes zusammenfassen
fpn=$(printf '%s' "$fp" | tr '\134' '/' | tr -s '/')
lc=$(printf '%s' "$fpn" | tr '[:upper:]' '[:lower:]')

case "$lc" in
  *.md) : ;;
  *) exit 0 ;;
esac
case "$lc" in
  */_archiv/*) exit 0 ;;
esac

[ -f "$fpn" ] || exit 0

EMDASH=$(printf '\342\200\224')
viol=""
add() { viol="${viol}- $1
"; }

if grep -q "$EMDASH" "$fpn" 2>/dev/null; then
  add "Gedankenstrich (Em Dash) gefunden: durch Komma, Doppelpunkt oder Punkt ersetzen"
fi
if grep -Eq '[[:alnum:]] - [[:alnum:]]' "$fpn" 2>/dev/null; then
  add "Bindestrich mit Leerzeichen als Satzzeichen: mit Komma, Doppelpunkt oder Punkt umschreiben"
fi

# Dateinamen mit Datum fuer Entwuerfe, Dokumente und Recherchen
base=$(basename "$fpn")
case "$lc" in
  */entwuerfe/*.md|*/dokumente/*.md|*/recherche/*.md)
    if ! printf '%s' "$base" | grep -Eq '^[0-9]{4}-[0-9]{2}-[0-9]{2}-'; then
      add "Dateiname muss mit YYYY-MM-DD- beginnen ($base)"
    fi
    ;;
esac

if [ -n "$viol" ]; then
  {
    echo "STILVERSTOESSE in $fp (jetzt im selben Zug korrigieren):"
    printf '%s' "$viol"
  } >&2
  exit 2
fi
exit 0
