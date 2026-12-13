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
* fill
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
         CL    9,148(,13)
         BC    10,*+14
         L     15,152(,13)
         BALR  14,15
         DC    AL1(25),AL3(6)
         L     2,3072(,10)
         IC    3,3079(,10)
         N     3,=F'255'
         S     9,=F'256'
         LA    0,1
         STC   0,0(,9)
         STC   3,1(,9)
         IC    3,3079(,10)
         N     3,=F'255'
         S     9,=F'256'
         LA    0,1
         STC   0,0(,9)
         STC   3,1(,9)
         LA    15,256(,9)
         ST    15,80(,13)
         LA    15,256(,9)
         ST    15,84(,13)
         LA    15,0(,9)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@SCAT)
         BALR  14,15
K7       EQU   *
         IC    3,3079(,10)
         N     3,=F'255'
         S     9,=F'256'
         LA    0,1
         STC   0,0(,9)
         STC   3,1(,9)
         LA    15,512(,9)
         ST    15,80(,13)
         LA    15,512(,9)
         ST    15,84(,13)
         LA    15,0(,9)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@SCAT)
         BALR  14,15
K8       EQU   *
         LA    15,0(,2)
         ST    15,80(,13)
         LA    15,255
         ST    15,84(,13)
         LA    15,512(,9)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@SASG)
         BALR  14,15
K9       EQU   *
         LA    9,768(,9)
B6       EQU   P5
L6       DS    0H
         LA    9,Q5-0(10)
         LA    9,3072(,10)
         LM    10,14,3052(10)
         BCR   15,14
Q5       EQU   2968
         LTORG
R5       EQU   *
         DROP  12,11
* len
P10      DS    0H
         LR    1,10
         LR    10,9
         S     10,144(,13)
         STM   11,14,3056(10)
         ST    1,3052(,10)
         ST    0,3048(,10)
         LR    12,15
         LA    11,2048(,12)
         LA    11,2048(,11)
         USING P10,12,11
         LA    9,Q10-0(10)
         CL    9,148(,13)
         BC    10,*+14
         L     15,152(,13)
         BALR  14,15
         DC    AL1(25),AL3(10)
         L     2,3072(,10)
         IC    2,0(,2)
         N     2,=F'255'
         STH   2,3040(,10)
B11      EQU   P10
L11      DS    0H
         LA    9,Q10-0(10)
         LH    15,3040(,10)
         LA    9,3072(,10)
         LM    10,14,3052(10)
         BCR   15,14
Q10      EQU   2968
         LTORG
R10      EQU   *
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
         LA    3,167
         S     9,=F'8'
         ST    2,0(,9)
         ST    3,4(,9)
         LR    0,10
         L     15,=A(P5)
         BALR  14,15
K15      EQU   *
         LA    9,8(,9)
         LA    2,952(,13)
         LA    3,168
         S     9,=F'8'
         ST    2,0(,9)
         ST    3,4(,9)
         LR    0,10
         L     15,=A(P5)
         BALR  14,15
K16      EQU   *
         LA    9,8(,9)
         LA    2,976(,13)
         LA    3,169
         S     9,=F'8'
         ST    2,0(,9)
         ST    3,4(,9)
         LR    0,10
         L     15,=A(P5)
         BALR  14,15
K17      EQU   *
         LA    9,8(,9)
         SLR   2,2
         LA    15,944(,13)
         ST    15,80(,13)
         ST    2,84(,13)
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRT)
         BALR  14,15
K18      EQU   *
         SLR   2,2
         LA    15,952(,13)
         ST    15,80(,13)
         ST    2,84(,13)
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRT)
         BALR  14,15
K19      EQU   *
         SLR   2,2
         LA    15,976(,13)
         ST    15,80(,13)
         ST    2,84(,13)
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRT)
         BALR  14,15
K20      EQU   *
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
K21      EQU   *
         LA    2,944(,13)
         S     9,=F'4'
         ST    2,0(,9)
         LR    0,10
         L     15,=A(P10)
         BALR  14,15
K22      EQU   *
         LA    9,4(,9)
         LR    2,15
         SLR   3,3
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
         BALR  14,15
K23      EQU   *
         S     9,=F'256'
         LA    15,0(,9)
         ST    15,80(,13)
         L     15,=A(G24)
         ST    15,84(,13)
         LA    15,5
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@SARR)
         BALR  14,15
K25      EQU   *
         LA    2,0(,9)
         S     9,=F'4'
         ST    2,0(,9)
         LR    0,10
         L     15,=A(P10)
         BALR  14,15
K26      EQU   *
         LA    9,4(,9)
         LA    9,256(,9)
         LR    2,15
         SLR   3,3
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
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
         LA    15,16
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@IOCHK)
         BALR  14,15
K30      EQU   *
B14      EQU   P1
L14      DS    0H
         LA    9,Q1-0(10)
         LA    1,80(,13)
         L     15,=V(P7@DONE)
         BALR  14,15
K31      EQU   *
         L     13,4(,13)
         LM    14,12,12(13)
         SLR   15,15
         BCR   15,14
Q1       EQU   2968
         LTORG
R1       EQU   *
         DROP  12,11
PASLINE  CSECT
         DC    A(K7),F'7',A(K8),F'7',A(K9),F'7',A(K12),F'12'
         DC    A(K13),F'12',A(K15),F'14',A(K16),F'14',A(K17),F'14'
         DC    A(K18),F'15',A(K19),F'15',A(K20),F'15',A(K21),F'15'
         DC    A(K22),F'15',A(K23),F'15',A(K25),F'15',A(K26),F'15'
         DC    A(K27),F'15',A(K28),F'15',A(K29),F'15',A(K30),F'15'
         DC    A(K31),F'16'
         DC    A(0)
PASDATA  CSECT
G24      DC    X'888593939600'
PASRTAB  DC    F'3'
         DC    A(P5,R5),AL1(4)
         DC    X'C6C9D3D3404040404040404040404040'
         DC    X'404040404040404040404040404040'
         DC    A(P10,R10),AL1(3)
         DC    X'D3C5D540404040404040404040404040'
         DC    X'404040404040404040404040404040'
         DC    A(P1,R1),AL1(16)
         DC    X'A3888540948189954097999687998194'
         DC    X'404040404040404040404040404040'
PASGLOB  CSECT
G2       DS    0D
         DS    8X
G3       DS    0D
         DS    24X
G4       DS    0D
         DS    256X
GLOBSIZE EQU   *-PASGLOB
         END   P7@GO
* pasc370: 0 errors
