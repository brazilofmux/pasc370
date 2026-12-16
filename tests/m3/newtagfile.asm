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
K6       EQU   *
         LR    9,15
         LR    10,9
         S     10,144(,13)
         LA    9,Q1-0(10)
         LA    2,1
         LA    3,30
         S     9,=F'4'
         ST    3,0(,9)
         LR    15,2
         LR    14,3
         CR    2,3
         BC    2,L7
         ST    15,456(,13)
L8       DS    0H
         LA    15,288
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@NEWZ)
         BALR  14,15
K9       EQU   *
         LR    2,15
         ST    2,432(,13)
         LA    15,288
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@NEWZ)
         BALR  14,15
K10      EQU   *
         LR    2,15
         ST    2,440(,13)
         LA    2,1
         LA    3,50
         S     9,=F'4'
         ST    3,0(,9)
         LR    15,2
         LR    14,3
         CR    2,3
         BC    2,L11
         ST    15,448(,13)
L12      DS    0H
         L     2,432(,13)
         LTR   2,2
         BC    7,L13
         L     15,152(,13)
         BALR  14,15
         DC    AL1(6),AL3(18)
L13      DS    0H
         L     3,448(,13)
         BCTR  3,0
         CL    3,=F'50'
         BC    4,L14
         L     15,152(,13)
         BALR  14,15
         DC    AL1(4),AL3(18)
L14      DS    0H
         SLL   3,2
         AR    2,3
         L     3,448(,13)
         ST    3,88(,2)
         L     15,448(,13)
         C     15,0(,9)
         BC    8,L11
         A     15,=F'1'
         ST    15,448(,13)
         BC    15,L12
L11      DS    0H
         LA    9,4(,9)
         L     2,440(,13)
         LTR   2,2
         BC    7,L15
         L     15,152(,13)
         BALR  14,15
         DC    AL1(6),AL3(19)
L15      DS    0H
         LA    15,0(,2)
         ST    15,80(,13)
         LA    15,4
         ST    15,84(,13)
         LA    15,1
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@RWRT)
         BALR  14,15
K16      EQU   *
         LA    2,1
         LA    3,50
         S     9,=F'4'
         ST    3,0(,9)
         LR    15,2
         LR    14,3
         CR    2,3
         BC    2,L17
         ST    15,448(,13)
L18      DS    0H
         L     2,440(,13)
         LTR   2,2
         BC    7,L19
         L     15,152(,13)
         BALR  14,15
         DC    AL1(6),AL3(20)
L19      DS    0H
         L     3,448(,13)
         BCTR  3,0
         CL    3,=F'50'
         BC    4,L20
         L     15,152(,13)
         BALR  14,15
         DC    AL1(4),AL3(20)
L20      DS    0H
         SLL   3,2
         AR    2,3
         L     3,448(,13)
         LCR   3,3
         BC    14,L21
         L     15,152(,13)
         BALR  14,15
         DC    AL1(19),AL3(20)
L21      DS    0H
         ST    3,88(,2)
         L     15,448(,13)
         C     15,0(,9)
         BC    8,L17
         A     15,=F'1'
         ST    15,448(,13)
         BC    15,L18
L17      DS    0H
         LA    9,4(,9)
         L     2,440(,13)
         LTR   2,2
         BC    7,L22
         L     15,152(,13)
         BALR  14,15
         DC    AL1(6),AL3(21)
L22      DS    0H
         LA    3,167
         LA    4,1
         ST    3,80(,13)
         ST    4,84(,13)
         LA    15,0(,2)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRC)
         BALR  14,15
K23      EQU   *
         LA    15,0(,2)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
K24      EQU   *
         L     2,440(,13)
         LTR   2,2
         BC    7,L25
         L     15,152(,13)
         BALR  14,15
         DC    AL1(6),AL3(22)
L25      DS    0H
         LA    15,0(,2)
         ST    15,80(,13)
         LA    15,4
         ST    15,84(,13)
         LA    15,1
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@RESET)
         BALR  14,15
K26      EQU   *
         L     2,440(,13)
         LTR   2,2
         BC    7,L27
         L     15,152(,13)
         BALR  14,15
         DC    AL1(6),AL3(23)
L27      DS    0H
         LA    15,0(,2)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@FBUF)
         BALR  14,15
K28      EQU   *
         LR    2,15
         L     2,0(,2)
         LA    3,1
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRC)
         BALR  14,15
K29      EQU   *
         L     2,432(,13)
         LTR   2,2
         BC    7,L30
         L     15,152(,13)
         BALR  14,15
         DC    AL1(6),AL3(23)
L30      DS    0H
         L     2,284(,2)
         LA    3,3
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
         BALR  14,15
K31      EQU   *
         L     2,432(,13)
         ST    2,80(,13)
         LA    15,24
         ST    15,84(,13)
         LA    1,80(,13)
         L     15,=V(P7@DISP)
         BALR  14,15
K32      EQU   *
         L     2,440(,13)
         ST    2,80(,13)
         LA    15,25
         ST    15,84(,13)
         LA    1,80(,13)
         L     15,=V(P7@DISP)
         BALR  14,15
K33      EQU   *
         L     15,456(,13)
         C     15,0(,9)
         BC    8,L7
         A     15,=F'1'
         ST    15,456(,13)
         BC    15,L8
L7       DS    0H
         LA    9,4(,9)
         LA    15,344(,13)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
K34      EQU   *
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
         DC    A(K6),F'13',A(K9),F'16',A(K10),F'17',A(K16),F'19'
         DC    A(K23),F'21',A(K24),F'21',A(K26),F'22',A(K28),F'23'
         DC    A(K29),F'23',A(K31),F'23',A(K32),F'24',A(K33),F'25'
         DC    A(K34),F'27',A(K35),F'28'
         DC    A(0)
PASDATA  CSECT
PASRTAB  DC    F'1'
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
G5       DS    0D
         DS    4X
GLOBSIZE EQU   *-PASGLOB
         END   P7@GO
* pasc370: 0 errors
