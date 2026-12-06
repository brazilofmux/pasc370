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
