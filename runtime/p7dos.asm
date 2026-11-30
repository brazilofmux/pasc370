* p7dos.asm -- the Dos unit's external routines (units/dos.pas): Pascal
* routines, their argument words at 0(9) up as a Pascal call leaves
* them.  Each goes to its C function in the run-time (p7rt.c) with the
* words as its parameter list in CSAVE, and the C function returns to
* the Pascal caller, a function's result in R15.  R13 is CSAVE
* throughout.  Apart from p7stub.asm: a library member takes 17 names.
P7DOS    CSECT
         ENTRY DOSGETDA,DOSGETTI,DOSENVCO,DOSENVST,DOSGETEN
         ENTRY DOSFINDF,DOSFINDN,DOSGETFA,DOSSETFA,DOSGETFT,DOSEXIST
         ENTRY DOSFEXPA
DOSGETDA DS    0H                    getdate(var y, m, d, w: word)
         USING DOSGETDA,15
         MVC   80(16,13),0(9)
         L     15,DGDAT
         LA    1,80(,13)
         BR    15
DGDAT    DC    V(P7DGDAT)
         DROP  15
DOSGETTI DS    0H                    gettime(var h, m, s, c: word)
         USING DOSGETTI,15
         MVC   80(16,13),0(9)
         L     15,DGTIM
         LA    1,80(,13)
         BR    15
DGTIM    DC    V(P7DGTIM)
         DROP  15
DOSENVCO DS    0H                    envcount: integer
         USING DOSENVCO,15
         L     15,DENVC
         LA    1,80(,13)
         BR    15
DENVC    DC    V(P7DENVC)
         DROP  15
DOSENVST DS    0H                    envstr(i): string (result word)
         USING DOSENVST,15
         MVC   80(8,13),0(9)
         L     15,DENVS
         LA    1,80(,13)
         BR    15
DENVS    DC    V(P7DENVS)
         DROP  15
DOSGETEN DS    0H                    getenv(s): string (result word)
         USING DOSGETEN,15
         MVC   80(8,13),0(9)
         L     15,DGENV
         LA    1,80(,13)
         BR    15
DGENV    DC    V(P7DGENV)
         DROP  15
DOSFINDF DS    0H                    findfirst(var path; attr; var s)
         USING DOSFINDF,15
         MVC   80(12,13),0(9)
         L     15,VFINDF
         LA    1,80(,13)
         BR    15
VFINDF   DC    V(P7DFIND1)
         DROP  15
DOSFINDN DS    0H                    findnext(var s)
         USING DOSFINDN,15
         MVC   80(4,13),0(9)
         L     15,VFINDN
         LA    1,80(,13)
         BR    15
VFINDN   DC    V(P7DFIND2)
         DROP  15
DOSGETFA DS    0H                    getfattr(var f; var attr)
         USING DOSGETFA,15
         MVC   80(8,13),0(9)
         L     15,VGETFA
         LA    1,80(,13)
         BR    15
VGETFA   DC    V(P7DGFATR)
         DROP  15
DOSSETFA DS    0H                    setfattr(var f; attr)
         USING DOSSETFA,15
         MVC   80(8,13),0(9)
         L     15,VSETFA
         LA    1,80(,13)
         BR    15
VSETFA   DC    V(P7DSFATR)
         DROP  15
DOSGETFT DS    0H                    getftime(var f; var time)
         USING DOSGETFT,15
         MVC   80(8,13),0(9)
         L     15,VGETFT
         LA    1,80(,13)
         BR    15
VGETFT   DC    V(P7DGFTIM)
         DROP  15
DOSEXIST DS    0H                    exists(var path): boolean
         USING DOSEXIST,15
         MVC   80(4,13),0(9)
         L     15,VEXIST
         LA    1,80(,13)
         BR    15
VEXIST   DC    V(P7DEXIST)
         DROP  15
DOSFEXPA DS    0H                    fexpand(var path): string
         USING DOSFEXPA,15
         MVC   80(8,13),0(9)
         L     15,VFEXPA
         LA    1,80(,13)
         BR    15
VFEXPA   DC    V(P7DFEXP)
         DROP  15
         END
