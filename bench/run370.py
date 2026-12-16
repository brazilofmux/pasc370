#!/usr/bin/env python3
"""run370.py -- compile Pascal programs on the host and run them on MVS.

    bench/run370.py [--out DIR] [--ddin NAME=FILE] [--ddout NAME] PROG.pas[:INPUT] ...

Each program is compiled by out/pasc370, assembled by as370 and linked by
cc370 with the run-time (out/rt, made by `make runtime`) into a load
module and its XMIT.  One job carries them all: for each, HEXIN (from
fort370, installed in HERC01.FORT370.UTIL) writes the XMIT back as a data
set, RECEIVE makes it a load library, and the GO step runs it with SYSIN
from INPUT (or DUMMY) and SYSPRINT to a temporary data set, which a last
step prints between marker lines.  Each program's output lands in
DIR/NAME.out (default bench/out), the step's completion in DIR/NAME.rc
("cond N", "ABEND Sxxx"); the job's whole listing in DIR/job.out.
--ddin NAME=FILE gives every GO step a DD NAME, FILE as instream data;
--ddout NAME a DD NAME to a temporary data set (VB 255), printed after
the run into DIR/PROG.NAME.

The runner is tk5-run (or RUNNER): it submits a deck and returns its
MSGCLASS=Z output.
"""
import os, re, subprocess, sys, time

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
RUNNER = os.environ.get('RUNNER', 'tk5-run')
RT = ['p7main.o', 'p7rt.o', 'p7stub.o', 'p7dos.o', 'p7dtoa.o']
JOBCARD = ("//PASC370  JOB (TEST),'PASC370',CLASS=A,MSGCLASS=Z,REGION=8192K,\n"
           "//         USER=HERC01,PASSWORD=@HERC01PW@\n")
MARK = '@@PASC370'

def sh(cmd, **kw):
    r = subprocess.run(cmd, capture_output=True, text=True, **kw)
    return r

COBC = os.environ.get('COBC', os.path.expanduser('~/cobc370/src/cobc370'))
F77 = os.environ.get('F77', os.path.expanduser('~/fort370/out/f77'))

MODE = '{$MODE TURBO}'

def usesof(text):
    """the units a Turbo Pascal text uses, lower case, comments and
    strings aside"""
    out, i, n = [], 0, len(text)
    s = []
    while i < n:
        c = text[i]
        if c == '{':
            j = text.find('}', i); i = n if j < 0 else j + 1; s.append(' '); continue
        if text.startswith('(*', i):
            j = text.find('*)', i + 2); i = n if j < 0 else j + 2; s.append(' '); continue
        if c == "'":
            j = text.find("'", i + 1); i = n if j < 0 else j + 1; s.append(' '); continue
        s.append(c); i += 1
    words = re.findall(r"[a-z0-9_]+|;|,", ''.join(s).lower())
    for k, w in enumerate(words):
        if w == 'uses':
            for v in words[k + 1:]:
                if v == ';': break
                if v != ',': out.append(v)
    return out

def readtext(path):
    """a Turbo text up to its ^Z, as TP reads one"""
    return open(path).read().split('\x1a')[0]

def lookfor(name, dirs):
    """the file {$I name} means: beside the including file or the
    program, any case, .pas if it has no extension; or None"""
    name = re.sub(r'^[A-Za-z]:', '', name.replace('\\', '/'))
    if not name: return None
    if '.' not in os.path.basename(name): name += '.pas'
    for d in dirs:
        d = os.path.join(d, os.path.dirname(name))
        if os.path.isdir(d):
            for f in sorted(os.listdir(d)):
                if f.lower() == os.path.basename(name).lower():
                    return os.path.join(d, f)
    return None

def expand(text, path, top, name='', depth=0):
    """text (of the file path) with the files it includes ({$I name}) in
    their places, each between {$INCTEXT name} and {$INCEND line name},
    by which p7 tells an error at the file's own line.  One not found is
    left for p7 to refuse: an {$IFDEF} may pass it over"""
    if depth > 15:
        raise SystemExit(f'run370: include files nested too deeply: {name}')
    dirs = [os.path.dirname(os.path.abspath(path))] + top
    out, i, n = [], 0, len(text)
    while i < n:
        m = re.compile(r"\{|'|\(\*").search(text, i)
        if not m:
            out.append(text[i:]); break
        a = m.start()
        out.append(text[i:a])
        if m.group() == "'":            # a string ends with its line
            e = re.compile(r"'|(?=\n)").search(text, a + 1)
            e = e.end() if e else n
        else:
            close = '}' if m.group() == '{' else '*)'
            e = text.find(close, m.end())
            e = n if e < 0 else e + len(close)
            inc = re.match(r'\$[iI][ \t]+([^\s}*]+)', text[m.end():e])
            f = inc and lookfor(inc.group(1), dirs)
            if f:
                body = expand(readtext(f), f, top, inc.group(1), depth + 1)
                if not body.endswith('\n'): body += '\n'
                out.append('{$INCTEXT %s}\n%s{$INCEND %d %s}' %
                           (inc.group(1), body, text.count('\n', 0, a) + 1, name))
                i = e
                continue
        out.append(text[a:e])
        i = e
    return ''.join(out)

def findunit(u, dirs):
    for d in dirs:
        if os.path.isdir(d):
            for f in os.listdir(d):
                if f.lower() == u + '.pas':
                    return os.path.join(d, f)
    # not found: left out of the stream, and p7 says so if the
    # program does use it ({$IFDEF}'d uses are followed both ways)
    return None

def unitstream(main, order, need):
    """p7's one text: {$MODE TURBO}, each needed unit after a
    {$UNITTEXT} mark (dependencies first), then the main text after
    {$MAINTEXT}; order is of (unit, file, text)"""
    t = MODE + '\n'
    for u, f, text in order:
        if u in need:
            t += '{$UNITTEXT %s}\n' % u + text.rstrip('\n') + '\n'
    return t + '{$MAINTEXT}\n' + main

def unitplan(src):
    """a Turbo program's units: (main text, [(unit, file, its stream)])
    or None when it uses none and includes no file"""
    text = open(src).read()
    if not text.startswith(MODE):
        return None
    here = os.path.dirname(os.path.abspath(src))
    # the harness compiles a Turbo test from a copy, its includes not
    # beside it
    top = [here] + [os.path.join(ROOT, 'tests', d) for d in ('tp', 'tperr', 'tp7')]
    main = text[len(MODE):].split('\x1a')[0]
    full = expand(main, src, top)
    if not usesof(full) and full == main:
        return None
    main = full
    dirs = [os.path.dirname(os.path.abspath(src)),
            os.path.join(os.path.dirname(os.path.abspath(src)), 'units'),
            os.path.join(ROOT, 'tests', 'tp', 'units'),
            os.path.join(ROOT, 'tests', 'tp7', 'units'),
            os.path.join(ROOT, 'units')]
    order, deps, state = [], {}, {}
    def visit(u):
        if state.get(u) == 2: return
        if state.get(u) == 1: raise SystemExit(f'run370: units use each other: {u}')
        state[u] = 1
        f = findunit(u, dirs)
        deps[u] = set()
        if f is None:
            state[u] = 2
            return
        text = expand(readtext(f), f, top)
        for v in usesof(text):
            visit(v)
            if v in deps:
                deps[u] |= {v} | deps[v]
        state[u] = 2
        order.append((u, f, text))
    for u in usesof(main):
        visit(u)
    units = [(u, f, unitstream(text, order, deps[u])) for u, f, text in order]
    return unitstream(main, order, {u for u, f, text in order}), units

def turbounits(src, work, name):
    """a Turbo program that uses units: each unit compiled apart (with
    the units it needs ahead of it), the program after all of them; the
    program's stream path and the units' objects, or (src, [])"""
    plan = unitplan(src)
    if plan is None:
        return src, [], None
    mstream, units = plan
    objs = []
    for u, f, ustream in units:
        us = os.path.join(work, f'{name}.u.{u}.pas')
        open(us, 'w').write(ustream)
        ua = os.path.join(work, f'{name}.u.{u}.asm')
        r = sh([os.path.join(ROOT, 'out', 'pasc370'), us, ua])
        last = open(ua).read().rstrip('\n').split('\n')[-1] if os.path.exists(ua) else ''
        if last != '* pasc370: 0 errors':
            return None, None, f'compile unit {u}: ' + r.stdout.strip()
        r = sh(['as370', '-o', os.path.join(work, f'{name}.u.{u}.o'), ua])
        if r.returncode != 0:
            return None, None, f'assemble unit {u}: ' + r.stdout[-2000:] + r.stderr[-2000:]
        objs.append(f'{name}.u.{u}.o')
    ms = os.path.join(work, f'{name}.main.pas')
    open(ms, 'w').write(mstream)
    return ms, objs, None

def build(src, name, work):
    """src -> work/NAME.xmit, or an error message"""
    if src.endswith('.xmit'):
        # a module linked elsewhere: its member is its file's name
        import shutil
        shutil.copy(src, os.path.join(work, name + '.xmit'))
        return None
    if src.endswith('.c'):
        r = sh(['cc370', '-O1', '-o', name, os.path.abspath(src),
                '-Wl,--sparse-text', '-flinker-output=xmit'], cwd=work)
        if r.returncode != 0: return 'cc370: ' + r.stdout + r.stderr
        return None
    psrc, uobjs, err = turbounits(src, work, name)
    if err:
        return err
    asm = os.path.join(work, name + '.asm')
    r = sh([os.path.join(ROOT, 'out', 'pasc370'), psrc, asm])
    if r.returncode != 0 or not os.path.exists(asm):
        return 'compile: ' + r.stdout + r.stderr
    last = open(asm).read().rstrip('\n').split('\n')[-1]
    if last != '* pasc370: 0 errors':
        return 'compile: ' + r.stdout.strip()
    obj = os.path.join(work, name + '.o')
    r = sh(['as370', '-o', obj, asm])
    if r.returncode != 0:
        return 'assemble: ' + r.stdout[-2000:] + r.stderr[-2000:]
    objs = [name + '.o'] + uobjs
    # a segment beside the program (NAME.seg) is compiled and linked too
    seg = os.path.splitext(src)[0] + '.seg'
    if os.path.exists(seg):
        sasm = os.path.join(work, name + '.seg.asm')
        r = sh([os.path.join(ROOT, 'out', 'pasc370'), seg, sasm])
        last = open(sasm).read().rstrip('\n').split('\n')[-1] if os.path.exists(sasm) else ''
        if last != '* pasc370: 0 errors':
            return 'compile segment: ' + r.stdout.strip()
        r = sh(['as370', '-o', os.path.join(work, name + '.seg.o'), sasm])
        if r.returncode != 0:
            return 'assemble segment: ' + r.stdout[-2000:] + r.stderr[-2000:]
        objs.append(name + '.seg.o')
    # FORTRAN beside it (NAME.f), compiled by fort370 for fortran calls
    ftn = os.path.splitext(src)[0] + '.f'
    if os.path.exists(ftn):
        fasm = os.path.join(work, name + '.f.asm')
        r = sh([F77, ftn, fasm])
        if r.returncode != 0:
            return 'fort370: ' + r.stdout[-2000:] + r.stderr[-2000:]
        r = sh(['as370', '-o', os.path.join(work, name + '.f.o'), fasm])
        if r.returncode != 0:
            return 'assemble fortran: ' + r.stdout[-2000:] + r.stderr[-2000:]
        objs.append(name + '.f.o')
    # COBOL beside it (NAME.cbl), compiled by cobc370
    cbl = os.path.splitext(src)[0] + '.cbl'
    if os.path.exists(cbl):
        casm = os.path.join(work, name + '.cbl.asm')
        r = sh([COBC, cbl, '-o', casm])
        if r.returncode != 0:
            return 'cobc370: ' + r.stdout[-2000:] + r.stderr[-2000:]
        r = sh(['as370', '-o', os.path.join(work, name + '.cbl.o'), casm])
        if r.returncode != 0:
            return 'assemble cobol: ' + r.stdout[-2000:] + r.stderr[-2000:]
        objs.append(name + '.cbl.o')
    rt = [os.path.join(ROOT, 'out', 'rt', f) for f in RT]
    r = sh(['cc370', '-o', name] + objs + rt +
           ['-Wl,--sparse-text', '-flinker-output=xmit'], cwd=work)
    if r.returncode != 0 or not os.path.exists(os.path.join(work, name + '.xmit')):
        return 'link: ' + r.stdout[-2000:] + r.stderr[-2000:]
    return None

PRT = os.path.expanduser(os.environ.get('TK5_PRT', '~/tk5/prt/prt00f.txt'))

def run_deck(deck, out):
    """Submit through the runner; then, since JES2 may still be printing
    the steps' output when the runner returns, wait for the printer file
    to hold the job's END JOB trailer and be still, and take the job from
    its JES2 log to that trailer, form feeds and all (fort370's
    bench/ship.py does the same).  The job is found by its own $HASP373
    line, which carries its time and number: the JES2 log's heading is
    every job's.  A long job's printing can outlast any fixed wait, so
    the wait is PRT_WAIT seconds (an hour); if it runs out, the runner's
    text stands, its form feeds made line ends, and this says so."""
    r = sh([RUNNER, deck, out])
    if r.returncode != 0:
        sys.exit(f'{RUNNER} failed: {r.stderr[-400:]}')
    text = open(out, 'rb').read()
    m = re.search(rb'JOB (\d+)', text)
    if not m or not os.path.exists(PRT): return
    job = m.group(1)
    st = re.search(rb'[^\n]*JOB +' + job + rb' +\$HASP373[^\n]*', text)
    anchor = st.group(0).strip() if st else text[:200].split(b'\n')[0]
    trailer = re.compile(rb'\*\*\*\*Z\s+END\s+JOB\s+' + job + rb'\s')
    deadline = time.time() + int(os.environ.get('PRT_WAIT', '3600'))
    last = -1
    still = 0
    while time.time() < deadline:
        size = os.path.getsize(PRT)
        if size == last: still += 1
        else: still = 0; last = size
        if still >= 3:
            prt = open(PRT, 'rb').read()
            at = prt.rfind(anchor)
            if at >= 0:
                start = prt.rfind(b'J E S 2   J O B   L O G', 0, at)
                start = prt.rfind(b'\n', 0, start) + 1 if start >= 0 else at
                tail = prt[start:]
                ends = [mm.end() for mm in trailer.finditer(tail)]
                if ends:
                    e = ends[-1]
                    nl = tail.find(b'\n', e)
                    open(out, 'wb').write(tail[:nl + 1 if nl >= 0 else len(tail)])
                    return
        time.sleep(2)
    print(f'run370: job {job.decode()} not whole on {PRT} in time; '
          f"the runner's text stands", file=sys.stderr)

def hex_cards(data):
    h = data.hex().upper()
    return '\n'.join(h[i:i+64] for i in range(0, len(h), 64)) + '\n'

def card(text):
    return text[:80]

def install_jcl(k, name, out):
    """steps that put work/NAME.xmit on the guest as load library
    HERC01.PASC370.L<k>"""
    jcl = ''
    jcl += (f"//DEL{k}     EXEC PGM=IEFBR14\n"
            f"//DD1      DD DSN=HERC01.PASC370.X{k},DISP=(MOD,DELETE),\n"
            f"//            SPACE=(TRK,(1)),UNIT=SYSDA\n"
            f"//DD2      DD DSN=HERC01.PASC370.L{k},DISP=(MOD,DELETE),\n"
            f"//            SPACE=(TRK,(1)),UNIT=SYSDA\n"
            f"//HEX{k}     EXEC PGM=HEXIN,REGION=1024K\n"
            f"//STEPLIB  DD DSN=HERC01.FORT370.UTIL,DISP=SHR\n"
            f"//SYSPRINT DD SYSOUT=Z\n"
            f"//SYSTERM  DD SYSOUT=Z\n"
            f"//SYSUT2   DD DSN=HERC01.PASC370.X{k},DISP=(NEW,CATLG),UNIT=SYSDA,\n"
            f"//            SPACE=(CYL,(5,5)),DCB=(RECFM=FB,LRECL=80,BLKSIZE=3120)\n"
            f"//SYSIN    DD *\n")
    jcl += hex_cards(open(os.path.join(out, name + '.xmit'), 'rb').read())
    jcl += (f"/*\n"
            f"//RCV{k}     EXEC PGM=IKJEFT01,DYNAMNBR=60,COND=(0,NE,HEX{k})\n"
            f"//SYSTSPRT DD SYSOUT=Z\n"
            f"//SYSPRINT DD SYSOUT=Z\n"
            f"//SYSTSIN  DD *\n"
            f"RECEIVE INDATASET('HERC01.PASC370.X{k}') -\n"
            f"  DATASET('HERC01.PASC370.L{k}') DIR(5) NOPROMPT\n"
            f"/*\n")
    return jcl

def main():
    args = sys.argv[1:]
    if args and args[0] == '--streams':
        # for tests/check-asm.sh: SRC's stream into OUT/main.pas and its
        # units' into OUT/UNIT.pas; each unit's file printed, a line each
        src, out = args[1], args[2]
        plan = unitplan(src)
        if plan is None:
            return 1
        os.makedirs(out, exist_ok=True)
        open(os.path.join(out, 'main.pas'), 'w').write(plan[0])
        for u, f, ustream in plan[1]:
            open(os.path.join(out, u + '.pas'), 'w').write(ustream)
            print(u, f)
        return 0
    out = os.path.join(ROOT, 'bench', 'out')
    progs = []
    ddin = []
    ddout = []
    while args:
        a = args.pop(0)
        if a == '--out': out = args.pop(0)
        elif a == '--ddin': ddin.append(args.pop(0).split('=', 1))
        elif a == '--ddout': ddout.append(args.pop(0).upper())
        else: progs.append(a)
    if not progs: sys.exit(__doc__)
    os.makedirs(out, exist_ok=True)
    jobs = []
    for k, p in enumerate(progs):
        src, _, inp = p.partition(':')
        name = re.sub(r'[^A-Z0-9]', '', os.path.splitext(os.path.basename(src))[0].upper())[:8] or 'P'
        if name[0].isdigit(): name = 'P' + name[:7]
        err = build(src, name, out)
        if err:
            open(os.path.join(out, name + '.rc'), 'w').write(err + '\n')
            print(name, err.split('\n')[0])
            continue
        # NAME.dd beside a test: DD names that get a scratch data set
        # each, printed after the program's own output
        ddf = os.path.splitext(src)[0] + '.dd'
        dds = open(ddf).read().split() if os.path.exists(ddf) else []
        jobs.append((k, name, inp, [d.upper() for d in dds]))
    if not jobs: return 1
    jcl = JOBCARD
    for k, name, inp, dds in jobs:
        jcl += install_jcl(k, name, out)
    for k, name, inp, dds in jobs:
        # SYSPRINT and SYSTERM are written empty first: a data set the
        # program never opens (an abend, or Turbo's halt, which writes
        # no SYSTERM) would otherwise have no end of file, and the step
        # that prints it would read what the track held before
        for dsn, trk in ((f'OUT{k}', 10), (f'TRM{k}', 5)):
            jcl += (f"//{('I' + dsn)[:8]:<8} EXEC PGM=IEBGENER,COND=EVEN\n"
                    f"//SYSPRINT DD DUMMY\n"
                    f"//SYSIN    DD DUMMY\n"
                    f"//SYSUT1   DD DUMMY,DCB=(RECFM=VB,LRECL=255,BLKSIZE=3120)\n"
                    f"//SYSUT2   DD DSN=&&{dsn},DISP=(NEW,PASS),UNIT=SYSDA,\n"
                    f"//            SPACE=(TRK,({trk},{trk})),\n"
                    f"//            DCB=(RECFM=VB,LRECL=255,BLKSIZE=3120)\n")
        jcl += (f"//GO{k}      EXEC PGM={name},REGION=8192K,COND=EVEN,TIME={os.environ.get('GOTIME', '(0,30)')}\n"
                f"//STEPLIB  DD DSN=HERC01.PASC370.L{k},DISP=SHR\n"
                f"//SYSPRINT DD DSN=&&OUT{k},DISP=(OLD,PASS)\n"
                f"//SYSTERM  DD DSN=&&TRM{k},DISP=(OLD,PASS)\n"
                f"//SYSUDUMP DD {os.environ.get('DUMP', 'DUMMY')}\n")
        for dn, f in ddin:
            jcl += f"//{dn.upper():<8} DD *\n"
            for line in open(f).read().split('\n'):
                jcl += card(line) + '\n'
            jcl += "/*\n"
        for i, dn in enumerate(ddout):
            jcl += (f"//{dn:<8} DD DSN=&&D{k}X{i},DISP=(NEW,PASS),UNIT=SYSDA,\n"
                    f"//            SPACE=(CYL,(5,5)),\n"
                    f"//            DCB=(RECFM=VB,LRECL=255,BLKSIZE=3120)\n")
        for i, dn in enumerate(dds):
            jcl += (f"//{dn:<8} DD DSN=&&T{k}X{i},DISP=(NEW,PASS),UNIT=SYSDA,\n"
                    f"//            SPACE=(CYL,(1,1)),\n"
                    f"//            DCB=(RECFM=VB,LRECL=255,BLKSIZE=3120)\n")
        if inp:
            jcl += "//SYSIN    DD *\n"
            for line in open(inp).read().split('\n'):
                jcl += card(line) + '\n'
            jcl += "/*\n"
        else:
            jcl += "//SYSIN    DD DUMMY\n"
        steps = ([('B', None, name), ('P', f'&&OUT{k}', name)] +
                 [('P', f'&&T{k}X{i}', name) for i in range(len(dds))] +
                 [('E', None, name)] +
                 # SYSTERM: run-time errors and tracebacks, NAME.term
                 [('B', None, f'{name}.SYSTERM'), ('P', f'&&TRM{k}', ''),
                  ('E', None, f'{name}.SYSTERM')])
        for i, dn in enumerate(ddout):
            steps += [('B', None, f'{name}.{dn}'), ('P', f'&&D{k}X{i}', ''), ('E', None, f'{name}.{dn}')]
        for si, (tag, dsn, mk) in enumerate(steps):
            tag = tag + str(si)
            jcl += (f"//{tag + 'J' + str(k):<8} EXEC PGM=IEBGENER,COND=EVEN\n"
                    f"//SYSPRINT DD DUMMY\n"
                    f"//SYSIN    DD DUMMY\n"
                    f"//SYSUT2   DD SYSOUT=Z\n")
            if dsn:
                jcl += f"//SYSUT1   DD DSN={dsn},DISP=(OLD,DELETE)\n"
            else:
                word = 'BEGIN' if tag[0] == 'B' else 'END'
                jcl += f"//SYSUT1   DD *\n{MARK} {word} {mk}\n/*\n"
    deck = os.path.join(out, 'job.jcl')
    open(deck, 'w').write(jcl)
    joblist = os.path.join(out, 'job.out')
    run_deck(deck, joblist)
    text = open(joblist, 'rb').read().decode('latin-1')
    fails = 0
    for k, name, inp, dds in jobs:
        m = re.search(rf'{MARK} BEGIN {name} *\r?\n(.*?)\n?[^\n]*{MARK} END {name}', text, re.S)
        body = m.group(1) if m else ''
        # drop the printer's form feeds and carriage control remnants
        body = '\n'.join(l.rstrip('\r') for l in body.replace('\f', '').split('\n'))
        open(os.path.join(out, name + '.out'), 'w').write(body + '\n' if m and body else '')
        for dn in ['SYSTERM'] + ddout:
            mm = re.search(rf'{MARK} BEGIN {name}\.{dn} *\r?\n(.*?)\n?[^\n]*{MARK} END {name}\.{dn}', text, re.S)
            b = mm.group(1).replace('\f', '') if mm else ''
            b = '\n'.join(l.rstrip('\r') for l in b.split('\n'))
            open(os.path.join(out, name + '.' + dn), 'w').write(b + '\n' if b else '')
        cc = re.search(rf'IEF142I PASC370\s+GO{k}\s+-\s+STEP WAS EXECUTED - COND CODE (\d+)', text)
        ab = re.search(rf'PASC370\s+GO{k}\s+-\s+ABEND (\S+)', text) or \
             re.search(rf'IEF450I PASC370 GO{k} - ABEND (\S+)', text)
        rc = 'cond ' + cc.group(1) if cc else ('ABEND ' + ab.group(1) if ab else '?')
        open(os.path.join(out, name + '.rc'), 'w').write(rc + '\n')
        print(name, rc)
        if rc != 'cond 0000': fails += 1
    return 1 if fails else 0

if __name__ == '__main__':
    sys.exit(main())
