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
         DS    32764X
PASCODE  CSECT
PASGLOB  CSECT
G3       DS    0D
         DS    4X
PASCODE  CSECT
PASGLOB  CSECT
G4       DS    0D
         DS    4X
PASCODE  CSECT
PASGLOB  CSECT
G5       DS    0D
         DS    4X
PASCODE  CSECT
PASGLOB  CSECT
G6       DS    0D
         DS    4X
PASCODE  CSECT
PASGLOB  CSECT
G7       DS    0D
         DS    4X
PASCODE  CSECT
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
         LA    2,1
         LA    3,2000
         S     9,=F'4'
         ST    3,0(,9)
         LR    15,2
         LR    14,3
         CR    2,3
         BC    2,L8
         L     1,=A(PASGLOB+33232)
         ST    15,0(,1)
L9       DS    0H
         SLR   2,2
         L     1,=A(PASGLOB+33224)
         ST    2,0(,1)
         SLR   2,2
         L     3,=F'8190'
         S     9,=F'4'
         ST    3,0(,9)
         LR    15,2
         LR    14,3
         CR    2,3
         BC    2,L10
         L     1,=A(PASGLOB+33200)
         ST    15,0(,1)
L11      DS    0H
         L     1,=A(PASGLOB+33200)
         L     2,0(,1)
         CL    2,=F'8191'
         BC    4,L12
         L     15,152(,13)
         BALR  14,15
         DC    AL1(4),AL3(9)
L12      DS    0H
         SLL   2,2
         LA    1,432(,13)
         AR    2,1
         LA    3,1
         ST    3,0(,2)
         L     1,=A(PASGLOB+33200)
         L     15,0(,1)
         C     15,0(,9)
         BC    8,L10
         A     15,=F'1'
         ST    15,0(,1)
         BC    15,L11
L10      DS    0H
         LA    9,4(,9)
         SLR   2,2
         L     3,=F'8190'
         S     9,=F'4'
         ST    3,0(,9)
         LR    15,2
         LR    14,3
         CR    2,3
         BC    2,L13
         L     1,=A(PASGLOB+33200)
         ST    15,0(,1)
L14      DS    0H
         L     1,=A(PASGLOB+33200)
         L     2,0(,1)
         CL    2,=F'8191'
         BC    4,L15
         L     15,152(,13)
         BALR  14,15
         DC    AL1(4),AL3(11)
L15      DS    0H
         SLL   2,2
         LA    1,432(,13)
         AR    2,1
         L     2,0(,2)
         LTR   2,2
         BC    8,L16
         L     1,=A(PASGLOB+33200)
         L     2,0(,1)
         L     1,=A(PASGLOB+33200)
         L     3,0(,1)
         AR    2,3
         BC    14,L17
         L     15,152(,13)
         BALR  14,15
         DC    AL1(19),AL3(12)
L17      DS    0H
         A     2,=F'3'
         BC    14,L18
         L     15,152(,13)
         BALR  14,15
         DC    AL1(19),AL3(12)
L18      DS    0H
         L     1,=A(PASGLOB+33216)
         ST    2,0(,1)
         L     1,=A(PASGLOB+33200)
         L     2,0(,1)
         L     1,=A(PASGLOB+33216)
         L     3,0(,1)
         AR    2,3
         BC    14,L19
         L     15,152(,13)
         BALR  14,15
         DC    AL1(19),AL3(13)
L19      DS    0H
         L     1,=A(PASGLOB+33208)
         ST    2,0(,1)
L20      DS    0H
         L     1,=A(PASGLOB+33208)
         L     2,0(,1)
         L     3,=F'8190'
         CR    2,3
         LA    2,1
         BC    13,*+6
         SLR   2,2
         LTR   2,2
         BC    8,L21
         L     1,=A(PASGLOB+33208)
         L     2,0(,1)
         CL    2,=F'8191'
         BC    4,L22
         L     15,152(,13)
         BALR  14,15
         DC    AL1(4),AL3(15)
L22      DS    0H
         SLL   2,2
         LA    1,432(,13)
         AR    2,1
         SLR   3,3
         ST    3,0(,2)
         L     1,=A(PASGLOB+33208)
         L     2,0(,1)
         L     1,=A(PASGLOB+33216)
         L     3,0(,1)
         AR    2,3
         BC    14,L23
         L     15,152(,13)
         BALR  14,15
         DC    AL1(19),AL3(17)
L23      DS    0H
         L     1,=A(PASGLOB+33208)
         ST    2,0(,1)
         BC    15,L20
L21      DS    0H
         L     1,=A(PASGLOB+33224)
         L     2,0(,1)
         A     2,=F'1'
         BC    14,L24
         L     15,152(,13)
         BALR  14,15
         DC    AL1(19),AL3(19)
L24      DS    0H
         L     1,=A(PASGLOB+33224)
         ST    2,0(,1)
L16      DS    0H
         L     1,=A(PASGLOB+33200)
         L     15,0(,1)
         C     15,0(,9)
         BC    8,L13
         A     15,=F'1'
         ST    15,0(,1)
         BC    15,L14
L13      DS    0H
         LA    9,4(,9)
         L     1,=A(PASGLOB+33232)
         L     15,0(,1)
         C     15,0(,9)
         BC    8,L8
         A     15,=F'1'
         ST    15,0(,1)
         BC    15,L9
L8       DS    0H
         LA    9,4(,9)
         LA    2,64
         LA    3,1
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRC)
         BALR  14,15
         L     1,=A(PASGLOB+33224)
         L     2,0(,1)
         LA    3,1
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
         BALR  14,15
PASDATA  CSECT
G25      DC    X'409799899485A2'
PASCODE  CSECT
         LA    2,7
         L     15,=A(G25)
         ST    15,80(,13)
         LA    15,7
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
PASRTAB  DC    F'1'
         DC    A(P1,R1),AL1(16)
         DC    X'A3888540948189954097999687998194'
         DC    X'404040404040404040404040404040'
PASCODE  CSECT
PASLINE  CSECT
         DC    A(0)
PASGLOB  CSECT
GLOBSIZE EQU   *-PASGLOB
         END   P7@GO
* pasc370: 0 errors
