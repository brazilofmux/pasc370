#!/bin/sh
# selfhost.sh -- the self-host gate.  pasc370 (the host build, seeded by
# Free Pascal) compiles its own source; the result, assembled and linked,
# is PASC370, which then compiles the same source on MVS, read from cards.
# The two assemblies must be the same, byte for byte.  The host's has no
# trailing blanks, so the printer path, which drops them, loses nothing.
set -e
P=$(cd "$(dirname "$0")/.." && pwd)
"$P/build.sh"
make -s -C "$P" runtime
W="$P/out/selfhost"
mkdir -p "$W"
"$P/out/pasc370" "$P/out/pasc370.pas" "$W/host.asm" > "$W/host.msg"
[ "$(tail -1 "$W/host.asm")" = "* pasc370: 0 errors" ] || { cat "$W/host.msg"; exit 1; }
if grep -q ' $' "$W/host.asm"; then echo "selfhost: trailing blanks in host.asm"; exit 1; fi
GOTIME=${GOTIME:-1440} python3 -I "$P/bench/run370.py" --out "$W" \
    --ddin SRC="$P/out/pasc370.pas" --ddout OBJ "$P/out/pasc370.pas"
grep "IEF374I STEP /GO0" "$W/job.out" || true
if cmp -s "$W/host.asm" "$W/PASC370.OBJ"; then
    echo "selfhost: PASC370 on MVS wrote the host's $(wc -l < "$W/host.asm" | tr -d ' ') lines, byte for byte"
else
    echo "selfhost: FAIL"; diff "$W/host.asm" "$W/PASC370.OBJ" | head -20; exit 1
fi
