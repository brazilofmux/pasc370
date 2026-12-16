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
         LA    3,4
         S     9,=F'4'
         ST    3,0(,9)
         LR    15,2
         LR    14,3
         CR    2,3
         BC    2,L9
         STH   15,952(,13)
L10      DS    0H
         LH    2,952(,13)
         C     2,=F'1'
         BC    8,L13
         BC    15,L14
L13      DS    0H
         LA    3,3
         L     15,=A(G15)
         ST    15,80(,13)
         LA    15,3
         ST    15,84(,13)
         ST    3,88(,13)
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,92(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRS)
         BALR  14,15
K16      EQU   *
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
K17      EQU   *
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@TEND)
         BALR  14,15
K18      EQU   *
         LA    15,8
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@IOCHK)
         BALR  14,15
K19      EQU   *
         BC    15,L12
L14      DS    0H
         C     2,=F'3'
         BC    8,L20
         BC    15,L21
L20      DS    0H
         LA    3,5
         L     15,=A(G22)
         ST    15,80(,13)
         LA    15,5
         ST    15,84(,13)
         ST    3,88(,13)
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,92(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRS)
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
         LA    15,9
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@IOCHK)
         BALR  14,15
K26      EQU   *
         BC    15,L12
L21      DS    0H
L12      DS    0H
L11      DS    0H
         LH    15,952(,13)
         C     15,0(,9)
         BC    8,L9
         A     15,=F'1'
         STH   15,952(,13)
         BC    15,L10
L9       DS    0H
         LA    9,4(,9)
         L     2,=F'-1'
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
         LA    2,1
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
         L     2,=F'-1'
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
K32      EQU   *
         LA    2,1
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
         LA    15,12
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@IOCHK)
         BALR  14,15
K36      EQU   *
         L     2,=F'-7'
         STH   2,952(,13)
         LA    2,2
         STH   2,960(,13)
         LH    2,952(,13)
         LH    3,960(,13)
         LTR   3,3
         BC    7,L37
         L     15,152(,13)
         BALR  14,15
         DC    AL1(3),AL3(14)
L37      DS    0H
         C     3,=F'-1'
         BC    7,L38
         SLR   2,2
         BC    15,L39
L38      DS    0H
         LR    0,2
         SRDA  0,32
         DR    0,3
         LR    2,0
L39      DS    0H
         SLL   2,16
         SRA   2,16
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
K41      EQU   *
         LH    2,952(,13)
         LH    3,960(,13)
         LTR   3,3
         BC    7,L42
         L     15,152(,13)
         BALR  14,15
         DC    AL1(3),AL3(14)
L42      DS    0H
         C     3,=F'-1'
         BC    7,L43
         LCR   2,2
         BC    15,L44
L43      DS    0H
         LR    0,2
         SRDA  0,32
         DR    0,3
         LR    2,1
L44      DS    0H
         SLL   2,16
         SRA   2,16
         SLR   3,3
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
         BALR  14,15
K45      EQU   *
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
K46      EQU   *
         LH    2,952(,13)
         LCR   2,2
         SLL   2,16
         SRA   2,16
         LH    3,960(,13)
         LCR   3,3
         SLL   3,16
         SRA   3,16
         LTR   3,3
         BC    7,L47
         L     15,152(,13)
         BALR  14,15
         DC    AL1(3),AL3(14)
L47      DS    0H
         C     3,=F'-1'
         BC    7,L48
         SLR   2,2
         BC    15,L49
L48      DS    0H
         LR    0,2
         SRDA  0,32
         DR    0,3
         LR    2,0
L49      DS    0H
         SLL   2,16
         SRA   2,16
         SLR   3,3
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
         BALR  14,15
K50      EQU   *
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
K51      EQU   *
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@TEND)
         BALR  14,15
K52      EQU   *
         LA    15,14
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@IOCHK)
         BALR  14,15
K53      EQU   *
         LA    2,20
         STH   2,952(,13)
         LH    2,952(,13)
         STC   2,944(,13)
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
         LA    15,18
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@IOCHK)
         BALR  14,15
K57      EQU   *
         LA    2,1
         LA    3,3
         S     9,=F'4'
         ST    3,0(,9)
         LR    15,2
         LR    14,3
         CR    2,3
         BC    2,L58
         STH   15,952(,13)
L59      DS    0H
         LH    2,952(,13)
         BCTR  2,0
         SLL   2,1
         LA    1,968(,13)
         AR    2,1
         LH    3,952(,13)
         LH    4,952(,13)
         LR    1,3
         MR    0,4
         LR    3,1
         SLL   3,16
         SRA   3,16
         STH   3,0(,2)
L60      DS    0H
         LH    15,952(,13)
         C     15,0(,9)
         BC    8,L58
         A     15,=F'1'
         STH   15,952(,13)
         BC    15,L59
L58      DS    0H
         LA    9,4(,9)
         LH    2,968(,13)
         LH    3,970(,13)
         AR    2,3
         SLL   2,16
         SRA   2,16
         LH    3,972(,13)
         AR    2,3
         SLL   2,16
         SRA   2,16
         SLR   3,3
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
         BALR  14,15
K61      EQU   *
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
K62      EQU   *
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@TEND)
         BALR  14,15
K63      EQU   *
         LA    15,20
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@IOCHK)
         BALR  14,15
K64      EQU   *
B8       EQU   P1
L8       DS    0H
         LA    9,Q1-0(10)
         LA    1,80(,13)
         L     15,=V(P7@DONE)
         BALR  14,15
K65      EQU   *
         L     13,4(,13)
         LM    14,12,12(13)
         SLR   15,15
         BCR   15,14
Q1       EQU   2968
         LTORG
R1       EQU   *
         DROP  12,11
PASLINE  CSECT
         DC    A(K6),F'3',A(K7),F'3',A(K16),F'8',A(K17),F'8'
         DC    A(K18),F'8',A(K19),F'8',A(K23),F'9',A(K24),F'9'
         DC    A(K25),F'9',A(K26),F'9',A(K27),F'12',A(K28),F'12'
         DC    A(K29),F'12',A(K30),F'12',A(K31),F'12',A(K32),F'12'
         DC    A(K33),F'12',A(K34),F'12',A(K35),F'12',A(K36),F'12'
         DC    A(K40),F'14',A(K41),F'14',A(K45),F'14',A(K46),F'14'
         DC    A(K50),F'14',A(K51),F'14',A(K52),F'14',A(K53),F'14'
         DC    A(K54),F'18',A(K55),F'18',A(K56),F'18',A(K57),F'18'
         DC    A(K61),F'20',A(K62),F'20',A(K63),F'20',A(K64),F'20'
         DC    A(K65),F'21'
         DC    A(0)
PASDATA  CSECT
G15      DC    X'96958500'
G22      DC    X'A38899858500'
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
         DS    4X
G5       DS    0D
         DS    8X
GLOBSIZE EQU   *-PASGLOB
         END   P7@GO
* pasc370: 0 errors
