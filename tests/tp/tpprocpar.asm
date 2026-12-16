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
* dummy
P2       DS    0H
         LR    1,10
         LR    10,9
         S     10,144(,13)
         STM   11,14,3056(10)
         ST    1,3052(,10)
         ST    0,3048(,10)
         LR    12,15
         LA    11,2048(,12)
         LA    11,2048(,11)
         USING P2,12,11
         LA    9,Q2-0(10)
         CL    9,148(,13)
         BC    10,*+14
         L     15,152(,13)
         BALR  14,15
         DC    AL1(25),AL3(7)
B3       EQU   P2
L3       DS    0H
         LA    9,Q2-0(10)
         LA    9,3072(,10)
         LM    10,14,3052(10)
         BCR   15,14
Q2       EQU   2968
         LTORG
R2       EQU   *
         DROP  12,11
* q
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
         CL    9,148(,13)
         BC    10,*+14
         L     15,152(,13)
         BALR  14,15
         DC    AL1(25),AL3(11)
         LA    15,2628(,10)
         ST    15,80(,13)
         LA    15,340
         ST    15,84(,13)
         LA    1,80(,13)
         L     15,=V(P7@FINIT)
         BALR  14,15
K5       EQU   *
         S     9,=F'256'
         LA    15,0(,9)
         ST    15,80(,13)
         L     15,=A(G7)
         ST    15,84(,13)
         LA    15,6
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@SARR)
         BALR  14,15
K8       EQU   *
         LA    15,2628(,10)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    15,0(,9)
         ST    15,84(,13)
         LA    1,80(,13)
         L     15,=V(P7@ASGN)
         BALR  14,15
K9       EQU   *
         LA    9,256(,9)
         LA    15,2628(,10)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    15,1
         ST    15,84(,13)
         LA    15,1
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@RWRT)
         BALR  14,15
K10      EQU   *
         LA    15,13
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@IOCHK)
         BALR  14,15
K11      EQU   *
         LH    2,3078(,10)
         SLR   3,3
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,2628(,10)
         LA    15,256(,15)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
         BALR  14,15
K12      EQU   *
         LA    15,2628(,10)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
K13      EQU   *
         LA    15,2628(,10)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@TEND)
         BALR  14,15
K14      EQU   *
         LA    15,14
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@IOCHK)
         BALR  14,15
K15      EQU   *
         LA    15,2628(,10)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@CLOSE)
         BALR  14,15
K16      EQU   *
         LA    15,15
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@IOCHK)
         BALR  14,15
K17      EQU   *
         LA    15,2628(,10)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    15,1
         ST    15,84(,13)
         LA    15,1
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@RESET)
         BALR  14,15
K18      EQU   *
         LA    15,16
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@IOCHK)
         BALR  14,15
K19      EQU   *
         LA    15,2628(,10)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@RDI)
         BALR  14,15
K20      EQU   *
         LR    2,15
         STH   2,2624(,10)
         LA    15,2628(,10)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@RDLN)
         BALR  14,15
K21      EQU   *
         LA    15,2628(,10)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@TEND)
         BALR  14,15
K22      EQU   *
         LA    15,17
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@IOCHK)
         BALR  14,15
K23      EQU   *
         LA    15,2628(,10)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@CLOSE)
         BALR  14,15
K24      EQU   *
         LA    15,18
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@IOCHK)
         BALR  14,15
K25      EQU   *
         LH    2,2624(,10)
         SLR   3,3
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
         BALR  14,15
K26      EQU   *
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
K27      EQU   *
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@TEND)
         BALR  14,15
K28      EQU   *
         LA    15,19
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@IOCHK)
         BALR  14,15
K29      EQU   *
B6       EQU   P4
L6       DS    0H
         LA    9,Q4-0(10)
         LA    15,2628(,10)
         ST    15,80(,13)
         LA    15,340
         ST    15,84(,13)
         LA    1,80(,13)
         L     15,=V(P7@FCLS)
         BALR  14,15
K30      EQU   *
         LA    9,3072(,10)
         LM    10,14,3052(10)
         BCR   15,14
Q4       EQU   2624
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
K31      EQU   *
         LR    9,15
         LR    10,9
         S     10,144(,13)
         LA    9,Q1-0(10)
         LA    15,1
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@MODE)
         BALR  14,15
K32      EQU   *
         L     2,=A(P2)
         LA    3,7
         S     9,=F'8'
         ST    2,0(,9)
         ST    3,4(,9)
         LR    0,10
         L     15,=A(P4)
         BALR  14,15
K34      EQU   *
         LA    9,8(,9)
B33      EQU   P1
L33      DS    0H
         LA    9,Q1-0(10)
         LA    1,80(,13)
         L     15,=V(P7@DONE)
         BALR  14,15
K35      EQU   *
         L     13,4(,13)
         LM    14,12,12(13)
         SLR   15,15
         BCR   15,14
Q1       EQU   2968
         LTORG
R1       EQU   *
         DROP  12,11
PASLINE  CSECT
         DC    A(K5),F'10',A(K8),F'12',A(K9),F'12',A(K10),F'13'
         DC    A(K11),F'13',A(K12),F'14',A(K13),F'14',A(K14),F'14'
         DC    A(K15),F'14',A(K16),F'15',A(K17),F'15',A(K18),F'16'
         DC    A(K19),F'16',A(K20),F'17',A(K21),F'17',A(K22),F'17'
         DC    A(K23),F'17',A(K24),F'18',A(K25),F'18',A(K26),F'19'
         DC    A(K27),F'19',A(K28),F'19',A(K29),F'19',A(K30),F'20'
         DC    A(K31),F'20',A(K32),F'20',A(K34),F'22',A(K35),F'23'
         DC    A(0)
PASDATA  CSECT
G7       DC    X'97974BA3A7A300'
PASRTAB  DC    F'3'
         DC    A(P2,R2),AL1(5)
         DC    X'C4E4D4D4E84040404040404040404040'
         DC    X'404040404040404040404040404040'
         DC    A(P4,R4),AL1(1)
         DC    X'D8404040404040404040404040404040'
         DC    X'404040404040404040404040404040'
         DC    A(P1,R1),AL1(16)
         DC    X'A3888540948189954097999687998194'
         DC    X'404040404040404040404040404040'
PASGLOB  CSECT
GLOBSIZE EQU   *-PASGLOB
         END   P7@GO
* pasc370: 0 errors
