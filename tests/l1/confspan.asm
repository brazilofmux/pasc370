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
* p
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
         DC    AL1(25),AL3(7)
         L     2,3084(,10)
         L     3,3072(,10)
         L     1,3076(,10)
         L     15,3080(,10)
         SR    15,1
         LR    4,15
         LA    1,1
         SR    2,1
         LA    15,8
         SR    15,1
         SR    15,4
         LTR   15,15
         BC    10,L6
         L     15,152(,13)
         BALR  14,15
         DC    AL1(4),AL3(8)
L6       DS    0H
         CLR   2,15
         BC    12,L7
         L     15,152(,13)
         BALR  14,15
         DC    AL1(4),AL3(8)
L7       DS    0H
         SLL   2,2
         LA    1,432(,13)
         AR    2,1
         LA    15,0(,2)
         ST    15,80(,13)
         LA    15,0(,3)
         ST    15,84(,13)
         LR    15,4
         A     15,=F'1'
         ST    15,88(,13)
         LA    15,4
         ST    15,92(,13)
         LA    15,1
         ST    15,96(,13)
         LA    1,80(,13)
         L     15,=V(P7@PACK)
         BALR  14,15
K8       EQU   *
         LA    2,12
         L     15,=A(G9)
         ST    15,80(,13)
         LA    15,12
         ST    15,84(,13)
         ST    2,88(,13)
         LA    15,344(,13)
         ST    15,92(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRS)
         BALR  14,15
K10      EQU   *
         L     2,3084(,10)
         LA    3,1
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
         BALR  14,15
K11      EQU   *
         LA    2,64
         LA    3,1
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRC)
         BALR  14,15
K12      EQU   *
         L     2,3076(,10)
         L     3,3080(,10)
         S     9,=F'4'
         ST    3,0(,9)
         LR    15,2
         LR    14,3
         CR    2,3
         BC    2,L13
         ST    15,2964(,10)
L14      DS    0H
         L     2,3072(,10)
         L     3,2964(,10)
         L     1,3076(,10)
         SR    3,1
         L     15,3080(,10)
         SR    15,1
         CLR   3,15
         BC    12,L15
         L     15,152(,13)
         BALR  14,15
         DC    AL1(4),AL3(10)
L15      DS    0H
         AR    2,3
         IC    2,0(,2)
         N     2,=F'255'
         LA    3,1
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRC)
         BALR  14,15
K16      EQU   *
         L     15,2964(,10)
         C     15,0(,9)
         BC    8,L13
         A     15,=F'1'
         ST    15,2964(,10)
         BC    15,L14
L13      DS    0H
         LA    9,4(,9)
         LA    15,344(,13)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
K17      EQU   *
         LA    9,3072(,10)
         LM    10,14,3052(10)
         BCR   15,14
Q5       EQU   2960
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
K18      EQU   *
         LR    9,15
         LR    10,9
         S     10,144(,13)
         LA    9,Q1-0(10)
         LA    2,1
         LA    3,8
         S     9,=F'4'
         ST    3,0(,9)
         LR    15,2
         LR    14,3
         CR    2,3
         BC    2,L19
         ST    15,472(,13)
L20      DS    0H
         L     2,472(,13)
         BCTR  2,0
         CL    2,=F'8'
         BC    4,L21
         L     15,152(,13)
         BALR  14,15
         DC    AL1(4),AL3(14)
L21      DS    0H
         SLL   2,2
         LA    1,432(,13)
         AR    2,1
         L     3,472(,13)
         LA    4,129
         AR    4,3
         BC    14,L22
         L     15,152(,13)
         BALR  14,15
         DC    AL1(19),AL3(14)
L22      DS    0H
         LR    3,4
         S     3,=F'1'
         BC    14,L23
         L     15,152(,13)
         BALR  14,15
         DC    AL1(19),AL3(14)
L23      DS    0H
         CL    3,=F'255'
         BC    13,L24
         L     15,152(,13)
         BALR  14,15
         DC    AL1(5),AL3(14)
L24      DS    0H
         ST    3,0(,2)
         L     15,472(,13)
         C     15,0(,9)
         BC    8,L19
         A     15,=F'1'
         ST    15,472(,13)
         BC    15,L20
L19      DS    0H
         LA    9,4(,9)
         LA    2,4
         LA    3,6
         S     9,=F'4'
         ST    3,0(,9)
         LR    15,2
         LR    14,3
         CR    2,3
         BC    2,L25
         ST    15,472(,13)
L26      DS    0H
         LA    2,464(,13)
         LA    3,1
         LA    4,4
         L     5,472(,13)
         S     9,=F'16'
         ST    2,0(,9)
         ST    3,4(,9)
         ST    4,8(,9)
         ST    5,12(,9)
         LR    0,10
         L     15,=A(P5)
         BALR  14,15
K27      EQU   *
         LA    9,16(,9)
         L     15,472(,13)
         C     15,0(,9)
         BC    8,L25
         A     15,=F'1'
         ST    15,472(,13)
         BC    15,L26
L25      DS    0H
         LA    9,4(,9)
         LA    1,80(,13)
         L     15,=V(P7@DONE)
         BALR  14,15
K28      EQU   *
         L     13,4(,13)
         LM    14,12,12(13)
         SLR   15,15
         BCR   15,14
Q1       EQU   2968
         LTORG
R1       EQU   *
         DROP  12,11
PASLINE  CSECT
         DC    A(K8),F'8',A(K10),F'9',A(K11),F'9',A(K12),F'9'
         DC    A(K16),F'10',A(K17),F'11',A(K18),F'12',A(K27),F'15'
         DC    A(K28),F'16'
         DC    A(0)
PASDATA  CSECT
G9       DC    X'978183928584408699969440'
PASRTAB  DC    F'2'
         DC    A(P5,R5),AL1(1)
         DC    X'D7404040404040404040404040404040'
         DC    X'404040404040404040404040404040'
         DC    A(P1,R1),AL1(16)
         DC    X'A3888540948189954097999687998194'
         DC    X'404040404040404040404040404040'
PASGLOB  CSECT
G2       DS    0D
         DS    32X
G3       DS    0D
         DS    4X
G4       DS    0D
         DS    4X
GLOBSIZE EQU   *-PASGLOB
         END   P7@GO
* pasc370: 0 errors
