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
K7       EQU   *
         LR    9,15
         LR    10,9
         S     10,144(,13)
         LA    9,Q1-0(10)
         SLR   2,2
         LA    3,3
         S     9,=F'4'
         ST    3,0(,9)
         LR    15,2
         LR    14,3
         CR    2,3
         BC    2,L8
         ST    15,432(,13)
L9       DS    0H
         L     2,432(,13)
         LA    3,2
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
         BALR  14,15
K10      EQU   *
         L     15,432(,13)
         C     15,0(,9)
         BC    8,L8
         A     15,=F'1'
         ST    15,432(,13)
         BC    15,L9
L8       DS    0H
         LA    9,4(,9)
         LA    15,344(,13)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
K11      EQU   *
         LA    2,3
         SLR   3,3
         S     9,=F'4'
         ST    3,0(,9)
         LR    15,2
         LR    14,3
         CR    2,3
         BC    4,L12
         ST    15,432(,13)
L13      DS    0H
         L     2,432(,13)
         C     2,=F'0'
         BC    8,L15
         BC    15,L16
L15      DS    0H
         LA    3,4
         L     15,=A(G17)
         ST    15,80(,13)
         LA    15,4
         ST    15,84(,13)
         ST    3,88(,13)
         LA    15,344(,13)
         ST    15,92(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRS)
         BALR  14,15
K18      EQU   *
         BC    15,L14
L16      DS    0H
         C     2,=F'1'
         BC    8,L19
         C     2,=F'2'
         BC    8,L19
         BC    15,L20
L19      DS    0H
         LA    3,14
         L     15,=A(G21)
         ST    15,80(,13)
         LA    15,14
         ST    15,84(,13)
         ST    3,88(,13)
         LA    15,344(,13)
         ST    15,92(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRS)
         BALR  14,15
K22      EQU   *
         BC    15,L14
L20      DS    0H
         C     2,=F'3'
         BC    8,L23
         BC    15,L24
L23      DS    0H
         LA    3,7
         L     15,=A(G25)
         ST    15,80(,13)
         LA    15,7
         ST    15,84(,13)
         ST    3,88(,13)
         LA    15,344(,13)
         ST    15,92(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRS)
         BALR  14,15
K26      EQU   *
         BC    15,L14
L24      DS    0H
         L     15,152(,13)
         BALR  14,15
         DC    AL1(1),AL3(16)
L14      DS    0H
         L     15,432(,13)
         C     15,0(,9)
         BC    8,L12
         BCTR  15,0
         ST    15,432(,13)
         BC    15,L13
L12      DS    0H
         LA    9,4(,9)
         LA    15,344(,13)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
K27      EQU   *
         LA    2,1
         ST    2,432(,13)
         L     2,432(,13)
         A     2,=F'1'
         CL    2,=F'3'
         BC    13,L28
         L     15,152(,13)
         BALR  14,15
         DC    AL1(5),AL3(19)
L28      DS    0H
         LA    3,1
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
         BALR  14,15
K29      EQU   *
         LA    2,64
         LA    3,1
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRC)
         BALR  14,15
K30      EQU   *
         L     2,432(,13)
         A     2,=F'-1'
         CL    2,=F'3'
         BC    13,L31
         L     15,152(,13)
         BALR  14,15
         DC    AL1(5),AL3(19)
L31      DS    0H
         LA    3,1
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
         BALR  14,15
K32      EQU   *
         LA    2,64
         LA    3,1
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRC)
         BALR  14,15
K33      EQU   *
         L     2,432(,13)
         SLR   3,3
         CR    2,3
         LA    2,1
         BC    2,*+6
         SLR   2,2
         LA    3,1
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
         BALR  14,15
K34      EQU   *
         LA    2,64
         LA    3,1
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRC)
         BALR  14,15
K35      EQU   *
         L     2,432(,13)
         LA    3,2
         CR    2,3
         LA    2,1
         BC    4,*+6
         SLR   2,2
         LA    3,1
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
         BALR  14,15
K36      EQU   *
         LA    15,344(,13)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
K37      EQU   *
         LA    2,5
         ST    2,440(,13)
         L     2,440(,13)
         LA    3,2
         LR    1,2
         MR    0,3
         SLDA  0,32
         BC    14,L38
         L     15,152(,13)
         BALR  14,15
         DC    AL1(19),AL3(22)
L38      DS    0H
         LR    2,0
         A     2,=F'1'
         BC    14,L39
         L     15,152(,13)
         BALR  14,15
         DC    AL1(19),AL3(22)
L39      DS    0H
         ST    2,464(,13)
         L     2,464(,13)
         LA    3,1
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
         BALR  14,15
K40      EQU   *
         LA    2,64
         LA    3,1
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRC)
         BALR  14,15
K41      EQU   *
         L     2,440(,13)
         LA    3,1
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
         BALR  14,15
K42      EQU   *
         LA    15,344(,13)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
K43      EQU   *
         LA    2,8
         LA    3,10
         S     9,=F'4'
         ST    3,0(,9)
         LR    15,2
         LR    14,3
         CR    2,3
         BC    2,L44
         LR    1,15
         BCTR  1,0
         CL    1,=F'9'
         BC    13,L46
         L     15,152(,13)
         BALR  14,15
         DC    AL1(5),AL3(24)
L46      DS    0H
         LR    1,14
         BCTR  1,0
         CL    1,=F'9'
         BC    13,L47
         L     15,152(,13)
         BALR  14,15
         DC    AL1(5),AL3(24)
L47      DS    0H
         ST    15,440(,13)
L45      DS    0H
         L     2,440(,13)
         LA    3,3
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
         BALR  14,15
K48      EQU   *
         L     15,440(,13)
         C     15,0(,9)
         BC    8,L44
         A     15,=F'1'
         ST    15,440(,13)
         BC    15,L45
L44      DS    0H
         LA    9,4(,9)
         LA    15,344(,13)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
K49      EQU   *
         LA    2,148
         ST    2,448(,13)
         L     2,448(,13)
         LA    3,1
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRC)
         BALR  14,15
K50      EQU   *
         L     2,448(,13)
         A     2,=F'1'
         CL    2,=F'255'
         BC    13,L51
         L     15,152(,13)
         BALR  14,15
         DC    AL1(5),AL3(27)
L51      DS    0H
         LA    3,1
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRC)
         BALR  14,15
K52      EQU   *
         L     2,448(,13)
         A     2,=F'-1'
         CL    2,=F'255'
         BC    13,L53
         L     15,152(,13)
         BALR  14,15
         DC    AL1(5),AL3(27)
L53      DS    0H
         LA    3,1
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRC)
         BALR  14,15
K54      EQU   *
         LA    2,64
         LA    3,1
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRC)
         BALR  14,15
K55      EQU   *
         L     2,448(,13)
         S     2,=F'129'
         BC    14,L56
         L     15,152(,13)
         BALR  14,15
         DC    AL1(19),AL3(27)
L56      DS    0H
         LA    3,1
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
         BALR  14,15
K57      EQU   *
         LA    15,344(,13)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
K58      EQU   *
         SLR   2,2
         ST    2,456(,13)
         L     2,456(,13)
         SLR   3,3
         CR    2,3
         LA    2,1
         BC    8,*+6
         SLR   2,2
         LTR   2,2
         BC    8,L59
         LA    2,8
         L     15,=A(G60)
         ST    15,80(,13)
         LA    15,8
         ST    15,84(,13)
         ST    2,88(,13)
         LA    15,344(,13)
         ST    15,92(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRS)
         BALR  14,15
K61      EQU   *
         LA    15,344(,13)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
K62      EQU   *
L59      DS    0H
         LA    1,80(,13)
         L     15,=V(P7@DONE)
         BALR  14,15
K63      EQU   *
         L     13,4(,13)
         LM    14,12,12(13)
         SLR   15,15
         BCR   15,14
Q1       EQU   2968
         LTORG
R1       EQU   *
         DROP  12,11
PASLINE  CSECT
         DC    A(K7),F'7',A(K10),F'9',A(K11),F'10',A(K18),F'13'
         DC    A(K22),F'14',A(K26),F'15',A(K27),F'17',A(K29),F'19'
         DC    A(K30),F'19',A(K32),F'19',A(K33),F'19',A(K34),F'19'
         DC    A(K35),F'20',A(K36),F'20',A(K37),F'20',A(K40),F'23'
         DC    A(K41),F'23',A(K42),F'23',A(K43),F'23',A(K48),F'24'
         DC    A(K49),F'25',A(K50),F'27',A(K52),F'27',A(K54),F'27'
         DC    A(K55),F'27',A(K57),F'27',A(K58),F'27',A(K61),F'29'
         DC    A(K62),F'29',A(K63),F'30'
         DC    A(0)
PASDATA  CSECT
G17      DC    X'99858440'
G21      DC    X'8799858595609699608293A48540'
G25      DC    X'A885939396A640'
G60      DC    X'A681999440998584'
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
G6       DS    0D
         DS    4X
GLOBSIZE EQU   *-PASGLOB
         END   P7@GO
* pasc370: 0 errors
