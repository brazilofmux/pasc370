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
K9       EQU   *
         LR    9,15
         LR    10,9
         S     10,144(,13)
         LA    9,Q1-0(10)
         LA    15,1
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@MODE)
         BALR  14,15
K10      EQU   *
         S     9,=F'256'
         LA    15,0(,9)
         ST    15,80(,13)
         L     15,=A(G12)
         ST    15,84(,13)
         LA    15,5
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@SARR)
         BALR  14,15
K13      EQU   *
         LA    15,944(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    15,0(,9)
         ST    15,84(,13)
         LA    1,80(,13)
         L     15,=V(P7@ASGN)
         BALR  14,15
K14      EQU   *
         LA    9,256(,9)
         LA    15,944(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    15,1
         ST    15,84(,13)
         LA    15,1
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@RWRT)
         BALR  14,15
K15      EQU   *
         LA    15,9
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@IOCHK)
         BALR  14,15
K16      EQU   *
         LA    2,6
         L     15,=A(G17)
         ST    15,80(,13)
         LA    15,6
         ST    15,84(,13)
         ST    2,88(,13)
         LA    15,944(,13)
         LA    15,256(,15)
         ST    15,92(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRS)
         BALR  14,15
K18      EQU   *
         LA    15,944(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
K19      EQU   *
         LA    15,944(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@TEND)
         BALR  14,15
K20      EQU   *
         LA    15,10
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@IOCHK)
         BALR  14,15
K21      EQU   *
         LA    2,245
         LA    3,1
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,944(,13)
         LA    15,256(,15)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRC)
         BALR  14,15
K22      EQU   *
         LA    15,944(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
K23      EQU   *
         LA    15,944(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@TEND)
         BALR  14,15
K24      EQU   *
         LA    15,11
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@IOCHK)
         BALR  14,15
K25      EQU   *
         LA    15,944(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@CLOSE)
         BALR  14,15
K26      EQU   *
         LA    15,12
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@IOCHK)
         BALR  14,15
K27      EQU   *
         LA    15,944(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    15,1
         ST    15,84(,13)
         LA    15,1
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@RESET)
         BALR  14,15
K28      EQU   *
         LA    15,944(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@RDR)
         BALR  14,15
K29      EQU   *
         STD   0,168(,13)
         LD    0,168(,13)
         STD   0,1304(,13)
         LA    15,944(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@TEND)
         BALR  14,15
K30      EQU   *
         LA    1,80(,13)
         L     15,=V(P7@IORES)
         BALR  14,15
K31      EQU   *
         LR    2,15
         STH   2,1296(,13)
         LA    2,4
         L     15,=A(G32)
         ST    15,80(,13)
         LA    15,4
         ST    15,84(,13)
         ST    2,88(,13)
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,92(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRS)
         BALR  14,15
K33      EQU   *
         LH    2,1296(,13)
         SLR   3,3
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
         BALR  14,15
K34      EQU   *
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
K35      EQU   *
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@TEND)
         BALR  14,15
K36      EQU   *
         LA    15,944(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@RDLN)
         BALR  14,15
K37      EQU   *
         LA    15,944(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@TEND)
         BALR  14,15
K38      EQU   *
         LA    15,944(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@RDLN)
         BALR  14,15
K39      EQU   *
         LA    15,944(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@TEND)
         BALR  14,15
K40      EQU   *
         LA    15,944(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@RDI)
         BALR  14,15
K41      EQU   *
         LR    2,15
         STH   2,1288(,13)
         LA    15,944(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@TEND)
         BALR  14,15
K42      EQU   *
         LA    1,80(,13)
         L     15,=V(P7@IORES)
         BALR  14,15
K43      EQU   *
         LR    2,15
         STH   2,1296(,13)
         LA    2,4
         L     15,=A(G44)
         ST    15,80(,13)
         LA    15,4
         ST    15,84(,13)
         ST    2,88(,13)
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,92(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRS)
         BALR  14,15
K45      EQU   *
         LH    2,1296(,13)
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
K47      EQU   *
         LH    2,1288(,13)
         SLR   3,3
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
         BALR  14,15
K48      EQU   *
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
K49      EQU   *
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@TEND)
         BALR  14,15
K50      EQU   *
         LA    15,944(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@GET)
         BALR  14,15
K51      EQU   *
         LA    1,80(,13)
         L     15,=V(P7@IORES)
         BALR  14,15
K52      EQU   *
         LR    2,15
         STH   2,1296(,13)
         LA    2,4
         L     15,=A(G53)
         ST    15,80(,13)
         LA    15,4
         ST    15,84(,13)
         ST    2,88(,13)
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,92(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRS)
         BALR  14,15
K54      EQU   *
         LH    2,1296(,13)
         SLR   3,3
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
         BALR  14,15
K55      EQU   *
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
K56      EQU   *
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@TEND)
         BALR  14,15
K57      EQU   *
         LA    15,944(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@CLOSE)
         BALR  14,15
K58      EQU   *
         S     9,=F'256'
         LA    15,0(,9)
         ST    15,80(,13)
         L     15,=A(G59)
         ST    15,84(,13)
         LA    15,5
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@SARR)
         BALR  14,15
K60      EQU   *
         LA    15,1312(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    15,0(,9)
         ST    15,84(,13)
         LA    1,80(,13)
         L     15,=V(P7@ASGN)
         BALR  14,15
K61      EQU   *
         LA    9,256(,9)
         LA    2,1656(,13)
         LA    3,1
         LA    4,1664(,13)
         LA    15,1312(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         ST    2,84(,13)
         ST    3,88(,13)
         LA    15,184(,13)
         ST    15,92(,13)
         LA    1,80(,13)
         L     15,=V(P7@BLKRD)
         BALR  14,15
K62      EQU   *
         L     15,184(,13)
         STH   15,0(,4)
         LA    1,80(,13)
         L     15,=V(P7@IORES)
         BALR  14,15
K63      EQU   *
         LR    2,15
         STH   2,1296(,13)
         LA    2,4
         L     15,=A(G64)
         ST    15,80(,13)
         LA    15,4
         ST    15,84(,13)
         ST    2,88(,13)
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,92(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRS)
         BALR  14,15
K65      EQU   *
         LH    2,1296(,13)
         SLR   3,3
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
         BALR  14,15
K66      EQU   *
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
K67      EQU   *
         LH    2,1664(,13)
         N     2,=F'65535'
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
B11      EQU   P1
L11      DS    0H
         LA    9,Q1-0(10)
         LA    1,80(,13)
         L     15,=V(P7@DONE)
         BALR  14,15
K71      EQU   *
         L     13,4(,13)
         LM    14,12,12(13)
         SLR   15,15
         BCR   15,14
Q1       EQU   2968
         LTORG
R1       EQU   *
         DROP  12,11
PASLINE  CSECT
         DC    A(K9),F'6',A(K10),F'6',A(K13),F'8',A(K14),F'8'
         DC    A(K15),F'9',A(K16),F'9',A(K18),F'10',A(K19),F'10'
         DC    A(K20),F'10',A(K21),F'10',A(K22),F'11',A(K23),F'11'
         DC    A(K24),F'11',A(K25),F'11',A(K26),F'12',A(K27),F'12'
         DC    A(K28),F'14',A(K29),F'15',A(K30),F'15',A(K31),F'16'
         DC    A(K33),F'17',A(K34),F'17',A(K35),F'17',A(K36),F'17'
         DC    A(K37),F'18',A(K38),F'18',A(K39),F'19',A(K40),F'19'
         DC    A(K41),F'20',A(K42),F'20',A(K43),F'21',A(K45),F'22'
         DC    A(K46),F'22',A(K47),F'22',A(K48),F'22',A(K49),F'22'
         DC    A(K50),F'22',A(K51),F'23',A(K52),F'24',A(K54),F'25'
         DC    A(K55),F'25',A(K56),F'25',A(K57),F'25',A(K58),F'26'
         DC    A(K60),F'27',A(K61),F'27',A(K62),F'28',A(K63),F'29'
         DC    A(K65),F'30',A(K66),F'30',A(K67),F'30',A(K68),F'30'
         DC    A(K69),F'30',A(K70),F'30',A(K71),F'32'
         DC    A(0)
PASDATA  CSECT
G12      DC    X'954BA3A7A300'
G17      DC    X'F185F9F9F9F900'
G32      DC    X'8289874000'
G44      DC    X'8595844000'
G53      DC    X'8785A34000'
G59      DC    X'954BA3A7A300'
G64      DC    X'8293924000'
PASRTAB  DC    F'1'
         DC    A(P1,R1),AL1(16)
         DC    X'A3888540948189954097999687998194'
         DC    X'404040404040404040404040404040'
PASGLOB  CSECT
G2       DS    0D
         DS    340X
G3       DS    0D
         DS    4X
G4       DS    0D
         DS    4X
G5       DS    0D
         DS    8X
G6       DS    0D
         DS    340X
G7       DS    0D
         DS    4X
G8       DS    0D
         DS    4X
GLOBSIZE EQU   *-PASGLOB
         END   P7@GO
* pasc370: 0 errors
