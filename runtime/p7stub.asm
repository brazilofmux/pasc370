*
* p7stub -- the run-time error entries of the compiled code.
*
* P7ERRS: a failed check BALRs here with R14 on its argument,
* DC AL1(code),AL3(line), and R13 on CSAVE, a save area whose word 76
* is the C stack; p7_err(code, line) reports and ends the program.
* P7STKOV: a routine's prologue found the stack exhausted.
*
P7STUB   CSECT
         ENTRY P7ERRS
         ENTRY P7STKOV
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
         LTORG
         END
