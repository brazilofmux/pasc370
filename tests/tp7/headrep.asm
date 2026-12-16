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
* obj.init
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
         C     9,148(,13)
         BC    10,*+14
         L     15,152(,13)
         BALR  14,15
         DC    AL1(25),AL3(12)
         LA    15,1
         ST    15,3040(,10)
         L     2,3072(,10)
         LH    3,3078(,10)
         STH   3,0(,2)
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
* obj.show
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
         C     9,148(,13)
         BC    10,*+14
         L     15,152(,13)
         BALR  14,15
         DC    AL1(25),AL3(16)
         L     2,3076(,10)
         SLR   3,3
         LA    15,0(,2)
         ST    15,80(,13)
         ST    3,84(,13)
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRT)
         BALR  14,15
K9       EQU   *
         L     2,3072(,10)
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
K10      EQU   *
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
K11      EQU   *
         L     2,3080(,10)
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
K12      EQU   *
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
K13      EQU   *
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@TEND)
         BALR  14,15
K14      EQU   *
         LA    15,17
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@IOCHK)
         BALR  14,15
K15      EQU   *
B8       EQU   P3
L8       DS    0H
         LA    9,Q3-0(10)
         LA    9,3072(,10)
         LM    10,14,3052(10)
         BCR   15,14
Q3       EQU   2968
         LTORG
R3       EQU   *
         DROP  12,11
* sum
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
         C     9,148(,13)
         BC    10,*+14
         L     15,152(,13)
         BALR  14,15
         DC    AL1(25),AL3(22)
         IC    2,3087(,10)
         N     2,=F'255'
         STH   2,2960(,10)
         SLR   2,2
         L     3,3072(,10)
         L     3,3080(,10)
         SLL   3,16
         SRA   3,16
         S     9,=F'4'
         ST    3,0(,9)
         LR    15,2
         LR    14,3
         CR    2,3
         BC    2,L17
         STH   15,2964(,10)
L18      DS    0H
         LH    2,2960(,10)
         L     3,3072(,10)
         LH    4,2964(,10)
         L     1,3076(,10)
         SR    4,1
         L     15,3080(,10)
         SR    15,1
         CLR   4,15
         BC    12,L20
         L     15,152(,13)
         BALR  14,15
         DC    AL1(4),AL3(24)
L20      DS    0H
         SLL   4,1
         AR    3,4
         LH    3,0(,3)
         AR    2,3
         SLL   2,16
         SRA   2,16
         STH   2,2960(,10)
L19      DS    0H
         LH    15,2964(,10)
         C     15,0(,9)
         BC    8,L17
         A     15,=F'1'
         STH   15,2964(,10)
         BC    15,L18
L17      DS    0H
         LA    9,4(,9)
         LH    2,2960(,10)
         STH   2,3040(,10)
B16      EQU   P5
L16      DS    0H
         LA    9,Q5-0(10)
         LH    15,3040(,10)
         LA    9,3072(,10)
         LM    10,14,3052(10)
         BCR   15,14
Q5       EQU   2960
         LTORG
R5       EQU   *
         DROP  12,11
* fill
P6       DS    0H
         LR    1,10
         LR    10,9
         S     10,144(,13)
         STM   11,14,3056(10)
         ST    1,3052(,10)
         ST    0,3048(,10)
         LR    12,15
         LA    11,2048(,12)
         LA    11,2048(,11)
         USING P6,12,11
         LA    9,Q6-0(10)
         C     9,148(,13)
         BC    10,*+14
         L     15,152(,13)
         BALR  14,15
         DC    AL1(25),AL3(30)
         SLR   2,2
         L     3,3072(,10)
         L     3,3080(,10)
         SLL   3,16
         SRA   3,16
         S     9,=F'4'
         ST    3,0(,9)
         LR    15,2
         LR    14,3
         CR    2,3
         BC    2,L22
         STH   15,2964(,10)
L23      DS    0H
         L     2,3072(,10)
         LH    3,2964(,10)
         L     1,3076(,10)
         SR    3,1
         L     15,3080(,10)
         SR    15,1
         CLR   3,15
         BC    12,L25
         L     15,152(,13)
         BALR  14,15
         DC    AL1(4),AL3(31)
L25      DS    0H
         AR    2,3
         IC    3,3087(,10)
         N     3,=F'255'
         STC   3,0(,2)
L24      DS    0H
         LH    15,2964(,10)
         C     15,0(,9)
         BC    8,L22
         A     15,=F'1'
         STH   15,2964(,10)
         BC    15,L23
L22      DS    0H
         LA    9,4(,9)
B21      EQU   P6
L21      DS    0H
         LA    9,Q6-0(10)
         LA    9,3072(,10)
         LM    10,14,3052(10)
         BCR   15,14
Q6       EQU   2960
         LTORG
R6       EQU   *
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
K29      EQU   *
         LR    9,15
         LR    10,9
         S     10,144(,13)
         LA    9,Q1-0(10)
         LA    15,1
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@MODE)
         BALR  14,15
K30      EQU   *
         LA    2,1
         STH   2,944(,13)
         LA    2,2
         STH   2,946(,13)
         LA    2,3
         STH   2,948(,13)
         LA    2,944(,13)
         SLR   3,3
         LA    4,2
         LA    5,200
         S     9,=F'16'
         ST    2,0(,9)
         ST    3,4(,9)
         ST    4,8(,9)
         ST    5,12(,9)
         LR    0,10
         L     15,=A(P5)
         BALR  14,15
K32      EQU   *
         LA    9,16(,9)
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
K33      EQU   *
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
K34      EQU   *
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@TEND)
         BALR  14,15
K35      EQU   *
         LA    15,39
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@IOCHK)
         BALR  14,15
K36      EQU   *
         LA    2,952(,13)
         SLR   3,3
         LA    4,3
         LA    5,167
         S     9,=F'16'
         ST    2,0(,9)
         ST    3,4(,9)
         ST    4,8(,9)
         ST    5,12(,9)
         LR    0,10
         L     15,=A(P6)
         BALR  14,15
K37      EQU   *
         LA    9,16(,9)
         IC    2,952(,13)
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
K38      EQU   *
         IC    2,955(,13)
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
         LA    15,41
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@IOCHK)
         BALR  14,15
K42      EQU   *
         LA    2,960(,13)
         S     9,=F'8'
         ST    2,0(,9)
         L     2,0(,9)
         L     3,=A(G4)
         ST    3,2(,2)
         L     2,0(,9)
         LA    3,5
         S     9,=F'8'
         ST    2,0(,9)
         ST    3,4(,9)
         LR    0,10
         L     15,=A(P2)
         BALR  14,15
K43      EQU   *
         LA    9,8(,9)
         LR    2,15
         LA    9,8(,9)
         LA    2,960(,13)
         S     9,=F'8'
         ST    2,0(,9)
         L     2,0(,9)
         S     9,=F'256'
         LA    15,0(,9)
         ST    15,80(,13)
         L     15,=A(G44)
         ST    15,84(,13)
         LA    15,4
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@SARR)
         BALR  14,15
K45      EQU   *
         LA    3,0(,9)
         LA    4,946(,13)
         S     9,=F'12'
         ST    2,0(,9)
         ST    3,4(,9)
         ST    4,8(,9)
         LR    0,10
         L     15,=A(P3)
         BALR  14,15
K46      EQU   *
         LA    9,12(,9)
         LA    9,256(,9)
         LA    9,8(,9)
B31      EQU   P1
L31      DS    0H
         LA    9,Q1-0(10)
         LA    1,80(,13)
         L     15,=V(P7@DONE)
         BALR  14,15
K47      EQU   *
         L     13,4(,13)
         LM    14,12,12(13)
         SLR   15,15
         BCR   15,14
Q1       EQU   2968
         LTORG
R1       EQU   *
         DROP  12,11
PASLINE  CSECT
         DC    A(K9),F'17',A(K10),F'17',A(K11),F'17',A(K12),F'17'
         DC    A(K13),F'17',A(K14),F'17',A(K15),F'17',A(K29),F'36'
         DC    A(K30),F'36',A(K32),F'39',A(K33),F'39',A(K34),F'39'
         DC    A(K35),F'39',A(K36),F'39',A(K37),F'40',A(K38),F'41'
         DC    A(K39),F'41',A(K40),F'41',A(K41),F'41',A(K42),F'41'
         DC    A(K43),F'42',A(K45),F'43',A(K46),F'43',A(K47),F'44'
         DC    A(0)
PASDATA  CSECT
G4 DS    0F
         DC    F'6',F'-6'
G44      DC    X'95407E4000'
PASRTAB  DC    F'5'
         DC    A(P2,R2),AL1(8)
         DC    X'D6C2D14BC9D5C9E34040404040404040'
         DC    X'404040404040404040404040404040'
         DC    A(P3,R3),AL1(8)
         DC    X'D6C2D14BE2C8D6E64040404040404040'
         DC    X'404040404040404040404040404040'
         DC    A(P5,R5),AL1(3)
         DC    X'E2E4D440404040404040404040404040'
         DC    X'404040404040404040404040404040'
         DC    A(P6,R6),AL1(4)
         DC    X'C6C9D3D3404040404040404040404040'
         DC    X'404040404040404040404040404040'
         DC    A(P1,R1),AL1(16)
         DC    X'A3888540948189954097999687998194'
         DC    X'404040404040404040404040404040'
PASGLOB  CSECT
G26      DS    0D
         DS    8X
G27      DS    0D
         DS    4X
G28      DS    0D
         DS    8X
GLOBSIZE EQU   *-PASGLOB
         END   P7@GO
* pasc370: 0 errors
