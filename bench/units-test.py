#!/usr/bin/env python3
"""units-test.py -- Turbo's units on MVS the way jcl/PASCLG.jcl tells a
user to use them: PASC.SRC is the program alone, its first line
{$MODE TURBO}{$UNITLIB}; PASC370 finds each unit it uses by name in
PASC370.UNITS (PASCLG's ULIB, which the run-time reads as the members
of the library, each after a mark line); IEWL takes the units' objects
from PASC370.UNITOBJ by INCLUDE cards in LKED.SYSIN.  Each program's
output must be its test's expected output (NAME.exp370, else NAME.exp).

clg-test.py installs the package first (PASC370, PASCRT, UNITS,
UNITOBJ).  Run from the repository root after `make mvs`."""
import os, re, sys
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import importlib
run370 = importlib.import_module('run370')
clg = importlib.import_module('clg-test')

REPO = clg.REPO
PROGS = ['tests/tp7/bpobjects.pas', 'tests/tp7/bppchar.pas', 'tests/tp/tpdos370.pas']


def units_of(src):
    """the units a program uses, and those they use: what to INCLUDE"""
    order = []
    def visit(u):
        if u in order: return
        f = run370.findunit(u, [os.path.join(REPO, 'units')])
        for v in run370.usesof(open(f).read()): visit(v)
        order.append(u)
    for u in run370.usesof(open(src).read()): visit(u)
    return order


def main():
    out = os.path.join(REPO, 'out', 'units-test')
    os.makedirs(out, exist_ok=True)
    clg.install(out)
    jcl = clg.JOBCARD + clg.proc()
    names = []
    for k, rel in enumerate(PROGS):
        src = os.path.join(REPO, rel)
        name = os.path.splitext(os.path.basename(src))[0].upper()[:8]
        names.append((f'R{k}', name, src))
        jcl += (f"//A{k:<7} EXEC PGM=IEBGENER\n//SYSPRINT DD DUMMY\n//SYSIN    DD DUMMY\n"
                f"//SYSUT1   DD DUMMY,DCB=(RECFM=VB,LRECL=255,BLKSIZE=3120)\n"
                f"//SYSUT2   DD DSN=&&OUT{k},DISP=(NEW,PASS),UNIT=SYSDA,\n"
                f"//            SPACE=(TRK,(10,10)),DCB=(RECFM=VB,LRECL=255,BLKSIZE=3120)\n")
        jcl += f"//R{k:<7} EXEC PASCLG\n//PASC.SRC DD *\n{{$MODE TURBO}}{{$UNITLIB}}\n"
        for line in open(src).read().rstrip('\n').split('\n'):
            jcl += run370.card(line) + '\n'
        jcl += "/*\n//LKED.SYSIN DD *\n"
        for u in units_of(src):
            jcl += f" INCLUDE UNITOBJ({u.upper()[:8]})\n"
        jcl += f"/*\n//GO.SYSPRINT DD DSN=&&OUT{k},DISP=(OLD,PASS)\n"
        for tag, body in (('B', f'{clg.MARK} BEGIN {name}'), ('P', None), ('E', f'{clg.MARK} END {name}')):
            jcl += (f"//{tag}{k:<7} EXEC PGM=IEBGENER,COND=EVEN\n"
                    f"//SYSPRINT DD DUMMY\n//SYSIN    DD DUMMY\n//SYSUT2   DD SYSOUT=Z\n")
            jcl += (f"//SYSUT1   DD *\n{body}\n/*\n" if body
                    else f"//SYSUT1   DD DSN=&&OUT{k},DISP=(OLD,DELETE)\n")
    deck = os.path.join(out, 'units-run.jcl')
    open(deck, 'w').write(jcl)
    listing = os.path.join(out, 'units-run.out')
    run370.run_deck(deck, listing)
    text = open(listing, 'rb').read().decode('latin-1')
    bad = 0
    for step, name, src in names:
        m = re.search(rf'{clg.MARK} BEGIN {name} *\r?\n(.*?)\n?[^\n]*{clg.MARK} END {name}', text, re.S)
        got = [l.rstrip() for l in (m.group(1).replace('\f', '') if m else '').split('\n')]
        while got and not got[-1]: got.pop()
        codes = re.findall(rf'PASCCLG\s+{step}\s+(PASC|ASM|LKED|GO)\s+\S+\s+(RC= \d+|AB \S+)', text)
        b = os.path.splitext(src)[0]
        exp = b + '.exp370' if os.path.exists(b + '.exp370') else b + '.exp'
        want = [l.rstrip() for l in open(exp).read().rstrip('\n').split('\n')]
        if want and want[-1].startswith('exit '): want.pop()
        if got == want and len(codes) == 4 and all(c == 'RC= 0000' for s, c in codes):
            print(f'{name}: OK')
        else:
            bad += 1
            print(f'{name}: FAIL {codes}')
            for l in [l for l in want if l not in got][:5]: print('   want:', l)
            for l in [l for l in got if l not in want][:5]: print('   got: ', l)
    print('units-test: ' + ('programs using Objects, Strings and Dos from PASC370.UNITS '
                            'and UNITOBJ compile, link and run' if not bad
                            else f'{bad} failed, see {listing}'))
    return 1 if bad else 0


if __name__ == '__main__':
    sys.exit(main())
