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
K5       EQU   *
         LR    9,15
         LR    10,9
         S     10,144(,13)
         LA    9,Q1-0(10)
         SLR   2,2
         LA    3,6
         S     9,=F'4'
         ST    3,0(,9)
         LR    15,2
         LR    14,3
         CR    2,3
         BC    2,L6
         ST    15,432(,13)
L7       DS    0H
         L     2,432(,13)
         C     2,=F'1'
         BC    8,L9
         C     2,=F'3'
         BC    8,L9
         BC    15,L10
L9       DS    0H
         LA    3,4
         L     15,=A(G11)
         ST    15,80(,13)
         LA    15,4
         ST    15,84(,13)
         ST    3,88(,13)
         LA    15,344(,13)
         ST    15,92(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRS)
         BALR  14,15
K12      EQU   *
         BC    15,L8
L10      DS    0H
         C     2,=F'2'
         BC    8,L13
         BC    15,L14
L13      DS    0H
         LA    3,4
         L     15,=A(G15)
         ST    15,80(,13)
         LA    15,4
         ST    15,84(,13)
         ST    3,88(,13)
         LA    15,344(,13)
         ST    15,92(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRS)
         BALR  14,15
K16      EQU   *
         BC    15,L8
L14      DS    0H
         LA    3,5
         L     15,=A(G17)
         ST    15,80(,13)
         LA    15,5
         ST    15,84(,13)
         ST    3,88(,13)
         LA    15,344(,13)
         ST    15,92(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRS)
         BALR  14,15
K18      EQU   *
         L     3,432(,13)
         LA    4,1
         ST    3,80(,13)
         ST    4,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
         BALR  14,15
K19      EQU   *
         LA    3,64
         LA    4,1
         ST    3,80(,13)
         ST    4,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRC)
         BALR  14,15
K20      EQU   *
L8       DS    0H
         L     15,432(,13)
         C     15,0(,9)
         BC    8,L6
         A     15,=F'1'
         ST    15,432(,13)
         BC    15,L7
L6       DS    0H
         LA    9,4(,9)
         LA    15,344(,13)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
K21      EQU   *
         LA    2,152
         C     2,=F'129'
         BC    8,L23
         BC    15,L24
L23      DS    0H
         LA    3,129
         LA    4,1
         ST    3,80(,13)
         ST    4,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRC)
         BALR  14,15
K25      EQU   *
         LA    15,344(,13)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
K26      EQU   *
         BC    15,L22
L24      DS    0H
         LA    3,5
         L     15,=A(G27)
         ST    15,80(,13)
         LA    15,5
         ST    15,84(,13)
         ST    3,88(,13)
         LA    15,344(,13)
         ST    15,92(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRS)
         BALR  14,15
K28      EQU   *
         LA    15,344(,13)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
K29      EQU   *
L22      DS    0H
         LA    2,1
         LA    3,2
         S     9,=F'4'
         ST    3,0(,9)
         LR    15,2
         LR    14,3
         CR    2,3
         BC    2,L30
         ST    15,432(,13)
L31      DS    0H
         L     2,432(,13)
         L     3,432(,13)
         LA    4,10
         LR    1,3
         MR    0,4
         SLDA  0,32
         BC    14,L33
         L     15,152(,13)
         BALR  14,15
         DC    AL1(19),AL3(22)
L33      DS    0H
         LR    3,0
         C     3,=F'10'
         BC    8,L35
         BC    15,L36
L35      DS    0H
         LA    4,3
         L     15,=A(G37)
         ST    15,80(,13)
         LA    15,3
         ST    15,84(,13)
         ST    4,88(,13)
         LA    15,344(,13)
         ST    15,92(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRS)
         BALR  14,15
K38      EQU   *
         LA    15,344(,13)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
K39      EQU   *
         BC    15,L34
L36      DS    0H
         LA    4,9
         L     15,=A(G40)
         ST    15,80(,13)
         LA    15,9
         ST    15,84(,13)
         ST    4,88(,13)
         LA    15,344(,13)
         ST    15,92(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRS)
         BALR  14,15
K41      EQU   *
         L     4,432(,13)
         LA    5,10
         LR    1,4
         MR    0,5
         SLDA  0,32
         BC    14,L42
         L     15,152(,13)
         BALR  14,15
         DC    AL1(19),AL3(24)
L42      DS    0H
         LR    4,0
         LA    5,1
         ST    4,80(,13)
         ST    5,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
         BALR  14,15
K43      EQU   *
         LA    15,344(,13)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
K44      EQU   *
L34      DS    0H
L32      DS    0H
         L     15,432(,13)
         C     15,0(,9)
         BC    8,L30
         A     15,=F'1'
         ST    15,432(,13)
         BC    15,L31
L30      DS    0H
         LA    9,4(,9)
         SLR   2,2
         ST    2,440(,13)
         LA    2,9
         C     2,=F'1'
         BC    8,L46
         BC    15,L47
L46      DS    0H
         LA    3,3
         L     15,=A(G48)
         ST    15,80(,13)
         LA    15,3
         ST    15,84(,13)
         ST    3,88(,13)
         LA    15,344(,13)
         ST    15,92(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRS)
         BALR  14,15
K49      EQU   *
         LA    15,344(,13)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
K50      EQU   *
         BC    15,L45
L47      DS    0H
B2       EQU   P1
L2       DS    0H
         LA    9,Q1-0(10)
         L     3,440(,13)
         A     3,=F'1'
         BC    14,L51
         L     15,152(,13)
         BALR  14,15
         DC    AL1(19),AL3(32)
L51      DS    0H
         ST    3,440(,13)
         L     3,440(,13)
         LA    4,3
         CR    3,4
         LA    3,1
         BC    4,*+6
         SLR   3,3
         LTR   3,3
         BC    8,L52
         BC    15,L2
L52      DS    0H
         LA    3,7
         L     15,=A(G53)
         ST    15,80(,13)
         LA    15,7
         ST    15,84(,13)
         ST    3,88(,13)
         LA    15,344(,13)
         ST    15,92(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRS)
         BALR  14,15
K54      EQU   *
         L     3,440(,13)
         LA    4,1
         ST    3,80(,13)
         ST    4,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
         BALR  14,15
K55      EQU   *
         LA    15,344(,13)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
K56      EQU   *
L45      DS    0H
         L     2,440(,13)
         C     2,=F'3'
         BC    8,L58
         BC    15,L59
L58      DS    0H
         LA    3,5
         L     15,=A(G60)
         ST    15,80(,13)
         LA    15,5
         ST    15,84(,13)
         ST    3,88(,13)
         LA    15,344(,13)
         ST    15,92(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRS)
         BALR  14,15
K61      EQU   *
         LA    15,344(,13)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
K62      EQU   *
         BC    15,L57
L59      DS    0H
         L     15,152(,13)
         BALR  14,15
         DC    AL1(1),AL3(37)
L57      DS    0H
         LA    1,80(,13)
         L     15,=V(P7@DONE)
         BALR  14,15
K63      EQU   *
         L     13,4(,13)
         LM    14,12,12(13)
         SLR   15,15
         BCR   15,14
Q1       EQU   2968
         LTORG
R1       EQU   *
         DROP  12,11
PASLINE  CSECT
         DC    A(K5),F'5',A(K12),F'9',A(K16),F'10',A(K18),F'11'
         DC    A(K19),F'11',A(K20),F'11',A(K21),F'13',A(K25),F'15'
         DC    A(K26),F'15',A(K28),F'16',A(K29),F'16',A(K38),F'23'
         DC    A(K39),F'23',A(K41),F'24',A(K43),F'24',A(K44),F'24'
         DC    A(K49),F'30',A(K50),F'30',A(K54),F'34',A(K55),F'34'
         DC    A(K56),F'34',A(K61),F'37',A(K62),F'37',A(K63),F'38'
         DC    A(0)
PASDATA  CSECT
G11      DC    X'96848440'
G15      DC    X'A3A69640'
G17      DC    X'96A3888599'
G27      DC    X'9596A34081'
G37      DC    X'A38595'
G40      DC    X'9596A340A385957A40'
G48      DC    X'969585'
G53      DC    X'93969697858440'
G60      DC    X'A388998585'
PASRTAB  DC    F'1'
         DC    A(P1,R1),AL1(16)
         DC    X'A3888540948189954097999687998194'
         DC    X'404040404040404040404040404040'
PASGLOB  CSECT
G3       DS    0D
         DS    4X
G4       DS    0D
         DS    4X
GLOBSIZE EQU   *-PASGLOB
         END   P7@GO
* pasc370: 0 errors
