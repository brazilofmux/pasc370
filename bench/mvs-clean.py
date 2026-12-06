#!/usr/bin/env python3
"""mvs-clean.py -- delete the data sets the Turbo tests make on MVS.

A Turbo program's assign(f, 'NAME.DAT') is a data set, HERC01.NAME.DAT
(the run-time puts the job's user id in front, as TSO puts its prefix,
and takes a DOS path's directories as qualifiers), and so is a stream's
Init('name'); they outlive the job.  Left there, they make one run of
the tests depend on the last (a test may rely on a file's absence), and
they clutter the user's catalog.  tests/run-tests.sh runs this before
and after the tests: one IDCAMS job deleting every such name the
tests/tp, tp7 and tperr sources write, those not there skipped.

Run from the repository root."""
import glob, os, re, sys
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import run370

REPO = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
USER = 'HERC01'
NAMED = re.compile(r"(?:assign\s*\(\s*\w+|rename\s*\(\s*\w+|\.init)\s*\(?\s*,?\s*'([^']*)'",
                   re.I)
DEVICES = {'', 'CON', 'NUL', 'PRN', 'LPT1', 'LPT2', 'LPT3'}


def dsname(n):
    """the data set the run-time makes of a Turbo file name (mvsname in
    runtime/p7rt.c), or None for a device, a DD or a quoted name"""
    n = n.strip()
    if n.upper() in DEVICES or n.upper().startswith('DD:') or n.startswith("'"):
        return None
    if len(n) > 2 and n[0].isalpha() and n[1] == ':':
        n = n[2:]
    n = n.lstrip('\\/').replace('\\', '.').replace('/', '.').upper()
    q = n.split('.')
    if not all(re.fullmatch(r'[A-Z@#$][A-Z0-9@#$-]{0,7}', x) for x in q):
        return None                     # not a name MVS can hold
    return f'{USER}.{n}'[:44]


def names():
    out = set()
    for f in sorted(glob.glob(os.path.join(REPO, 'tests', 'tp*', '*.pas'))):
        for m in NAMED.finditer(open(f, errors='replace').read()):
            d = dsname(m.group(1))
            if d: out.add(d)
    return sorted(out)


def main():
    ds = names()
    jcl = ("//PASCCLN  JOB (TEST),'PASC370 CLEAN',CLASS=A,MSGCLASS=Z,\n"
           "//         USER=HERC01,PASSWORD=@HERC01PW@\n"
           "//CLEAN    EXEC PGM=IDCAMS\n//SYSPRINT DD SYSOUT=Z\n//SYSIN    DD *\n")
    for d in ds:
        jcl += f" DELETE {d} NONVSAM\n"
    jcl += " SET MAXCC = 0\n/*\n"
    out = os.path.join(REPO, 'out', 'mvs-clean')
    os.makedirs(out, exist_ok=True)
    deck = os.path.join(out, 'clean.jcl')
    open(deck, 'w').write(jcl)
    listing = os.path.join(out, 'clean.out')
    run370.run_deck(deck, listing)
    text = open(listing, 'rb').read().decode('latin-1')
    gone = re.findall(r'IDC0550I ENTRY \(A\) (\S+) DELETED', text)
    print(f'mvs-clean: {len(ds)} names the tests write; '
          f'{len(gone)} were on MVS and are deleted' +
          (': ' + ' '.join(gone) if gone else ''))


if __name__ == '__main__':
    main()
