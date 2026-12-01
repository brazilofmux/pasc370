#!/usr/bin/env python3
"""clg-test.py [--no-install] [--out DIR] [--ddin NAME=FILE] [--ddout NAME]
PROG.pas[:INPUT] ... -- the MVS
package used as jcl/PASCLG.jcl says: PASC370 compiles on the guest,
IFOX00 assembles, IEWL links with PASCRT, the program runs; no host in
the loop but to submit the job.

  1. install: out/mvs/PASC370.xmit RECEIVEd into HERC01.PASC370.LOAD
     and PASCRT.xmit into HERC01.PASC370.PASCRT (through fort370's
     HEXIN, as bench/run370.py does);
  2. jobs of up to 25 programs: PASCLG as an instream procedure, one
     invocation a program, its source //PASC.SRC DD *, its input
     //GO.SYSIN DD *, and GO's SYSPRINT to a temporary data set that a
     step after prints between marker lines;
  3. each program's output in DIR/NAME.out and the steps' codes in
     DIR/NAME.rc ("PASC 0 ASM 0 LKED 0 GO 0", or the first that failed).

--ddin NAME=FILE gives every GO step a DD NAME, FILE as instream data;
--ddout NAME a DD NAME to a temporary data set (VB 255), printed after
the run into DIR/PROG.NAME (bench/selfhost-mvs.sh uses both).

Run from the repository root after `make mvs`."""
import os, re, sys
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import importlib
run370 = importlib.import_module('run370')

REPO = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
JOBCARD = ("//PASCCLG  JOB (TEST),'PASC370 CLG',CLASS=A,MSGCLASS=Z,\n"
           "//         USER=HERC01,PASSWORD=@HERC01PW@\n")
MARK = run370.MARK


def install(out):
    jcl = JOBCARD
    for k, (xm, dsn) in enumerate((('PASC370.xmit', 'HERC01.PASC370.LOAD'),
                                   ('PASCRT.xmit', 'HERC01.PASC370.PASCRT'),
                                   ('UNITS.xmit', 'HERC01.PASC370.UNITS'),
                                   ('UNITOBJ.xmit', 'HERC01.PASC370.UNITOBJ'))):
        jcl += (f"//DEL{k}     EXEC PGM=IEFBR14\n"
                f"//DD1      DD DSN=HERC01.PASC370.INSTX{k},DISP=(MOD,DELETE),\n"
                f"//            SPACE=(TRK,(1)),UNIT=SYSDA\n"
                f"//DD2      DD DSN={dsn},DISP=(MOD,DELETE),\n"
                f"//            SPACE=(TRK,(1)),UNIT=SYSDA\n"
                f"//HEX{k}     EXEC PGM=HEXIN,REGION=1024K\n"
                f"//STEPLIB  DD DSN=HERC01.FORT370.UTIL,DISP=SHR\n"
                f"//SYSPRINT DD SYSOUT=Z\n"
                f"//SYSTERM  DD SYSOUT=Z\n"
                f"//SYSUT2   DD DSN=HERC01.PASC370.INSTX{k},DISP=(NEW,CATLG),\n"
                f"//            UNIT=SYSDA,SPACE=(CYL,(5,5)),\n"
                f"//            DCB=(RECFM=FB,LRECL=80,BLKSIZE=3120)\n"
                f"//SYSIN    DD *\n")
        jcl += run370.hex_cards(open(os.path.join(REPO, 'out', 'mvs', xm), 'rb').read())
        jcl += (f"/*\n"
                f"//RCV{k}     EXEC PGM=IKJEFT01,DYNAMNBR=60,COND=(0,NE,HEX{k})\n"
                f"//SYSTSPRT DD SYSOUT=Z\n"
                f"//SYSPRINT DD SYSOUT=Z\n"
                f"//SYSTSIN  DD *\n"
                f"RECEIVE INDATASET('HERC01.PASC370.INSTX{k}') -\n"
                f"  DATASET('{dsn}') NOPROMPT\n"
                f"/*\n")
    deck = os.path.join(out, 'install.jcl')
    open(deck, 'w').write(jcl)
    run370.run_deck(deck, os.path.join(out, 'install.out'))
    text = open(os.path.join(out, 'install.out'), 'rb').read().decode('latin-1')
    ok = len(re.findall(r'PASCCLG\s+RCV\d\s+IKJEFT01\s+RC= 0000', text))
    if ok != 4:
        sys.exit(f'clg-test: install failed, see {out}/install.out')
    print('installed HERC01.PASC370.LOAD, PASCRT, UNITS and UNITOBJ')


def proc():
    """jcl/PASCLG.jcl and PASCC.jcl without their comment cards, to go
    instream"""
    return ''.join(l for p in ('PASCLG.jcl', 'PASCC.jcl')
                   for l in open(os.path.join(REPO, 'jcl', p))
                   if not l.startswith('//*'))


def run(progs, out, ddin=(), ddout=()):
    jcl = JOBCARD + proc()
    names = []
    for k, (src, inp) in enumerate(progs):
        name = re.sub(r'[^A-Z0-9]', '', os.path.splitext(os.path.basename(src))[0].upper())[:8]
        if not name or name[0].isdigit(): name = ('P' + name)[:8]
        step = f'R{k}'
        names.append((step, name))
        # GO's output data set is made first, empty but with its end
        # written, so the step that prints it finds it even when a failed
        # compile kept GO from running (a missing &&OUT is a JCL error
        # that ends the job)
        jcl += (f"//A{k:<7} EXEC PGM=IEBGENER\n"
                f"//SYSPRINT DD DUMMY\n//SYSIN    DD DUMMY\n"
                f"//SYSUT1   DD DUMMY,DCB=(RECFM=VB,LRECL=255,BLKSIZE=3120)\n"
                f"//SYSUT2   DD DSN=&&OUT{k},DISP=(NEW,PASS),UNIT=SYSDA,\n"
                f"//            SPACE=(TRK,(10,10)),\n"
                f"//            DCB=(RECFM=VB,LRECL=255,BLKSIZE=3120)\n")
        for i, dn in enumerate(ddout):
            jcl += (f"//A{k}X{i:<5} EXEC PGM=IEBGENER\n"
                    f"//SYSPRINT DD DUMMY\n//SYSIN    DD DUMMY\n"
                    f"//SYSUT1   DD DUMMY,DCB=(RECFM=VB,LRECL=255,BLKSIZE=3120)\n"
                    f"//SYSUT2   DD DSN=&&D{k}X{i},DISP=(NEW,PASS),UNIT=SYSDA,\n"
                    f"//            SPACE=(CYL,(5,5)),\n"
                    f"//            DCB=(RECFM=VB,LRECL=255,BLKSIZE=3120)\n")
        # a segment beside it (NAME.seg): PASCC on the guest, its deck
        # to the link
        seg = os.path.splitext(src)[0] + '.seg'
        if os.path.exists(seg):
            jcl += f"//S{k:<7} EXEC PASCC\n//PASC.SRC DD *\n"
            for line in open(seg).read().split('\n'):
                jcl += run370.card(line) + '\n'
            jcl += ("/*\n"
                    f"//ASM.SYSGO DD DSN=&&SG{k},DISP=(NEW,PASS),UNIT=SYSDA,\n"
                    f"//            SPACE=(TRK,(10,10)),\n"
                    f"//            DCB=(RECFM=FB,LRECL=80,BLKSIZE=3120)\n")
        # a Turbo program's units: each compiled by PASCC from its own
        # stream (the units it uses ahead of it), its deck to the link;
        # the program from its stream, all of them ahead of it
        plan = run370.unitplan(src)
        text = open(src).read()
        udecks = []
        if plan:
            text, units = plan
            for j, (u, f, ustream) in enumerate(units):
                jcl += f"//U{k}X{j:<5} EXEC PASCC\n//PASC.SRC DD *\n"
                for line in ustream.split('\n'):
                    jcl += run370.card(line) + '\n'
                jcl += ("/*\n"
                        f"//ASM.SYSGO DD DSN=&&U{k}X{j},DISP=(NEW,PASS),UNIT=SYSDA,\n"
                        f"//            SPACE=(TRK,(10,10)),\n"
                        f"//            DCB=(RECFM=FB,LRECL=80,BLKSIZE=3120)\n")
                udecks.append(f'&&U{k}X{j}')
        jcl += f"//{step:<8} EXEC PASCLG\n//PASC.SRC DD *\n"
        for line in text.split('\n'):
            jcl += run370.card(line) + '\n'
        jcl += "/*\n"
        # the segment's and units' decks: each a DD of LKED, named by an
        # INCLUDE card (a DD added to a procedure step takes no
        # concatenation after it)
        decks = ([f'&&SG{k}'] if os.path.exists(seg) else []) + udecks
        if decks:
            jcl += "//LKED.SYSIN DD *\n"
            for i in range(len(decks)):
                jcl += f" INCLUDE OBJ{i}\n"
            jcl += "/*\n"
            for i, dk in enumerate(decks):
                jcl += f"//LKED.OBJ{i:<4} DD DSN={dk},DISP=(OLD,DELETE)\n"
        jcl += f"//GO.SYSPRINT DD DSN=&&OUT{k},DISP=(OLD,PASS)\n"
        for dn, f in ddin:
            jcl += f"//GO.{dn.upper()} DD *\n"
            for line in open(f).read().split('\n'):
                jcl += run370.card(line) + '\n'
            jcl += "/*\n"
        for i, dn in enumerate(ddout):
            jcl += f"//GO.{dn} DD DSN=&&D{k}X{i},DISP=(OLD,PASS)\n"
        if inp:
            jcl += "//GO.SYSIN DD *\n"
            for line in open(inp).read().split('\n'):
                jcl += run370.card(line) + '\n'
            jcl += "/*\n"
        prints = [(name, f'&&OUT{k}')] + [(f'{name}.{dn}', f'&&D{k}X{i}') for i, dn in enumerate(ddout)]
        for j, (mk, dsn) in enumerate(prints):
            for tag, body in (('B', f'{MARK} BEGIN {mk}'), ('P', None), ('E', f'{MARK} END {mk}')):
                jcl += (f"//{tag}{k}X{j:<5} EXEC PGM=IEBGENER,COND=EVEN\n"
                        f"//SYSPRINT DD DUMMY\n//SYSIN    DD DUMMY\n//SYSUT2   DD SYSOUT=Z\n")
                if body:
                    jcl += f"//SYSUT1   DD *\n{body}\n/*\n"
                else:
                    jcl += f"//SYSUT1   DD DSN={dsn},DISP=(OLD,DELETE)\n"
        # the run's load library, which PASCLG passes to the end of the
        # job, goes now: two dozen of them fill the work volumes.  MOD,
        # so that a library a failed compile never made is no JCL error
        jcl += (f"//Z{k:<7} EXEC PGM=IEFBR14,COND=EVEN\n"
                f"//DD1      DD DSN=&&LOAD,DISP=(MOD,DELETE),UNIT=SYSDA,\n"
                f"//            SPACE=(TRK,(1,1,1))\n")
    first = names[0][1] if names else 'none'
    deck = os.path.join(out, f'clg-{first}.jcl')
    open(deck, 'w').write(jcl)
    listing = os.path.join(out, f'clg-{first}.out')
    run370.run_deck(deck, listing)
    text = open(listing, 'rb').read().decode('latin-1')
    bad = 0
    for step, name in names:
        m = re.search(rf'{MARK} BEGIN {name} *\r?\n(.*?)\n?[^\n]*{MARK} END {name}', text, re.S)
        body = '\n'.join(l.rstrip('\r') for l in (m.group(1).replace('\f', '') if m else '').split('\n'))
        open(os.path.join(out, name + '.out'), 'w').write(body + '\n' if m and body else '')
        for dn in ddout:
            mm = re.search(rf'{MARK} BEGIN {name}\.{dn} *\r?\n(.*?)\n?[^\n]*{MARK} END {name}\.{dn}', text, re.S)
            b = '\n'.join(l.rstrip('\r') for l in (mm.group(1).replace('\f', '') if mm else '').split('\n'))
            open(os.path.join(out, name + '.' + dn), 'w').write(b + '\n' if mm and b else '')
        codes = []
        for s in ('PASC', 'ASM', 'LKED', 'GO'):
            c = re.search(rf'PASCCLG\s+{step}\s+{s}\s+\S+\s+(RC= (\d+)|AB (\S+))', text)
            if not c:
                codes.append(f'{s} skipped'); break
            codes.append(f'{s} {int(c.group(2))}' if c.group(2) else f'{s} ABEND {c.group(3)}')
            if c.group(3) or (s != 'GO' and int(c.group(2)) != 0): break
        rc = ' '.join(codes)
        open(os.path.join(out, name + '.rc'), 'w').write(rc + '\n')
        print(name, rc)
        if rc != 'PASC 0 ASM 0 LKED 0 GO 0': bad += 1
    return bad


def main():
    args = sys.argv[1:]
    out = os.path.join(REPO, 'out', 'clg')
    inst = True
    progs = []
    ddin, ddout = [], []
    while args:
        a = args.pop(0)
        if a == '--no-install': inst = False
        elif a == '--out': out = args.pop(0)
        elif a == '--ddin': ddin.append(args.pop(0).split('=', 1))
        elif a == '--ddout': ddout.append(args.pop(0).upper())
        else:
            src, _, inp = a.partition(':')
            progs.append((src, inp))
    os.makedirs(out, exist_ok=True)
    if inst: install(out)
    bad = 0
    # 9 steps a program, 2 more a unit; a job takes 255
    i = 0
    while i < len(progs):
        n, steps = 0, 0
        while i + n < len(progs) and n < 25:
            plan = run370.unitplan(progs[i + n][0])
            s = 9 + 2 * (len(plan[1]) if plan else 0)
            if steps + s > 250: break
            steps += s
            n += 1
        bad += run(progs[i:i + max(n, 1)], out, ddin, ddout)
        i += max(n, 1)
    return 1 if bad else 0


if __name__ == '__main__':
    sys.exit(main())
