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
* dirty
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
         DC    AL1(25),AL3(8)
         LA    2,1
         LA    3,500
         S     9,=F'4'
         ST    3,0(,9)
         LR    15,2
         LR    14,3
         CR    2,3
         BC    2,L4
         ST    15,964(,10)
L5       DS    0H
         L     2,964(,10)
         BCTR  2,0
         CL    2,=F'500'
         BC    4,L6
         L     15,152(,13)
         BALR  14,15
         DC    AL1(4),AL3(8)
L6       DS    0H
         SLL   2,2
         LA    1,968(,10)
         AR    2,1
         L     3,=F'77777'
         ST    3,0(,2)
         L     15,964(,10)
         C     15,0(,9)
         BC    8,L4
         A     15,=F'1'
         ST    15,964(,10)
         BC    15,L5
L4       DS    0H
         LA    9,4(,9)
         LA    9,3072(,10)
         LM    10,14,3052(10)
         BCR   15,14
Q3       EQU   960
         LTORG
R3       EQU   *
         DROP  12,11
* p
P7       DS    0H
         LR    1,10
         LR    10,9
         S     10,144(,13)
         STM   11,14,3056(10)
         ST    1,3052(,10)
         ST    0,3048(,10)
         LR    12,15
         LA    11,2048(,12)
         LA    11,2048(,11)
         USING P7,12,11
         LA    9,Q7-0(10)
         C     9,148(,13)
         BC    10,*+14
         L     15,152(,13)
         BALR  14,15
         DC    AL1(25),AL3(11)
         LA    15,2800(,10)
         ST    15,80(,13)
         LA    15,168
         ST    15,84(,13)
         LA    1,80(,13)
         L     15,=V(P7@FINIT)
         BALR  14,15
K8       EQU   *
         LA    15,2712(,10)
         ST    15,80(,13)
         LA    15,88
         ST    15,84(,13)
         LA    1,80(,13)
         L     15,=V(P7@FINIT)
         BALR  14,15
K9       EQU   *
         LA    15,2884(,10)
         ST    15,80(,13)
         LA    15,4
         ST    15,84(,13)
         LA    15,1
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@RWRT)
         BALR  14,15
K10      EQU   *
         LA    2,129
         LA    3,1
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,2884(,10)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRC)
         BALR  14,15
K11      EQU   *
         L     2,3072(,10)
         LA    3,1
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,2884(,10)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
         BALR  14,15
K12      EQU   *
         LA    15,2884(,10)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
K13      EQU   *
         LA    15,2884(,10)
         ST    15,80(,13)
         LA    15,4
         ST    15,84(,13)
         LA    15,1
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@RESET)
         BALR  14,15
K14      EQU   *
L15      DS    0H
         LA    15,2884(,10)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@EOLN)
         BALR  14,15
K17      EQU   *
         LR    2,15
         X     2,=F'1'
         LTR   2,2
         BC    8,L16
         LA    15,2884(,10)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@RDC)
         BALR  14,15
K18      EQU   *
         LR    2,15
         ST    2,2708(,10)
         L     2,2708(,10)
         LA    3,1
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRC)
         BALR  14,15
K19      EQU   *
         BC    15,L15
L16      DS    0H
         LA    15,2716(,10)
         ST    15,80(,13)
         LA    15,4
         ST    15,84(,13)
         LA    15,1
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@RWRT)
         BALR  14,15
K20      EQU   *
         LA    2,130
         LA    3,1
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,2716(,10)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRC)
         BALR  14,15
K21      EQU   *
         L     2,3072(,10)
         LA    3,1
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,2716(,10)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
         BALR  14,15
K22      EQU   *
         LA    15,2716(,10)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
K23      EQU   *
         LA    15,2716(,10)
         ST    15,80(,13)
         LA    15,4
         ST    15,84(,13)
         LA    15,1
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@RESET)
         BALR  14,15
K24      EQU   *
L25      DS    0H
         LA    15,2716(,10)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@EOLN)
         BALR  14,15
K27      EQU   *
         LR    2,15
         X     2,=F'1'
         LTR   2,2
         BC    8,L26
         LA    15,2716(,10)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@RDC)
         BALR  14,15
K28      EQU   *
         LR    2,15
         ST    2,2708(,10)
         L     2,2708(,10)
         LA    3,1
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRC)
         BALR  14,15
K29      EQU   *
         BC    15,L25
L26      DS    0H
         LA    15,344(,13)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
K30      EQU   *
         LA    15,2800(,10)
         ST    15,80(,13)
         LA    15,168
         ST    15,84(,13)
         LA    1,80(,13)
         L     15,=V(P7@FCLS)
         BALR  14,15
K31      EQU   *
         LA    15,2712(,10)
         ST    15,80(,13)
         LA    15,88
         ST    15,84(,13)
         LA    1,80(,13)
         L     15,=V(P7@FCLS)
         BALR  14,15
K32      EQU   *
         LA    9,3072(,10)
         LM    10,14,3052(10)
         BCR   15,14
Q7       EQU   2704
         LTORG
R7       EQU   *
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
K33      EQU   *
         LR    9,15
         LR    10,9
         S     10,144(,13)
         LA    9,Q1-0(10)
         LA    2,1
         LA    3,30
         S     9,=F'4'
         ST    3,0(,9)
         LR    15,2
         LR    14,3
         CR    2,3
         BC    2,L34
         ST    15,432(,13)
L35      DS    0H
         LR    0,10
         L     15,=A(P3)
         BALR  14,15
K36      EQU   *
         L     2,432(,13)
         S     9,=F'4'
         ST    2,0(,9)
         LR    0,10
         L     15,=A(P7)
         BALR  14,15
K37      EQU   *
         LA    9,4(,9)
         L     15,432(,13)
         C     15,0(,9)
         BC    8,L34
         A     15,=F'1'
         ST    15,432(,13)
         BC    15,L35
L34      DS    0H
         LA    9,4(,9)
         LA    1,80(,13)
         L     15,=V(P7@DONE)
         BALR  14,15
K38      EQU   *
         L     13,4(,13)
         LM    14,12,12(13)
         SLR   15,15
         BCR   15,14
Q1       EQU   2968
         LTORG
R1       EQU   *
         DROP  12,11
PASLINE  CSECT
         DC    A(K8),F'10',A(K9),F'10',A(K10),F'12',A(K11),F'12'
         DC    A(K12),F'12',A(K13),F'12',A(K14),F'12',A(K17),F'13'
         DC    A(K18),F'13',A(K19),F'13',A(K20),F'14',A(K21),F'14'
         DC    A(K22),F'14',A(K23),F'14',A(K24),F'14',A(K27),F'15'
         DC    A(K28),F'15',A(K29),F'15',A(K30),F'16',A(K31),F'17'
         DC    A(K32),F'17',A(K33),F'17',A(K36),F'18',A(K37),F'18'
         DC    A(K38),F'18'
         DC    A(0)
PASDATA  CSECT
PASRTAB  DC    F'3'
         DC    A(P3,R3),AL1(5)
         DC    X'C4C9D9E3E84040404040404040404040'
         DC    X'404040404040404040404040404040'
         DC    A(P7,R7),AL1(1)
         DC    X'D7404040404040404040404040404040'
         DC    X'404040404040404040404040404040'
         DC    A(P1,R1),AL1(16)
         DC    X'A3888540948189954097999687998194'
         DC    X'404040404040404040404040404040'
PASGLOB  CSECT
G2       DS    0D
         DS    4X
GLOBSIZE EQU   *-PASGLOB
         END   P7@GO
* pasc370: 0 errors
