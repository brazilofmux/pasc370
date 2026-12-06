//PASCISP  JOB (1),'PASCAL ISPF',CLASS=A,MSGCLASS=A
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
)ATTR
 @ TYPE(OUTPUT) INTENS(HIGH) CAPS(OFF)
)BODY
%-------------------------  PASCAL AND ISPF  ---------------------------
%COMMAND ===>_ZCMD                                                    +
+
+  A dialog written in Pascal, compiled on MVS by PASC370.
+
+  Your name ===>_PNAME               +
+
+  @PMSG                                        +
+
+  Press%ENTER+to be greeted,%END+to leave.
)END
/*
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
* ISPL -- ISPF's ISPLINK for a Pascal program.  pasc370 calls a
* fortran routine by OS linkage (R1 on the arguments' addresses, the
* last marked X'80', as ISPLINK wants them) and takes an integer
* result from R0; ISPLINK leaves its return code in R15.  One entry
* for each number of arguments a program declares.
ISPL     CSECT
         ENTRY ISPL2,ISPL3,ISPL4,ISPL5,ISPL6
ISPL2    DS    0H
ISPL3    DS    0H
ISPL4    DS    0H
ISPL5    DS    0H
ISPL6    DS    0H
         STM   14,12,12(13)
         LR    12,15
         USING ISPL,12
         LA    14,SAVE
         ST    13,4(,14)
         ST    14,8(,13)
         LR    13,14
         L     15,=V(ISPLINK)
         BALR  14,15
         L     13,4(,13)
         LR    0,15
         L     14,12(,13)
         LM    1,12,24(13)
         BR    14
SAVE     DS    18F
         LTORG
         END
/*
//* the dialog, compiled and linked; GO is skipped: it runs under ISPF.
//* The INCLUDEs stand alone in LKED.SYSIN: PASCLG reaches SYSIN
//* through DDNAME=, and MVS drops what is concatenated to that.
//PASCHI   EXEC PASCLG,COND.GO=(0,LE)
//PASC.SRC DD *
(*$E+*)
program paschi(output);
{ An ISPF dialog in Pascal: VDEFINE ties two Pascal variables to the
  panel's fields, DISPLAY shows the panel until END, and VGET and
  VPUT keep the name in the user's profile from run to run.  ISPLINK
  is reached through ISPL, a few lines of assembler: one entry for
  each number of arguments, its return code as the function's. }
type
   c8 = packed array [1..8] of char;
   c40 = packed array [1..40] of char;
var
   name, msg: c40;
   rc, i: integer;
function ispl2(svc, a: c8): integer; fortran;
function ispl3(svc, a, b: c8): integer; fortran;
function ispl5(svc, a: c8; var v: c40; fmt: c8;
               len: integer): integer; fortran;
procedure greet;
var h: c8; k, n: integer;
begin
   h := 'Hello,  ';
   for k := 1 to 40 do msg[k] := ' ';
   for k := 1 to 7 do msg[k] := h[k];
   n := 32;
   while (n > 0) and (name[n] = ' ') do n := n - 1;
   for k := 1 to n do msg[7 + k] := name[k];
   msg[8 + n] := '.'
end;
begin
   for i := 1 to 40 do begin name[i] := ' '; msg[i] := ' ' end;
   rc := ispl5('VDEFINE ', '(PNAME) ', name, 'CHAR    ', 40);
   rc := ispl5('VDEFINE ', '(PMSG)  ', msg, 'CHAR    ', 40);
   rc := ispl3('VGET    ', '(PNAME) ', 'PROFILE ');
   repeat
      rc := ispl2('DISPLAY ', 'PASCHI  ');
      if rc = 0 then greet
   until rc <> 0;
   rc := ispl3('VPUT    ', '(PNAME) ', 'PROFILE ');
   rc := ispl2('VDELETE ', '*       ')
end.
/*
//LKED.SYSLMOD DD DSN=HERC01.PASCISP.LOAD(PASCHI),DISP=SHR
//LKED.ISPLLIB DD DSN=ISP.V2R2M0.LLIB,DISP=SHR
//LKED.ISPLOBJ DD DSN=&&ISPL,DISP=(OLD,DELETE)
//LKED.SYSIN DD *
 INCLUDE ISPLOBJ
 INCLUDE ISPLLIB(ISPLINK)
/*
