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
K2       EQU   *
         LR    9,15
         LR    10,9
         S     10,144(,13)
         LA    9,Q1-0(10)
         LD    0,=X'4124000000000000'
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
K3       EQU   *
         LD    0,3032(,10)
         LD    0,=X'4020000000000000'
         LA    2,6
         LA    3,2
         STD   0,80(,13)
         ST    2,88(,13)
         ST    3,92(,13)
         LA    15,344(,13)
         ST    15,96(,13)
         STD   0,3032(,10)
         LA    1,80(,13)
         L     15,=V(P7@WRR)
         BALR  14,15
K4       EQU   *
         LD    0,3032(,10)
         LD    0,=X'C124000000000000'
         LA    2,5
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
K5       EQU   *
         LD    0,3032(,10)
         LD    0,=X'4080000000000000'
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
K6       EQU   *
         LD    0,3032(,10)
         LD    0,=X'427D000000000000'
         LA    2,8
         L     3,=F'-2147483647'
         STD   0,80(,13)
         ST    2,88(,13)
         ST    3,92(,13)
         LA    15,344(,13)
         ST    15,96(,13)
         STD   0,3032(,10)
         LA    1,80(,13)
         L     15,=V(P7@WRR)
         BALR  14,15
K7       EQU   *
         LD    0,3032(,10)
         LD    0,=X'41C8000000000000'
         LA    2,8
         L     3,=F'-2147483647'
         STD   0,80(,13)
         ST    2,88(,13)
         ST    3,92(,13)
         LA    15,344(,13)
         ST    15,96(,13)
         STD   0,3032(,10)
         LA    1,80(,13)
         L     15,=V(P7@WRR)
         BALR  14,15
K8       EQU   *
         LD    0,3032(,10)
         LA    15,344(,13)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
K9       EQU   *
         LD    0,=X'5354B40B1F852BDA'
         LA    2,7
         L     3,=F'-2147483647'
         STD   0,80(,13)
         ST    2,88(,13)
         ST    3,92(,13)
         LA    15,344(,13)
         ST    15,96(,13)
         STD   0,3032(,10)
         LA    1,80(,13)
         L     15,=V(P7@WRR)
         BALR  14,15
K10      EQU   *
         LD    0,3032(,10)
         LD    0,=X'3FCCCCCCCCCCCCCD'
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
K11      EQU   *
         LD    0,3032(,10)
         LD    0,=X'419F333333333333'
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
K12      EQU   *
         LD    0,3032(,10)
         LD    0,=X'4263800000000000'
         LA    2,8
         L     3,=F'-2147483647'
         STD   0,80(,13)
         ST    2,88(,13)
         ST    3,92(,13)
         LA    15,344(,13)
         ST    15,96(,13)
         STD   0,3032(,10)
         LA    1,80(,13)
         L     15,=V(P7@WRR)
         BALR  14,15
K13      EQU   *
         LD    0,3032(,10)
         LA    15,344(,13)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
K14      EQU   *
         LD    0,=X'BE4189374BC6A7F0'
         LA    2,6
         LA    3,2
         STD   0,80(,13)
         ST    2,88(,13)
         ST    3,92(,13)
         LA    15,344(,13)
         ST    15,96(,13)
         STD   0,3032(,10)
         LA    1,80(,13)
         L     15,=V(P7@WRR)
         BALR  14,15
K15      EQU   *
         LD    0,3032(,10)
         LD    0,=X'0000000000000000'
         LA    2,5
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
K16      EQU   *
         LD    0,3032(,10)
         LD    0,=X'0000000000000000'
         LA    2,10
         L     3,=F'-2147483647'
         STD   0,80(,13)
         ST    2,88(,13)
         ST    3,92(,13)
         LA    15,344(,13)
         ST    15,96(,13)
         STD   0,3032(,10)
         LA    1,80(,13)
         L     15,=V(P7@WRR)
         BALR  14,15
K17      EQU   *
         LD    0,3032(,10)
         LD    0,=X'BF189374BC6A7EFA'
         LA    2,6
         LA    3,2
         STD   0,80(,13)
         ST    2,88(,13)
         ST    3,92(,13)
         LA    15,344(,13)
         ST    15,96(,13)
         STD   0,3032(,10)
         LA    1,80(,13)
         L     15,=V(P7@WRR)
         BALR  14,15
K18      EQU   *
         LD    0,3032(,10)
         LD    0,=X'B944B82FA09B5A53'
         LA    2,12
         L     3,=F'-2147483647'
         STD   0,80(,13)
         ST    2,88(,13)
         ST    3,92(,13)
         LA    15,344(,13)
         ST    15,96(,13)
         STD   0,3032(,10)
         LA    1,80(,13)
         L     15,=V(P7@WRR)
         BALR  14,15
K19      EQU   *
         LD    0,3032(,10)
         LA    15,344(,13)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
K20      EQU   *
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
         DC    A(K2),F'1',A(K3),F'6',A(K4),F'6',A(K5),F'6',A(K6),F'6'
         DC    A(K7),F'6',A(K8),F'6',A(K9),F'6',A(K10),F'7',A(K11),F'7'
         DC    A(K12),F'7',A(K13),F'7',A(K14),F'7',A(K15),F'8'
         DC    A(K16),F'8',A(K17),F'8',A(K18),F'8',A(K19),F'8'
         DC    A(K20),F'8',A(K21),F'9'
         DC    A(0)
PASDATA  CSECT
PASRTAB  DC    F'1'
         DC    A(P1,R1),AL1(16)
         DC    X'A3888540948189954097999687998194'
         DC    X'404040404040404040404040404040'
PASGLOB  CSECT
GLOBSIZE EQU   *-PASGLOB
         END   P7@GO
* pasc370: 0 errors
