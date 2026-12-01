*
* p7stub -- the run-time error entries of the compiled code.
*
* P7ERRS: a failed check BALRs here with R14 on its argument,
* DC AL1(code),AL3(line), and R13 on CSAVE, a save area whose word 76
* is the C stack; p7_err(code, line) reports and ends the program.
* P7STKOV: a routine's prologue found the stack exhausted.
*
* P7SPIE: called once by p7_init, sets a SPIE exit for every program
* interrupt; the exit flushes and reports through p7_pint(code, the
* interrupted instruction's address, the registers) in p7rt.c, which
* ends the program.  The C function runs on CSAVE, R13 at the
* interrupt, whose word 76 is the C stack.
*
P7STUB   CSECT
         ENTRY P7ERRS
         ENTRY P7STKOV
         ENTRY P7SPIE
         ENTRY P7GETV
         ENTRY P7FREEM
         ENTRY P7CALLP,P7CALLF
         USING P7ERRS,15
P7ERRS   SLR   0,0
         IC    0,0(,14)
         ST    0,80(,13)
         L     0,0(,14)
         N     0,=X'00FFFFFF'
         ST    0,84(,13)
         LA    1,80(,13)
         L     15,=V(P7@ERR)
         BALR  14,15
         DROP  15
         USING P7STKOV,15
P7STKOV  LA    0,25
         ST    0,80(,13)
         SLR   0,0
         ST    0,84(,13)
         LA    1,80(,13)
         L     15,=V(P7@ERR)
         BALR  14,15
         DROP  15
*
P7SPIE   STM   14,12,12(13)
         LR    12,15
         USING P7SPIE,12
         LA    1,PICA
         SVC   14                    SPIE
         LM    14,12,12(13)
         SR    15,15
         BR    14
         DROP  12
*
PIEXIT   DS    0H
         USING PIEXIT,15
         MVC   PIREGS+56(8),12(1)    R14, R15
         MVC   PIREGS(12),20(1)      R0, R1, R2
         STM   3,13,PIREGS+12
         LR    12,15
         DROP  15
         USING PIEXIT,12
         MVC   PIPSW(8),4(1)
         L     2,PIPSW+4
         LA    2,0(,2)               where the program would resume
         SR    3,3
         IC    3,PIPSW+4
         SRL   3,6                   the instruction's length code
         SLL   3,1                   in bytes
         SR    2,3
         ST    2,PIPARM+4            the instruction
         SR    4,4
         IC    4,PIPSW+3
         ST    4,PIPARM              the interrupt code
         LA    4,PIREGS
         ST    4,PIPARM+8
         LA    1,PIPARM
         L     15,=V(P7@PINT)
         BALR  14,15                 never returns
*
* P7GETV(int area[2]): the largest area of 256K to 16M the region has,
* its address in area[0] and its length in area[1]; R15 0, or 4 when
* there is not even 256K.  A variable GETMAIN, which neither probes nor
* touches the storage.
P7GETV   STM   14,12,12(13)
         LR    12,15
         USING P7GETV,12
         L     2,0(,1)
         GETMAIN VC,LA=GVLIST,A=(2)
         L     14,12(,13)
         LM    0,12,20(13)
         BR    14
GVLIST   DC    F'262144',X'00FFFFF8'
         DROP  12
*
* P7FREEM(char *addr, int len): FREEMAIN part of what P7GETV got
P7FREEM  STM   14,12,12(13)
         LR    12,15
         USING P7FREEM,12
         L     0,4(,1)
         L     1,0(,1)
         FREEMAIN R,LV=(0),A=(1)
         LM    14,12,12(13)
         SR    15,15
         BR    14
         DROP  12
*
* P7CALLP(proc, csave): a parameterless Pascal routine called from C
* (Turbo's exit procedures).  Pascal code wants R13 on CSAVE, and R9
* and R10 its stack and frame: those the last call into C saved in
* CSAVE.  CSAVE's word 76, the C stack, is moved past the C frames
* live now, so that a C call the routine makes does not overwrite
* them.  The routine keeps R11 to R14, so C's save area waits in R11
* and the old word 76 in R12.
P7CALLP  STM   14,12,12(13)
         LR    11,13
         L     15,0(,1)
         L     13,4(,1)
         L     12,76(,13)
         MVC   76(4,13),76(11)
         L     9,56(,13)
         L     10,60(,13)
         LR    0,10
         BALR  14,15
         ST    12,76(,13)
         LR    13,11
         LM    14,12,12(13)
         BR    14
*
* P7CALLF(proc, csave, arg): a Pascal function of one integer called
* from C (Turbo's HeapError), as P7CALLP calls; its argument the word
* at 0(9), where a Pascal call leaves it, and its result, in R15,
* returned to C in R15 (put in C's save area for the LM).  The C side
* keeps CSAVE's words the call may change (p7rt.c's heaperr).
P7CALLF  STM   14,12,12(13)
         LR    11,13
         L     15,0(,1)
         L     2,8(,1)
         L     13,4(,1)
         L     12,76(,13)
         MVC   76(4,13),76(11)
         L     9,56(,13)
         L     10,60(,13)
         ST    2,0(,9)
         LR    0,10
         BALR  14,15
         ST    15,16(,11)
         ST    12,76(,13)
         LR    13,11
         LM    14,12,12(13)
         BR    14
*
PICA     DC    X'00'                 the program mask: all off
         DC    AL3(PIEXIT)           the exit
         DC    X'7FFF'               the interrupts it takes: 1-15
PIPSW    DS    D
PIPARM   DS    3F
PIREGS   DS    16F
         LTORG
         END
