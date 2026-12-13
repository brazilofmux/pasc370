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
* insert
P8       DS    0H
         LR    1,10
         LR    10,9
         S     10,144(,13)
         STM   11,14,3056(10)
         ST    1,3052(,10)
         ST    0,3048(,10)
         LR    12,15
         LA    11,2048(,12)
         LA    11,2048(,11)
         USING P8,12,11
         LA    9,Q8-0(10)
         CL    9,148(,13)
         BC    10,*+14
         L     15,152(,13)
         BALR  14,15
         DC    AL1(25),AL3(11)
         L     2,3072(,10)
         L     2,0(,2)
         SLR   3,3
         CR    2,3
         LA    2,1
         BC    8,*+6
         SLR   2,2
         LTR   2,2
         BC    8,L9
         L     2,3072(,10)
         LA    15,12
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@NEW)
         BALR  14,15
K10      EQU   *
         LR    3,15
         ST    3,0(,2)
         L     2,3072(,10)
         L     2,0(,2)
         LTR   2,2
         BC    7,L11
         L     15,152(,13)
         BALR  14,15
         DC    AL1(6),AL3(14)
L11      DS    0H
         L     3,3076(,10)
         ST    3,0(,2)
         L     2,3072(,10)
         L     2,0(,2)
         LTR   2,2
         BC    7,L12
         L     15,152(,13)
         BALR  14,15
         DC    AL1(6),AL3(14)
L12      DS    0H
         SLR   3,3
         ST    3,4(,2)
         L     2,3072(,10)
         L     2,0(,2)
         LTR   2,2
         BC    7,L13
         L     15,152(,13)
         BALR  14,15
         DC    AL1(6),AL3(14)
L13      DS    0H
         SLR   3,3
         ST    3,8(,2)
         BC    15,L14
L9       DS    0H
         L     2,3076(,10)
         L     3,3072(,10)
         L     3,0(,3)
         LTR   3,3
         BC    7,L15
         L     15,152(,13)
         BALR  14,15
         DC    AL1(6),AL3(15)
L15      DS    0H
         L     3,0(,3)
         CR    2,3
         LA    2,1
         BC    4,*+6
         SLR   2,2
         LTR   2,2
         BC    8,L16
         L     2,3072(,10)
         L     2,0(,2)
         LTR   2,2
         BC    7,L17
         L     15,152(,13)
         BALR  14,15
         DC    AL1(6),AL3(15)
L17      DS    0H
         LA    2,4(,2)
         L     3,3076(,10)
         S     9,=F'8'
         ST    2,0(,9)
         ST    3,4(,9)
         L     1,3048(,10)
         LR    0,1
         L     15,=A(P8)
         BALR  14,15
K18      EQU   *
         LA    9,8(,9)
         BC    15,L19
L16      DS    0H
         L     2,3072(,10)
         L     2,0(,2)
         LTR   2,2
         BC    7,L20
         L     15,152(,13)
         BALR  14,15
         DC    AL1(6),AL3(16)
L20      DS    0H
         LA    2,8(,2)
         L     3,3076(,10)
         S     9,=F'8'
         ST    2,0(,9)
         ST    3,4(,9)
         L     1,3048(,10)
         LR    0,1
         L     15,=A(P8)
         BALR  14,15
K21      EQU   *
         LA    9,8(,9)
L19      DS    0H
L14      DS    0H
         LA    9,3072(,10)
         LM    10,14,3052(10)
         BCR   15,14
Q8       EQU   2968
         LTORG
R8       EQU   *
         DROP  12,11
* walk
P22      DS    0H
         LR    1,10
         LR    10,9
         S     10,144(,13)
         STM   11,14,3056(10)
         ST    1,3052(,10)
         ST    0,3048(,10)
         LR    12,15
         LA    11,2048(,12)
         LA    11,2048(,11)
         USING P22,12,11
         LA    9,Q22-0(10)
         CL    9,148(,13)
         BC    10,*+14
         L     15,152(,13)
         BALR  14,15
         DC    AL1(25),AL3(20)
         L     2,3072(,10)
         SLR   3,3
         CR    2,3
         LA    2,1
         BC    7,*+6
         SLR   2,2
         LTR   2,2
         BC    8,L23
         L     2,3072(,10)
         LTR   2,2
         BC    7,L24
         L     15,152(,13)
         BALR  14,15
         DC    AL1(6),AL3(22)
L24      DS    0H
         L     2,4(,2)
         S     9,=F'4'
         ST    2,0(,9)
         L     1,3048(,10)
         LR    0,1
         L     15,=A(P22)
         BALR  14,15
K25      EQU   *
         LA    9,4(,9)
         L     2,3072(,10)
         LTR   2,2
         BC    7,L26
         L     15,152(,13)
         BALR  14,15
         DC    AL1(6),AL3(23)
L26      DS    0H
         L     2,0(,2)
         LA    3,3
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
         BALR  14,15
K27      EQU   *
         L     2,3072(,10)
         LTR   2,2
         BC    7,L28
         L     15,152(,13)
         BALR  14,15
         DC    AL1(6),AL3(24)
L28      DS    0H
         L     2,8(,2)
         S     9,=F'4'
         ST    2,0(,9)
         L     1,3048(,10)
         LR    0,1
         L     15,=A(P22)
         BALR  14,15
K29      EQU   *
         LA    9,4(,9)
L23      DS    0H
         LA    9,3072(,10)
         LM    10,14,3052(10)
         BCR   15,14
Q22      EQU   2968
         LTORG
R22      EQU   *
         DROP  12,11
* depth
P30      DS    0H
         LR    1,10
         LR    10,9
         S     10,144(,13)
         STM   11,14,3056(10)
         ST    1,3052(,10)
         ST    0,3048(,10)
         LR    12,15
         LA    11,2048(,12)
         LA    11,2048(,11)
         USING P30,12,11
         LA    9,Q30-0(10)
         CL    9,148(,13)
         BC    10,*+14
         L     15,152(,13)
         BALR  14,15
         DC    AL1(25),AL3(30)
         L     2,3072(,10)
         SLR   3,3
         CR    2,3
         LA    2,1
         BC    8,*+6
         SLR   2,2
         LTR   2,2
         BC    8,L31
         SLR   2,2
         ST    2,3040(,10)
         BC    15,L32
L31      DS    0H
         L     2,3072(,10)
         LTR   2,2
         BC    7,L33
         L     15,152(,13)
         BALR  14,15
         DC    AL1(6),AL3(33)
L33      DS    0H
         L     2,4(,2)
         S     9,=F'4'
         ST    2,0(,9)
         L     1,3048(,10)
         LR    0,1
         L     15,=A(P30)
         BALR  14,15
K34      EQU   *
         LA    9,4(,9)
         LR    2,15
         ST    2,2964(,10)
         L     2,3072(,10)
         LTR   2,2
         BC    7,L35
         L     15,152(,13)
         BALR  14,15
         DC    AL1(6),AL3(33)
L35      DS    0H
         L     2,8(,2)
         S     9,=F'4'
         ST    2,0(,9)
         L     1,3048(,10)
         LR    0,1
         L     15,=A(P30)
         BALR  14,15
K36      EQU   *
         LA    9,4(,9)
         LR    2,15
         ST    2,2960(,10)
         L     2,2964(,10)
         L     3,2960(,10)
         CR    2,3
         LA    2,1
         BC    2,*+6
         SLR   2,2
         LTR   2,2
         BC    8,L37
         L     2,2964(,10)
         A     2,=F'1'
         BC    14,L38
         L     15,152(,13)
         BALR  14,15
         DC    AL1(19),AL3(34)
L38      DS    0H
         ST    2,3040(,10)
         BC    15,L39
L37      DS    0H
         L     2,2960(,10)
         A     2,=F'1'
         BC    14,L40
         L     15,152(,13)
         BALR  14,15
         DC    AL1(19),AL3(35)
L40      DS    0H
         ST    2,3040(,10)
L39      DS    0H
L32      DS    0H
         L     15,3040(,10)
         LA    9,3072(,10)
         LM    10,14,3052(10)
         BCR   15,14
Q30      EQU   2960
         LTORG
R30      EQU   *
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
K41      EQU   *
         LR    9,15
         LR    10,9
         S     10,144(,13)
         LA    9,Q1-0(10)
         SLR   2,2
         ST    2,432(,13)
         LA    2,1
         LA    3,10
         S     9,=F'4'
         ST    3,0(,9)
         LR    15,2
         LR    14,3
         CR    2,3
         BC    2,L42
         ST    15,456(,13)
L43      DS    0H
         LA    15,8
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@NEW)
         BALR  14,15
K44      EQU   *
         LR    2,15
         ST    2,440(,13)
         L     2,440(,13)
         LTR   2,2
         BC    7,L45
         L     15,152(,13)
         BALR  14,15
         DC    AL1(6),AL3(42)
L45      DS    0H
         L     3,456(,13)
         L     4,456(,13)
         LR    1,3
         MR    0,4
         SLDA  0,32
         BC    14,L46
         L     15,152(,13)
         BALR  14,15
         DC    AL1(19),AL3(42)
L46      DS    0H
         LR    3,0
         ST    3,0(,2)
         L     2,440(,13)
         LTR   2,2
         BC    7,L47
         L     15,152(,13)
         BALR  14,15
         DC    AL1(6),AL3(43)
L47      DS    0H
         L     3,432(,13)
         ST    3,4(,2)
         L     2,440(,13)
         ST    2,432(,13)
         L     15,456(,13)
         C     15,0(,9)
         BC    8,L42
         A     15,=F'1'
         ST    15,456(,13)
         BC    15,L43
L42      DS    0H
         LA    9,4(,9)
         SLR   2,2
         ST    2,464(,13)
         L     2,432(,13)
         ST    2,440(,13)
L48      DS    0H
         L     2,440(,13)
         SLR   3,3
         CR    2,3
         LA    2,1
         BC    7,*+6
         SLR   2,2
         LTR   2,2
         BC    8,L49
         L     2,464(,13)
         L     3,440(,13)
         LTR   3,3
         BC    7,L50
         L     15,152(,13)
         BALR  14,15
         DC    AL1(6),AL3(49)
L50      DS    0H
         L     3,0(,3)
         AR    2,3
         BC    14,L51
         L     15,152(,13)
         BALR  14,15
         DC    AL1(19),AL3(49)
L51      DS    0H
         ST    2,464(,13)
         L     2,440(,13)
         ST    2,448(,13)
         L     2,440(,13)
         LTR   2,2
         BC    7,L52
         L     15,152(,13)
         BALR  14,15
         DC    AL1(6),AL3(51)
L52      DS    0H
         L     2,4(,2)
         ST    2,440(,13)
         L     2,448(,13)
         ST    2,80(,13)
         LA    15,52
         ST    15,84(,13)
         LA    1,80(,13)
         L     15,=V(P7@DISP)
         BALR  14,15
K53      EQU   *
         BC    15,L48
L49      DS    0H
         L     2,464(,13)
         LA    3,1
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
         BALR  14,15
K54      EQU   *
         LA    15,344(,13)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
K55      EQU   *
         SLR   2,2
         ST    2,472(,13)
         LA    2,472(,13)
         LA    3,50
         S     9,=F'8'
         ST    2,0(,9)
         ST    3,4(,9)
         LR    0,10
         L     15,=A(P8)
         BALR  14,15
K56      EQU   *
         LA    9,8(,9)
         LA    2,472(,13)
         LA    3,30
         S     9,=F'8'
         ST    2,0(,9)
         ST    3,4(,9)
         LR    0,10
         L     15,=A(P8)
         BALR  14,15
K57      EQU   *
         LA    9,8(,9)
         LA    2,472(,13)
         LA    3,70
         S     9,=F'8'
         ST    2,0(,9)
         ST    3,4(,9)
         LR    0,10
         L     15,=A(P8)
         BALR  14,15
K58      EQU   *
         LA    9,8(,9)
         LA    2,472(,13)
         LA    3,20
         S     9,=F'8'
         ST    2,0(,9)
         ST    3,4(,9)
         LR    0,10
         L     15,=A(P8)
         BALR  14,15
K59      EQU   *
         LA    9,8(,9)
         LA    2,472(,13)
         LA    3,40
         S     9,=F'8'
         ST    2,0(,9)
         ST    3,4(,9)
         LR    0,10
         L     15,=A(P8)
         BALR  14,15
K60      EQU   *
         LA    9,8(,9)
         LA    2,472(,13)
         LA    3,60
         S     9,=F'8'
         ST    2,0(,9)
         ST    3,4(,9)
         LR    0,10
         L     15,=A(P8)
         BALR  14,15
K61      EQU   *
         LA    9,8(,9)
         LA    2,472(,13)
         LA    3,80
         S     9,=F'8'
         ST    2,0(,9)
         ST    3,4(,9)
         LR    0,10
         L     15,=A(P8)
         BALR  14,15
K62      EQU   *
         LA    9,8(,9)
         LA    2,472(,13)
         LA    3,35
         S     9,=F'8'
         ST    2,0(,9)
         ST    3,4(,9)
         LR    0,10
         L     15,=A(P8)
         BALR  14,15
K63      EQU   *
         LA    9,8(,9)
         L     2,472(,13)
         S     9,=F'4'
         ST    2,0(,9)
         LR    0,10
         L     15,=A(P22)
         BALR  14,15
K64      EQU   *
         LA    9,4(,9)
         LA    15,344(,13)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
K65      EQU   *
         L     2,472(,13)
         S     9,=F'4'
         ST    2,0(,9)
         LR    0,10
         L     15,=A(P30)
         BALR  14,15
K66      EQU   *
         LA    9,4(,9)
         LR    2,15
         LA    3,1
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
         BALR  14,15
K67      EQU   *
         LA    15,344(,13)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
K68      EQU   *
         L     2,472(,13)
         LTR   2,2
         BC    7,L69
         L     15,152(,13)
         BALR  14,15
         DC    AL1(6),AL3(62)
L69      DS    0H
         S     9,=F'4'
         ST    2,0(,9)
         L     2,0(,9)
         L     2,0(,2)
         LA    3,1
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
         BALR  14,15
K70      EQU   *
         LA    2,64
         LA    3,1
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRC)
         BALR  14,15
K71      EQU   *
         L     2,0(,9)
         L     2,4(,2)
         LTR   2,2
         BC    7,L72
         L     15,152(,13)
         BALR  14,15
         DC    AL1(6),AL3(63)
L72      DS    0H
         L     2,0(,2)
         LA    3,1
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
         BALR  14,15
K73      EQU   *
         LA    2,64
         LA    3,1
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRC)
         BALR  14,15
K74      EQU   *
         L     2,0(,9)
         L     2,8(,2)
         LTR   2,2
         BC    7,L75
         L     15,152(,13)
         BALR  14,15
         DC    AL1(6),AL3(63)
L75      DS    0H
         L     2,8(,2)
         LTR   2,2
         BC    7,L76
         L     15,152(,13)
         BALR  14,15
         DC    AL1(6),AL3(63)
L76      DS    0H
         L     2,0(,2)
         LA    3,1
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
         BALR  14,15
K77      EQU   *
         LA    15,344(,13)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
K78      EQU   *
         LA    9,4(,9)
         LA    1,80(,13)
         L     15,=V(P7@DONE)
         BALR  14,15
K79      EQU   *
         L     13,4(,13)
         LM    14,12,12(13)
         SLR   15,15
         BCR   15,14
Q1       EQU   2968
         LTORG
R1       EQU   *
         DROP  12,11
PASLINE  CSECT
         DC    A(K10),F'13',A(K18),F'15',A(K21),F'16',A(K25),F'22'
         DC    A(K27),F'23',A(K29),F'24',A(K34),F'33',A(K36),F'33'
         DC    A(K41),F'36',A(K44),F'41',A(K53),F'52',A(K54),F'54'
         DC    A(K55),F'54',A(K56),F'56',A(K57),F'56',A(K58),F'56'
         DC    A(K59),F'57',A(K60),F'57',A(K61),F'57',A(K62),F'58'
         DC    A(K63),F'58',A(K64),F'59',A(K65),F'60',A(K66),F'61'
         DC    A(K67),F'61',A(K68),F'61',A(K70),F'63',A(K71),F'63'
         DC    A(K73),F'63',A(K74),F'63',A(K77),F'63',A(K78),F'63'
         DC    A(K79),F'64'
         DC    A(0)
PASDATA  CSECT
PASRTAB  DC    F'4'
         DC    A(P8,R8),AL1(6)
         DC    X'C9D5E2C5D9E340404040404040404040'
         DC    X'404040404040404040404040404040'
         DC    A(P22,R22),AL1(4)
         DC    X'E6C1D3D2404040404040404040404040'
         DC    X'404040404040404040404040404040'
         DC    A(P30,R30),AL1(5)
         DC    X'C4C5D7E3C84040404040404040404040'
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
G5       DS    0D
         DS    4X
G6       DS    0D
         DS    4X
G7       DS    0D
         DS    4X
GLOBSIZE EQU   *-PASGLOB
         END   P7@GO
* pasc370: 0 errors
