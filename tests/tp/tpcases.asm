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
         LR    9,15
         LR    10,9
         S     10,144(,13)
         LA    9,Q1-0(10)
         LA    15,1
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@MODE)
         BALR  14,15
         L     2,=F'-2147483648'
         ST    2,944(,13)
         L     2,944(,13)
         C     2,=F'-2147483648'
         BC    4,L8
         C     2,=F'-2147483647'
         BC    2,L8
         BC    15,L6
L8       DS    0H
         BC    15,L7
L6       DS    0H
         LA    3,1
         ST    3,952(,13)
         BC    15,L5
L7       DS    0H
         C     2,=F'-2000000000'
         BC    4,L11
         C     2,=F'2000000000'
         BC    2,L11
         BC    15,L9
L11      DS    0H
         BC    15,L10
L9       DS    0H
         LA    3,2
         ST    3,952(,13)
         BC    15,L5
L10      DS    0H
         LR    1,2
         A     1,=F'-2000000001'
         CL    1,=F'10'
         BC    4,L12
         BC    15,L13
L12      DS    0H
         LA    3,3
         ST    3,952(,13)
         BC    15,L5
L13      DS    0H
         LA    3,4
         ST    3,952(,13)
L5       DS    0H
         L     2,952(,13)
         SLR   3,3
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
         BALR  14,15
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@TEND)
         BALR  14,15
         LA    15,15
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@IOCHK)
         BALR  14,15
         LA    2,5
         ST    2,944(,13)
         L     2,944(,13)
         C     2,=F'-2000000000'
         BC    4,L17
         C     2,=F'2000000000'
         BC    2,L17
         BC    15,L15
L17      DS    0H
         BC    15,L16
L15      DS    0H
         LA    3,5
         ST    3,952(,13)
         BC    15,L14
L16      DS    0H
         LR    1,2
         A     1,=F'-2000000001'
         CL    1,=F'2'
         BC    4,L18
         BC    15,L19
L18      DS    0H
         LA    3,6
         ST    3,952(,13)
         BC    15,L14
L19      DS    0H
         LA    3,7
         ST    3,952(,13)
L14      DS    0H
         L     2,952(,13)
         SLR   3,3
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
         BALR  14,15
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@TEND)
         BALR  14,15
         LA    15,22
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@IOCHK)
         BALR  14,15
         L     2,=F'2000000005'
         ST    2,944(,13)
         L     2,944(,13)
         LR    1,2
         BCTR  1,0
         CL    1,=F'10'
         BC    4,L21
         BC    15,L22
L21      DS    0H
         LA    3,8
         ST    3,952(,13)
         BC    15,L20
L22      DS    0H
         LR    1,2
         A     1,=F'-2000000000'
         CL    1,=F'11'
         BC    4,L23
         BC    15,L24
L23      DS    0H
         LA    3,9
         ST    3,952(,13)
         BC    15,L20
L24      DS    0H
         LA    3,10
         ST    3,952(,13)
L20      DS    0H
         L     2,952(,13)
         SLR   3,3
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
         BALR  14,15
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@TEND)
         BALR  14,15
         LA    15,29
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@IOCHK)
         BALR  14,15
         SLR   2,2
         ST    2,944(,13)
         L     2,944(,13)
         C     2,=F'0'
         BC    8,L26
         BC    15,L27
L26      DS    0H
         LA    3,11
         ST    3,952(,13)
         BC    15,L25
L27      DS    0H
         C     2,=F'1'
         BC    8,L28
         BC    15,L29
L28      DS    0H
         LA    3,12
         ST    3,952(,13)
         BC    15,L25
L29      DS    0H
         LA    3,13
         ST    3,952(,13)
L25      DS    0H
         L     2,952(,13)
         SLR   3,3
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
         BALR  14,15
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@TEND)
         BALR  14,15
         LA    15,37
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@IOCHK)
         BALR  14,15
B4       EQU   P1
L4       DS    0H
         LA    9,Q1-0(10)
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
PASLINE  CSECT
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
