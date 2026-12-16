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
         C     9,148(,13)
         BC    10,*+14
         L     15,152(,13)
         BALR  14,15
         DC    AL1(25),AL3(10)
         L     2,3072(,10)
         C     2,=F'1'
         BC    8,L11
         BC    15,L12
L11      DS    0H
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
K14      EQU   *
         BC    15,L10
L12      DS    0H
         C     2,=F'2'
         BC    8,L15
         C     2,=F'3'
         BC    8,L15
         BC    15,L16
L15      DS    0H
         LA    3,10
         L     15,=A(G17)
         ST    15,80(,13)
         LA    15,10
         ST    15,84(,13)
         ST    3,88(,13)
         LA    15,344(,13)
         ST    15,92(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRS)
         BALR  14,15
K18      EQU   *
         BC    15,L10
L16      DS    0H
         C     2,=F'-3'
         BC    8,L19
         BC    15,L20
L19      DS    0H
         LA    3,4
         L     15,=A(G21)
         ST    15,80(,13)
         LA    15,4
         ST    15,84(,13)
         ST    3,88(,13)
         LA    15,344(,13)
         ST    15,92(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRS)
         BALR  14,15
K22      EQU   *
         BC    15,L10
L20      DS    0H
         C     2,=F'10'
         BC    8,L23
         BC    15,L24
L23      DS    0H
         LA    3,4
         L     15,=A(G25)
         ST    15,80(,13)
         LA    15,4
         ST    15,84(,13)
         ST    3,88(,13)
         LA    15,344(,13)
         ST    15,92(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRS)
         BALR  14,15
K26      EQU   *
         BC    15,L10
L24      DS    0H
         C     2,=F'-100'
         BC    8,L27
         C     2,=F'100'
         BC    8,L27
         BC    15,L28
L27      DS    0H
         LA    3,8
         L     15,=A(G29)
         ST    15,80(,13)
         LA    15,8
         ST    15,84(,13)
         ST    3,88(,13)
         LA    15,344(,13)
         ST    15,92(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRS)
         BALR  14,15
K30      EQU   *
         BC    15,L10
L28      DS    0H
         L     15,152(,13)
         BALR  14,15
         DC    AL1(1),AL3(11)
L10      DS    0H
         LA    9,3072(,10)
         LM    10,14,3052(10)
         BCR   15,14
Q9       EQU   2968
         LTORG
R9       EQU   *
         DROP  12,11
* forward2
P32      DS    0H
         LR    1,10
         LR    10,9
         S     10,144(,13)
         STM   11,14,3056(10)
         ST    1,3052(,10)
         ST    0,3048(,10)
         LR    12,15
         LA    11,2048(,12)
         LA    11,2048(,11)
         USING P32,12,11
         LA    9,Q32-0(10)
         C     9,148(,13)
         BC    10,*+14
         L     15,152(,13)
         BALR  14,15
         DC    AL1(25),AL3(22)
         LA    2,3
         L     15,=A(G33)
         ST    15,80(,13)
         LA    15,3
         ST    15,84(,13)
         ST    2,88(,13)
         LA    15,344(,13)
         ST    15,92(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRS)
         BALR  14,15
K34      EQU   *
         L     2,3072(,10)
         LA    3,1
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
         BALR  14,15
K35      EQU   *
         LA    2,64
         LA    3,1
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRC)
         BALR  14,15
K36      EQU   *
         L     2,3072(,10)
         SLR   3,3
         CR    2,3
         LA    2,1
         BC    2,*+6
         SLR   2,2
         LTR   2,2
         BC    8,L37
         L     2,3072(,10)
         S     2,=F'1'
         BC    14,L38
         L     15,152(,13)
         BALR  14,15
         DC    AL1(19),AL3(24)
L38      DS    0H
         S     9,=F'4'
         ST    2,0(,9)
         L     1,3048(,10)
         LR    0,1
         L     15,=A(P31)
         BALR  14,15
K39      EQU   *
         LA    9,4(,9)
L37      DS    0H
         LA    9,3072(,10)
         LM    10,14,3052(10)
         BCR   15,14
Q32      EQU   2968
         LTORG
R32      EQU   *
         DROP  12,11
* forward1
P31      DS    0H
         LR    1,10
         LR    10,9
         S     10,144(,13)
         STM   11,14,3056(10)
         ST    1,3052(,10)
         ST    0,3048(,10)
         LR    12,15
         LA    11,2048(,12)
         LA    11,2048(,11)
         USING P31,12,11
         LA    9,Q31-0(10)
         C     9,148(,13)
         BC    10,*+14
         L     15,152(,13)
         BALR  14,15
         DC    AL1(25),AL3(27)
         LA    2,3
         L     15,=A(G40)
         ST    15,80(,13)
         LA    15,3
         ST    15,84(,13)
         ST    2,88(,13)
         LA    15,344(,13)
         ST    15,92(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRS)
         BALR  14,15
K41      EQU   *
         L     2,3072(,10)
         LA    3,1
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
         BALR  14,15
K42      EQU   *
         LA    2,64
         LA    3,1
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRC)
         BALR  14,15
K43      EQU   *
         L     2,3072(,10)
         SLR   3,3
         CR    2,3
         LA    2,1
         BC    2,*+6
         SLR   2,2
         LTR   2,2
         BC    8,L44
         L     2,3072(,10)
         S     2,=F'1'
         BC    14,L45
         L     15,152(,13)
         BALR  14,15
         DC    AL1(19),AL3(29)
L45      DS    0H
         S     9,=F'4'
         ST    2,0(,9)
         L     1,3048(,10)
         LR    0,1
         L     15,=A(P32)
         BALR  14,15
K46      EQU   *
         LA    9,4(,9)
L44      DS    0H
         LA    9,3072(,10)
         LM    10,14,3052(10)
         BCR   15,14
Q31      EQU   2968
         LTORG
R31      EQU   *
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
K47      EQU   *
         LR    9,15
         LR    10,9
         S     10,144(,13)
         LA    9,Q1-0(10)
         SLR   2,2
         ST    2,432(,13)
L48      DS    0H
         L     2,432(,13)
         LA    3,5
         CR    2,3
         LA    2,1
         BC    4,*+6
         SLR   2,2
         LTR   2,2
         BC    8,L49
         L     2,432(,13)
         A     2,=F'1'
         BC    14,L50
         L     15,152(,13)
         BALR  14,15
         DC    AL1(19),AL3(34)
L50      DS    0H
         ST    2,432(,13)
         BC    15,L48
L49      DS    0H
         L     2,432(,13)
         LA    3,1
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
         BALR  14,15
K51      EQU   *
         LA    15,344(,13)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
K52      EQU   *
L53      DS    0H
         L     2,432(,13)
         S     2,=F'2'
         BC    14,L54
         L     15,152(,13)
         BALR  14,15
         DC    AL1(19),AL3(36)
L54      DS    0H
         ST    2,432(,13)
         L     2,432(,13)
         SLR   3,3
         CR    2,3
         LA    2,1
         BC    4,*+6
         SLR   2,2
         LTR   2,2
         BC    8,L53
         L     2,432(,13)
         LA    3,1
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
         BALR  14,15
K55      EQU   *
         LA    15,344(,13)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
K56      EQU   *
         LA    2,3
         L     3,=F'-2'
         S     9,=F'4'
         ST    3,0(,9)
         LR    15,2
         LR    14,3
         CR    2,3
         BC    4,L57
         ST    15,432(,13)
L58      DS    0H
         L     2,432(,13)
         LA    3,3
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
         BALR  14,15
K59      EQU   *
         L     15,432(,13)
         C     15,0(,9)
         BC    8,L57
         BCTR  15,0
         ST    15,432(,13)
         BC    15,L58
L57      DS    0H
         LA    9,4(,9)
         LA    15,344(,13)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
K60      EQU   *
         LA    2,5
         LA    3,4
         S     9,=F'4'
         ST    3,0(,9)
         LR    15,2
         LR    14,3
         CR    2,3
         BC    2,L61
         ST    15,432(,13)
L62      DS    0H
         LA    2,5
         L     15,=A(G63)
         ST    15,80(,13)
         LA    15,5
         ST    15,84(,13)
         ST    2,88(,13)
         LA    15,344(,13)
         ST    15,92(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRS)
         BALR  14,15
K64      EQU   *
         L     15,432(,13)
         C     15,0(,9)
         BC    8,L61
         A     15,=F'1'
         ST    15,432(,13)
         BC    15,L62
L61      DS    0H
         LA    9,4(,9)
         L     2,=F'2147483645'
         L     3,=F'2147483647'
         S     9,=F'4'
         ST    3,0(,9)
         LR    15,2
         LR    14,3
         CR    2,3
         BC    2,L65
         ST    15,432(,13)
L66      DS    0H
         L     2,432(,13)
         S     2,=F'2147483647'
         BC    14,L67
         L     15,152(,13)
         BALR  14,15
         DC    AL1(19),AL3(41)
L67      DS    0H
         LA    3,3
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
         BALR  14,15
K68      EQU   *
         L     15,432(,13)
         C     15,0(,9)
         BC    8,L65
         A     15,=F'1'
         ST    15,432(,13)
         BC    15,L66
L65      DS    0H
         LA    9,4(,9)
         LA    15,344(,13)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
K69      EQU   *
         SLR   2,2
         ST    2,440(,13)
         LA    2,1
         LA    3,10
         S     9,=F'4'
         ST    3,0(,9)
         LR    15,2
         LR    14,3
         CR    2,3
         BC    2,L70
         ST    15,432(,13)
L71      DS    0H
         L     2,432(,13)
         N     2,=F'1'
         LTR   2,2
         BC    8,L72
         L     2,440(,13)
         L     3,432(,13)
         AR    2,3
         BC    14,L73
         L     15,152(,13)
         BALR  14,15
         DC    AL1(19),AL3(45)
L73      DS    0H
         ST    2,440(,13)
         BC    15,L74
L72      DS    0H
         L     2,432(,13)
         LA    3,4
         LTR   3,3
         BC    2,L75
         L     15,152(,13)
         BALR  14,15
         DC    AL1(2),AL3(46)
L75      DS    0H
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
         BC    8,L76
         L     2,440(,13)
         L     3,432(,13)
         SR    2,3
         BC    14,L77
         L     15,152(,13)
         BALR  14,15
         DC    AL1(19),AL3(46)
L77      DS    0H
         ST    2,440(,13)
         BC    15,L78
L76      DS    0H
         L     2,440(,13)
         LA    3,2
         LR    1,2
         MR    0,3
         SLDA  0,32
         BC    14,L79
         L     15,152(,13)
         BALR  14,15
         DC    AL1(19),AL3(47)
L79      DS    0H
         LR    2,0
         ST    2,440(,13)
         L     2,440(,13)
         A     2,=F'1'
         BC    14,L80
         L     15,152(,13)
         BALR  14,15
         DC    AL1(19),AL3(47)
L80      DS    0H
         ST    2,440(,13)
L78      DS    0H
L74      DS    0H
         L     15,432(,13)
         C     15,0(,9)
         BC    8,L70
         A     15,=F'1'
         ST    15,432(,13)
         BC    15,L71
L70      DS    0H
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
K81      EQU   *
         LA    15,344(,13)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
K82      EQU   *
         LA    2,1
         S     9,=F'4'
         ST    2,0(,9)
         LR    0,10
         L     15,=A(P9)
         BALR  14,15
K83      EQU   *
         LA    9,4(,9)
         LA    2,3
         S     9,=F'4'
         ST    2,0(,9)
         LR    0,10
         L     15,=A(P9)
         BALR  14,15
K84      EQU   *
         LA    9,4(,9)
         L     2,=F'-3'
         S     9,=F'4'
         ST    2,0(,9)
         LR    0,10
         L     15,=A(P9)
         BALR  14,15
K85      EQU   *
         LA    9,4(,9)
         LA    2,10
         S     9,=F'4'
         ST    2,0(,9)
         LR    0,10
         L     15,=A(P9)
         BALR  14,15
K86      EQU   *
         LA    9,4(,9)
         LA    2,100
         S     9,=F'4'
         ST    2,0(,9)
         LR    0,10
         L     15,=A(P9)
         BALR  14,15
K87      EQU   *
         LA    9,4(,9)
         L     2,=F'-100'
         S     9,=F'4'
         ST    2,0(,9)
         LR    0,10
         L     15,=A(P9)
         BALR  14,15
K88      EQU   *
         LA    9,4(,9)
         LA    15,344(,13)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
K89      EQU   *
         LA    2,152
         ST    2,448(,13)
         L     2,448(,13)
         C     2,=F'129'
         BC    8,L91
         BC    15,L92
L91      DS    0H
         LA    3,129
         LA    4,1
         ST    3,80(,13)
         ST    4,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRC)
         BALR  14,15
K93      EQU   *
         LA    15,344(,13)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
K94      EQU   *
         BC    15,L90
L92      DS    0H
         C     2,=F'152'
         BC    8,L95
         C     2,=F'153'
         BC    8,L95
         BC    15,L96
L95      DS    0H
         LA    3,6
         L     15,=A(G97)
         ST    15,80(,13)
         LA    15,6
         ST    15,84(,13)
         ST    3,88(,13)
         LA    15,344(,13)
         ST    15,92(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRS)
         BALR  14,15
K98      EQU   *
         LA    15,344(,13)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
K99      EQU   *
         BC    15,L90
L96      DS    0H
         L     15,152(,13)
         BALR  14,15
         DC    AL1(1),AL3(53)
L90      DS    0H
         SLR   2,2
         ST    2,432(,13)
B2       EQU   P1
L2       DS    0H
         LA    9,Q1-0(10)
         L     2,432(,13)
         A     2,=F'1'
         BC    14,L100
         L     15,152(,13)
         BALR  14,15
         DC    AL1(19),AL3(55)
L100     DS    0H
         ST    2,432(,13)
         L     2,432(,13)
         LA    3,5
         CR    2,3
         LA    2,1
         BC    4,*+6
         SLR   2,2
         LTR   2,2
         BC    8,L101
         BC    15,L2
L101     DS    0H
         L     2,432(,13)
         LA    3,1
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
         BALR  14,15
K102     EQU   *
         LA    15,344(,13)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
K103     EQU   *
         BC    15,L3
         LA    2,7
         L     15,=A(G104)
         ST    15,80(,13)
         LA    15,7
         ST    15,84(,13)
         ST    2,88(,13)
         LA    15,344(,13)
         ST    15,92(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRS)
         BALR  14,15
K105     EQU   *
         LA    15,344(,13)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
K106     EQU   *
B3       EQU   P1
L3       DS    0H
         LA    9,Q1-0(10)
         LA    2,4
         S     9,=F'4'
         ST    2,0(,9)
         LR    0,10
         L     15,=A(P31)
         BALR  14,15
K107     EQU   *
         LA    9,4(,9)
         LA    15,344(,13)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
K108     EQU   *
         BC    15,L5
         LA    2,7
         L     15,=A(G109)
         ST    15,80(,13)
         LA    15,7
         ST    15,84(,13)
         ST    2,88(,13)
         LA    15,344(,13)
         ST    15,92(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRS)
         BALR  14,15
K110     EQU   *
         LA    15,344(,13)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
K111     EQU   *
B5       EQU   P1
L5       DS    0H
         LA    9,Q1-0(10)
         LA    2,7
         L     15,=A(G112)
         ST    15,80(,13)
         LA    15,7
         ST    15,84(,13)
         ST    2,88(,13)
         LA    15,344(,13)
         ST    15,92(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRS)
         BALR  14,15
K113     EQU   *
         LA    15,344(,13)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
K114     EQU   *
         BC    15,L4
B4       EQU   P1
L4       DS    0H
         LA    9,Q1-0(10)
         LA    1,80(,13)
         L     15,=V(P7@DONE)
         BALR  14,15
K115     EQU   *
         L     13,4(,13)
         LM    14,12,12(13)
         SLR   15,15
         BCR   15,14
Q1       EQU   2968
         LTORG
R1       EQU   *
         DROP  12,11
PASLINE  CSECT
         DC    A(K14),F'12',A(K18),F'13',A(K22),F'14',A(K26),F'15'
         DC    A(K30),F'16',A(K34),F'23',A(K35),F'23',A(K36),F'23'
         DC    A(K39),F'24',A(K41),F'28',A(K42),F'28',A(K43),F'28'
         DC    A(K46),F'29',A(K47),F'30',A(K51),F'35',A(K52),F'35'
         DC    A(K55),F'37',A(K56),F'37',A(K59),F'38',A(K60),F'39'
         DC    A(K64),F'40',A(K68),F'41',A(K69),F'42',A(K81),F'48'
         DC    A(K82),F'48',A(K83),F'49',A(K84),F'49',A(K85),F'49'
         DC    A(K86),F'50',A(K87),F'50',A(K88),F'50',A(K89),F'51'
         DC    A(K93),F'53',A(K94),F'53',A(K98),F'53',A(K99),F'53'
         DC    A(K102),F'57',A(K103),F'57',A(K105),F'59',A(K106),F'59'
         DC    A(K107),F'60',A(K108),F'61',A(K110),F'63',A(K111),F'63'
         DC    A(K113),F'64',A(K114),F'64',A(K115),F'67'
         DC    A(0)
PASDATA  CSECT
G13      DC    X'96958540'
G17      DC    X'A3A69660A38899858540'
G21      DC    X'95858740'
G25      DC    X'A3859540'
G29      DC    X'88A4958499858440'
G33      DC    X'86F27A'
G40      DC    X'86F17A'
G63      DC    X'9585A58599'
G97      DC    X'984096994099'
G104     DC    X'A2928997978584'
G109     DC    X'A2928997978584'
G112     DC    X'938182859340F4'
PASRTAB  DC    F'4'
         DC    A(P9,R9),AL1(8)
         DC    X'C3D3C1E2E2C9C6E84040404040404040'
         DC    X'404040404040404040404040404040'
         DC    A(P32,R32),AL1(8)
         DC    X'C6D6D9E6C1D9C4F24040404040404040'
         DC    X'404040404040404040404040404040'
         DC    A(P31,R31),AL1(8)
         DC    X'C6D6D9E6C1D9C4F14040404040404040'
         DC    X'404040404040404040404040404040'
         DC    A(P1,R1),AL1(16)
         DC    X'A3888540948189954097999687998194'
         DC    X'404040404040404040404040404040'
PASGLOB  CSECT
G6       DS    0D
         DS    4X
G7       DS    0D
         DS    4X
G8       DS    0D
         DS    4X
GLOBSIZE EQU   *-PASGLOB
         END   P7@GO
* pasc370: 0 errors
