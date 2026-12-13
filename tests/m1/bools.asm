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
K7       EQU   *
         LR    9,15
         LR    10,9
         S     10,144(,13)
         LA    9,Q1-0(10)
         SLR   2,2
         LA    3,3
         S     9,=F'4'
         ST    3,0(,9)
         LR    15,2
         LR    14,3
         CR    2,3
         BC    2,L8
         ST    15,464(,13)
L9       DS    0H
         L     2,464(,13)
         N     2,=F'1'
         ST    2,432(,13)
         L     2,464(,13)
         LA    3,2
         CR    2,3
         LA    2,1
         BC    11,*+6
         SLR   2,2
         ST    2,440(,13)
         L     2,432(,13)
         LA    3,1
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
         BALR  14,15
K10      EQU   *
         L     2,440(,13)
         LA    3,2
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
         BALR  14,15
K11      EQU   *
         L     2,432(,13)
         LTR   2,2
         BC    8,L12
         L     3,440(,13)
         LR    2,3
L12      DS    0H
         LA    3,2
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
         BALR  14,15
K13      EQU   *
         L     2,432(,13)
         LTR   2,2
         BC    7,L14
         L     3,440(,13)
         LR    2,3
L14      DS    0H
         LA    3,2
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
         BALR  14,15
K15      EQU   *
         L     2,432(,13)
         X     2,=F'1'
         LA    3,2
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
         BALR  14,15
K16      EQU   *
         L     2,432(,13)
         L     3,440(,13)
         CR    2,3
         LA    2,1
         BC    8,*+6
         SLR   2,2
         LA    3,2
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
         BALR  14,15
K17      EQU   *
         L     2,432(,13)
         L     3,440(,13)
         CR    2,3
         LA    2,1
         BC    7,*+6
         SLR   2,2
         LA    3,2
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
         BALR  14,15
K18      EQU   *
         L     2,432(,13)
         L     3,440(,13)
         CR    2,3
         LA    2,1
         BC    4,*+6
         SLR   2,2
         LA    3,2
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
         BALR  14,15
K19      EQU   *
         L     2,432(,13)
         L     3,440(,13)
         CR    2,3
         LA    2,1
         BC    13,*+6
         SLR   2,2
         LA    3,2
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
         BALR  14,15
K20      EQU   *
         L     2,432(,13)
         L     3,440(,13)
         CR    2,3
         LA    2,1
         BC    2,*+6
         SLR   2,2
         LA    3,2
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
         BALR  14,15
K21      EQU   *
         L     2,432(,13)
         L     3,440(,13)
         CR    2,3
         LA    2,1
         BC    11,*+6
         SLR   2,2
         LA    3,2
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
         BALR  14,15
K22      EQU   *
         LA    15,344(,13)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
K23      EQU   *
         L     15,464(,13)
         C     15,0(,9)
         BC    8,L8
         A     15,=F'1'
         ST    15,464(,13)
         BC    15,L9
L8       DS    0H
         LA    9,4(,9)
         LA    2,129
         ST    2,448(,13)
         LA    2,169
         ST    2,456(,13)
         L     2,448(,13)
         L     3,456(,13)
         CR    2,3
         LA    2,1
         BC    4,*+6
         SLR   2,2
         LA    3,1
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
         BALR  14,15
K24      EQU   *
         L     2,448(,13)
         LA    3,129
         CR    2,3
         LA    2,1
         BC    8,*+6
         SLR   2,2
         LA    3,2
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
         BALR  14,15
K25      EQU   *
         L     2,448(,13)
         A     2,=F'1'
         CL    2,=F'255'
         BC    13,L26
         L     15,152(,13)
         BALR  14,15
         DC    AL1(5),AL3(12)
L26      DS    0H
         LA    3,130
         CR    2,3
         LA    2,1
         BC    8,*+6
         SLR   2,2
         LA    3,2
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
         BALR  14,15
K27      EQU   *
         L     2,448(,13)
         A     2,=F'1'
         BC    14,L28
         L     15,152(,13)
         BALR  14,15
         DC    AL1(19),AL3(13)
L28      DS    0H
         CL    2,=F'255'
         BC    13,L29
         L     15,152(,13)
         BALR  14,15
         DC    AL1(5),AL3(13)
L29      DS    0H
         LA    3,1
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRC)
         BALR  14,15
K30      EQU   *
         L     2,456(,13)
         A     2,=F'-1'
         CL    2,=F'255'
         BC    13,L31
         L     15,152(,13)
         BALR  14,15
         DC    AL1(5),AL3(13)
L31      DS    0H
         LA    3,1
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRC)
         BALR  14,15
K32      EQU   *
         L     2,448(,13)
         LA    3,3
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRC)
         BALR  14,15
K33      EQU   *
         LA    15,344(,13)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
K34      EQU   *
         SLR   2,2
         LA    3,1
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
         BALR  14,15
K35      EQU   *
         LA    2,1
         LA    3,2
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
         BALR  14,15
K36      EQU   *
         LA    2,1
         LA    3,2
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
         BALR  14,15
K37      EQU   *
         SLR   2,2
         LA    3,2
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
         BALR  14,15
K38      EQU   *
         LA    15,344(,13)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
K39      EQU   *
         L     2,448(,13)
         LA    3,129
         CR    2,3
         LA    2,1
         BC    11,*+6
         SLR   2,2
         LTR   2,2
         BC    8,L40
         L     3,448(,13)
         LA    4,169
         CR    3,4
         LA    3,1
         BC    13,*+6
         SLR   3,3
         LR    2,3
L40      DS    0H
         LTR   2,2
         BC    8,L41
         LA    2,5
         L     15,=A(G42)
         ST    15,80(,13)
         LA    15,5
         ST    15,84(,13)
         ST    2,88(,13)
         LA    15,344(,13)
         ST    15,92(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRS)
         BALR  14,15
K43      EQU   *
         LA    15,344(,13)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
K44      EQU   *
         BC    15,L45
L41      DS    0H
         LA    2,9
         L     15,=A(G46)
         ST    15,80(,13)
         LA    15,9
         ST    15,84(,13)
         ST    2,88(,13)
         LA    15,344(,13)
         ST    15,92(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRS)
         BALR  14,15
K47      EQU   *
         LA    15,344(,13)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
K48      EQU   *
L45      DS    0H
         LA    2,9
         L     15,=A(G50)
         ST    15,80(,13)
         LA    15,9
         ST    15,84(,13)
         ST    2,88(,13)
         LA    15,344(,13)
         ST    15,92(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRS)
         BALR  14,15
K51      EQU   *
         LA    15,344(,13)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
K52      EQU   *
L49      DS    0H
         LA    1,80(,13)
         L     15,=V(P7@DONE)
         BALR  14,15
K53      EQU   *
         L     13,4(,13)
         LM    14,12,12(13)
         SLR   15,15
         BCR   15,14
Q1       EQU   2968
         LTORG
R1       EQU   *
         DROP  12,11
PASLINE  CSECT
         DC    A(K7),F'3',A(K10),F'7',A(K11),F'7',A(K13),F'7'
         DC    A(K15),F'7',A(K16),F'8',A(K17),F'8',A(K18),F'8'
         DC    A(K19),F'8',A(K20),F'9',A(K21),F'9',A(K22),F'9'
         DC    A(K23),F'9',A(K24),F'12',A(K25),F'12',A(K27),F'12'
         DC    A(K30),F'13',A(K32),F'13',A(K33),F'13',A(K34),F'13'
         DC    A(K35),F'14',A(K36),F'14',A(K37),F'14',A(K38),F'15'
         DC    A(K39),F'15',A(K43),F'16',A(K44),F'16',A(K47),F'17'
         DC    A(K48),F'17',A(K51),F'18',A(K52),F'18',A(K53),F'19'
         DC    A(0)
PASDATA  CSECT
G42      DC    X'9396A68599'
G46      DC    X'9596A3409396A68599'
G50      DC    X'869693848584409692'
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
GLOBSIZE EQU   *-PASGLOB
         END   P7@GO
* pasc370: 0 errors
