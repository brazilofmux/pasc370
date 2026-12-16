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
* first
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
         C     9,148(,13)
         BC    10,*+14
         L     15,152(,13)
         BALR  14,15
         DC    AL1(25),AL3(8)
         LA    2,7
         L     15,=A(G8)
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
K9       EQU   *
         L     1,=V(P7EXCODE)
         LH    2,0(,1)
         SLR   3,3
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
         BALR  14,15
K10      EQU   *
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
K11      EQU   *
         L     1,=V(P7ERADDR)
         L     2,0(,1)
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
K12      EQU   *
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
K13      EQU   *
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@TEND)
         BALR  14,15
K14      EQU   *
         LA    15,9
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@IOCHK)
         BALR  14,15
K15      EQU   *
         L     1,=V(P7EXCODE)
         LH    2,0(,1)
         LA    3,200
         CR    2,3
         LA    2,1
         BC    8,*+6
         SLR   2,2
         LTR   2,2
         BC    8,L16
         LA    2,7
         L     15,=A(G17)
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
         LA    15,11
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@IOCHK)
         BALR  14,15
K21      EQU   *
         SLR   2,2
         L     1,=V(P7ERADDR)
         ST    2,0(,1)
         LA    2,7
         L     1,=V(P7EXCODE)
         STH   2,0(,1)
L16      DS    0H
         L     2,944(,13)
         L     1,=V(P7EXPROC)
         ST    2,0(,1)
B7       EQU   P6
L7       DS    0H
         LA    9,Q6-0(10)
         LA    9,3072(,10)
         LM    10,14,3052(10)
         BCR   15,14
Q6       EQU   2968
         LTORG
R6       EQU   *
         DROP  12,11
* second
P22      DS    0H
         LR    1,10
         LR    10,9
         S     10,144(,13)
         STM   11,14,3056(10)
         ST    1,3052(,10)
         ST    0,3048(,10)
         LR    12,15
         LA    11,2048(,12)
         LA    11,2048(,11)
         USING P22,12,11
         LA    9,Q22-0(10)
         C     9,148(,13)
         BC    10,*+14
         L     15,152(,13)
         BALR  14,15
         DC    AL1(25),AL3(18)
         LA    2,8
         L     15,=A(G24)
         ST    15,80(,13)
         LA    15,8
         ST    15,84(,13)
         ST    2,88(,13)
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,92(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRS)
         BALR  14,15
K25      EQU   *
         L     1,=V(P7EXCODE)
         LH    2,0(,1)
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
         LA    15,19
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@IOCHK)
         BALR  14,15
K29      EQU   *
         L     2,952(,13)
         L     1,=V(P7EXPROC)
         ST    2,0(,1)
B23      EQU   P22
L23      DS    0H
         LA    9,Q22-0(10)
         LA    9,3072(,10)
         LM    10,14,3052(10)
         BCR   15,14
Q22      EQU   2968
         LTORG
R22      EQU   *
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
K30      EQU   *
         LR    9,15
         LR    10,9
         S     10,144(,13)
         LA    9,Q1-0(10)
         LA    15,1
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@MODE)
         BALR  14,15
K31      EQU   *
         L     1,=V(P7EXPROC)
         L     2,0(,1)
         ST    2,944(,13)
         L     2,=A(P6)
         L     1,=V(P7EXPROC)
         ST    2,0(,1)
         L     1,=V(P7EXPROC)
         L     2,0(,1)
         ST    2,952(,13)
         L     2,=A(P22)
         L     1,=V(P7EXPROC)
         ST    2,0(,1)
         LA    2,4
         L     15,=A(G33)
         ST    15,80(,13)
         LA    15,4
         ST    15,84(,13)
         ST    2,88(,13)
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,92(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRS)
         BALR  14,15
K34      EQU   *
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
K35      EQU   *
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@TEND)
         BALR  14,15
K36      EQU   *
         LA    15,25
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@IOCHK)
         BALR  14,15
K37      EQU   *
         SLR   2,2
         STH   2,968(,13)
         LH    2,968(,13)
         LA    3,10
         LTR   2,2
         BC    7,L38
         L     15,152(,13)
         BALR  14,15
         DC    AL1(3),AL3(27)
L38      DS    0H
         C     2,=F'-1'
         BC    7,L39
         LCR   3,3
         BC    15,L40
L39      DS    0H
         LR    0,3
         SRDA  0,32
         DR    0,2
         LR    3,1
L40      DS    0H
         LR    2,3
         SLL   2,16
         SRA   2,16
         STH   2,960(,13)
         LA    2,11
         L     15,=A(G41)
         ST    15,80(,13)
         LA    15,11
         ST    15,84(,13)
         ST    2,88(,13)
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,92(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRS)
         BALR  14,15
K42      EQU   *
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
K43      EQU   *
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@TEND)
         BALR  14,15
K44      EQU   *
         LA    15,28
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@IOCHK)
         BALR  14,15
K45      EQU   *
B32      EQU   P1
L32      DS    0H
         LA    9,Q1-0(10)
         LA    1,80(,13)
         L     15,=V(P7@DONE)
         BALR  14,15
K46      EQU   *
         L     13,4(,13)
         LM    14,12,12(13)
         SLR   15,15
         BCR   15,14
Q1       EQU   2968
         LTORG
R1       EQU   *
         DROP  12,11
PASLINE  CSECT
         DC    A(K9),F'9',A(K10),F'9',A(K11),F'9',A(K12),F'9'
         DC    A(K13),F'9',A(K14),F'9',A(K15),F'9',A(K18),F'11'
         DC    A(K19),F'11',A(K20),F'11',A(K21),F'11',A(K25),F'19'
         DC    A(K26),F'19',A(K27),F'19',A(K28),F'19',A(K29),F'19'
         DC    A(K30),F'21',A(K31),F'21',A(K34),F'25',A(K35),F'25'
         DC    A(K36),F'25',A(K37),F'25',A(K42),F'28',A(K43),F'28'
         DC    A(K44),F'28',A(K45),F'28',A(K46),F'29'
         DC    A(0)
PASDATA  CSECT
G8       DC    X'868999A2A37A4000'
G17      DC    X'8881958493858400'
G24      DC    X'A285839695847A4000'
G33      DC    X'9481899500'
G41      DC    X'9596A3409985818388858400'
PASRTAB  DC    F'3'
         DC    A(P6,R6),AL1(5)
         DC    X'C6C9D9E2E34040404040404040404040'
         DC    X'404040404040404040404040404040'
         DC    A(P22,R22),AL1(6)
         DC    X'E2C5C3D6D5C440404040404040404040'
         DC    X'404040404040404040404040404040'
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
GLOBSIZE EQU   *-PASGLOB
         END   P7@GO
* pasc370: 0 errors
