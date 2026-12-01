#!/bin/bash
# Odczyt dzisiejszego kalendarza przez JarvisHelper.app (bez Terminala).
#   scripts/ical-today.sh <katalog_wyjściowy>
# Zapisuje: today.json (tablica wydarzeń, jak `ical today -o json`),
# today.plain (jedna linia na wydarzenie), today.err (opis błędu, pusty = OK).
# Kod wyjścia 0 = sukces, ≠ 0 = błąd (opis w today.err).
cd "$(dirname "$0")/.." || exit 1
OUT_DIR="${1:?podaj katalog wyjściowy}"
mkdir -p "$OUT_DIR"
RAW="$OUT_DIR/today.raw.json"
: > "$OUT_DIR/today.err"
scripts/helper/call.sh today "$RAW"
rc=$?
if [ $rc -ne 0 ]; then
  if [ -s "$RAW" ]; then
    python3 -c 'import json,sys; print(json.load(open(sys.argv[1])).get("error","nieznany błąd"))' "$RAW" > "$OUT_DIR/today.err" 2>&1
  else
    echo "helper kalendarza nie zapisał wyniku (kod $rc)" > "$OUT_DIR/today.err"
  fi
  exit 1
fi
python3 - "$RAW" "$OUT_DIR" <<'PY' || { echo "wynik helpera nieczytelny" > "$OUT_DIR/today.err"; exit 1; }
import json, sys
d = json.load(open(sys.argv[1]))["data"]
out = sys.argv[2]
json.dump(d["events"], open(f"{out}/today.json", "w"), ensure_ascii=False)
open(f"{out}/today.plain", "w").write(d["plain"])
PY
