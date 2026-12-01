#!/usr/bin/env python3
"""tape-test.py -- the MVS package installed from its tape, as
docs/INSTALL-MVS.txt says: out/mvs/PASC370.aws mounted on drive 480
(the Hercules console's devinit), one IEBCOPY job restoring the two
libraries as HERC01.PASC370.TAPE.LOAD and HERC01.PASC370.TAPE.PASCRT,
and PASCLG -- read from the tape's third file -- compiling, linking and
running a program with them.  It passes when the program prints what
it should.

Run from the repository root after `make mvs`, with TK5 up."""
import os, re, sys, threading, time
from urllib.parse import quote_plus
from urllib.request import urlopen
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import run370

REPO = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
CONSOLE = os.environ.get('HERC_CONSOLE', 'http://localhost:8038/cgi-bin/tasks/syslog')
HLOG = os.path.expanduser(os.environ.get('HERC_LOG', '~/tk5/log/3033.log'))
AWS = os.path.join(REPO, 'out', 'mvs', 'PASC370.aws')
JOBCARD = ("//PASCTAPE JOB (TEST),'PASC370 TAPE',CLASS=A,MSGCLASS=Z,\n"
           "//         USER=HERC01,PASSWORD=@HERC01PW@\n")


def console(cmd):
    urlopen(f"{CONSOLE}?command={quote_plus(cmd)}", timeout=10).read()


def mount_watcher(stop):
    """devinit again whenever MVS asks for the volume (IEF233A)"""
    seen = set()
    pos = os.path.getsize(HLOG)
    while not stop.is_set():
        with open(HLOG, 'rb') as f:
            f.seek(pos)
            data = f.read().decode('latin-1')
        for m in re.finditer(r'JOB +(\d+) +\*?IEF233A M 480,PASC70[^\n]*', data):
            if m.group(0) not in seen:
                seen.add(m.group(0))
                console(f'devinit 0480 {AWS}')
        time.sleep(2)


def main():
    out = os.path.join(REPO, 'out', 'tape')
    os.makedirs(out, exist_ok=True)
    pascclg = ''.join(l for l in open(os.path.join(REPO, 'jcl', 'PASCLG.jcl'))
                      if not l.startswith('//*'))
    for lib in ('LOAD', 'PASCRT', 'UNITS', 'UNITOBJ'):
        pascclg = pascclg.replace(f"'HERC01.PASC370.{lib}'", f"'HERC01.PASC370.TAPE.{lib}'")
        pascclg = pascclg.replace(f"HERC01.PASC370.{lib},", f"HERC01.PASC370.TAPE.{lib},")
    jcl = JOBCARD
    for dsn in ('HERC01.PASC370.TAPE.LOAD', 'HERC01.PASC370.TAPE.PASCRT',
                'HERC01.PASC370.TAPE.UNITS', 'HERC01.PASC370.TAPE.UNITOBJ'):
        jcl += (f"//DEL{dsn[-4:]}  EXEC PGM=IEFBR14\n"
                f"//DD1      DD DSN={dsn},DISP=(MOD,DELETE),\n"
                f"//            SPACE=(TRK,(1)),UNIT=SYSDA\n")
    jcl += """\
//RESTORE  EXEC PGM=IEBCOPY
//SYSPRINT DD SYSOUT=Z
//TAPE1    DD DSN=PASC370.LOAD,UNIT=TAPE,VOL=SER=PASC70,
//            LABEL=(1,SL),DISP=OLD
//TAPE2    DD DSN=PASC370.PASCRT,UNIT=TAPE,VOL=SER=PASC70,
//            LABEL=(2,SL),DISP=OLD
//LOADLIB  DD DSN=HERC01.PASC370.TAPE.LOAD,DISP=(NEW,CATLG),
//            UNIT=SYSDA,SPACE=(CYL,(3,1,10))
//PASCRT   DD DSN=HERC01.PASC370.TAPE.PASCRT,DISP=(NEW,CATLG),
//            UNIT=SYSDA,SPACE=(CYL,(2,1,100))
//TAPE5    DD DSN=PASC370.UNITS,UNIT=TAPE,VOL=SER=PASC70,
//            LABEL=(5,SL),DISP=OLD
//TAPE6    DD DSN=PASC370.UNITOBJ,UNIT=TAPE,VOL=SER=PASC70,
//            LABEL=(6,SL),DISP=OLD
//UNITS    DD DSN=HERC01.PASC370.TAPE.UNITS,DISP=(NEW,CATLG),
//            UNIT=SYSDA,SPACE=(CYL,(1,1,10))
//UNITOBJ  DD DSN=HERC01.PASC370.TAPE.UNITOBJ,DISP=(NEW,CATLG),
//            UNIT=SYSDA,SPACE=(CYL,(1,1,10))
//SYSUT3   DD UNIT=SYSDA,SPACE=(CYL,(1,1))
//SYSIN    DD *
 COPY INDD=TAPE1,OUTDD=LOADLIB
 COPY INDD=TAPE2,OUTDD=PASCRT
 COPY INDD=TAPE5,OUTDD=UNITS
 COPY INDD=TAPE6,OUTDD=UNITOBJ
/*
//PROC     EXEC PGM=IEBGENER,COND=(0,NE)
//SYSPRINT DD SYSOUT=Z
//SYSIN    DD DUMMY
//SYSUT1   DD DSN=PASCLG.JCL,UNIT=TAPE,VOL=SER=PASC70,
//            LABEL=(3,SL),DISP=OLD
//SYSUT2   DD SYSOUT=Z
"""
    jcl += pascclg
    jcl += """\
//RUN      EXEC PASCLG
//PASC.SRC DD *
program tape(output);
var i, s: integer;
begin
   s := 0;
   for i := 1 to 100 do s := s + i;
   writeln('installed from tape: ', s:1)
end.
/*
//RUN2     EXEC PASCLG
//PASC.SRC DD *
{$MODE TURBO}{$UNITLIB}
program tapeu;
uses strings;
var b: array [0..20] of char;
begin
   strcopy(b, 'from'); strcat(b, ' units');
   writeln(strupper(b), ' ', strlen(b))
end.
/*
//LKED.SYSIN DD *
 INCLUDE UNITOBJ(STRINGS)
/*
"""
    deck = os.path.join(out, 'tape.jcl')
    open(deck, 'w').write(jcl)
    console(f'devinit 0480 {AWS}')
    stop = threading.Event()
    w = threading.Thread(target=mount_watcher, args=(stop,), daemon=True)
    w.start()
    try:
        run370.run_deck(deck, os.path.join(out, 'tape.out'))
    finally:
        stop.set()
    text = open(os.path.join(out, 'tape.out'), 'rb').read().decode('latin-1')
    for step in ('RESTORE', 'PROC'):
        m = re.search(rf'PASCTAPE\s+{step}\s+\S+\s+(RC= \d+|AB \S+)', text)
        print(step, m.group(1) if m else 'did not run')
    for step in ('PASC', 'ASM', 'LKED', 'GO'):
        m = re.search(rf'PASCTAPE\s+RUN\s+{step}\s+\S+\s+(RC= \d+|AB \S+)', text)
        print('RUN', step, m.group(1) if m else 'did not run')
    loaded = len(re.findall(r'IEB154I', text))
    print(f'IEBCOPY loaded {loaded} members')
    for step in ('PASC', 'ASM', 'LKED', 'GO'):
        m = re.search(rf'PASCTAPE\s+RUN2\s+{step}\s+\S+\s+(RC= \d+|AB \S+)', text)
        print('RUN2', step, m.group(1) if m else 'did not run')
    if 'installed from tape: 5050' in text and 'PASCLG   PROC' in text and 'FROM UNITS 10' in text:
        print('tape-test: the package installed from PASC370.aws compiles and runs a program, '
              'and one using a unit from PASC370.UNITS')
        return 0
    print(f'tape-test: FAIL, see {out}/tape.out')
    return 1


if __name__ == '__main__':
    sys.exit(main())
