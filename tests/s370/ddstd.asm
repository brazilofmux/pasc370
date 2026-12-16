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
K3       EQU   *
         LR    9,15
         LR    10,9
         S     10,144(,13)
         LA    9,Q1-0(10)
         LA    2,14
         L     15,=A(G4)
         ST    15,80(,13)
         LA    15,14
         ST    15,84(,13)
         ST    2,88(,13)
         LA    15,344(,13)
         ST    15,92(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRS)
         BALR  14,15
K5       EQU   *
         LA    15,344(,13)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
K6       EQU   *
         LA    15,344(,13)
         ST    15,80(,13)
         L     15,=A(G7)
         ST    15,84(,13)
         LA    15,4
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@FNAME)
         BALR  14,15
K8       EQU   *
         LA    15,344(,13)
         ST    15,80(,13)
         LA    15,4
         ST    15,84(,13)
         LA    15,1
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@RWRT)
         BALR  14,15
K9       EQU   *
         LA    2,2
         L     15,=A(G10)
         ST    15,80(,13)
         LA    15,2
         ST    15,84(,13)
         ST    2,88(,13)
         LA    15,344(,13)
         ST    15,92(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRS)
         BALR  14,15
K11      EQU   *
         LA    15,344(,13)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
K12      EQU   *
         LA    2,15
         L     15,=A(G13)
         ST    15,80(,13)
         LA    15,15
         ST    15,84(,13)
         ST    2,88(,13)
         LA    15,344(,13)
         ST    15,92(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRS)
         BALR  14,15
K14      EQU   *
         LA    15,344(,13)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
K15      EQU   *
         LA    15,344(,13)
         ST    15,80(,13)
         L     15,=A(G16)
         ST    15,84(,13)
         LA    15,4
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@FNAME)
         BALR  14,15
K17      EQU   *
         LA    15,344(,13)
         ST    15,80(,13)
         LA    15,4
         ST    15,84(,13)
         LA    15,1
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@RWRT)
         BALR  14,15
K18      EQU   *
         LA    15,256(,13)
         ST    15,80(,13)
         L     15,=A(G19)
         ST    15,84(,13)
         LA    15,4
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@FNAME)
         BALR  14,15
K20      EQU   *
         LA    15,256(,13)
         ST    15,80(,13)
         LA    15,4
         ST    15,84(,13)
         LA    15,1
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@RESET)
         BALR  14,15
K21      EQU   *
L22      DS    0H
         LA    15,256(,13)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@EOF)
         BALR  14,15
K24      EQU   *
         LR    2,15
         X     2,=F'1'
         LTR   2,2
         BC    8,L23
L25      DS    0H
         LA    15,256(,13)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@EOLN)
         BALR  14,15
K27      EQU   *
         LR    2,15
         X     2,=F'1'
         LTR   2,2
         BC    8,L26
         LA    15,256(,13)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@RDC)
         BALR  14,15
K28      EQU   *
         LR    2,15
         ST    2,432(,13)
         L     2,432(,13)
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
         LA    15,256(,13)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@RDLN)
         BALR  14,15
K30      EQU   *
         LA    2,75
         LA    3,1
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRC)
         BALR  14,15
K31      EQU   *
         LA    15,344(,13)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
K32      EQU   *
         BC    15,L22
L23      DS    0H
         LA    1,80(,13)
         L     15,=V(P7@DONE)
         BALR  14,15
K33      EQU   *
         L     13,4(,13)
         LM    14,12,12(13)
         SLR   15,15
         BCR   15,14
Q1       EQU   2968
         LTORG
R1       EQU   *
         DROP  12,11
PASLINE  CSECT
         DC    A(K3),F'5',A(K5),F'7',A(K6),F'7',A(K8),F'8',A(K9),F'8'
         DC    A(K11),F'9',A(K12),F'9',A(K14),F'10',A(K15),F'10'
         DC    A(K17),F'11',A(K18),F'11',A(K20),F'12',A(K21),F'12'
         DC    A(K24),F'13',A(K27),F'14',A(K28),F'15',A(K29),F'16'
         DC    A(K30),F'18',A(K31),F'19',A(K32),F'19',A(K33),F'21'
         DC    A(0)
PASDATA  CSECT
G4       DC    X'A39640A388854097998995A38599'
G7       DC    X'A28399F1'
G10      DC    X'A7A8'
G13      DC    X'899540A38885408481A38140A285A3'
G16      DC    X'A28399F2'
G19      DC    X'E2C3D9F1'
PASRTAB  DC    F'1'
         DC    A(P1,R1),AL1(16)
         DC    X'A3888540948189954097999687998194'
         DC    X'404040404040404040404040404040'
PASGLOB  CSECT
G2       DS    0D
         DS    4X
GLOBSIZE EQU   *-PASGLOB
         END   P7@GO
* pasc370: 0 errors
