//*  PASCLG -- compile, assemble, link and go, all on MVS 3.8j.
//*
//*  PASC370 compiles ISO 7185 Pascal to S/370 assembler; IFOX00 and
//*  IEWL are the system's own.  IEWL takes what the program calls
//*  from PASCRT, the pasc370 run-time as a library, by automatic
//*  call: the program's object names the startup and its entry point.
//*  Adjust the data set names to where PASC370 and PASCRT live.
//*
//*  The source is PASC.SRC: a PDS member (SRCLIB and MEM), or
//*  //PASC.SRC DD * to override it.  Source lines are read to column
//*  80, so a deck must not carry sequence numbers in 73-80.  A compile
//*  with errors lists them on PASC's SYSPRINT and ends its assembly
//*  with an MNOTE of severity 12, so LKED and GO do not run.
//*
//*  GO's files: input is SYSIN (//GO.SYSIN DD * for data), output is
//*  SYSPRINT; any other program parameter F is the DD F, which the
//*  run needs a //GO.F DD for.  Run-time errors are reported on
//*  SYSTERM and end the step with code 12.
//*
//*  Segments ((*$E+*) segment name; ...) compiled by PASCC are linked
//*  in with //LKED.SYSIN: their object decks, or INCLUDE cards naming
//*  them in an object library (with a DD for it).  So is FORTRAN
//*  called through the fortran directive.
//*
//*  Turbo Pascal's units ({$MODE TURBO}{$UNITLIB} on the first line):
//*  PASC370 finds each unit the program uses by name in the library
//*  ULIB names (PASC370.UNITS: Dos, Printer, Strings, Objects; add
//*  your own), and IEWL takes their objects from UNITOBJ by INCLUDE
//*  cards in //LKED.SYSIN, one a unit: " INCLUDE UNITOBJ(DOS)".
//*
//*  REGION=8192K for the compiler: its tables take 3.6M of stack.
//*
//PASCLG   PROC SRCLIB='HERC01.PASC370.SRC',MEM=,
//            ULIB='HERC01.PASC370.UNITS',
//            UNITOBJ='HERC01.PASC370.UNITOBJ'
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
//SYSGO    DD DISP=(NEW,PASS),UNIT=SYSDA,
//            SPACE=(CYL,(1,1)),
//            DCB=(RECFM=FB,LRECL=80,BLKSIZE=3120)
//SYSUT1   DD UNIT=SYSDA,SPACE=(CYL,(5,5))
//SYSUT2   DD UNIT=SYSDA,SPACE=(CYL,(5,5))
//SYSUT3   DD UNIT=SYSDA,SPACE=(CYL,(5,5))
//SYSPRINT DD DUMMY
//SYSIN    DD DSN=*.PASC.OBJ,DISP=(OLD,DELETE)
//LKED     EXEC PGM=IEWL,PARM='MAP,LET,LIST',REGION=2048K,
//            COND=((4,LT,PASC),(8,LE,ASM))
//SYSLIN   DD DSN=*.ASM.SYSGO,DISP=(OLD,DELETE)
//         DD DDNAME=SYSIN
//SYSLIB   DD DSN=HERC01.PASC370.PASCRT,DISP=SHR
//UNITOBJ  DD DSN=&UNITOBJ,DISP=SHR
//SYSLMOD  DD DSN=&&LOAD(GO),DISP=(NEW,PASS),UNIT=SYSDA,
//            SPACE=(TRK,(30,10,5))
//SYSUT1   DD UNIT=SYSDA,SPACE=(CYL,(5,5))
//SYSPRINT DD SYSOUT=*
//GO       EXEC PGM=*.LKED.SYSLMOD,REGION=8192K,
//            COND=((4,LT,PASC),(8,LE,ASM),(4,LT,LKED))
//SYSPRINT DD SYSOUT=*
//SYSTERM  DD SYSOUT=*
//SYSIN    DD DUMMY
//SYSUDUMP DD SYSOUT=*
//         PEND
//*
//*  A run: //RUN EXEC PASCLG,MEM=HELLO
