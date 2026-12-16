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
* q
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
         DC    AL1(25),AL3(6)
         LA    15,2284(,10)
         ST    15,80(,13)
         LA    15,682
         ST    15,84(,13)
         LA    1,80(,13)
         L     15,=V(P7@FINIT)
         BALR  14,15
K6       EQU   *
         S     9,=F'256'
         LA    15,0(,9)
         ST    15,80(,13)
         L     15,=A(G8)
         ST    15,84(,13)
         LA    15,5
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@SARR)
         BALR  14,15
K9       EQU   *
         LA    15,2626(,10)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    15,0(,9)
         ST    15,84(,13)
         LA    1,80(,13)
         L     15,=V(P7@ASGN)
         BALR  14,15
K10      EQU   *
         LA    9,256(,9)
         LA    15,2626(,10)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    15,1
         ST    15,84(,13)
         LA    15,1
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@RWRT)
         BALR  14,15
K11      EQU   *
         LA    15,7
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@IOCHK)
         BALR  14,15
K12      EQU   *
         LH    2,944(,13)
         SLR   3,3
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,2626(,10)
         LA    15,256(,15)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
         BALR  14,15
K13      EQU   *
         LA    15,2626(,10)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
K14      EQU   *
         LA    15,2626(,10)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@TEND)
         BALR  14,15
K15      EQU   *
         LA    15,7
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@IOCHK)
         BALR  14,15
K16      EQU   *
         LA    15,2626(,10)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@CLOSE)
         BALR  14,15
K17      EQU   *
         LA    15,8
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@IOCHK)
         BALR  14,15
K18      EQU   *
         LA    15,2626(,10)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    15,1
         ST    15,84(,13)
         LA    15,1
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@RESET)
         BALR  14,15
K19      EQU   *
         LA    15,8
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@IOCHK)
         BALR  14,15
K20      EQU   *
         LA    15,2626(,10)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    15,960(,13)
         ST    15,84(,13)
         LA    15,255
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@RDT)
         BALR  14,15
K21      EQU   *
         LA    15,2626(,10)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@RDLN)
         BALR  14,15
K22      EQU   *
         LA    15,2626(,10)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@TEND)
         BALR  14,15
K23      EQU   *
         LA    15,8
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@IOCHK)
         BALR  14,15
K24      EQU   *
         LA    15,2626(,10)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@CLOSE)
         BALR  14,15
K25      EQU   *
         LA    15,8
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@IOCHK)
         BALR  14,15
K26      EQU   *
B7       EQU   P5
L7       DS    0H
         LA    9,Q5-0(10)
         LA    15,2284(,10)
         ST    15,80(,13)
         LA    15,682
         ST    15,84(,13)
         LA    1,80(,13)
         L     15,=V(P7@FCLS)
         BALR  14,15
K27      EQU   *
         LA    9,3072(,10)
         LM    10,14,3052(10)
         BCR   15,14
Q5       EQU   2280
         LTORG
R5       EQU   *
         DROP  12,11
* dirty
P28      DS    0H
         LR    1,10
         LR    10,9
         S     10,144(,13)
         STM   11,14,3056(10)
         ST    1,3052(,10)
         ST    0,3048(,10)
         LR    12,15
         LA    11,2048(,12)
         LA    11,2048(,11)
         USING P28,12,11
         LA    9,Q28-0(10)
         CL    9,148(,13)
         BC    10,*+14
         L     15,152(,13)
         BALR  14,15
         DC    AL1(25),AL3(12)
         LA    2,1
         LA    3,900
         S     9,=F'4'
         ST    3,0(,9)
         LR    15,2
         LR    14,3
         CR    2,3
         BC    2,L30
         LR    1,15
         A     1,=F'32768'
         CL    1,=F'65535'
         BC    13,L32
         L     15,152(,13)
         BALR  14,15
         DC    AL1(5),AL3(13)
L32      DS    0H
         LR    1,14
         A     1,=F'32768'
         CL    1,=F'65535'
         BC    13,L33
         L     15,152(,13)
         BALR  14,15
         DC    AL1(5),AL3(13)
L33      DS    0H
         STH   15,1164(,10)
L31      DS    0H
         LH    2,1164(,10)
         BCTR  2,0
         SLL   2,1
         LA    1,1168(,10)
         AR    2,1
         L     3,=F'7777'
         STH   3,0(,2)
L34      DS    0H
         LH    15,1164(,10)
         C     15,0(,9)
         BC    8,L30
         A     15,=F'1'
         STH   15,1164(,10)
         BC    15,L31
L30      DS    0H
         LA    9,4(,9)
B29      EQU   P28
L29      DS    0H
         LA    9,Q28-0(10)
         LA    9,3072(,10)
         LM    10,14,3052(10)
         BCR   15,14
Q28      EQU   1160
         LTORG
R28      EQU   *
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
K35      EQU   *
         LR    9,15
         LR    10,9
         S     10,144(,13)
         LA    9,Q1-0(10)
         LA    15,1
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@MODE)
         BALR  14,15
K36      EQU   *
         LA    2,1
         LA    3,600
         S     9,=F'4'
         ST    3,0(,9)
         LR    15,2
         LR    14,3
         CR    2,3
         BC    2,L38
         LR    1,15
         A     1,=F'32768'
         CL    1,=F'65535'
         BC    13,L40
         L     15,152(,13)
         BALR  14,15
         DC    AL1(5),AL3(16)
L40      DS    0H
         LR    1,14
         A     1,=F'32768'
         CL    1,=F'65535'
         BC    13,L41
         L     15,152(,13)
         BALR  14,15
         DC    AL1(5),AL3(16)
L41      DS    0H
         STH   15,944(,13)
L39      DS    0H
         LR    0,10
         L     15,=A(P5)
         BALR  14,15
K43      EQU   *
         LR    0,10
         L     15,=A(P28)
         BALR  14,15
K44      EQU   *
         LA    15,682
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@NEWZ)
         BALR  14,15
K45      EQU   *
         LR    2,15
         ST    2,952(,13)
         L     2,952(,13)
         LTR   2,2
         BC    7,L46
         L     15,152(,13)
         BALR  14,15
         DC    AL1(6),AL3(17)
L46      DS    0H
         S     9,=F'256'
         LA    15,0(,9)
         ST    15,80(,13)
         L     15,=A(G47)
         ST    15,84(,13)
         LA    15,5
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@SARR)
         BALR  14,15
K48      EQU   *
         LA    15,2(,2)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    15,0(,9)
         ST    15,84(,13)
         LA    1,80(,13)
         L     15,=V(P7@ASGN)
         BALR  14,15
K49      EQU   *
         LA    9,256(,9)
         L     2,952(,13)
         LTR   2,2
         BC    7,L50
         L     15,152(,13)
         BALR  14,15
         DC    AL1(6),AL3(17)
L50      DS    0H
         LA    15,2(,2)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@APND)
         BALR  14,15
K51      EQU   *
         LA    15,17
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@IOCHK)
         BALR  14,15
K52      EQU   *
         L     2,952(,13)
         LTR   2,2
         BC    7,L53
         L     15,152(,13)
         BALR  14,15
         DC    AL1(6),AL3(18)
L53      DS    0H
         LA    3,4
         L     15,=A(G54)
         ST    15,80(,13)
         LA    15,4
         ST    15,84(,13)
         ST    3,88(,13)
         LA    15,2(,2)
         LA    15,256(,15)
         ST    15,92(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRS)
         BALR  14,15
K55      EQU   *
         LA    15,2(,2)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
K56      EQU   *
         LA    15,2(,2)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@TEND)
         BALR  14,15
K57      EQU   *
         LA    15,18
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@IOCHK)
         BALR  14,15
K58      EQU   *
         L     2,952(,13)
         LTR   2,2
         BC    7,L59
         L     15,152(,13)
         BALR  14,15
         DC    AL1(6),AL3(18)
L59      DS    0H
         LA    15,2(,2)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@CLOSE)
         BALR  14,15
K60      EQU   *
         LA    15,18
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@IOCHK)
         BALR  14,15
K61      EQU   *
         L     2,952(,13)
         ST    2,80(,13)
         LA    15,18
         ST    15,84(,13)
         LA    1,80(,13)
         L     15,=V(P7@DISP)
         BALR  14,15
K62      EQU   *
L42      DS    0H
         LH    15,944(,13)
         C     15,0(,9)
         BC    8,L38
         A     15,=F'1'
         STH   15,944(,13)
         BC    15,L39
L38      DS    0H
         LA    9,4(,9)
         LR    0,10
         L     15,=A(P5)
         BALR  14,15
K63      EQU   *
         SLR   2,2
         LA    15,960(,13)
         ST    15,80(,13)
         ST    2,84(,13)
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRT)
         BALR  14,15
K64      EQU   *
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
K65      EQU   *
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@TEND)
         BALR  14,15
K66      EQU   *
         LA    15,20
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@IOCHK)
         BALR  14,15
K67      EQU   *
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         L     15,=A(G68)
         ST    15,84(,13)
         LA    1,80(,13)
         L     15,=V(P7@ASGN)
         BALR  14,15
K69      EQU   *
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    15,1
         ST    15,84(,13)
         LA    15,1
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@RWRT)
         BALR  14,15
K70      EQU   *
         LA    15,21
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@IOCHK)
         BALR  14,15
K71      EQU   *
         LA    2,4
         L     15,=A(G72)
         ST    15,80(,13)
         LA    15,4
         ST    15,84(,13)
         ST    2,88(,13)
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,92(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRS)
         BALR  14,15
K73      EQU   *
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
K74      EQU   *
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@TEND)
         BALR  14,15
K75      EQU   *
         LA    15,21
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@IOCHK)
         BALR  14,15
K76      EQU   *
B37      EQU   P1
L37      DS    0H
         LA    9,Q1-0(10)
         LA    1,80(,13)
         L     15,=V(P7@DONE)
         BALR  14,15
K77      EQU   *
         L     13,4(,13)
         LM    14,12,12(13)
         SLR   15,15
         BCR   15,14
Q1       EQU   2968
         LTORG
R1       EQU   *
         DROP  12,11
PASLINE  CSECT
         DC    A(K6),F'5',A(K9),F'7',A(K10),F'7',A(K11),F'7'
         DC    A(K12),F'7',A(K13),F'7',A(K14),F'7',A(K15),F'7'
         DC    A(K16),F'7',A(K17),F'8',A(K18),F'8',A(K19),F'8'
         DC    A(K20),F'8',A(K21),F'8',A(K22),F'8',A(K23),F'8'
         DC    A(K24),F'8',A(K25),F'8',A(K26),F'8',A(K27),F'9'
         DC    A(K35),F'14',A(K36),F'14',A(K43),F'17',A(K44),F'17'
         DC    A(K45),F'17',A(K48),F'17',A(K49),F'17',A(K51),F'17'
         DC    A(K52),F'17',A(K55),F'18',A(K56),F'18',A(K57),F'18'
         DC    A(K58),F'18',A(K60),F'18',A(K61),F'18',A(K62),F'18'
         DC    A(K63),F'20',A(K64),F'20',A(K65),F'20',A(K66),F'20'
         DC    A(K67),F'20',A(K69),F'21',A(K70),F'21',A(K71),F'21'
         DC    A(K73),F'21',A(K74),F'21',A(K75),F'21',A(K76),F'21'
         DC    A(K77),F'22'
         DC    A(0)
PASDATA  CSECT
G8       DC    X'A94BA3949700'
G47      DC    X'A94BA3949700'
G54      DC    X'9496998500'
G68      DS    0F
         DC    XL1'00'
G72      DC    X'8496958500'
PASRTAB  DC    F'3'
         DC    A(P5,R5),AL1(1)
         DC    X'D8404040404040404040404040404040'
         DC    X'404040404040404040404040404040'
         DC    A(P28,R28),AL1(5)
         DC    X'C4C9D9E3E84040404040404040404040'
         DC    X'404040404040404040404040404040'
         DC    A(P1,R1),AL1(16)
         DC    X'A3888540948189954097999687998194'
         DC    X'404040404040404040404040404040'
PASGLOB  CSECT
G2       DS    0D
         DS    4X
G3       DS    0D
         DS    4X
G4       DS    0D
         DS    256X
GLOBSIZE EQU   *-PASGLOB
         END   P7@GO
* pasc370: 0 errors
