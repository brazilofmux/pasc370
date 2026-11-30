#!/bin/bash
# build.sh -- pasc370 from its parts: out/pasc370.pas, then out/pasc370, the
# cross compiler, built by the host's Free Pascal in ISO mode (the seed).
set -euo pipefail
P="$(cd "$(dirname "$0")" && pwd)"
OUT="$P/out"
mkdir -p "$OUT"
S="$P/src"
cat "$S/head.pas" "$S/s370/const.pas" "$S/types.pas" "$S/s370/type.pas" \
    "$S/vars.pas" "$S/s370/var.pas" "$S/scan.pas" "$S/s370/gen.pas" \
    "$S/parse.pas" > "$OUT/pasc370.pas.new"
if ! cmp -s "$OUT/pasc370.pas.new" "$OUT/pasc370.pas" 2>/dev/null || [ ! -x "$OUT/pasc370" ]; then
    mv "$OUT/pasc370.pas.new" "$OUT/pasc370.pas"
    # -Cr -Co: FPC checks the compiler's ranges and overflows
    (cd "$OUT" && fpc -Miso -Sa -Cr -Co -O1 -gl -vew -opasc370 pasc370.pas >"$OUT/fpc.log" 2>&1) || {
        grep -E "Error|Fatal" "$OUT/fpc.log" | head -30; exit 1; }
else
    rm -f "$OUT/pasc370.pas.new"
fi
