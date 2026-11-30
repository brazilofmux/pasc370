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
         LA    15,432(,13)
         ST    15,80(,13)
         LA    15,1
         ST    15,84(,13)
         L     15,=A(G5)
         ST    15,88(,13)
         LA    15,6
         ST    15,92(,13)
         LA    1,80(,13)
         L     15,=V(P7@FBIND)
         BALR  14,15
         LA    15,432(,13)
         ST    15,80(,13)
         LA    15,20
         ST    15,84(,13)
         SLR   15,15
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@RWRT)
         BALR  14,15
         LA    14,536(,13)
         L     1,=A(G6)
         MVC   0(8,14),0(1)
         LA    14,544(,13)
         L     1,=A(G7)
         MVC   0(12,14),0(1)
         LA    15,432(,13)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@FBUF)
         BALR  14,15
         LR    2,15
         LA    14,0(,2)
         LA    1,536(,13)
         MVC   0(20,14),0(1)
         LA    15,432(,13)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@PUT)
         BALR  14,15
         LA    14,536(,13)
         L     1,=A(G8)
         MVC   0(8,14),0(1)
         LA    14,544(,13)
         L     1,=A(G9)
         MVC   0(12,14),0(1)
         LA    15,432(,13)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@FBUF)
         BALR  14,15
         LR    2,15
         LA    14,0(,2)
         LA    1,536(,13)
         MVC   0(20,14),0(1)
         LA    15,432(,13)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@PUT)
         BALR  14,15
         LA    14,536(,13)
         L     1,=A(G10)
         MVC   0(8,14),0(1)
         LA    14,544(,13)
         L     1,=A(G11)
         MVC   0(12,14),0(1)
         LA    15,432(,13)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@FBUF)
         BALR  14,15
         LR    2,15
         LA    14,0(,2)
         LA    1,536(,13)
         MVC   0(20,14),0(1)
         LA    15,432(,13)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@PUT)
         BALR  14,15
         LA    15,432(,13)
         ST    15,80(,13)
         LA    15,20
         ST    15,84(,13)
         SLR   15,15
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@RESET)
         BALR  14,15
         SLR   2,2
         ST    2,560(,13)
L12      DS    0H
         LA    15,432(,13)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@EOF)
         BALR  14,15
         LR    2,15
         X     2,=F'1'
         LTR   2,2
         BC    8,L13
         LA    15,432(,13)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@FBUF)
         BALR  14,15
         LR    2,15
         LA    14,536(,13)
         LA    1,0(,2)
         MVC   0(20,14),0(1)
         LA    15,432(,13)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@GET)
         BALR  14,15
         L     2,560(,13)
         A     2,=F'1'
         BC    14,L14
         L     15,152(,13)
         BALR  14,15
         DC    AL1(19),AL3(20)
L14      DS    0H
         ST    2,560(,13)
         L     2,560(,13)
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
         LA    2,8
         LA    15,536(,13)
         ST    15,80(,13)
         LA    15,8
         ST    15,84(,13)
         ST    2,88(,13)
         LA    15,344(,13)
         ST    15,92(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRS)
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
         LA    2,12
         LA    15,544(,13)
         ST    15,80(,13)
         LA    15,12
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
         BC    15,L12
L13      DS    0H
         LA    2,8
         L     15,=A(G15)
         ST    15,80(,13)
         LA    15,8
         ST    15,84(,13)
         ST    2,88(,13)
         LA    15,344(,13)
         ST    15,92(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRS)
         BALR  14,15
         L     2,560(,13)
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
PASLINE  CSECT
         DC    A(0)
PASDATA  CSECT
G5       DC    X'D7C5D6D7D3C5'
G6       DC    X'E6C9D9E3C8404040'
G7       DC    X'E9E4D9C9C3C8404040404040'
G8       DC    X'C8D6C1D9C5404040'
G9       DC    X'D6E7C6D6D9C4404040404040'
G10      DC    X'C8C1D5E2C5D54040'
G11      DC    X'D7C1E2C1C4C5D5C140404040'
G15      DC    X'998583969984A240'
PASRTAB  DC    F'1'
         DC    A(P1,R1),AL1(16)
         DC    X'A3888540948189954097999687998194'
         DC    X'404040404040404040404040404040'
PASGLOB  CSECT
G2       DS    0D
         DS    100X
G3       DS    0D
         DS    20X
G4       DS    0D
         DS    4X
GLOBSIZE EQU   *-PASGLOB
         END   P7@GO
* pasc370: 0 errors
