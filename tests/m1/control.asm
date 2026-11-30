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
G6       DS    0D
         DS    4X
PASCODE  CSECT
PASGLOB  CSECT
G7       DS    0D
         DS    4X
PASCODE  CSECT
PASGLOB  CSECT
G8       DS    0D
         DS    4X
PASCODE  CSECT
* classify
P9       DS    0H
         LR    1,10
         LR    10,9
         S     10,144(,13)
         STM   11,14,3056(10)
         ST    1,3052(,10)
         ST    0,3048(,10)
         LR    12,15
         LA    11,2048(,12)
         LA    11,2048(,11)
         USING P9,12,11
         LA    9,Q9-0(10)
         CL    9,148(,13)
         BC    10,*+14
         L     15,152(,13)
         BALR  14,15
         DC    AL1(25),AL3(10)
         L     2,3072(,10)
         C     2,=F'1'
         BC    8,L11
         BC    15,L12
L11      DS    0H
PASDATA  CSECT
G13      DC    X'96958540'
PASCODE  CSECT
         LA    3,4
         L     15,=A(G13)
         ST    15,80(,13)
         LA    15,4
         ST    15,84(,13)
         ST    3,88(,13)
         LA    15,344(,13)
         ST    15,92(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRS)
         BALR  14,15
         BC    15,L10
L12      DS    0H
         C     2,=F'2'
         BC    8,L14
         C     2,=F'3'
         BC    8,L14
         BC    15,L15
L14      DS    0H
PASDATA  CSECT
G16      DC    X'A3A69660A38899858540'
PASCODE  CSECT
         LA    3,10
         L     15,=A(G16)
         ST    15,80(,13)
         LA    15,10
         ST    15,84(,13)
         ST    3,88(,13)
         LA    15,344(,13)
         ST    15,92(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRS)
         BALR  14,15
         BC    15,L10
L15      DS    0H
         C     2,=F'-3'
         BC    8,L17
         BC    15,L18
L17      DS    0H
PASDATA  CSECT
G19      DC    X'95858740'
PASCODE  CSECT
         LA    3,4
         L     15,=A(G19)
         ST    15,80(,13)
         LA    15,4
         ST    15,84(,13)
         ST    3,88(,13)
         LA    15,344(,13)
         ST    15,92(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRS)
         BALR  14,15
         BC    15,L10
L18      DS    0H
         C     2,=F'10'
         BC    8,L20
         BC    15,L21
L20      DS    0H
PASDATA  CSECT
G22      DC    X'A3859540'
PASCODE  CSECT
         LA    3,4
         L     15,=A(G22)
         ST    15,80(,13)
         LA    15,4
         ST    15,84(,13)
         ST    3,88(,13)
         LA    15,344(,13)
         ST    15,92(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRS)
         BALR  14,15
         BC    15,L10
L21      DS    0H
         C     2,=F'-100'
         BC    8,L23
         C     2,=F'100'
         BC    8,L23
         BC    15,L24
L23      DS    0H
PASDATA  CSECT
G25      DC    X'88A4958499858440'
PASCODE  CSECT
         LA    3,8
         L     15,=A(G25)
         ST    15,80(,13)
         LA    15,8
         ST    15,84(,13)
         ST    3,88(,13)
         LA    15,344(,13)
         ST    15,92(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRS)
         BALR  14,15
         BC    15,L10
L24      DS    0H
         L     15,152(,13)
         BALR  14,15
         DC    AL1(1),AL3(17)
L10      DS    0H
         LA    9,3072(,10)
         LM    10,14,3052(10)
         BCR   15,14
Q9       EQU   2968
         LTORG
R9       EQU   *
         DROP  12,11
* forward2
P27      DS    0H
         LR    1,10
         LR    10,9
         S     10,144(,13)
         STM   11,14,3056(10)
         ST    1,3052(,10)
         ST    0,3048(,10)
         LR    12,15
         LA    11,2048(,12)
         LA    11,2048(,11)
         USING P27,12,11
         LA    9,Q27-0(10)
         CL    9,148(,13)
         BC    10,*+14
         L     15,152(,13)
         BALR  14,15
         DC    AL1(25),AL3(22)
PASDATA  CSECT
G28      DC    X'86F27A'
PASCODE  CSECT
         LA    2,3
         L     15,=A(G28)
         ST    15,80(,13)
         LA    15,3
         ST    15,84(,13)
         ST    2,88(,13)
         LA    15,344(,13)
         ST    15,92(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRS)
         BALR  14,15
         L     2,3072(,10)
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
         L     2,3072(,10)
         SLR   3,3
         CR    2,3
         LA    2,1
         BC    2,*+6
         SLR   2,2
         LTR   2,2
         BC    8,L29
         L     2,3072(,10)
         S     2,=F'1'
         BC    14,L30
         L     15,152(,13)
         BALR  14,15
         DC    AL1(19),AL3(24)
L30      DS    0H
         S     9,=F'4'
         ST    2,0(,9)
         L     1,3048(,10)
         LR    0,1
         L     15,=A(P26)
         BALR  14,15
K31      EQU   *
         LA    9,4(,9)
L29      DS    0H
         LA    9,3072(,10)
         LM    10,14,3052(10)
         BCR   15,14
Q27      EQU   2968
         LTORG
R27      EQU   *
         DROP  12,11
* forward1
P26      DS    0H
         LR    1,10
         LR    10,9
         S     10,144(,13)
         STM   11,14,3056(10)
         ST    1,3052(,10)
         ST    0,3048(,10)
         LR    12,15
         LA    11,2048(,12)
         LA    11,2048(,11)
         USING P26,12,11
         LA    9,Q26-0(10)
         CL    9,148(,13)
         BC    10,*+14
         L     15,152(,13)
         BALR  14,15
         DC    AL1(25),AL3(27)
PASDATA  CSECT
G32      DC    X'86F17A'
PASCODE  CSECT
         LA    2,3
         L     15,=A(G32)
         ST    15,80(,13)
         LA    15,3
         ST    15,84(,13)
         ST    2,88(,13)
         LA    15,344(,13)
         ST    15,92(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRS)
         BALR  14,15
         L     2,3072(,10)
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
         L     2,3072(,10)
         SLR   3,3
         CR    2,3
         LA    2,1
         BC    2,*+6
         SLR   2,2
         LTR   2,2
         BC    8,L33
         L     2,3072(,10)
         S     2,=F'1'
         BC    14,L34
         L     15,152(,13)
         BALR  14,15
         DC    AL1(19),AL3(29)
L34      DS    0H
         S     9,=F'4'
         ST    2,0(,9)
         L     1,3048(,10)
         LR    0,1
         L     15,=A(P27)
         BALR  14,15
K35      EQU   *
         LA    9,4(,9)
L33      DS    0H
         LA    9,3072(,10)
         LM    10,14,3052(10)
         BCR   15,14
Q26      EQU   2968
         LTORG
R26      EQU   *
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
L36      DS    0H
         L     2,432(,13)
         LA    3,5
         CR    2,3
         LA    2,1
         BC    4,*+6
         SLR   2,2
         LTR   2,2
         BC    8,L37
         L     2,432(,13)
         A     2,=F'1'
         BC    14,L38
         L     15,152(,13)
         BALR  14,15
         DC    AL1(19),AL3(34)
L38      DS    0H
         ST    2,432(,13)
         BC    15,L36
L37      DS    0H
         L     2,432(,13)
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
L39      DS    0H
         L     2,432(,13)
         S     2,=F'2'
         BC    14,L40
         L     15,152(,13)
         BALR  14,15
         DC    AL1(19),AL3(36)
L40      DS    0H
         ST    2,432(,13)
         L     2,432(,13)
         SLR   3,3
         CR    2,3
         LA    2,1
         BC    4,*+6
         SLR   2,2
         LTR   2,2
         BC    8,L39
         L     2,432(,13)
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
         LA    2,3
         L     3,=F'-2'
         S     9,=F'4'
         ST    3,0(,9)
         LR    15,2
         LR    14,3
         CR    2,3
         BC    4,L41
         ST    15,432(,13)
L42      DS    0H
         L     2,432(,13)
         LA    3,3
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
         BALR  14,15
         L     15,432(,13)
         C     15,0(,9)
         BC    8,L41
         BCTR  15,0
         ST    15,432(,13)
         BC    15,L42
L41      DS    0H
         LA    9,4(,9)
         LA    15,344(,13)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
         LA    2,5
         LA    3,4
         S     9,=F'4'
         ST    3,0(,9)
         LR    15,2
         LR    14,3
         CR    2,3
         BC    2,L43
         ST    15,432(,13)
L44      DS    0H
PASDATA  CSECT
G45      DC    X'9585A58599'
PASCODE  CSECT
         LA    2,5
         L     15,=A(G45)
         ST    15,80(,13)
         LA    15,5
         ST    15,84(,13)
         ST    2,88(,13)
         LA    15,344(,13)
         ST    15,92(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRS)
         BALR  14,15
         L     15,432(,13)
         C     15,0(,9)
         BC    8,L43
         A     15,=F'1'
         ST    15,432(,13)
         BC    15,L44
L43      DS    0H
         LA    9,4(,9)
         L     2,=F'2147483645'
         L     3,=F'2147483647'
         S     9,=F'4'
         ST    3,0(,9)
         LR    15,2
         LR    14,3
         CR    2,3
         BC    2,L46
         ST    15,432(,13)
L47      DS    0H
         L     2,432(,13)
         S     2,=F'2147483647'
         BC    14,L48
         L     15,152(,13)
         BALR  14,15
         DC    AL1(19),AL3(41)
L48      DS    0H
         LA    3,3
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
         BALR  14,15
         L     15,432(,13)
         C     15,0(,9)
         BC    8,L46
         A     15,=F'1'
         ST    15,432(,13)
         BC    15,L47
L46      DS    0H
         LA    9,4(,9)
         LA    15,344(,13)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
         SLR   2,2
         ST    2,440(,13)
         LA    2,1
         LA    3,10
         S     9,=F'4'
         ST    3,0(,9)
         LR    15,2
         LR    14,3
         CR    2,3
         BC    2,L49
         ST    15,432(,13)
L50      DS    0H
         L     2,432(,13)
         N     2,=F'1'
         LTR   2,2
         BC    8,L51
         L     2,440(,13)
         L     3,432(,13)
         AR    2,3
         BC    14,L52
         L     15,152(,13)
         BALR  14,15
         DC    AL1(19),AL3(46)
L52      DS    0H
         ST    2,440(,13)
         BC    15,L53
L51      DS    0H
         L     2,432(,13)
         LA    3,4
         LTR   3,3
         BC    2,L54
         L     15,152(,13)
         BALR  14,15
         DC    AL1(2),AL3(46)
L54      DS    0H
         LR    0,2
         SRDA  0,32
         DR    0,3
         LTR   0,0
         BC    11,*+6
         AR    0,3
         LR    2,0
         SLR   3,3
         CR    2,3
         LA    2,1
         BC    8,*+6
         SLR   2,2
         LTR   2,2
         BC    8,L55
         L     2,440(,13)
         L     3,432(,13)
         SR    2,3
         BC    14,L56
         L     15,152(,13)
         BALR  14,15
         DC    AL1(19),AL3(47)
L56      DS    0H
         ST    2,440(,13)
         BC    15,L57
L55      DS    0H
         L     2,440(,13)
         LA    3,2
         LR    1,2
         MR    0,3
         SLDA  0,32
         BC    14,L58
         L     15,152(,13)
         BALR  14,15
         DC    AL1(19),AL3(47)
L58      DS    0H
         LR    2,0
         ST    2,440(,13)
         L     2,440(,13)
         A     2,=F'1'
         BC    14,L59
         L     15,152(,13)
         BALR  14,15
         DC    AL1(19),AL3(47)
L59      DS    0H
         ST    2,440(,13)
L57      DS    0H
L53      DS    0H
         L     15,432(,13)
         C     15,0(,9)
         BC    8,L49
         A     15,=F'1'
         ST    15,432(,13)
         BC    15,L50
L49      DS    0H
         LA    9,4(,9)
         L     2,440(,13)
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
         LA    2,1
         S     9,=F'4'
         ST    2,0(,9)
         LR    0,10
         L     15,=A(P9)
         BALR  14,15
K60      EQU   *
         LA    9,4(,9)
         LA    2,3
         S     9,=F'4'
         ST    2,0(,9)
         LR    0,10
         L     15,=A(P9)
         BALR  14,15
K61      EQU   *
         LA    9,4(,9)
         L     2,=F'-3'
         S     9,=F'4'
         ST    2,0(,9)
         LR    0,10
         L     15,=A(P9)
         BALR  14,15
K62      EQU   *
         LA    9,4(,9)
         LA    2,10
         S     9,=F'4'
         ST    2,0(,9)
         LR    0,10
         L     15,=A(P9)
         BALR  14,15
K63      EQU   *
         LA    9,4(,9)
         LA    2,100
         S     9,=F'4'
         ST    2,0(,9)
         LR    0,10
         L     15,=A(P9)
         BALR  14,15
K64      EQU   *
         LA    9,4(,9)
         L     2,=F'-100'
         S     9,=F'4'
         ST    2,0(,9)
         LR    0,10
         L     15,=A(P9)
         BALR  14,15
K65      EQU   *
         LA    9,4(,9)
         LA    15,344(,13)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
         LA    2,152
         ST    2,448(,13)
         L     2,448(,13)
         C     2,=F'129'
         BC    8,L67
         BC    15,L68
L67      DS    0H
         LA    3,129
         LA    4,1
         ST    3,80(,13)
         ST    4,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRC)
         BALR  14,15
         LA    15,344(,13)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
         BC    15,L66
L68      DS    0H
         C     2,=F'152'
         BC    8,L69
         C     2,=F'153'
         BC    8,L69
         BC    15,L70
L69      DS    0H
PASDATA  CSECT
G71      DC    X'984096994099'
PASCODE  CSECT
         LA    3,6
         L     15,=A(G71)
         ST    15,80(,13)
         LA    15,6
         ST    15,84(,13)
         ST    3,88(,13)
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
         BC    15,L66
L70      DS    0H
         L     15,152(,13)
         BALR  14,15
         DC    AL1(1),AL3(53)
L66      DS    0H
         SLR   2,2
         ST    2,432(,13)
B2       EQU   P1
L2       DS    0H
         LA    9,Q1-0(10)
         L     2,432(,13)
         A     2,=F'1'
         BC    14,L72
         L     15,152(,13)
         BALR  14,15
         DC    AL1(19),AL3(55)
L72      DS    0H
         ST    2,432(,13)
         L     2,432(,13)
         LA    3,5
         CR    2,3
         LA    2,1
         BC    4,*+6
         SLR   2,2
         LTR   2,2
         BC    8,L73
         BC    15,L2
L73      DS    0H
         L     2,432(,13)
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
         BC    15,L3
PASDATA  CSECT
G74      DC    X'A2928997978584'
PASCODE  CSECT
         LA    2,7
         L     15,=A(G74)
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
B3       EQU   P1
L3       DS    0H
         LA    9,Q1-0(10)
         LA    2,4
         S     9,=F'4'
         ST    2,0(,9)
         LR    0,10
         L     15,=A(P26)
         BALR  14,15
K75      EQU   *
         LA    9,4(,9)
         LA    15,344(,13)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
         BC    15,L5
PASDATA  CSECT
G76      DC    X'A2928997978584'
PASCODE  CSECT
         LA    2,7
         L     15,=A(G76)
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
B5       EQU   P1
L5       DS    0H
         LA    9,Q1-0(10)
PASDATA  CSECT
G77      DC    X'938182859340F4'
PASCODE  CSECT
         LA    2,7
         L     15,=A(G77)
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
         BC    15,L4
B4       EQU   P1
L4       DS    0H
         LA    9,Q1-0(10)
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
         DC    A(P9,R9),AL1(8)
         DC    X'C3D3C1E2E2C9C6E84040404040404040'
         DC    X'404040404040404040404040404040'
         DC    A(P27,R27),AL1(8)
         DC    X'C6D6D9E6C1D9C4F24040404040404040'
         DC    X'404040404040404040404040404040'
         DC    A(P26,R26),AL1(8)
         DC    X'C6D6D9E6C1D9C4F14040404040404040'
         DC    X'404040404040404040404040404040'
         DC    A(P1,R1),AL1(16)
         DC    X'A3888540948189954097999687998194'
         DC    X'404040404040404040404040404040'
PASCODE  CSECT
PASLINE  CSECT
         DC    A(K31),F'24'
         DC    A(K35),F'29'
         DC    A(K60),F'49'
         DC    A(K61),F'49'
         DC    A(K62),F'49'
         DC    A(K63),F'50'
         DC    A(K64),F'50'
         DC    A(K65),F'50'
         DC    A(K75),F'60'
         DC    A(0)
PASGLOB  CSECT
GLOBSIZE EQU   *-PASGLOB
         END   P7@GO
* pasc370: 0 errors
