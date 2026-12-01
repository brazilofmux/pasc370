#!/usr/bin/env python3
"""mkunits.py -- Turbo Pascal's units for MVS, as two libraries:

  out/mvs/UNITS.xmit    PASC370.UNITS, their source (FB 80): PASC370 on
                        MVS finds a used unit there by name, the library
                        on its ULIB DD (docs/INSTALL-MVS.txt)
  out/mvs/UNITOBJ.xmit  PASC370.UNITOBJ, each compiled (FB 80 object
                        decks), for IEWL to INCLUDE

Dos, Printer, Strings and Objects; not Crt, whose screens are ANSI
terminal sequences, nothing to a 3270 or a printer.  Each unit is
compiled as the harness compiles one (bench/run370.py): the units it
uses ahead of it, after {$UNITTEXT} marks, then its own text after
{$MAINTEXT}; by the cross compiler and as370, which PASC370 and IFOX00
on MVS match byte for byte (bench/selfhost-mvs.sh).  The TRANSMIT
files carry the build's pinned clock (LDDATE, LDTIME), so they
reproduce.

Run from the repository root after `make runtime`."""
import datetime, os, subprocess, sys
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import run370, xmitpds

REPO = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
UNITS = ['dos', 'printer', 'strings', 'objects']


# The compiler's EBCDIC (src/s370/gen.pas, initebc): cp037 but for four
# characters, which it takes as Hercules's card reader gives them, the
# way source reaches PASC370 on MVS.  The source library must be in the
# same characters, or PASC370 reads '[' in it as a character it does
# not know.
PASC = {'[': 0xAD, ']': 0xBD, '^': 0x5F, '|': 0x6A}


def records(path):
    """a text file's lines as FB 80 records in PASC370's EBCDIC"""
    lines = open(path, encoding='ascii').read().split('\n')
    if lines and lines[-1] == '': lines.pop()
    out = []
    for l in lines:
        out.append(bytes(PASC[c] if c in PASC else c.encode('cp037')[0]
                         for c in l.rstrip().ljust(80)))
    return out


def stream(u, text):
    """unit u's own compilation: the units it uses ahead of it"""
    dirs = [os.path.join(REPO, 'units')]
    order, seen = [], set()
    def visit(v):
        if v in seen: return
        seen.add(v)
        f = run370.findunit(v, dirs)
        if f is None: sys.exit(f'mkunits: {u} uses {v}, which is not in units/')
        for w in run370.usesof(open(f).read()): visit(w)
        order.append((v, f))
    for v in run370.usesof(text): visit(v)
    return run370.unitstream(text, order, {v for v, f in order})


def main():
    out = os.path.join(REPO, 'out', 'mvs')
    work = os.path.join(out, 'units')
    os.makedirs(work, exist_ok=True)
    src, obj = [], []
    for u in UNITS:
        path = os.path.join(REPO, 'units', u + '.pas')
        text = open(path).read()
        long = [i + 1 for i, l in enumerate(text.split('\n')) if len(l) > 72]
        if long: sys.exit(f'mkunits: {path}: lines past column 72: {long}')
        s = os.path.join(work, u + '.pas')
        open(s, 'w').write(stream(u, text))
        a, o = os.path.join(work, u + '.asm'), os.path.join(work, u + '.o')
        subprocess.run([os.path.join(REPO, 'out', 'pasc370'), s, a], capture_output=True)
        if open(a).read().rstrip('\n').split('\n')[-1] != '* pasc370: 0 errors':
            sys.exit(f'mkunits: unit {u} does not compile ({a})')
        r = subprocess.run(['as370', '-o', o, a], capture_output=True, text=True)
        if r.returncode != 0:
            sys.exit(f'mkunits: unit {u} does not assemble:\n' + r.stdout[-2000:])
        deck = open(o, 'rb').read()
        name = u.upper()[:8]
        src.append((name, records(path)))
        obj.append((name, [deck[i:i + 80] for i in range(0, len(deck), 80)]))
    ld, lt = os.environ.get('LDDATE'), os.environ.get('LDTIME')
    ftime = None
    if ld and lt:
        day = datetime.date(2000 + int(ld[:2]), 1, 1) + datetime.timedelta(days=int(ld[2:]) - 1)
        ftime = day.strftime('%Y%m%d') + lt
    for dsn, file, mems in (('IBMUSER.PASC370.UNITS', 'UNITS.xmit', src),
                            ('IBMUSER.PASC370.UNITOBJ', 'UNITOBJ.xmit', obj)):
        xm = xmitpds.xmit(dsn, mems, {}, ftime=ftime, user='IBMUSER', touser='DUMMY')
        if xmitpds.read(xm) != ({m: r for m, r in mems}, {}):
            sys.exit(f'mkunits: {file} does not read back as the library')
        open(os.path.join(out, file), 'wb').write(xm)
    print(f'mkunits: {", ".join(n for n, r in obj)}: out/mvs/UNITS.xmit (source), '
          f'out/mvs/UNITOBJ.xmit (objects)')


if __name__ == '__main__':
    main()
