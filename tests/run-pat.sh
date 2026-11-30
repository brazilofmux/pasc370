#!/bin/bash
# run-pat.sh -- the Pascal Acceptance Test (Pascal-P5's iso7185pat.pas)
# compiled by pasc370 and run on MVS, its output held to P5's own recorded
# run with 32-bit integers, line by line.  The lines tests/pat370.txt
# lists may differ (EBCDIC, hexadecimal floating point); no other.
#
# The PAT is not in git: P5=<a Pascal-P5 checkout> (default
# ~/refs/pascal-p5/p5; git clone https://git.code.sf.net/p/pascalp5/code).
set -uo pipefail
T="$(cd "$(dirname "$0")" && pwd)"
P="$(dirname "$T")"
P5="${P5:-$HOME/refs/pascal-p5/p5}"
PAT="$P5/standard_tests/iso7185pat.pas"
GOLD="$P5/gpc/bit32/standard_tests/iso7185pat.cmp"
if [ ! -f "$PAT" ] || [ ! -f "$GOLD" ]; then
    echo "run-pat.sh: no Pascal-P5 at $P5 (set P5=)" >&2
    exit 2
fi
"$P/build.sh" || exit 1
make -s -C "$P" runtime || exit 1
W="$P/out/pat"
rm -rf "$W"; mkdir -p "$W"
cp "$PAT" "$W/pat.pas"
cp "$P5/standard_tests/iso7185pat.inp" "$W/pat.inp"
python3 -I "$P/bench/run370.py" --out "$W" "$W/pat.pas:$W/pat.inp" || {
    echo "FAIL: PAT, $(cat "$W/PAT.rc")"; exit 1; }
# P5's run starts with its banner and a blank line, and ends with a blank
# line and "program complete"
sed -e '1,5d' -e '$d' "$GOLD" | sed -e '$d' > "$W/gold"
python3 -I - "$W/gold" "$W/PAT.out" "$T/pat370.txt" <<'PY'
import sys
g = [l.rstrip() for l in open(sys.argv[1], encoding='latin-1').read().split('\n')]
o = [l.rstrip() for l in open(sys.argv[2], encoding='utf-8').read().split('\n')]
ok = {int(l.split()[0]) for l in open(sys.argv[3]) if l.strip() and l[0] != '#'}
bad = 0
if len(g) != len(o):
    print(f'FAIL: PAT, {len(o)} lines, P5 has {len(g)}'); bad = 1
for i, (a, b) in enumerate(zip(g, o), 1):
    if a != b and i not in ok:
        if bad < 20: print(f'{i}: P5   {a}\n{i}: here {b}')
        bad += 1
    if a == b and i in ok:
        print(f'{i}: listed in pat370.txt, but now the same as P5')
if bad:
    print(f'FAIL: PAT, {bad} lines differ'); sys.exit(1)
print(f"PAT: {len(g)} lines, P5's but for the {len(ok)} pat370.txt lists")
PY
