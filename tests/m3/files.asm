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
* local
P10      DS    0H
         LR    1,10
         LR    10,9
         S     10,144(,13)
         STM   11,14,3056(10)
         ST    1,3052(,10)
         ST    0,3048(,10)
         LR    12,15
         LA    11,2048(,12)
         LA    11,2048(,11)
         USING P10,12,11
         LA    9,Q10-0(10)
         C     9,148(,13)
         BC    10,*+14
         L     15,152(,13)
         BALR  14,15
         DC    AL1(25),AL3(14)
         LA    15,2884(,10)
         ST    15,80(,13)
         LA    15,84
         ST    15,84(,13)
         LA    1,80(,13)
         L     15,=V(P7@FINIT)
         BALR  14,15
K11      EQU   *
         LA    15,2884(,10)
         ST    15,80(,13)
         LA    15,4
         ST    15,84(,13)
         LA    15,1
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@RWRT)
         BALR  14,15
K12      EQU   *
         LA    2,42
         LA    3,1
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,2884(,10)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
         BALR  14,15
K13      EQU   *
         LA    2,64
         LA    3,1
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,2884(,10)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRC)
         BALR  14,15
K14      EQU   *
         LA    2,43
         LA    3,1
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,2884(,10)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
         BALR  14,15
K15      EQU   *
         LA    15,2884(,10)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
K16      EQU   *
         LA    15,2884(,10)
         ST    15,80(,13)
         LA    15,4
         ST    15,84(,13)
         LA    15,1
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@RESET)
         BALR  14,15
K17      EQU   *
         LA    15,2884(,10)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@RDI)
         BALR  14,15
K18      EQU   *
         LR    2,15
         ST    2,2880(,10)
         LA    2,6
         L     15,=A(G19)
         ST    15,80(,13)
         LA    15,6
         ST    15,84(,13)
         ST    2,88(,13)
         LA    15,344(,13)
         ST    15,92(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRS)
         BALR  14,15
K20      EQU   *
         L     2,2880(,10)
         LA    3,1
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
         BALR  14,15
K21      EQU   *
         LA    15,2884(,10)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@RDI)
         BALR  14,15
K22      EQU   *
         LR    2,15
         ST    2,2880(,10)
         LA    2,64
         LA    3,1
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRC)
         BALR  14,15
K23      EQU   *
         L     2,2880(,10)
         LA    3,1
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
         BALR  14,15
K24      EQU   *
         LA    15,344(,13)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
K25      EQU   *
         LA    15,2884(,10)
         ST    15,80(,13)
         LA    15,84
         ST    15,84(,13)
         LA    1,80(,13)
         L     15,=V(P7@FCLS)
         BALR  14,15
K26      EQU   *
         LA    9,3072(,10)
         LM    10,14,3052(10)
         BCR   15,14
Q10      EQU   2880
         LTORG
R10      EQU   *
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
K27      EQU   *
         LR    9,15
         LR    10,9
         S     10,144(,13)
         LA    9,Q1-0(10)
         LA    15,432(,13)
         ST    15,80(,13)
         LA    15,4
         ST    15,84(,13)
         LA    15,1
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@RWRT)
         BALR  14,15
K28      EQU   *
         LA    2,5
         L     15,=A(G29)
         ST    15,80(,13)
         LA    15,5
         ST    15,84(,13)
         ST    2,88(,13)
         LA    15,432(,13)
         ST    15,92(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRS)
         BALR  14,15
K30      EQU   *
         LA    15,432(,13)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
K31      EQU   *
         LA    2,17
         LA    3,4
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,432(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
         BALR  14,15
K32      EQU   *
         LD    0,=X'4128000000000000'
         LA    2,6
         LA    3,2
         STD   0,80(,13)
         ST    2,88(,13)
         ST    3,92(,13)
         LA    15,432(,13)
         ST    15,96(,13)
         STD   0,3032(,10)
         LA    1,80(,13)
         L     15,=V(P7@WRR)
         BALR  14,15
K33      EQU   *
         LD    0,3032(,10)
         LA    15,432(,13)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
K34      EQU   *
         LA    2,167
         LA    3,1
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,432(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRC)
         BALR  14,15
K35      EQU   *
         LA    15,432(,13)
         ST    15,80(,13)
         LA    15,4
         ST    15,84(,13)
         LA    15,1
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@RESET)
         BALR  14,15
K36      EQU   *
         SLR   2,2
         ST    2,704(,13)
L37      DS    0H
         LA    15,432(,13)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@EOLN)
         BALR  14,15
K39      EQU   *
         LR    2,15
         X     2,=F'1'
         LTR   2,2
         BC    8,L38
         LA    15,432(,13)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@RDC)
         BALR  14,15
K40      EQU   *
         LR    2,15
         ST    2,720(,13)
         L     2,704(,13)
         A     2,=F'1'
         BC    14,L41
         L     15,152(,13)
         BALR  14,15
         DC    AL1(19),AL3(31)
L41      DS    0H
         ST    2,704(,13)
         BC    15,L37
L38      DS    0H
         LA    15,432(,13)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@RDLN)
         BALR  14,15
K42      EQU   *
         LA    15,432(,13)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@RDI)
         BALR  14,15
K43      EQU   *
         LR    2,15
         ST    2,696(,13)
         L     2,704(,13)
         LA    3,1
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
         BALR  14,15
K44      EQU   *
         LA    2,64
         LA    3,1
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRC)
         BALR  14,15
K45      EQU   *
         L     2,696(,13)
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
         LA    15,432(,13)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@RDLN)
         BALR  14,15
K48      EQU   *
         LA    15,432(,13)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@FBUF)
         BALR  14,15
K49      EQU   *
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
K50      EQU   *
         LA    2,64
         LA    3,1
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRC)
         BALR  14,15
K51      EQU   *
         LA    15,432(,13)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@EOLN)
         BALR  14,15
K52      EQU   *
         LR    2,15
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
         LA    15,432(,13)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@GET)
         BALR  14,15
K55      EQU   *
         LA    15,432(,13)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@EOLN)
         BALR  14,15
K56      EQU   *
         LR    2,15
         LA    3,1
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
         BALR  14,15
K57      EQU   *
         LA    15,432(,13)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@EOF)
         BALR  14,15
K58      EQU   *
         LR    2,15
         LA    3,2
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
         LA    15,520(,13)
         ST    15,80(,13)
         LA    15,4
         ST    15,84(,13)
         SLR   15,15
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@RWRT)
         BALR  14,15
K61      EQU   *
         LA    2,1
         LA    3,10
         S     9,=F'4'
         ST    3,0(,9)
         LR    15,2
         LR    14,3
         CR    2,3
         BC    2,L62
         ST    15,696(,13)
L63      DS    0H
         L     2,696(,13)
         L     3,696(,13)
         LR    1,2
         MR    0,3
         SLDA  0,32
         BC    14,L64
         L     15,152(,13)
         BALR  14,15
         DC    AL1(19),AL3(40)
L64      DS    0H
         LR    2,0
         LA    15,520(,13)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@FBUF)
         BALR  14,15
K65      EQU   *
         LR    3,15
         ST    2,0(,3)
         LA    15,520(,13)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@PUT)
         BALR  14,15
K66      EQU   *
         L     15,696(,13)
         C     15,0(,9)
         BC    8,L62
         A     15,=F'1'
         ST    15,696(,13)
         BC    15,L63
L62      DS    0H
         LA    9,4(,9)
         LA    15,520(,13)
         ST    15,80(,13)
         LA    15,4
         ST    15,84(,13)
         SLR   15,15
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@RESET)
         BALR  14,15
K67      EQU   *
         SLR   2,2
         ST    2,712(,13)
L68      DS    0H
         LA    15,520(,13)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@EOF)
         BALR  14,15
K70      EQU   *
         LR    2,15
         X     2,=F'1'
         LTR   2,2
         BC    8,L69
         LA    15,520(,13)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@FBUF)
         BALR  14,15
K71      EQU   *
         LR    2,15
         L     2,0(,2)
         ST    2,696(,13)
         LA    15,520(,13)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@GET)
         BALR  14,15
K72      EQU   *
         L     2,712(,13)
         L     3,696(,13)
         AR    2,3
         BC    14,L73
         L     15,152(,13)
         BALR  14,15
         DC    AL1(19),AL3(43)
L73      DS    0H
         ST    2,712(,13)
         BC    15,L68
L69      DS    0H
         LA    2,4
         L     15,=A(G74)
         ST    15,80(,13)
         LA    15,4
         ST    15,84(,13)
         ST    2,88(,13)
         LA    15,344(,13)
         ST    15,92(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRS)
         BALR  14,15
K75      EQU   *
         L     2,712(,13)
         LA    3,1
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
         BALR  14,15
K76      EQU   *
         LA    15,344(,13)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
K77      EQU   *
         LA    15,520(,13)
         ST    15,80(,13)
         LA    15,4
         ST    15,84(,13)
         SLR   15,15
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@RESET)
         BALR  14,15
K78      EQU   *
         LA    2,6
         L     15,=A(G79)
         ST    15,80(,13)
         LA    15,6
         ST    15,84(,13)
         ST    2,88(,13)
         LA    15,344(,13)
         ST    15,92(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRS)
         BALR  14,15
K80      EQU   *
         LA    15,520(,13)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@FBUF)
         BALR  14,15
K81      EQU   *
         LR    2,15
         L     2,0(,2)
         LA    3,1
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
         BALR  14,15
K82      EQU   *
         LA    15,344(,13)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
K83      EQU   *
         LA    15,520(,13)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@GET)
         BALR  14,15
K84      EQU   *
         LA    2,7
         L     15,=A(G85)
         ST    15,80(,13)
         LA    15,7
         ST    15,84(,13)
         ST    2,88(,13)
         LA    15,344(,13)
         ST    15,92(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRS)
         BALR  14,15
K86      EQU   *
         LA    15,520(,13)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@FBUF)
         BALR  14,15
K87      EQU   *
         LR    2,15
         L     2,0(,2)
         LA    3,1
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
         BALR  14,15
K88      EQU   *
         LA    15,344(,13)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
K89      EQU   *
         LA    15,608(,13)
         ST    15,80(,13)
         LA    15,8
         ST    15,84(,13)
         SLR   15,15
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@RWRT)
         BALR  14,15
K90      EQU   *
         LA    2,1
         LA    3,3
         S     9,=F'4'
         ST    3,0(,9)
         LR    15,2
         LR    14,3
         CR    2,3
         BC    2,L91
         ST    15,696(,13)
L92      DS    0H
         LA    15,608(,13)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@FBUF)
         BALR  14,15
K93      EQU   *
         LR    2,15
         L     3,696(,13)
         LA    4,100
         LR    1,3
         MR    0,4
         SLDA  0,32
         BC    14,L94
         L     15,152(,13)
         BALR  14,15
         DC    AL1(19),AL3(51)
L94      DS    0H
         LR    3,0
         ST    3,0(,2)
         LA    15,608(,13)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@FBUF)
         BALR  14,15
K95      EQU   *
         LR    2,15
         LA    14,4(,2)
         L     1,=A(G96)
         MVC   0(3,14),0(1)
         LA    15,608(,13)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@FBUF)
         BALR  14,15
K97      EQU   *
         LR    2,15
         L     3,696(,13)
         BCTR  3,0
         CL    3,=F'3'
         BC    4,L98
         L     15,152(,13)
         BALR  14,15
         DC    AL1(4),AL3(53)
L98      DS    0H
         AR    2,3
         LA    3,92
         STC   3,4(,2)
         LA    15,608(,13)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@PUT)
         BALR  14,15
K99      EQU   *
         L     15,696(,13)
         C     15,0(,9)
         BC    8,L91
         A     15,=F'1'
         ST    15,696(,13)
         BC    15,L92
L91      DS    0H
         LA    9,4(,9)
         LA    15,608(,13)
         ST    15,80(,13)
         LA    15,8
         ST    15,84(,13)
         SLR   15,15
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@RESET)
         BALR  14,15
K100     EQU   *
L101     DS    0H
         LA    15,608(,13)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@EOF)
         BALR  14,15
K103     EQU   *
         LR    2,15
         X     2,=F'1'
         LTR   2,2
         BC    8,L102
         LA    15,608(,13)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@FBUF)
         BALR  14,15
K104     EQU   *
         LR    2,15
         LA    14,728(,13)
         LA    1,0(,2)
         MVC   0(8,14),0(1)
         LA    15,608(,13)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@GET)
         BALR  14,15
K105     EQU   *
         L     2,728(,13)
         LA    3,4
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
         LA    2,3
         LA    15,732(,13)
         ST    15,80(,13)
         LA    15,3
         ST    15,84(,13)
         ST    2,88(,13)
         LA    15,344(,13)
         ST    15,92(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRS)
         BALR  14,15
K108     EQU   *
         LA    15,344(,13)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
K109     EQU   *
         BC    15,L101
L102     DS    0H
         LR    0,10
         L     15,=A(P10)
         BALR  14,15
K110     EQU   *
         LA    1,80(,13)
         L     15,=V(P7@DONE)
         BALR  14,15
K111     EQU   *
         L     13,4(,13)
         LM    14,12,12(13)
         SLR   15,15
         BCR   15,14
Q1       EQU   2968
         LTORG
R1       EQU   *
         DROP  12,11
PASLINE  CSECT
         DC    A(K11),F'13',A(K12),F'15',A(K13),F'16',A(K14),F'16'
         DC    A(K15),F'16',A(K16),F'16',A(K17),F'17',A(K18),F'18'
         DC    A(K20),F'19',A(K21),F'19',A(K22),F'20',A(K23),F'21'
         DC    A(K24),F'21',A(K25),F'21',A(K26),F'22',A(K27),F'22'
         DC    A(K28),F'25',A(K30),F'26',A(K31),F'26',A(K32),F'27'
         DC    A(K33),F'27',A(K34),F'27',A(K35),F'28',A(K36),F'29'
         DC    A(K39),F'31',A(K40),F'31',A(K42),F'32',A(K43),F'33'
         DC    A(K44),F'34',A(K45),F'34',A(K46),F'34',A(K47),F'34'
         DC    A(K48),F'35',A(K49),F'36',A(K50),F'36',A(K51),F'36'
         DC    A(K52),F'36',A(K53),F'36',A(K54),F'36',A(K55),F'37'
         DC    A(K56),F'38',A(K57),F'38',A(K58),F'38',A(K59),F'38'
         DC    A(K60),F'38',A(K61),F'39',A(K65),F'40',A(K66),F'40'
         DC    A(K67),F'41',A(K70),F'43',A(K71),F'43',A(K72),F'43'
         DC    A(K75),F'44',A(K76),F'44',A(K77),F'44',A(K78),F'45'
         DC    A(K80),F'46',A(K81),F'46',A(K82),F'46',A(K83),F'46'
         DC    A(K84),F'47',A(K86),F'48',A(K87),F'48',A(K88),F'48'
         DC    A(K89),F'48',A(K90),F'49',A(K93),F'51',A(K95),F'52'
         DC    A(K97),F'53',A(K99),F'54',A(K100),F'56',A(K103),F'57'
         DC    A(K104),F'58',A(K105),F'58',A(K106),F'59',A(K107),F'59'
         DC    A(K108),F'59',A(K109),F'59',A(K110),F'61',A(K111),F'62'
         DC    A(0)
PASDATA  CSECT
G19      DC    X'939683819340'
G29      DC    X'8885939396'
G74      DC    X'A2A49440'
G79      DC    X'868999A2A340'
G85      DC    X'A2858396958440'
G96      DC    X'818283'
PASRTAB  DC    F'2'
         DC    A(P10,R10),AL1(5)
         DC    X'D3D6C3C1D34040404040404040404040'
         DC    X'404040404040404040404040404040'
         DC    A(P1,R1),AL1(16)
         DC    X'A3888540948189954097999687998194'
         DC    X'404040404040404040404040404040'
PASGLOB  CSECT
G2       DS    0D
         DS    84X
G3       DS    0D
         DS    84X
G4       DS    0D
         DS    88X
G5       DS    0D
         DS    4X
G6       DS    0D
         DS    4X
G7       DS    0D
         DS    4X
G8       DS    0D
         DS    4X
G9       DS    0D
         DS    8X
GLOBSIZE EQU   *-PASGLOB
         END   P7@GO
* pasc370: 0 errors
