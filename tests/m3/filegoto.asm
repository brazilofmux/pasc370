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
* b
P8       DS    0H
         LR    1,10
         LR    10,9
         S     10,144(,13)
         STM   11,14,3056(10)
         ST    1,3052(,10)
         ST    0,3048(,10)
         LR    12,15
         LA    11,2048(,12)
         LA    11,2048(,11)
         USING P8,12,11
         LA    9,Q8-0(10)
         CL    9,148(,13)
         BC    10,*+14
         L     15,152(,13)
         BALR  14,15
         DC    AL1(25),AL3(12)
         LA    15,2884(,10)
         ST    15,80(,13)
         LA    15,84
         ST    15,84(,13)
         LA    1,80(,13)
         L     15,=V(P7@FINIT)
         BALR  14,15
K9       EQU   *
         LA    15,2884(,10)
         ST    15,80(,13)
         LA    15,4
         ST    15,84(,13)
         LA    15,1
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@RWRT)
         BALR  14,15
K10      EQU   *
         LA    2,2
         L     15,=A(G11)
         ST    15,80(,13)
         LA    15,2
         ST    15,84(,13)
         ST    2,88(,13)
         LA    15,2884(,10)
         ST    15,92(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRS)
         BALR  14,15
K12      EQU   *
         LA    15,2884(,10)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
K13      EQU   *
         L     1,3048(,10)
         L     2,3072(,1)
         N     2,=F'1'
         LTR   2,2
         BC    8,L14
         L     1,3048(,10)
         LA    15,Q6-0(1)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@FGOTO)
         BALR  14,15
K15      EQU   *
         L     1,3048(,10)
         L     15,=A(B7)
         L     14,=A(L7)
         LR    10,1
         LR    12,15
         LA    11,2048(,12)
         LA    11,2048(,11)
         LA    9,Q6-0(10)
         BCR   15,14
         BC    15,L16
L14      DS    0H
         L     1,3048(,10)
         L     1,3048(,1)
         LA    15,Q1-0(1)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@FGOTO)
         BALR  14,15
K17      EQU   *
         L     1,3048(,10)
         L     1,3048(,1)
         L     15,=A(B2)
         L     14,=A(L2)
         LR    10,1
         LR    12,15
         LA    11,2048(,12)
         LA    11,2048(,11)
         LA    9,Q1-0(10)
         BCR   15,14
L16      DS    0H
         LA    15,2884(,10)
         ST    15,80(,13)
         LA    15,84
         ST    15,84(,13)
         LA    1,80(,13)
         L     15,=V(P7@FCLS)
         BALR  14,15
K18      EQU   *
         LA    9,3072(,10)
         LM    10,14,3052(10)
         BCR   15,14
Q8       EQU   2880
         LTORG
R8       EQU   *
         DROP  12,11
* a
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
         DC    AL1(25),AL3(14)
         LA    15,2884(,10)
         ST    15,80(,13)
         LA    15,84
         ST    15,84(,13)
         LA    1,80(,13)
         L     15,=V(P7@FINIT)
         BALR  14,15
K19      EQU   *
         LA    15,2884(,10)
         ST    15,80(,13)
         LA    15,4
         ST    15,84(,13)
         LA    15,1
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@RWRT)
         BALR  14,15
K20      EQU   *
         LA    2,4
         L     15,=A(G21)
         ST    15,80(,13)
         LA    15,4
         ST    15,84(,13)
         ST    2,88(,13)
         LA    15,2884(,10)
         ST    15,92(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRS)
         BALR  14,15
K22      EQU   *
         LR    0,10
         L     15,=A(P8)
         BALR  14,15
K23      EQU   *
B7       EQU   P6
L7       DS    0H
         LA    9,Q6-0(10)
         L     2,3072(,10)
         LA    3,2
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,2884(,10)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
         BALR  14,15
K24      EQU   *
         LA    15,2884(,10)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
K25      EQU   *
         LA    15,2884(,10)
         ST    15,80(,13)
         LA    15,4
         ST    15,84(,13)
         LA    15,1
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@RESET)
         BALR  14,15
K26      EQU   *
L27      DS    0H
         LA    15,2884(,10)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@EOLN)
         BALR  14,15
K29      EQU   *
         LR    2,15
         X     2,=F'1'
         LTR   2,2
         BC    8,L28
         LA    15,2884(,10)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@RDC)
         BALR  14,15
K30      EQU   *
         LR    2,15
         ST    2,528(,13)
         L     2,528(,13)
         LA    3,1
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRC)
         BALR  14,15
K31      EQU   *
         BC    15,L27
L28      DS    0H
         LA    15,344(,13)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
K32      EQU   *
         LA    15,2884(,10)
         ST    15,80(,13)
         LA    15,84
         ST    15,84(,13)
         LA    1,80(,13)
         L     15,=V(P7@FCLS)
         BALR  14,15
K33      EQU   *
         LA    9,3072(,10)
         LM    10,14,3052(10)
         BCR   15,14
Q6       EQU   2880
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
K34      EQU   *
         LR    9,15
         LR    10,9
         S     10,144(,13)
         LA    9,Q1-0(10)
         LA    15,432(,13)
         ST    15,80(,13)
         LA    15,4
         ST    15,84(,13)
         LA    15,1
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@RWRT)
         BALR  14,15
K35      EQU   *
         LA    2,199
         LA    3,1
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,432(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRC)
         BALR  14,15
K36      EQU   *
         LA    15,432(,13)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
K37      EQU   *
         SLR   2,2
         ST    2,520(,13)
B2       EQU   P1
L2       DS    0H
         LA    9,Q1-0(10)
         L     2,520(,13)
         A     2,=F'1'
         BC    14,L38
         L     15,152(,13)
         BALR  14,15
         DC    AL1(19),AL3(20)
L38      DS    0H
         ST    2,520(,13)
         L     2,520(,13)
         LA    3,5
         CR    2,3
         LA    2,1
         BC    13,*+6
         SLR   2,2
         LTR   2,2
         BC    8,L39
         L     2,520(,13)
         S     9,=F'4'
         ST    2,0(,9)
         LR    0,10
         L     15,=A(P6)
         BALR  14,15
K40      EQU   *
         LA    9,4(,9)
         L     2,520(,13)
         A     2,=F'1'
         BC    14,L41
         L     15,152(,13)
         BALR  14,15
         DC    AL1(19),AL3(20)
L41      DS    0H
         S     9,=F'4'
         ST    2,0(,9)
         LR    0,10
         L     15,=A(P6)
         BALR  14,15
K42      EQU   *
         LA    9,4(,9)
L39      DS    0H
         LA    15,432(,13)
         ST    15,80(,13)
         LA    15,4
         ST    15,84(,13)
         LA    15,1
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@RESET)
         BALR  14,15
K43      EQU   *
         LA    15,432(,13)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@FBUF)
         BALR  14,15
K44      EQU   *
         LR    2,15
         L     2,0(,2)
         LA    3,1
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRC)
         BALR  14,15
K45      EQU   *
         LA    15,344(,13)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
K46      EQU   *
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
         DC    A(K9),F'11',A(K10),F'12',A(K12),F'12',A(K13),F'12'
         DC    A(K15),F'13',A(K17),F'13',A(K18),F'13',A(K19),F'13'
         DC    A(K20),F'15',A(K22),F'15',A(K23),F'15',A(K24),F'16'
         DC    A(K25),F'16',A(K26),F'16',A(K29),F'16',A(K30),F'16'
         DC    A(K31),F'17',A(K32),F'17',A(K33),F'18',A(K34),F'18'
         DC    A(K35),F'19',A(K36),F'19',A(K37),F'19',A(K40),F'20'
         DC    A(K42),F'20',A(K43),F'21',A(K44),F'21',A(K45),F'21'
         DC    A(K46),F'21',A(K47),F'21'
         DC    A(0)
PASDATA  CSECT
G11      DC    X'A9A9'
G21      DC    X'92858597'
PASRTAB  DC    F'3'
         DC    A(P8,R8),AL1(1)
         DC    X'C2404040404040404040404040404040'
         DC    X'404040404040404040404040404040'
         DC    A(P6,R6),AL1(1)
         DC    X'C1404040404040404040404040404040'
         DC    X'404040404040404040404040404040'
         DC    A(P1,R1),AL1(16)
         DC    X'A3888540948189954097999687998194'
         DC    X'404040404040404040404040404040'
PASGLOB  CSECT
G3       DS    0D
         DS    84X
G4       DS    0D
         DS    4X
G5       DS    0D
         DS    4X
GLOBSIZE EQU   *-PASGLOB
         END   P7@GO
* pasc370: 0 errors
