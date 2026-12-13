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
* loc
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
         CL    9,148(,13)
         BC    10,*+14
         L     15,152(,13)
         BALR  14,15
         DC    AL1(25),AL3(7)
         LH    2,3074(,10)
         LA    3,1
         CR    2,3
         LA    2,1
         BC    8,*+6
         SLR   2,2
         LTR   2,2
         BC    8,L8
         LA    2,944(,13)
         ST    2,3040(,10)
         BC    15,L9
L8       DS    0H
         LA    2,952(,13)
         ST    2,3040(,10)
L9       DS    0H
B7       EQU   P6
L7       DS    0H
         LA    9,Q6-0(10)
         L     15,3040(,10)
         LA    9,3072(,10)
         LM    10,14,3052(10)
         BCR   15,14
Q6       EQU   2968
         LTORG
R6       EQU   *
         DROP  12,11
* show
P10      DS    0H
         LR    1,10
         LR    10,9
         S     10,144(,13)
         STM   11,14,3056(10)
         ST    1,3052(,10)
         ST    0,3048(,10)
         LR    12,15
         LA    11,2048(,12)
         LA    11,2048(,11)
         USING P10,12,11
         LA    9,Q10-0(10)
         CL    9,148(,13)
         BC    10,*+14
         L     15,152(,13)
         BALR  14,15
         DC    AL1(25),AL3(12)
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
K12      EQU   *
         L     2,3072(,10)
         LH    2,6(,2)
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
K14      EQU   *
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@TEND)
         BALR  14,15
K15      EQU   *
         LA    15,14
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@IOCHK)
         BALR  14,15
K16      EQU   *
B11      EQU   P10
L11      DS    0H
         LA    9,Q10-0(10)
         LA    9,3072(,10)
         LM    10,14,3052(10)
         BCR   15,14
Q10      EQU   2968
         LTORG
R10      EQU   *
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
         LA    2,1
         LA    3,4
         S     9,=F'4'
         ST    3,0(,9)
         LR    15,2
         LR    14,3
         CR    2,3
         BC    2,L21
         LR    1,15
         A     1,=F'32768'
         CL    1,=F'65535'
         BC    13,L23
         L     15,152(,13)
         BALR  14,15
         DC    AL1(5),AL3(17)
L23      DS    0H
         LR    1,14
         A     1,=F'32768'
         CL    1,=F'65535'
         BC    13,L24
         L     15,152(,13)
         BALR  14,15
         DC    AL1(5),AL3(17)
L24      DS    0H
         STH   15,960(,13)
L22      DS    0H
         LH    2,960(,13)
         BCTR  2,0
         SLL   2,1
         LA    1,944(,13)
         AR    2,1
         LH    3,960(,13)
         STH   3,0(,2)
L25      DS    0H
         LH    15,960(,13)
         C     15,0(,9)
         BC    8,L21
         A     15,=F'1'
         STH   15,960(,13)
         BC    15,L22
L21      DS    0H
         LA    9,4(,9)
         LA    2,1
         S     9,=F'4'
         ST    2,0(,9)
         LR    0,10
         L     15,=A(P6)
         BALR  14,15
K26      EQU   *
         LA    9,4(,9)
         LR    2,15
         LTR   2,2
         BC    7,L27
         L     15,152(,13)
         BALR  14,15
         DC    AL1(6),AL3(18)
L27      DS    0H
         S     9,=F'4'
         ST    2,0(,9)
         LA    2,2
         S     9,=F'4'
         ST    2,0(,9)
         LR    0,10
         L     15,=A(P6)
         BALR  14,15
K28      EQU   *
         LA    9,4(,9)
         L     2,0(,9)
         LA    9,4(,9)
         LR    3,15
         LTR   3,3
         BC    7,L29
         L     15,152(,13)
         BALR  14,15
         DC    AL1(6),AL3(18)
L29      DS    0H
         LA    4,8
         ST    3,80(,13)
         ST    2,84(,13)
         ST    4,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@MOVE)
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
         LH    2,958(,13)
         SLR   3,3
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
         BALR  14,15
K32      EQU   *
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
K33      EQU   *
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@TEND)
         BALR  14,15
K34      EQU   *
         LA    15,19
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@IOCHK)
         BALR  14,15
K35      EQU   *
         LA    2,944(,13)
         ST    2,968(,13)
         L     2,968(,13)
         LTR   2,2
         BC    7,L36
         L     15,152(,13)
         BALR  14,15
         DC    AL1(6),AL3(21)
L36      DS    0H
         LA    3,8
         SLR   4,4
         ST    2,80(,13)
         ST    4,84(,13)
         ST    3,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@FILL)
         BALR  14,15
K37      EQU   *
         LH    2,946(,13)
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
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
K39      EQU   *
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@TEND)
         BALR  14,15
K40      EQU   *
         LA    15,22
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@IOCHK)
         BALR  14,15
K41      EQU   *
         LA    2,952(,13)
         LTR   2,2
         BC    7,L42
         L     15,152(,13)
         BALR  14,15
         DC    AL1(6),AL3(23)
L42      DS    0H
         LA    3,944(,13)
         LA    4,8
         ST    3,80(,13)
         ST    2,84(,13)
         ST    4,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@MOVE)
         BALR  14,15
K43      EQU   *
         LA    2,944(,13)
         S     9,=F'4'
         ST    2,0(,9)
         LR    0,10
         L     15,=A(P10)
         BALR  14,15
K44      EQU   *
         LA    9,4(,9)
         LA    2,952(,13)
         S     9,=F'4'
         ST    2,0(,9)
         LR    0,10
         L     15,=A(P10)
         BALR  14,15
K45      EQU   *
         LA    9,4(,9)
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
K46      EQU   *
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@TEND)
         BALR  14,15
K47      EQU   *
         LA    15,25
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@IOCHK)
         BALR  14,15
K48      EQU   *
B20      EQU   P1
L20      DS    0H
         LA    9,Q1-0(10)
         LA    1,80(,13)
         L     15,=V(P7@DONE)
         BALR  14,15
K49      EQU   *
         L     13,4(,13)
         LM    14,12,12(13)
         SLR   15,15
         BCR   15,14
Q1       EQU   2968
         LTORG
R1       EQU   *
         DROP  12,11
PASLINE  CSECT
         DC    A(K12),F'13',A(K13),F'13',A(K14),F'13',A(K15),F'13'
         DC    A(K16),F'13',A(K18),F'15',A(K19),F'15',A(K26),F'18'
         DC    A(K28),F'18',A(K30),F'18',A(K31),F'19',A(K32),F'19'
         DC    A(K33),F'19',A(K34),F'19',A(K35),F'19',A(K37),F'21'
         DC    A(K38),F'22',A(K39),F'22',A(K40),F'22',A(K41),F'22'
         DC    A(K43),F'23',A(K44),F'24',A(K45),F'24',A(K46),F'24'
         DC    A(K47),F'24',A(K48),F'24',A(K49),F'25'
         DC    A(0)
PASDATA  CSECT
PASRTAB  DC    F'3'
         DC    A(P6,R6),AL1(3)
         DC    X'D3D6C340404040404040404040404040'
         DC    X'404040404040404040404040404040'
         DC    A(P10,R10),AL1(4)
         DC    X'E2C8D6E6404040404040404040404040'
         DC    X'404040404040404040404040404040'
         DC    A(P1,R1),AL1(16)
         DC    X'A3888540948189954097999687998194'
         DC    X'404040404040404040404040404040'
PASGLOB  CSECT
G2       DS    0D
         DS    8X
G3       DS    0D
         DS    8X
G4       DS    0D
         DS    4X
G5       DS    0D
         DS    4X
GLOBSIZE EQU   *-PASGLOB
         END   P7@GO
* pasc370: 0 errors
