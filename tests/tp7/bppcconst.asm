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
* local
P42      DS    0H
         LR    1,10
         LR    10,9
         S     10,144(,13)
         STM   11,14,3056(10)
         ST    1,3052(,10)
         ST    0,3048(,10)
         LR    12,15
         LA    11,2048(,12)
         LA    11,2048(,11)
         USING P42,12,11
         LA    9,Q42-0(10)
         C     9,148(,13)
         BC    10,*+14
         L     15,152(,13)
         BALR  14,15
         DC    AL1(25),AL3(22)
         L     1,=A(G43)
         L     2,0(,1)
         SLR   3,3
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRPC)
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
         LA    15,23
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@IOCHK)
         BALR  14,15
K49      EQU   *
         L     2,=A(G50)
         L     1,=A(G43)
         ST    2,0(,1)
B45      EQU   P42
L45      DS    0H
         LA    9,Q42-0(10)
         LA    9,3072(,10)
         LM    10,14,3052(10)
         BCR   15,14
Q42      EQU   2968
         LTORG
R42      EQU   *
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
K51      EQU   *
         LR    9,15
         LR    10,9
         S     10,144(,13)
         LA    9,Q1-0(10)
         LA    15,1
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@MODE)
         BALR  14,15
K52      EQU   *
         L     15,=V(@STRI000)
         BALR  14,15
         L     1,=A(G24)
         L     2,0(,1)
         SLR   3,3
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRPC)
         BALR  14,15
K54      EQU   *
         L     1,=A(G24)
         L     2,0(,1)
         S     9,=F'4'
         ST    2,0(,9)
         LR    0,10
         L     15,=V(@STRI001)
         BALR  14,15
K55      EQU   *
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
K56      EQU   *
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
K57      EQU   *
         L     1,=A(G26)
         L     2,0(,1)
         SLR   3,3
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRPC)
         BALR  14,15
K58      EQU   *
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
K59      EQU   *
         L     1,=A(G28)
         L     2,0(,1)
         SLR   3,3
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRPC)
         BALR  14,15
K60      EQU   *
         L     1,=A(G30)
         L     2,0(,1)
         S     9,=F'4'
         ST    2,0(,9)
         LR    0,10
         L     15,=V(@STRI001)
         BALR  14,15
K61      EQU   *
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
K62      EQU   *
         L     1,=A(G32)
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
K63      EQU   *
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
K64      EQU   *
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@TEND)
         BALR  14,15
K65      EQU   *
         LA    15,27
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@IOCHK)
         BALR  14,15
K66      EQU   *
         LA    2,1
         LA    3,3
         S     9,=F'4'
         ST    3,0(,9)
         LR    15,2
         LR    14,3
         CR    2,3
         BC    2,L67
         STH   15,944(,13)
L68      DS    0H
         LH    2,944(,13)
         BCTR  2,0
         SLL   2,2
         L     1,=A(G33)
         AR    2,1
         L     2,0(,2)
         SLR   3,3
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRPC)
         BALR  14,15
K70      EQU   *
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
         LH    2,944(,13)
         BCTR  2,0
         SLL   2,2
         L     1,=A(G33)
         AR    2,1
         L     2,0(,2)
         S     9,=F'4'
         ST    2,0(,9)
         LR    0,10
         L     15,=V(@STRI001)
         BALR  14,15
K72      EQU   *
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
K73      EQU   *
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
K74      EQU   *
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@TEND)
         BALR  14,15
K75      EQU   *
         LA    15,28
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@IOCHK)
         BALR  14,15
K76      EQU   *
L69      DS    0H
         LH    15,944(,13)
         C     15,0(,9)
         BC    8,L67
         A     15,=F'1'
         STH   15,944(,13)
         BC    15,L68
L67      DS    0H
         LA    9,4(,9)
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
K77      EQU   *
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@TEND)
         BALR  14,15
K78      EQU   *
         LA    15,29
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@IOCHK)
         BALR  14,15
K79      EQU   *
         SLR   2,2
         LA    3,1
         S     9,=F'4'
         ST    3,0(,9)
         LR    15,2
         LR    14,3
         CR    2,3
         BC    2,L80
         STH   15,944(,13)
L81      DS    0H
         LH    2,944(,13)
         MH    2,=H'6'
         L     1,=A(G37)
         AR    2,1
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
K83      EQU   *
         LH    2,944(,13)
         MH    2,=H'6'
         L     1,=A(G37)
         AR    2,1
         L     2,2(,2)
         SLR   3,3
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRPC)
         BALR  14,15
K84      EQU   *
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
K85      EQU   *
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@TEND)
         BALR  14,15
K86      EQU   *
         LA    15,30
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@IOCHK)
         BALR  14,15
K87      EQU   *
L82      DS    0H
         LH    15,944(,13)
         C     15,0(,9)
         BC    8,L80
         A     15,=F'1'
         STH   15,944(,13)
         BC    15,L81
L80      DS    0H
         LA    9,4(,9)
         SLR   2,2
         L     15,=A(G40)
         ST    15,80(,13)
         LA    15,8
         ST    15,84(,13)
         ST    2,88(,13)
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,92(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRZ)
         BALR  14,15
K88      EQU   *
         L     2,=A(G40)
         S     9,=F'4'
         ST    2,0(,9)
         LR    0,10
         L     15,=V(@STRI001)
         BALR  14,15
K89      EQU   *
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
K90      EQU   *
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
K91      EQU   *
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@TEND)
         BALR  14,15
K92      EQU   *
         LA    15,31
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@IOCHK)
         BALR  14,15
K93      EQU   *
L94      DS    0H
         L     1,=A(G24)
         L     2,0(,1)
         LTR   2,2
         BC    7,L96
         L     15,152(,13)
         BALR  14,15
         DC    AL1(6),AL3(32)
L96      DS    0H
         IC    2,0(,2)
         N     2,=F'255'
         SLR   3,3
         CR    2,3
         LA    2,1
         BC    7,*+6
         SLR   2,2
         LTR   2,2
         BC    8,L95
         L     1,=A(G24)
         L     2,0(,1)
         LTR   2,2
         BC    7,L97
         L     15,152(,13)
         BALR  14,15
         DC    AL1(6),AL3(32)
L97      DS    0H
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
K98      EQU   *
         LA    2,75
         LA    3,1
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRC)
         BALR  14,15
K99      EQU   *
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@TEND)
         BALR  14,15
K100     EQU   *
         LA    15,32
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@IOCHK)
         BALR  14,15
K101     EQU   *
         L     2,=A(G24)
         L     3,0(,2)
         A     3,=F'1'
         ST    3,0(,2)
         BC    15,L94
L95      DS    0H
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
K102     EQU   *
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@TEND)
         BALR  14,15
K103     EQU   *
         LA    15,33
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@IOCHK)
         BALR  14,15
K104     EQU   *
         LR    0,10
         L     15,=A(P42)
         BALR  14,15
K105     EQU   *
         LR    0,10
         L     15,=A(P42)
         BALR  14,15
K106     EQU   *
B53      EQU   P1
L53      DS    0H
         LA    9,Q1-0(10)
         LA    1,80(,13)
         L     15,=V(P7@DONE)
         BALR  14,15
K107     EQU   *
         L     13,4(,13)
         LM    14,12,12(13)
         SLR   15,15
         BCR   15,14
Q1       EQU   2968
         LTORG
R1       EQU   *
         DROP  12,11
PASLINE  CSECT
         DC    A(K46),F'23',A(K47),F'23',A(K48),F'23',A(K49),F'23'
         DC    A(K51),F'25',A(K52),F'25',A(K54),F'27',A(K55),F'27'
         DC    A(K56),F'27',A(K57),F'27',A(K58),F'27',A(K59),F'27'
         DC    A(K60),F'27',A(K61),F'27',A(K62),F'27',A(K63),F'27'
         DC    A(K64),F'27',A(K65),F'27',A(K66),F'27',A(K70),F'28'
         DC    A(K71),F'28',A(K72),F'28',A(K73),F'28',A(K74),F'28'
         DC    A(K75),F'28',A(K76),F'28',A(K77),F'29',A(K78),F'29'
         DC    A(K79),F'29',A(K83),F'30',A(K84),F'30',A(K85),F'30'
         DC    A(K86),F'30',A(K87),F'30',A(K88),F'31',A(K89),F'31'
         DC    A(K90),F'31',A(K91),F'31',A(K92),F'31',A(K93),F'31'
         DC    A(K98),F'32',A(K99),F'32',A(K100),F'32',A(K101),F'32'
         DC    A(K102),F'33',A(K103),F'33',A(K104),F'33',A(K105),F'34'
         DC    A(K106),F'35',A(K107),F'36'
         DC    A(0)
PASDATA  CSECT
G24      DS    0F
         DC    AL4(G25)
G25      DS    0F
         DC    XL1'88'
         DC    XL1'85'
         DC    XL1'93'
         DC    XL1'93'
         DC    XL1'96'
         DC    XL1'00'
G26      DS    0F
         DC    AL4(G27)
G27      DS    0F
         DC    XL1'83'
         DC    XL1'96'
         DC    XL1'95'
         DC    XL1'A2'
         DC    XL1'A3'
         DC    XL1'00'
G28      DS    0F
         DC    AL4(G29)
G29      DS    0F
         DC    XL1'A7'
         DC    XL1'00'
G30      DS    0F
         DC    AL4(G31)
G31      DS    0F
         DC    XL1'00'
G32      DS    0F
         DC    FL4'0'
G33      DS    0F
         DC    AL4(G34)
         DC    AL4(G35)
         DC    AL4(G36)
G34      DS    0F
         DC    XL1'D4'
         DC    XL1'96'
         DC    XL1'95'
         DC    XL1'00'
G35      DS    0F
         DC    XL1'E3'
         DC    XL1'A4'
         DC    XL1'85'
         DC    XL1'00'
G36      DS    0F
         DC    XL1'E6'
         DC    XL1'85'
         DC    XL1'84'
         DC    XL1'95'
         DC    XL1'85'
         DC    XL1'A2'
         DC    XL1'84'
         DC    XL1'81'
         DC    XL1'A8'
         DC    XL1'00'
G37      DS    0F
         DC    XL2'0001'
         DC    AL4(G38)
         DC    XL2'0002'
         DC    AL4(G39)
G38      DS    0F
         DC    XL1'86'
         DC    XL1'89'
         DC    XL1'99'
         DC    XL1'A2'
         DC    XL1'A3'
         DC    XL1'00'
G39      DS    0F
         DC    XL1'A2'
         DC    XL1'85'
         DC    XL1'83'
         DC    XL1'96'
         DC    XL1'95'
         DC    XL1'84'
         DC    XL1'21'
         DC    XL1'00'
G40      DS    0F
         DC    XL1'A9'
         DC    XL1'85'
         DC    XL1'84'
         DC    5XL1'00'
G43      DS    0F
         DC    AL4(G44)
G44      DS    0F
         DC    XL1'92'
         DC    XL1'85'
         DC    XL1'97'
         DC    XL1'A3'
         DC    XL1'00'
G50      DC    X'8388819587858400'
PASRTAB  DC    F'2'
         DC    A(P42,R42),AL1(5)
         DC    X'D3D6C3C1D34040404040404040404040'
         DC    X'404040404040404040404040404040'
         DC    A(P1,R1),AL1(16)
         DC    X'A3888540948189954097999687998194'
         DC    X'404040404040404040404040404040'
PASGLOB  CSECT
G41      DS    0D
         DS    4X
GLOBSIZE EQU   *-PASGLOB
         END   P7@GO
* pasc370: 0 errors
