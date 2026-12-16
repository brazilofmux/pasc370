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
         LA    2,1
         LA    3,8
         S     9,=F'4'
         ST    3,0(,9)
         LR    15,2
         LR    14,3
         CR    2,3
         BC    2,L9
         LR    1,15
         A     1,=F'32768'
         CL    1,=F'65535'
         BC    13,L11
         L     15,152(,13)
         BALR  14,15
         DC    AL1(5),AL3(8)
L11      DS    0H
         LR    1,14
         A     1,=F'32768'
         CL    1,=F'65535'
         BC    13,L12
         L     15,152(,13)
         BALR  14,15
         DC    AL1(5),AL3(8)
L12      DS    0H
         STH   15,1304(,13)
L10      DS    0H
         LH    2,1304(,13)
         BCTR  2,0
         LA    1,1288(,13)
         AR    2,1
         LH    3,1304(,13)
         STC   3,0(,2)
L13      DS    0H
         LH    15,1304(,13)
         C     15,0(,9)
         BC    8,L9
         A     15,=F'1'
         STH   15,1304(,13)
         BC    15,L10
L9       DS    0H
         LA    9,4(,9)
         S     9,=F'256'
         LA    15,0(,9)
         ST    15,80(,13)
         L     15,=A(G14)
         ST    15,84(,13)
         LA    15,6
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@SARR)
         BALR  14,15
K15      EQU   *
         LA    15,944(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    15,0(,9)
         ST    15,84(,13)
         LA    1,80(,13)
         L     15,=V(P7@ASGN)
         BALR  14,15
K16      EQU   *
         LA    9,256(,9)
         LA    2,1
         LA    15,944(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         ST    2,84(,13)
         SLR   15,15
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@RWRT)
         BALR  14,15
K17      EQU   *
         LA    15,9
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@IOCHK)
         BALR  14,15
K18      EQU   *
         LA    2,1288(,13)
         LA    3,8
         LA    15,944(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         ST    2,84(,13)
         ST    3,88(,13)
         SLR   15,15
         ST    15,92(,13)
         LA    1,80(,13)
         L     15,=V(P7@BLKWR)
         BALR  14,15
K19      EQU   *
         LA    15,10
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@IOCHK)
         BALR  14,15
K20      EQU   *
         LA    15,944(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@CLOSE)
         BALR  14,15
K21      EQU   *
         LA    15,10
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@IOCHK)
         BALR  14,15
K22      EQU   *
         LA    2,1
         LA    15,944(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         ST    2,84(,13)
         SLR   15,15
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@RESET)
         BALR  14,15
K23      EQU   *
         LA    15,11
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@IOCHK)
         BALR  14,15
K24      EQU   *
         LA    2,1234
         STH   2,1298(,13)
         LA    2,1288(,13)
         LA    3,5
         LA    4,1296(,13)
         LA    15,944(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         ST    2,84(,13)
         ST    3,88(,13)
         LA    15,184(,13)
         ST    15,92(,13)
         LA    1,80(,13)
         L     15,=V(P7@BLKRD)
         BALR  14,15
K25      EQU   *
         L     15,184(,13)
         STH   15,0(,4)
         LA    15,12
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@IOCHK)
         BALR  14,15
K26      EQU   *
         LH    2,1296(,13)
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
K27      EQU   *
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
K28      EQU   *
         LH    2,1298(,13)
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
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
K30      EQU   *
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@TEND)
         BALR  14,15
K31      EQU   *
         LA    15,12
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@IOCHK)
         BALR  14,15
K32      EQU   *
         LA    2,1288(,13)
         LA    3,5
         LA    4,1296(,13)
         LA    15,944(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         ST    2,84(,13)
         ST    3,88(,13)
         LA    15,184(,13)
         ST    15,92(,13)
         LA    1,80(,13)
         L     15,=V(P7@BLKRD)
         BALR  14,15
K33      EQU   *
         L     15,184(,13)
         STH   15,0(,4)
         LA    15,13
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@IOCHK)
         BALR  14,15
K34      EQU   *
         LH    2,1296(,13)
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
         LH    2,1298(,13)
         SLR   3,3
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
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
         IC    2,1288(,13)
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
K39      EQU   *
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
K40      EQU   *
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@TEND)
         BALR  14,15
K41      EQU   *
         LA    15,14
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@IOCHK)
         BALR  14,15
K42      EQU   *
         LA    15,944(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@CLOSE)
         BALR  14,15
K43      EQU   *
         LA    15,15
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@IOCHK)
         BALR  14,15
K44      EQU   *
B8       EQU   P1
L8       DS    0H
         LA    9,Q1-0(10)
         LA    1,80(,13)
         L     15,=V(P7@DONE)
         BALR  14,15
K45      EQU   *
         L     13,4(,13)
         LM    14,12,12(13)
         SLR   15,15
         BCR   15,14
Q1       EQU   2968
         LTORG
R1       EQU   *
         DROP  12,11
PASLINE  CSECT
         DC    A(K6),F'6',A(K7),F'6',A(K15),F'9',A(K16),F'9'
         DC    A(K17),F'9',A(K18),F'9',A(K19),F'10',A(K20),F'10'
         DC    A(K21),F'10',A(K22),F'10',A(K23),F'11',A(K24),F'11'
         DC    A(K25),F'12',A(K26),F'12',A(K27),F'12',A(K28),F'12'
         DC    A(K29),F'12',A(K30),F'12',A(K31),F'12',A(K32),F'12'
         DC    A(K33),F'13',A(K34),F'13',A(K35),F'14',A(K36),F'14'
         DC    A(K37),F'14',A(K38),F'14',A(K39),F'14',A(K40),F'14'
         DC    A(K41),F'14',A(K42),F'14',A(K43),F'15',A(K44),F'15'
         DC    A(K45),F'16'
         DC    A(0)
PASDATA  CSECT
G14      DC    X'C2C74BC4C1E300'
PASRTAB  DC    F'1'
         DC    A(P1,R1),AL1(16)
         DC    X'A3888540948189954097999687998194'
         DC    X'404040404040404040404040404040'
PASGLOB  CSECT
G2       DS    0D
         DS    340X
G3       DS    0D
         DS    8X
G4       DS    0D
         DS    4X
G5       DS    0D
         DS    4X
GLOBSIZE EQU   *-PASGLOB
         END   P7@GO
* pasc370: 0 errors
