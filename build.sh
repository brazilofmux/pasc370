#!/bin/bash
# build.sh -- pasc370 from its parts: out/pasc370.pas, then out/pasc370, the
# cross compiler, built by the host's Free Pascal in ISO mode (the seed).
set -euo pipefail
P="$(cd "$(dirname "$0")" && pwd)"
OUT="$P/out"
mkdir -p "$OUT"
S="$P/src"
# The compiler's source is read from card images on MVS, and editors
# there number columns 73-80: no line of it passes column 72.
long="$(awk 'length($0) > 72 { print FILENAME ":" FNR }' "$S"/*.pas "$S"/s370/*.pas \
        "$P"/units/*.pas)"
if [ -n "$long" ]; then
    echo "build.sh: source lines past column 72 (card images):"; echo "$long"
    exit 1
fi
cat "$S/head.pas" "$S/s370/const.pas" "$S/types.pas" "$S/s370/type.pas" \
    "$S/vars.pas" "$S/s370/var.pas" "$S/scan.pas" "$S/s370/gen.pas" \
    "$S/parse.pas" > "$OUT/pasc370.pas.new"
if ! cmp -s "$OUT/pasc370.pas.new" "$OUT/pasc370.pas" 2>/dev/null ||
   { [ ! -x "$OUT/pasc370" ] && [ ! -x "$OUT/pasc370.exe" ]; }; then
    mv "$OUT/pasc370.pas.new" "$OUT/pasc370.pas"
    # -Cr -Co: FPC checks the compiler's ranges and overflows
    # FPCFLAGS: the target, where the host's compiler is not its own
    # (-Px86_64 on Windows, whose installer's fpc is 32-bit)
    (cd "$OUT" && fpc ${FPCFLAGS:-} -Miso -Sa -Cr -Co -O1 -gl -vew -opasc370 pasc370.pas >"$OUT/fpc.log" 2>&1) || {
        cat "$OUT/fpc.log" | tail -30; exit 1; }
else
    rm -f "$OUT/pasc370.pas.new"
fi
