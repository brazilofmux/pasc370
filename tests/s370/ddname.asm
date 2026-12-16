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
* fill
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
         DC    AL1(25),AL3(10)
         LA    14,2956(,10)
         L     1,3072(,10)
         MVC   0(12,14),0(1)
         LA    15,2872(,10)
         ST    15,80(,13)
         LA    15,84
         ST    15,84(,13)
         LA    1,80(,13)
         L     15,=V(P7@FINIT)
         BALR  14,15
K6       EQU   *
         LA    15,2872(,10)
         ST    15,80(,13)
         LA    15,2956(,10)
         ST    15,84(,13)
         LA    15,12
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@FNAME)
         BALR  14,15
K7       EQU   *
         LA    15,2872(,10)
         ST    15,80(,13)
         LA    15,4
         ST    15,84(,13)
         LA    15,1
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@RWRT)
         BALR  14,15
K8       EQU   *
         SLR   2,2
         L     3,3080(,10)
         S     3,=F'1'
         BC    14,L9
         L     15,152(,13)
         BALR  14,15
         DC    AL1(19),AL3(12)
L9       DS    0H
         S     9,=F'4'
         ST    3,0(,9)
         LR    15,2
         LR    14,3
         CR    2,3
         BC    2,L10
         ST    15,2868(,10)
L11      DS    0H
         L     2,3076(,10)
         L     3,2868(,10)
         AR    2,3
         BC    14,L12
         L     15,152(,13)
         BALR  14,15
         DC    AL1(19),AL3(12)
L12      DS    0H
         CL    2,=F'255'
         BC    13,L13
         L     15,152(,13)
         BALR  14,15
         DC    AL1(5),AL3(12)
L13      DS    0H
         LA    3,1
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,2872(,10)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRC)
         BALR  14,15
K14      EQU   *
         L     15,2868(,10)
         C     15,0(,9)
         BC    8,L10
         A     15,=F'1'
         ST    15,2868(,10)
         BC    15,L11
L10      DS    0H
         LA    9,4(,9)
         LA    15,2872(,10)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
K15      EQU   *
         LA    15,2872(,10)
         ST    15,80(,13)
         LA    15,84
         ST    15,84(,13)
         LA    1,80(,13)
         L     15,=V(P7@FCLS)
         BALR  14,15
K16      EQU   *
         LA    9,3072(,10)
         LM    10,14,3052(10)
         BCR   15,14
Q5       EQU   2864
         LTORG
R5       EQU   *
         DROP  12,11
* show
P17      DS    0H
         LR    1,10
         LR    10,9
         S     10,144(,13)
         STM   11,14,3056(10)
         ST    1,3052(,10)
         ST    0,3048(,10)
         LR    12,15
         LA    11,2048(,12)
         LA    11,2048(,11)
         USING P17,12,11
         LA    9,Q17-0(10)
         C     9,148(,13)
         BC    10,*+14
         L     15,152(,13)
         BALR  14,15
         DC    AL1(25),AL3(17)
         LA    14,2956(,10)
         L     1,3072(,10)
         MVC   0(12,14),0(1)
         LA    15,2872(,10)
         ST    15,80(,13)
         LA    15,84
         ST    15,84(,13)
         LA    1,80(,13)
         L     15,=V(P7@FINIT)
         BALR  14,15
K18      EQU   *
         LA    15,2872(,10)
         ST    15,80(,13)
         LA    15,2956(,10)
         ST    15,84(,13)
         LA    15,12
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@FNAME)
         BALR  14,15
K19      EQU   *
         LA    15,2872(,10)
         ST    15,80(,13)
         LA    15,4
         ST    15,84(,13)
         LA    15,1
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@RESET)
         BALR  14,15
K20      EQU   *
         LA    2,12
         LA    15,2956(,10)
         ST    15,80(,13)
         LA    15,12
         ST    15,84(,13)
         ST    2,88(,13)
         LA    15,344(,13)
         ST    15,92(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRS)
         BALR  14,15
K21      EQU   *
         LA    2,2
         L     15,=A(G22)
         ST    15,80(,13)
         LA    15,2
         ST    15,84(,13)
         ST    2,88(,13)
         LA    15,344(,13)
         ST    15,92(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRS)
         BALR  14,15
K23      EQU   *
L24      DS    0H
         LA    15,2872(,10)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@EOLN)
         BALR  14,15
K26      EQU   *
         LR    2,15
         X     2,=F'1'
         LTR   2,2
         BC    8,L25
         LA    15,2872(,10)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@RDC)
         BALR  14,15
K27      EQU   *
         LR    2,15
         ST    2,536(,13)
         L     2,536(,13)
         LA    3,1
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRC)
         BALR  14,15
K28      EQU   *
         BC    15,L24
L25      DS    0H
         LA    15,344(,13)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
K29      EQU   *
         LA    15,2872(,10)
         ST    15,80(,13)
         LA    15,84
         ST    15,84(,13)
         LA    1,80(,13)
         L     15,=V(P7@FCLS)
         BALR  14,15
K30      EQU   *
         LA    9,3072(,10)
         LM    10,14,3052(10)
         BCR   15,14
Q17      EQU   2872
         LTORG
R17      EQU   *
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
K31      EQU   *
         LR    9,15
         LR    10,9
         S     10,144(,13)
         LA    9,Q1-0(10)
         L     2,=A(G32)
         LA    3,129
         LA    4,5
         S     9,=F'12'
         ST    2,0(,9)
         ST    3,4(,9)
         ST    4,8(,9)
         LR    0,10
         L     15,=A(P5)
         BALR  14,15
K33      EQU   *
         LA    9,12(,9)
         L     2,=A(G34)
         LA    3,151
         LA    4,3
         S     9,=F'12'
         ST    2,0(,9)
         ST    3,4(,9)
         ST    4,8(,9)
         LR    0,10
         L     15,=A(P5)
         BALR  14,15
K35      EQU   *
         LA    9,12(,9)
         L     2,=A(G36)
         S     9,=F'4'
         ST    2,0(,9)
         LR    0,10
         L     15,=A(P17)
         BALR  14,15
K37      EQU   *
         LA    9,4(,9)
         L     2,=A(G38)
         S     9,=F'4'
         ST    2,0(,9)
         LR    0,10
         L     15,=A(P17)
         BALR  14,15
K39      EQU   *
         LA    9,4(,9)
         LA    14,520(,13)
         L     1,=A(G40)
         MVC   0(12,14),0(1)
         LA    15,432(,13)
         ST    15,80(,13)
         LA    15,520(,13)
         ST    15,84(,13)
         LA    15,12
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@FNAME)
         BALR  14,15
K41      EQU   *
         LA    15,432(,13)
         ST    15,80(,13)
         LA    15,4
         ST    15,84(,13)
         LA    15,1
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@RESET)
         BALR  14,15
K42      EQU   *
         LA    15,432(,13)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@RDC)
         BALR  14,15
K43      EQU   *
         LR    2,15
         ST    2,536(,13)
         LA    2,2
         L     15,=A(G44)
         ST    15,80(,13)
         LA    15,2
         ST    15,84(,13)
         ST    2,88(,13)
         LA    15,344(,13)
         ST    15,92(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRS)
         BALR  14,15
K45      EQU   *
         L     2,536(,13)
         LA    3,1
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRC)
         BALR  14,15
K46      EQU   *
         LA    15,344(,13)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
K47      EQU   *
         LA    15,432(,13)
         ST    15,80(,13)
         L     15,=A(G48)
         ST    15,84(,13)
         LA    15,9
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@FNAME)
         BALR  14,15
K49      EQU   *
         LA    15,432(,13)
         ST    15,80(,13)
         LA    15,4
         ST    15,84(,13)
         LA    15,1
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@RWRT)
         BALR  14,15
K50      EQU   *
         LA    2,3
         L     15,=A(G51)
         ST    15,80(,13)
         LA    15,3
         ST    15,84(,13)
         ST    2,88(,13)
         LA    15,432(,13)
         ST    15,92(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRS)
         BALR  14,15
K52      EQU   *
         LA    15,432(,13)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
K53      EQU   *
         LA    15,432(,13)
         ST    15,80(,13)
         L     15,=A(G54)
         ST    15,84(,13)
         LA    15,9
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@FNAME)
         BALR  14,15
K55      EQU   *
         LA    15,432(,13)
         ST    15,80(,13)
         LA    15,4
         ST    15,84(,13)
         LA    15,1
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@RESET)
         BALR  14,15
K56      EQU   *
         LA    15,432(,13)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@RDC)
         BALR  14,15
K57      EQU   *
         LR    2,15
         ST    2,536(,13)
         LA    2,2
         L     15,=A(G58)
         ST    15,80(,13)
         LA    15,2
         ST    15,84(,13)
         ST    2,88(,13)
         LA    15,344(,13)
         ST    15,92(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRS)
         BALR  14,15
K59      EQU   *
         L     2,536(,13)
         LA    3,1
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRC)
         BALR  14,15
K60      EQU   *
         LA    15,344(,13)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
K61      EQU   *
         L     2,=A(G62)
         S     9,=F'4'
         ST    2,0(,9)
         LR    0,10
         L     15,=A(P17)
         BALR  14,15
K63      EQU   *
         LA    9,4(,9)
         LA    1,80(,13)
         L     15,=V(P7@DONE)
         BALR  14,15
K64      EQU   *
         L     13,4(,13)
         LM    14,12,12(13)
         SLR   15,15
         BCR   15,14
Q1       EQU   2968
         LTORG
R1       EQU   *
         DROP  12,11
PASLINE  CSECT
         DC    A(K6),F'9',A(K7),F'11',A(K8),F'11',A(K14),F'12'
         DC    A(K15),F'13',A(K16),F'14',A(K18),F'16',A(K19),F'18'
         DC    A(K20),F'18',A(K21),F'19',A(K23),F'19',A(K26),F'20'
         DC    A(K27),F'21',A(K28),F'22',A(K29),F'24',A(K30),F'25'
         DC    A(K31),F'25',A(K33),F'27',A(K35),F'28',A(K37),F'29'
         DC    A(K39),F'30',A(K41),F'33',A(K42),F'33',A(K43),F'34'
         DC    A(K45),F'35',A(K46),F'35',A(K47),F'35',A(K49),F'36'
         DC    A(K50),F'36',A(K52),F'37',A(K53),F'37',A(K55),F'38'
         DC    A(K56),F'38',A(K57),F'39',A(K59),F'40',A(K60),F'40'
         DC    A(K61),F'40',A(K63),F'41',A(K64),F'42'
         DC    A(0)
PASDATA  CSECT
G22      DC    X'7A40'
G32      DC    X'969585404040404040404040'
G34      DC    X'A3A696404040404040404040'
G36      DC    X'969585404040404040404040'
G38      DC    X'A3A696404040404040404040'
G40      DC    X'A3A696404040404040404040'
G44      DC    X'8740'
G48      DC    X'969585404040404040'
G51      DC    X'A7A8A9'
G54      DC    X'969585404040404040'
G58      DC    X'8740'
G62      DC    X'969585404040404040404040'
PASRTAB  DC    F'3'
         DC    A(P5,R5),AL1(4)
         DC    X'C6C9D3D3404040404040404040404040'
         DC    X'404040404040404040404040404040'
         DC    A(P17,R17),AL1(4)
         DC    X'E2C8D6E6404040404040404040404040'
         DC    X'404040404040404040404040404040'
         DC    A(P1,R1),AL1(16)
         DC    X'A3888540948189954097999687998194'
         DC    X'404040404040404040404040404040'
PASGLOB  CSECT
G2       DS    0D
         DS    84X
G3       DS    0D
         DS    12X
G4       DS    0D
         DS    4X
GLOBSIZE EQU   *-PASGLOB
         END   P7@GO
* pasc370: 0 errors
