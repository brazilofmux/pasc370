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
K5       EQU   *
         LR    9,15
         LR    10,9
         S     10,144(,13)
         LA    9,Q1-0(10)
         LA    15,1
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@MODE)
         BALR  14,15
K6       EQU   *
         LA    2,5
         L     15,=A(G8)
         ST    15,80(,13)
         LA    15,5
         ST    15,84(,13)
         ST    2,88(,13)
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,92(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRS)
         BALR  14,15
K9       EQU   *
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
K10      EQU   *
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@TEND)
         BALR  14,15
K11      EQU   *
         LA    15,6
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@IOCHK)
         BALR  14,15
K12      EQU   *
         S     9,=F'256'
         LA    15,0(,9)
         ST    15,80(,13)
         L     15,=A(G13)
         ST    15,84(,13)
         LA    15,10
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@SARR)
         BALR  14,15
K14      EQU   *
         LA    15,256(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    15,0(,9)
         ST    15,84(,13)
         LA    1,80(,13)
         L     15,=V(P7@ASGN)
         BALR  14,15
K15      EQU   *
         LA    9,256(,9)
         LA    15,256(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    15,1
         ST    15,84(,13)
         LA    15,1
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@RESET)
         BALR  14,15
K16      EQU   *
         LA    1,80(,13)
         L     15,=V(P7@IORES)
         BALR  14,15
K17      EQU   *
         LR    2,15
         STH   2,1544(,13)
         LA    2,8
         L     15,=A(G18)
         ST    15,80(,13)
         LA    15,8
         ST    15,84(,13)
         ST    2,88(,13)
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,92(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRS)
         BALR  14,15
K19      EQU   *
         LH    2,1544(,13)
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
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
K21      EQU   *
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@TEND)
         BALR  14,15
K22      EQU   *
         LA    15,10
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@IOCHK)
         BALR  14,15
K23      EQU   *
         S     9,=F'256'
         LA    15,0(,9)
         ST    15,80(,13)
         L     15,=A(G24)
         ST    15,84(,13)
         LA    15,10
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@SARR)
         BALR  14,15
K25      EQU   *
         LA    15,1200(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    15,0(,9)
         ST    15,84(,13)
         LA    1,80(,13)
         L     15,=V(P7@ASGN)
         BALR  14,15
K26      EQU   *
         LA    9,256(,9)
         LA    15,1200(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    15,1
         ST    15,84(,13)
         LA    15,1
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@RWRT)
         BALR  14,15
K27      EQU   *
         LA    15,11
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@IOCHK)
         BALR  14,15
K28      EQU   *
         LA    2,13
         L     15,=A(G29)
         ST    15,80(,13)
         LA    15,13
         ST    15,84(,13)
         ST    2,88(,13)
         LA    15,1200(,13)
         LA    15,256(,15)
         ST    15,92(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRS)
         BALR  14,15
K30      EQU   *
         LA    15,1200(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
K31      EQU   *
         LA    15,1200(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@TEND)
         BALR  14,15
K32      EQU   *
         LA    15,12
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@IOCHK)
         BALR  14,15
K33      EQU   *
         LA    15,1200(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@CLOSE)
         BALR  14,15
K34      EQU   *
         LA    15,12
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@IOCHK)
         BALR  14,15
K35      EQU   *
         S     9,=F'256'
         LA    15,0(,9)
         ST    15,80(,13)
         L     15,=A(G36)
         ST    15,84(,13)
         LA    15,10
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@SARR)
         BALR  14,15
K37      EQU   *
         LA    15,256(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    15,0(,9)
         ST    15,84(,13)
         LA    1,80(,13)
         L     15,=V(P7@ASGN)
         BALR  14,15
K38      EQU   *
         LA    9,256(,9)
         LA    15,256(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    15,1
         ST    15,84(,13)
         LA    15,1
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@RESET)
         BALR  14,15
K39      EQU   *
         LA    15,13
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@IOCHK)
         BALR  14,15
K40      EQU   *
         LA    15,256(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    15,944(,13)
         ST    15,84(,13)
         LA    15,255
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@RDT)
         BALR  14,15
K41      EQU   *
         LA    15,256(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@RDLN)
         BALR  14,15
K42      EQU   *
         LA    15,256(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@TEND)
         BALR  14,15
K43      EQU   *
         LA    15,14
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@IOCHK)
         BALR  14,15
K44      EQU   *
         LA    2,5
         L     15,=A(G45)
         ST    15,80(,13)
         LA    15,5
         ST    15,84(,13)
         ST    2,88(,13)
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,92(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRS)
         BALR  14,15
K46      EQU   *
         SLR   2,2
         LA    15,944(,13)
         ST    15,80(,13)
         ST    2,84(,13)
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRT)
         BALR  14,15
K47      EQU   *
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
K48      EQU   *
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@TEND)
         BALR  14,15
K49      EQU   *
         LA    15,15
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@IOCHK)
         BALR  14,15
K50      EQU   *
         S     9,=F'256'
         LA    15,0(,9)
         ST    15,80(,13)
         L     15,=A(G51)
         ST    15,84(,13)
         LA    15,10
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@SARR)
         BALR  14,15
K52      EQU   *
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    15,0(,9)
         ST    15,84(,13)
         LA    1,80(,13)
         L     15,=V(P7@ASGN)
         BALR  14,15
K53      EQU   *
         LA    9,256(,9)
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    15,1
         ST    15,84(,13)
         LA    15,1
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@RWRT)
         BALR  14,15
K54      EQU   *
         LA    15,16
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@IOCHK)
         BALR  14,15
K55      EQU   *
         LA    2,11
         L     15,=A(G56)
         ST    15,80(,13)
         LA    15,11
         ST    15,84(,13)
         ST    2,88(,13)
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,92(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRS)
         BALR  14,15
K57      EQU   *
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
K58      EQU   *
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@TEND)
         BALR  14,15
K59      EQU   *
         LA    15,17
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@IOCHK)
         BALR  14,15
K60      EQU   *
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@CLOSE)
         BALR  14,15
K61      EQU   *
         LA    15,18
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@IOCHK)
         BALR  14,15
K62      EQU   *
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         L     15,=A(G63)
         ST    15,84(,13)
         LA    1,80(,13)
         L     15,=V(P7@ASGN)
         BALR  14,15
K64      EQU   *
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    15,1
         ST    15,84(,13)
         LA    15,1
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@RWRT)
         BALR  14,15
K65      EQU   *
         LA    15,19
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@IOCHK)
         BALR  14,15
K66      EQU   *
         S     9,=F'256'
         LA    15,0(,9)
         ST    15,80(,13)
         L     15,=A(G67)
         ST    15,84(,13)
         LA    15,10
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@SARR)
         BALR  14,15
K68      EQU   *
         LA    15,1200(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    15,0(,9)
         ST    15,84(,13)
         LA    1,80(,13)
         L     15,=V(P7@ASGN)
         BALR  14,15
K69      EQU   *
         LA    9,256(,9)
         LA    15,1200(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    15,1
         ST    15,84(,13)
         LA    15,1
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@RESET)
         BALR  14,15
K70      EQU   *
         LA    15,20
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@IOCHK)
         BALR  14,15
K71      EQU   *
         LA    15,1200(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    15,944(,13)
         ST    15,84(,13)
         LA    15,255
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@RDT)
         BALR  14,15
K72      EQU   *
         LA    15,1200(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@RDLN)
         BALR  14,15
K73      EQU   *
         LA    15,1200(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@TEND)
         BALR  14,15
K74      EQU   *
         LA    15,20
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@IOCHK)
         BALR  14,15
K75      EQU   *
         LA    15,1200(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@CLOSE)
         BALR  14,15
K76      EQU   *
         LA    15,20
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@IOCHK)
         BALR  14,15
K77      EQU   *
         LA    2,9
         L     15,=A(G78)
         ST    15,80(,13)
         LA    15,9
         ST    15,84(,13)
         ST    2,88(,13)
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,92(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRS)
         BALR  14,15
K79      EQU   *
         SLR   2,2
         LA    15,944(,13)
         ST    15,80(,13)
         ST    2,84(,13)
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRT)
         BALR  14,15
K80      EQU   *
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
K81      EQU   *
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@TEND)
         BALR  14,15
K82      EQU   *
         LA    15,22
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@IOCHK)
         BALR  14,15
K83      EQU   *
B7       EQU   P1
L7       DS    0H
         LA    9,Q1-0(10)
         LA    1,80(,13)
         L     15,=V(P7@DONE)
         BALR  14,15
K84      EQU   *
         L     13,4(,13)
         LM    14,12,12(13)
         SLR   15,15
         BCR   15,14
Q1       EQU   2968
         LTORG
R1       EQU   *
         DROP  12,11
PASLINE  CSECT
         DC    A(K5),F'4',A(K6),F'4',A(K9),F'6',A(K10),F'6',A(K11),F'6'
         DC    A(K12),F'6',A(K14),F'7',A(K15),F'7',A(K16),F'8'
         DC    A(K17),F'9',A(K19),F'10',A(K20),F'10',A(K21),F'10'
         DC    A(K22),F'10',A(K23),F'10',A(K25),F'11',A(K26),F'11'
         DC    A(K27),F'11',A(K28),F'11',A(K30),F'12',A(K31),F'12'
         DC    A(K32),F'12',A(K33),F'12',A(K34),F'12',A(K35),F'12'
         DC    A(K37),F'13',A(K38),F'13',A(K39),F'13',A(K40),F'13'
         DC    A(K41),F'14',A(K42),F'14',A(K43),F'14',A(K44),F'14'
         DC    A(K46),F'15',A(K47),F'15',A(K48),F'15',A(K49),F'15'
         DC    A(K50),F'15',A(K52),F'16',A(K53),F'16',A(K54),F'16'
         DC    A(K55),F'16',A(K57),F'17',A(K58),F'17',A(K59),F'17'
         DC    A(K60),F'17',A(K61),F'18',A(K62),F'18',A(K64),F'19'
         DC    A(K65),F'19',A(K66),F'19',A(K68),F'20',A(K69),F'20'
         DC    A(K70),F'20',A(K71),F'20',A(K72),F'20',A(K73),F'20'
         DC    A(K74),F'20',A(K75),F'20',A(K76),F'20',A(K77),F'20'
         DC    A(K79),F'21',A(K80),F'21',A(K81),F'21',A(K82),F'21'
         DC    A(K83),F'21',A(K84),F'22'
         DC    A(0)
PASDATA  CSECT
G8       DC    X'A2A38199A300'
G13      DC    X'E3D7C1E2C7D54BC4C1E300'
G18      DC    X'9489A2A28995874000'
G24      DC    X'E3D7C1E2C7C94BC4C1E300'
G29      DC    X'8699969440A38885408689938500'
G36      DC    X'E3D7C1E2C7C94BC4C1E300'
G45      DC    X'998581844000'
G51      DC    X'E3D7C1E2C7D64BC4C1E300'
G56      DC    X'A39640A38885408689938500'
G63      DS    0F
         DC    XL1'00'
G67      DC    X'E3D7C1E2C7D64BC4C1E300'
G78      DC    X'96A4A340888593844000'
PASRTAB  DC    F'1'
         DC    A(P1,R1),AL1(16)
         DC    X'A3888540948189954097999687998194'
         DC    X'404040404040404040404040404040'
PASGLOB  CSECT
G2       DS    0D
         DS    256X
G3       DS    0D
         DS    340X
G4       DS    0D
         DS    4X
GLOBSIZE EQU   *-PASGLOB
         END   P7@GO
* pasc370: 0 errors
