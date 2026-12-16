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
* ta.init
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
B6       EQU   P2
L6       DS    0H
         LA    9,Q2-0(10)
         L     15,3040(,10)
         LA    9,3072(,10)
         LM    10,14,3052(10)
         BCR   15,14
Q2       EQU   2968
         LTORG
R2       EQU   *
         DROP  12,11
* ta.p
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
         DC    AL1(25),AL3(13)
         LA    2,151
         LA    3,1
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRC)
         BALR  14,15
K8       EQU   *
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
K9       EQU   *
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@TEND)
         BALR  14,15
K10      EQU   *
         LA    15,13
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@IOCHK)
         BALR  14,15
K11      EQU   *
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
K12      EQU   *
         LR    9,15
         LR    10,9
         S     10,144(,13)
         LA    9,Q1-0(10)
         LA    15,1
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@MODE)
         BALR  14,15
K13      EQU   *
         LA    2,944(,13)
         S     9,=F'8'
         ST    2,0(,9)
         L     2,0(,9)
         L     3,=A(G4)
         ST    3,0(,2)
         L     2,0(,9)
         S     9,=F'4'
         ST    2,0(,9)
         LR    0,10
         L     15,=A(P2)
         BALR  14,15
K15      EQU   *
         LA    9,4(,9)
         LR    2,15
         LA    9,8(,9)
         LA    2,944(,13)
         S     9,=F'8'
         ST    2,0(,9)
         L     15,0(,9)
         L     15,0(,15)
         ST    15,80(,13)
         LA    15,17
         ST    15,84(,13)
         LA    1,80(,13)
         L     15,=V(P7@VCHK)
         BALR  14,15
K16      EQU   *
         L     2,0(,9)
         L     2,0(,2)
         L     2,8(,2)
         S     9,=F'8'
         ST    2,0(,9)
         L     2,8(,9)
         S     9,=F'4'
         ST    2,0(,9)
         L     15,4(,9)
         LR    0,10
         BALR  14,15
K17      EQU   *
         LA    9,4(,9)
         LA    9,16(,9)
         LA    2,944(,13)
         LA    3,4
         SLR   4,4
         ST    2,80(,13)
         ST    4,84(,13)
         ST    3,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@FILL)
         BALR  14,15
K18      EQU   *
         LA    2,944(,13)
         S     9,=F'8'
         ST    2,0(,9)
         L     15,0(,9)
         L     15,0(,15)
         ST    15,80(,13)
         LA    15,19
         ST    15,84(,13)
         LA    1,80(,13)
         L     15,=V(P7@VCHK)
         BALR  14,15
K19      EQU   *
         L     2,0(,9)
         L     2,0(,2)
         L     2,8(,2)
         S     9,=F'8'
         ST    2,0(,9)
         L     2,8(,9)
         S     9,=F'4'
         ST    2,0(,9)
         L     15,4(,9)
         LR    0,10
         BALR  14,15
K20      EQU   *
         LA    9,4(,9)
         LA    9,16(,9)
B14      EQU   P1
L14      DS    0H
         LA    9,Q1-0(10)
         LA    1,80(,13)
         L     15,=V(P7@DONE)
         BALR  14,15
K21      EQU   *
         L     13,4(,13)
         LM    14,12,12(13)
         SLR   15,15
         BCR   15,14
Q1       EQU   2968
         LTORG
R1       EQU   *
         DROP  12,11
PASLINE  CSECT
         DC    A(K8),F'13',A(K9),F'13',A(K10),F'13',A(K11),F'13'
         DC    A(K12),F'13',A(K13),F'13',A(K15),F'16',A(K16),F'17'
         DC    A(K17),F'17',A(K18),F'18',A(K19),F'19',A(K20),F'19'
         DC    A(K21),F'20'
         DC    A(0)
PASDATA  CSECT
G4 DS    0F
         DC    F'4',F'-4'
         DC    A(P3)
PASRTAB  DC    F'3'
         DC    A(P2,R2),AL1(7)
         DC    X'E3C14BC9D5C9E3404040404040404040'
         DC    X'404040404040404040404040404040'
         DC    A(P3,R3),AL1(4)
         DC    X'E3C14BD7404040404040404040404040'
         DC    X'404040404040404040404040404040'
         DC    A(P1,R1),AL1(16)
         DC    X'A3888540948189954097999687998194'
         DC    X'404040404040404040404040404040'
PASGLOB  CSECT
G5       DS    0D
         DS    4X
GLOBSIZE EQU   *-PASGLOB
         END   P7@GO
* pasc370: 0 errors
