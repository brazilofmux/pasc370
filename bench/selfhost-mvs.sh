#!/bin/sh
# selfhost-mvs.sh -- the self-host gate with MVS's own tools.  PASCLG
# (jcl/PASCLG.jcl, the package `make mvs` builds, installed on the guest)
# compiles pasc370's source with PASC370, assembles it with IFOX00 and
# links it with IEWL from PASCRT; that compiler, run in the same job's GO
# step, compiles the source again.  What it writes must be the host's
# assembler, byte for byte.
set -e
P=$(cd "$(dirname "$0")/.." && pwd)
make -s -C "$P" mvs > /dev/null
W="$P/out/selfhost-mvs"
mkdir -p "$W"
"$P/out/pasc370" "$P/out/pasc370.pas" "$W/host.asm" > /dev/null
python3 -I "$P/bench/clg-test.py" --out "$W" \
    --ddin SRC="$P/out/pasc370.pas" --ddout OBJ "$P/out/pasc370.pas"
if cmp -s "$W/host.asm" "$W/PASC370.OBJ"; then
    echo "selfhost-mvs: the compiler IFOX00 and IEWL built on MVS wrote the host's $(wc -l < "$W/host.asm" | tr -d ' ') lines, byte for byte"
else
    echo "selfhost-mvs: FAIL"; diff "$W/host.asm" "$W/PASC370.OBJ" | head -20; exit 1
fi
