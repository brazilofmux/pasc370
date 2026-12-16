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
* f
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
         DC    AL1(25),AL3(5)
         L     2,3072(,10)
         LA    3,2
         CR    2,3
         LA    2,1
         BC    4,*+6
         SLR   2,2
         LTR   2,2
         BC    8,L4
         L     2,3072(,10)
         ST    2,3040(,10)
         BC    15,L5
L4       DS    0H
         L     2,3072(,10)
         S     2,=F'1'
         BC    14,L6
         L     15,152(,13)
         BALR  14,15
         DC    AL1(19),AL3(6)
L6       DS    0H
         S     9,=F'4'
         ST    2,0(,9)
         L     1,3048(,10)
         LR    0,1
         L     15,=A(P3)
         BALR  14,15
K7       EQU   *
         LA    9,4(,9)
         LR    2,15
         S     9,=F'4'
         ST    2,0(,9)
         L     2,3072(,10)
         S     2,=F'2'
         BC    14,L8
         L     15,152(,13)
         BALR  14,15
         DC    AL1(19),AL3(6)
L8       DS    0H
         S     9,=F'4'
         ST    2,0(,9)
         L     1,3048(,10)
         LR    0,1
         L     15,=A(P3)
         BALR  14,15
K9       EQU   *
         LA    9,4(,9)
         L     2,0(,9)
         LA    9,4(,9)
         LR    3,15
         AR    2,3
         BC    14,L10
         L     15,152(,13)
         BALR  14,15
         DC    AL1(19),AL3(6)
L10      DS    0H
         ST    2,3040(,10)
L5       DS    0H
         L     15,3040(,10)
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
K11      EQU   *
         LR    9,15
         LR    10,9
         S     10,144(,13)
         LA    9,Q1-0(10)
         LA    2,27
         S     9,=F'4'
         ST    2,0(,9)
         LR    0,10
         L     15,=A(P3)
         BALR  14,15
K12      EQU   *
         LA    9,4(,9)
         LR    2,15
         ST    2,432(,13)
         LA    2,11
         L     15,=A(G13)
         ST    15,80(,13)
         LA    15,11
         ST    15,84(,13)
         ST    2,88(,13)
         LA    15,344(,13)
         ST    15,92(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRS)
         BALR  14,15
K14      EQU   *
         L     2,432(,13)
         LA    3,1
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
         BALR  14,15
K15      EQU   *
         LA    15,344(,13)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
K16      EQU   *
         LA    1,80(,13)
         L     15,=V(P7@DONE)
         BALR  14,15
K17      EQU   *
         L     13,4(,13)
         LM    14,12,12(13)
         SLR   15,15
         BCR   15,14
Q1       EQU   2968
         LTORG
R1       EQU   *
         DROP  12,11
PASLINE  CSECT
         DC    A(K7),F'6',A(K9),F'6',A(K11),F'7',A(K12),F'9'
         DC    A(K14),F'10',A(K15),F'10',A(K16),F'10',A(K17),F'11'
         DC    A(0)
PASDATA  CSECT
G13      DC    X'408689824DF2F75D407E40'
PASRTAB  DC    F'2'
         DC    A(P3,R3),AL1(1)
         DC    X'C6404040404040404040404040404040'
         DC    X'404040404040404040404040404040'
         DC    A(P1,R1),AL1(16)
         DC    X'A3888540948189954097999687998194'
         DC    X'404040404040404040404040404040'
PASGLOB  CSECT
G2       DS    0D
         DS    4X
GLOBSIZE EQU   *-PASGLOB
         END   P7@GO
* pasc370: 0 errors
