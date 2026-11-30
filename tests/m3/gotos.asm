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
PASGLOB  CSECT
G2       DS    0D
         DS    4X
PASCODE  CSECT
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
         CL    9,148(,13)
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
         BC    8,L9
         L     1,3048(,10)
         L     15,=A(B5)
         L     14,=A(L5)
         LR    10,1
         LR    12,15
         LA    11,2048(,12)
         LA    11,2048(,11)
         LA    9,Q3-0(10)
         BCR   15,14
L9       DS    0H
         L     2,3072(,10)
         A     2,=F'3'
         BC    14,L10
         L     15,152(,13)
         BALR  14,15
         DC    AL1(19),AL3(15)
L10      DS    0H
         S     9,=F'4'
         ST    2,0(,9)
         L     1,3048(,10)
         LR    0,1
         L     15,=A(P6)
         BALR  14,15
K11      EQU   *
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
         CL    9,148(,13)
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
K12      EQU   *
         LA    9,4(,9)
PASDATA  CSECT
G13      DC    X'9585A585994088859985'
PASCODE  CSECT
         LA    2,10
         L     15,=A(G13)
         ST    15,80(,13)
         LA    15,10
         ST    15,84(,13)
         ST    2,88(,13)
         LA    15,344(,13)
         ST    15,92(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRS)
         BALR  14,15
         LA    15,344(,13)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
B4       EQU   P3
L4       DS    0H
         LA    9,Q3-0(10)
PASDATA  CSECT
G14      DC    X'8696A4958440'
PASCODE  CSECT
         LA    2,6
         L     15,=A(G14)
         ST    15,80(,13)
         LA    15,6
         ST    15,84(,13)
         ST    2,88(,13)
         LA    15,344(,13)
         ST    15,92(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRS)
         BALR  14,15
         L     2,2964(,10)
         LA    3,1
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
         BALR  14,15
PASDATA  CSECT
G15      DC    X'4081A340848597A38840'
PASCODE  CSECT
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
         L     2,432(,13)
         LA    3,1
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
         BALR  14,15
         LA    15,344(,13)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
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
         BC    8,L16
PASDATA  CSECT
G17      DC    X'9596A3408696A49584408186A3859940'
PASCODE  CSECT
         LA    2,16
         L     15,=A(G17)
         ST    15,80(,13)
         LA    15,16
         ST    15,84(,13)
         ST    2,88(,13)
         LA    15,344(,13)
         ST    15,92(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRS)
         BALR  14,15
         L     2,432(,13)
         LA    3,1
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
         BALR  14,15
         LA    15,344(,13)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
L16      DS    0H
         LA    9,3072(,10)
         LM    10,14,3052(10)
         BCR   15,14
Q3       EQU   2960
         LTORG
R3       EQU   *
         DROP  12,11
* g
P20      DS    0H
         LR    1,10
         LR    10,9
         S     10,144(,13)
         STM   11,14,3056(10)
         ST    1,3052(,10)
         ST    0,3048(,10)
         LR    12,15
         LA    11,2048(,12)
         LA    11,2048(,11)
         USING P20,12,11
         LA    9,Q20-0(10)
         CL    9,148(,13)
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
         BC    8,L21
         L     1,3048(,10)
         L     15,=A(B19)
         L     14,=A(L19)
         LR    10,1
         LR    12,15
         LA    11,2048(,12)
         LA    11,2048(,11)
         LA    9,Q18-0(10)
         BCR   15,14
L21      DS    0H
         L     2,3072(,10)
         LA    3,2
         LR    1,2
         MR    0,3
         SLDA  0,32
         BC    14,L22
         L     15,152(,13)
         BALR  14,15
         DC    AL1(19),AL3(33)
L22      DS    0H
         LR    2,0
         ST    2,3040(,10)
         L     15,3040(,10)
         LA    9,3072(,10)
         LM    10,14,3052(10)
         BCR   15,14
Q20      EQU   2968
         LTORG
R20      EQU   *
         DROP  12,11
* f
P18      DS    0H
         LR    1,10
         LR    10,9
         S     10,144(,13)
         STM   11,14,3056(10)
         ST    1,3052(,10)
         ST    0,3048(,10)
         LR    12,15
         LA    11,2048(,12)
         LA    11,2048(,11)
         USING P18,12,11
         LA    9,Q18-0(10)
         CL    9,148(,13)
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
         L     15,=A(P20)
         BALR  14,15
K23      EQU   *
         LA    9,4(,9)
         LR    2,15
         LA    3,129
PASDATA  CSECT
G24      DC    X'00000000000000000000000000000000'
         DC    X'60000000000000000000000000000000'
PASCODE  CSECT
         L     15,=A(G24)
         CL    3,=F'255'
         BC    2,L25
         LR    1,3
         SRL   1,3
         SLR   0,0
         IC    0,0(1,15)
         LR    14,3
         N     14,=F'7'
         SLL   0,24(14)
         SRL   0,31
         BC    15,L26
L25      DS    0H
         SLR   0,0
L26      DS    0H
         LR    3,0
         LR    1,2
         MR    0,3
         SLDA  0,32
         BC    14,L27
         L     15,152(,13)
         BALR  14,15
         DC    AL1(19),AL3(36)
L27      DS    0H
         LR    2,0
         LA    3,100
         AR    3,2
         BC    14,L28
         L     15,152(,13)
         BALR  14,15
         DC    AL1(19),AL3(36)
L28      DS    0H
         LR    2,3
         ST    2,3040(,10)
B19      EQU   P18
L19      DS    0H
         LA    9,Q18-0(10)
         L     15,3040(,10)
         LA    9,3072(,10)
         LM    10,14,3052(10)
         BCR   15,14
Q18      EQU   2968
         LTORG
R18      EQU   *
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
K29      EQU   *
         LA    9,4(,9)
         LA    2,10
         S     9,=F'4'
         ST    2,0(,9)
         LR    0,10
         L     15,=A(P3)
         BALR  14,15
K30      EQU   *
         LA    9,4(,9)
         LA    2,2
         S     9,=F'4'
         ST    2,0(,9)
         LR    0,10
         L     15,=A(P18)
         BALR  14,15
K31      EQU   *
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
         LA    2,64
         LA    3,1
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRC)
         BALR  14,15
         LA    2,7
         S     9,=F'4'
         ST    2,0(,9)
         LR    0,10
         L     15,=A(P18)
         BALR  14,15
K32      EQU   *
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
         LA    15,344(,13)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
         LA    1,80(,13)
         L     15,=V(P7@DONE)
         BALR  14,15
         L     13,4(,13)
         LM    14,12,12(13)
         SLR   15,15
         BCR   15,14
Q1       EQU   2968
         LTORG
R1       EQU   *
         DROP  12,11
PASDATA  CSECT
PASRTAB  DC    F'5'
         DC    A(P6,R6),AL1(1)
         DC    X'C7404040404040404040404040404040'
         DC    X'404040404040404040404040404040'
         DC    A(P3,R3),AL1(6)
         DC    X'E2C5C1D9C3C840404040404040404040'
         DC    X'404040404040404040404040404040'
         DC    A(P20,R20),AL1(1)
         DC    X'C7404040404040404040404040404040'
         DC    X'404040404040404040404040404040'
         DC    A(P18,R18),AL1(1)
         DC    X'C6404040404040404040404040404040'
         DC    X'404040404040404040404040404040'
         DC    A(P1,R1),AL1(16)
         DC    X'A3888540948189954097999687998194'
         DC    X'404040404040404040404040404040'
PASCODE  CSECT
PASLINE  CSECT
         DC    A(K11),F'15'
         DC    A(K12),F'20'
         DC    A(K23),F'36'
         DC    A(K29),F'41'
         DC    A(K30),F'42'
         DC    A(K31),F'43'
         DC    A(K32),F'43'
         DC    A(0)
PASGLOB  CSECT
GLOBSIZE EQU   *-PASGLOB
         END   P7@GO
* pasc370: 0 errors
