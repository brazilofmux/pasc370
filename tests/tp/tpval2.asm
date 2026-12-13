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
         S     9,=F'256'
         LA    15,0(,9)
         ST    15,80(,13)
         L     15,=A(G8)
         ST    15,84(,13)
         LA    15,10
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@SARR)
         BALR  14,15
K9       EQU   *
         LA    2,944(,13)
         LA    3,952(,13)
         LA    15,0(,9)
         ST    15,80(,13)
         LA    15,184(,13)
         ST    15,84(,13)
         LA    1,80(,13)
         L     15,=V(P7@VALI)
         BALR  14,15
K10      EQU   *
         L     1,184(,13)
         STH   1,0(,3)
         ST    15,0(,2)
         LA    9,256(,9)
         L     2,944(,13)
         SLR   3,3
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
         BALR  14,15
K11      EQU   *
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
K12      EQU   *
         LH    2,952(,13)
         SLR   3,3
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
         BALR  14,15
K13      EQU   *
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
K14      EQU   *
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@TEND)
         BALR  14,15
K15      EQU   *
         LA    15,8
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@IOCHK)
         BALR  14,15
K16      EQU   *
         S     9,=F'256'
         LA    15,0(,9)
         ST    15,80(,13)
         L     15,=A(G17)
         ST    15,84(,13)
         LA    15,10
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@SARR)
         BALR  14,15
K18      EQU   *
         LA    2,944(,13)
         LA    3,952(,13)
         LA    15,0(,9)
         ST    15,80(,13)
         LA    15,184(,13)
         ST    15,84(,13)
         LA    1,80(,13)
         L     15,=V(P7@VALI)
         BALR  14,15
K19      EQU   *
         L     1,184(,13)
         STH   1,0(,3)
         ST    15,0(,2)
         LA    9,256(,9)
         L     2,944(,13)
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
K21      EQU   *
         LH    2,952(,13)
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
         LA    15,10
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
         LA    15,11
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@SARR)
         BALR  14,15
K27      EQU   *
         LA    2,944(,13)
         LA    3,952(,13)
         LA    15,0(,9)
         ST    15,80(,13)
         LA    15,184(,13)
         ST    15,84(,13)
         LA    1,80(,13)
         L     15,=V(P7@VALI)
         BALR  14,15
K28      EQU   *
         L     1,184(,13)
         STH   1,0(,3)
         ST    15,0(,2)
         LA    9,256(,9)
         L     2,944(,13)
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
         LH    2,952(,13)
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
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
K32      EQU   *
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@TEND)
         BALR  14,15
K33      EQU   *
         LA    15,12
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@IOCHK)
         BALR  14,15
K34      EQU   *
         S     9,=F'256'
         LA    15,0(,9)
         ST    15,80(,13)
         L     15,=A(G35)
         ST    15,84(,13)
         LA    15,11
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@SARR)
         BALR  14,15
K36      EQU   *
         LA    2,944(,13)
         LA    3,952(,13)
         LA    15,0(,9)
         ST    15,80(,13)
         LA    15,184(,13)
         ST    15,84(,13)
         LA    1,80(,13)
         L     15,=V(P7@VALI)
         BALR  14,15
K37      EQU   *
         L     1,184(,13)
         STH   1,0(,3)
         ST    15,0(,2)
         LA    9,256(,9)
         L     2,944(,13)
         SLR   3,3
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
         BALR  14,15
K38      EQU   *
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
K39      EQU   *
         LH    2,952(,13)
         SLR   3,3
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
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
         LA    15,14
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@IOCHK)
         BALR  14,15
K43      EQU   *
         S     9,=F'256'
         LA    15,0(,9)
         ST    15,80(,13)
         L     15,=A(G44)
         ST    15,84(,13)
         LA    15,6
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@SARR)
         BALR  14,15
K45      EQU   *
         LA    2,960(,13)
         LA    3,952(,13)
         LA    15,0(,9)
         ST    15,80(,13)
         LA    15,184(,13)
         ST    15,84(,13)
         LA    1,80(,13)
         L     15,=V(P7@VALR)
         BALR  14,15
K46      EQU   *
         L     1,184(,13)
         STH   1,0(,3)
         STD   0,0(,2)
         LA    9,256(,9)
         LD    0,960(,13)
         SLR   2,2
         LA    3,1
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
K47      EQU   *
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
K48      EQU   *
         LH    2,952(,13)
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
         LA    15,16
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@IOCHK)
         BALR  14,15
K52      EQU   *
         S     9,=F'256'
         LA    15,0(,9)
         ST    15,80(,13)
         L     15,=A(G53)
         ST    15,84(,13)
         LA    15,9
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@SARR)
         BALR  14,15
K54      EQU   *
         LA    2,944(,13)
         LA    3,952(,13)
         LA    15,0(,9)
         ST    15,80(,13)
         LA    15,184(,13)
         ST    15,84(,13)
         LA    1,80(,13)
         L     15,=V(P7@VALI)
         BALR  14,15
K55      EQU   *
         L     1,184(,13)
         STH   1,0(,3)
         ST    15,0(,2)
         LA    9,256(,9)
         L     2,944(,13)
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
         LH    2,952(,13)
         SLR   3,3
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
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
         S     9,=F'256'
         LA    15,0(,9)
         ST    15,80(,13)
         L     15,=A(G62)
         ST    15,84(,13)
         LA    15,9
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@SARR)
         BALR  14,15
K63      EQU   *
         LA    2,944(,13)
         LA    3,952(,13)
         LA    15,0(,9)
         ST    15,80(,13)
         LA    15,184(,13)
         ST    15,84(,13)
         LA    1,80(,13)
         L     15,=V(P7@VALI)
         BALR  14,15
K64      EQU   *
         L     1,184(,13)
         STH   1,0(,3)
         ST    15,0(,2)
         LA    9,256(,9)
         L     2,944(,13)
         SLR   3,3
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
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
         LH    2,952(,13)
         SLR   3,3
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
         BALR  14,15
K67      EQU   *
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
K68      EQU   *
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@TEND)
         BALR  14,15
K69      EQU   *
         LA    15,21
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@IOCHK)
         BALR  14,15
K70      EQU   *
B7       EQU   P1
L7       DS    0H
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
         DC    A(K5),F'5',A(K6),F'5',A(K9),F'7',A(K10),F'7',A(K11),F'8'
         DC    A(K12),F'8',A(K13),F'8',A(K14),F'8',A(K15),F'8'
         DC    A(K16),F'8',A(K18),F'9',A(K19),F'9',A(K20),F'10'
         DC    A(K21),F'10',A(K22),F'10',A(K23),F'10',A(K24),F'10'
         DC    A(K25),F'10',A(K27),F'11',A(K28),F'11',A(K29),F'12'
         DC    A(K30),F'12',A(K31),F'12',A(K32),F'12',A(K33),F'12'
         DC    A(K34),F'12',A(K36),F'13',A(K37),F'13',A(K38),F'14'
         DC    A(K39),F'14',A(K40),F'14',A(K41),F'14',A(K42),F'14'
         DC    A(K43),F'14',A(K45),F'15',A(K46),F'15',A(K47),F'16'
         DC    A(K48),F'16',A(K49),F'16',A(K50),F'16',A(K51),F'16'
         DC    A(K52),F'16',A(K54),F'17',A(K55),F'17',A(K56),F'18'
         DC    A(K57),F'18',A(K58),F'18',A(K59),F'18',A(K60),F'18'
         DC    A(K61),F'18',A(K63),F'19',A(K64),F'19',A(K65),F'20'
         DC    A(K66),F'20',A(K67),F'20',A(K68),F'20',A(K69),F'20'
         DC    A(K70),F'20',A(K71),F'21'
         DC    A(0)
PASDATA  CSECT
G8       DC    X'F2F1F4F7F4F8F3F6F4F700'
G17      DC    X'F2F1F4F7F4F8F3F6F4F800'
G26      DC    X'60F2F1F4F7F4F8F3F6F4F800'
G35      DC    X'60F2F1F4F7F4F8F3F6F4F900'
G44      DC    X'F185F9F9F9F900'
G53      DC    X'5BF7C6C6C6C6C6C6C600'
G62      DC    X'5BF8F0F0F0F0F0F0F000'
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
         DS    8X
GLOBSIZE EQU   *-PASGLOB
         END   P7@GO
* pasc370: 0 errors
