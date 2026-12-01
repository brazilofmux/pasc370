//*  PASCC -- compile and assemble: a segment, or a program to link
//*  later, into an object deck.
//*
//*  The source is PASC.SRC, a PDS member (SRCLIB and MEM) or
//*  //PASC.SRC DD *.  The object goes to OBJLIB(MEM), a PDS of FB 80
//*  records, or wherever //ASM.SYSGO says.  A segment's CSECTs are
//*  named after it (its name cut to six, then #C, #D, #G) and its
//*  outermost routines are entry points named after them, cut to
//*  eight; a program that declares them external, linked by PASCLG
//*  with the segment's deck in //LKED.SYSIN, calls them.
//*
//*  A Turbo unit of your own compiles here too, into OBJLIB, its
//*  source added to the library ULIB names so that programs using it
//*  find it ({$MODE TURBO}{$UNITLIB}, as PASCLG's notes say).
//*
//PASCC    PROC SRCLIB='HERC01.PASC370.SRC',MEM=,
//            OBJLIB='HERC01.PASC370.OBJ',ULIB='HERC01.PASC370.UNITS'
//PASC     EXEC PGM=PASC370,REGION=8192K
//STEPLIB  DD DSN=HERC01.PASC370.LOAD,DISP=SHR
//SYSPRINT DD SYSOUT=*
//SYSTERM  DD SYSOUT=*
//SRC      DD DSN=&SRCLIB(&MEM),DISP=SHR
//ULIB     DD DSN=&ULIB,DISP=SHR
//OBJ      DD DISP=(NEW,PASS),UNIT=SYSDA,
//            SPACE=(CYL,(2,2)),
//            DCB=(RECFM=FB,LRECL=80,BLKSIZE=3120)
//ASM      EXEC PGM=IFOX00,PARM='OBJ,NODECK',REGION=2048K,
//            COND=(4,LT,PASC)
//SYSLIB   DD DSN=SYS1.MACLIB,DISP=SHR
//SYSGO    DD DSN=&OBJLIB(&MEM),DISP=SHR
//SYSUT1   DD UNIT=SYSDA,SPACE=(CYL,(5,5))
//SYSUT2   DD UNIT=SYSDA,SPACE=(CYL,(5,5))
//SYSUT3   DD UNIT=SYSDA,SPACE=(CYL,(5,5))
//SYSPRINT DD DUMMY
//SYSIN    DD DSN=*.PASC.OBJ,DISP=(OLD,DELETE)
//         PEND
//*
//*  A segment: //SEG EXEC PASCC,MEM=MATHLIB
