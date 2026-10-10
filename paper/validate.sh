#!/usr/bin/env sh
set -eu
EXPECTED="typst 0.15.1"
ACTUAL="$(typst --version)"
case "$ACTUAL" in
  "$EXPECTED"*) ;;
  *) echo "Fehler: erwartet wird $EXPECTED, gefunden: $ACTUAL" >&2; exit 1 ;;
esac
typst compile main.typ main.pdf
