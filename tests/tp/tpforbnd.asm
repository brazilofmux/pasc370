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
K9       EQU   *
         LR    9,15
         LR    10,9
         S     10,144(,13)
         LA    9,Q1-0(10)
         LA    15,1
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@MODE)
         BALR  14,15
K10      EQU   *
         LA    2,300
         STH   2,968(,13)
         SLR   2,2
         STH   2,976(,13)
         LA    2,1
         LH    3,968(,13)
         N     3,=F'255'
         S     9,=F'4'
         ST    3,0(,9)
         LR    15,2
         LR    14,3
         CR    2,3
         BC    2,L12
         STC   15,944(,13)
L13      DS    0H
         LA    2,976(,13)
         LH    3,0(,2)
         A     3,=F'1'
         STH   3,0(,2)
L14      DS    0H
         IC    15,944(,13)
         N     15,=F'255'
         C     15,0(,9)
         BC    8,L12
         A     15,=F'1'
         STC   15,944(,13)
         BC    15,L13
L12      DS    0H
         LA    9,4(,9)
         LH    2,976(,13)
         SLR   3,3
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
         BALR  14,15
K15      EQU   *
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
K16      EQU   *
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@TEND)
         BALR  14,15
K17      EQU   *
         LA    15,10
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@IOCHK)
         BALR  14,15
K18      EQU   *
         SLR   2,2
         STH   2,976(,13)
         LH    2,968(,13)
         N     2,=F'255'
         LA    3,50
         S     9,=F'4'
         ST    3,0(,9)
         LR    15,2
         LR    14,3
         CR    2,3
         BC    2,L19
         STC   15,944(,13)
L20      DS    0H
         LA    2,976(,13)
         LH    3,0(,2)
         A     3,=F'1'
         STH   3,0(,2)
L21      DS    0H
         IC    15,944(,13)
         N     15,=F'255'
         C     15,0(,9)
         BC    8,L19
         A     15,=F'1'
         STC   15,944(,13)
         BC    15,L20
L19      DS    0H
         LA    9,4(,9)
         LH    2,976(,13)
         SLR   3,3
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
         BALR  14,15
K22      EQU   *
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
K23      EQU   *
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@TEND)
         BALR  14,15
K24      EQU   *
         LA    15,13
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@IOCHK)
         BALR  14,15
K25      EQU   *
         LA    2,200
         STH   2,968(,13)
         SLR   2,2
         STH   2,976(,13)
         L     2,=F'-60'
         LH    3,968(,13)
         SLL   3,24
         SRA   3,24
         S     9,=F'4'
         ST    3,0(,9)
         LR    15,2
         LR    14,3
         CR    2,3
         BC    2,L26
         STC   15,952(,13)
L27      DS    0H
         LA    2,976(,13)
         LH    3,0(,2)
         A     3,=F'1'
         STH   3,0(,2)
L28      DS    0H
         IC    15,952(,13)
         SLL   15,24
         SRA   15,24
         C     15,0(,9)
         BC    8,L26
         A     15,=F'1'
         STC   15,952(,13)
         BC    15,L27
L26      DS    0H
         LA    9,4(,9)
         LH    2,976(,13)
         SLR   3,3
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
         BALR  14,15
K29      EQU   *
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
K30      EQU   *
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@TEND)
         BALR  14,15
K31      EQU   *
         LA    15,16
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@IOCHK)
         BALR  14,15
K32      EQU   *
         L     2,=F'-1'
         STH   2,968(,13)
         SLR   2,2
         STH   2,976(,13)
         L     2,=F'65530'
         LH    3,968(,13)
         SLL   3,16
         SRL   3,16
         S     9,=F'4'
         ST    3,0(,9)
         LR    15,2
         LR    14,3
         CR    2,3
         BC    2,L33
         STH   15,960(,13)
L34      DS    0H
         LA    2,976(,13)
         LH    3,0(,2)
         A     3,=F'1'
         STH   3,0(,2)
L35      DS    0H
         LH    15,960(,13)
         N     15,=F'65535'
         C     15,0(,9)
         BC    8,L33
         A     15,=F'1'
         STH   15,960(,13)
         BC    15,L34
L33      DS    0H
         LA    9,4(,9)
         LH    2,976(,13)
         SLR   3,3
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
         BALR  14,15
K36      EQU   *
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
K37      EQU   *
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@TEND)
         BALR  14,15
K38      EQU   *
         LA    15,19
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@IOCHK)
         BALR  14,15
K39      EQU   *
         L     2,=F'70000'
         ST    2,984(,13)
         SLR   2,2
         STH   2,976(,13)
         LA    2,1
         L     3,984(,13)
         SLL   3,16
         SRA   3,16
         S     9,=F'4'
         ST    3,0(,9)
         LR    15,2
         LR    14,3
         CR    2,3
         BC    2,L40
         STH   15,968(,13)
L41      DS    0H
         LA    2,976(,13)
         LH    3,0(,2)
         A     3,=F'1'
         STH   3,0(,2)
L42      DS    0H
         LH    15,968(,13)
         C     15,0(,9)
         BC    8,L40
         A     15,=F'1'
         STH   15,968(,13)
         BC    15,L41
L40      DS    0H
         LA    9,4(,9)
         LH    2,976(,13)
         SLR   3,3
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
         BALR  14,15
K43      EQU   *
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
K44      EQU   *
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@TEND)
         BALR  14,15
K45      EQU   *
         LA    15,22
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@IOCHK)
         BALR  14,15
K46      EQU   *
         SLR   2,2
         STH   2,976(,13)
         L     2,984(,13)
         SLL   2,16
         SRA   2,16
         L     3,=F'4460'
         S     9,=F'4'
         ST    3,0(,9)
         LR    15,2
         LR    14,3
         CR    2,3
         BC    4,L47
         STH   15,968(,13)
L48      DS    0H
         LA    2,976(,13)
         LH    3,0(,2)
         A     3,=F'1'
         STH   3,0(,2)
L49      DS    0H
         LH    15,968(,13)
         C     15,0(,9)
         BC    8,L47
         BCTR  15,0
         STH   15,968(,13)
         BC    15,L48
L47      DS    0H
         LA    9,4(,9)
         LH    2,976(,13)
         SLR   3,3
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
         BALR  14,15
K50      EQU   *
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
K51      EQU   *
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@TEND)
         BALR  14,15
K52      EQU   *
         LA    15,25
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@IOCHK)
         BALR  14,15
K53      EQU   *
         LA    2,9
         STH   2,968(,13)
         LH    2,968(,13)
         LR    1,2
         BCTR  1,0
         CL    1,=F'4'
         BC    13,L54
         L     15,152(,13)
         BALR  14,15
         DC    AL1(5),AL3(28)
L54      DS    0H
         N     2,=F'255'
         LA    3,1
         S     9,=F'4'
         ST    3,0(,9)
         LR    15,2
         LR    14,3
         CR    2,3
         BC    2,L55
         STC   15,992(,13)
L56      DS    0H
         LA    2,7
         L     15,=A(G58)
         ST    15,80(,13)
         LA    15,7
         ST    15,84(,13)
         ST    2,88(,13)
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,92(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRS)
         BALR  14,15
K59      EQU   *
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
K60      EQU   *
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@TEND)
         BALR  14,15
K61      EQU   *
         LA    15,28
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@IOCHK)
         BALR  14,15
K62      EQU   *
L57      DS    0H
         IC    15,992(,13)
         N     15,=F'255'
         C     15,0(,9)
         BC    8,L55
         A     15,=F'1'
         STC   15,992(,13)
         BC    15,L56
L55      DS    0H
         LA    9,4(,9)
         LA    2,11
         L     15,=A(G63)
         ST    15,80(,13)
         LA    15,11
         ST    15,84(,13)
         ST    2,88(,13)
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,92(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRS)
         BALR  14,15
K64      EQU   *
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
K65      EQU   *
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@TEND)
         BALR  14,15
K66      EQU   *
         LA    15,29
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@IOCHK)
         BALR  14,15
K67      EQU   *
B11      EQU   P1
L11      DS    0H
         LA    9,Q1-0(10)
         LA    1,80(,13)
         L     15,=V(P7@DONE)
         BALR  14,15
K68      EQU   *
         L     13,4(,13)
         LM    14,12,12(13)
         SLR   15,15
         BCR   15,14
Q1       EQU   2968
         LTORG
R1       EQU   *
         DROP  12,11
PASLINE  CSECT
         DC    A(K9),F'6',A(K10),F'6',A(K15),F'10',A(K16),F'10'
         DC    A(K17),F'10',A(K18),F'10',A(K22),F'13',A(K23),F'13'
         DC    A(K24),F'13',A(K25),F'13',A(K29),F'16',A(K30),F'16'
         DC    A(K31),F'16',A(K32),F'16',A(K36),F'19',A(K37),F'19'
         DC    A(K38),F'19',A(K39),F'19',A(K43),F'22',A(K44),F'22'
         DC    A(K45),F'22',A(K46),F'22',A(K50),F'25',A(K51),F'25'
         DC    A(K52),F'25',A(K53),F'25',A(K59),F'28',A(K60),F'28'
         DC    A(K61),F'28',A(K62),F'28',A(K64),F'29',A(K65),F'29'
         DC    A(K66),F'29',A(K67),F'29',A(K68),F'30'
         DC    A(0)
PASDATA  CSECT
G58      DC    X'9596A34099A49500'
G63      DC    X'9596A3409985818388858400'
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
G5       DS    0D
         DS    4X
G6       DS    0D
         DS    4X
G7       DS    0D
         DS    4X
G8       DS    0D
         DS    4X
GLOBSIZE EQU   *-PASGLOB
         END   P7@GO
* pasc370: 0 errors
