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
         LR    3,15
         ST    3,0(,2)
         L     2,3072(,10)
         L     2,0(,2)
         LTR   2,2
         BC    7,L10
         L     15,152(,13)
         BALR  14,15
         DC    AL1(6),AL3(14)
L10      DS    0H
         L     3,3076(,10)
         ST    3,0(,2)
         L     2,3072(,10)
         L     2,0(,2)
         LTR   2,2
         BC    7,L11
         L     15,152(,13)
         BALR  14,15
         DC    AL1(6),AL3(14)
L11      DS    0H
         SLR   3,3
         ST    3,4(,2)
         L     2,3072(,10)
         L     2,0(,2)
         LTR   2,2
         BC    7,L12
         L     15,152(,13)
         BALR  14,15
         DC    AL1(6),AL3(14)
L12      DS    0H
         SLR   3,3
         ST    3,8(,2)
         BC    15,L13
L9       DS    0H
         L     2,3076(,10)
         L     3,3072(,10)
         L     3,0(,3)
         LTR   3,3
         BC    7,L14
         L     15,152(,13)
         BALR  14,15
         DC    AL1(6),AL3(15)
L14      DS    0H
         L     3,0(,3)
         CR    2,3
         LA    2,1
         BC    4,*+6
         SLR   2,2
         LTR   2,2
         BC    8,L15
         L     2,3072(,10)
         L     2,0(,2)
         LTR   2,2
         BC    7,L16
         L     15,152(,13)
         BALR  14,15
         DC    AL1(6),AL3(15)
L16      DS    0H
         LA    2,4(,2)
         L     3,3076(,10)
         S     9,=F'8'
         ST    2,0(,9)
         ST    3,4(,9)
         L     1,3048(,10)
         LR    0,1
         L     15,=A(P8)
         BALR  14,15
K17      EQU   *
         LA    9,8(,9)
         BC    15,L18
L15      DS    0H
         L     2,3072(,10)
         L     2,0(,2)
         LTR   2,2
         BC    7,L19
         L     15,152(,13)
         BALR  14,15
         DC    AL1(6),AL3(16)
L19      DS    0H
         LA    2,8(,2)
         L     3,3076(,10)
         S     9,=F'8'
         ST    2,0(,9)
         ST    3,4(,9)
         L     1,3048(,10)
         LR    0,1
         L     15,=A(P8)
         BALR  14,15
K20      EQU   *
         LA    9,8(,9)
L18      DS    0H
L13      DS    0H
         LA    9,3072(,10)
         LM    10,14,3052(10)
         BCR   15,14
Q8       EQU   2968
         LTORG
R8       EQU   *
         DROP  12,11
* walk
P21      DS    0H
         LR    1,10
         LR    10,9
         S     10,144(,13)
         STM   11,14,3056(10)
         ST    1,3052(,10)
         ST    0,3048(,10)
         LR    12,15
         LA    11,2048(,12)
         LA    11,2048(,11)
         USING P21,12,11
         LA    9,Q21-0(10)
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
         BC    8,L22
         L     2,3072(,10)
         LTR   2,2
         BC    7,L23
         L     15,152(,13)
         BALR  14,15
         DC    AL1(6),AL3(22)
L23      DS    0H
         L     2,4(,2)
         S     9,=F'4'
         ST    2,0(,9)
         L     1,3048(,10)
         LR    0,1
         L     15,=A(P21)
         BALR  14,15
K24      EQU   *
         LA    9,4(,9)
         L     2,3072(,10)
         LTR   2,2
         BC    7,L25
         L     15,152(,13)
         BALR  14,15
         DC    AL1(6),AL3(23)
L25      DS    0H
         L     2,0(,2)
         LA    3,3
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
         BALR  14,15
         L     2,3072(,10)
         LTR   2,2
         BC    7,L26
         L     15,152(,13)
         BALR  14,15
         DC    AL1(6),AL3(24)
L26      DS    0H
         L     2,8(,2)
         S     9,=F'4'
         ST    2,0(,9)
         L     1,3048(,10)
         LR    0,1
         L     15,=A(P21)
         BALR  14,15
K27      EQU   *
         LA    9,4(,9)
L22      DS    0H
         LA    9,3072(,10)
         LM    10,14,3052(10)
         BCR   15,14
Q21      EQU   2968
         LTORG
R21      EQU   *
         DROP  12,11
* depth
P28      DS    0H
         LR    1,10
         LR    10,9
         S     10,144(,13)
         STM   11,14,3056(10)
         ST    1,3052(,10)
         ST    0,3048(,10)
         LR    12,15
         LA    11,2048(,12)
         LA    11,2048(,11)
         USING P28,12,11
         LA    9,Q28-0(10)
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
         BC    8,L29
         SLR   2,2
         ST    2,3040(,10)
         BC    15,L30
L29      DS    0H
         L     2,3072(,10)
         LTR   2,2
         BC    7,L31
         L     15,152(,13)
         BALR  14,15
         DC    AL1(6),AL3(33)
L31      DS    0H
         L     2,4(,2)
         S     9,=F'4'
         ST    2,0(,9)
         L     1,3048(,10)
         LR    0,1
         L     15,=A(P28)
         BALR  14,15
K32      EQU   *
         LA    9,4(,9)
         LR    2,15
         ST    2,2964(,10)
         L     2,3072(,10)
         LTR   2,2
         BC    7,L33
         L     15,152(,13)
         BALR  14,15
         DC    AL1(6),AL3(33)
L33      DS    0H
         L     2,8(,2)
         S     9,=F'4'
         ST    2,0(,9)
         L     1,3048(,10)
         LR    0,1
         L     15,=A(P28)
         BALR  14,15
K34      EQU   *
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
         BC    8,L35
         L     2,2964(,10)
         A     2,=F'1'
         BC    14,L36
         L     15,152(,13)
         BALR  14,15
         DC    AL1(19),AL3(34)
L36      DS    0H
         ST    2,3040(,10)
         BC    15,L37
L35      DS    0H
         L     2,2960(,10)
         A     2,=F'1'
         BC    14,L38
         L     15,152(,13)
         BALR  14,15
         DC    AL1(19),AL3(35)
L38      DS    0H
         ST    2,3040(,10)
L37      DS    0H
L30      DS    0H
         L     15,3040(,10)
         LA    9,3072(,10)
         LM    10,14,3052(10)
         BCR   15,14
Q28      EQU   2960
         LTORG
R28      EQU   *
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
         LA    2,1
         LA    3,10
         S     9,=F'4'
         ST    3,0(,9)
         LR    15,2
         LR    14,3
         CR    2,3
         BC    2,L39
         ST    15,456(,13)
L40      DS    0H
         LA    15,8
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@NEW)
         BALR  14,15
         LR    2,15
         ST    2,440(,13)
         L     2,440(,13)
         LTR   2,2
         BC    7,L41
         L     15,152(,13)
         BALR  14,15
         DC    AL1(6),AL3(42)
L41      DS    0H
         L     3,456(,13)
         L     4,456(,13)
         LR    1,3
         MR    0,4
         SLDA  0,32
         BC    14,L42
         L     15,152(,13)
         BALR  14,15
         DC    AL1(19),AL3(42)
L42      DS    0H
         LR    3,0
         ST    3,0(,2)
         L     2,440(,13)
         LTR   2,2
         BC    7,L43
         L     15,152(,13)
         BALR  14,15
         DC    AL1(6),AL3(43)
L43      DS    0H
         L     3,432(,13)
         ST    3,4(,2)
         L     2,440(,13)
         ST    2,432(,13)
         L     15,456(,13)
         C     15,0(,9)
         BC    8,L39
         A     15,=F'1'
         ST    15,456(,13)
         BC    15,L40
L39      DS    0H
         LA    9,4(,9)
         SLR   2,2
         ST    2,464(,13)
         L     2,432(,13)
         ST    2,440(,13)
L44      DS    0H
         L     2,440(,13)
         SLR   3,3
         CR    2,3
         LA    2,1
         BC    7,*+6
         SLR   2,2
         LTR   2,2
         BC    8,L45
         L     2,464(,13)
         L     3,440(,13)
         LTR   3,3
         BC    7,L46
         L     15,152(,13)
         BALR  14,15
         DC    AL1(6),AL3(49)
L46      DS    0H
         L     3,0(,3)
         AR    2,3
         BC    14,L47
         L     15,152(,13)
         BALR  14,15
         DC    AL1(19),AL3(49)
L47      DS    0H
         ST    2,464(,13)
         L     2,440(,13)
         ST    2,448(,13)
         L     2,440(,13)
         LTR   2,2
         BC    7,L48
         L     15,152(,13)
         BALR  14,15
         DC    AL1(6),AL3(51)
L48      DS    0H
         L     2,4(,2)
         ST    2,440(,13)
         L     2,448(,13)
         ST    2,80(,13)
         LA    15,52
         ST    15,84(,13)
         LA    1,80(,13)
         L     15,=V(P7@DISP)
         BALR  14,15
         BC    15,L44
L45      DS    0H
         L     2,464(,13)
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
         ST    2,472(,13)
         LA    2,472(,13)
         LA    3,50
         S     9,=F'8'
         ST    2,0(,9)
         ST    3,4(,9)
         LR    0,10
         L     15,=A(P8)
         BALR  14,15
K49      EQU   *
         LA    9,8(,9)
         LA    2,472(,13)
         LA    3,30
         S     9,=F'8'
         ST    2,0(,9)
         ST    3,4(,9)
         LR    0,10
         L     15,=A(P8)
         BALR  14,15
K50      EQU   *
         LA    9,8(,9)
         LA    2,472(,13)
         LA    3,70
         S     9,=F'8'
         ST    2,0(,9)
         ST    3,4(,9)
         LR    0,10
         L     15,=A(P8)
         BALR  14,15
K51      EQU   *
         LA    9,8(,9)
         LA    2,472(,13)
         LA    3,20
         S     9,=F'8'
         ST    2,0(,9)
         ST    3,4(,9)
         LR    0,10
         L     15,=A(P8)
         BALR  14,15
K52      EQU   *
         LA    9,8(,9)
         LA    2,472(,13)
         LA    3,40
         S     9,=F'8'
         ST    2,0(,9)
         ST    3,4(,9)
         LR    0,10
         L     15,=A(P8)
         BALR  14,15
K53      EQU   *
         LA    9,8(,9)
         LA    2,472(,13)
         LA    3,60
         S     9,=F'8'
         ST    2,0(,9)
         ST    3,4(,9)
         LR    0,10
         L     15,=A(P8)
         BALR  14,15
K54      EQU   *
         LA    9,8(,9)
         LA    2,472(,13)
         LA    3,80
         S     9,=F'8'
         ST    2,0(,9)
         ST    3,4(,9)
         LR    0,10
         L     15,=A(P8)
         BALR  14,15
K55      EQU   *
         LA    9,8(,9)
         LA    2,472(,13)
         LA    3,35
         S     9,=F'8'
         ST    2,0(,9)
         ST    3,4(,9)
         LR    0,10
         L     15,=A(P8)
         BALR  14,15
K56      EQU   *
         LA    9,8(,9)
         L     2,472(,13)
         S     9,=F'4'
         ST    2,0(,9)
         LR    0,10
         L     15,=A(P21)
         BALR  14,15
K57      EQU   *
         LA    9,4(,9)
         LA    15,344(,13)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
         L     2,472(,13)
         S     9,=F'4'
         ST    2,0(,9)
         LR    0,10
         L     15,=A(P28)
         BALR  14,15
K58      EQU   *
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
         LA    15,344(,13)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
         L     2,472(,13)
         LTR   2,2
         BC    7,L59
         L     15,152(,13)
         BALR  14,15
         DC    AL1(6),AL3(62)
L59      DS    0H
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
         LA    2,64
         LA    3,1
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRC)
         BALR  14,15
         L     2,0(,9)
         L     2,4(,2)
         LTR   2,2
         BC    7,L60
         L     15,152(,13)
         BALR  14,15
         DC    AL1(6),AL3(63)
L60      DS    0H
         L     2,0(,2)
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
         L     2,0(,9)
         L     2,8(,2)
         LTR   2,2
         BC    7,L61
         L     15,152(,13)
         BALR  14,15
         DC    AL1(6),AL3(63)
L61      DS    0H
         L     2,8(,2)
         LTR   2,2
         BC    7,L62
         L     15,152(,13)
         BALR  14,15
         DC    AL1(6),AL3(63)
L62      DS    0H
         L     2,0(,2)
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
         LA    9,4(,9)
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
PASRTAB  DC    F'4'
         DC    A(P8,R8),AL1(6)
         DC    X'C9D5E2C5D9E340404040404040404040'
         DC    X'404040404040404040404040404040'
         DC    A(P21,R21),AL1(4)
         DC    X'E6C1D3D2404040404040404040404040'
         DC    X'404040404040404040404040404040'
         DC    A(P28,R28),AL1(5)
         DC    X'C4C5D7E3C84040404040404040404040'
         DC    X'404040404040404040404040404040'
         DC    A(P1,R1),AL1(16)
         DC    X'A3888540948189954097999687998194'
         DC    X'404040404040404040404040404040'
PASCODE  CSECT
PASLINE  CSECT
         DC    A(K17),F'15'
         DC    A(K20),F'16'
         DC    A(K24),F'22'
         DC    A(K27),F'24'
         DC    A(K32),F'33'
         DC    A(K34),F'33'
         DC    A(K49),F'56'
         DC    A(K50),F'56'
         DC    A(K51),F'56'
         DC    A(K52),F'57'
         DC    A(K53),F'57'
         DC    A(K54),F'57'
         DC    A(K55),F'58'
         DC    A(K56),F'58'
         DC    A(K57),F'59'
         DC    A(K58),F'61'
         DC    A(0)
PASGLOB  CSECT
GLOBSIZE EQU   *-PASGLOB
         END   P7@GO
* pasc370: 0 errors
