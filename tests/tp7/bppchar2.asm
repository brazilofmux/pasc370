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
K31      EQU   *
         LR    9,15
         LR    10,9
         S     10,144(,13)
         LA    9,Q1-0(10)
         LA    15,1
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@MODE)
         BALR  14,15
K32      EQU   *
         L     15,=V(@STRI000)
         BALR  14,15
         LA    2,944(,13)
         L     3,=A(G34)
         S     9,=F'8'
         ST    2,0(,9)
         ST    3,4(,9)
         LR    0,10
         L     15,=V(@STRI004)
         BALR  14,15
K35      EQU   *
         LA    9,8(,9)
         LR    2,15
         LA    2,944(,13)
         ST    2,984(,13)
         LA    2,984(,13)
         L     3,0(,2)
         A     3,=F'6'
         ST    3,0(,2)
         L     2,984(,13)
         SLR   3,3
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRPC)
         BALR  14,15
K36      EQU   *
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
K37      EQU   *
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@TEND)
         BALR  14,15
K38      EQU   *
         LA    15,14
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@IOCHK)
         BALR  14,15
K39      EQU   *
         LA    2,984(,13)
         L     3,0(,2)
         BCTR  3,0
         ST    3,0(,2)
         L     2,984(,13)
         SLR   3,3
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRPC)
         BALR  14,15
K40      EQU   *
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
K41      EQU   *
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@TEND)
         BALR  14,15
K42      EQU   *
         LA    15,15
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@IOCHK)
         BALR  14,15
K43      EQU   *
         LA    2,984(,13)
         L     3,0(,2)
         A     3,=F'1'
         ST    3,0(,2)
         LA    2,984(,13)
         L     3,0(,2)
         A     3,=F'1'
         ST    3,0(,2)
         L     2,984(,13)
         SLR   3,3
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRPC)
         BALR  14,15
K44      EQU   *
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
K45      EQU   *
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@TEND)
         BALR  14,15
K46      EQU   *
         LA    15,16
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@IOCHK)
         BALR  14,15
K47      EQU   *
         S     9,=F'256'
         LA    2,944(,13)
         LA    3,1
         AR    2,3
         LA    3,0(,9)
         S     9,=F'8'
         ST    2,0(,9)
         ST    3,4(,9)
         LR    0,10
         L     15,=V(@STRI019)
         BALR  14,15
K48      EQU   *
         LA    9,8(,9)
         SLR   2,2
         LA    15,0(,9)
         ST    15,80(,13)
         ST    2,84(,13)
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRT)
         BALR  14,15
K49      EQU   *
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
K50      EQU   *
         LA    2,944(,13)
         LA    3,6
         AR    2,3
         SLR   3,3
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRPC)
         BALR  14,15
K51      EQU   *
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
K52      EQU   *
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@TEND)
         BALR  14,15
K53      EQU   *
         LA    15,17
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@IOCHK)
         BALR  14,15
K54      EQU   *
         LA    9,256(,9)
         LA    2,167
         S     9,=F'256'
         LA    0,1
         STC   0,0(,9)
         STC   2,1(,9)
         S     9,=F'256'
         LA    15,0(,9)
         ST    15,80(,13)
         LA    15,944(,13)
         ST    15,84(,13)
         L     15,=F'-40'
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@SARR)
         BALR  14,15
K55      EQU   *
         LA    15,0(,9)
         ST    15,80(,13)
         LA    15,0(,9)
         ST    15,84(,13)
         LA    15,256(,9)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@SCAT)
         BALR  14,15
K56      EQU   *
         LA    15,1336(,13)
         ST    15,80(,13)
         LA    15,255
         ST    15,84(,13)
         LA    15,0(,9)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@SASG)
         BALR  14,15
K57      EQU   *
         LA    9,512(,9)
         SLR   2,2
         LA    15,1336(,13)
         ST    15,80(,13)
         ST    2,84(,13)
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRT)
         BALR  14,15
K58      EQU   *
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
K59      EQU   *
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@TEND)
         BALR  14,15
K60      EQU   *
         LA    15,18
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@IOCHK)
         BALR  14,15
K61      EQU   *
         L     2,=A(G29)
         IC    2,10(,2)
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
K62      EQU   *
         L     2,=A(G29)
         IC    2,15(,2)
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
K63      EQU   *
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
K64      EQU   *
         SLR   2,2
         L     15,=A(G30)
         ST    15,80(,13)
         LA    15,10
         ST    15,84(,13)
         ST    2,88(,13)
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,92(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRZ)
         BALR  14,15
K65      EQU   *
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
K66      EQU   *
         L     2,=A(G30)
         S     9,=F'4'
         ST    2,0(,9)
         LR    0,10
         L     15,=V(@STRI001)
         BALR  14,15
K67      EQU   *
         LA    9,4(,9)
         LR    2,15
         SLR   3,3
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
         BALR  14,15
K68      EQU   *
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
K69      EQU   *
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@TEND)
         BALR  14,15
K70      EQU   *
         LA    15,19
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@IOCHK)
         BALR  14,15
K71      EQU   *
         S     9,=F'256'
         LA    15,0(,9)
         ST    15,80(,13)
         L     15,=A(G72)
         ST    15,84(,13)
         LA    15,7
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@SARR)
         BALR  14,15
K73      EQU   *
         LA    15,992(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    15,0(,9)
         ST    15,84(,13)
         LA    1,80(,13)
         L     15,=V(P7@ASGN)
         BALR  14,15
K74      EQU   *
         LA    9,256(,9)
         LA    15,992(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    15,1
         ST    15,84(,13)
         LA    15,1
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@RWRT)
         BALR  14,15
K75      EQU   *
         LA    15,20
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@IOCHK)
         BALR  14,15
K76      EQU   *
         LA    2,6
         L     15,=A(G77)
         ST    15,80(,13)
         LA    15,6
         ST    15,84(,13)
         ST    2,88(,13)
         LA    15,992(,13)
         LA    15,256(,15)
         ST    15,92(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRS)
         BALR  14,15
K78      EQU   *
         LA    15,992(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
K79      EQU   *
         LA    15,992(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@TEND)
         BALR  14,15
K80      EQU   *
         LA    15,21
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@IOCHK)
         BALR  14,15
K81      EQU   *
         LA    2,3
         L     15,=A(G82)
         ST    15,80(,13)
         LA    15,3
         ST    15,84(,13)
         ST    2,88(,13)
         LA    15,992(,13)
         LA    15,256(,15)
         ST    15,92(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRS)
         BALR  14,15
K83      EQU   *
         LA    15,992(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
K84      EQU   *
         LA    15,992(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@TEND)
         BALR  14,15
K85      EQU   *
         LA    15,21
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@IOCHK)
         BALR  14,15
K86      EQU   *
         LA    15,992(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@CLOSE)
         BALR  14,15
K87      EQU   *
         LA    15,22
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@IOCHK)
         BALR  14,15
K88      EQU   *
         LA    15,992(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    15,1
         ST    15,84(,13)
         LA    15,1
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@RESET)
         BALR  14,15
K89      EQU   *
         LA    15,22
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@IOCHK)
         BALR  14,15
K90      EQU   *
         LA    2,944(,13)
         LA    3,39
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,992(,13)
         LA    15,256(,15)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@RDPC)
         BALR  14,15
K91      EQU   *
         LA    15,992(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@RDLN)
         BALR  14,15
K92      EQU   *
         LA    15,992(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@TEND)
         BALR  14,15
K93      EQU   *
         LA    15,23
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@IOCHK)
         BALR  14,15
K94      EQU   *
         LA    2,173
         LA    3,1
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRC)
         BALR  14,15
K95      EQU   *
         SLR   2,2
         LA    15,944(,13)
         ST    15,80(,13)
         LA    15,40
         ST    15,84(,13)
         ST    2,88(,13)
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,92(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRZ)
         BALR  14,15
K96      EQU   *
         LA    2,2
         L     15,=A(G97)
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
K98      EQU   *
         LA    2,944(,13)
         S     9,=F'4'
         ST    2,0(,9)
         LR    0,10
         L     15,=V(@STRI001)
         BALR  14,15
K99      EQU   *
         LA    9,4(,9)
         LR    2,15
         SLR   3,3
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
         BALR  14,15
K100     EQU   *
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
K101     EQU   *
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@TEND)
         BALR  14,15
K102     EQU   *
         LA    15,23
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@IOCHK)
         BALR  14,15
K103     EQU   *
         LA    2,944(,13)
         LA    3,39
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,992(,13)
         LA    15,256(,15)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@RDPC)
         BALR  14,15
K104     EQU   *
         LA    15,992(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@RDLN)
         BALR  14,15
K105     EQU   *
         LA    15,992(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@TEND)
         BALR  14,15
K106     EQU   *
         LA    15,24
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@IOCHK)
         BALR  14,15
K107     EQU   *
         LA    2,173
         LA    3,1
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRC)
         BALR  14,15
K108     EQU   *
         SLR   2,2
         LA    15,944(,13)
         ST    15,80(,13)
         LA    15,40
         ST    15,84(,13)
         ST    2,88(,13)
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,92(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRZ)
         BALR  14,15
K109     EQU   *
         LA    2,189
         LA    3,1
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRC)
         BALR  14,15
K110     EQU   *
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
K111     EQU   *
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@TEND)
         BALR  14,15
K112     EQU   *
         LA    15,24
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@IOCHK)
         BALR  14,15
K113     EQU   *
         LA    15,992(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@CLOSE)
         BALR  14,15
K114     EQU   *
         LA    15,25
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@IOCHK)
         BALR  14,15
K115     EQU   *
         LA    15,992(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@ERASE)
         BALR  14,15
K116     EQU   *
         LA    15,25
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@IOCHK)
         BALR  14,15
K117     EQU   *
B33      EQU   P1
L33      DS    0H
         LA    9,Q1-0(10)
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
         DC    A(K31),F'10',A(K32),F'10',A(K35),F'12',A(K36),F'14'
         DC    A(K37),F'14',A(K38),F'14',A(K39),F'14',A(K40),F'15'
         DC    A(K41),F'15',A(K42),F'15',A(K43),F'15',A(K44),F'16'
         DC    A(K45),F'16',A(K46),F'16',A(K47),F'16',A(K48),F'17'
         DC    A(K49),F'17',A(K50),F'17',A(K51),F'17',A(K52),F'17'
         DC    A(K53),F'17',A(K54),F'17',A(K55),F'18',A(K56),F'18'
         DC    A(K57),F'18',A(K58),F'18',A(K59),F'18',A(K60),F'18'
         DC    A(K61),F'18',A(K62),F'19',A(K63),F'19',A(K64),F'19'
         DC    A(K65),F'19',A(K66),F'19',A(K67),F'19',A(K68),F'19'
         DC    A(K69),F'19',A(K70),F'19',A(K71),F'19',A(K73),F'20'
         DC    A(K74),F'20',A(K75),F'20',A(K76),F'20',A(K78),F'21'
         DC    A(K79),F'21',A(K80),F'21',A(K81),F'21',A(K83),F'21'
         DC    A(K84),F'21',A(K85),F'21',A(K86),F'21',A(K87),F'22'
         DC    A(K88),F'22',A(K89),F'22',A(K90),F'22',A(K91),F'23'
         DC    A(K92),F'23',A(K93),F'23',A(K94),F'23',A(K95),F'23'
         DC    A(K96),F'23',A(K98),F'23',A(K99),F'23',A(K100),F'23'
         DC    A(K101),F'23',A(K102),F'23',A(K103),F'23',A(K104),F'24'
         DC    A(K105),F'24',A(K106),F'24',A(K107),F'24',A(K108),F'24'
         DC    A(K109),F'24',A(K110),F'24',A(K111),F'24',A(K112),F'24'
         DC    A(K113),F'24',A(K114),F'25',A(K115),F'25',A(K116),F'25'
         DC    A(K117),F'25',A(K118),F'26'
         DC    A(0)
PASDATA  CSECT
G29      DS    0F
         DC    XL1'F0'
         DC    XL1'F1'
         DC    XL1'F2'
         DC    XL1'F3'
         DC    XL1'F4'
         DC    XL1'F5'
         DC    XL1'F6'
         DC    XL1'F7'
         DC    XL1'F8'
         DC    XL1'F9'
         DC    XL1'C1'
         DC    XL1'C2'
         DC    XL1'C3'
         DC    XL1'C4'
         DC    XL1'C5'
         DC    XL1'C6'
G30      DS    0F
         DC    XL1'81'
         DC    XL1'82'
         DC    XL1'83'
         DC    7XL1'00'
G34      DC    X'888593939640A38885998500'
G72      DC    X'9783F24BA3A7A300'
G77      DC    X'81409389958500'
G82      DC    X'A3A69600'
G97      DC    X'BD4000'
PASRTAB  DC    F'1'
         DC    A(P1,R1),AL1(16)
         DC    X'A3888540948189954097999687998194'
         DC    X'404040404040404040404040404040'
PASGLOB  CSECT
G24      DS    0D
         DS    40X
G25      DS    0D
         DS    4X
G26      DS    0D
         DS    340X
G27      DS    0D
         DS    256X
G28      DS    0D
         DS    12X
GLOBSIZE EQU   *-PASGLOB
         END   P7@GO
* pasc370: 0 errors
