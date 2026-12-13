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
K4       EQU   *
         LR    9,15
         LR    10,9
         S     10,144(,13)
         LA    9,Q1-0(10)
         LA    15,1
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@MODE)
         BALR  14,15
K5       EQU   *
         LA    15,6
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@NEW)
         BALR  14,15
K7       EQU   *
         LR    2,15
         ST    2,944(,13)
         L     2,944(,13)
         LTR   2,2
         BC    7,L8
         L     15,152(,13)
         BALR  14,15
         DC    AL1(6),AL3(10)
L8       DS    0H
         LA    3,1
         STH   3,0(,2)
         L     2,944(,13)
         LTR   2,2
         BC    7,L9
         L     15,152(,13)
         BALR  14,15
         DC    AL1(6),AL3(10)
L9       DS    0H
         LA    3,255
         STC   3,2(,2)
         L     2,944(,13)
         LTR   2,2
         BC    7,L10
         L     15,152(,13)
         BALR  14,15
         DC    AL1(6),AL3(10)
L10      DS    0H
         L     3,=F'-128'
         STC   3,3(,2)
         L     2,944(,13)
         LTR   2,2
         BC    7,L11
         L     15,152(,13)
         BALR  14,15
         DC    AL1(6),AL3(10)
L11      DS    0H
         SLR   3,3
         STH   3,4(,2)
         L     2,944(,13)
         LTR   2,2
         BC    7,L12
         L     15,152(,13)
         BALR  14,15
         DC    AL1(6),AL3(11)
L12      DS    0H
         IC    2,2(,2)
         N     2,=F'255'
         A     2,=F'1'
         N     2,=F'255'
         SLR   3,3
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
         BALR  14,15
K13      EQU   *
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
K14      EQU   *
         L     2,944(,13)
         LTR   2,2
         BC    7,L15
         L     15,152(,13)
         BALR  14,15
         DC    AL1(6),AL3(11)
L15      DS    0H
         IC    2,2(,2)
         N     2,=F'255'
         A     2,=F'-1'
         N     2,=F'255'
         SLR   3,3
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
         BALR  14,15
K16      EQU   *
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
K17      EQU   *
         L     2,944(,13)
         LTR   2,2
         BC    7,L18
         L     15,152(,13)
         BALR  14,15
         DC    AL1(6),AL3(11)
L18      DS    0H
         IC    2,3(,2)
         SLL   2,24
         SRA   2,24
         A     2,=F'-1'
         SLL   2,24
         SRA   2,24
         SLR   3,3
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
         BALR  14,15
K19      EQU   *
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
K20      EQU   *
         L     2,944(,13)
         LTR   2,2
         BC    7,L21
         L     15,152(,13)
         BALR  14,15
         DC    AL1(6),AL3(12)
L21      DS    0H
         IC    2,3(,2)
         SLL   2,24
         SRA   2,24
         A     2,=F'1'
         SLL   2,24
         SRA   2,24
         SLR   3,3
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
         BALR  14,15
K22      EQU   *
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
K23      EQU   *
         L     2,944(,13)
         LTR   2,2
         BC    7,L24
         L     15,152(,13)
         BALR  14,15
         DC    AL1(6),AL3(12)
L24      DS    0H
         LH    2,4(,2)
         N     2,=F'65535'
         A     2,=F'-1'
         SLL   2,16
         SRL   2,16
         SLR   3,3
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
         BALR  14,15
K25      EQU   *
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
K26      EQU   *
         L     2,944(,13)
         LTR   2,2
         BC    7,L27
         L     15,152(,13)
         BALR  14,15
         DC    AL1(6),AL3(12)
L27      DS    0H
         LH    2,4(,2)
         N     2,=F'65535'
         A     2,=F'1'
         SLL   2,16
         SRL   2,16
         SLR   3,3
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
         BALR  14,15
K28      EQU   *
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
K29      EQU   *
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@TEND)
         BALR  14,15
K30      EQU   *
         LA    15,12
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@IOCHK)
         BALR  14,15
K31      EQU   *
         SLR   2,2
         STC   2,954(,13)
         LA    2,127
         STC   2,955(,13)
         L     2,=F'65535'
         STH   2,956(,13)
         IC    2,954(,13)
         N     2,=F'255'
         A     2,=F'-1'
         N     2,=F'255'
         SLR   3,3
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
         BALR  14,15
K32      EQU   *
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
K33      EQU   *
         IC    2,955(,13)
         SLL   2,24
         SRA   2,24
         A     2,=F'1'
         SLL   2,24
         SRA   2,24
         SLR   3,3
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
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
         LH    2,956(,13)
         N     2,=F'65535'
         A     2,=F'1'
         SLL   2,16
         SRL   2,16
         SLR   3,3
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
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
         LA    15,15
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@IOCHK)
         BALR  14,15
K39      EQU   *
B6       EQU   P1
L6       DS    0H
         LA    9,Q1-0(10)
         LA    1,80(,13)
         L     15,=V(P7@DONE)
         BALR  14,15
K40      EQU   *
         L     13,4(,13)
         LM    14,12,12(13)
         SLR   15,15
         BCR   15,14
Q1       EQU   2968
         LTORG
R1       EQU   *
         DROP  12,11
PASLINE  CSECT
         DC    A(K4),F'7',A(K5),F'7',A(K7),F'9',A(K13),F'11'
         DC    A(K14),F'11',A(K16),F'11',A(K17),F'11',A(K19),F'11'
         DC    A(K20),F'11',A(K22),F'12',A(K23),F'12',A(K25),F'12'
         DC    A(K26),F'12',A(K28),F'12',A(K29),F'12',A(K30),F'12'
         DC    A(K31),F'12',A(K32),F'14',A(K33),F'14',A(K34),F'14'
         DC    A(K35),F'14',A(K36),F'14',A(K37),F'14',A(K38),F'14'
         DC    A(K39),F'14',A(K40),F'15'
         DC    A(0)
PASDATA  CSECT
PASRTAB  DC    F'1'
         DC    A(P1,R1),AL1(16)
         DC    X'A3888540948189954097999687998194'
         DC    X'404040404040404040404040404040'
PASGLOB  CSECT
G2       DS    0D
         DS    4X
G3       DS    0D
         DS    8X
GLOBSIZE EQU   *-PASGLOB
         END   P7@GO
* pasc370: 0 errors
