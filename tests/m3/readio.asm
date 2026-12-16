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
K10      EQU   *
         LR    9,15
         LR    10,9
         S     10,144(,13)
         LA    9,Q1-0(10)
         LA    15,256(,13)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@RDI)
         BALR  14,15
K11      EQU   *
         LR    2,15
         ST    2,432(,13)
         LA    15,256(,13)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@RDI)
         BALR  14,15
K12      EQU   *
         LR    2,15
         ST    2,440(,13)
         LA    15,256(,13)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@RDLN)
         BALR  14,15
K13      EQU   *
         L     2,432(,13)
         L     3,440(,13)
         AR    2,3
         BC    14,L14
         L     15,152(,13)
         BALR  14,15
         DC    AL1(19),AL3(8)
L14      DS    0H
         LA    3,1
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
         BALR  14,15
K15      EQU   *
         LA    15,344(,13)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
K16      EQU   *
         LA    15,256(,13)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@RDR)
         BALR  14,15
K17      EQU   *
         STD   0,168(,13)
         LD    0,168(,13)
         STD   0,480(,13)
         LA    15,256(,13)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@RDR)
         BALR  14,15
K18      EQU   *
         STD   0,168(,13)
         LD    0,168(,13)
         STD   0,488(,13)
         LD    0,480(,13)
         LD    2,488(,13)
         MDR   0,2
K19      EQU   *
         LA    2,10
         LA    3,4
         STD   0,80(,13)
         ST    2,88(,13)
         ST    3,92(,13)
         LA    15,344(,13)
         ST    15,96(,13)
         STD   0,3032(,10)
         LA    1,80(,13)
         L     15,=V(P7@WRR)
         BALR  14,15
K20      EQU   *
         LD    0,3032(,10)
         LA    15,344(,13)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
K21      EQU   *
         LA    15,256(,13)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@RDLN)
         BALR  14,15
K22      EQU   *
         LA    15,256(,13)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@RDC)
         BALR  14,15
K23      EQU   *
         LR    2,15
         ST    2,472(,13)
L24      DS    0H
         L     2,472(,13)
         LA    3,64
         CR    2,3
         LA    2,1
         BC    8,*+6
         SLR   2,2
         LTR   2,2
         BC    8,L25
         LA    15,256(,13)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@RDC)
         BALR  14,15
K26      EQU   *
         LR    2,15
         ST    2,472(,13)
         BC    15,L24
L25      DS    0H
         LA    2,17
         L     15,=A(G27)
         ST    15,80(,13)
         LA    15,17
         ST    15,84(,13)
         ST    2,88(,13)
         LA    15,344(,13)
         ST    15,92(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRS)
         BALR  14,15
K28      EQU   *
         L     2,472(,13)
         LA    3,1
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRC)
         BALR  14,15
K29      EQU   *
         LA    15,344(,13)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
K30      EQU   *
         LA    15,256(,13)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@RDLN)
         BALR  14,15
K31      EQU   *
         SLR   2,2
         ST    2,448(,13)
L32      DS    0H
         LA    15,256(,13)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@EOLN)
         BALR  14,15
K34      EQU   *
         LR    2,15
         X     2,=F'1'
         LTR   2,2
         BC    8,L33
         LA    15,256(,13)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@RDI)
         BALR  14,15
K35      EQU   *
         LR    2,15
         ST    2,432(,13)
         L     2,448(,13)
         L     3,432(,13)
         AR    2,3
         BC    14,L36
         L     15,152(,13)
         BALR  14,15
         DC    AL1(19),AL3(19)
L36      DS    0H
         ST    2,448(,13)
         BC    15,L32
L33      DS    0H
         LA    15,256(,13)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@RDLN)
         BALR  14,15
K37      EQU   *
         LA    2,4
         L     15,=A(G38)
         ST    15,80(,13)
         LA    15,4
         ST    15,84(,13)
         ST    2,88(,13)
         LA    15,344(,13)
         ST    15,92(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRS)
         BALR  14,15
K39      EQU   *
         L     2,448(,13)
         LA    3,1
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
         BALR  14,15
K40      EQU   *
         LA    15,344(,13)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
K41      EQU   *
         SLR   2,2
         ST    2,456(,13)
         SLR   2,2
         ST    2,464(,13)
L42      DS    0H
         LA    15,256(,13)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@EOF)
         BALR  14,15
K44      EQU   *
         LR    2,15
         X     2,=F'1'
         LTR   2,2
         BC    8,L43
L45      DS    0H
         LA    15,256(,13)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@EOLN)
         BALR  14,15
K47      EQU   *
         LR    2,15
         X     2,=F'1'
         LTR   2,2
         BC    8,L46
         LA    15,256(,13)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@RDC)
         BALR  14,15
K48      EQU   *
         LR    2,15
         ST    2,472(,13)
         L     2,464(,13)
         A     2,=F'1'
         BC    14,L49
         L     15,152(,13)
         BALR  14,15
         DC    AL1(19),AL3(27)
L49      DS    0H
         ST    2,464(,13)
         BC    15,L45
L46      DS    0H
         LA    15,256(,13)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@RDLN)
         BALR  14,15
K50      EQU   *
         L     2,456(,13)
         A     2,=F'1'
         BC    14,L51
         L     15,152(,13)
         BALR  14,15
         DC    AL1(19),AL3(30)
L51      DS    0H
         ST    2,456(,13)
         BC    15,L42
L43      DS    0H
         L     2,456(,13)
         LA    3,1
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
         BALR  14,15
K52      EQU   *
         LA    2,8
         L     15,=A(G53)
         ST    15,80(,13)
         LA    15,8
         ST    15,84(,13)
         ST    2,88(,13)
         LA    15,344(,13)
         ST    15,92(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRS)
         BALR  14,15
K54      EQU   *
         L     2,464(,13)
         LA    3,1
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
         BALR  14,15
K55      EQU   *
         LA    2,6
         L     15,=A(G56)
         ST    15,80(,13)
         LA    15,6
         ST    15,84(,13)
         ST    2,88(,13)
         LA    15,344(,13)
         ST    15,92(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRS)
         BALR  14,15
K57      EQU   *
         LA    15,344(,13)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
K58      EQU   *
         LA    1,80(,13)
         L     15,=V(P7@DONE)
         BALR  14,15
K59      EQU   *
         L     13,4(,13)
         LM    14,12,12(13)
         SLR   15,15
         BCR   15,14
Q1       EQU   2968
         LTORG
R1       EQU   *
         DROP  12,11
PASLINE  CSECT
         DC    A(K10),F'4',A(K11),F'6',A(K12),F'6',A(K13),F'7'
         DC    A(K15),F'8',A(K16),F'8',A(K17),F'9',A(K18),F'9'
         DC    A(K19),F'10',A(K20),F'10',A(K21),F'10',A(K22),F'11'
         DC    A(K23),F'12',A(K26),F'13',A(K28),F'14',A(K29),F'14'
         DC    A(K30),F'14',A(K31),F'15',A(K34),F'17',A(K35),F'18'
         DC    A(K37),F'21',A(K39),F'22',A(K40),F'22',A(K41),F'22'
         DC    A(K44),F'24',A(K47),F'25',A(K48),F'26',A(K50),F'29'
         DC    A(K52),F'32',A(K54),F'32',A(K55),F'32',A(K57),F'32'
         DC    A(K58),F'32',A(K59),F'33'
         DC    A(0)
PASDATA  CSECT
G27      DC    X'868999A2A3409596956082938195927A40'
G38      DC    X'A2A49440'
G53      DC    X'4093899585A26B40'
G56      DC    X'4083888199A2'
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
         DS    4X
G6       DS    0D
         DS    4X
G7       DS    0D
         DS    4X
G8       DS    0D
         DS    8X
G9       DS    0D
         DS    8X
GLOBSIZE EQU   *-PASGLOB
         END   P7@GO
* pasc370: 0 errors
