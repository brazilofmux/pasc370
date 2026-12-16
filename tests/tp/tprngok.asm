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
K8       EQU   *
         LR    9,15
         LR    10,9
         S     10,144(,13)
         LA    9,Q1-0(10)
         LA    15,1
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@MODE)
         BALR  14,15
K9       EQU   *
         LA    2,300
         STH   2,960(,13)
         LH    2,960(,13)
         N     2,=F'255'
         STC   2,944(,13)
         IC    2,944(,13)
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
         LH    2,960(,13)
         S     2,=F'301'
         SLL   2,16
         SRA   2,16
         N     2,=F'255'
         SLR   3,3
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
         BALR  14,15
K13      EQU   *
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
K14      EQU   *
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@TEND)
         BALR  14,15
K15      EQU   *
         LA    15,17
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@IOCHK)
         BALR  14,15
K16      EQU   *
         LA    2,255
         STC   2,944(,13)
         IC    2,944(,13)
         N     2,=F'255'
         A     2,=F'1'
         N     2,=F'255'
         SLR   3,3
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
         BALR  14,15
K17      EQU   *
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
K18      EQU   *
         IC    2,944(,13)
         N     2,=F'255'
         A     2,=F'1'
         N     2,=F'255'
         SLR   3,3
         CR    2,3
         LA    2,1
         BC    8,*+6
         SLR   2,2
         SLR   3,3
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRB)
         BALR  14,15
K19      EQU   *
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
K20      EQU   *
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@TEND)
         BALR  14,15
K21      EQU   *
         LA    15,19
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@IOCHK)
         BALR  14,15
K22      EQU   *
         SLR   2,2
         STC   2,944(,13)
         IC    2,944(,13)
         N     2,=F'255'
         A     2,=F'-1'
         N     2,=F'255'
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
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
K24      EQU   *
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@TEND)
         BALR  14,15
K25      EQU   *
         LA    15,21
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@IOCHK)
         BALR  14,15
K26      EQU   *
         IC    2,944(,13)
         N     2,=F'255'
         A     2,=F'-1'
         N     2,=F'255'
         STC   2,944(,13)
         LA    2,944(,13)
         IC    3,0(,2)
         N     3,=F'255'
         A     3,=F'1'
         STC   3,0(,2)
         IC    2,944(,13)
         N     2,=F'255'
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
         LA    15,24
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@IOCHK)
         BALR  14,15
K30      EQU   *
         LA    2,2
         STC   2,952(,13)
         IC    2,952(,13)
         N     2,=F'255'
         A     2,=F'1'
         LR    1,2
         A     1,=F'32768'
         CL    1,=F'65535'
         BC    13,L31
         L     15,152(,13)
         BALR  14,15
         DC    AL1(5),AL3(26)
L31      DS    0H
         STH   2,960(,13)
         LH    2,960(,13)
         SLR   3,3
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
         BALR  14,15
K32      EQU   *
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
K33      EQU   *
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@TEND)
         BALR  14,15
K34      EQU   *
         LA    15,27
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@IOCHK)
         BALR  14,15
K35      EQU   *
         SLR   2,2
         STC   2,952(,13)
         IC    2,952(,13)
         N     2,=F'255'
         A     2,=F'-1'
         LR    1,2
         A     1,=F'32768'
         CL    1,=F'65535'
         BC    13,L36
         L     15,152(,13)
         BALR  14,15
         DC    AL1(5),AL3(29)
L36      DS    0H
         STH   2,960(,13)
         LH    2,960(,13)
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
         LA    15,30
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@IOCHK)
         BALR  14,15
K40      EQU   *
         IC    2,952(,13)
         N     2,=F'255'
         A     2,=F'1'
         CL    2,=F'2'
         BC    13,L41
         L     15,152(,13)
         BALR  14,15
         DC    AL1(5),AL3(31)
L41      DS    0H
         STC   2,952(,13)
         LA    2,952(,13)
         IC    3,0(,2)
         N     3,=F'255'
         A     3,=F'1'
         CL    3,=F'2'
         BC    13,L42
         L     15,152(,13)
         BALR  14,15
         DC    AL1(5),AL3(32)
L42      DS    0H
         STC   3,0(,2)
         IC    2,952(,13)
         N     2,=F'255'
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
         LA    15,33
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@IOCHK)
         BALR  14,15
K46      EQU   *
         LA    2,255
         STC   2,968(,13)
         LA    2,968(,13)
         IC    3,0(,2)
         N     3,=F'255'
         A     3,=F'1'
         STC   3,0(,2)
         IC    2,968(,13)
         N     2,=F'255'
         SLR   3,3
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
         BALR  14,15
K47      EQU   *
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
K48      EQU   *
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@TEND)
         BALR  14,15
K49      EQU   *
         LA    15,36
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@IOCHK)
         BALR  14,15
K50      EQU   *
         L     2,=F'32767'
         STH   2,960(,13)
         LA    2,960(,13)
         LH    3,0(,2)
         A     3,=F'1'
         STH   3,0(,2)
         LH    2,960(,13)
         SLR   3,3
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
         BALR  14,15
K51      EQU   *
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
K52      EQU   *
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@TEND)
         BALR  14,15
K53      EQU   *
         LA    15,39
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@IOCHK)
         BALR  14,15
K54      EQU   *
         LA    2,5
         STC   2,976(,13)
         IC    2,976(,13)
         N     2,=F'255'
         A     2,=F'1'
         SLL   2,24
         SRA   2,24
         SLR   3,3
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
         BALR  14,15
K55      EQU   *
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
         LA    15,41
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@IOCHK)
         BALR  14,15
K58      EQU   *
         LA    2,976(,13)
         IC    3,0(,2)
         N     3,=F'255'
         A     3,=F'-4'
         LR    1,3
         BCTR  1,0
         CL    1,=F'4'
         BC    13,L59
         L     15,152(,13)
         BALR  14,15
         DC    AL1(5),AL3(42)
L59      DS    0H
         STC   3,0(,2)
         IC    2,976(,13)
         N     2,=F'255'
         SLR   3,3
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
         BALR  14,15
K60      EQU   *
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
K61      EQU   *
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@TEND)
         BALR  14,15
K62      EQU   *
         LA    15,43
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@IOCHK)
         BALR  14,15
K63      EQU   *
         LA    2,7
         STH   2,960(,13)
         LH    2,960(,13)
         CL    2,=F'255'
         BC    13,L64
         L     15,152(,13)
         BALR  14,15
         DC    AL1(5),AL3(45)
L64      DS    0H
         N     2,=F'255'
         S     9,=F'32'
         XC    0(32,9),0(9)
         CL    2,=F'255'
         BC    12,L65
         L     15,152(,13)
         BALR  14,15
         DC    AL1(8),AL3(45)
L65      DS    0H
         LR    1,2
         SRL   1,3
         LA    1,0(1,9)
         LR    14,2
         N     14,=F'7'
         LA    15,128
         SRL   15,0(14)
         STC   15,160(,13)
         OC    0(1,1),160(13)
         LA    15,0(,9)
         ST    15,80(,13)
         SLR   15,15
         ST    15,84(,13)
         LA    15,7
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@SMSK)
         BALR  14,15
K66      EQU   *
         LA    14,984(,13)
         LA    1,0(,9)
         MVC   0(32,14),0(1)
         LA    9,32(,9)
         LH    2,960(,13)
         CL    2,=F'255'
         BC    13,L67
         L     15,152(,13)
         BALR  14,15
         DC    AL1(5),AL3(46)
L67      DS    0H
         N     2,=F'255'
         CL    2,=F'255'
         BC    2,L68
         LR    1,2
         SRL   1,3
         SLR   0,0
         IC    0,984(1,13)
         LR    14,2
         N     14,=F'7'
         SLL   0,24(14)
         SRL   0,31
         BC    15,L69
L68      DS    0H
         SLR   0,0
L69      DS    0H
         LR    2,0
         SLR   3,3
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRB)
         BALR  14,15
K70      EQU   *
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
K71      EQU   *
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@TEND)
         BALR  14,15
K72      EQU   *
         LA    15,46
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@IOCHK)
         BALR  14,15
K73      EQU   *
B10      EQU   P1
L10      DS    0H
         LA    9,Q1-0(10)
         LA    1,80(,13)
         L     15,=V(P7@DONE)
         BALR  14,15
K74      EQU   *
         L     13,4(,13)
         LM    14,12,12(13)
         SLR   15,15
         BCR   15,14
Q1       EQU   2968
         LTORG
R1       EQU   *
         DROP  12,11
PASLINE  CSECT
         DC    A(K8),F'13',A(K9),F'13',A(K11),F'17',A(K12),F'17'
         DC    A(K13),F'17',A(K14),F'17',A(K15),F'17',A(K16),F'17'
         DC    A(K17),F'19',A(K18),F'19',A(K19),F'19',A(K20),F'19'
         DC    A(K21),F'19',A(K22),F'19',A(K23),F'21',A(K24),F'21'
         DC    A(K25),F'21',A(K26),F'21',A(K27),F'24',A(K28),F'24'
         DC    A(K29),F'24',A(K30),F'24',A(K32),F'27',A(K33),F'27'
         DC    A(K34),F'27',A(K35),F'27',A(K37),F'30',A(K38),F'30'
         DC    A(K39),F'30',A(K40),F'30',A(K43),F'33',A(K44),F'33'
         DC    A(K45),F'33',A(K46),F'33',A(K47),F'36',A(K48),F'36'
         DC    A(K49),F'36',A(K50),F'36',A(K51),F'39',A(K52),F'39'
         DC    A(K53),F'39',A(K54),F'39',A(K55),F'41',A(K56),F'41'
         DC    A(K57),F'41',A(K58),F'41',A(K60),F'43',A(K61),F'43'
         DC    A(K62),F'43',A(K63),F'43',A(K66),F'45',A(K70),F'46'
         DC    A(K71),F'46',A(K72),F'46',A(K73),F'46',A(K74),F'47'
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
G5       DS    0D
         DS    4X
G6       DS    0D
         DS    4X
G7       DS    0D
         DS    32X
GLOBSIZE EQU   *-PASGLOB
         END   P7@GO
* pasc370: 0 errors
