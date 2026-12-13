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
* base.name
P2       DS    0H
         LR    1,10
         LR    10,9
         S     10,144(,13)
         STM   11,14,3056(10)
         ST    1,3052(,10)
         ST    0,3048(,10)
         LR    12,15
         LA    11,2048(,12)
         LA    11,2048(,11)
         USING P2,12,11
         LA    9,Q2-0(10)
         CL    9,148(,13)
         BC    10,*+14
         L     15,152(,13)
         BALR  14,15
         DC    AL1(25),AL3(14)
         L     2,3076(,10)
         S     9,=F'256'
         LA    15,0(,9)
         ST    15,80(,13)
         L     15,=A(G8)
         ST    15,84(,13)
         LA    15,4
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@SARR)
         BALR  14,15
K9       EQU   *
         LA    15,0(,2)
         ST    15,80(,13)
         LA    15,255
         ST    15,84(,13)
         LA    15,0(,9)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@SASG)
         BALR  14,15
K10      EQU   *
         LA    9,256(,9)
B7       EQU   P2
L7       DS    0H
         LA    9,Q2-0(10)
         L     15,3040(,10)
         LA    9,3072(,10)
         LM    10,14,3052(10)
         BCR   15,14
Q2       EQU   2968
         LTORG
R2       EQU   *
         DROP  12,11
* base.twice
P3       DS    0H
         LR    1,10
         LR    10,9
         S     10,144(,13)
         STM   11,14,3056(10)
         ST    1,3052(,10)
         ST    0,3048(,10)
         LR    12,15
         LA    11,2048(,12)
         LA    11,2048(,11)
         USING P3,12,11
         LA    9,Q3-0(10)
         CL    9,148(,13)
         BC    10,*+14
         L     15,152(,13)
         BALR  14,15
         DC    AL1(25),AL3(15)
         L     2,3072(,10)
         LH    2,0(,2)
         LA    3,2
         LR    1,3
         MR    0,2
         LR    3,1
         LR    2,3
         SLL   2,16
         SRA   2,16
         STH   2,3040(,10)
B11      EQU   P3
L11      DS    0H
         LA    9,Q3-0(10)
         LH    15,3040(,10)
         LA    9,3072(,10)
         LM    10,14,3052(10)
         BCR   15,14
Q3       EQU   2968
         LTORG
R3       EQU   *
         DROP  12,11
* kid.name
P5       DS    0H
         LR    1,10
         LR    10,9
         S     10,144(,13)
         STM   11,14,3056(10)
         ST    1,3052(,10)
         ST    0,3048(,10)
         LR    12,15
         LA    11,2048(,12)
         LA    11,2048(,11)
         USING P5,12,11
         LA    9,Q5-0(10)
         CL    9,148(,13)
         BC    10,*+14
         L     15,152(,13)
         BALR  14,15
         DC    AL1(25),AL3(16)
         L     2,3076(,10)
         S     9,=F'256'
         LA    15,0(,9)
         ST    15,80(,13)
         L     15,=A(G13)
         ST    15,84(,13)
         LA    15,3
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@SARR)
         BALR  14,15
K14      EQU   *
         LA    15,0(,2)
         ST    15,80(,13)
         LA    15,255
         ST    15,84(,13)
         LA    15,0(,9)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@SASG)
         BALR  14,15
K15      EQU   *
         LA    9,256(,9)
B12      EQU   P5
L12      DS    0H
         LA    9,Q5-0(10)
         L     15,3040(,10)
         LA    9,3072(,10)
         LM    10,14,3052(10)
         BCR   15,14
Q5       EQU   2968
         LTORG
R5       EQU   *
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
K18      EQU   *
         LR    9,15
         LR    10,9
         S     10,144(,13)
         LA    9,Q1-0(10)
         LA    15,1
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@MODE)
         BALR  14,15
K19      EQU   *
         L     2,=A(G16)
         S     9,=F'8'
         ST    2,0(,9)
         L     2,0(,9)
         L     2,2(,2)
         L     2,8(,2)
         S     9,=F'8'
         ST    2,0(,9)
         S     9,=F'256'
         L     2,264(,9)
         LA    3,0(,9)
         S     9,=F'8'
         ST    2,0(,9)
         ST    3,4(,9)
         L     15,264(,9)
         LR    0,10
         BALR  14,15
K21      EQU   *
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
K22      EQU   *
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
K23      EQU   *
         L     2,=A(G16)
         S     9,=F'8'
         ST    2,0(,9)
         L     2,0(,9)
         S     9,=F'4'
         ST    2,0(,9)
         LR    0,10
         L     15,=A(P3)
         BALR  14,15
K24      EQU   *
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
K25      EQU   *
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
K26      EQU   *
         L     2,=A(G17)
         S     9,=F'8'
         ST    2,0(,9)
         L     2,0(,9)
         L     2,2(,2)
         L     2,8(,2)
         S     9,=F'8'
         ST    2,0(,9)
         S     9,=F'256'
         L     2,264(,9)
         LA    3,0(,9)
         S     9,=F'8'
         ST    2,0(,9)
         ST    3,4(,9)
         L     15,264(,9)
         LR    0,10
         BALR  14,15
K27      EQU   *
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
K28      EQU   *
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
K29      EQU   *
         L     2,=A(G17)
         S     9,=F'8'
         ST    2,0(,9)
         L     2,0(,9)
         S     9,=F'4'
         ST    2,0(,9)
         LR    0,10
         L     15,=A(P3)
         BALR  14,15
K30      EQU   *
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
         LA    15,21
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@IOCHK)
         BALR  14,15
K34      EQU   *
         LA    9,560(,9)
B20      EQU   P1
L20      DS    0H
         LA    9,Q1-0(10)
         LA    1,80(,13)
         L     15,=V(P7@DONE)
         BALR  14,15
K35      EQU   *
         L     13,4(,13)
         LM    14,12,12(13)
         SLR   15,15
         BCR   15,14
Q1       EQU   2968
         LTORG
R1       EQU   *
         DROP  12,11
PASLINE  CSECT
         DC    A(K9),F'14',A(K10),F'14',A(K14),F'16',A(K15),F'16'
         DC    A(K18),F'18',A(K19),F'18',A(K21),F'20',A(K22),F'20'
         DC    A(K23),F'20',A(K24),F'20',A(K25),F'20',A(K26),F'20'
         DC    A(K27),F'20',A(K28),F'20',A(K29),F'20',A(K30),F'20'
         DC    A(K31),F'20',A(K32),F'20',A(K33),F'20',A(K34),F'20'
         DC    A(K35),F'21'
         DC    A(0)
PASDATA  CSECT
G4 DS    0F
         DC    F'6',F'-6'
         DC    A(P2)
G6 DS    0F
         DC    F'6',F'-6'
         DC    A(P5)
G8       DC    X'8281A28500'
G13      DC    X'92898400'
G16      DS    0F
         DC    XL2'0003'
         DC    AL4(G4)
G17      DS    0F
         DC    XL2'0007'
         DC    AL4(G6)
PASRTAB  DC    F'4'
         DC    A(P2,R2),AL1(9)
         DC    X'C2C1E2C54BD5C1D4C540404040404040'
         DC    X'404040404040404040404040404040'
         DC    A(P3,R3),AL1(10)
         DC    X'C2C1E2C54BE3E6C9C3C5404040404040'
         DC    X'404040404040404040404040404040'
         DC    A(P5,R5),AL1(8)
         DC    X'D2C9C44BD5C1D4C54040404040404040'
         DC    X'404040404040404040404040404040'
         DC    A(P1,R1),AL1(16)
         DC    X'A3888540948189954097999687998194'
         DC    X'404040404040404040404040404040'
PASGLOB  CSECT
GLOBSIZE EQU   *-PASGLOB
         END   P7@GO
* pasc370: 0 errors
