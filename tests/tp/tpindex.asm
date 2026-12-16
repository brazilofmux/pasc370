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
         L     2,=F'-2'
         LA    3,2
         S     9,=F'4'
         ST    3,0(,9)
         LR    15,2
         LR    14,3
         CR    2,3
         BC    2,L15
         STH   15,1016(,13)
L16      DS    0H
         LH    2,1016(,13)
         A     2,=F'2'
         SLL   2,1
         LA    1,944(,13)
         AR    2,1
         LH    3,1016(,13)
         LA    4,10
         LR    1,3
         MR    0,4
         LR    3,1
         SLL   3,16
         SRA   3,16
         STH   3,0(,2)
L17      DS    0H
         LH    15,1016(,13)
         C     15,0(,9)
         BC    8,L15
         A     15,=F'1'
         STH   15,1016(,13)
         BC    15,L16
L15      DS    0H
         LA    9,4(,9)
         LA    2,129
         LA    3,133
         S     9,=F'4'
         ST    3,0(,9)
         LR    15,2
         LR    14,3
         CR    2,3
         BC    2,L18
         STC   15,1040(,13)
L19      DS    0H
         IC    2,1040(,13)
         N     2,=F'255'
         A     2,=F'-129'
         SLL   2,1
         LA    1,960(,13)
         AR    2,1
         IC    3,1040(,13)
         N     3,=F'255'
         S     3,=F'129'
         STH   3,0(,2)
L20      DS    0H
         IC    15,1040(,13)
         N     15,=F'255'
         C     15,0(,9)
         BC    8,L18
         A     15,=F'1'
         STC   15,1040(,13)
         BC    15,L19
L18      DS    0H
         LA    9,4(,9)
         LA    2,153
         STC   2,976(,13)
         LA    2,135
         STC   2,977(,13)
         LA    2,130
         STC   2,978(,13)
         LA    2,1
         LA    3,3
         S     9,=F'4'
         ST    3,0(,9)
         LR    15,2
         LR    14,3
         CR    2,3
         BC    2,L21
         STH   15,1016(,13)
L22      DS    0H
         L     2,=F'-1'
         LA    3,1
         S     9,=F'4'
         ST    3,0(,9)
         LR    15,2
         LR    14,3
         CR    2,3
         BC    2,L24
         STH   15,1024(,13)
L25      DS    0H
         LH    2,1016(,13)
         BCTR  2,0
         MH    2,=H'6'
         LA    1,984(,13)
         AR    2,1
         LH    3,1024(,13)
         A     3,=F'1'
         SLL   3,1
         AR    2,3
         LH    3,1016(,13)
         LA    4,10
         LR    1,3
         MR    0,4
         LR    3,1
         SLL   3,16
         SRA   3,16
         LH    4,1024(,13)
         AR    3,4
         SLL   3,16
         SRA   3,16
         STH   3,0(,2)
L26      DS    0H
         LH    15,1024(,13)
         C     15,0(,9)
         BC    8,L24
         A     15,=F'1'
         STH   15,1024(,13)
         BC    15,L25
L24      DS    0H
         LA    9,4(,9)
L23      DS    0H
         LH    15,1016(,13)
         C     15,0(,9)
         BC    8,L21
         A     15,=F'1'
         STH   15,1016(,13)
         BC    15,L22
L21      DS    0H
         LA    9,4(,9)
         LA    2,5
         LA    3,9
         S     9,=F'4'
         ST    3,0(,9)
         LR    15,2
         LR    14,3
         CR    2,3
         BC    2,L27
         STH   15,1016(,13)
L28      DS    0H
         LH    2,1016(,13)
         A     2,=F'-5'
         LA    1,1008(,13)
         AR    2,1
         LH    3,1016(,13)
         LA    4,165
         AR    4,3
         LR    3,4
         SLL   3,16
         SRA   3,16
         S     3,=F'5'
         SLL   3,16
         SRA   3,16
         N     3,=F'255'
         STC   3,0(,2)
L29      DS    0H
         LH    15,1016(,13)
         C     15,0(,9)
         BC    8,L27
         A     15,=F'1'
         STH   15,1016(,13)
         BC    15,L28
L27      DS    0H
         LA    9,4(,9)
         SLR   2,2
         STH   2,1032(,13)
         L     2,=F'-2'
         LA    3,2
         S     9,=F'4'
         ST    3,0(,9)
         LR    15,2
         LR    14,3
         CR    2,3
         BC    2,L30
         STH   15,1016(,13)
L31      DS    0H
         LH    2,1032(,13)
         LH    3,1016(,13)
         A     3,=F'2'
         SLL   3,1
         LA    1,944(,13)
         AR    3,1
         LH    3,0(,3)
         LH    4,1016(,13)
         A     4,=F'3'
         SLL   4,16
         SRA   4,16
         LR    1,3
         MR    0,4
         LR    3,1
         SLL   3,16
         SRA   3,16
         AR    2,3
         SLL   2,16
         SRA   2,16
         STH   2,1032(,13)
L32      DS    0H
         LH    15,1016(,13)
         C     15,0(,9)
         BC    8,L30
         A     15,=F'1'
         STH   15,1016(,13)
         BC    15,L31
L30      DS    0H
         LA    9,4(,9)
         LH    2,1032(,13)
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
         LH    2,944(,13)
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
K36      EQU   *
         LH    2,952(,13)
         SLR   3,3
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
         BALR  14,15
K37      EQU   *
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
K38      EQU   *
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@TEND)
         BALR  14,15
K39      EQU   *
         LA    15,20
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@IOCHK)
         BALR  14,15
K40      EQU   *
         LA    2,129
         LA    3,133
         S     9,=F'4'
         ST    3,0(,9)
         LR    15,2
         LR    14,3
         CR    2,3
         BC    2,L41
         STC   15,1040(,13)
L42      DS    0H
         IC    2,1040(,13)
         N     2,=F'255'
         A     2,=F'-129'
         SLL   2,1
         LA    1,960(,13)
         AR    2,1
         LH    2,0(,2)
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
         L     15,=V(P7@TEND)
         BALR  14,15
K45      EQU   *
         LA    15,21
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@IOCHK)
         BALR  14,15
K46      EQU   *
L43      DS    0H
         IC    15,1040(,13)
         N     15,=F'255'
         C     15,0(,9)
         BC    8,L41
         A     15,=F'1'
         STC   15,1040(,13)
         BC    15,L42
L41      DS    0H
         LA    9,4(,9)
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
K47      EQU   *
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@TEND)
         BALR  14,15
K48      EQU   *
         LA    15,22
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@IOCHK)
         BALR  14,15
K49      EQU   *
         SLR   2,2
         LA    3,2
         S     9,=F'4'
         ST    3,0(,9)
         LR    15,2
         LR    14,3
         CR    2,3
         BC    2,L50
         STC   15,1048(,13)
L51      DS    0H
         IC    2,1048(,13)
         N     2,=F'255'
         LA    1,976(,13)
         AR    2,1
         IC    2,0(,2)
         N     2,=F'255'
         LA    3,1
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRC)
         BALR  14,15
K53      EQU   *
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@TEND)
         BALR  14,15
K54      EQU   *
         LA    15,23
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@IOCHK)
         BALR  14,15
K55      EQU   *
L52      DS    0H
         IC    15,1048(,13)
         N     15,=F'255'
         C     15,0(,9)
         BC    8,L50
         A     15,=F'1'
         STC   15,1048(,13)
         BC    15,L51
L50      DS    0H
         LA    9,4(,9)
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
K56      EQU   *
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@TEND)
         BALR  14,15
K57      EQU   *
         LA    15,24
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@IOCHK)
         BALR  14,15
K58      EQU   *
         LA    2,1
         LA    3,3
         S     9,=F'4'
         ST    3,0(,9)
         LR    15,2
         LR    14,3
         CR    2,3
         BC    2,L59
         STH   15,1016(,13)
L60      DS    0H
         L     2,=F'-1'
         LA    3,1
         S     9,=F'4'
         ST    3,0(,9)
         LR    15,2
         LR    14,3
         CR    2,3
         BC    2,L62
         STH   15,1024(,13)
L63      DS    0H
         LH    2,1016(,13)
         BCTR  2,0
         MH    2,=H'6'
         LA    1,984(,13)
         AR    2,1
         LH    3,1024(,13)
         A     3,=F'1'
         SLL   3,1
         AR    2,3
         LH    2,0(,2)
         LA    3,4
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
         BALR  14,15
K65      EQU   *
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@TEND)
         BALR  14,15
K66      EQU   *
         LA    15,26
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@IOCHK)
         BALR  14,15
K67      EQU   *
L64      DS    0H
         LH    15,1024(,13)
         C     15,0(,9)
         BC    8,L62
         A     15,=F'1'
         STH   15,1024(,13)
         BC    15,L63
L62      DS    0H
         LA    9,4(,9)
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
K68      EQU   *
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@TEND)
         BALR  14,15
K69      EQU   *
         LA    15,27
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@IOCHK)
         BALR  14,15
K70      EQU   *
L61      DS    0H
         LH    15,1016(,13)
         C     15,0(,9)
         BC    8,L59
         A     15,=F'1'
         STH   15,1016(,13)
         BC    15,L60
L59      DS    0H
         LA    9,4(,9)
         LA    2,9
         LA    3,5
         S     9,=F'4'
         ST    3,0(,9)
         LR    15,2
         LR    14,3
         CR    2,3
         BC    4,L71
         STH   15,1016(,13)
L72      DS    0H
         LH    2,1016(,13)
         A     2,=F'-5'
         LA    1,1008(,13)
         AR    2,1
         IC    2,0(,2)
         N     2,=F'255'
         LA    3,1
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRC)
         BALR  14,15
K74      EQU   *
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@TEND)
         BALR  14,15
K75      EQU   *
         LA    15,29
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@IOCHK)
         BALR  14,15
K76      EQU   *
L73      DS    0H
         LH    15,1016(,13)
         C     15,0(,9)
         BC    8,L71
         BCTR  15,0
         STH   15,1016(,13)
         BC    15,L72
L71      DS    0H
         LA    9,4(,9)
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
K77      EQU   *
         IC    2,1008(,13)
         N     2,=F'255'
         LA    3,1
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRC)
         BALR  14,15
K78      EQU   *
         IC    2,1012(,13)
         N     2,=F'255'
         LA    3,1
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRC)
         BALR  14,15
K79      EQU   *
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
K80      EQU   *
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@TEND)
         BALR  14,15
K81      EQU   *
         LA    15,30
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@IOCHK)
         BALR  14,15
K82      EQU   *
B14      EQU   P1
L14      DS    0H
         LA    9,Q1-0(10)
         LA    1,80(,13)
         L     15,=V(P7@DONE)
         BALR  14,15
K83      EQU   *
         L     13,4(,13)
         LM    14,12,12(13)
         SLR   15,15
         BCR   15,14
Q1       EQU   2968
         LTORG
R1       EQU   *
         DROP  12,11
PASLINE  CSECT
         DC    A(K12),F'10',A(K13),F'10',A(K33),F'20',A(K34),F'20'
         DC    A(K35),F'20',A(K36),F'20',A(K37),F'20',A(K38),F'20'
         DC    A(K39),F'20',A(K40),F'20',A(K44),F'21',A(K45),F'21'
         DC    A(K46),F'21',A(K47),F'22',A(K48),F'22',A(K49),F'22'
         DC    A(K53),F'23',A(K54),F'23',A(K55),F'23',A(K56),F'24'
         DC    A(K57),F'24',A(K58),F'24',A(K65),F'26',A(K66),F'26'
         DC    A(K67),F'26',A(K68),F'27',A(K69),F'27',A(K70),F'27'
         DC    A(K74),F'29',A(K75),F'29',A(K76),F'29',A(K77),F'30'
         DC    A(K78),F'30',A(K79),F'30',A(K80),F'30',A(K81),F'30'
         DC    A(K82),F'30',A(K83),F'31'
         DC    A(0)
PASDATA  CSECT
PASRTAB  DC    F'1'
         DC    A(P1,R1),AL1(16)
         DC    X'A3888540948189954097999687998194'
         DC    X'404040404040404040404040404040'
PASGLOB  CSECT
G2       DS    0D
         DS    12X
G3       DS    0D
         DS    12X
G4       DS    0D
         DS    4X
G5       DS    0D
         DS    20X
G6       DS    0D
         DS    8X
G7       DS    0D
         DS    4X
G8       DS    0D
         DS    4X
G9       DS    0D
         DS    4X
G10      DS    0D
         DS    4X
G11      DS    0D
         DS    4X
GLOBSIZE EQU   *-PASGLOB
         END   P7@GO
* pasc370: 0 errors
