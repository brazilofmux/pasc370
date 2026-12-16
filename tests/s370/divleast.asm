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
K4       EQU   *
         LR    9,15
         LR    10,9
         S     10,144(,13)
         LA    9,Q1-0(10)
         L     2,=F'-1'
         ST    2,440(,13)
         LA    2,7
         ST    2,432(,13)
         L     2,432(,13)
         L     3,440(,13)
         LTR   3,3
         BC    7,L5
         L     15,152(,13)
         BALR  14,15
         DC    AL1(3),AL3(8)
L5       DS    0H
         C     3,=F'-1'
         BC    7,L6
         LCR   2,2
         BC    14,L8
         L     15,152(,13)
         BALR  14,15
         DC    AL1(19),AL3(8)
L8       DS    0H
         BC    15,L7
L6       DS    0H
         LR    0,2
         SRDA  0,32
         DR    0,3
         LR    2,1
L7       DS    0H
         LA    3,11
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
         BALR  14,15
K9       EQU   *
         L     2,432(,13)
         LCR   2,2
         BC    14,L10
         L     15,152(,13)
         BALR  14,15
         DC    AL1(19),AL3(8)
L10      DS    0H
         L     3,440(,13)
         LTR   3,3
         BC    7,L11
         L     15,152(,13)
         BALR  14,15
         DC    AL1(3),AL3(8)
L11      DS    0H
         C     3,=F'-1'
         BC    7,L12
         LCR   2,2
         BC    14,L14
         L     15,152(,13)
         BALR  14,15
         DC    AL1(19),AL3(8)
L14      DS    0H
         BC    15,L13
L12      DS    0H
         LR    0,2
         SRDA  0,32
         DR    0,3
         LR    2,1
L13      DS    0H
         LA    3,11
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
         BALR  14,15
K15      EQU   *
         L     2,432(,13)
         L     3,=F'-1'
         LTR   3,3
         BC    7,L16
         L     15,152(,13)
         BALR  14,15
         DC    AL1(3),AL3(8)
L16      DS    0H
         C     3,=F'-1'
         BC    7,L17
         LCR   2,2
         BC    14,L19
         L     15,152(,13)
         BALR  14,15
         DC    AL1(19),AL3(8)
L19      DS    0H
         BC    15,L18
L17      DS    0H
         LR    0,2
         SRDA  0,32
         DR    0,3
         LR    2,1
L18      DS    0H
         LA    3,11
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
         BALR  14,15
K20      EQU   *
         LA    15,344(,13)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
K21      EQU   *
         L     2,=F'-2147483648'
         ST    2,432(,13)
         L     2,432(,13)
         LA    3,2
         LTR   3,3
         BC    7,L22
         L     15,152(,13)
         BALR  14,15
         DC    AL1(3),AL3(10)
L22      DS    0H
         LR    0,2
         SRDA  0,32
         DR    0,3
         LR    2,1
         LA    3,11
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
         BALR  14,15
K23      EQU   *
         LA    15,344(,13)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
K24      EQU   *
         L     2,432(,13)
         L     3,440(,13)
         LTR   3,3
         BC    7,L25
         L     15,152(,13)
         BALR  14,15
         DC    AL1(3),AL3(11)
L25      DS    0H
         C     3,=F'-1'
         BC    7,L26
         LCR   2,2
         BC    14,L28
         L     15,152(,13)
         BALR  14,15
         DC    AL1(19),AL3(11)
L28      DS    0H
         BC    15,L27
L26      DS    0H
         LR    0,2
         SRDA  0,32
         DR    0,3
         LR    2,1
L27      DS    0H
         ST    2,432(,13)
         LA    1,80(,13)
         L     15,=V(P7@DONE)
         BALR  14,15
K29      EQU   *
         L     13,4(,13)
         LM    14,12,12(13)
         SLR   15,15
         BCR   15,14
Q1       EQU   2968
         LTORG
R1       EQU   *
         DROP  12,11
PASLINE  CSECT
         DC    A(K4),F'4',A(K9),F'8',A(K15),F'8',A(K20),F'8'
         DC    A(K21),F'8',A(K23),F'10',A(K24),F'10',A(K29),F'12'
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
         DS    4X
GLOBSIZE EQU   *-PASGLOB
         END   P7@GO
* pasc370: 0 errors
