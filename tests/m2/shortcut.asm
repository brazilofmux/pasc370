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
PASGLOB  CSECT
G2       DS    0D
         DS    4X
PASCODE  CSECT
PASGLOB  CSECT
G3       DS    0D
         DS    4X
PASCODE  CSECT
PASGLOB  CSECT
G4       DS    0D
         DS    4X
PASCODE  CSECT
* probe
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
         CL    9,148(,13)
         BC    10,*+14
         L     15,152(,13)
         BALR  14,15
         DC    AL1(25),AL3(8)
         L     2,432(,13)
         A     2,=F'1'
         BC    14,L6
         L     15,152(,13)
         BALR  14,15
         DC    AL1(19),AL3(9)
L6       DS    0H
         ST    2,432(,13)
         L     2,3072(,10)
         ST    2,3040(,10)
         L     15,3040(,10)
         LA    9,3072(,10)
         LM    10,14,3052(10)
         BCR   15,14
Q5       EQU   2968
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
         LR    9,15
         LR    10,9
         S     10,144(,13)
         LA    9,Q1-0(10)
         SLR   2,2
         ST    2,432(,13)
         SLR   2,2
         S     9,=F'4'
         ST    2,0(,9)
         LR    0,10
         L     15,=A(P5)
         BALR  14,15
K7       EQU   *
         LA    9,4(,9)
         LR    2,15
         LTR   2,2
         BC    8,L8
         S     9,=F'4'
         ST    2,0(,9)
         LA    2,1
         S     9,=F'4'
         ST    2,0(,9)
         LR    0,10
         L     15,=A(P5)
         BALR  14,15
K9       EQU   *
         LA    9,4(,9)
         L     2,0(,9)
         LA    9,4(,9)
         LR    3,15
         LR    2,3
L8       DS    0H
         ST    2,448(,13)
         LA    2,1
         S     9,=F'4'
         ST    2,0(,9)
         LR    0,10
         L     15,=A(P5)
         BALR  14,15
K10      EQU   *
         LA    9,4(,9)
         LR    2,15
         LTR   2,2
         BC    7,L11
         S     9,=F'4'
         ST    2,0(,9)
         SLR   2,2
         S     9,=F'4'
         ST    2,0(,9)
         LR    0,10
         L     15,=A(P5)
         BALR  14,15
K12      EQU   *
         LA    9,4(,9)
         L     2,0(,9)
         LA    9,4(,9)
         LR    3,15
         LR    2,3
L11      DS    0H
         ST    2,448(,13)
         LA    2,1
         S     9,=F'4'
         ST    2,0(,9)
         LR    0,10
         L     15,=A(P5)
         BALR  14,15
K13      EQU   *
         LA    9,4(,9)
         LR    2,15
         LTR   2,2
         BC    8,L14
         S     9,=F'4'
         ST    2,0(,9)
         SLR   2,2
         S     9,=F'4'
         ST    2,0(,9)
         LR    0,10
         L     15,=A(P5)
         BALR  14,15
K15      EQU   *
         LA    9,4(,9)
         L     2,0(,9)
         LA    9,4(,9)
         LR    3,15
         LR    2,3
L14      DS    0H
         LTR   2,2
         BC    7,L16
         S     9,=F'4'
         ST    2,0(,9)
         LA    2,1
         S     9,=F'4'
         ST    2,0(,9)
         LR    0,10
         L     15,=A(P5)
         BALR  14,15
K17      EQU   *
         LA    9,4(,9)
         L     2,0(,9)
         LA    9,4(,9)
         LR    3,15
         LR    2,3
L16      DS    0H
         ST    2,448(,13)
         L     2,432(,13)
         LA    3,1
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
         BALR  14,15
         LA    2,64
         LA    3,1
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRC)
         BALR  14,15
         L     2,448(,13)
         LA    3,1
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
         BALR  14,15
         LA    15,344(,13)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
         SLR   2,2
         ST    2,440(,13)
         L     2,440(,13)
         SLR   3,3
         CR    2,3
         LA    2,1
         BC    7,*+6
         SLR   2,2
         LTR   2,2
         BC    8,L18
         L     3,440(,13)
         LTR   3,3
         BC    7,L19
         L     15,152(,13)
         BALR  14,15
         DC    AL1(6),AL3(20)
L19      DS    0H
         L     3,0(,3)
         SLR   4,4
         CR    3,4
         LA    3,1
         BC    2,*+6
         SLR   3,3
         LR    2,3
L18      DS    0H
         LTR   2,2
         BC    8,L20
PASDATA  CSECT
G21      DC    X'9596'
PASCODE  CSECT
         LA    2,2
         L     15,=A(G21)
         ST    15,80(,13)
         LA    15,2
         ST    15,84(,13)
         ST    2,88(,13)
         LA    15,344(,13)
         ST    15,92(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRS)
         BALR  14,15
         LA    15,344(,13)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
         BC    15,L22
L20      DS    0H
PASDATA  CSECT
G23      DC    X'9589934087A48199848584'
PASCODE  CSECT
         LA    2,11
         L     15,=A(G23)
         ST    15,80(,13)
         LA    15,11
         ST    15,84(,13)
         ST    2,88(,13)
         LA    15,344(,13)
         ST    15,92(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRS)
         BALR  14,15
         LA    15,344(,13)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
L22      DS    0H
         LA    15,4
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@NEW)
         BALR  14,15
         LR    2,15
         ST    2,440(,13)
         L     2,440(,13)
         LTR   2,2
         BC    7,L24
         L     15,152(,13)
         BALR  14,15
         DC    AL1(6),AL3(22)
L24      DS    0H
         LA    3,3
         ST    3,0(,2)
         L     2,440(,13)
         SLR   3,3
         CR    2,3
         LA    2,1
         BC    8,*+6
         SLR   2,2
         LTR   2,2
         BC    7,L25
         L     3,440(,13)
         LTR   3,3
         BC    7,L26
         L     15,152(,13)
         BALR  14,15
         DC    AL1(6),AL3(23)
L26      DS    0H
         L     3,0(,3)
         LA    4,2
         CR    3,4
         LA    3,1
         BC    2,*+6
         SLR   3,3
         LR    2,3
L25      DS    0H
         LTR   2,2
         BC    8,L27
PASDATA  CSECT
G28      DC    X'A388998585'
PASCODE  CSECT
         LA    2,5
         L     15,=A(G28)
         ST    15,80(,13)
         LA    15,5
         ST    15,84(,13)
         ST    2,88(,13)
         LA    15,344(,13)
         ST    15,92(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRS)
         BALR  14,15
         LA    15,344(,13)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
L27      DS    0H
         LA    1,80(,13)
         L     15,=V(P7@DONE)
         BALR  14,15
         L     13,4(,13)
         LM    14,12,12(13)
         SLR   15,15
         BCR   15,14
Q1       EQU   2968
         LTORG
R1       EQU   *
         DROP  12,11
PASDATA  CSECT
PASRTAB  DC    F'2'
         DC    A(P5,R5),AL1(5)
         DC    X'D7D9D6C2C54040404040404040404040'
         DC    X'404040404040404040404040404040'
         DC    A(P1,R1),AL1(16)
         DC    X'A3888540948189954097999687998194'
         DC    X'404040404040404040404040404040'
PASCODE  CSECT
PASLINE  CSECT
         DC    A(K7),F'15'
         DC    A(K9),F'15'
         DC    A(K10),F'16'
         DC    A(K12),F'16'
         DC    A(K13),F'17'
         DC    A(K15),F'17'
         DC    A(K17),F'17'
         DC    A(0)
PASGLOB  CSECT
GLOBSIZE EQU   *-PASGLOB
         END   P7@GO
* pasc370: 0 errors
