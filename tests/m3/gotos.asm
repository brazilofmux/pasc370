* pasc370: ISO 7185 Pascal for S/370
PASCODE  CSECT
         ENTRY P7@GO
PASGLOB  CSECT
CSAVE    DS    32D
         ENTRY P7@INPUT,P7@OUTPT
P7@INPUT DS    88X
P7@OUTPT DS    88X
PASLINE  CSECT
PASLTAB  DS    0F
PASCODE  CSECT
P7@GO    DS    0H
         USING *,15
         L     15,=V(@@CRT0)
         BR    15
         LTORG
         DROP  15
* dive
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
         DC    AL1(25),AL3(11)
         L     2,432(,13)
         A     2,=F'1'
         BC    14,L7
         L     15,152(,13)
         BALR  14,15
         DC    AL1(19),AL3(12)
L7       DS    0H
         ST    2,432(,13)
         L     2,3072(,10)
         L     1,3048(,10)
         L     3,3072(,1)
         CR    2,3
         LA    2,1
         BC    8,*+6
         SLR   2,2
         LTR   2,2
         BC    8,L8
         L     2,3072(,10)
         L     1,3048(,10)
         ST    2,2964(,1)
         L     1,3048(,10)
         LA    15,Q3-0(1)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@FGOTO)
         BALR  14,15
K9       EQU   *
         L     1,3048(,10)
         L     15,=A(B4)
         L     14,=A(L4)
         LR    10,1
         LR    12,15
         LA    11,2048(,12)
         LA    11,2048(,11)
         LA    9,Q3-0(10)
         BCR   15,14
L8       DS    0H
         L     2,3072(,10)
         LA    3,20
         CR    2,3
         LA    2,1
         BC    2,*+6
         SLR   2,2
         LTR   2,2
         BC    8,L10
         L     1,3048(,10)
         LA    15,Q3-0(1)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@FGOTO)
         BALR  14,15
K11      EQU   *
         L     1,3048(,10)
         L     15,=A(B5)
         L     14,=A(L5)
         LR    10,1
         LR    12,15
         LA    11,2048(,12)
         LA    11,2048(,11)
         LA    9,Q3-0(10)
         BCR   15,14
L10      DS    0H
         L     2,3072(,10)
         A     2,=F'3'
         BC    14,L12
         L     15,152(,13)
         BALR  14,15
         DC    AL1(19),AL3(15)
L12      DS    0H
         S     9,=F'4'
         ST    2,0(,9)
         L     1,3048(,10)
         LR    0,1
         L     15,=A(P6)
         BALR  14,15
K13      EQU   *
         LA    9,4(,9)
         LA    9,3072(,10)
         LM    10,14,3052(10)
         BCR   15,14
Q6       EQU   2968
         LTORG
R6       EQU   *
         DROP  12,11
* search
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
         DC    AL1(25),AL3(17)
         L     2,=F'-1'
         ST    2,2964(,10)
         SLR   2,2
         ST    2,432(,13)
         SLR   2,2
         S     9,=F'4'
         ST    2,0(,9)
         LR    0,10
         L     15,=A(P6)
         BALR  14,15
K14      EQU   *
         LA    9,4(,9)
         LA    2,10
         L     15,=A(G15)
         ST    15,80(,13)
         LA    15,10
         ST    15,84(,13)
         ST    2,88(,13)
         LA    15,344(,13)
         ST    15,92(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRS)
         BALR  14,15
K16      EQU   *
         LA    15,344(,13)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
K17      EQU   *
B4       EQU   P3
L4       DS    0H
         LA    9,Q3-0(10)
         LA    2,6
         L     15,=A(G18)
         ST    15,80(,13)
         LA    15,6
         ST    15,84(,13)
         ST    2,88(,13)
         LA    15,344(,13)
         ST    15,92(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRS)
         BALR  14,15
K19      EQU   *
         L     2,2964(,10)
         LA    3,1
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
         BALR  14,15
K20      EQU   *
         LA    2,10
         L     15,=A(G21)
         ST    15,80(,13)
         LA    15,10
         ST    15,84(,13)
         ST    2,88(,13)
         LA    15,344(,13)
         ST    15,92(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRS)
         BALR  14,15
K22      EQU   *
         L     2,432(,13)
         LA    3,1
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
         BALR  14,15
K23      EQU   *
         LA    15,344(,13)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
K24      EQU   *
         BC    15,L5
B5       EQU   P3
L5       DS    0H
         LA    9,Q3-0(10)
         L     2,2964(,10)
         SLR   3,3
         CR    2,3
         LA    2,1
         BC    4,*+6
         SLR   2,2
         LTR   2,2
         BC    8,L25
         LA    2,16
         L     15,=A(G26)
         ST    15,80(,13)
         LA    15,16
         ST    15,84(,13)
         ST    2,88(,13)
         LA    15,344(,13)
         ST    15,92(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRS)
         BALR  14,15
K27      EQU   *
         L     2,432(,13)
         LA    3,1
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
         BALR  14,15
K28      EQU   *
         LA    15,344(,13)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
K29      EQU   *
L25      DS    0H
         LA    9,3072(,10)
         LM    10,14,3052(10)
         BCR   15,14
Q3       EQU   2960
         LTORG
R3       EQU   *
         DROP  12,11
* g
P32      DS    0H
         LR    1,10
         LR    10,9
         S     10,144(,13)
         STM   11,14,3056(10)
         ST    1,3052(,10)
         ST    0,3048(,10)
         LR    12,15
         LA    11,2048(,12)
         LA    11,2048(,11)
         USING P32,12,11
         LA    9,Q32-0(10)
         C     9,148(,13)
         BC    10,*+14
         L     15,152(,13)
         BALR  14,15
         DC    AL1(25),AL3(30)
         L     2,3072(,10)
         LA    3,5
         CR    2,3
         LA    2,1
         BC    2,*+6
         SLR   2,2
         LTR   2,2
         BC    8,L33
         L     1,3048(,10)
         LA    15,Q30-0(1)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@FGOTO)
         BALR  14,15
K34      EQU   *
         L     1,3048(,10)
         L     15,=A(B31)
         L     14,=A(L31)
         LR    10,1
         LR    12,15
         LA    11,2048(,12)
         LA    11,2048(,11)
         LA    9,Q30-0(10)
         BCR   15,14
L33      DS    0H
         L     2,3072(,10)
         LA    3,2
         LR    1,2
         MR    0,3
         SLDA  0,32
         BC    14,L35
         L     15,152(,13)
         BALR  14,15
         DC    AL1(19),AL3(32)
L35      DS    0H
         LR    2,0
         ST    2,3040(,10)
         L     15,3040(,10)
         LA    9,3072(,10)
         LM    10,14,3052(10)
         BCR   15,14
Q32      EQU   2968
         LTORG
R32      EQU   *
         DROP  12,11
* f
P30      DS    0H
         LR    1,10
         LR    10,9
         S     10,144(,13)
         STM   11,14,3056(10)
         ST    1,3052(,10)
         ST    0,3048(,10)
         LR    12,15
         LA    11,2048(,12)
         LA    11,2048(,11)
         USING P30,12,11
         LA    9,Q30-0(10)
         C     9,148(,13)
         BC    10,*+14
         L     15,152(,13)
         BALR  14,15
         DC    AL1(25),AL3(34)
         SLR   2,2
         ST    2,3040(,10)
         L     2,3072(,10)
         S     9,=F'4'
         ST    2,0(,9)
         LR    0,10
         L     15,=A(P32)
         BALR  14,15
K36      EQU   *
         LA    9,4(,9)
         LR    2,15
         LA    3,129
         L     15,=A(G37)
         CL    3,=F'255'
         BC    2,L38
         LR    1,3
         SRL   1,3
         SLR   0,0
         IC    0,0(1,15)
         LR    14,3
         N     14,=F'7'
         SLL   0,24(14)
         SRL   0,31
         BC    15,L39
L38      DS    0H
         SLR   0,0
L39      DS    0H
         LR    3,0
         LR    1,2
         MR    0,3
         SLDA  0,32
         BC    14,L40
         L     15,152(,13)
         BALR  14,15
         DC    AL1(19),AL3(36)
L40      DS    0H
         LR    2,0
         LA    3,100
         AR    3,2
         BC    14,L41
         L     15,152(,13)
         BALR  14,15
         DC    AL1(19),AL3(36)
L41      DS    0H
         LR    2,3
         ST    2,3040(,10)
B31      EQU   P30
L31      DS    0H
         LA    9,Q30-0(10)
         L     15,3040(,10)
         LA    9,3072(,10)
         LM    10,14,3052(10)
         BCR   15,14
Q30      EQU   2968
         LTORG
R30      EQU   *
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
         ST    15,88(,13)
         LA    15,344(,13)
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
K42      EQU   *
         LR    9,15
         LR    10,9
         S     10,144(,13)
         LA    9,Q1-0(10)
         LA    2,9
         S     9,=F'4'
         ST    2,0(,9)
         LR    0,10
         L     15,=A(P3)
         BALR  14,15
K43      EQU   *
         LA    9,4(,9)
         LA    2,10
         S     9,=F'4'
         ST    2,0(,9)
         LR    0,10
         L     15,=A(P3)
         BALR  14,15
K44      EQU   *
         LA    9,4(,9)
         LA    2,2
         S     9,=F'4'
         ST    2,0(,9)
         LR    0,10
         L     15,=A(P30)
         BALR  14,15
K45      EQU   *
         LA    9,4(,9)
         LR    2,15
         LA    3,1
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
         BALR  14,15
K46      EQU   *
         LA    2,64
         LA    3,1
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRC)
         BALR  14,15
K47      EQU   *
         LA    2,7
         S     9,=F'4'
         ST    2,0(,9)
         LR    0,10
         L     15,=A(P30)
         BALR  14,15
K48      EQU   *
         LA    9,4(,9)
         LR    2,15
         LA    3,1
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
         BALR  14,15
K49      EQU   *
         LA    15,344(,13)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
K50      EQU   *
         LA    1,80(,13)
         L     15,=V(P7@DONE)
         BALR  14,15
K51      EQU   *
         L     13,4(,13)
         LM    14,12,12(13)
         SLR   15,15
         BCR   15,14
Q1       EQU   2968
         LTORG
R1       EQU   *
         DROP  12,11
PASLINE  CSECT
         DC    A(K9),F'13',A(K11),F'14',A(K13),F'15',A(K14),F'20'
         DC    A(K16),F'21',A(K17),F'21',A(K19),F'22',A(K20),F'22'
         DC    A(K22),F'22',A(K23),F'22',A(K24),F'22',A(K27),F'24'
         DC    A(K28),F'24',A(K29),F'24',A(K34),F'31',A(K36),F'36'
         DC    A(K42),F'38',A(K43),F'41',A(K44),F'42',A(K45),F'43'
         DC    A(K46),F'43',A(K47),F'43',A(K48),F'43',A(K49),F'43'
         DC    A(K50),F'43',A(K51),F'44'
         DC    A(0)
PASDATA  CSECT
G15      DC    X'9585A585994088859985'
G18      DC    X'8696A4958440'
G21      DC    X'4081A340848597A38840'
G26      DC    X'9596A3408696A49584408186A3859940'
G37      DC    X'00000000000000000000000000000000'
         DC    X'60000000000000000000000000000000'
PASRTAB  DC    F'5'
         DC    A(P6,R6),AL1(1)
         DC    X'C7404040404040404040404040404040'
         DC    X'404040404040404040404040404040'
         DC    A(P3,R3),AL1(6)
         DC    X'E2C5C1D9C3C840404040404040404040'
         DC    X'404040404040404040404040404040'
         DC    A(P32,R32),AL1(1)
         DC    X'C7404040404040404040404040404040'
         DC    X'404040404040404040404040404040'
         DC    A(P30,R30),AL1(1)
         DC    X'C6404040404040404040404040404040'
         DC    X'404040404040404040404040404040'
         DC    A(P1,R1),AL1(16)
         DC    X'A3888540948189954097999687998194'
         DC    X'404040404040404040404040404040'
PASGLOB  CSECT
G2       DS    0D
         DS    4X
GLOBSIZE EQU   *-PASGLOB
         END   P7@GO
* pasc370: 0 errors
