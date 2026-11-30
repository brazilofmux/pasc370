#!/bin/bash
# run-p5.sh -- Pascal-P5 built by pasc370 and run on MVS: its compiler
# (pcom.pas, 6,837 lines) and interpreter (pint.pas, 3,237), after P5's
# own preprocessing for a 32-bit machine.  In one job, PCOM compiles the
# PAT (PRD, cards) to P-code (PRR, a temporary data set) and PINT runs
# that P-code (PRD) with the PAT's input (SYSIN).  The run must print
# P5's recorded output but for P5's version line and the lines
# tests/pat370.txt lists, as run-pat.sh holds pasc370's own PAT run.
#
# Five changes for MVS, none in what the PAT checks: pint's store is
# 2M, not 16M (maxstr; a step's region is 8M); P5's sets of letters,
# 'a'..'z', are spelled in three ranges, since EBCDIC's 'a'..'z' holds
# 15 characters that are not letters; pint does not check for
# undefined storage (below); pint's byte writes take an integer's
# low-order byte where a big-endian machine keeps it; and the PAT's
# five lines past
# column 80 are wrapped to go on cards (one of them a real literal of 70
# digits, cut to 50: hexadecimal floating point holds 17).
#
# P5=<a Pascal-P5 checkout>, as for run-pat.sh.
set -uo pipefail
T="$(cd "$(dirname "$0")" && pwd)"
P="$(dirname "$T")"
P5="${P5:-$HOME/refs/pascal-p5/p5}"
GOLD="$P5/gpc/bit32/standard_tests/iso7185pat.cmp"
if [ ! -f "$P5/source/pcom.pas" ] || [ ! -f "$GOLD" ]; then
    echo "run-p5.sh: no Pascal-P5 at $P5 (set P5=)" >&2
    exit 2
fi
"$P/build.sh" || exit 1
make -s -C "$P" runtime || exit 1
W="$P/out/p5"
rm -rf "$W"; mkdir -p "$W"
for f in pcom pint; do
    (cd "$P5/source" && cpp -P -nostdinc -traditional-cpp -DWRDSIZ32 $f.pas) \
        > "$W/$f.pas" 2> /dev/null
done
sed -i '' -e 's/maxstr      = 16777215;/maxstr      = 2097151; /' \
          -e 's/maxtop      = 16777216;/maxtop      = 2097152; /' \
          -e 's/maxdef      = 2097152; /maxdef      = 262144;  /' "$W/pint.pas"
grep -q 'maxstr      = 2097151;' "$W/pint.pas" || { echo "run-p5.sh: maxstr not found"; exit 1; }
# P5 takes the letters to be 'a'..'z', which in EBCDIC holds 15 other
# characters too: the option line pcom writes would carry them
for f in pcom pint; do
    sed -i '' -e "s/ in \['a'\.\.'z'\]/ in ['a'..'i','j'..'r','s'..'z']/g" \
              -e "s/ in \['a'\.\.'z',/ in ['a'..'i','j'..'r','s'..'z',/g" "$W/$f.pas"
done
sed -i '' -e "s/    if not (c in \['o','e','g','a','f','m','j','h','k','w','n','p','q'\]) then/    if (c in ['a'..'i','j'..'r','s'..'z']) and not (c in ['o','e','g','a','f','m','j','h','k','w','n','p','q']) then/" "$W/pcom.pas"
grep -q "if (c in \['a'..'i'" "$W/pcom.pas" || { echo "run-p5.sh: pcom's option loop not found"; exit 1; }
# the PAT's Array42 unpacks ten values from 'g' and reads them back from
# 'p': in EBCDIC 'j'..'p' lie past the ten, never set, which pint's
# check of undefined storage stops on.  pasc370's own run of the PAT
# prints the line differently (pat370.txt); here the check is off
sed -i '' -e 's/  dochkdef    := true;  /  dochkdef    := false; /' "$W/pint.pas"
grep -q 'dochkdef    := false;' "$W/pint.pas" || { echo "run-p5.sh: dochkdef not found"; exit 1; }
# pint writes a boolean, char or byte pushed as an integer from the
# integer's first byte, its low-order one on a little-endian machine;
# S/370 is big-endian, so it is the last
python3 -I - "$W/pint.pas" <<'PY'
import sys
p = sys.argv[1]; s = open(p, encoding='latin-1').read()
n = 0
for size in ('boolsize', 'charsize'):
    old = f"for i := 1 to {size} do\n                               write(bfiltable[fn], store[sp+i-1]);"
    new = f"for i := 1 to {size} do\n                               write(bfiltable[fn], store[sp+intsize-{size}+i-1]);"
    n += s.count(old); s = s.replace(old, new)
old = "write(bfiltable[fn], store[sp]);"
n += s.count(old); s = s.replace(old, "write(bfiltable[fn], store[sp+intsize-1]);")
if n != 3: sys.exit(f'run-p5.sh: {n} of pint\'s byte writes found, not 3')
open(p, 'w', encoding='latin-1').write(s)
PY
[ $? = 0 ] || exit 1
python3 -I - "$P5/standard_tests/iso7185pat.pas" "$W/pat.pas" <<'PY'
import sys
out = []
for l in open(sys.argv[1], encoding='latin-1').read().split('\n'):
    if len(l) > 80:
        if '1.234567890123456789012345678901234567890' in l:
            l = l.replace('1.234567890123456789012345678901234567890123456789012345678901234567890',
                          '1.2345678901234567890123456789012345678901234567890')
        else:
            # break after the last ", " or "; " or " do " that fits
            cut = max(l.rfind(s, 0, 78) + len(s) for s in (', ', '; ', ' do ', ' else '))
            out.append(l[:cut].rstrip())
            l = '      ' + l[cut:]
    assert len(l) <= 80, l
    out.append(l)
open(sys.argv[2], 'w', encoding='latin-1').write('\n'.join(out))
PY
cp "$P5/standard_tests/iso7185pat.inp" "$W/pat.inp"
python3 -I - "$P" "$W" <<'PY' || exit 1
import os, sys
P, W = sys.argv[1], sys.argv[2]
sys.path.insert(0, os.path.join(P, 'bench'))
import run370
for k, name in ((0, 'PCOM'), (1, 'PINT')):
    err = run370.build(os.path.join(W, name.lower() + '.pas'), name, W)
    if err:
        sys.exit(f'FAIL: {name}: {err[:2000]}')
jcl = run370.JOBCARD + run370.install_jcl(0, 'PCOM', W) + run370.install_jcl(1, 'PINT', W)
cards = lambda f: ''.join(run370.card(l) + '\n' for l in open(f, encoding='latin-1').read().split('\n'))
jcl += ("//PCOM     EXEC PGM=PCOM,REGION=8192K,TIME=(1,0)\n"
        "//STEPLIB  DD DSN=HERC01.PASC370.L0,DISP=SHR\n"
        "//SYSPRINT DD SYSOUT=Z\n//SYSTERM  DD SYSOUT=Z\n"
        "//PRR      DD DSN=&&PCODE,DISP=(NEW,PASS),UNIT=SYSDA,\n"
        "//            SPACE=(CYL,(5,5)),\n"
        "//            DCB=(RECFM=VB,LRECL=255,BLKSIZE=3120)\n"
        "//PRD      DD *\n" + cards(os.path.join(W, 'pat.pas')) + "/*\n"
        "//PINT     EXEC PGM=PINT,REGION=8192K,TIME=(2,0),COND=(0,NE,PCOM)\n"
        "//STEPLIB  DD DSN=HERC01.PASC370.L1,DISP=SHR\n"
        "//SYSPRINT DD DSN=&&OUT,DISP=(NEW,PASS),UNIT=SYSDA,\n"
        "//            SPACE=(CYL,(1,1)),\n"
        "//            DCB=(RECFM=VB,LRECL=255,BLKSIZE=3120)\n"
        "//SYSTERM  DD SYSOUT=Z\n"
        "//PRD      DD DSN=&&PCODE,DISP=(OLD,DELETE)\n"
        "//PRR      DD DUMMY\n"
        "//SYSIN    DD *\n" + cards(os.path.join(W, 'pat.inp')) + "/*\n")
for tag, body in (('B', f'{run370.MARK} BEGIN PINT'), ('P', None), ('E', f'{run370.MARK} END PINT')):
    jcl += (f"//{tag}PINT    EXEC PGM=IEBGENER,COND=EVEN\n"
            "//SYSPRINT DD DUMMY\n//SYSIN    DD DUMMY\n//SYSUT2   DD SYSOUT=Z\n")
    jcl += (f"//SYSUT1   DD *\n{body}\n/*\n" if body else
            "//SYSUT1   DD DSN=&&OUT,DISP=(OLD,DELETE)\n")
open(os.path.join(W, 'job.jcl'), 'w').write(jcl)
run370.run_deck(os.path.join(W, 'job.jcl'), os.path.join(W, 'job.out'))
PY
python3 -I - "$W/job.out" "$GOLD" "$T/pat370.txt" "$T/p5370.txt" <<'PY'
import re, sys
text = open(sys.argv[1], 'rb').read().decode('latin-1')
for s in ('PCOM', 'PINT'):
    m = re.search(rf'PASC370\s+{s}\s+\S+\s+(RC= \d+|AB \S+)', text)
    print(s, m.group(1) if m else 'did not run')
m = re.search(r'@@PASC370 BEGIN PINT *\r?\n(.*?)\n?[^\n]*@@PASC370 END PINT', text, re.S)
if not m:
    print('FAIL: no output from PINT'); sys.exit(1)
o = [l.rstrip('\r').rstrip() for l in m.group(1).replace('\f', '').split('\n')]
g = [l.rstrip() for l in open(sys.argv[2], encoding='latin-1').read().split('\n')]
while o and not o[-1]: o.pop()
while g and not g[-1]: g.pop()
# P5's own first line names its version; pat370.txt counts lines of the
# PAT's output, which here starts after P5's banner (5 lines)
ok = {int(l.split()[0]) + 5 for l in open(sys.argv[3]) if l.strip() and l[0] != '#'}
# and the lines p5370.txt lists: P5's own little-endian assumptions
ok5 = {int(l.split()[0]) for l in open(sys.argv[4]) if l.strip() and l[0] != '#'}
ok |= ok5
bad = 0
if len(g) != len(o):
    print(f'FAIL: {len(o)} lines, P5 has {len(g)}'); bad = 1
for i, (a, b) in enumerate(zip(g, o), 1):
    if i > 1 and a != b and i not in ok:
        if bad < 20: print(f'{i}: P5   {a}\n{i}: here {b}')
        bad += 1
if bad:
    print(f'FAIL: P5 built by pasc370, {bad} lines differ'); sys.exit(1)
print(f"P5 built by pasc370: the PAT through its compiler and interpreter "
      f"prints P5's {len(g)} lines, but for P5's version, the "
      f"{len(ok) - len(ok5)} pat370.txt lists and the {len(ok5)} p5370.txt does")
PY
