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
* add3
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
         L     2,3072(,10)
         L     3,3076(,10)
         AR    2,3
         BC    14,L9
         L     15,152(,13)
         BALR  14,15
         DC    AL1(19),AL3(13)
L9       DS    0H
         L     3,3080(,10)
         AR    2,3
         BC    14,L10
         L     15,152(,13)
         BALR  14,15
         DC    AL1(19),AL3(14)
L10      DS    0H
         ST    2,3040(,10)
         L     15,3040(,10)
         LA    9,3072(,10)
         LM    10,14,3052(10)
         BCR   15,14
Q8       EQU   2968
         LTORG
R8       EQU   *
         DROP  12,11
* twice
P11      DS    0H
         LR    1,10
         LR    10,9
         S     10,144(,13)
         STM   11,14,3056(10)
         ST    1,3052(,10)
         ST    0,3048(,10)
         LR    12,15
         LA    11,2048(,12)
         LA    11,2048(,11)
         USING P11,12,11
         LA    9,Q11-0(10)
         CL    9,148(,13)
         BC    10,*+14
         L     15,152(,13)
         BALR  14,15
         DC    AL1(25),AL3(17)
         L     2,3072(,10)
         LA    3,2
         LR    1,3
         MR    0,2
         SLDA  0,32
         BC    14,L12
         L     15,152(,13)
         BALR  14,15
         DC    AL1(19),AL3(19)
L12      DS    0H
         LR    3,0
         LR    2,3
         ST    2,3040(,10)
         L     15,3040(,10)
         LA    9,3072(,10)
         LM    10,14,3052(10)
         BCR   15,14
Q11      EQU   2968
         LTORG
R11      EQU   *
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
K13      EQU   *
         LR    9,15
         LR    10,9
         S     10,144(,13)
         LA    9,Q1-0(10)
         LA    2,1
         ST    2,432(,13)
         LA    2,2
         ST    2,436(,13)
         LA    14,440(,13)
         L     1,=A(G14)
         MVC   0(3,14),0(1)
         L     2,432(,13)
         L     3,436(,13)
         S     9,=F'8'
         ST    2,0(,9)
         ST    3,4(,9)
         L     2,432(,13)
         L     3,436(,13)
         AR    2,3
         BC    14,L15
         L     15,152(,13)
         BALR  14,15
         DC    AL1(19),AL3(23)
L15      DS    0H
         S     9,=F'4'
         ST    2,0(,9)
         LR    0,10
         L     15,=A(P11)
         BALR  14,15
K16      EQU   *
         LA    9,4(,9)
         L     2,0(,9)
         L     3,4(,9)
         LA    9,8(,9)
         LR    4,15
         S     9,=F'12'
         ST    2,0(,9)
         ST    3,4(,9)
         ST    4,8(,9)
         LR    0,10
         L     15,=A(P8)
         BALR  14,15
K17      EQU   *
         LA    9,12(,9)
         LR    2,15
         LA    3,1
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
         BALR  14,15
K18      EQU   *
         LA    2,64
         LA    3,1
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRC)
         BALR  14,15
K19      EQU   *
         LA    2,51
         LA    3,1
         L     4,432(,13)
         S     9,=F'12'
         ST    2,0(,9)
         ST    3,4(,9)
         ST    4,8(,9)
         LR    0,10
         L     15,=A(P8)
         BALR  14,15
K20      EQU   *
         LA    9,12(,9)
         LR    2,15
         LA    3,1
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
         BALR  14,15
K21      EQU   *
         LA    15,344(,13)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
K22      EQU   *
         LA    15,12
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@NEW)
         BALR  14,15
K23      EQU   *
         LR    2,15
         ST    2,448(,13)
         L     2,448(,13)
         LTR   2,2
         BC    7,L24
         L     15,152(,13)
         BALR  14,15
         DC    AL1(6),AL3(25)
L24      DS    0H
         LA    3,10
         ST    3,0(,2)
         L     2,448(,13)
         LTR   2,2
         BC    7,L25
         L     15,152(,13)
         BALR  14,15
         DC    AL1(6),AL3(25)
L25      DS    0H
         LA    3,20
         ST    3,4(,2)
         L     2,448(,13)
         LTR   2,2
         BC    7,L26
         L     15,152(,13)
         BALR  14,15
         DC    AL1(6),AL3(26)
L26      DS    0H
         S     9,=F'4'
         ST    2,0(,9)
         L     2,0(,9)
         L     2,0(,2)
         S     9,=F'4'
         ST    2,0(,9)
         LR    0,10
         L     15,=A(P11)
         BALR  14,15
K27      EQU   *
         LA    9,4(,9)
         LR    2,15
         L     3,0(,9)
         L     3,4(,3)
         S     9,=F'8'
         ST    2,0(,9)
         ST    3,4(,9)
         L     2,8(,9)
         L     2,0(,2)
         L     3,8(,9)
         L     3,4(,3)
         S     9,=F'8'
         ST    2,0(,9)
         ST    3,4(,9)
         L     2,16(,9)
         L     2,4(,2)
         S     9,=F'4'
         ST    2,0(,9)
         LR    0,10
         L     15,=A(P11)
         BALR  14,15
K28      EQU   *
         LA    9,4(,9)
         L     2,0(,9)
         L     3,4(,9)
         LA    9,8(,9)
         LR    4,15
         S     9,=F'12'
         ST    2,0(,9)
         ST    3,4(,9)
         ST    4,8(,9)
         LR    0,10
         L     15,=A(P8)
         BALR  14,15
K29      EQU   *
         LA    9,12(,9)
         L     2,0(,9)
         L     3,4(,9)
         LA    9,8(,9)
         LR    4,15
         S     9,=F'12'
         ST    2,0(,9)
         ST    3,4(,9)
         ST    4,8(,9)
         LR    0,10
         L     15,=A(P8)
         BALR  14,15
K30      EQU   *
         LA    9,12(,9)
         LR    2,15
         LA    3,1
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
         BALR  14,15
K31      EQU   *
         LA    15,344(,13)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
K32      EQU   *
         LA    9,4(,9)
         LA    2,1
         LA    3,3
         S     9,=F'4'
         ST    3,0(,9)
         LR    15,2
         LR    14,3
         CR    2,3
         BC    2,L33
         ST    15,496(,13)
L34      DS    0H
         L     2,496(,13)
         BCTR  2,0
         CL    2,=F'3'
         BC    4,L35
         L     15,152(,13)
         BALR  14,15
         DC    AL1(4),AL3(27)
L35      DS    0H
         MH    2,=H'12'
         LA    1,456(,13)
         AR    2,1
         L     3,496(,13)
         ST    3,0(,2)
         L     2,496(,13)
         BCTR  2,0
         CL    2,=F'3'
         BC    4,L36
         L     15,152(,13)
         BALR  14,15
         DC    AL1(4),AL3(27)
L36      DS    0H
         MH    2,=H'12'
         LA    1,456(,13)
         AR    2,1
         L     3,496(,13)
         L     4,496(,13)
         LR    1,3
         MR    0,4
         SLDA  0,32
         BC    14,L37
         L     15,152(,13)
         BALR  14,15
         DC    AL1(19),AL3(27)
L37      DS    0H
         LR    3,0
         ST    3,4(,2)
         L     15,496(,13)
         C     15,0(,9)
         BC    8,L33
         A     15,=F'1'
         ST    15,496(,13)
         BC    15,L34
L33      DS    0H
         LA    9,4(,9)
         SLR   2,2
         ST    2,504(,13)
         LA    2,1
         LA    3,3
         S     9,=F'4'
         ST    3,0(,9)
         LR    15,2
         LR    14,3
         CR    2,3
         BC    2,L38
         ST    15,496(,13)
L39      DS    0H
         L     2,496(,13)
         BCTR  2,0
         CL    2,=F'3'
         BC    4,L40
         L     15,152(,13)
         BALR  14,15
         DC    AL1(4),AL3(30)
L40      DS    0H
         MH    2,=H'12'
         LA    1,456(,13)
         AR    2,1
         S     9,=F'4'
         ST    2,0(,9)
         L     2,504(,13)
         S     9,=F'4'
         ST    2,0(,9)
         L     2,4(,9)
         L     2,0(,2)
         L     3,4(,9)
         L     3,4(,3)
         S     9,=F'8'
         ST    2,0(,9)
         ST    3,4(,9)
         L     2,496(,13)
         L     3,12(,9)
         L     3,0(,3)
         L     4,12(,9)
         L     4,4(,4)
         S     9,=F'12'
         ST    2,0(,9)
         ST    3,4(,9)
         ST    4,8(,9)
         LR    0,10
         L     15,=A(P8)
         BALR  14,15
K41      EQU   *
         LA    9,12(,9)
         LR    2,15
         S     9,=F'4'
         ST    2,0(,9)
         LR    0,10
         L     15,=A(P11)
         BALR  14,15
K42      EQU   *
         LA    9,4(,9)
         L     2,0(,9)
         L     3,4(,9)
         LA    9,8(,9)
         LR    4,15
         S     9,=F'12'
         ST    2,0(,9)
         ST    3,4(,9)
         ST    4,8(,9)
         LR    0,10
         L     15,=A(P8)
         BALR  14,15
K43      EQU   *
         LA    9,12(,9)
         L     2,0(,9)
         LA    9,4(,9)
         LR    3,15
         AR    2,3
         BC    14,L44
         L     15,152(,13)
         BALR  14,15
         DC    AL1(19),AL3(30)
L44      DS    0H
         ST    2,504(,13)
         LA    9,4(,9)
         L     15,496(,13)
         C     15,0(,9)
         BC    8,L38
         A     15,=F'1'
         ST    15,496(,13)
         BC    15,L39
L38      DS    0H
         LA    9,4(,9)
         L     2,504(,13)
         LA    3,1
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
         BALR  14,15
K45      EQU   *
         LA    15,344(,13)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
K46      EQU   *
         LA    2,1
         LA    3,3
         S     9,=F'4'
         ST    3,0(,9)
         LR    15,2
         LR    14,3
         CR    2,3
         BC    2,L47
         ST    15,496(,13)
L48      DS    0H
         L     2,496(,13)
         BCTR  2,0
         CL    2,=F'3'
         BC    4,L49
         L     15,152(,13)
         BALR  14,15
         DC    AL1(4),AL3(33)
L49      DS    0H
         MH    2,=H'12'
         LA    1,456(,13)
         AR    2,1
         S     9,=F'4'
         ST    2,0(,9)
         L     2,0(,9)
         L     2,4(,2)
         LA    3,3
         CR    2,3
         LA    2,1
         BC    2,*+6
         SLR   2,2
         LTR   2,2
         BC    8,L50
         BC    15,L2
L50      DS    0H
         LA    9,4(,9)
         L     15,496(,13)
         C     15,0(,9)
         BC    8,L47
         A     15,=F'1'
         ST    15,496(,13)
         BC    15,L48
L47      DS    0H
         LA    9,4(,9)
B2       EQU   P1
L2       DS    0H
         LA    9,Q1-0(10)
         LA    2,7
         L     15,=A(G51)
         ST    15,80(,13)
         LA    15,7
         ST    15,84(,13)
         ST    2,88(,13)
         LA    15,344(,13)
         ST    15,92(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRS)
         BALR  14,15
K52      EQU   *
         L     2,496(,13)
         LA    3,1
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
         BALR  14,15
K53      EQU   *
         LA    15,344(,13)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
K54      EQU   *
         L     2,468(,13)
         LA    3,1
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
         BALR  14,15
K55      EQU   *
         LA    2,64
         LA    3,1
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRC)
         BALR  14,15
K56      EQU   *
         L     2,472(,13)
         LA    3,1
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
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
         DC    A(K13),F'19',A(K16),F'23',A(K17),F'23',A(K18),F'23'
         DC    A(K19),F'23',A(K20),F'23',A(K21),F'23',A(K22),F'23'
         DC    A(K23),F'24',A(K27),F'26',A(K28),F'26',A(K29),F'26'
         DC    A(K30),F'26',A(K31),F'26',A(K32),F'26',A(K41),F'30'
         DC    A(K42),F'30',A(K43),F'30',A(K45),F'31',A(K46),F'31'
         DC    A(K52),F'35',A(K53),F'35',A(K54),F'35',A(K55),F'36'
         DC    A(K56),F'36',A(K57),F'36',A(K58),F'36',A(K59),F'37'
         DC    A(0)
PASDATA  CSECT
G14      DC    X'818283'
G51      DC    X'96A4A34081A340'
PASRTAB  DC    F'3'
         DC    A(P8,R8),AL1(4)
         DC    X'C1C4C4F3404040404040404040404040'
         DC    X'404040404040404040404040404040'
         DC    A(P11,R11),AL1(5)
         DC    X'E3E6C9C3C54040404040404040404040'
         DC    X'404040404040404040404040404040'
         DC    A(P1,R1),AL1(16)
         DC    X'A3888540948189954097999687998194'
         DC    X'404040404040404040404040404040'
PASGLOB  CSECT
G3       DS    0D
         DS    12X
G4       DS    0D
         DS    4X
G5       DS    0D
         DS    36X
G6       DS    0D
         DS    4X
G7       DS    0D
         DS    4X
GLOBSIZE EQU   *-PASGLOB
         END   P7@GO
* pasc370: 0 errors
