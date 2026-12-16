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
K4       EQU   *
         LR    9,15
         LR    10,9
         S     10,144(,13)
         LA    9,Q1-0(10)
         LA    15,1
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@MODE)
         BALR  14,15
K5       EQU   *
         L     2,=F'-2147483648'
         ST    2,944(,13)
         L     2,944(,13)
         C     2,=F'-2147483648'
         BC    4,L10
         C     2,=F'-2147483647'
         BC    2,L10
         BC    15,L8
L10      DS    0H
         BC    15,L9
L8       DS    0H
         LA    3,1
         ST    3,952(,13)
         BC    15,L7
L9       DS    0H
         C     2,=F'-2000000000'
         BC    4,L13
         C     2,=F'2000000000'
         BC    2,L13
         BC    15,L11
L13      DS    0H
         BC    15,L12
L11      DS    0H
         LA    3,2
         ST    3,952(,13)
         BC    15,L7
L12      DS    0H
         LR    1,2
         A     1,=F'-2000000001'
         CL    1,=F'10'
         BC    4,L14
         BC    15,L15
L14      DS    0H
         LA    3,3
         ST    3,952(,13)
         BC    15,L7
L15      DS    0H
         LA    3,4
         ST    3,952(,13)
L7       DS    0H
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
K16      EQU   *
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
K17      EQU   *
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@TEND)
         BALR  14,15
K18      EQU   *
         LA    15,15
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@IOCHK)
         BALR  14,15
K19      EQU   *
         LA    2,5
         ST    2,944(,13)
         L     2,944(,13)
         C     2,=F'-2000000000'
         BC    4,L23
         C     2,=F'2000000000'
         BC    2,L23
         BC    15,L21
L23      DS    0H
         BC    15,L22
L21      DS    0H
         LA    3,5
         ST    3,952(,13)
         BC    15,L20
L22      DS    0H
         LR    1,2
         A     1,=F'-2000000001'
         CL    1,=F'2'
         BC    4,L24
         BC    15,L25
L24      DS    0H
         LA    3,6
         ST    3,952(,13)
         BC    15,L20
L25      DS    0H
         LA    3,7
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
         LA    15,22
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@IOCHK)
         BALR  14,15
K29      EQU   *
         L     2,=F'2000000005'
         ST    2,944(,13)
         L     2,944(,13)
         LR    1,2
         BCTR  1,0
         CL    1,=F'10'
         BC    4,L31
         BC    15,L32
L31      DS    0H
         LA    3,8
         ST    3,952(,13)
         BC    15,L30
L32      DS    0H
         LR    1,2
         A     1,=F'-2000000000'
         CL    1,=F'11'
         BC    4,L33
         BC    15,L34
L33      DS    0H
         LA    3,9
         ST    3,952(,13)
         BC    15,L30
L34      DS    0H
         LA    3,10
         ST    3,952(,13)
L30      DS    0H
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
K35      EQU   *
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
K36      EQU   *
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@TEND)
         BALR  14,15
K37      EQU   *
         LA    15,29
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@IOCHK)
         BALR  14,15
K38      EQU   *
         SLR   2,2
         ST    2,944(,13)
         L     2,944(,13)
         C     2,=F'0'
         BC    8,L40
         BC    15,L41
L40      DS    0H
         LA    3,11
         ST    3,952(,13)
         BC    15,L39
L41      DS    0H
         C     2,=F'1'
         BC    8,L42
         BC    15,L43
L42      DS    0H
         LA    3,12
         ST    3,952(,13)
         BC    15,L39
L43      DS    0H
         LA    3,13
         ST    3,952(,13)
L39      DS    0H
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
K44      EQU   *
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
K45      EQU   *
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@TEND)
         BALR  14,15
K46      EQU   *
         LA    15,36
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@IOCHK)
         BALR  14,15
K47      EQU   *
B6       EQU   P1
L6       DS    0H
         LA    9,Q1-0(10)
         LA    1,80(,13)
         L     15,=V(P7@DONE)
         BALR  14,15
K48      EQU   *
         L     13,4(,13)
         LM    14,12,12(13)
         SLR   15,15
         BCR   15,14
Q1       EQU   2968
         LTORG
R1       EQU   *
         DROP  12,11
PASLINE  CSECT
         DC    A(K4),F'6',A(K5),F'6',A(K16),F'15',A(K17),F'15'
         DC    A(K18),F'15',A(K19),F'15',A(K26),F'22',A(K27),F'22'
         DC    A(K28),F'22',A(K29),F'22',A(K35),F'29',A(K36),F'29'
         DC    A(K37),F'29',A(K38),F'29',A(K44),F'36',A(K45),F'36'
         DC    A(K46),F'36',A(K47),F'36',A(K48),F'37'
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
