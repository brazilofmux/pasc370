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
* move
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
         C     9,148(,13)
         BC    10,*+14
         L     15,152(,13)
         BALR  14,15
         DC    AL1(25),AL3(15)
         L     2,3072(,10)
         S     9,=F'4'
         ST    2,0(,9)
         L     2,0(,9)
         L     3,0(,9)
         L     3,0(,3)
         L     4,3076(,10)
         AR    3,4
         BC    14,L9
         L     15,152(,13)
         BALR  14,15
         DC    AL1(19),AL3(17)
L9       DS    0H
         ST    3,0(,2)
         L     2,0(,9)
         L     3,0(,9)
         L     3,4(,3)
         L     4,3080(,10)
         AR    3,4
         BC    14,L10
         L     15,152(,13)
         BALR  14,15
         DC    AL1(19),AL3(18)
L10      DS    0H
         ST    3,4(,2)
         LA    9,4(,9)
         LA    9,3072(,10)
         LM    10,14,3052(10)
         BCR   15,14
Q8       EQU   2968
         LTORG
R8       EQU   *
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
K11      EQU   *
         LR    9,15
         LR    10,9
         S     10,144(,13)
         LA    9,Q1-0(10)
         LA    2,1
         ST    2,432(,13)
         LA    2,2
         ST    2,436(,13)
         LA    14,440(,13)
         LA    1,432(,13)
         MVC   0(8,14),0(1)
         LA    2,440(,13)
         LA    3,10
         LA    4,20
         S     9,=F'12'
         ST    2,0(,9)
         ST    3,4(,9)
         ST    4,8(,9)
         LR    0,10
         L     15,=A(P8)
         BALR  14,15
K12      EQU   *
         LA    9,12(,9)
         L     2,432(,13)
         LA    3,1
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
         BALR  14,15
K13      EQU   *
         LA    2,64
         LA    3,1
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRC)
         BALR  14,15
K14      EQU   *
         L     2,436(,13)
         LA    3,1
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
         BALR  14,15
K15      EQU   *
         LA    2,64
         LA    3,1
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRC)
         BALR  14,15
K16      EQU   *
         L     2,440(,13)
         LA    3,1
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
         BALR  14,15
K17      EQU   *
         LA    2,64
         LA    3,1
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRC)
         BALR  14,15
K18      EQU   *
         L     2,444(,13)
         LA    3,1
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
         BALR  14,15
K19      EQU   *
         LA    15,344(,13)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
K20      EQU   *
         LA    14,448(,13)
         LA    1,440(,13)
         MVC   0(8,14),0(1)
         LA    14,456(,13)
         L     1,=A(G21)
         MVC   0(4,14),0(1)
         LA    2,1
         ST    2,460(,13)
         LA    2,3
         ST    2,464(,13)
         LA    2,4
         ST    2,468(,13)
         LA    2,4
         LA    15,456(,13)
         ST    15,80(,13)
         LA    15,4
         ST    15,84(,13)
         ST    2,88(,13)
         LA    15,344(,13)
         ST    15,92(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRS)
         BALR  14,15
K22      EQU   *
         LA    2,64
         LA    3,1
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRC)
         BALR  14,15
K23      EQU   *
         L     2,448(,13)
         LA    3,1
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
         BALR  14,15
K24      EQU   *
         LA    2,64
         LA    3,1
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRC)
         BALR  14,15
K25      EQU   *
         L     2,452(,13)
         LA    3,1
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
         BALR  14,15
K26      EQU   *
         LA    2,64
         LA    3,1
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRC)
         BALR  14,15
K27      EQU   *
         L     2,464(,13)
         L     3,468(,13)
         LR    1,2
         MR    0,3
         SLDA  0,32
         BC    14,L28
         L     15,152(,13)
         BALR  14,15
         DC    AL1(19),AL3(32)
L28      DS    0H
         LR    2,0
         LA    3,1
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
         BALR  14,15
K29      EQU   *
         LA    15,344(,13)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
K30      EQU   *
         LA    2,1
         LA    3,3
         S     9,=F'4'
         ST    3,0(,9)
         LR    15,2
         LR    14,3
         CR    2,3
         BC    2,L31
         ST    15,544(,13)
L32      DS    0H
         L     2,544(,13)
         BCTR  2,0
         CL    2,=F'3'
         BC    4,L33
         L     15,152(,13)
         BALR  14,15
         DC    AL1(4),AL3(34)
L33      DS    0H
         MH    2,=H'24'
         LA    1,472(,13)
         AR    2,1
         S     9,=F'4'
         ST    2,0(,9)
         L     2,0(,9)
         L     3,544(,13)
         ST    3,0(,2)
         L     2,0(,9)
         L     3,544(,13)
         LCR   3,3
         BC    14,L34
         L     15,152(,13)
         BALR  14,15
         DC    AL1(19),AL3(35)
L34      DS    0H
         ST    3,4(,2)
         L     2,544(,13)
         N     2,=F'1'
         LTR   2,2
         BC    8,L35
         L     2,0(,9)
         SLR   3,3
         ST    3,12(,2)
         L     2,0(,9)
         L     3,544(,13)
         LA    4,2
         LR    1,3
         MR    0,4
         SLDA  0,32
         BC    14,L36
         L     15,152(,13)
         BALR  14,15
         DC    AL1(19),AL3(36)
L36      DS    0H
         LR    3,0
         ST    3,16(,2)
         BC    15,L37
L35      DS    0H
         L     2,0(,9)
         LA    3,1
         ST    3,12(,2)
         L     2,0(,9)
         L     3,544(,13)
         ST    3,16(,2)
         L     2,0(,9)
         L     3,544(,13)
         A     3,=F'1'
         BC    14,L38
         L     15,152(,13)
         BALR  14,15
         DC    AL1(19),AL3(37)
L38      DS    0H
         ST    3,20(,2)
L37      DS    0H
         LA    9,4(,9)
         L     15,544(,13)
         C     15,0(,9)
         BC    8,L31
         A     15,=F'1'
         ST    15,544(,13)
         BC    15,L32
L31      DS    0H
         LA    9,4(,9)
         SLR   2,2
         ST    2,552(,13)
         LA    2,1
         LA    3,3
         S     9,=F'4'
         ST    3,0(,9)
         LR    15,2
         LR    14,3
         CR    2,3
         BC    2,L39
         ST    15,544(,13)
L40      DS    0H
         L     2,544(,13)
         BCTR  2,0
         CL    2,=F'3'
         BC    4,L41
         L     15,152(,13)
         BALR  14,15
         DC    AL1(4),AL3(41)
L41      DS    0H
         MH    2,=H'24'
         LA    1,472(,13)
         AR    2,1
         S     9,=F'4'
         ST    2,0(,9)
         L     2,0(,9)
         L     2,12(,2)
         C     2,=F'0'
         BC    8,L43
         BC    15,L44
L43      DS    0H
         L     3,552(,13)
         L     4,0(,9)
         L     4,16(,4)
         LA    5,3
         LR    1,5
         MR    0,4
         SLDA  0,32
         BC    14,L45
         L     15,152(,13)
         BALR  14,15
         DC    AL1(19),AL3(43)
L45      DS    0H
         LR    5,0
         LR    4,5
         L     5,0(,9)
         L     5,16(,5)
         LR    1,4
         MR    0,5
         SLDA  0,32
         BC    14,L46
         L     15,152(,13)
         BALR  14,15
         DC    AL1(19),AL3(43)
L46      DS    0H
         LR    4,0
         AR    3,4
         BC    14,L47
         L     15,152(,13)
         BALR  14,15
         DC    AL1(19),AL3(43)
L47      DS    0H
         ST    3,552(,13)
         BC    15,L42
L44      DS    0H
         C     2,=F'1'
         BC    8,L48
         BC    15,L49
L48      DS    0H
         L     3,552(,13)
         L     4,0(,9)
         L     4,16(,4)
         L     5,0(,9)
         L     5,20(,5)
         LR    1,4
         MR    0,5
         SLDA  0,32
         BC    14,L50
         L     15,152(,13)
         BALR  14,15
         DC    AL1(19),AL3(44)
L50      DS    0H
         LR    4,0
         AR    3,4
         BC    14,L51
         L     15,152(,13)
         BALR  14,15
         DC    AL1(19),AL3(44)
L51      DS    0H
         ST    3,552(,13)
         BC    15,L42
L49      DS    0H
         L     15,152(,13)
         BALR  14,15
         DC    AL1(1),AL3(42)
L42      DS    0H
         LA    9,4(,9)
         L     15,544(,13)
         C     15,0(,9)
         BC    8,L39
         A     15,=F'1'
         ST    15,544(,13)
         BC    15,L40
L39      DS    0H
         LA    9,4(,9)
         L     2,552(,13)
         LA    3,1
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
         BALR  14,15
K52      EQU   *
         LA    2,64
         LA    3,1
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRC)
         BALR  14,15
K53      EQU   *
         L     2,500(,13)
         LA    3,1
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
         BALR  14,15
K54      EQU   *
         LA    15,344(,13)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
K55      EQU   *
         LA    1,80(,13)
         L     15,=V(P7@DONE)
         BALR  14,15
K56      EQU   *
         L     13,4(,13)
         LM    14,12,12(13)
         SLR   15,15
         BCR   15,14
Q1       EQU   2968
         LTORG
R1       EQU   *
         DROP  12,11
PASLINE  CSECT
         DC    A(K11),F'20',A(K12),F'25',A(K13),F'26',A(K14),F'26'
         DC    A(K15),F'26',A(K16),F'26',A(K17),F'26',A(K18),F'26'
         DC    A(K19),F'26',A(K20),F'26',A(K22),F'32',A(K23),F'32'
         DC    A(K24),F'32',A(K25),F'32',A(K26),F'32',A(K27),F'32'
         DC    A(K29),F'32',A(K30),F'32',A(K52),F'46',A(K53),F'46'
         DC    A(K54),F'46',A(K55),F'46',A(K56),F'47'
         DC    A(0)
PASDATA  CSECT
G21      DC    X'8296A7F1'
PASRTAB  DC    F'2'
         DC    A(P8,R8),AL1(4)
         DC    X'D4D6E5C5404040404040404040404040'
         DC    X'404040404040404040404040404040'
         DC    A(P1,R1),AL1(16)
         DC    X'A3888540948189954097999687998194'
         DC    X'404040404040404040404040404040'
PASGLOB  CSECT
G2       DS    0D
         DS    8X
G3       DS    0D
         DS    8X
G4       DS    0D
         DS    24X
G5       DS    0D
         DS    72X
G6       DS    0D
         DS    4X
G7       DS    0D
         DS    4X
GLOBSIZE EQU   *-PASGLOB
         END   P7@GO
* pasc370: 0 errors
