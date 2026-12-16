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
K5       EQU   *
         LR    9,15
         LR    10,9
         S     10,144(,13)
         LA    9,Q1-0(10)
         LA    15,1
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@MODE)
         BALR  14,15
K6       EQU   *
         L     2,=F'-2147483648'
         ST    2,944(,13)
         L     2,=F'-1'
         ST    2,952(,13)
         LA    2,7
         ST    2,960(,13)
         L     2,944(,13)
         L     3,952(,13)
         LTR   3,3
         BC    7,L8
         L     15,152(,13)
         BALR  14,15
         DC    AL1(3),AL3(6)
L8       DS    0H
         C     3,=F'-1'
         BC    7,L9
         LCR   2,2
         BC    15,L10
L9       DS    0H
         LR    0,2
         SRDA  0,32
         DR    0,3
         LR    2,1
L10      DS    0H
         SLR   3,3
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
         BALR  14,15
K11      EQU   *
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
K12      EQU   *
         L     2,944(,13)
         L     3,952(,13)
         LTR   3,3
         BC    7,L13
         L     15,152(,13)
         BALR  14,15
         DC    AL1(3),AL3(6)
L13      DS    0H
         C     3,=F'-1'
         BC    7,L14
         SLR   2,2
         BC    15,L15
L14      DS    0H
         LR    0,2
         SRDA  0,32
         DR    0,3
         LR    2,0
L15      DS    0H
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
         L     2,960(,13)
         L     3,952(,13)
         LTR   3,3
         BC    7,L18
         L     15,152(,13)
         BALR  14,15
         DC    AL1(3),AL3(6)
L18      DS    0H
         C     3,=F'-1'
         BC    7,L19
         LCR   2,2
         BC    15,L20
L19      DS    0H
         LR    0,2
         SRDA  0,32
         DR    0,3
         LR    2,1
L20      DS    0H
         SLR   3,3
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
         BALR  14,15
K21      EQU   *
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
K22      EQU   *
         L     2,960(,13)
         L     3,952(,13)
         LTR   3,3
         BC    7,L23
         L     15,152(,13)
         BALR  14,15
         DC    AL1(3),AL3(6)
L23      DS    0H
         C     3,=F'-1'
         BC    7,L24
         SLR   2,2
         BC    15,L25
L24      DS    0H
         LR    0,2
         SRDA  0,32
         DR    0,3
         LR    2,0
L25      DS    0H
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
         LA    15,6
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@IOCHK)
         BALR  14,15
K29      EQU   *
         L     2,944(,13)
         L     3,=F'-1'
         LTR   3,3
         BC    7,L30
         L     15,152(,13)
         BALR  14,15
         DC    AL1(3),AL3(7)
L30      DS    0H
         C     3,=F'-1'
         BC    7,L31
         LCR   2,2
         BC    15,L32
L31      DS    0H
         LR    0,2
         SRDA  0,32
         DR    0,3
         LR    2,1
L32      DS    0H
         SLR   3,3
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
         BALR  14,15
K33      EQU   *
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
K34      EQU   *
         L     2,944(,13)
         L     3,=F'-1'
         LTR   3,3
         BC    7,L35
         L     15,152(,13)
         BALR  14,15
         DC    AL1(3),AL3(7)
L35      DS    0H
         C     3,=F'-1'
         BC    7,L36
         SLR   2,2
         BC    15,L37
L36      DS    0H
         LR    0,2
         SRDA  0,32
         DR    0,3
         LR    2,0
L37      DS    0H
         SLR   3,3
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
         BALR  14,15
K38      EQU   *
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
K39      EQU   *
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@TEND)
         BALR  14,15
K40      EQU   *
         LA    15,7
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@IOCHK)
         BALR  14,15
K41      EQU   *
B7       EQU   P1
L7       DS    0H
         LA    9,Q1-0(10)
         LA    1,80(,13)
         L     15,=V(P7@DONE)
         BALR  14,15
K42      EQU   *
         L     13,4(,13)
         LM    14,12,12(13)
         SLR   15,15
         BCR   15,14
Q1       EQU   2968
         LTORG
R1       EQU   *
         DROP  12,11
PASLINE  CSECT
         DC    A(K5),F'3',A(K6),F'3',A(K11),F'6',A(K12),F'6'
         DC    A(K16),F'6',A(K17),F'6',A(K21),F'6',A(K22),F'6'
         DC    A(K26),F'6',A(K27),F'6',A(K28),F'6',A(K29),F'6'
         DC    A(K33),F'7',A(K34),F'7',A(K38),F'7',A(K39),F'7'
         DC    A(K40),F'7',A(K41),F'7',A(K42),F'8'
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
G4       DS    0D
         DS    4X
GLOBSIZE EQU   *-PASGLOB
         END   P7@GO
* pasc370: 0 errors
