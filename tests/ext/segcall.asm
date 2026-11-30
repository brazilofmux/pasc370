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
PASGLOB  CSECT
G2       DS    0D
         DS    4X
PASCODE  CSECT
PASGLOB  CSECT
G3       DS    0D
         DS    4X
PASCODE  CSECT
PASGLOB  CSECT
G4       DS    0D
         DS    12X
PASCODE  CSECT
* addloc
P12      DS    0H
         LR    1,10
         LR    10,9
         S     10,144(,13)
         STM   11,14,3056(10)
         ST    1,3052(,10)
         ST    0,3048(,10)
         LR    12,15
         LA    11,2048(,12)
         LA    11,2048(,11)
         USING P12,12,11
         LA    9,Q12-0(10)
         CL    9,148(,13)
         BC    10,*+14
         L     15,152(,13)
         BALR  14,15
         DC    AL1(25),AL3(16)
         L     2,3072(,10)
         L     1,3048(,10)
         L     3,2964(,1)
         AR    2,3
         BC    14,L13
         L     15,152(,13)
         BALR  14,15
         DC    AL1(19),AL3(18)
L13      DS    0H
         ST    2,3040(,10)
         L     15,3040(,10)
         LA    9,3072(,10)
         LM    10,14,3052(10)
         BCR   15,14
Q12      EQU   2968
         LTORG
R12      EQU   *
         DROP  12,11
* inner
P11      DS    0H
         LR    1,10
         LR    10,9
         S     10,144(,13)
         STM   11,14,3056(10)
         ST    1,3052(,10)
         ST    0,3048(,10)
         LR    12,15
         LA    11,2048(,12)
         LA    11,2048(,11)
         USING P11,12,11
         LA    9,Q11-0(10)
         CL    9,148(,13)
         BC    10,*+14
         L     15,152(,13)
         BALR  14,15
         DC    AL1(25),AL3(19)
         LA    2,100
         ST    2,2964(,10)
         L     2,=A(P12)
         LR    3,10
         LA    4,5
         S     9,=F'12'
         ST    2,0(,9)
         ST    3,4(,9)
         ST    4,8(,9)
         L     1,3048(,10)
         LR    0,1
         L     15,=V(APPLY)
         BALR  14,15
K14      EQU   *
         LA    9,12(,9)
         L     2,=V(TWICE)
         L     3,3048(,10)
         LA    4,7
         S     9,=F'12'
         ST    2,0(,9)
         ST    3,4(,9)
         ST    4,8(,9)
         L     1,3048(,10)
         LR    0,1
         L     15,=V(APPLY)
         BALR  14,15
K15      EQU   *
         LA    9,12(,9)
PASDATA  CSECT
G16      DC    X'899595859940'
PASCODE  CSECT
         LA    2,6
         L     15,=A(G16)
         ST    15,80(,13)
         LA    15,6
         ST    15,84(,13)
         ST    2,88(,13)
         LA    15,344(,13)
         ST    15,92(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRS)
         BALR  14,15
         L     2,2964(,10)
         S     9,=F'4'
         ST    2,0(,9)
         L     1,3048(,10)
         LR    0,1
         L     15,=V(TWICE)
         BALR  14,15
K17      EQU   *
         LA    9,4(,9)
         LR    2,15
         LA    3,1
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
         BALR  14,15
         LA    15,344(,13)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
         LA    9,3072(,10)
         LM    10,14,3052(10)
         BCR   15,14
Q11      EQU   2960
         LTORG
R11      EQU   *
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
         LR    9,15
         LR    10,9
         S     10,144(,13)
         LA    9,Q1-0(10)
         LA    2,1000
         ST    2,432(,13)
         LA    2,1
         ST    2,440(,13)
         LA    2,440(,13)
         LA    3,5
         S     9,=F'8'
         ST    2,0(,9)
         ST    3,4(,9)
         LR    0,10
         L     15,=V(BUMP)
         BALR  14,15
K18      EQU   *
         LA    9,8(,9)
PASDATA  CSECT
G19      DC    X'82A49497858440'
PASCODE  CSECT
         LA    2,7
         L     15,=A(G19)
         ST    15,80(,13)
         LA    15,7
         ST    15,84(,13)
         ST    2,88(,13)
         LA    15,344(,13)
         ST    15,92(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRS)
         BALR  14,15
         L     2,440(,13)
         LA    3,1
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
         BALR  14,15
PASDATA  CSECT
G20      DC    X'40A3A689838540'
PASCODE  CSECT
         LA    2,7
         L     15,=A(G20)
         ST    15,80(,13)
         LA    15,7
         ST    15,84(,13)
         ST    2,88(,13)
         LA    15,344(,13)
         ST    15,92(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRS)
         BALR  14,15
         L     2,440(,13)
         S     9,=F'4'
         ST    2,0(,9)
         LR    0,10
         L     15,=V(TWICE)
         BALR  14,15
K21      EQU   *
         LA    9,4(,9)
         LR    2,15
         LA    3,1
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
         BALR  14,15
         LA    15,344(,13)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
         LA    2,4
         ST    2,448(,13)
         LA    2,5
         ST    2,452(,13)
         LA    2,6
         ST    2,456(,13)
         LA    2,448(,13)
         LA    3,440(,13)
         S     9,=F'8'
         ST    2,0(,9)
         ST    3,4(,9)
         LR    0,10
         L     15,=V(TOTAL)
         BALR  14,15
K22      EQU   *
         LA    9,8(,9)
PASDATA  CSECT
G23      DC    X'A396A3819340'
PASCODE  CSECT
         LA    2,6
         L     15,=A(G23)
         ST    15,80(,13)
         LA    15,6
         ST    15,84(,13)
         ST    2,88(,13)
         LA    15,344(,13)
         ST    15,92(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRS)
         BALR  14,15
         L     2,440(,13)
         LA    3,1
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
         BALR  14,15
         LA    15,344(,13)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
PASDATA  CSECT
G24      DC    X'88A89740'
PASCODE  CSECT
         LA    2,4
         L     15,=A(G24)
         ST    15,80(,13)
         LA    15,4
         ST    15,84(,13)
         ST    2,88(,13)
         LA    15,344(,13)
         ST    15,92(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRS)
         BALR  14,15
         LD    0,=X'4130000000000000'
         LD    2,=X'4140000000000000'
         S     9,=F'16'
         STD   0,0(,9)
         STD   2,8(,9)
         LR    0,10
         L     15,=V(HYP)
         BALR  14,15
K25      EQU   *
         LA    9,16(,9)
         STM   0,1,160(13)
         LD    0,160(,13)
         LA    2,4
         LA    3,1
         STD   0,80(,13)
         ST    2,88(,13)
         ST    3,92(,13)
         LA    15,344(,13)
         ST    15,96(,13)
         STD   0,3032(,10)
         LA    1,80(,13)
         L     15,=V(P7@WRR)
         BALR  14,15
         LD    0,3032(,10)
         LA    15,344(,13)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
         LR    0,10
         L     15,=A(P11)
         BALR  14,15
K26      EQU   *
         SLR   2,2
         S     9,=F'4'
         ST    2,0(,9)
         LR    0,10
         L     15,=V(SHOW)
         BALR  14,15
K27      EQU   *
         LA    9,4(,9)
PASDATA  CSECT
G28      DC    X'96A695408396A495A340'
PASCODE  CSECT
         LA    2,10
         L     15,=A(G28)
         ST    15,80(,13)
         LA    15,10
         ST    15,84(,13)
         ST    2,88(,13)
         LA    15,344(,13)
         ST    15,92(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRS)
         BALR  14,15
         L     2,432(,13)
         LA    3,1
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
         BALR  14,15
         LA    15,344(,13)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
         LA    1,80(,13)
         L     15,=V(P7@DONE)
         BALR  14,15
         L     13,4(,13)
         LM    14,12,12(13)
         SLR   15,15
         BCR   15,14
Q1       EQU   2968
         LTORG
R1       EQU   *
         DROP  12,11
PASDATA  CSECT
PASRTAB  DC    F'3'
         DC    A(P12,R12),AL1(6)
         DC    X'C1C4C4D3D6C340404040404040404040'
         DC    X'404040404040404040404040404040'
         DC    A(P11,R11),AL1(5)
         DC    X'C9D5D5C5D94040404040404040404040'
         DC    X'404040404040404040404040404040'
         DC    A(P1,R1),AL1(16)
         DC    X'A3888540948189954097999687998194'
         DC    X'404040404040404040404040404040'
PASCODE  CSECT
PASLINE  CSECT
         DC    A(K14),F'21'
         DC    A(K15),F'22'
         DC    A(K17),F'23'
         DC    A(K18),F'28'
         DC    A(K21),F'29'
         DC    A(K22),F'31'
         DC    A(K25),F'33'
         DC    A(K26),F'34'
         DC    A(K27),F'35'
         DC    A(0)
PASGLOB  CSECT
GLOBSIZE EQU   *-PASGLOB
         END   P7@GO
* pasc370: 0 errors
