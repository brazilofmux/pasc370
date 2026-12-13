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
         L     2,=F'-17'
         ST    2,432(,13)
         LA    2,5
         ST    2,440(,13)
         L     2,432(,13)
         L     3,440(,13)
         LTR   3,3
         BC    7,L7
         L     15,152(,13)
         BALR  14,15
         DC    AL1(3),AL3(6)
L7       DS    0H
         LR    0,2
         SRDA  0,32
         DR    0,3
         LR    2,1
         LA    3,1
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
         BALR  14,15
K8       EQU   *
         LA    2,64
         LA    3,1
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRC)
         BALR  14,15
K9       EQU   *
         L     2,432(,13)
         L     3,440(,13)
         LTR   3,3
         BC    2,L10
         L     15,152(,13)
         BALR  14,15
         DC    AL1(2),AL3(6)
L10      DS    0H
         LR    0,2
         SRDA  0,32
         DR    0,3
         LTR   0,0
         BC    11,*+6
         AR    0,3
         LR    2,0
         LA    3,1
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
         BALR  14,15
K11      EQU   *
         LA    2,64
         LA    3,1
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRC)
         BALR  14,15
K12      EQU   *
         L     2,432(,13)
         L     3,440(,13)
         LTR   3,3
         BC    7,L13
         L     15,152(,13)
         BALR  14,15
         DC    AL1(3),AL3(6)
L13      DS    0H
         LR    0,2
         SRDA  0,32
         DR    0,3
         LR    2,1
         LCR   2,2
         BC    14,L14
         L     15,152(,13)
         BALR  14,15
         DC    AL1(19),AL3(6)
L14      DS    0H
         LA    3,1
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
         BALR  14,15
K15      EQU   *
         LA    2,64
         LA    3,1
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRC)
         BALR  14,15
K16      EQU   *
         L     2,432(,13)
         L     3,440(,13)
         LTR   3,3
         BC    2,L17
         L     15,152(,13)
         BALR  14,15
         DC    AL1(2),AL3(6)
L17      DS    0H
         LR    0,2
         SRDA  0,32
         DR    0,3
         LTR   0,0
         BC    11,*+6
         AR    0,3
         LR    2,0
         LCR   2,2
         BC    14,L18
         L     15,152(,13)
         BALR  14,15
         DC    AL1(19),AL3(6)
L18      DS    0H
         LA    3,1
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
         BALR  14,15
K19      EQU   *
         LA    15,344(,13)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
K20      EQU   *
         L     2,=F'-3'
         LA    3,1
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
         BALR  14,15
K21      EQU   *
         LA    2,64
         LA    3,1
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRC)
         BALR  14,15
K22      EQU   *
         L     2,=F'-3'
         LA    3,1
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
         BALR  14,15
K23      EQU   *
         LA    2,64
         LA    3,1
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRC)
         BALR  14,15
K24      EQU   *
         LA    2,3
         LA    3,1
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
         BALR  14,15
K25      EQU   *
         LA    15,344(,13)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
K26      EQU   *
         L     2,=F'-7'
         LA    3,7
         S     9,=F'4'
         ST    3,0(,9)
         LR    15,2
         LR    14,3
         CR    2,3
         BC    2,L27
         ST    15,456(,13)
L28      DS    0H
         L     2,456(,13)
         LA    3,3
         LTR   3,3
         BC    2,L29
         L     15,152(,13)
         BALR  14,15
         DC    AL1(2),AL3(8)
L29      DS    0H
         LR    0,2
         SRDA  0,32
         DR    0,3
         LTR   0,0
         BC    11,*+6
         AR    0,3
         LR    2,0
         LA    3,3
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
         BALR  14,15
K30      EQU   *
         L     15,456(,13)
         C     15,0(,9)
         BC    8,L27
         A     15,=F'1'
         ST    15,456(,13)
         BC    15,L28
L27      DS    0H
         LA    9,4(,9)
         LA    15,344(,13)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
K31      EQU   *
         L     2,=F'-7'
         LA    3,7
         S     9,=F'4'
         ST    3,0(,9)
         LR    15,2
         LR    14,3
         CR    2,3
         BC    2,L32
         ST    15,456(,13)
L33      DS    0H
         L     2,456(,13)
         LA    3,3
         LTR   3,3
         BC    7,L34
         L     15,152(,13)
         BALR  14,15
         DC    AL1(3),AL3(10)
L34      DS    0H
         LR    0,2
         SRDA  0,32
         DR    0,3
         LR    2,1
         LA    3,3
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
         BALR  14,15
K35      EQU   *
         L     15,456(,13)
         C     15,0(,9)
         BC    8,L32
         A     15,=F'1'
         ST    15,456(,13)
         BC    15,L33
L32      DS    0H
         LA    9,4(,9)
         LA    15,344(,13)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
K36      EQU   *
         L     2,=F'2147483647'
         ST    2,448(,13)
         L     2,448(,13)
         LA    3,1
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
         BALR  14,15
K37      EQU   *
         LA    2,64
         LA    3,1
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRC)
         BALR  14,15
K38      EQU   *
         L     2,448(,13)
         LCR   2,2
         BC    14,L39
         L     15,152(,13)
         BALR  14,15
         DC    AL1(19),AL3(13)
L39      DS    0H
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
         L     2,448(,13)
         LA    3,7
         LTR   3,3
         BC    7,L42
         L     15,152(,13)
         BALR  14,15
         DC    AL1(3),AL3(13)
L42      DS    0H
         LR    0,2
         SRDA  0,32
         DR    0,3
         LR    2,1
         LA    3,1
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
         BALR  14,15
K43      EQU   *
         LA    2,64
         LA    3,1
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRC)
         BALR  14,15
K44      EQU   *
         L     2,448(,13)
         LA    3,7
         LTR   3,3
         BC    2,L45
         L     15,152(,13)
         BALR  14,15
         DC    AL1(2),AL3(13)
L45      DS    0H
         LR    0,2
         SRDA  0,32
         DR    0,3
         LTR   0,0
         BC    11,*+6
         AR    0,3
         LR    2,0
         LA    3,1
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
         BALR  14,15
K46      EQU   *
         LA    15,344(,13)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
K47      EQU   *
         L     2,=F'123456789'
         ST    2,432(,13)
         L     2,432(,13)
         LA    3,10
         LR    1,2
         MR    0,3
         SLDA  0,32
         BC    14,L48
         L     15,152(,13)
         BALR  14,15
         DC    AL1(19),AL3(15)
L48      DS    0H
         LR    2,0
         LA    3,1
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
         BALR  14,15
K49      EQU   *
         LA    2,64
         LA    3,1
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRC)
         BALR  14,15
K50      EQU   *
         L     2,432(,13)
         A     2,=F'2000000000'
         BC    14,L51
         L     15,152(,13)
         BALR  14,15
         DC    AL1(19),AL3(15)
L51      DS    0H
         S     2,=F'2000000000'
         BC    14,L52
         L     15,152(,13)
         BALR  14,15
         DC    AL1(19),AL3(15)
L52      DS    0H
         LA    3,1
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
         BALR  14,15
K53      EQU   *
         LA    15,344(,13)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
K54      EQU   *
         LA    2,5
         LA    3,1
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
         BALR  14,15
K55      EQU   *
         LA    2,64
         LA    3,1
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRC)
         BALR  14,15
K56      EQU   *
         L     2,432(,13)
         L     3,432(,13)
         LA    4,2
         LR    1,4
         MR    0,3
         SLDA  0,32
         BC    14,L57
         L     15,152(,13)
         BALR  14,15
         DC    AL1(19),AL3(16)
L57      DS    0H
         LR    4,0
         LR    3,4
         SR    2,3
         BC    14,L58
         L     15,152(,13)
         BALR  14,15
         DC    AL1(19),AL3(16)
L58      DS    0H
         LPR   2,2
         BC    14,L59
         L     15,152(,13)
         BALR  14,15
         DC    AL1(19),AL3(16)
L59      DS    0H
         LA    3,1
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
         BALR  14,15
K60      EQU   *
         LA    2,64
         LA    3,1
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRC)
         BALR  14,15
K61      EQU   *
         L     2,440(,13)
         LR    1,2
         MR    0,2
         SLDA  0,32
         BC    14,L62
         L     15,152(,13)
         BALR  14,15
         DC    AL1(19),AL3(16)
L62      DS    0H
         LR    2,0
         LA    3,1
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
         BALR  14,15
K63      EQU   *
         LA    2,64
         LA    3,1
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRC)
         BALR  14,15
K64      EQU   *
         L     2,440(,13)
         LCR   2,2
         BC    14,L65
         L     15,152(,13)
         BALR  14,15
         DC    AL1(19),AL3(17)
L65      DS    0H
         LR    1,2
         MR    0,2
         SLDA  0,32
         BC    14,L66
         L     15,152(,13)
         BALR  14,15
         DC    AL1(19),AL3(17)
L66      DS    0H
         LR    2,0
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
         L     2,440(,13)
         A     2,=F'1'
         BC    14,L69
         L     15,152(,13)
         BALR  14,15
         DC    AL1(19),AL3(18)
L69      DS    0H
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
         L     2,440(,13)
         A     2,=F'-1'
         BC    14,L72
         L     15,152(,13)
         BALR  14,15
         DC    AL1(19),AL3(18)
L72      DS    0H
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
         L     2,440(,13)
         N     2,=F'1'
         LA    3,1
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
         BALR  14,15
K75      EQU   *
         LA    2,64
         LA    3,1
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRC)
         BALR  14,15
K76      EQU   *
         L     2,440(,13)
         LCR   2,2
         BC    14,L77
         L     15,152(,13)
         BALR  14,15
         DC    AL1(19),AL3(19)
L77      DS    0H
         N     2,=F'1'
         LA    3,1
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
         BALR  14,15
K78      EQU   *
         LA    2,64
         LA    3,1
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRC)
         BALR  14,15
K79      EQU   *
         L     2,440(,13)
         A     2,=F'1'
         BC    14,L80
         L     15,152(,13)
         BALR  14,15
         DC    AL1(19),AL3(19)
L80      DS    0H
         N     2,=F'1'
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
         LA    2,5
         LA    3,1
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
         BALR  14,15
K83      EQU   *
         LA    2,64
         LA    3,1
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRC)
         BALR  14,15
K84      EQU   *
         L     2,=F'-1'
         LA    3,1
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
         BALR  14,15
K85      EQU   *
         LA    2,64
         LA    3,1
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRC)
         BALR  14,15
K86      EQU   *
         L     2,=F'-5'
         LA    3,1
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
         BALR  14,15
K87      EQU   *
         LA    15,344(,13)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
K88      EQU   *
         LA    2,3
         ST    2,432(,13)
         LA    2,4
         ST    2,440(,13)
         LA    2,5
         ST    2,448(,13)
         L     2,432(,13)
         L     3,440(,13)
         LR    1,2
         MR    0,3
         SLDA  0,32
         BC    14,L89
         L     15,152(,13)
         BALR  14,15
         DC    AL1(19),AL3(23)
L89      DS    0H
         LR    2,0
         L     3,440(,13)
         L     4,448(,13)
         LR    1,3
         MR    0,4
         SLDA  0,32
         BC    14,L90
         L     15,152(,13)
         BALR  14,15
         DC    AL1(19),AL3(23)
L90      DS    0H
         LR    3,0
         AR    2,3
         BC    14,L91
         L     15,152(,13)
         BALR  14,15
         DC    AL1(19),AL3(23)
L91      DS    0H
         L     3,448(,13)
         L     4,432(,13)
         LR    1,3
         MR    0,4
         SLDA  0,32
         BC    14,L92
         L     15,152(,13)
         BALR  14,15
         DC    AL1(19),AL3(23)
L92      DS    0H
         LR    3,0
         AR    2,3
         BC    14,L93
         L     15,152(,13)
         BALR  14,15
         DC    AL1(19),AL3(23)
L93      DS    0H
         LA    3,1
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
         BALR  14,15
K94      EQU   *
         LA    2,64
         LA    3,1
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRC)
         BALR  14,15
K95      EQU   *
         L     2,432(,13)
         L     3,440(,13)
         L     4,448(,13)
         L     5,432(,13)
         L     6,440(,13)
         SR    5,6
         BC    14,L96
         L     15,152(,13)
         BALR  14,15
         DC    AL1(19),AL3(23)
L96      DS    0H
         SR    4,5
         BC    14,L97
         L     15,152(,13)
         BALR  14,15
         DC    AL1(19),AL3(23)
L97      DS    0H
         SR    3,4
         BC    14,L98
         L     15,152(,13)
         BALR  14,15
         DC    AL1(19),AL3(23)
L98      DS    0H
         SR    2,3
         BC    14,L99
         L     15,152(,13)
         BALR  14,15
         DC    AL1(19),AL3(23)
L99      DS    0H
         LA    3,1
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
         BALR  14,15
K100     EQU   *
         LA    15,344(,13)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
K101     EQU   *
         L     2,=F'4096'
         LA    3,1
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
         BALR  14,15
K102     EQU   *
         LA    2,64
         LA    3,1
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRC)
         BALR  14,15
K103     EQU   *
         L     2,=F'-4096'
         LA    3,1
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
         BALR  14,15
K104     EQU   *
         LA    2,64
         LA    3,1
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRC)
         BALR  14,15
K105     EQU   *
         LA    2,2047
         LA    3,1
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
         BALR  14,15
K106     EQU   *
         LA    2,64
         LA    3,1
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRC)
         BALR  14,15
K107     EQU   *
         LA    2,2048
         LA    3,1
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
         BALR  14,15
K108     EQU   *
         LA    2,64
         LA    3,1
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRC)
         BALR  14,15
K109     EQU   *
         L     2,=F'-2048'
         LA    3,1
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
         BALR  14,15
K110     EQU   *
         LA    2,64
         LA    3,1
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRC)
         BALR  14,15
K111     EQU   *
         L     2,=F'-2049'
         LA    3,1
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
         BALR  14,15
K112     EQU   *
         LA    2,64
         LA    3,1
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRC)
         BALR  14,15
K113     EQU   *
         L     2,=F'1048575'
         LA    3,1
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
         BALR  14,15
K114     EQU   *
         LA    2,64
         LA    3,1
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRC)
         BALR  14,15
K115     EQU   *
         L     2,=F'-1048577'
         LA    3,1
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
         BALR  14,15
K116     EQU   *
         LA    15,344(,13)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
K117     EQU   *
         LA    1,80(,13)
         L     15,=V(P7@DONE)
         BALR  14,15
K118     EQU   *
         L     13,4(,13)
         LM    14,12,12(13)
         SLR   15,15
         BCR   15,14
Q1       EQU   2968
         LTORG
R1       EQU   *
         DROP  12,11
PASLINE  CSECT
         DC    A(K6),F'3',A(K8),F'6',A(K9),F'6',A(K11),F'6',A(K12),F'6'
         DC    A(K15),F'6',A(K16),F'6',A(K19),F'6',A(K20),F'6'
         DC    A(K21),F'7',A(K22),F'7',A(K23),F'7',A(K24),F'7'
         DC    A(K25),F'7',A(K26),F'7',A(K30),F'8',A(K31),F'9'
         DC    A(K35),F'10',A(K36),F'11',A(K37),F'13',A(K38),F'13'
         DC    A(K40),F'13',A(K41),F'13',A(K43),F'13',A(K44),F'13'
         DC    A(K46),F'13',A(K47),F'13',A(K49),F'15',A(K50),F'15'
         DC    A(K53),F'15',A(K54),F'15',A(K55),F'16',A(K56),F'16'
         DC    A(K60),F'16',A(K61),F'16',A(K63),F'16',A(K64),F'16'
         DC    A(K67),F'17',A(K68),F'17',A(K70),F'18',A(K71),F'18'
         DC    A(K73),F'18',A(K74),F'18',A(K75),F'18',A(K76),F'18'
         DC    A(K78),F'19',A(K79),F'19',A(K81),F'19',A(K82),F'19'
         DC    A(K83),F'20',A(K84),F'20',A(K85),F'20',A(K86),F'20'
         DC    A(K87),F'21',A(K88),F'21',A(K94),F'23',A(K95),F'23'
         DC    A(K100),F'23',A(K101),F'23',A(K102),F'24',A(K103),F'24'
         DC    A(K104),F'24',A(K105),F'24',A(K106),F'24',A(K107),F'24'
         DC    A(K108),F'24',A(K109),F'24',A(K110),F'24',A(K111),F'25'
         DC    A(K112),F'25',A(K113),F'25',A(K114),F'25',A(K115),F'25'
         DC    A(K116),F'25',A(K117),F'25',A(K118),F'26'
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
