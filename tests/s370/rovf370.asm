* pasc370: ISO 7185 Pascal for S/370
PASCODE  CSECT
         ENTRY P7@GO
PASGLOB  CSECT
CSAVE    DS    32D
         ENTRY P7@INPUT,P7@OUTPT
P7@INPUT DS    88X
P7@OUTPT DS    88X
PASLINE  CSECT
PASLTAB  DS    0F
PASCODE  CSECT
P7@GO    DS    0H
         USING *,15
         L     15,=V(@@CRT0)
         BR    15
         LTORG
         DROP  15
* square
P3       DS    0H
         LR    1,10
         LR    10,9
         S     10,144(,13)
         STM   11,14,3056(10)
         ST    1,3052(,10)
         ST    0,3048(,10)
         LR    12,15
         LA    11,2048(,12)
         LA    11,2048(,11)
         USING P3,12,11
         LA    9,Q3-0(10)
         C     9,148(,13)
         BC    10,*+14
         L     15,152(,13)
         BALR  14,15
         DC    AL1(25),AL3(6)
         L     2,3072(,10)
         L     3,3072(,10)
         LR    1,3
         LD    0,0(,1)
         L     3,3072(,10)
         LR    1,3
         LD    2,0(,1)
         MDR   0,2
K4       EQU   *
         STD   0,0(,2)
         LA    9,3072(,10)
         LM    10,14,3052(10)
         BCR   15,14
Q3       EQU   2968
         LTORG
R3       EQU   *
         DROP  12,11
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
         ST    15,88(,13)
         LA    15,344(,13)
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
K5       EQU   *
         LR    9,15
         LR    10,9
         S     10,144(,13)
         LA    9,Q1-0(10)
         LD    0,=X'621D6329F1C35CA5'
         STD   0,432(,13)
         LD    0,432(,13)
         LD    2,=X'59C9F2C9CD04674F'
         MDR   0,2
K6       EQU   *
         LA    2,22
         L     3,=F'-2147483647'
         STD   0,80(,13)
         ST    2,88(,13)
         ST    3,92(,13)
         LA    15,344(,13)
         ST    15,96(,13)
         STD   0,3032(,10)
         LA    1,80(,13)
         L     15,=V(P7@WRR)
         BALR  14,15
K7       EQU   *
         LD    0,3032(,10)
         LD    0,432(,13)
         LD    2,=X'2814484BFEEBC2A0'
         LTDR  2,2
         BC    7,L8
         L     15,152(,13)
         BALR  14,15
         DC    AL1(3),AL3(12)
L8       DS    0H
         DDR   0,2
K9       EQU   *
         LA    2,22
         L     3,=F'-2147483647'
         STD   0,80(,13)
         ST    2,88(,13)
         ST    3,92(,13)
         LA    15,344(,13)
         ST    15,96(,13)
         STD   0,3032(,10)
         LA    1,80(,13)
         L     15,=V(P7@WRR)
         BALR  14,15
K10      EQU   *
         LD    0,3032(,10)
         LA    15,344(,13)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
K11      EQU   *
         LA    2,432(,13)
         S     9,=F'4'
         ST    2,0(,9)
         LR    0,10
         L     15,=A(P3)
         BALR  14,15
K12      EQU   *
         LA    9,4(,9)
         LA    1,80(,13)
         L     15,=V(P7@DONE)
         BALR  14,15
K13      EQU   *
         L     13,4(,13)
         LM    14,12,12(13)
         SLR   15,15
         BCR   15,14
Q1       EQU   2968
         LTORG
R1       EQU   *
         DROP  12,11
PASLINE  CSECT
         DC    A(K4),F'8',A(K5),F'9',A(K6),F'12',A(K7),F'12'
         DC    A(K9),F'12',A(K10),F'12',A(K11),F'12',A(K12),F'13'
         DC    A(K13),F'14'
         DC    A(0)
PASDATA  CSECT
PASRTAB  DC    F'2'
         DC    A(P3,R3),AL1(6)
         DC    X'E2D8E4C1D9C540404040404040404040'
         DC    X'404040404040404040404040404040'
         DC    A(P1,R1),AL1(16)
         DC    X'A3888540948189954097999687998194'
         DC    X'404040404040404040404040404040'
PASGLOB  CSECT
G2       DS    0D
         DS    8X
GLOBSIZE EQU   *-PASGLOB
         END   P7@GO
* pasc370: 0 errors
