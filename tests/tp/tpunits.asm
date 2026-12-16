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
K14      EQU   *
         LR    9,15
         LR    10,9
         S     10,144(,13)
         LA    9,Q1-0(10)
         LA    15,1
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@MODE)
         BALR  14,15
K15      EQU   *
         L     15,=V(@BASE000)
         BALR  14,15
         L     15,=V(@HELP000)
         BALR  14,15
         L     15,=V(@MIDD000)
         BALR  14,15
         LA    2,5
         L     15,=A(G17)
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
K18      EQU   *
         L     1,=V(@BASE002)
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
K19      EQU   *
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
K20      EQU   *
         L     1,=V(@HELP001)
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
K21      EQU   *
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
K22      EQU   *
         LA    2,10
         SLR   3,3
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
         BALR  14,15
K23      EQU   *
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
K24      EQU   *
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@TEND)
         BALR  14,15
K25      EQU   *
         LA    15,10
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@IOCHK)
         BALR  14,15
K26      EQU   *
         LA    2,2
         S     9,=F'256'
         LA    15,0(,9)
         ST    15,80(,13)
         L     15,=A(G27)
         ST    15,84(,13)
         LA    15,3
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@SARR)
         BALR  14,15
K28      EQU   *
         LA    3,0(,9)
         S     9,=F'8'
         ST    2,0(,9)
         ST    3,4(,9)
         LR    0,10
         L     15,=V(@MIDD002)
         BALR  14,15
K29      EQU   *
         LA    9,8(,9)
         LA    9,256(,9)
         LA    2,1
         L     3,=V(@BASE001)
         S     9,=F'8'
         ST    2,0(,9)
         ST    3,4(,9)
         LR    0,10
         L     15,=V(@MIDD002)
         BALR  14,15
K30      EQU   *
         LA    9,8(,9)
         S     9,=F'256'
         LA    2,0(,9)
         S     9,=F'4'
         ST    2,0(,9)
         LR    0,10
         L     15,=V(@MIDD004)
         BALR  14,15
K31      EQU   *
         LA    9,4(,9)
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
K32      EQU   *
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
K33      EQU   *
         L     1,=V(@BASE002)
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
K34      EQU   *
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
K35      EQU   *
         L     1,=V(@HELP001)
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
         LA    15,13
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@IOCHK)
         BALR  14,15
K39      EQU   *
         LA    9,256(,9)
         S     9,=F'256'
         LA    2,0(,9)
         S     9,=F'4'
         ST    2,0(,9)
         LR    0,10
         L     15,=V(@MIDD003)
         BALR  14,15
K40      EQU   *
         LA    9,4(,9)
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
K41      EQU   *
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
K42      EQU   *
         S     9,=F'256'
         LA    2,0(,9)
         S     9,=F'4'
         ST    2,0(,9)
         LR    0,10
         L     15,=V(@BASE004)
         BALR  14,15
K43      EQU   *
         LA    9,4(,9)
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
         S     9,=F'256'
         LA    2,0(,9)
         S     9,=F'4'
         ST    2,0(,9)
         LR    0,10
         L     15,=V(@MIDD003)
         BALR  14,15
K46      EQU   *
         LA    9,4(,9)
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
         LA    15,14
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@IOCHK)
         BALR  14,15
K50      EQU   *
         LA    9,768(,9)
         LA    14,944(,13)
         L     1,=V(@MIDD001)
         MVC   0(14,14),0(1)
         SLR   2,2
         LA    15,945(,13)
         ST    15,80(,13)
         ST    2,84(,13)
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRT)
         BALR  14,15
K51      EQU   *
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
K52      EQU   *
         IC    2,944(,13)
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
         LA    15,16
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@IOCHK)
         BALR  14,15
K56      EQU   *
         SLR   2,2
         LA    3,2
         S     9,=F'4'
         ST    3,0(,9)
         LR    15,2
         LR    14,3
         CR    2,3
         BC    2,L57
         STC   15,960(,13)
L58      DS    0H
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
K60      EQU   *
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@TEND)
         BALR  14,15
K61      EQU   *
         LA    15,17
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@IOCHK)
         BALR  14,15
K62      EQU   *
L59      DS    0H
         IC    15,960(,13)
         N     15,=F'255'
         C     15,0(,9)
         BC    8,L57
         A     15,=F'1'
         STC   15,960(,13)
         BC    15,L58
L57      DS    0H
         LA    9,4(,9)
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
         LA    15,18
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@IOCHK)
         BALR  14,15
K65      EQU   *
         S     9,=F'256'
         LA    15,0(,9)
         ST    15,80(,13)
         L     15,=A(G66)
         ST    15,84(,13)
         LA    15,3
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@SARR)
         BALR  14,15
K67      EQU   *
         L     15,=V(@BASE001)
         ST    15,80(,13)
         LA    15,12
         ST    15,84(,13)
         LA    15,0(,9)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@SASG)
         BALR  14,15
K68      EQU   *
         LA    9,256(,9)
         S     9,=F'256'
         LA    2,0(,9)
         S     9,=F'4'
         ST    2,0(,9)
         LR    0,10
         L     15,=V(@MIDD004)
         BALR  14,15
K69      EQU   *
         LA    9,4(,9)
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
         LA    15,20
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@IOCHK)
         BALR  14,15
K73      EQU   *
         LA    9,256(,9)
B16      EQU   P1
L16      DS    0H
         LA    9,Q1-0(10)
         LA    1,80(,13)
         L     15,=V(P7@DONE)
         BALR  14,15
K74      EQU   *
         L     13,4(,13)
         LM    14,12,12(13)
         SLR   15,15
         BCR   15,14
Q1       EQU   2968
         LTORG
R1       EQU   *
         DROP  12,11
PASLINE  CSECT
         DC    A(K14),F'8',A(K15),F'8',A(K18),F'10',A(K19),F'10'
         DC    A(K20),F'10',A(K21),F'10',A(K22),F'10',A(K23),F'10'
         DC    A(K24),F'10',A(K25),F'10',A(K26),F'10',A(K28),F'11'
         DC    A(K29),F'11',A(K30),F'12',A(K31),F'13',A(K32),F'13'
         DC    A(K33),F'13',A(K34),F'13',A(K35),F'13',A(K36),F'13'
         DC    A(K37),F'13',A(K38),F'13',A(K39),F'13',A(K40),F'14'
         DC    A(K41),F'14',A(K42),F'14',A(K43),F'14',A(K44),F'14'
         DC    A(K45),F'14',A(K46),F'14',A(K47),F'14',A(K48),F'14'
         DC    A(K49),F'14',A(K50),F'14',A(K51),F'16',A(K52),F'16'
         DC    A(K53),F'16',A(K54),F'16',A(K55),F'16',A(K56),F'16'
         DC    A(K60),F'17',A(K61),F'17',A(K62),F'17',A(K63),F'18'
         DC    A(K64),F'18',A(K65),F'18',A(K67),F'19',A(K68),F'19'
         DC    A(K69),F'20',A(K70),F'20',A(K71),F'20',A(K72),F'20'
         DC    A(K73),F'20',A(K74),F'21'
         DC    A(0)
PASDATA  CSECT
G17      DC    X'948189954000'
G27      DC    X'81828300'
G66      DC    X'82A88500'
PASRTAB  DC    F'1'
         DC    A(P1,R1),AL1(16)
         DC    X'A3888540948189954097999687998194'
         DC    X'404040404040404040404040404040'
PASGLOB  CSECT
G12      DS    0D
         DS    16X
G13      DS    0D
         DS    4X
GLOBSIZE EQU   *-PASGLOB
         END   P7@GO
* pasc370: 0 errors
