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
* inner
P5       DS    0H
         LR    1,10
         LR    10,9
         S     10,144(,13)
         STM   11,14,3056(10)
         ST    1,3052(,10)
         ST    0,3048(,10)
         LR    12,15
         LA    11,2048(,12)
         LA    11,2048(,11)
         USING P5,12,11
         LA    9,Q5-0(10)
         C     9,148(,13)
         BC    10,*+14
         L     15,152(,13)
         BALR  14,15
         DC    AL1(25),AL3(10)
         L     1,3048(,10)
         L     2,3072(,1)
         LA    3,3
         CR    2,3
         LA    2,1
         BC    8,*+6
         SLR   2,2
         LTR   2,2
         BC    8,L6
         L     1,3048(,10)
         L     1,3048(,1)
         LA    15,Q1-0(1)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@FGOTO)
         BALR  14,15
K7       EQU   *
         L     1,3048(,10)
         L     1,3048(,1)
         L     15,=A(B2)
         L     14,=A(L2)
         LR    10,1
         LR    12,15
         LA    11,2048(,12)
         LA    11,2048(,11)
         LA    9,Q1-0(10)
         BCR   15,14
L6       DS    0H
         L     1,3048(,10)
         L     2,3072(,1)
         LA    3,2
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
         BALR  14,15
K8       EQU   *
         LA    9,3072(,10)
         LM    10,14,3052(10)
         BCR   15,14
Q5       EQU   2968
         LTORG
R5       EQU   *
         DROP  12,11
* outer
P4       DS    0H
         LR    1,10
         LR    10,9
         S     10,144(,13)
         STM   11,14,3056(10)
         ST    1,3052(,10)
         ST    0,3048(,10)
         LR    12,15
         LA    11,2048(,12)
         LA    11,2048(,11)
         USING P4,12,11
         LA    9,Q4-0(10)
         C     9,148(,13)
         BC    10,*+14
         L     15,152(,13)
         BALR  14,15
         DC    AL1(25),AL3(14)
         LR    0,10
         L     15,=A(P5)
         BALR  14,15
K9       EQU   *
         LA    9,3072(,10)
         LM    10,14,3052(10)
         BCR   15,14
Q4       EQU   2968
         LTORG
R4       EQU   *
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
K10      EQU   *
         LR    9,15
         LR    10,9
         S     10,144(,13)
         LA    9,Q1-0(10)
         LA    2,1
         LA    3,5
         S     9,=F'4'
         ST    3,0(,9)
         LR    15,2
         LR    14,3
         CR    2,3
         BC    2,L11
         ST    15,432(,13)
L12      DS    0H
         L     2,432(,13)
         S     9,=F'4'
         ST    2,0(,9)
         LR    0,10
         L     15,=A(P4)
         BALR  14,15
K13      EQU   *
         LA    9,4(,9)
         L     15,432(,13)
         C     15,0(,9)
         BC    8,L11
         A     15,=F'1'
         ST    15,432(,13)
         BC    15,L12
L11      DS    0H
         LA    9,4(,9)
         LA    2,11
         L     15,=A(G14)
         ST    15,80(,13)
         LA    15,11
         ST    15,84(,13)
         ST    2,88(,13)
         LA    15,344(,13)
         ST    15,92(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRS)
         BALR  14,15
K15      EQU   *
         LA    15,344(,13)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
K16      EQU   *
B2       EQU   P1
L2       DS    0H
         LA    9,Q1-0(10)
         LA    15,344(,13)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
K17      EQU   *
         LA    2,11
         L     15,=A(G18)
         ST    15,80(,13)
         LA    15,11
         ST    15,84(,13)
         ST    2,88(,13)
         LA    15,344(,13)
         ST    15,92(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRS)
         BALR  14,15
K19      EQU   *
         L     2,432(,13)
         LA    3,1
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
         BALR  14,15
K20      EQU   *
         LA    15,344(,13)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
K21      EQU   *
         LA    2,1
         S     9,=F'4'
         ST    2,0(,9)
         LR    0,10
         L     15,=A(P4)
         BALR  14,15
K22      EQU   *
         LA    9,4(,9)
         LA    15,344(,13)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
K23      EQU   *
         LA    1,80(,13)
         L     15,=V(P7@DONE)
         BALR  14,15
K24      EQU   *
         L     13,4(,13)
         LM    14,12,12(13)
         SLR   15,15
         BCR   15,14
Q1       EQU   2968
         LTORG
R1       EQU   *
         DROP  12,11
PASLINE  CSECT
         DC    A(K7),F'11',A(K8),F'12',A(K9),F'15',A(K10),F'16'
         DC    A(K13),F'19',A(K15),F'20',A(K16),F'20',A(K17),F'22'
         DC    A(K19),F'23',A(K20),F'23',A(K21),F'23',A(K22),F'24'
         DC    A(K23),F'25',A(K24),F'26'
         DC    A(0)
PASDATA  CSECT
G14      DC    X'9596A34099858183888584'
G18      DC    X'85A283819785844081A340'
PASRTAB  DC    F'3'
         DC    A(P5,R5),AL1(5)
         DC    X'C9D5D5C5D94040404040404040404040'
         DC    X'404040404040404040404040404040'
         DC    A(P4,R4),AL1(5)
         DC    X'D6E4E3C5D94040404040404040404040'
         DC    X'404040404040404040404040404040'
         DC    A(P1,R1),AL1(16)
         DC    X'A3888540948189954097999687998194'
         DC    X'404040404040404040404040404040'
PASGLOB  CSECT
G3       DS    0D
         DS    4X
GLOBSIZE EQU   *-PASGLOB
         END   P7@GO
* pasc370: 0 errors
