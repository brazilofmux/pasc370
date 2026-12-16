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
* align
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
         LA    2,4
         ST    2,2964(,10)
         L     2,3072(,10)
         L     2,0(,2)
         S     2,=F'1'
         BC    14,L6
         L     15,152(,13)
         BALR  14,15
         DC    AL1(19),AL3(12)
L6       DS    0H
         ST    2,2960(,10)
         L     2,3072(,10)
         L     3,2960(,10)
         L     4,2964(,10)
         AR    3,4
         BC    14,L7
         L     15,152(,13)
         BALR  14,15
         DC    AL1(19),AL3(13)
L7       DS    0H
         L     4,2964(,10)
         L     5,2960(,10)
         AR    4,5
         BC    14,L8
         L     15,152(,13)
         BALR  14,15
         DC    AL1(19),AL3(13)
L8       DS    0H
         L     5,2964(,10)
         LTR   5,5
         BC    2,L9
         L     15,152(,13)
         BALR  14,15
         DC    AL1(2),AL3(13)
L9       DS    0H
         LR    0,4
         SRDA  0,32
         DR    0,5
         LTR   0,0
         BC    11,*+6
         AR    0,5
         LR    4,0
         SR    3,4
         BC    14,L10
         L     15,152(,13)
         BALR  14,15
         DC    AL1(19),AL3(13)
L10      DS    0H
         CL    3,=F'2147483647'
         BC    13,L11
         L     15,152(,13)
         BALR  14,15
         DC    AL1(5),AL3(13)
L11      DS    0H
         ST    3,0(,2)
         LA    9,3072(,10)
         LM    10,14,3052(10)
         BCR   15,14
Q5       EQU   2960
         LTORG
R5       EQU   *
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
K12      EQU   *
         LR    9,15
         LR    10,9
         S     10,144(,13)
         LA    9,Q1-0(10)
         LA    2,5
         ST    2,432(,13)
         LA    2,432(,13)
         S     9,=F'4'
         ST    2,0(,9)
         LR    0,10
         L     15,=A(P5)
         BALR  14,15
K13      EQU   *
         LA    9,4(,9)
         L     2,432(,13)
         LA    3,1
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
         BALR  14,15
K14      EQU   *
         LA    15,344(,13)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
K15      EQU   *
         L     2,=F'2147483647'
         ST    2,432(,13)
         L     2,432(,13)
         LA    3,1
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
         BALR  14,15
K16      EQU   *
         LA    15,344(,13)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
K17      EQU   *
         L     2,=F'-1'
         ST    2,440(,13)
         L     2,440(,13)
         LA    3,1
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
         BALR  14,15
K18      EQU   *
         LA    15,344(,13)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
K19      EQU   *
         L     2,=F'2147483647'
         ST    2,440(,13)
         L     2,440(,13)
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
         SLR   2,2
         ST    2,448(,13)
         L     2,448(,13)
         CL    2,=F'2147483647'
         BC    13,L22
         L     15,152(,13)
         BALR  14,15
         DC    AL1(5),AL3(26)
L22      DS    0H
         ST    2,432(,13)
         L     2,432(,13)
         LA    3,1
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
         BALR  14,15
K23      EQU   *
         LA    15,344(,13)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
K24      EQU   *
         L     2,=F'-1'
         ST    2,448(,13)
         L     2,448(,13)
         CL    2,=F'2147483647'
         BC    13,L25
         L     15,152(,13)
         BALR  14,15
         DC    AL1(5),AL3(29)
L25      DS    0H
         ST    2,432(,13)
         LA    2,11
         L     15,=A(G26)
         ST    15,80(,13)
         LA    15,11
         ST    15,84(,13)
         ST    2,88(,13)
         LA    15,344(,13)
         ST    15,92(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRS)
         BALR  14,15
K27      EQU   *
         LA    15,344(,13)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
K28      EQU   *
         LA    1,80(,13)
         L     15,=V(P7@DONE)
         BALR  14,15
K29      EQU   *
         L     13,4(,13)
         LM    14,12,12(13)
         SLR   15,15
         BCR   15,14
Q1       EQU   2968
         LTORG
R1       EQU   *
         DROP  12,11
PASLINE  CSECT
         DC    A(K12),F'14',A(K13),F'17',A(K14),F'18',A(K15),F'18'
         DC    A(K16),F'20',A(K17),F'20',A(K18),F'22',A(K19),F'22'
         DC    A(K20),F'24',A(K21),F'24',A(K23),F'27',A(K24),F'27'
         DC    A(K27),F'30',A(K28),F'30',A(K29),F'31'
         DC    A(0)
PASDATA  CSECT
G26      DC    X'9596A34099858183888584'
PASRTAB  DC    F'2'
         DC    A(P5,R5),AL1(5)
         DC    X'C1D3C9C7D54040404040404040404040'
         DC    X'404040404040404040404040404040'
         DC    A(P1,R1),AL1(16)
         DC    X'A3888540948189954097999687998194'
         DC    X'404040404040404040404040404040'
PASGLOB  CSECT
G2       DS    0D
         DS    4X
G3       DS    0D
         DS    4X
G4       DS    0D
         DS    4X
GLOBSIZE EQU   *-PASGLOB
         END   P7@GO
* pasc370: 0 errors
