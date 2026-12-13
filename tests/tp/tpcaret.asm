* pasc370: ISO 7185 Pascal for S/370
PASCODE  CSECT
         ENTRY P7@GO
PASGLOB  CSECT
CSAVE    DS    32D
         ENTRY P7@INPUT,P7@OUTPT
P7@INPUT DS    344X
P7@OUTPT DS    344X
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
         LA    15,256(,15)
         ST    15,88(,13)
         LA    15,600(,13)
         LA    15,256(,15)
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
K8       EQU   *
         LR    9,15
         LR    10,9
         S     10,144(,13)
         LA    9,Q1-0(10)
         LA    15,1
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@MODE)
         BALR  14,15
K9       EQU   *
         LA    15,2
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@NEW)
         BALR  14,15
K11      EQU   *
         LR    2,15
         ST    2,944(,13)
         L     2,944(,13)
         LTR   2,2
         BC    7,L12
         L     15,152(,13)
         BALR  14,15
         DC    AL1(6),AL3(16)
L12      DS    0H
         LA    3,7
         STH   3,0(,2)
         LA    15,1
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@NEW)
         BALR  14,15
K13      EQU   *
         LR    2,15
         ST    2,952(,13)
         L     2,952(,13)
         LTR   2,2
         BC    7,L14
         L     15,152(,13)
         BALR  14,15
         DC    AL1(6),AL3(16)
L14      DS    0H
         LA    3,167
         STC   3,0(,2)
         LA    2,1
         S     9,=F'256'
         LA    0,1
         STC   0,0(,9)
         STC   2,1(,9)
         LA    2,2
         S     9,=F'256'
         LA    0,1
         STC   0,0(,9)
         STC   2,1(,9)
         LA    15,256(,9)
         ST    15,80(,13)
         LA    15,256(,9)
         ST    15,84(,13)
         LA    15,0(,9)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@SCAT)
         BALR  14,15
K15      EQU   *
         LA    2,31
         S     9,=F'256'
         LA    0,1
         STC   0,0(,9)
         STC   2,1(,9)
         LA    15,512(,9)
         ST    15,80(,13)
         LA    15,512(,9)
         ST    15,84(,13)
         LA    15,0(,9)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@SCAT)
         BALR  14,15
K16      EQU   *
         SLR   2,2
         S     9,=F'256'
         LA    0,1
         STC   0,0(,9)
         STC   2,1(,9)
         LA    15,768(,9)
         ST    15,80(,13)
         LA    15,768(,9)
         ST    15,84(,13)
         LA    15,0(,9)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@SCAT)
         BALR  14,15
K17      EQU   *
         LA    15,960(,13)
         ST    15,80(,13)
         LA    15,255
         ST    15,84(,13)
         LA    15,768(,9)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@SASG)
         BALR  14,15
K18      EQU   *
         LA    9,1024(,9)
         IC    2,961(,13)
         N     2,=F'255'
         SLR   3,3
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
         BALR  14,15
K19      EQU   *
         IC    2,962(,13)
         N     2,=F'255'
         SLR   3,3
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
         BALR  14,15
K20      EQU   *
         IC    2,963(,13)
         N     2,=F'255'
         SLR   3,3
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
         BALR  14,15
K21      EQU   *
         IC    2,964(,13)
         N     2,=F'255'
         SLR   3,3
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
         BALR  14,15
K22      EQU   *
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
K23      EQU   *
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@TEND)
         BALR  14,15
K24      EQU   *
         LA    15,18
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@IOCHK)
         BALR  14,15
K25      EQU   *
         S     9,=F'256'
         LA    15,0(,9)
         ST    15,80(,13)
         L     15,=A(G26)
         ST    15,84(,13)
         LA    15,2
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@SARR)
         BALR  14,15
K27      EQU   *
         LA    15,960(,13)
         ST    15,80(,13)
         LA    15,255
         ST    15,84(,13)
         LA    15,0(,9)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@SASG)
         BALR  14,15
K28      EQU   *
         LA    9,256(,9)
         L     1,=A(G2)
         IC    2,0(,1)
         N     2,=F'255'
         SLR   3,3
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
         BALR  14,15
K29      EQU   *
         LA    2,64
         LA    3,1
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRC)
         BALR  14,15
K30      EQU   *
         LA    2,7
         SLR   3,3
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
         BALR  14,15
K31      EQU   *
         LA    2,64
         LA    3,1
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRC)
         BALR  14,15
K32      EQU   *
         IC    2,960(,13)
         N     2,=F'255'
         SLR   3,3
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
         BALR  14,15
K33      EQU   *
         LA    2,64
         LA    3,1
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRC)
         BALR  14,15
K34      EQU   *
         IC    2,961(,13)
         N     2,=F'255'
         SLR   3,3
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
         BALR  14,15
K35      EQU   *
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@TEND)
         BALR  14,15
K36      EQU   *
         LA    15,20
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@IOCHK)
         BALR  14,15
K37      EQU   *
         S     9,=F'256'
         LA    15,0(,9)
         ST    15,80(,13)
         L     15,=A(G38)
         ST    15,84(,13)
         LA    15,7
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@SARR)
         BALR  14,15
K39      EQU   *
         LA    15,960(,13)
         ST    15,80(,13)
         LA    15,255
         ST    15,84(,13)
         LA    15,0(,9)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@SASG)
         BALR  14,15
K40      EQU   *
         LA    9,256(,9)
         LA    2,64
         LA    3,1
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRC)
         BALR  14,15
K41      EQU   *
         IC    2,960(,13)
         N     2,=F'255'
         SLR   3,3
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
         BALR  14,15
K42      EQU   *
         LA    2,64
         LA    3,1
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRC)
         BALR  14,15
K43      EQU   *
         IC    2,963(,13)
         N     2,=F'255'
         SLR   3,3
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
         BALR  14,15
K44      EQU   *
         LA    2,64
         LA    3,1
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRC)
         BALR  14,15
K45      EQU   *
         IC    2,967(,13)
         N     2,=F'255'
         SLR   3,3
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
         BALR  14,15
K46      EQU   *
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
K47      EQU   *
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@TEND)
         BALR  14,15
K48      EQU   *
         LA    15,22
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@IOCHK)
         BALR  14,15
K49      EQU   *
         L     2,944(,13)
         LTR   2,2
         BC    7,L50
         L     15,152(,13)
         BALR  14,15
         DC    AL1(6),AL3(23)
L50      DS    0H
         LH    2,0(,2)
         SLR   3,3
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
         BALR  14,15
K51      EQU   *
         L     2,952(,13)
         LTR   2,2
         BC    7,L52
         L     15,152(,13)
         BALR  14,15
         DC    AL1(6),AL3(23)
L52      DS    0H
         IC    2,0(,2)
         N     2,=F'255'
         LA    3,1
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRC)
         BALR  14,15
K53      EQU   *
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
K54      EQU   *
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@TEND)
         BALR  14,15
K55      EQU   *
         LA    15,23
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@IOCHK)
         BALR  14,15
K56      EQU   *
         LA    2,3
         STC   2,1216(,13)
         IC    2,1216(,13)
         N     2,=F'255'
         L     15,=A(G57)
         CL    2,=F'255'
         BC    2,L58
         LR    1,2
         SRL   1,3
         SLR   0,0
         IC    0,0(1,15)
         LR    14,2
         N     14,=F'7'
         SLL   0,24(14)
         SRL   0,31
         BC    15,L59
L58      DS    0H
         SLR   0,0
L59      DS    0H
         LR    2,0
         LTR   2,2
         BC    8,L60
         LA    2,2
         L     15,=A(G61)
         ST    15,80(,13)
         LA    15,2
         ST    15,84(,13)
         ST    2,88(,13)
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,92(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRS)
         BALR  14,15
K62      EQU   *
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
K63      EQU   *
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@TEND)
         BALR  14,15
K64      EQU   *
         LA    15,25
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@IOCHK)
         BALR  14,15
K65      EQU   *
L60      DS    0H
         IC    2,1216(,13)
         N     2,=F'255'
         LR    1,2
         BCTR  1,0
         CL    1,=F'4'
         BC    4,L67
         BC    15,L68
L67      DS    0H
         LA    3,3
         L     15,=A(G69)
         ST    15,80(,13)
         LA    15,3
         ST    15,84(,13)
         ST    3,88(,13)
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,92(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRS)
         BALR  14,15
K70      EQU   *
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
K71      EQU   *
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@TEND)
         BALR  14,15
K72      EQU   *
         LA    15,27
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@IOCHK)
         BALR  14,15
K73      EQU   *
         BC    15,L66
L68      DS    0H
         C     2,=F'3'
         BC    8,L74
         BC    15,L75
L74      DS    0H
         LA    3,11
         L     15,=A(G76)
         ST    15,80(,13)
         LA    15,11
         ST    15,84(,13)
         ST    3,88(,13)
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,92(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRS)
         BALR  14,15
K77      EQU   *
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
K78      EQU   *
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@TEND)
         BALR  14,15
K79      EQU   *
         LA    15,28
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@IOCHK)
         BALR  14,15
K80      EQU   *
         BC    15,L66
L75      DS    0H
         BC    15,L82
L81      DS    0H
         LA    3,5
         L     15,=A(G83)
         ST    15,80(,13)
         LA    15,5
         ST    15,84(,13)
         ST    3,88(,13)
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,92(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRS)
         BALR  14,15
K84      EQU   *
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
K85      EQU   *
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@TEND)
         BALR  14,15
K86      EQU   *
         LA    15,29
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@IOCHK)
         BALR  14,15
K87      EQU   *
         BC    15,L66
L82      DS    0H
         LR    1,2
         A     1,=F'-129'
         CL    1,=F'41'
         BC    4,L88
         LR    1,2
         A     1,=F'-193'
         CL    1,=F'41'
         BC    4,L88
         BC    15,L89
L88      DS    0H
         LA    3,6
         L     15,=A(G90)
         ST    15,80(,13)
         LA    15,6
         ST    15,84(,13)
         ST    3,88(,13)
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,92(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRS)
         BALR  14,15
K91      EQU   *
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
K92      EQU   *
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@TEND)
         BALR  14,15
K93      EQU   *
         LA    15,31
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@IOCHK)
         BALR  14,15
K94      EQU   *
         BC    15,L66
L89      DS    0H
L66      DS    0H
         LA    2,146
         STC   2,1224(,13)
         LA    2,8
         STC   2,1225(,13)
         IC    2,1225(,13)
         N     2,=F'255'
         SLR   3,3
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
         BALR  14,15
K95      EQU   *
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
K96      EQU   *
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@TEND)
         BALR  14,15
K97      EQU   *
         LA    15,32
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@IOCHK)
         BALR  14,15
K98      EQU   *
B10      EQU   P1
L10      DS    0H
         LA    9,Q1-0(10)
         LA    1,80(,13)
         L     15,=V(P7@DONE)
         BALR  14,15
K99      EQU   *
         L     13,4(,13)
         LM    14,12,12(13)
         SLR   15,15
         BCR   15,14
Q1       EQU   2968
         LTORG
R1       EQU   *
         DROP  12,11
PASLINE  CSECT
         DC    A(K8),F'14',A(K9),F'14',A(K11),F'16',A(K13),F'16'
         DC    A(K15),F'17',A(K16),F'17',A(K17),F'17',A(K18),F'17'
         DC    A(K19),F'18',A(K20),F'18',A(K21),F'18',A(K22),F'18'
         DC    A(K23),F'18',A(K24),F'18',A(K25),F'18',A(K27),F'19'
         DC    A(K28),F'19',A(K29),F'20',A(K30),F'20',A(K31),F'20'
         DC    A(K32),F'20',A(K33),F'20',A(K34),F'20',A(K35),F'20'
         DC    A(K36),F'20',A(K37),F'20',A(K39),F'21',A(K40),F'21'
         DC    A(K41),F'22',A(K42),F'22',A(K43),F'22',A(K44),F'22'
         DC    A(K45),F'22',A(K46),F'22',A(K47),F'22',A(K48),F'22'
         DC    A(K49),F'22',A(K51),F'23',A(K53),F'23',A(K54),F'23'
         DC    A(K55),F'23',A(K56),F'23',A(K62),F'25',A(K63),F'25'
         DC    A(K64),F'25',A(K65),F'25',A(K70),F'27',A(K71),F'27'
         DC    A(K72),F'27',A(K73),F'27',A(K77),F'28',A(K78),F'28'
         DC    A(K79),F'28',A(K80),F'28',A(K84),F'29',A(K85),F'29'
         DC    A(K86),F'29',A(K87),F'29',A(K91),F'30',A(K92),F'30'
         DC    A(K93),F'30',A(K94),F'30',A(K95),F'32',A(K96),F'32'
         DC    A(K97),F'32',A(K98),F'32',A(K99),F'33'
         DC    A(0)
PASDATA  CSECT
G2       DS    0F
         DC    XL1'1A'
G26      DC    X'0D0A00'
G38      DC    X'8182098384211B00'
G57      DC    X'10000010000000000000000000000000'
         DC    X'00000000000000000000000000000000'
G61      DC    X'899500'
G69      DC    X'83A39300'
G76      DC    X'9596A3409985818388858400'
G83      DC    X'859497A3A800'
G90      DC    X'9385A3A3859900'
PASRTAB  DC    F'1'
         DC    A(P1,R1),AL1(16)
         DC    X'A3888540948189954097999687998194'
         DC    X'404040404040404040404040404040'
PASGLOB  CSECT
G3       DS    0D
         DS    4X
G4       DS    0D
         DS    4X
G5       DS    0D
         DS    256X
G6       DS    0D
         DS    4X
G7       DS    0D
         DS    4X
GLOBSIZE EQU   *-PASGLOB
         END   P7@GO
* pasc370: 0 errors
