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
* counter
P14      DS    0H
         LR    1,10
         LR    10,9
         S     10,144(,13)
         STM   11,14,3056(10)
         ST    1,3052(,10)
         ST    0,3048(,10)
         LR    12,15
         LA    11,2048(,12)
         LA    11,2048(,11)
         USING P14,12,11
         LA    9,Q14-0(10)
         C     9,148(,13)
         BC    10,*+14
         L     15,152(,13)
         BALR  14,15
         DC    AL1(25),AL3(22)
         L     2,=A(G15)
         LH    3,0(,2)
         A     3,=F'1'
         STH   3,0(,2)
         L     1,=A(G15)
         LH    2,0(,1)
         SLR   3,3
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
         BALR  14,15
K17      EQU   *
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
K18      EQU   *
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@TEND)
         BALR  14,15
K19      EQU   *
         LA    15,24
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@IOCHK)
         BALR  14,15
K20      EQU   *
B16      EQU   P14
L16      DS    0H
         LA    9,Q14-0(10)
         LA    9,3072(,10)
         LM    10,14,3052(10)
         BCR   15,14
Q14      EQU   2968
         LTORG
R14      EQU   *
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
K21      EQU   *
         LR    9,15
         LR    10,9
         S     10,144(,13)
         LA    9,Q1-0(10)
         LA    15,1
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@MODE)
         BALR  14,15
K22      EQU   *
         LA    2,1
         LA    3,4
         S     9,=F'4'
         ST    3,0(,9)
         LR    15,2
         LR    14,3
         CR    2,3
         BC    2,L24
         STH   15,944(,13)
L25      DS    0H
         LR    0,10
         L     15,=A(P14)
         BALR  14,15
K27      EQU   *
L26      DS    0H
         LH    15,944(,13)
         C     15,0(,9)
         BC    8,L24
         A     15,=F'1'
         STH   15,944(,13)
         BC    15,L25
L24      DS    0H
         LA    9,4(,9)
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
K28      EQU   *
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@TEND)
         BALR  14,15
K29      EQU   *
         LA    15,28
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@IOCHK)
         BALR  14,15
K30      EQU   *
         L     2,=A(G2)
         IC    2,0(,2)
         N     2,=F'255'
         L     3,=A(G2)
         IC    3,4(,3)
         N     3,=F'255'
         AR    2,3
         SLL   2,16
         SRA   2,16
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
         L     2,=A(G3)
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
         L     2,=A(G3)
         LH    2,2(,2)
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
K36      EQU   *
         L     2,=A(G3)
         IC    2,4(,2)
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
K37      EQU   *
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
K38      EQU   *
         LA    2,5
         SLR   3,3
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
         BALR  14,15
K39      EQU   *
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
K40      EQU   *
         LA    2,5
         SLR   3,3
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
         BALR  14,15
K41      EQU   *
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
K42      EQU   *
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@TEND)
         BALR  14,15
K43      EQU   *
         LA    15,30
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@IOCHK)
         BALR  14,15
K44      EQU   *
         L     2,=A(G4)
         LH    2,4(,2)
         L     3,=A(G4)
         LH    3,6(,3)
         LR    1,2
         MR    0,3
         LR    2,1
         SLL   2,16
         SRA   2,16
         SLR   3,3
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
         BALR  14,15
K45      EQU   *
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
K46      EQU   *
         LA    2,133
         L     15,=A(G5)
         CL    2,=F'255'
         BC    2,L47
         LR    1,2
         SRL   1,3
         SLR   0,0
         IC    0,0(1,15)
         LR    14,2
         N     14,=F'7'
         SLL   0,24(14)
         SRL   0,31
         BC    15,L48
L47      DS    0H
         SLR   0,0
L48      DS    0H
         LR    2,0
         SLR   3,3
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRB)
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
         LA    2,169
         L     15,=A(G5)
         CL    2,=F'255'
         BC    2,L51
         LR    1,2
         SRL   1,3
         SLR   0,0
         IC    0,0(1,15)
         LR    14,2
         N     14,=F'7'
         SLL   0,24(14)
         SRL   0,31
         BC    15,L52
L51      DS    0H
         SLR   0,0
L52      DS    0H
         LR    2,0
         SLR   3,3
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRB)
         BALR  14,15
K53      EQU   *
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
K54      EQU   *
         LA    2,15
         N     2,=F'255'
         L     15,=A(G6)
         CL    2,=F'255'
         BC    2,L55
         LR    1,2
         SRL   1,3
         SLR   0,0
         IC    0,0(1,15)
         LR    14,2
         N     14,=F'7'
         SLL   0,24(14)
         SRL   0,31
         BC    15,L56
L55      DS    0H
         SLR   0,0
L56      DS    0H
         LR    2,0
         SLR   3,3
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRB)
         BALR  14,15
K57      EQU   *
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
K58      EQU   *
         LA    2,12
         N     2,=F'255'
         L     15,=A(G6)
         CL    2,=F'255'
         BC    2,L59
         LR    1,2
         SRL   1,3
         SLR   0,0
         IC    0,0(1,15)
         LR    14,2
         N     14,=F'7'
         SLL   0,24(14)
         SRL   0,31
         BC    15,L60
L59      DS    0H
         SLR   0,0
L60      DS    0H
         LR    2,0
         SLR   3,3
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRB)
         BALR  14,15
K61      EQU   *
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
K62      EQU   *
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@TEND)
         BALR  14,15
K63      EQU   *
         LA    15,32
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@IOCHK)
         BALR  14,15
K64      EQU   *
         LA    2,1
         LA    3,5
         S     9,=F'4'
         ST    3,0(,9)
         LR    15,2
         LR    14,3
         CR    2,3
         BC    2,L65
         STH   15,944(,13)
L66      DS    0H
         LH    2,944(,13)
         BCTR  2,0
         L     1,=A(G7)
         AR    2,1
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
K68      EQU   *
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@TEND)
         BALR  14,15
K69      EQU   *
         LA    15,33
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@IOCHK)
         BALR  14,15
K70      EQU   *
L67      DS    0H
         LH    15,944(,13)
         C     15,0(,9)
         BC    8,L65
         A     15,=F'1'
         STH   15,944(,13)
         BC    15,L66
L65      DS    0H
         LA    9,4(,9)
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
K71      EQU   *
         L     1,=A(G8)
         LD    0,0(,1)
         SLR   2,2
         LA    3,2
         STD   0,80(,13)
         ST    2,88(,13)
         ST    3,92(,13)
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,96(,13)
         STD   0,3032(,10)
         LA    1,80(,13)
         L     15,=V(P7@WRR)
         BALR  14,15
K72      EQU   *
         LD    0,3032(,10)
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
K73      EQU   *
         L     1,=A(G9)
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
K74      EQU   *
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
K75      EQU   *
         L     1,=A(G10)
         LH    2,0(,1)
         N     2,=F'65535'
         A     2,=F'1'
         SLL   2,16
         SRL   2,16
         SLR   3,3
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
         BALR  14,15
K76      EQU   *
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
K77      EQU   *
         L     1,=A(G12)
         L     2,0(,1)
         SLR   3,3
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
         BALR  14,15
K78      EQU   *
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
K79      EQU   *
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@TEND)
         BALR  14,15
K80      EQU   *
         LA    15,34
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@IOCHK)
         BALR  14,15
K81      EQU   *
         L     1,=A(G11)
         L     2,0(,1)
         SLR   3,3
         CR    2,3
         LA    2,1
         BC    8,*+6
         SLR   2,2
         SLR   3,3
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRB)
         BALR  14,15
K82      EQU   *
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
K83      EQU   *
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@TEND)
         BALR  14,15
K84      EQU   *
         LA    15,35
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@IOCHK)
         BALR  14,15
K85      EQU   *
         L     2,=A(G3)
         LA    3,99
         STH   3,0(,2)
         L     2,=A(G2)
         LA    3,30
         STC   3,1(,2)
         L     2,=A(G3)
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
K86      EQU   *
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
K87      EQU   *
         L     2,=A(G2)
         IC    2,1(,2)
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
K88      EQU   *
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
K89      EQU   *
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@TEND)
         BALR  14,15
K90      EQU   *
         LA    15,38
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@IOCHK)
         BALR  14,15
K91      EQU   *
B23      EQU   P1
L23      DS    0H
         LA    9,Q1-0(10)
         LA    1,80(,13)
         L     15,=V(P7@DONE)
         BALR  14,15
K92      EQU   *
         L     13,4(,13)
         LM    14,12,12(13)
         SLR   15,15
         BCR   15,14
Q1       EQU   2968
         LTORG
R1       EQU   *
         DROP  12,11
PASLINE  CSECT
         DC    A(K17),F'24',A(K18),F'24',A(K19),F'24',A(K20),F'24'
         DC    A(K21),F'25',A(K22),F'25',A(K27),F'27',A(K28),F'28'
         DC    A(K29),F'28',A(K30),F'28',A(K31),F'29',A(K32),F'29'
         DC    A(K33),F'29',A(K34),F'29',A(K35),F'29',A(K36),F'29'
         DC    A(K37),F'30',A(K38),F'30',A(K39),F'30',A(K40),F'30'
         DC    A(K41),F'30',A(K42),F'30',A(K43),F'30',A(K44),F'30'
         DC    A(K45),F'31',A(K46),F'31',A(K49),F'31',A(K50),F'31'
         DC    A(K53),F'32',A(K54),F'32',A(K57),F'32',A(K58),F'32'
         DC    A(K61),F'32',A(K62),F'32',A(K63),F'32',A(K64),F'32'
         DC    A(K68),F'33',A(K69),F'33',A(K70),F'33',A(K71),F'34'
         DC    A(K72),F'34',A(K73),F'34',A(K74),F'34',A(K75),F'34'
         DC    A(K76),F'34',A(K77),F'34',A(K78),F'34',A(K79),F'34'
         DC    A(K80),F'34',A(K81),F'34',A(K82),F'35',A(K83),F'35'
         DC    A(K84),F'35',A(K85),F'35',A(K86),F'38',A(K87),F'38'
         DC    A(K88),F'38',A(K89),F'38',A(K90),F'38',A(K91),F'38'
         DC    A(K92),F'39'
         DC    A(0)
PASDATA  CSECT
G2       DS    0F
         DC    XL1'02'
         DC    XL1'03'
         DC    XL1'05'
         DC    XL1'07'
         DC    XL1'0B'
G3       DS    0F
         DC    XL2'000A'
         DC    XL2'FFEC'
         DC    XL1'96'
G4       DS    0F
         DC    XL2'0001'
         DC    XL2'0002'
         DC    XL2'0003'
         DC    XL2'0004'
         DC    XL2'0005'
         DC    XL2'0006'
G5       DS    0F
         DC    XL1'00'
         DC    XL1'00'
         DC    XL1'00'
         DC    XL1'00'
         DC    XL1'00'
         DC    XL1'00'
         DC    XL1'00'
         DC    XL1'00'
         DC    XL1'00'
         DC    XL1'00'
         DC    XL1'00'
         DC    XL1'00'
         DC    XL1'00'
         DC    XL1'00'
         DC    XL1'00'
         DC    XL1'00'
         DC    XL1'44'
         DC    XL1'40'
         DC    XL1'02'
         DC    XL1'00'
         DC    XL1'08'
         DC    XL1'00'
         DC    XL1'00'
         DC    XL1'00'
         DC    XL1'00'
         DC    XL1'00'
         DC    XL1'00'
         DC    XL1'00'
         DC    XL1'00'
         DC    XL1'00'
         DC    XL1'00'
         DC    XL1'00'
G6       DS    0F
         DC    XL1'FF'
         DC    XL1'C1'
         DC    XL1'00'
         DC    XL1'00'
         DC    XL1'00'
         DC    XL1'00'
         DC    XL1'00'
         DC    XL1'00'
         DC    XL1'00'
         DC    XL1'00'
         DC    XL1'00'
         DC    XL1'00'
         DC    XL1'00'
         DC    XL1'00'
         DC    XL1'00'
         DC    XL1'00'
         DC    XL1'00'
         DC    XL1'00'
         DC    XL1'00'
         DC    XL1'00'
         DC    XL1'00'
         DC    XL1'00'
         DC    XL1'00'
         DC    XL1'00'
         DC    XL1'00'
         DC    XL1'00'
         DC    XL1'00'
         DC    XL1'00'
         DC    XL1'00'
         DC    XL1'00'
         DC    XL1'00'
         DC    XL1'00'
G7       DS    0F
         DC    XL1'E3'
         DC    XL1'A4'
         DC    XL1'99'
         DC    XL1'82'
         DC    XL1'96'
G8       DS    0F
         DC    X'4128000000000000'
G9       DS    0F
         DC    XL1'01'
G10      DS    0F
         DC    XL2'FDE8'
G11      DS    0F
         DC    FL4'0'
G12      DS    0F
         DC    FL4'-100000'
G15      DS    0F
         DC    XL2'0000'
PASRTAB  DC    F'2'
         DC    A(P14,R14),AL1(7)
         DC    X'C3D6E4D5E3C5D9404040404040404040'
         DC    X'404040404040404040404040404040'
         DC    A(P1,R1),AL1(16)
         DC    X'A3888540948189954097999687998194'
         DC    X'404040404040404040404040404040'
PASGLOB  CSECT
G13      DS    0D
         DS    4X
GLOBSIZE EQU   *-PASGLOB
         END   P7@GO
* pasc370: 0 errors
