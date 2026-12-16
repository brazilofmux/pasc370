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
K6       EQU   *
         LR    9,15
         LR    10,9
         S     10,144(,13)
         LA    9,Q1-0(10)
         LA    15,1
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@MODE)
         BALR  14,15
K7       EQU   *
         S     9,=F'256'
         LA    15,0(,9)
         ST    15,80(,13)
         L     15,=A(G9)
         ST    15,84(,13)
         LA    15,10
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@SARR)
         BALR  14,15
K10      EQU   *
         LA    15,944(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    15,0(,9)
         ST    15,84(,13)
         LA    1,80(,13)
         L     15,=V(P7@ASGN)
         BALR  14,15
K11      EQU   *
         LA    9,256(,9)
         LA    15,944(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    15,2
         ST    15,84(,13)
         SLR   15,15
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@RWRT)
         BALR  14,15
K12      EQU   *
         LA    2,7
         STH   2,1976(,13)
         LA    15,944(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    15,1976(,13)
         ST    15,84(,13)
         LA    1,80(,13)
         L     15,=V(P7@TWR)
         BALR  14,15
K13      EQU   *
         LA    15,944(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@CLOSE)
         BALR  14,15
K14      EQU   *
         SLR   2,2
         L     1,=V(P7FMODE)
         STC   2,0(,1)
         LA    15,944(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    15,2
         ST    15,84(,13)
         SLR   15,15
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@RESET)
         BALR  14,15
K15      EQU   *
         LA    2,8
         STH   2,1976(,13)
         LA    15,944(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    15,1976(,13)
         ST    15,84(,13)
         LA    1,80(,13)
         L     15,=V(P7@TWR)
         BALR  14,15
K16      EQU   *
         LA    1,80(,13)
         L     15,=V(P7@IORES)
         BALR  14,15
K17      EQU   *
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
K18      EQU   *
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
K19      EQU   *
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@TEND)
         BALR  14,15
K20      EQU   *
         SLR   2,2
         LA    15,944(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         ST    2,84(,13)
         LA    1,80(,13)
         L     15,=V(P7@SEEK)
         BALR  14,15
K21      EQU   *
         LA    15,944(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    15,1976(,13)
         ST    15,84(,13)
         LA    1,80(,13)
         L     15,=V(P7@TRD)
         BALR  14,15
K22      EQU   *
         LA    1,80(,13)
         L     15,=V(P7@IORES)
         BALR  14,15
K23      EQU   *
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
K24      EQU   *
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
K25      EQU   *
         LH    2,1976(,13)
         SLR   3,3
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
         BALR  14,15
K26      EQU   *
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
K27      EQU   *
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@TEND)
         BALR  14,15
K28      EQU   *
         LA    15,944(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@CLOSE)
         BALR  14,15
K29      EQU   *
         S     9,=F'256'
         LA    15,0(,9)
         ST    15,80(,13)
         L     15,=A(G30)
         ST    15,84(,13)
         LA    15,10
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@SARR)
         BALR  14,15
K31      EQU   *
         LA    15,1632(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    15,0(,9)
         ST    15,84(,13)
         LA    1,80(,13)
         L     15,=V(P7@ASGN)
         BALR  14,15
K32      EQU   *
         LA    9,256(,9)
         LA    2,1
         LA    15,1632(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         ST    2,84(,13)
         SLR   15,15
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@RESET)
         BALR  14,15
K33      EQU   *
         LA    2,1976(,13)
         LA    3,1
         LA    15,1632(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         ST    2,84(,13)
         ST    3,88(,13)
         SLR   15,15
         ST    15,92(,13)
         LA    1,80(,13)
         L     15,=V(P7@BLKWR)
         BALR  14,15
K34      EQU   *
         LA    1,80(,13)
         L     15,=V(P7@IORES)
         BALR  14,15
K35      EQU   *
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
         LA    15,1632(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@CLOSE)
         BALR  14,15
K39      EQU   *
         S     9,=F'256'
         LA    15,0(,9)
         ST    15,80(,13)
         L     15,=A(G40)
         ST    15,84(,13)
         LA    15,9
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@SARR)
         BALR  14,15
K41      EQU   *
         LA    15,1288(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    15,0(,9)
         ST    15,84(,13)
         LA    1,80(,13)
         L     15,=V(P7@ASGN)
         BALR  14,15
K42      EQU   *
         LA    9,256(,9)
         LA    15,1288(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    15,2
         ST    15,84(,13)
         SLR   15,15
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@RWRT)
         BALR  14,15
K43      EQU   *
         LA    15,1288(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@CLOSE)
         BALR  14,15
K44      EQU   *
         S     9,=F'256'
         LA    15,0(,9)
         ST    15,80(,13)
         L     15,=A(G45)
         ST    15,84(,13)
         LA    15,9
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@SARR)
         BALR  14,15
K46      EQU   *
         LA    15,944(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    15,0(,9)
         ST    15,84(,13)
         LA    1,80(,13)
         L     15,=V(P7@REN)
         BALR  14,15
K47      EQU   *
         LA    9,256(,9)
         LA    1,80(,13)
         L     15,=V(P7@IORES)
         BALR  14,15
K48      EQU   *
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
K49      EQU   *
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
K50      EQU   *
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@TEND)
         BALR  14,15
K51      EQU   *
         LA    15,944(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@ERASE)
         BALR  14,15
K52      EQU   *
         LA    1,80(,13)
         L     15,=V(P7@IORES)
         BALR  14,15
K53      EQU   *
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
K54      EQU   *
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
K55      EQU   *
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@TEND)
         BALR  14,15
K56      EQU   *
         LA    15,1288(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@ERASE)
         BALR  14,15
K57      EQU   *
         LA    1,80(,13)
         L     15,=V(P7@IORES)
         BALR  14,15
K58      EQU   *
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
K59      EQU   *
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
K60      EQU   *
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@TEND)
         BALR  14,15
K61      EQU   *
B8       EQU   P1
L8       DS    0H
         LA    9,Q1-0(10)
         LA    1,80(,13)
         L     15,=V(P7@DONE)
         BALR  14,15
K62      EQU   *
         L     13,4(,13)
         LM    14,12,12(13)
         SLR   15,15
         BCR   15,14
Q1       EQU   2968
         LTORG
R1       EQU   *
         DROP  12,11
PASLINE  CSECT
         DC    A(K6),F'8',A(K7),F'8',A(K10),F'10',A(K11),F'10'
         DC    A(K12),F'11',A(K13),F'11',A(K14),F'11',A(K15),F'13'
         DC    A(K16),F'15',A(K17),F'15',A(K18),F'15',A(K19),F'15'
         DC    A(K20),F'15',A(K21),F'16',A(K22),F'16',A(K23),F'16'
         DC    A(K24),F'16',A(K25),F'16',A(K26),F'16',A(K27),F'16'
         DC    A(K28),F'16',A(K29),F'17',A(K31),F'18',A(K32),F'18'
         DC    A(K33),F'19',A(K34),F'20',A(K35),F'20',A(K36),F'20'
         DC    A(K37),F'20',A(K38),F'20',A(K39),F'21',A(K41),F'22'
         DC    A(K42),F'22',A(K43),F'23',A(K44),F'23',A(K46),F'24'
         DC    A(K47),F'24',A(K48),F'24',A(K49),F'24',A(K50),F'24'
         DC    A(K51),F'24',A(K52),F'25',A(K53),F'25',A(K54),F'25'
         DC    A(K55),F'25',A(K56),F'25',A(K57),F'26',A(K58),F'26'
         DC    A(K59),F'26',A(K60),F'26',A(K61),F'26',A(K62),F'27'
         DC    A(0)
PASDATA  CSECT
G9       DC    X'D9C4D6D5D3E84BC4C1E300'
G30      DC    X'D9C4D6D5D3E84BC4C1E300'
G40      DC    X'D6E3C8C5D94BC4C1E300'
G45      DC    X'D6E3C8C5D94BC4C1E300'
PASRTAB  DC    F'1'
         DC    A(P1,R1),AL1(16)
         DC    X'A3888540948189954097999687998194'
         DC    X'404040404040404040404040404040'
PASGLOB  CSECT
G2       DS    0D
         DS    340X
G3       DS    0D
         DS    340X
G4       DS    0D
         DS    340X
G5       DS    0D
         DS    4X
GLOBSIZE EQU   *-PASGLOB
         END   P7@GO
* pasc370: 0 errors
