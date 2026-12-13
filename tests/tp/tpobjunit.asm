* pasc370: ISO 7185 Pascal for S/370
PASCODE  CSECT
         ENTRY P7@GO
PASGLOB  CSECT
CSAVE    DS    32D
         ENTRY P7@INPUT,P7@OUTPT
P7@INPUT DS    344X
P7@OUTPT DS    344X
PASLINE  CSECT
PASLTAB  DS    0F
PASCODE  CSECT
P7@GO    DS    0H
         USING *,15
         L     15,=V(@@CRT0)
         BR    15
         LTORG
         DROP  15
* the main program
         ENTRY PASMAIN
P1       DS    0H
PASMAIN  DS    0H
         STM   14,12,12(13)
         LR    12,15
         LA    11,2048(,12)
         LA    11,2048(,11)
         USING P1,12,11
         LR    2,1
         L     15,=A(PASGLOB)
         ST    13,4(,15)
         ST    15,8(,13)
         L     0,76(,13)
         LR    13,15
         ST    0,76(,13)
         MVC   80(8,13),0(2)
         LA    15,256(,13)
         LA    15,256(,15)
         ST    15,88(,13)
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,92(,13)
         ST    13,96(,13)
         LA    15,256(,13)
         ST    15,100(,13)
         L     15,=A(GLOBSIZE-256)
         ST    15,104(,13)
         L     15,=A(PASRTAB)
         ST    15,108(,13)
         L     15,=A(PASLTAB)
         ST    15,112(,13)
         LA    1,80(,13)
         L     15,=V(P7@INIT)
         BALR  14,15
K13      EQU   *
         LR    9,15
         LR    10,9
         S     10,144(,13)
         LA    9,Q1-0(10)
         LA    15,1
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@MODE)
         BALR  14,15
K14      EQU   *
         L     15,=V(@OBJS000)
         BALR  14,15
         LA    2,944(,13)
         S     9,=F'8'
         ST    2,0(,9)
         L     2,0(,9)
         L     3,=V(@OBJS008)
         ST    3,2(,2)
         L     2,0(,9)
         LA    3,5
         S     9,=F'8'
         ST    2,0(,9)
         ST    3,4(,9)
         LR    0,10
         L     15,=V(@OBJS001)
         BALR  14,15
K16      EQU   *
         LA    9,8(,9)
         LR    2,15
         LA    9,8(,9)
         LA    2,3
         STH   2,950(,13)
         LA    2,9
         STH   2,952(,13)
         LA    2,944(,13)
         S     9,=F'8'
         ST    2,0(,9)
         L     2,0(,9)
         S     9,=F'4'
         ST    2,0(,9)
         LR    0,10
         L     15,=V(@OBJS005)
         BALR  14,15
K17      EQU   *
         LA    9,4(,9)
         LA    9,8(,9)
         LA    2,944(,13)
         S     9,=F'8'
         ST    2,0(,9)
         L     2,0(,9)
         S     9,=F'4'
         ST    2,0(,9)
         LR    0,10
         L     15,=V(@OBJS005)
         BALR  14,15
K18      EQU   *
         LA    9,4(,9)
         LA    9,8(,9)
         LA    2,944(,13)
         S     9,=F'8'
         ST    2,0(,9)
         L     2,0(,9)
         S     9,=F'4'
         ST    2,0(,9)
         LR    0,10
         L     15,=V(@OBJS005)
         BALR  14,15
K19      EQU   *
         LA    9,4(,9)
         LA    9,8(,9)
         LA    2,944(,13)
         S     9,=F'8'
         ST    2,0(,9)
         L     2,0(,9)
         L     2,2(,2)
         L     2,8(,2)
         S     9,=F'8'
         ST    2,0(,9)
         L     2,8(,9)
         S     9,=F'4'
         ST    2,0(,9)
         L     15,4(,9)
         LR    0,10
         BALR  14,15
K20      EQU   *
         LA    9,4(,9)
         LA    9,16(,9)
         LA    2,960(,13)
         S     9,=F'8'
         ST    2,0(,9)
         L     2,0(,9)
         L     3,=V(@OBJS004)
         ST    3,2(,2)
         L     2,0(,9)
         LA    3,1
         S     9,=F'8'
         ST    2,0(,9)
         ST    3,4(,9)
         LR    0,10
         L     15,=V(@OBJS001)
         BALR  14,15
K21      EQU   *
         LA    9,8(,9)
         LR    2,15
         LA    9,8(,9)
         LA    2,960(,13)
         S     9,=F'8'
         ST    2,0(,9)
         L     2,0(,9)
         L     2,2(,2)
         L     2,8(,2)
         S     9,=F'8'
         ST    2,0(,9)
         L     2,8(,9)
         S     9,=F'4'
         ST    2,0(,9)
         L     15,4(,9)
         LR    0,10
         BALR  14,15
K22      EQU   *
         LA    9,4(,9)
         LA    9,16(,9)
B15      EQU   P1
L15      DS    0H
         LA    9,Q1-0(10)
         LA    1,80(,13)
         L     15,=V(P7@DONE)
         BALR  14,15
K23      EQU   *
         L     13,4(,13)
         LM    14,12,12(13)
         SLR   15,15
         BCR   15,14
Q1       EQU   2968
         LTORG
R1       EQU   *
         DROP  12,11
PASLINE  CSECT
         DC    A(K13),F'5',A(K14),F'5',A(K16),F'7',A(K17),F'10'
         DC    A(K18),F'11',A(K19),F'12',A(K20),F'13',A(K21),F'14'
         DC    A(K22),F'15',A(K23),F'16'
         DC    A(0)
PASDATA  CSECT
PASRTAB  DC    F'1'
         DC    A(P1,R1),AL1(16)
         DC    X'A3888540948189954097999687998194'
         DC    X'404040404040404040404040404040'
PASGLOB  CSECT
G11      DS    0D
         DS    12X
G12      DS    0D
         DS    8X
GLOBSIZE EQU   *-PASGLOB
         END   P7@GO
* pasc370: 0 errors
