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
* obj.init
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
         DC    AL1(25),AL3(12)
         LA    15,1
         ST    15,3040(,10)
         L     2,3072(,10)
         LH    3,3078(,10)
         STH   3,0(,2)
         LH    2,3078(,10)
         SLR   3,3
         CR    2,3
         LA    2,1
         BC    4,*+6
         SLR   2,2
         LTR   2,2
         BC    8,L6
         LA    15,0
         ST    15,3040(,10)
         BC    15,L5
L6       DS    0H
         L     2,3072(,10)
         LH    3,3078(,10)
         LA    4,2
         LR    1,3
         MR    0,4
         LR    3,1
         SLL   3,16
         SRA   3,16
         STH   3,0(,2)
B5       EQU   P2
L5       DS    0H
         LA    9,Q2-0(10)
         L     15,3040(,10)
         LA    9,3072(,10)
         LM    10,14,3052(10)
         BCR   15,14
Q2       EQU   2968
         LTORG
R2       EQU   *
         DROP  12,11
* obj.done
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
         DC    AL1(25),AL3(18)
B7       EQU   P3
L7       DS    0H
         LA    9,Q3-0(10)
         LA    9,3072(,10)
         LM    10,14,3052(10)
         BCR   15,14
Q3       EQU   2968
         LTORG
R3       EQU   *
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
K11      EQU   *
         LR    9,15
         LR    10,9
         S     10,144(,13)
         LA    9,Q1-0(10)
         LA    15,1
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@MODE)
         BALR  14,15
K12      EQU   *
         LA    2,944(,13)
         S     9,=F'8'
         ST    2,0(,9)
         L     2,0(,9)
         L     3,=A(G4)
         ST    3,2(,2)
         L     2,0(,9)
         LA    3,3
         S     9,=F'8'
         ST    2,0(,9)
         ST    3,4(,9)
         LR    0,10
         L     15,=A(P2)
         BALR  14,15
K14      EQU   *
         LA    9,8(,9)
         LR    2,15
         LA    9,8(,9)
         LTR   2,2
         BC    8,L15
         LA    2,3
         L     15,=A(G16)
         ST    15,80(,13)
         LA    15,3
         ST    15,84(,13)
         ST    2,88(,13)
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,92(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRS)
         BALR  14,15
K17      EQU   *
         LH    2,944(,13)
         SLR   3,3
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
         BALR  14,15
K18      EQU   *
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
K19      EQU   *
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@TEND)
         BALR  14,15
K20      EQU   *
         LA    15,22
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@IOCHK)
         BALR  14,15
K21      EQU   *
L15      DS    0H
         LA    2,944(,13)
         S     9,=F'8'
         ST    2,0(,9)
         L     2,0(,9)
         L     3,=A(G4)
         ST    3,2(,2)
         L     2,0(,9)
         L     3,=F'-1'
         S     9,=F'8'
         ST    2,0(,9)
         ST    3,4(,9)
         LR    0,10
         L     15,=A(P2)
         BALR  14,15
K22      EQU   *
         LA    9,8(,9)
         LR    2,15
         X     2,=F'1'
         LA    9,8(,9)
         LTR   2,2
         BC    8,L23
         LA    2,7
         L     15,=A(G24)
         ST    15,80(,13)
         LA    15,7
         ST    15,84(,13)
         ST    2,88(,13)
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,92(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRS)
         BALR  14,15
K25      EQU   *
         LH    2,944(,13)
         SLR   3,3
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
         BALR  14,15
K26      EQU   *
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
K27      EQU   *
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@TEND)
         BALR  14,15
K28      EQU   *
         LA    15,23
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@IOCHK)
         BALR  14,15
K29      EQU   *
L23      DS    0H
         LA    15,6
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@NEW)
         BALR  14,15
K30      EQU   *
         LR    2,15
         S     9,=F'8'
         ST    2,0(,9)
         L     2,0(,9)
         ST    2,952(,13)
         L     2,0(,9)
         L     3,=A(G4)
         ST    3,2(,2)
         L     2,0(,9)
         LA    3,5
         S     9,=F'8'
         ST    2,0(,9)
         ST    3,4(,9)
         LR    0,10
         L     15,=A(P2)
         BALR  14,15
K31      EQU   *
         LA    9,8(,9)
         LR    2,15
         LTR   2,2
         BC    7,L32
         L     15,0(,9)
         ST    15,80(,13)
         LA    15,24
         ST    15,84(,13)
         LA    1,80(,13)
         L     15,=V(P7@DISP)
         BALR  14,15
K33      EQU   *
         SR    15,15
         ST    15,0(,9)
         SLR   2,2
         ST    2,952(,13)
L32      DS    0H
         LA    9,8(,9)
         L     2,952(,13)
         SLR   3,3
         CR    2,3
         LA    2,1
         BC    7,*+6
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
K34      EQU   *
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
K35      EQU   *
         L     2,952(,13)
         LTR   2,2
         BC    7,L36
         L     15,152(,13)
         BALR  14,15
         DC    AL1(6),AL3(24)
L36      DS    0H
         LH    2,0(,2)
         SLR   3,3
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
         BALR  14,15
K37      EQU   *
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
K38      EQU   *
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@TEND)
         BALR  14,15
K39      EQU   *
         LA    15,24
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@IOCHK)
         BALR  14,15
K40      EQU   *
         LA    15,6
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@NEW)
         BALR  14,15
K41      EQU   *
         LR    2,15
         S     9,=F'8'
         ST    2,0(,9)
         L     2,0(,9)
         ST    2,952(,13)
         L     2,0(,9)
         L     3,=A(G4)
         ST    3,2(,2)
         L     2,0(,9)
         L     3,=F'-5'
         S     9,=F'8'
         ST    2,0(,9)
         ST    3,4(,9)
         LR    0,10
         L     15,=A(P2)
         BALR  14,15
K42      EQU   *
         LA    9,8(,9)
         LR    2,15
         LTR   2,2
         BC    7,L43
         L     15,0(,9)
         ST    15,80(,13)
         LA    15,25
         ST    15,84(,13)
         LA    1,80(,13)
         L     15,=V(P7@DISP)
         BALR  14,15
K44      EQU   *
         SR    15,15
         ST    15,0(,9)
         SLR   2,2
         ST    2,952(,13)
L43      DS    0H
         LA    9,8(,9)
         L     2,952(,13)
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
K45      EQU   *
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
K46      EQU   *
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@TEND)
         BALR  14,15
K47      EQU   *
         LA    15,25
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@IOCHK)
         BALR  14,15
K48      EQU   *
         LA    15,6
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@NEW)
         BALR  14,15
K49      EQU   *
         LR    2,15
         S     9,=F'8'
         ST    2,0(,9)
         L     2,0(,9)
         L     3,=A(G4)
         ST    3,2(,2)
         L     2,0(,9)
         LA    3,7
         S     9,=F'8'
         ST    2,0(,9)
         ST    3,4(,9)
         LR    0,10
         L     15,=A(P2)
         BALR  14,15
K50      EQU   *
         LA    9,8(,9)
         LR    2,15
         LTR   2,2
         BC    7,L51
         L     15,0(,9)
         ST    15,80(,13)
         LA    15,26
         ST    15,84(,13)
         LA    1,80(,13)
         L     15,=V(P7@DISP)
         BALR  14,15
K52      EQU   *
         SR    15,15
         ST    15,0(,9)
L51      DS    0H
         L     2,0(,9)
         ST    2,960(,13)
         LA    9,8(,9)
         L     2,960(,13)
         LTR   2,2
         BC    7,L53
         L     15,152(,13)
         BALR  14,15
         DC    AL1(6),AL3(26)
L53      DS    0H
         LH    2,0(,2)
         SLR   3,3
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
         BALR  14,15
K54      EQU   *
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
K55      EQU   *
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@TEND)
         BALR  14,15
K56      EQU   *
         LA    15,26
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@IOCHK)
         BALR  14,15
K57      EQU   *
         LA    15,6
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@NEW)
         BALR  14,15
K58      EQU   *
         LR    2,15
         S     9,=F'8'
         ST    2,0(,9)
         L     2,0(,9)
         L     3,=A(G4)
         ST    3,2(,2)
         L     2,0(,9)
         L     3,=F'-7'
         S     9,=F'8'
         ST    2,0(,9)
         ST    3,4(,9)
         LR    0,10
         L     15,=A(P2)
         BALR  14,15
K59      EQU   *
         LA    9,8(,9)
         LR    2,15
         LTR   2,2
         BC    7,L60
         L     15,0(,9)
         ST    15,80(,13)
         LA    15,27
         ST    15,84(,13)
         LA    1,80(,13)
         L     15,=V(P7@DISP)
         BALR  14,15
K61      EQU   *
         SR    15,15
         ST    15,0(,9)
L60      DS    0H
         L     2,0(,9)
         ST    2,960(,13)
         LA    9,8(,9)
         L     2,960(,13)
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
         LA    15,27
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@IOCHK)
         BALR  14,15
K65      EQU   *
         LA    2,944(,13)
         S     9,=F'8'
         ST    2,0(,9)
         L     2,0(,9)
         L     3,=A(G4)
         ST    3,2(,2)
         L     2,0(,9)
         LA    3,4
         S     9,=F'8'
         ST    2,0(,9)
         ST    3,4(,9)
         LR    0,10
         L     15,=A(P2)
         BALR  14,15
K66      EQU   *
         LA    9,8(,9)
         LR    2,15
         LA    9,8(,9)
         LH    2,944(,13)
         SLR   3,3
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
         BALR  14,15
K67      EQU   *
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
K68      EQU   *
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@TEND)
         BALR  14,15
K69      EQU   *
         LA    15,28
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@IOCHK)
         BALR  14,15
K70      EQU   *
B13      EQU   P1
L13      DS    0H
         LA    9,Q1-0(10)
         LA    1,80(,13)
         L     15,=V(P7@DONE)
         BALR  14,15
K71      EQU   *
         L     13,4(,13)
         LM    14,12,12(13)
         SLR   15,15
         BCR   15,14
Q1       EQU   2968
         LTORG
R1       EQU   *
         DROP  12,11
PASLINE  CSECT
         DC    A(K11),F'20',A(K12),F'20',A(K14),F'22',A(K17),F'22'
         DC    A(K18),F'22',A(K19),F'22',A(K20),F'22',A(K21),F'22'
         DC    A(K22),F'23',A(K25),F'23',A(K26),F'23',A(K27),F'23'
         DC    A(K28),F'23',A(K29),F'23',A(K30),F'24',A(K31),F'24'
         DC    A(K33),F'24',A(K34),F'24',A(K35),F'24',A(K37),F'24'
         DC    A(K38),F'24',A(K39),F'24',A(K40),F'24',A(K41),F'25'
         DC    A(K42),F'25',A(K44),F'25',A(K45),F'25',A(K46),F'25'
         DC    A(K47),F'25',A(K48),F'25',A(K49),F'26',A(K50),F'26'
         DC    A(K52),F'26',A(K54),F'26',A(K55),F'26',A(K56),F'26'
         DC    A(K57),F'26',A(K58),F'27',A(K59),F'27',A(K61),F'27'
         DC    A(K62),F'27',A(K63),F'27',A(K64),F'27',A(K65),F'27'
         DC    A(K66),F'28',A(K67),F'28',A(K68),F'28',A(K69),F'28'
         DC    A(K70),F'28',A(K71),F'29'
         DC    A(0)
PASDATA  CSECT
G4 DS    0F
         DC    F'6',F'-6'
G16      DC    X'96924000'
G24      DC    X'8681899385844000'
PASRTAB  DC    F'3'
         DC    A(P2,R2),AL1(8)
         DC    X'D6C2D14BC9D5C9E34040404040404040'
         DC    X'404040404040404040404040404040'
         DC    A(P3,R3),AL1(8)
         DC    X'D6C2D14BC4D6D5C54040404040404040'
         DC    X'404040404040404040404040404040'
         DC    A(P1,R1),AL1(16)
         DC    X'A3888540948189954097999687998194'
         DC    X'404040404040404040404040404040'
PASGLOB  CSECT
G8       DS    0D
         DS    8X
G9       DS    0D
         DS    4X
G10      DS    0D
         DS    4X
GLOBSIZE EQU   *-PASGLOB
         END   P7@GO
* pasc370: 0 errors
