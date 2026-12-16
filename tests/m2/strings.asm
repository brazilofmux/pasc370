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
* upcase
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
         DC    AL1(25),AL3(9)
         LA    2,1
         LA    3,8
         S     9,=F'4'
         ST    3,0(,9)
         LR    15,2
         LR    14,3
         CR    2,3
         BC    2,L6
         ST    15,2964(,10)
L7       DS    0H
         L     2,3072(,10)
         L     3,2964(,10)
         BCTR  3,0
         CL    3,=F'8'
         BC    4,L8
         L     15,152(,13)
         BALR  14,15
         DC    AL1(4),AL3(11)
L8       DS    0H
         AR    2,3
         IC    2,0(,2)
         N     2,=F'255'
         LA    3,129
         CR    2,3
         LA    2,1
         BC    11,*+6
         SLR   2,2
         LTR   2,2
         BC    8,L9
         L     3,3072(,10)
         L     4,2964(,10)
         BCTR  4,0
         CL    4,=F'8'
         BC    4,L10
         L     15,152(,13)
         BALR  14,15
         DC    AL1(4),AL3(11)
L10      DS    0H
         AR    3,4
         IC    3,0(,3)
         N     3,=F'255'
         LA    4,169
         CR    3,4
         LA    3,1
         BC    13,*+6
         SLR   3,3
         LR    2,3
L9       DS    0H
         LTR   2,2
         BC    8,L11
         L     2,3072(,10)
         L     3,2964(,10)
         BCTR  3,0
         CL    3,=F'8'
         BC    4,L12
         L     15,152(,13)
         BALR  14,15
         DC    AL1(4),AL3(12)
L12      DS    0H
         AR    2,3
         L     3,3072(,10)
         L     4,2964(,10)
         BCTR  4,0
         CL    4,=F'8'
         BC    4,L13
         L     15,152(,13)
         BALR  14,15
         DC    AL1(4),AL3(12)
L13      DS    0H
         AR    3,4
         IC    3,0(,3)
         N     3,=F'255'
         S     3,=F'32'
         BC    14,L14
         L     15,152(,13)
         BALR  14,15
         DC    AL1(19),AL3(12)
L14      DS    0H
         CL    3,=F'255'
         BC    13,L15
         L     15,152(,13)
         BALR  14,15
         DC    AL1(5),AL3(12)
L15      DS    0H
         STC   3,0(,2)
L11      DS    0H
         L     15,2964(,10)
         C     15,0(,9)
         BC    8,L6
         A     15,=F'1'
         ST    15,2964(,10)
         BC    15,L7
L6       DS    0H
         LA    9,4(,9)
         LA    9,3072(,10)
         LM    10,14,3052(10)
         BCR   15,14
Q5       EQU   2960
         LTORG
R5       EQU   *
         DROP  12,11
* count
P16      DS    0H
         LR    1,10
         LR    10,9
         S     10,144(,13)
         STM   11,14,3056(10)
         ST    1,3052(,10)
         ST    0,3048(,10)
         LR    12,15
         LA    11,2048(,12)
         LA    11,2048(,11)
         USING P16,12,11
         LA    9,Q16-0(10)
         C     9,148(,13)
         BC    10,*+14
         L     15,152(,13)
         BALR  14,15
         DC    AL1(25),AL3(17)
         LA    14,2960(,10)
         L     1,3072(,10)
         MVC   0(8,14),0(1)
         SLR   2,2
         ST    2,2952(,10)
         LA    2,1
         LA    3,8
         S     9,=F'4'
         ST    3,0(,9)
         LR    15,2
         LR    14,3
         CR    2,3
         BC    2,L17
         ST    15,2956(,10)
L18      DS    0H
         L     2,2956(,10)
         BCTR  2,0
         CL    2,=F'8'
         BC    4,L19
         L     15,152(,13)
         BALR  14,15
         DC    AL1(4),AL3(19)
L19      DS    0H
         LA    1,2960(,10)
         AR    2,1
         IC    2,0(,2)
         N     2,=F'255'
         L     3,3076(,10)
         CR    2,3
         LA    2,1
         BC    8,*+6
         SLR   2,2
         LTR   2,2
         BC    8,L20
         L     2,2952(,10)
         A     2,=F'1'
         BC    14,L21
         L     15,152(,13)
         BALR  14,15
         DC    AL1(19),AL3(19)
L21      DS    0H
         ST    2,2952(,10)
L20      DS    0H
         L     15,2956(,10)
         C     15,0(,9)
         BC    8,L17
         A     15,=F'1'
         ST    15,2956(,10)
         BC    15,L18
L17      DS    0H
         LA    9,4(,9)
         L     2,2952(,10)
         ST    2,3040(,10)
         L     15,3040(,10)
         LA    9,3072(,10)
         LM    10,14,3052(10)
         BCR   15,14
Q16      EQU   2952
         LTORG
R16      EQU   *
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
K22      EQU   *
         LR    9,15
         LR    10,9
         S     10,144(,13)
         LA    9,Q1-0(10)
         LA    14,432(,13)
         L     1,=A(G23)
         MVC   0(8,14),0(1)
         LA    14,440(,13)
         LA    1,432(,13)
         MVC   0(8,14),0(1)
         LA    2,440(,13)
         S     9,=F'4'
         ST    2,0(,9)
         LR    0,10
         L     15,=A(P5)
         BALR  14,15
K24      EQU   *
         LA    9,4(,9)
         LA    2,8
         LA    15,432(,13)
         ST    15,80(,13)
         LA    15,8
         ST    15,84(,13)
         ST    2,88(,13)
         LA    15,344(,13)
         ST    15,92(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRS)
         BALR  14,15
K25      EQU   *
         LA    2,106
         LA    3,1
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRC)
         BALR  14,15
K26      EQU   *
         LA    2,8
         LA    15,440(,13)
         ST    15,80(,13)
         LA    15,8
         ST    15,84(,13)
         ST    2,88(,13)
         LA    15,344(,13)
         ST    15,92(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRS)
         BALR  14,15
K27      EQU   *
         LA    2,106
         LA    3,1
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRC)
         BALR  14,15
K28      EQU   *
         LA    15,344(,13)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
K29      EQU   *
         LA    2,432(,13)
         LA    3,129
         S     9,=F'8'
         ST    2,0(,9)
         ST    3,4(,9)
         LR    0,10
         L     15,=A(P16)
         BALR  14,15
K30      EQU   *
         LA    9,8(,9)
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
         LA    2,64
         LA    3,1
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRC)
         BALR  14,15
K32      EQU   *
         LA    2,440(,13)
         LA    3,193
         S     9,=F'8'
         ST    2,0(,9)
         ST    3,4(,9)
         LR    0,10
         L     15,=A(P16)
         BALR  14,15
K33      EQU   *
         LA    9,8(,9)
         LR    2,15
         LA    3,1
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
         BALR  14,15
K34      EQU   *
         LA    15,344(,13)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
K35      EQU   *
         CLC   432(8,13),440(13)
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
K36      EQU   *
         CLC   432(8,13),440(13)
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
K37      EQU   *
         L     15,=A(G38)
         CLC   432(8,13),0(15)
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
K39      EQU   *
         L     1,=A(G40)
         CLC   0(8,1),432(13)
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
K41      EQU   *
         LA    15,344(,13)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
K42      EQU   *
         LA    2,8
         LA    3,1
         S     9,=F'4'
         ST    3,0(,9)
         LR    15,2
         LR    14,3
         CR    2,3
         BC    4,L43
         ST    15,448(,13)
L44      DS    0H
         L     2,448(,13)
         BCTR  2,0
         CL    2,=F'8'
         BC    4,L45
         L     15,152(,13)
         BALR  14,15
         DC    AL1(4),AL3(31)
L45      DS    0H
         LA    1,432(,13)
         AR    2,1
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
K46      EQU   *
         L     15,448(,13)
         C     15,0(,9)
         BC    8,L43
         BCTR  15,0
         ST    15,448(,13)
         BC    15,L44
L43      DS    0H
         LA    9,4(,9)
         LA    15,344(,13)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
K47      EQU   *
         LA    1,80(,13)
         L     15,=V(P7@DONE)
         BALR  14,15
K48      EQU   *
         L     13,4(,13)
         LM    14,12,12(13)
         SLR   15,15
         BCR   15,14
Q1       EQU   2968
         LTORG
R1       EQU   *
         DROP  12,11
PASLINE  CSECT
         DC    A(K22),F'21',A(K24),F'26',A(K25),F'27',A(K26),F'27'
         DC    A(K27),F'27',A(K28),F'27',A(K29),F'27',A(K30),F'28'
         DC    A(K31),F'28',A(K32),F'28',A(K33),F'28',A(K34),F'28'
         DC    A(K35),F'28',A(K36),F'29',A(K37),F'29',A(K39),F'29'
         DC    A(K41),F'30',A(K42),F'30',A(K46),F'31',A(K47),F'32'
         DC    A(K48),F'33'
         DC    A(0)
PASDATA  CSECT
G23      DC    X'8281958195814040'
G38      DC    X'8281958195814040'
G40      DC    X'8197979385404040'
PASRTAB  DC    F'3'
         DC    A(P5,R5),AL1(6)
         DC    X'E4D7C3C1E2C540404040404040404040'
         DC    X'404040404040404040404040404040'
         DC    A(P16,R16),AL1(5)
         DC    X'C3D6E4D5E34040404040404040404040'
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
         DS    4X
GLOBSIZE EQU   *-PASGLOB
         END   P7@GO
* pasc370: 0 errors
