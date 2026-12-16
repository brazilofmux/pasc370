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
* f
P7       DS    0H
         LR    1,10
         LR    10,9
         S     10,144(,13)
         STM   11,14,3056(10)
         ST    1,3052(,10)
         ST    0,3048(,10)
         LR    12,15
         LA    11,2048(,12)
         LA    11,2048(,11)
         USING P7,12,11
         LA    9,Q7-0(10)
         CL    9,148(,13)
         BC    10,*+14
         L     15,152(,13)
         BALR  14,15
         DC    AL1(25),AL3(8)
         LH    2,3074(,10)
         LA    3,100
         CR    2,3
         LA    2,1
         BC    2,*+6
         SLR   2,2
         LTR   2,2
         BC    8,L9
         LA    2,1
         STH   2,3040(,10)
L9       DS    0H
B8       EQU   P7
L8       DS    0H
         LA    9,Q7-0(10)
         LH    15,3040(,10)
         LA    9,3072(,10)
         LM    10,14,3052(10)
         BCR   15,14
Q7       EQU   2968
         LTORG
R7       EQU   *
         DROP  12,11
* p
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
         DC    AL1(25),AL3(13)
         LA    2,1
         LA    3,3
         S     9,=F'4'
         ST    3,0(,9)
         LR    15,2
         LR    14,3
         CR    2,3
         BC    2,L12
         LR    1,15
         A     1,=F'32768'
         CL    1,=F'65535'
         BC    13,L14
         L     15,152(,13)
         BALR  14,15
         DC    AL1(5),AL3(14)
L14      DS    0H
         LR    1,14
         A     1,=F'32768'
         CL    1,=F'65535'
         BC    13,L15
         L     15,152(,13)
         BALR  14,15
         DC    AL1(5),AL3(14)
L15      DS    0H
         STH   15,952(,13)
L13      DS    0H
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
K17      EQU   *
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@TEND)
         BALR  14,15
K18      EQU   *
         LA    15,14
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@IOCHK)
         BALR  14,15
K19      EQU   *
L16      DS    0H
         LH    15,952(,13)
         C     15,0(,9)
         BC    8,L12
         A     15,=F'1'
         STH   15,952(,13)
         BC    15,L13
L12      DS    0H
         LA    9,4(,9)
         LA    2,3
         LA    3,1
         S     9,=F'4'
         ST    3,0(,9)
         LR    15,2
         LR    14,3
         CR    2,3
         BC    4,L20
         LR    1,15
         A     1,=F'32768'
         CL    1,=F'65535'
         BC    13,L22
         L     15,152(,13)
         BALR  14,15
         DC    AL1(5),AL3(15)
L22      DS    0H
         LR    1,14
         A     1,=F'32768'
         CL    1,=F'65535'
         BC    13,L23
         L     15,152(,13)
         BALR  14,15
         DC    AL1(5),AL3(15)
L23      DS    0H
         STH   15,2964(,10)
L21      DS    0H
         LH    2,2964(,10)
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
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@TEND)
         BALR  14,15
K26      EQU   *
         LA    15,16
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@IOCHK)
         BALR  14,15
K27      EQU   *
         LH    2,2964(,10)
         LA    3,2
         CR    2,3
         LA    2,1
         BC    8,*+6
         SLR   2,2
         LTR   2,2
         BC    8,L28
         LA    2,1
         STH   2,2964(,10)
L28      DS    0H
L24      DS    0H
         LH    15,2964(,10)
         C     15,0(,9)
         BC    8,L20
         BCTR  15,0
         STH   15,2964(,10)
         BC    15,L21
L20      DS    0H
         LA    9,4(,9)
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
K29      EQU   *
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@TEND)
         BALR  14,15
K30      EQU   *
         LA    15,19
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@IOCHK)
         BALR  14,15
K31      EQU   *
B11      EQU   P10
L11      DS    0H
         LA    9,Q10-0(10)
         LA    9,3072(,10)
         LM    10,14,3052(10)
         BCR   15,14
Q10      EQU   2960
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
K32      EQU   *
         LR    9,15
         LR    10,9
         S     10,144(,13)
         LA    9,Q1-0(10)
         LA    15,1
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@MODE)
         BALR  14,15
K33      EQU   *
         SLR   2,2
         STH   2,944(,13)
B3       EQU   P1
L3       DS    0H
         LA    9,Q1-0(10)
         LH    2,944(,13)
         A     2,=F'1'
         SLL   2,16
         SRA   2,16
         STH   2,944(,13)
         LH    2,944(,13)
         LA    3,3
         CR    2,3
         LA    2,1
         BC    4,*+6
         SLR   2,2
         LTR   2,2
         BC    8,L35
         BC    15,L3
L35      DS    0H
         LH    2,944(,13)
         LA    3,3
         CR    2,3
         LA    2,1
         BC    8,*+6
         SLR   2,2
         LTR   2,2
         BC    8,L36
         BC    15,L2
L36      DS    0H
         LA    2,11
         L     15,=A(G37)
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
         LA    15,27
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@IOCHK)
         BALR  14,15
K41      EQU   *
B2       EQU   P1
L2       DS    0H
         LA    9,Q1-0(10)
         LH    2,944(,13)
         SLR   3,3
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
         BALR  14,15
K42      EQU   *
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
K43      EQU   *
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@TEND)
         BALR  14,15
K44      EQU   *
         LA    15,29
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@IOCHK)
         BALR  14,15
K45      EQU   *
         LR    0,10
         L     15,=A(P10)
         BALR  14,15
K46      EQU   *
         LA    2,1
         LA    3,10
         S     9,=F'4'
         ST    3,0(,9)
         LR    15,2
         LR    14,3
         CR    2,3
         BC    2,L47
         LR    1,15
         A     1,=F'32768'
         CL    1,=F'65535'
         BC    13,L49
         L     15,152(,13)
         BALR  14,15
         DC    AL1(5),AL3(31)
L49      DS    0H
         LR    1,14
         A     1,=F'32768'
         CL    1,=F'65535'
         BC    13,L50
         L     15,152(,13)
         BALR  14,15
         DC    AL1(5),AL3(31)
L50      DS    0H
         STH   15,944(,13)
L48      DS    0H
         LH    2,944(,13)
         SLR   3,3
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
         BALR  14,15
K52      EQU   *
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@TEND)
         BALR  14,15
K53      EQU   *
         LA    15,31
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@IOCHK)
         BALR  14,15
K54      EQU   *
         LH    2,944(,13)
         LA    3,4
         CR    2,3
         LA    2,1
         BC    8,*+6
         SLR   2,2
         LTR   2,2
         BC    8,L55
         LA    2,9
         STH   2,944(,13)
L55      DS    0H
L51      DS    0H
         LH    15,944(,13)
         C     15,0(,9)
         BC    8,L47
         A     15,=F'1'
         STH   15,944(,13)
         BC    15,L48
L47      DS    0H
         LA    9,4(,9)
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
         LA    15,32
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@IOCHK)
         BALR  14,15
K58      EQU   *
         BC    15,L4
         LA    2,7
         L     15,=A(G59)
         ST    15,80(,13)
         LA    15,7
         ST    15,84(,13)
         ST    2,88(,13)
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,92(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRS)
         BALR  14,15
K60      EQU   *
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
K61      EQU   *
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@TEND)
         BALR  14,15
K62      EQU   *
         LA    15,34
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@IOCHK)
         BALR  14,15
K63      EQU   *
B4       EQU   P1
L4       DS    0H
         LA    9,Q1-0(10)
         LA    2,200
         S     9,=F'4'
         ST    2,0(,9)
         LR    0,10
         L     15,=A(P7)
         BALR  14,15
K64      EQU   *
         LA    9,4(,9)
         LR    2,15
         LA    3,1
         CR    2,3
         LA    2,1
         BC    8,*+6
         SLR   2,2
         LTR   2,2
         BC    8,L65
         LA    2,134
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
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
K67      EQU   *
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@TEND)
         BALR  14,15
K68      EQU   *
         LA    15,36
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@IOCHK)
         BALR  14,15
K69      EQU   *
L65      DS    0H
B34      EQU   P1
L34      DS    0H
         LA    9,Q1-0(10)
         LA    1,80(,13)
         L     15,=V(P7@DONE)
         BALR  14,15
K70      EQU   *
         L     13,4(,13)
         LM    14,12,12(13)
         SLR   15,15
         BCR   15,14
Q1       EQU   2968
         LTORG
R1       EQU   *
         DROP  12,11
PASLINE  CSECT
         DC    A(K17),F'14',A(K18),F'14',A(K19),F'14',A(K25),F'16'
         DC    A(K26),F'16',A(K27),F'16',A(K29),F'19',A(K30),F'19'
         DC    A(K31),F'19',A(K32),F'20',A(K33),F'20',A(K38),F'27'
         DC    A(K39),F'27',A(K40),F'27',A(K41),F'27',A(K42),F'29'
         DC    A(K43),F'29',A(K44),F'29',A(K45),F'29',A(K46),F'30'
         DC    A(K52),F'31',A(K53),F'31',A(K54),F'31',A(K56),F'32'
         DC    A(K57),F'32',A(K58),F'32',A(K60),F'34',A(K61),F'34'
         DC    A(K62),F'34',A(K63),F'34',A(K64),F'36',A(K66),F'36'
         DC    A(K67),F'36',A(K68),F'36',A(K69),F'36',A(K70),F'37'
         DC    A(0)
PASDATA  CSECT
G37      DC    X'9596A3409985818388858400'
G59      DC    X'A292899797858400'
PASRTAB  DC    F'3'
         DC    A(P7,R7),AL1(1)
         DC    X'C6404040404040404040404040404040'
         DC    X'404040404040404040404040404040'
         DC    A(P10,R10),AL1(1)
         DC    X'D7404040404040404040404040404040'
         DC    X'404040404040404040404040404040'
         DC    A(P1,R1),AL1(16)
         DC    X'A3888540948189954097999687998194'
         DC    X'404040404040404040404040404040'
PASGLOB  CSECT
G5       DS    0D
         DS    4X
G6       DS    0D
         DS    4X
GLOBSIZE EQU   *-PASGLOB
         END   P7@GO
* pasc370: 0 errors
