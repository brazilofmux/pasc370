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
* inc
P4       DS    0H
         LR    1,10
         LR    10,9
         S     10,144(,13)
         STM   11,14,3056(10)
         ST    1,3052(,10)
         ST    0,3048(,10)
         LR    12,15
         LA    11,2048(,12)
         LA    11,2048(,11)
         USING P4,12,11
         LA    9,Q4-0(10)
         C     9,148(,13)
         BC    10,*+14
         L     15,152(,13)
         BALR  14,15
         DC    AL1(25),AL3(9)
         L     2,3072(,10)
         L     3,3072(,10)
         LH    3,0(,3)
         A     3,=F'10'
         SLL   3,16
         SRA   3,16
         STH   3,0(,2)
B5       EQU   P4
L5       DS    0H
         LA    9,Q4-0(10)
         LA    9,3072(,10)
         LM    10,14,3052(10)
         BCR   15,14
Q4       EQU   2968
         LTORG
R4       EQU   *
         DROP  12,11
* writeln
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
         DC    AL1(25),AL3(13)
         LA    2,5
         L     15,=A(G8)
         ST    15,80(,13)
         LA    15,5
         ST    15,84(,13)
         ST    2,88(,13)
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,92(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRS)
         BALR  14,15
K9       EQU   *
         LH    2,3074(,10)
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
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
K11      EQU   *
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@TEND)
         BALR  14,15
K12      EQU   *
         LA    15,14
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@IOCHK)
         BALR  14,15
K13      EQU   *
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
* ord
P14      DS    0H
         LR    1,10
         LR    10,9
         S     10,144(,13)
         STM   11,14,3056(10)
         ST    1,3052(,10)
         ST    0,3048(,10)
         LR    12,15
         LA    11,2048(,12)
         LA    11,2048(,11)
         USING P14,12,11
         LA    9,Q14-0(10)
         C     9,148(,13)
         BC    10,*+14
         L     15,152(,13)
         BALR  14,15
         DC    AL1(25),AL3(17)
         IC    2,3075(,10)
         N     2,=F'255'
         A     2,=F'1'
         STH   2,3040(,10)
B15      EQU   P14
L15      DS    0H
         LA    9,Q14-0(10)
         LH    15,3040(,10)
         LA    9,3072(,10)
         LM    10,14,3052(10)
         BCR   15,14
Q14      EQU   2968
         LTORG
R14      EQU   *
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
K16      EQU   *
         LR    9,15
         LR    10,9
         S     10,144(,13)
         LA    9,Q1-0(10)
         LA    15,1
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@MODE)
         BALR  14,15
K17      EQU   *
         LA    2,129
         STC   2,944(,13)
         LA    2,1
         STH   2,952(,13)
         LA    2,952(,13)
         S     9,=F'4'
         ST    2,0(,9)
         LR    0,10
         L     15,=A(P4)
         BALR  14,15
K19      EQU   *
         LA    9,4(,9)
         LA    2,952(,13)
         LH    3,0(,2)
         A     3,=F'1'
         STH   3,0(,2)
         LH    2,952(,13)
         S     9,=F'4'
         ST    2,0(,9)
         LR    0,10
         L     15,=A(P6)
         BALR  14,15
K20      EQU   *
         LA    9,4(,9)
         IC    2,944(,13)
         N     2,=F'255'
         S     9,=F'4'
         ST    2,0(,9)
         LR    0,10
         L     15,=A(P14)
         BALR  14,15
K21      EQU   *
         LA    9,4(,9)
         LR    2,15
         S     9,=F'4'
         ST    2,0(,9)
         LR    0,10
         L     15,=A(P6)
         BALR  14,15
K22      EQU   *
         LA    9,4(,9)
         IC    2,944(,13)
         N     2,=F'255'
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
         L     2,=F'32767'
         SLR   3,3
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
         BALR  14,15
K24      EQU   *
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
K25      EQU   *
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@TEND)
         BALR  14,15
K26      EQU   *
         LA    15,27
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@IOCHK)
         BALR  14,15
K27      EQU   *
B18      EQU   P1
L18      DS    0H
         LA    9,Q1-0(10)
         LA    1,80(,13)
         L     15,=V(P7@DONE)
         BALR  14,15
K28      EQU   *
         L     13,4(,13)
         LM    14,12,12(13)
         SLR   15,15
         BCR   15,14
Q1       EQU   2968
         LTORG
R1       EQU   *
         DROP  12,11
PASLINE  CSECT
         DC    A(K9),F'14',A(K10),F'14',A(K11),F'14',A(K12),F'14'
         DC    A(K13),F'14',A(K16),F'19',A(K17),F'19',A(K19),F'23'
         DC    A(K20),F'25',A(K21),F'26',A(K22),F'26',A(K23),F'27'
         DC    A(K24),F'27',A(K25),F'27',A(K26),F'27',A(K27),F'27'
         DC    A(K28),F'28'
         DC    A(0)
PASDATA  CSECT
G8       DC    X'948995854000'
PASRTAB  DC    F'4'
         DC    A(P4,R4),AL1(3)
         DC    X'C9D5C340404040404040404040404040'
         DC    X'404040404040404040404040404040'
         DC    A(P6,R6),AL1(7)
         DC    X'E6D9C9E3C5D3D5404040404040404040'
         DC    X'404040404040404040404040404040'
         DC    A(P14,R14),AL1(3)
         DC    X'D6D9C440404040404040404040404040'
         DC    X'404040404040404040404040404040'
         DC    A(P1,R1),AL1(16)
         DC    X'A3888540948189954097999687998194'
         DC    X'404040404040404040404040404040'
PASGLOB  CSECT
G2       DS    0D
         DS    4X
G3       DS    0D
         DS    4X
GLOBSIZE EQU   *-PASGLOB
         END   P7@GO
* pasc370: 0 errors
