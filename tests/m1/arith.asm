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
         C     3,=F'-1'
         BC    7,L8
         LCR   2,2
         BC    14,L10
         L     15,152(,13)
         BALR  14,15
         DC    AL1(19),AL3(6)
L10      DS    0H
         BC    15,L9
L8       DS    0H
         LR    0,2
         SRDA  0,32
         DR    0,3
         LR    2,1
L9       DS    0H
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
         BC    2,L13
         L     15,152(,13)
         BALR  14,15
         DC    AL1(2),AL3(6)
L13      DS    0H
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
K14      EQU   *
         LA    2,64
         LA    3,1
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRC)
         BALR  14,15
K15      EQU   *
         L     2,432(,13)
         L     3,440(,13)
         LTR   3,3
         BC    7,L16
         L     15,152(,13)
         BALR  14,15
         DC    AL1(3),AL3(6)
L16      DS    0H
         C     3,=F'-1'
         BC    7,L17
         LCR   2,2
         BC    14,L19
         L     15,152(,13)
         BALR  14,15
         DC    AL1(19),AL3(6)
L19      DS    0H
         BC    15,L18
L17      DS    0H
         LR    0,2
         SRDA  0,32
         DR    0,3
         LR    2,1
L18      DS    0H
         LCR   2,2
         BC    14,L20
         L     15,152(,13)
         BALR  14,15
         DC    AL1(19),AL3(6)
L20      DS    0H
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
         L     2,432(,13)
         L     3,440(,13)
         LTR   3,3
         BC    2,L23
         L     15,152(,13)
         BALR  14,15
         DC    AL1(2),AL3(6)
L23      DS    0H
         LR    0,2
         SRDA  0,32
         DR    0,3
         LTR   0,0
         BC    11,*+6
         AR    0,3
         LR    2,0
         LCR   2,2
         BC    14,L24
         L     15,152(,13)
         BALR  14,15
         DC    AL1(19),AL3(6)
L24      DS    0H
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
         L     2,=F'-3'
         LA    3,1
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
         BALR  14,15
K27      EQU   *
         LA    2,64
         LA    3,1
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRC)
         BALR  14,15
K28      EQU   *
         L     2,=F'-3'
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
         LA    2,3
         LA    3,1
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
         BALR  14,15
K31      EQU   *
         LA    15,344(,13)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
K32      EQU   *
         L     2,=F'-7'
         LA    3,7
         S     9,=F'4'
         ST    3,0(,9)
         LR    15,2
         LR    14,3
         CR    2,3
         BC    2,L33
         ST    15,456(,13)
L34      DS    0H
         L     2,456(,13)
         LA    3,3
         LTR   3,3
         BC    2,L35
         L     15,152(,13)
         BALR  14,15
         DC    AL1(2),AL3(8)
L35      DS    0H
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
K36      EQU   *
         L     15,456(,13)
         C     15,0(,9)
         BC    8,L33
         A     15,=F'1'
         ST    15,456(,13)
         BC    15,L34
L33      DS    0H
         LA    9,4(,9)
         LA    15,344(,13)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
K37      EQU   *
         L     2,=F'-7'
         LA    3,7
         S     9,=F'4'
         ST    3,0(,9)
         LR    15,2
         LR    14,3
         CR    2,3
         BC    2,L38
         ST    15,456(,13)
L39      DS    0H
         L     2,456(,13)
         LA    3,3
         LTR   3,3
         BC    7,L40
         L     15,152(,13)
         BALR  14,15
         DC    AL1(3),AL3(10)
L40      DS    0H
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
K41      EQU   *
         L     15,456(,13)
         C     15,0(,9)
         BC    8,L38
         A     15,=F'1'
         ST    15,456(,13)
         BC    15,L39
L38      DS    0H
         LA    9,4(,9)
         LA    15,344(,13)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
K42      EQU   *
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
         LCR   2,2
         BC    14,L45
         L     15,152(,13)
         BALR  14,15
         DC    AL1(19),AL3(13)
L45      DS    0H
         LA    3,1
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
         BALR  14,15
K46      EQU   *
         LA    2,64
         LA    3,1
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRC)
         BALR  14,15
K47      EQU   *
         L     2,448(,13)
         LA    3,7
         LTR   3,3
         BC    7,L48
         L     15,152(,13)
         BALR  14,15
         DC    AL1(3),AL3(13)
L48      DS    0H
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
         L     2,448(,13)
         LA    3,7
         LTR   3,3
         BC    2,L51
         L     15,152(,13)
         BALR  14,15
         DC    AL1(2),AL3(13)
L51      DS    0H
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
K52      EQU   *
         LA    15,344(,13)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
K53      EQU   *
         L     2,=F'123456789'
         ST    2,432(,13)
         L     2,432(,13)
         LA    3,10
         LR    1,2
         MR    0,3
         SLDA  0,32
         BC    14,L54
         L     15,152(,13)
         BALR  14,15
         DC    AL1(19),AL3(15)
L54      DS    0H
         LR    2,0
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
         A     2,=F'2000000000'
         BC    14,L57
         L     15,152(,13)
         BALR  14,15
         DC    AL1(19),AL3(15)
L57      DS    0H
         S     2,=F'2000000000'
         BC    14,L58
         L     15,152(,13)
         BALR  14,15
         DC    AL1(19),AL3(15)
L58      DS    0H
         LA    3,1
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
         BALR  14,15
K59      EQU   *
         LA    15,344(,13)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
K60      EQU   *
         LA    2,5
         LA    3,1
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
         BALR  14,15
K61      EQU   *
         LA    2,64
         LA    3,1
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRC)
         BALR  14,15
K62      EQU   *
         L     2,432(,13)
         L     3,432(,13)
         LA    4,2
         LR    1,4
         MR    0,3
         SLDA  0,32
         BC    14,L63
         L     15,152(,13)
         BALR  14,15
         DC    AL1(19),AL3(16)
L63      DS    0H
         LR    4,0
         LR    3,4
         SR    2,3
         BC    14,L64
         L     15,152(,13)
         BALR  14,15
         DC    AL1(19),AL3(16)
L64      DS    0H
         LPR   2,2
         BC    14,L65
         L     15,152(,13)
         BALR  14,15
         DC    AL1(19),AL3(16)
L65      DS    0H
         LA    3,1
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
         BALR  14,15
K66      EQU   *
         LA    2,64
         LA    3,1
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRC)
         BALR  14,15
K67      EQU   *
         L     2,440(,13)
         LR    1,2
         MR    0,2
         SLDA  0,32
         BC    14,L68
         L     15,152(,13)
         BALR  14,15
         DC    AL1(19),AL3(16)
L68      DS    0H
         LR    2,0
         LA    3,1
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
         BALR  14,15
K69      EQU   *
         LA    2,64
         LA    3,1
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRC)
         BALR  14,15
K70      EQU   *
         L     2,440(,13)
         LCR   2,2
         BC    14,L71
         L     15,152(,13)
         BALR  14,15
         DC    AL1(19),AL3(17)
L71      DS    0H
         LR    1,2
         MR    0,2
         SLDA  0,32
         BC    14,L72
         L     15,152(,13)
         BALR  14,15
         DC    AL1(19),AL3(17)
L72      DS    0H
         LR    2,0
         LA    3,1
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
         BALR  14,15
K73      EQU   *
         LA    15,344(,13)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
K74      EQU   *
         L     2,440(,13)
         A     2,=F'1'
         BC    14,L75
         L     15,152(,13)
         BALR  14,15
         DC    AL1(19),AL3(18)
L75      DS    0H
         LA    3,1
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
         BALR  14,15
K76      EQU   *
         LA    2,64
         LA    3,1
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRC)
         BALR  14,15
K77      EQU   *
         L     2,440(,13)
         A     2,=F'-1'
         BC    14,L78
         L     15,152(,13)
         BALR  14,15
         DC    AL1(19),AL3(18)
L78      DS    0H
         LA    3,1
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
         BALR  14,15
K79      EQU   *
         LA    2,64
         LA    3,1
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRC)
         BALR  14,15
K80      EQU   *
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
K81      EQU   *
         LA    2,64
         LA    3,1
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRC)
         BALR  14,15
K82      EQU   *
         L     2,440(,13)
         LCR   2,2
         BC    14,L83
         L     15,152(,13)
         BALR  14,15
         DC    AL1(19),AL3(19)
L83      DS    0H
         N     2,=F'1'
         LA    3,1
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
         BALR  14,15
K84      EQU   *
         LA    2,64
         LA    3,1
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRC)
         BALR  14,15
K85      EQU   *
         L     2,440(,13)
         A     2,=F'1'
         BC    14,L86
         L     15,152(,13)
         BALR  14,15
         DC    AL1(19),AL3(19)
L86      DS    0H
         N     2,=F'1'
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
         LA    2,5
         LA    3,1
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
         BALR  14,15
K89      EQU   *
         LA    2,64
         LA    3,1
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRC)
         BALR  14,15
K90      EQU   *
         L     2,=F'-1'
         LA    3,1
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
         BALR  14,15
K91      EQU   *
         LA    2,64
         LA    3,1
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRC)
         BALR  14,15
K92      EQU   *
         L     2,=F'-5'
         LA    3,1
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
         BALR  14,15
K93      EQU   *
         LA    15,344(,13)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
K94      EQU   *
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
         BC    14,L95
         L     15,152(,13)
         BALR  14,15
         DC    AL1(19),AL3(23)
L95      DS    0H
         LR    2,0
         L     3,440(,13)
         L     4,448(,13)
         LR    1,3
         MR    0,4
         SLDA  0,32
         BC    14,L96
         L     15,152(,13)
         BALR  14,15
         DC    AL1(19),AL3(23)
L96      DS    0H
         LR    3,0
         AR    2,3
         BC    14,L97
         L     15,152(,13)
         BALR  14,15
         DC    AL1(19),AL3(23)
L97      DS    0H
         L     3,448(,13)
         L     4,432(,13)
         LR    1,3
         MR    0,4
         SLDA  0,32
         BC    14,L98
         L     15,152(,13)
         BALR  14,15
         DC    AL1(19),AL3(23)
L98      DS    0H
         LR    3,0
         AR    2,3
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
         LA    2,64
         LA    3,1
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRC)
         BALR  14,15
K101     EQU   *
         L     2,432(,13)
         L     3,440(,13)
         L     4,448(,13)
         L     5,432(,13)
         L     6,440(,13)
         SR    5,6
         BC    14,L102
         L     15,152(,13)
         BALR  14,15
         DC    AL1(19),AL3(23)
L102     DS    0H
         SR    4,5
         BC    14,L103
         L     15,152(,13)
         BALR  14,15
         DC    AL1(19),AL3(23)
L103     DS    0H
         SR    3,4
         BC    14,L104
         L     15,152(,13)
         BALR  14,15
         DC    AL1(19),AL3(23)
L104     DS    0H
         SR    2,3
         BC    14,L105
         L     15,152(,13)
         BALR  14,15
         DC    AL1(19),AL3(23)
L105     DS    0H
         LA    3,1
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
         BALR  14,15
K106     EQU   *
         LA    15,344(,13)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
K107     EQU   *
         L     2,=F'4096'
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
         L     2,=F'-4096'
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
         LA    2,2047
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
         LA    2,2048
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
         L     2,=F'-2048'
         LA    3,1
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
         BALR  14,15
K116     EQU   *
         LA    2,64
         LA    3,1
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRC)
         BALR  14,15
K117     EQU   *
         L     2,=F'-2049'
         LA    3,1
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
         BALR  14,15
K118     EQU   *
         LA    2,64
         LA    3,1
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRC)
         BALR  14,15
K119     EQU   *
         L     2,=F'1048575'
         LA    3,1
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
         BALR  14,15
K120     EQU   *
         LA    2,64
         LA    3,1
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRC)
         BALR  14,15
K121     EQU   *
         L     2,=F'-1048577'
         LA    3,1
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
         BALR  14,15
K122     EQU   *
         LA    15,344(,13)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
K123     EQU   *
         LA    1,80(,13)
         L     15,=V(P7@DONE)
         BALR  14,15
K124     EQU   *
         L     13,4(,13)
         LM    14,12,12(13)
         SLR   15,15
         BCR   15,14
Q1       EQU   2968
         LTORG
R1       EQU   *
         DROP  12,11
PASLINE  CSECT
         DC    A(K6),F'3',A(K11),F'6',A(K12),F'6',A(K14),F'6'
         DC    A(K15),F'6',A(K21),F'6',A(K22),F'6',A(K25),F'6'
         DC    A(K26),F'6',A(K27),F'7',A(K28),F'7',A(K29),F'7'
         DC    A(K30),F'7',A(K31),F'7',A(K32),F'7',A(K36),F'8'
         DC    A(K37),F'9',A(K41),F'10',A(K42),F'11',A(K43),F'13'
         DC    A(K44),F'13',A(K46),F'13',A(K47),F'13',A(K49),F'13'
         DC    A(K50),F'13',A(K52),F'13',A(K53),F'13',A(K55),F'15'
         DC    A(K56),F'15',A(K59),F'15',A(K60),F'15',A(K61),F'16'
         DC    A(K62),F'16',A(K66),F'16',A(K67),F'16',A(K69),F'16'
         DC    A(K70),F'16',A(K73),F'17',A(K74),F'17',A(K76),F'18'
         DC    A(K77),F'18',A(K79),F'18',A(K80),F'18',A(K81),F'18'
         DC    A(K82),F'18',A(K84),F'19',A(K85),F'19',A(K87),F'19'
         DC    A(K88),F'19',A(K89),F'20',A(K90),F'20',A(K91),F'20'
         DC    A(K92),F'20',A(K93),F'21',A(K94),F'21',A(K100),F'23'
         DC    A(K101),F'23',A(K106),F'23',A(K107),F'23',A(K108),F'24'
         DC    A(K109),F'24',A(K110),F'24',A(K111),F'24',A(K112),F'24'
         DC    A(K113),F'24',A(K114),F'24',A(K115),F'24',A(K116),F'24'
         DC    A(K117),F'25',A(K118),F'25',A(K119),F'25',A(K120),F'25'
         DC    A(K121),F'25',A(K122),F'25',A(K123),F'25',A(K124),F'26'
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
