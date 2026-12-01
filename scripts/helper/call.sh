#!/bin/bash
# Wywołuje JarvisHelper.app i czeka na plik wynikowy (z limitem czasu).
#   scripts/helper/call.sh <operacja> <plik_wyjścia> [argumenty...]
# Kod wyjścia: 0 = {"ok":true}, 1 = helper zgłosił błąd, 3 = brak wyniku w czasie.
# Wywołanie: open -g -j -W -n -a ... (-n: osobna instancja na każde wywołanie,
# żeby równoległe wywołania bota i briefu nie gubiły argumentów).
HELPER_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
APP="$HELPER_DIR/JarvisHelper.app"
OP="$1"; OUT="$2"; shift 2
TIMEOUT="${HELPER_TIMEOUT:-60}"
[ "$OP" = "auth" ] && TIMEOUT=320

mkdir -p "$(dirname "$OUT")"
# Helper startuje z cwd=/, więc plik wynikowy musi mieć ścieżkę absolutną.
OUT="$(cd "$(dirname "$OUT")" && pwd)/$(basename "$OUT")"
rm -f "$OUT" "$OUT.tmp"
open -g -j -W -n -a "$APP" --args "$OP" "$OUT" "$@" &
OPEN_PID=$!
waited=0
while kill -0 "$OPEN_PID" 2>/dev/null; do
  if [ "$waited" -ge "$TIMEOUT" ]; then
    kill "$OPEN_PID" 2>/dev/null
    pkill -f "JarvisHelper.app/Contents/MacOS/JarvisHelper $OP $OUT" 2>/dev/null
    break
  fi
  sleep 1
  waited=$((waited + 1))
done
wait "$OPEN_PID" 2>/dev/null
[ -s "$OUT" ] || exit 3
grep -q '"ok":true' "$OUT" && exit 0
exit 1
