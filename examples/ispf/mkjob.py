#!/usr/bin/env python3
"""mkjob.py -- examples/ispf/build.jcl from the files beside it:
paschi.pnl (the panel), ispl.asm (ISPLINK for a fortran call) and
paschi.pas (the dialog).  Run it after changing any of them."""
import os
D = os.path.dirname(os.path.abspath(__file__))
def body(n): return open(os.path.join(D, n)).read().rstrip('\n') + '\n'
jcl = """//PASCISP  JOB (1),'PASCAL ISPF',CLASS=A,MSGCLASS=A
//* An ISPF dialog in Pascal (examples/ispf/README.txt).  PASCLG must
//* be a PROCLIB member, as docs/INSTALL-MVS.txt has it.  HERC01 is
//* the user: change it throughout for another.
//*
//* The panel goes in HERC01.ISP.PLIB, first in ISPPLIB at logon:
//* TK5's ISPF 2.2 holds ISPPLIB open and has no LIBDEF yet.
//PANEL    EXEC PGM=IEBGENER
//SYSPRINT DD SYSOUT=*
//SYSIN    DD DUMMY
//SYSUT2   DD DSN=HERC01.ISP.PLIB(PASCHI),DISP=SHR
//SYSUT1   DD DATA
""" + body('paschi.pnl') + """/*
//* the library the dialog is linked into
//LOADLIB  EXEC PGM=IEFBR14
//LOAD     DD DSN=HERC01.PASCISP.LOAD,DISP=(MOD,CATLG),UNIT=SYSDA,
//            SPACE=(TRK,(10,10,5)),DCB=(RECFM=U,BLKSIZE=19069)
//* ISPL: ISPLINK for a fortran call
//ISPL     EXEC PGM=IFOX00,PARM='OBJ,NODECK'
//SYSLIB   DD DSN=SYS1.MACLIB,DISP=SHR
//SYSGO    DD DSN=&&ISPL,DISP=(NEW,PASS),UNIT=SYSDA,
//            SPACE=(TRK,(1,1)),DCB=(RECFM=FB,LRECL=80,BLKSIZE=3120)
//SYSUT1   DD UNIT=SYSDA,SPACE=(CYL,(1,1))
//SYSUT2   DD UNIT=SYSDA,SPACE=(CYL,(1,1))
//SYSUT3   DD UNIT=SYSDA,SPACE=(CYL,(1,1))
//SYSPRINT DD SYSOUT=*
//SYSIN    DD *
""" + body('ispl.asm') + """/*
//* the dialog, compiled and linked; GO is skipped: it runs under ISPF.
//* The INCLUDEs stand alone in LKED.SYSIN: PASCLG reaches SYSIN
//* through DDNAME=, and MVS drops what is concatenated to that.
//PASCHI   EXEC PASCLG,COND.GO=(0,LE)
//PASC.SRC DD *
""" + body('paschi.pas') + """/*
//LKED.SYSLMOD DD DSN=HERC01.PASCISP.LOAD(PASCHI),DISP=SHR
//LKED.ISPLLIB DD DSN=ISP.V2R2M0.LLIB,DISP=SHR
//LKED.ISPLOBJ DD DSN=&&ISPL,DISP=(OLD,DELETE)
//LKED.SYSIN DD *
 INCLUDE ISPLOBJ
 INCLUDE ISPLLIB(ISPLINK)
/*
"""
assert all(len(l) <= 80 for l in jcl.split('\n')), 'a card past column 80'
open(os.path.join(D, 'build.jcl'), 'w').write(jcl)
print('examples/ispf/build.jcl:', jcl.count('\n'), 'cards')
