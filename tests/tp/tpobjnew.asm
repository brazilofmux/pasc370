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
* n.init
P2       DS    0H
         LR    1,10
         LR    10,9
         S     10,144(,13)
         STM   11,14,3056(10)
         ST    1,3052(,10)
         ST    0,3048(,10)
         LR    12,15
         LA    11,2048(,12)
         LA    11,2048(,11)
         USING P2,12,11
         LA    9,Q2-0(10)
         C     9,148(,13)
         BC    10,*+14
         L     15,152(,13)
         BALR  14,15
         DC    AL1(25),AL3(19)
         LA    15,1
         ST    15,3040(,10)
         LH    2,3078(,10)
         SLR   3,3
         CR    2,3
         LA    2,1
         BC    8,*+6
         SLR   2,2
         LTR   2,2
         BC    8,L12
         LA    15,0
         ST    15,3040(,10)
         BC    15,L11
L12      DS    0H
         LH    2,992(,13)
         A     2,=F'1'
         SLL   2,16
         SRA   2,16
         STH   2,992(,13)
         L     2,3072(,10)
         LH    3,3078(,10)
         STH   3,4(,2)
         L     2,3072(,10)
         L     3,3080(,10)
         ST    3,0(,2)
B11      EQU   P2
L11      DS    0H
         LA    9,Q2-0(10)
         L     15,3040(,10)
         LA    9,3072(,10)
         LM    10,14,3052(10)
         BCR   15,14
Q2       EQU   2968
         LTORG
R2       EQU   *
         DROP  12,11
* n.done
P3       DS    0H
         LR    1,10
         LR    10,9
         S     10,144(,13)
         STM   11,14,3056(10)
         ST    1,3052(,10)
         ST    0,3048(,10)
         LR    12,15
         LA    11,2048(,12)
         LA    11,2048(,11)
         USING P3,12,11
         LA    9,Q3-0(10)
         C     9,148(,13)
         BC    10,*+14
         L     15,152(,13)
         BALR  14,15
         DC    AL1(25),AL3(27)
         L     2,3072(,10)
         L     2,0(,2)
         SLR   3,3
         CR    2,3
         LA    2,1
         BC    7,*+6
         SLR   2,2
         LTR   2,2
         BC    8,L14
         L     2,3072(,10)
         L     2,0(,2)
         S     9,=F'8'
         ST    2,0(,9)
         L     2,0(,9)
         L     2,6(,2)
         L     2,8(,2)
         S     9,=F'8'
         ST    2,0(,9)
         L     2,8(,9)
         S     9,=F'4'
         ST    2,0(,9)
         L     15,4(,9)
         LR    0,10
         BALR  14,15
K15      EQU   *
         LA    9,4(,9)
         L     15,8(,9)
         ST    15,80(,13)
         LA    15,28
         ST    15,84(,13)
         LA    1,80(,13)
         L     15,=V(P7@DISP)
         BALR  14,15
K16      EQU   *
         LA    9,16(,9)
L14      DS    0H
         L     2,3072(,10)
         LH    2,4(,2)
         SLR   3,3
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
         BALR  14,15
K17      EQU   *
         LA    2,64
         LA    3,1
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRC)
         BALR  14,15
K18      EQU   *
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@TEND)
         BALR  14,15
K19      EQU   *
         LA    15,29
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@IOCHK)
         BALR  14,15
K20      EQU   *
B13      EQU   P3
L13      DS    0H
         LA    9,Q3-0(10)
         LA    9,3072(,10)
         LM    10,14,3052(10)
         BCR   15,14
Q3       EQU   2968
         LTORG
R3       EQU   *
         DROP  12,11
* byvar
P21      DS    0H
         LR    1,10
         LR    10,9
         S     10,144(,13)
         STM   11,14,3056(10)
         ST    1,3052(,10)
         ST    0,3048(,10)
         LR    12,15
         LA    11,2048(,12)
         LA    11,2048(,11)
         USING P21,12,11
         LA    9,Q21-0(10)
         C     9,148(,13)
         BC    10,*+14
         L     15,152(,13)
         BALR  14,15
         DC    AL1(25),AL3(33)
         L     2,3072(,10)
         S     9,=F'8'
         ST    2,0(,9)
         LA    15,10
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@NEW)
         BALR  14,15
K23      EQU   *
         LR    2,15
         S     9,=F'8'
         ST    2,0(,9)
         L     2,0(,9)
         L     3,=A(G4)
         ST    3,6(,2)
         L     2,0(,9)
         SLR   3,3
         L     4,3072(,10)
         L     4,0(,4)
         S     9,=F'12'
         ST    2,0(,9)
         ST    3,4(,9)
         ST    4,8(,9)
         L     1,3048(,10)
         LR    0,1
         L     15,=A(P2)
         BALR  14,15
K24      EQU   *
         LA    9,12(,9)
         LR    2,15
         LTR   2,2
         BC    7,L25
         L     15,0(,9)
         ST    15,80(,13)
         LA    15,34
         ST    15,84(,13)
         LA    1,80(,13)
         L     15,=V(P7@DISP)
         BALR  14,15
K26      EQU   *
         SR    15,15
         ST    15,0(,9)
L25      DS    0H
         L     2,8(,9)
         L     3,0(,9)
         ST    3,0(,2)
         LA    9,16(,9)
         L     2,3072(,10)
         L     2,0(,2)
         SLR   3,3
         CR    2,3
         LA    2,1
         BC    8,*+6
         SLR   2,2
         SLR   3,3
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRB)
         BALR  14,15
K27      EQU   *
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
K28      EQU   *
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@TEND)
         BALR  14,15
K29      EQU   *
         LA    15,35
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@IOCHK)
         BALR  14,15
K30      EQU   *
         L     2,3072(,10)
         S     9,=F'8'
         ST    2,0(,9)
         LA    15,10
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@NEW)
         BALR  14,15
K31      EQU   *
         LR    2,15
         S     9,=F'8'
         ST    2,0(,9)
         L     2,0(,9)
         L     3,=A(G4)
         ST    3,6(,2)
         L     2,0(,9)
         LA    3,4
         L     4,3072(,10)
         L     4,0(,4)
         S     9,=F'12'
         ST    2,0(,9)
         ST    3,4(,9)
         ST    4,8(,9)
         L     1,3048(,10)
         LR    0,1
         L     15,=A(P2)
         BALR  14,15
K32      EQU   *
         LA    9,12(,9)
         LR    2,15
         LTR   2,2
         BC    7,L33
         L     15,0(,9)
         ST    15,80(,13)
         LA    15,36
         ST    15,84(,13)
         LA    1,80(,13)
         L     15,=V(P7@DISP)
         BALR  14,15
K34      EQU   *
         SR    15,15
         ST    15,0(,9)
L33      DS    0H
         L     2,8(,9)
         L     3,0(,9)
         ST    3,0(,2)
         LA    9,16(,9)
         L     2,3072(,10)
         L     2,0(,2)
         LTR   2,2
         BC    7,L35
         L     15,152(,13)
         BALR  14,15
         DC    AL1(6),AL3(37)
L35      DS    0H
         L     2,0(,2)
         SLR   3,3
         CR    2,3
         LA    2,1
         BC    8,*+6
         SLR   2,2
         SLR   3,3
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRB)
         BALR  14,15
K36      EQU   *
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
K37      EQU   *
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@TEND)
         BALR  14,15
K38      EQU   *
         LA    15,37
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@IOCHK)
         BALR  14,15
K39      EQU   *
B22      EQU   P21
L22      DS    0H
         LA    9,Q21-0(10)
         LA    9,3072(,10)
         LM    10,14,3052(10)
         BCR   15,14
Q21      EQU   2968
         LTORG
R21      EQU   *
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
K40      EQU   *
         LR    9,15
         LR    10,9
         S     10,144(,13)
         LA    9,Q1-0(10)
         LA    15,1
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@MODE)
         BALR  14,15
K41      EQU   *
         SLR   2,2
         ST    2,944(,13)
         SLR   2,2
         STH   2,992(,13)
         LA    2,1
         LA    3,4
         S     9,=F'4'
         ST    3,0(,9)
         LR    15,2
         LR    14,3
         CR    2,3
         BC    2,L43
         STH   15,984(,13)
L44      DS    0H
         LA    15,10
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@NEW)
         BALR  14,15
K46      EQU   *
         LR    2,15
         S     9,=F'8'
         ST    2,0(,9)
         L     2,0(,9)
         L     3,=A(G4)
         ST    3,6(,2)
         L     2,0(,9)
         LH    3,984(,13)
         L     4,944(,13)
         S     9,=F'12'
         ST    2,0(,9)
         ST    3,4(,9)
         ST    4,8(,9)
         LR    0,10
         L     15,=A(P2)
         BALR  14,15
K47      EQU   *
         LA    9,12(,9)
         LR    2,15
         LTR   2,2
         BC    7,L48
         L     15,0(,9)
         ST    15,80(,13)
         LA    15,43
         ST    15,84(,13)
         LA    1,80(,13)
         L     15,=V(P7@DISP)
         BALR  14,15
K49      EQU   *
         SR    15,15
         ST    15,0(,9)
L48      DS    0H
         L     2,0(,9)
         ST    2,944(,13)
         LA    9,8(,9)
L45      DS    0H
         LH    15,984(,13)
         C     15,0(,9)
         BC    8,L43
         A     15,=F'1'
         STH   15,984(,13)
         BC    15,L44
L43      DS    0H
         LA    9,4(,9)
         L     2,944(,13)
         S     9,=F'8'
         ST    2,0(,9)
         L     2,0(,9)
         L     2,6(,2)
         L     2,8(,2)
         S     9,=F'8'
         ST    2,0(,9)
         L     2,8(,9)
         S     9,=F'4'
         ST    2,0(,9)
         L     15,4(,9)
         LR    0,10
         BALR  14,15
K50      EQU   *
         LA    9,4(,9)
         L     15,8(,9)
         ST    15,80(,13)
         LA    15,44
         ST    15,84(,13)
         LA    1,80(,13)
         L     15,=V(P7@DISP)
         BALR  14,15
K51      EQU   *
         LA    9,16(,9)
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
K52      EQU   *
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@TEND)
         BALR  14,15
K53      EQU   *
         LA    15,45
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@IOCHK)
         BALR  14,15
K54      EQU   *
         LA    2,2
         STH   2,984(,13)
         LH    2,984(,13)
         BCTR  2,0
         SLL   2,2
         LA    1,952(,13)
         AR    2,1
         S     9,=F'8'
         ST    2,0(,9)
         LA    15,10
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@NEW)
         BALR  14,15
K55      EQU   *
         LR    2,15
         S     9,=F'8'
         ST    2,0(,9)
         L     2,0(,9)
         L     3,=A(G4)
         ST    3,6(,2)
         L     2,0(,9)
         LA    3,5
         SLR   4,4
         S     9,=F'12'
         ST    2,0(,9)
         ST    3,4(,9)
         ST    4,8(,9)
         LR    0,10
         L     15,=A(P2)
         BALR  14,15
K56      EQU   *
         LA    9,12(,9)
         LR    2,15
         LTR   2,2
         BC    7,L57
         L     15,0(,9)
         ST    15,80(,13)
         LA    15,47
         ST    15,84(,13)
         LA    1,80(,13)
         L     15,=V(P7@DISP)
         BALR  14,15
K58      EQU   *
         SR    15,15
         ST    15,0(,9)
L57      DS    0H
         L     2,8(,9)
         L     3,0(,9)
         ST    3,0(,2)
         LA    9,16(,9)
         LH    2,992(,13)
         SLR   3,3
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
         BALR  14,15
K59      EQU   *
         LA    2,64
         LA    3,1
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRC)
         BALR  14,15
K60      EQU   *
         L     2,956(,13)
         LTR   2,2
         BC    7,L61
         L     15,152(,13)
         BALR  14,15
         DC    AL1(6),AL3(48)
L61      DS    0H
         LH    2,4(,2)
         SLR   3,3
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
         BALR  14,15
K62      EQU   *
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
K63      EQU   *
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@TEND)
         BALR  14,15
K64      EQU   *
         LA    15,48
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@IOCHK)
         BALR  14,15
K65      EQU   *
         LH    2,984(,13)
         BCTR  2,0
         SLL   2,2
         LA    1,952(,13)
         AR    2,1
         S     9,=F'8'
         ST    2,0(,9)
         LA    15,10
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@NEW)
         BALR  14,15
K66      EQU   *
         LR    2,15
         S     9,=F'8'
         ST    2,0(,9)
         L     2,0(,9)
         L     3,=A(G4)
         ST    3,6(,2)
         L     2,0(,9)
         SLR   3,3
         SLR   4,4
         S     9,=F'12'
         ST    2,0(,9)
         ST    3,4(,9)
         ST    4,8(,9)
         LR    0,10
         L     15,=A(P2)
         BALR  14,15
K67      EQU   *
         LA    9,12(,9)
         LR    2,15
         LTR   2,2
         BC    7,L68
         L     15,0(,9)
         ST    15,80(,13)
         LA    15,49
         ST    15,84(,13)
         LA    1,80(,13)
         L     15,=V(P7@DISP)
         BALR  14,15
K69      EQU   *
         SR    15,15
         ST    15,0(,9)
L68      DS    0H
         L     2,8(,9)
         L     3,0(,9)
         ST    3,0(,2)
         LA    9,16(,9)
         L     2,956(,13)
         SLR   3,3
         CR    2,3
         LA    2,1
         BC    8,*+6
         SLR   2,2
         SLR   3,3
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRB)
         BALR  14,15
K70      EQU   *
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
K71      EQU   *
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@TEND)
         BALR  14,15
K72      EQU   *
         LA    15,50
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@IOCHK)
         BALR  14,15
K73      EQU   *
         LA    15,4
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@NEW)
         BALR  14,15
K74      EQU   *
         LR    2,15
         ST    2,976(,13)
         L     2,976(,13)
         LTR   2,2
         BC    7,L75
         L     15,152(,13)
         BALR  14,15
         DC    AL1(6),AL3(52)
L75      DS    0H
         L     3,956(,13)
         ST    3,0(,2)
         L     2,976(,13)
         LTR   2,2
         BC    7,L76
         L     15,152(,13)
         BALR  14,15
         DC    AL1(6),AL3(53)
L76      DS    0H
         S     9,=F'8'
         ST    2,0(,9)
         LA    15,10
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@NEW)
         BALR  14,15
K77      EQU   *
         LR    2,15
         S     9,=F'8'
         ST    2,0(,9)
         L     2,0(,9)
         L     3,=A(G4)
         ST    3,6(,2)
         L     2,0(,9)
         LA    3,6
         L     4,976(,13)
         LTR   4,4
         BC    7,L78
         L     15,152(,13)
         BALR  14,15
         DC    AL1(6),AL3(53)
L78      DS    0H
         L     4,0(,4)
         S     9,=F'12'
         ST    2,0(,9)
         ST    3,4(,9)
         ST    4,8(,9)
         LR    0,10
         L     15,=A(P2)
         BALR  14,15
K79      EQU   *
         LA    9,12(,9)
         LR    2,15
         LTR   2,2
         BC    7,L80
         L     15,0(,9)
         ST    15,80(,13)
         LA    15,53
         ST    15,84(,13)
         LA    1,80(,13)
         L     15,=V(P7@DISP)
         BALR  14,15
K81      EQU   *
         SR    15,15
         ST    15,0(,9)
L80      DS    0H
         L     2,8(,9)
         L     3,0(,9)
         ST    3,0(,2)
         LA    9,16(,9)
         L     2,976(,13)
         LTR   2,2
         BC    7,L82
         L     15,152(,13)
         BALR  14,15
         DC    AL1(6),AL3(54)
L82      DS    0H
         L     2,0(,2)
         LTR   2,2
         BC    7,L83
         L     15,152(,13)
         BALR  14,15
         DC    AL1(6),AL3(54)
L83      DS    0H
         LH    2,4(,2)
         SLR   3,3
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
         BALR  14,15
K84      EQU   *
         LA    2,64
         LA    3,1
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRC)
         BALR  14,15
K85      EQU   *
         L     2,976(,13)
         LTR   2,2
         BC    7,L86
         L     15,152(,13)
         BALR  14,15
         DC    AL1(6),AL3(54)
L86      DS    0H
         L     2,0(,2)
         LTR   2,2
         BC    7,L87
         L     15,152(,13)
         BALR  14,15
         DC    AL1(6),AL3(54)
L87      DS    0H
         L     2,0(,2)
         SLR   3,3
         CR    2,3
         LA    2,1
         BC    8,*+6
         SLR   2,2
         SLR   3,3
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRB)
         BALR  14,15
K88      EQU   *
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
K89      EQU   *
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@TEND)
         BALR  14,15
K90      EQU   *
         LA    15,54
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@IOCHK)
         BALR  14,15
K91      EQU   *
         LA    15,10
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@NEW)
         BALR  14,15
K92      EQU   *
         LR    2,15
         S     9,=F'8'
         ST    2,0(,9)
         L     2,0(,9)
         L     3,=A(G4)
         ST    3,6(,2)
         L     2,0(,9)
         SLR   3,3
         SLR   4,4
         S     9,=F'12'
         ST    2,0(,9)
         ST    3,4(,9)
         ST    4,8(,9)
         LR    0,10
         L     15,=A(P2)
         BALR  14,15
K93      EQU   *
         LA    9,12(,9)
         LR    2,15
         LTR   2,2
         BC    7,L94
         L     15,0(,9)
         ST    15,80(,13)
         LA    15,56
         ST    15,84(,13)
         LA    1,80(,13)
         L     15,=V(P7@DISP)
         BALR  14,15
K95      EQU   *
         SR    15,15
         ST    15,0(,9)
L94      DS    0H
         L     2,0(,9)
         ST    2,968(,13)
         LA    9,8(,9)
         L     2,968(,13)
         SLR   3,3
         CR    2,3
         LA    2,1
         BC    8,*+6
         SLR   2,2
         SLR   3,3
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRB)
         BALR  14,15
K96      EQU   *
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
K97      EQU   *
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@TEND)
         BALR  14,15
K98      EQU   *
         LA    15,57
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@IOCHK)
         BALR  14,15
K99      EQU   *
         LA    2,944(,13)
         S     9,=F'4'
         ST    2,0(,9)
         LR    0,10
         L     15,=A(P21)
         BALR  14,15
K100     EQU   *
         LA    9,4(,9)
B42      EQU   P1
L42      DS    0H
         LA    9,Q1-0(10)
         LA    1,80(,13)
         L     15,=V(P7@DONE)
         BALR  14,15
K101     EQU   *
         L     13,4(,13)
         LM    14,12,12(13)
         SLR   15,15
         BCR   15,14
Q1       EQU   2968
         LTORG
R1       EQU   *
         DROP  12,11
PASLINE  CSECT
         DC    A(K15),F'28',A(K16),F'28',A(K17),F'29',A(K18),F'29'
         DC    A(K19),F'29',A(K20),F'29',A(K23),F'34',A(K24),F'34'
         DC    A(K26),F'34',A(K27),F'35',A(K28),F'35',A(K29),F'35'
         DC    A(K30),F'35',A(K31),F'36',A(K32),F'36',A(K34),F'36'
         DC    A(K36),F'37',A(K37),F'37',A(K38),F'37',A(K39),F'37'
         DC    A(K40),F'38',A(K41),F'38',A(K46),F'43',A(K47),F'43'
         DC    A(K49),F'43',A(K50),F'44',A(K51),F'44',A(K52),F'45'
         DC    A(K53),F'45',A(K54),F'45',A(K55),F'47',A(K56),F'47'
         DC    A(K58),F'47',A(K59),F'48',A(K60),F'48',A(K62),F'48'
         DC    A(K63),F'48',A(K64),F'48',A(K65),F'48',A(K66),F'49'
         DC    A(K67),F'49',A(K69),F'49',A(K70),F'50',A(K71),F'50'
         DC    A(K72),F'50',A(K73),F'50',A(K74),F'51',A(K77),F'53'
         DC    A(K79),F'53',A(K81),F'53',A(K84),F'54',A(K85),F'54'
         DC    A(K88),F'54',A(K89),F'54',A(K90),F'54',A(K91),F'54'
         DC    A(K92),F'56',A(K93),F'56',A(K95),F'56',A(K96),F'57'
         DC    A(K97),F'57',A(K98),F'57',A(K99),F'57',A(K100),F'59'
         DC    A(K101),F'60'
         DC    A(0)
PASDATA  CSECT
G4 DS    0F
         DC    F'10',F'-10'
         DC    A(P3)
PASRTAB  DC    F'4'
         DC    A(P2,R2),AL1(6)
         DC    X'D54BC9D5C9E340404040404040404040'
         DC    X'404040404040404040404040404040'
         DC    A(P3,R3),AL1(6)
         DC    X'D54BC4D6D5C540404040404040404040'
         DC    X'404040404040404040404040404040'
         DC    A(P21,R21),AL1(5)
         DC    X'C2E8E5C1D94040404040404040404040'
         DC    X'404040404040404040404040404040'
         DC    A(P1,R1),AL1(16)
         DC    X'A3888540948189954097999687998194'
         DC    X'404040404040404040404040404040'
PASGLOB  CSECT
G5       DS    0D
         DS    4X
G6       DS    0D
         DS    12X
G7       DS    0D
         DS    4X
G8       DS    0D
         DS    4X
G9       DS    0D
         DS    4X
G10      DS    0D
         DS    4X
GLOBSIZE EQU   *-PASGLOB
         END   P7@GO
* pasc370: 0 errors
