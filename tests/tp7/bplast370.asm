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
* tint.init
P93      DS    0H
         LR    1,10
         LR    10,9
         S     10,144(,13)
         STM   11,14,3056(10)
         ST    1,3052(,10)
         ST    0,3048(,10)
         LR    12,15
         LA    11,2048(,12)
         LA    11,2048(,11)
         USING P93,12,11
         LA    9,Q93-0(10)
         CL    9,148(,13)
         BC    10,*+14
         L     15,152(,13)
         BALR  14,15
         DC    AL1(25),AL3(11)
         LA    15,1
         ST    15,3040(,10)
         L     2,3072(,10)
         S     9,=F'8'
         ST    2,0(,9)
         L     2,0(,9)
         S     9,=F'4'
         ST    2,0(,9)
         L     1,3048(,10)
         LR    0,1
         L     15,=V(@OBJE001)
         BALR  14,15
K96      EQU   *
         LA    9,4(,9)
         LR    2,15
         LA    9,8(,9)
         L     2,3072(,10)
         LH    3,3078(,10)
         STH   3,4(,2)
B95      EQU   P93
L95      DS    0H
         LA    9,Q93-0(10)
         L     15,3040(,10)
         LA    9,3072(,10)
         LM    10,14,3052(10)
         BCR   15,14
Q93      EQU   2968
         LTORG
R93      EQU   *
         DROP  12,11
* below
P98      DS    0H
         LR    1,10
         LR    10,9
         S     10,144(,13)
         STM   11,14,3056(10)
         ST    1,3052(,10)
         ST    0,3048(,10)
         LR    12,15
         LA    11,2048(,12)
         LA    11,2048(,11)
         USING P98,12,11
         LA    9,Q98-0(10)
         CL    9,148(,13)
         BC    10,*+14
         L     15,152(,13)
         BALR  14,15
         DC    AL1(25),AL3(17)
         L     2,3072(,10)
         LTR   2,2
         BC    7,L100
         L     15,152(,13)
         BALR  14,15
         DC    AL1(6),AL3(17)
L100     DS    0H
         LH    2,4(,2)
         L     1,3048(,10)
         LH    3,2948(,1)
         CR    2,3
         LA    2,1
         BC    4,*+6
         SLR   2,2
         STC   2,3040(,10)
B99      EQU   P98
L99      DS    0H
         LA    9,Q98-0(10)
         IC    15,3040(,10)
         N     15,=F'255'
         LA    9,3072(,10)
         LM    10,14,3052(10)
         BCR   15,14
Q98      EQU   2968
         LTORG
R98      EQU   *
         DROP  12,11
* add
P101     DS    0H
         LR    1,10
         LR    10,9
         S     10,144(,13)
         STM   11,14,3056(10)
         ST    1,3052(,10)
         ST    0,3048(,10)
         LR    12,15
         LA    11,2048(,12)
         LA    11,2048(,11)
         USING P101,12,11
         LA    9,Q101-0(10)
         CL    9,148(,13)
         BC    10,*+14
         L     15,152(,13)
         BALR  14,15
         DC    AL1(25),AL3(19)
         L     1,3048(,10)
         LH    2,2944(,1)
         L     3,3072(,10)
         LTR   3,3
         BC    7,L103
         L     15,152(,13)
         BALR  14,15
         DC    AL1(6),AL3(19)
L103     DS    0H
         LH    3,4(,3)
         AR    2,3
         SLL   2,16
         SRA   2,16
         L     1,3048(,10)
         STH   2,2944(,1)
B102     EQU   P101
L102     DS    0H
         LA    9,Q101-0(10)
         LA    9,3072(,10)
         LM    10,14,3052(10)
         BCR   15,14
Q101     EQU   2968
         LTORG
R101     EQU   *
         DROP  12,11
* run
P97      DS    0H
         LR    1,10
         LR    10,9
         S     10,144(,13)
         STM   11,14,3056(10)
         ST    1,3052(,10)
         ST    0,3048(,10)
         LR    12,15
         LA    11,2048(,12)
         LA    11,2048(,11)
         USING P97,12,11
         LA    9,Q97-0(10)
         CL    9,148(,13)
         BC    10,*+14
         L     15,152(,13)
         BALR  14,15
         DC    AL1(25),AL3(20)
         LA    2,2952(,10)
         S     9,=F'8'
         ST    2,0(,9)
         L     2,0(,9)
         L     3,=V(@OBJE067)
         ST    3,0(,2)
         L     2,0(,9)
         LA    3,10
         LA    4,5
         S     9,=F'12'
         ST    2,0(,9)
         ST    3,4(,9)
         ST    4,8(,9)
         L     1,3048(,10)
         LR    0,1
         L     15,=V(@OBJE043)
         BALR  14,15
K105     EQU   *
         LA    9,12(,9)
         LR    2,15
         LA    9,8(,9)
         LA    2,1
         LA    3,6
         S     9,=F'4'
         ST    3,0(,9)
         LR    15,2
         LR    14,3
         CR    2,3
         BC    2,L106
         LR    1,15
         A     1,=F'32768'
         CL    1,=F'65535'
         BC    13,L108
         L     15,152(,13)
         BALR  14,15
         DC    AL1(5),AL3(22)
L108     DS    0H
         LR    1,14
         A     1,=F'32768'
         CL    1,=F'65535'
         BC    13,L109
         L     15,152(,13)
         BALR  14,15
         DC    AL1(5),AL3(22)
L109     DS    0H
         STH   15,2940(,10)
L107     DS    0H
         LA    2,2952(,10)
         S     9,=F'8'
         ST    2,0(,9)
         L     2,0(,9)
         L     2,0(,2)
         L     2,28(,2)
         S     9,=F'8'
         ST    2,0(,9)
         L     2,8(,9)
         LA    15,6
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@NEW)
         BALR  14,15
K111     EQU   *
         LR    3,15
         S     9,=F'8'
         ST    3,0(,9)
         L     3,0(,9)
         L     4,=A(G94)
         ST    4,0(,3)
         S     9,=F'4'
         ST    2,0(,9)
         L     2,4(,9)
         LH    3,2940(,10)
         LA    4,10
         LR    1,3
         MR    0,4
         LR    3,1
         SLL   3,16
         SRA   3,16
         S     9,=F'8'
         ST    2,0(,9)
         ST    3,4(,9)
         L     1,3048(,10)
         LR    0,1
         L     15,=A(P93)
         BALR  14,15
K112     EQU   *
         LA    9,8(,9)
         L     2,0(,9)
         LA    9,4(,9)
         LR    3,15
         LTR   3,3
         BC    7,L113
         L     15,0(,9)
         ST    15,80(,13)
         LA    15,22
         ST    15,84(,13)
         LA    1,80(,13)
         L     15,=V(P7@DISP)
         BALR  14,15
K114     EQU   *
         SR    15,15
         ST    15,0(,9)
L113     DS    0H
         L     3,0(,9)
         S     9,=F'8'
         ST    2,0(,9)
         ST    3,4(,9)
         L     15,16(,9)
         LR    0,10
         BALR  14,15
K115     EQU   *
         LA    9,8(,9)
         LA    9,8(,9)
         LA    9,16(,9)
L110     DS    0H
         LH    15,2940(,10)
         C     15,0(,9)
         BC    8,L106
         A     15,=F'1'
         STH   15,2940(,10)
         BC    15,L107
L106     DS    0H
         LA    9,4(,9)
         LA    2,35
         STH   2,2948(,10)
         LA    2,2952(,10)
         S     9,=F'8'
         ST    2,0(,9)
         L     2,0(,9)
         L     3,=A(P98)
         S     9,=F'8'
         ST    2,0(,9)
         ST    3,4(,9)
         L     1,3048(,10)
         LR    0,1
         L     15,=V(@OBJE062)
         BALR  14,15
K116     EQU   *
         LA    9,8(,9)
         LR    2,15
         ST    2,2936(,10)
         LA    9,8(,9)
         L     2,2936(,10)
         LTR   2,2
         BC    7,L117
         L     15,152(,13)
         BALR  14,15
         DC    AL1(6),AL3(24)
L117     DS    0H
         LH    2,4(,2)
         SLR   3,3
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
         BALR  14,15
K118     EQU   *
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
K119     EQU   *
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@TEND)
         BALR  14,15
K120     EQU   *
         LA    15,24
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@IOCHK)
         BALR  14,15
K121     EQU   *
         LA    2,2952(,10)
         S     9,=F'8'
         ST    2,0(,9)
         L     2,0(,9)
         L     3,=A(P98)
         S     9,=F'8'
         ST    2,0(,9)
         ST    3,4(,9)
         L     1,3048(,10)
         LR    0,1
         L     15,=V(@OBJE054)
         BALR  14,15
K122     EQU   *
         LA    9,8(,9)
         LR    2,15
         ST    2,2936(,10)
         LA    9,8(,9)
         L     2,2936(,10)
         LTR   2,2
         BC    7,L123
         L     15,152(,13)
         BALR  14,15
         DC    AL1(6),AL3(25)
L123     DS    0H
         LH    2,4(,2)
         SLR   3,3
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
         BALR  14,15
K124     EQU   *
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
K125     EQU   *
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@TEND)
         BALR  14,15
K126     EQU   *
         LA    15,25
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@IOCHK)
         BALR  14,15
K127     EQU   *
         LA    2,5
         STH   2,2948(,10)
         LA    2,2952(,10)
         S     9,=F'8'
         ST    2,0(,9)
         L     2,0(,9)
         L     3,=A(P98)
         S     9,=F'8'
         ST    2,0(,9)
         ST    3,4(,9)
         L     1,3048(,10)
         LR    0,1
         L     15,=V(@OBJE062)
         BALR  14,15
K128     EQU   *
         LA    9,8(,9)
         LR    2,15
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
K129     EQU   *
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
K130     EQU   *
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@TEND)
         BALR  14,15
K131     EQU   *
         LA    15,27
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@IOCHK)
         BALR  14,15
K132     EQU   *
         LA    9,8(,9)
         SLR   2,2
         STH   2,2944(,10)
         LA    2,2952(,10)
         S     9,=F'8'
         ST    2,0(,9)
         L     2,0(,9)
         L     3,=A(P101)
         S     9,=F'8'
         ST    2,0(,9)
         ST    3,4(,9)
         L     1,3048(,10)
         LR    0,1
         L     15,=V(@OBJE055)
         BALR  14,15
K133     EQU   *
         LA    9,8(,9)
         LA    9,8(,9)
         LH    2,2944(,10)
         SLR   3,3
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
         BALR  14,15
K134     EQU   *
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
K135     EQU   *
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@TEND)
         BALR  14,15
K136     EQU   *
         LA    15,29
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@IOCHK)
         BALR  14,15
K137     EQU   *
B104     EQU   P97
L104     DS    0H
         LA    9,Q97-0(10)
         LA    9,3072(,10)
         LM    10,14,3052(10)
         BCR   15,14
Q97      EQU   2936
         LTORG
R97      EQU   *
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
K138     EQU   *
         LR    9,15
         LR    10,9
         S     10,144(,13)
         LA    9,Q1-0(10)
         LA    15,1
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@MODE)
         BALR  14,15
K139     EQU   *
         L     15,=V(@OBJE000)
         BALR  14,15
         LR    0,10
         L     15,=A(P97)
         BALR  14,15
K141     EQU   *
B140     EQU   P1
L140     DS    0H
         LA    9,Q1-0(10)
         LA    1,80(,13)
         L     15,=V(P7@DONE)
         BALR  14,15
K142     EQU   *
         L     13,4(,13)
         LM    14,12,12(13)
         SLR   15,15
         BCR   15,14
Q1       EQU   2968
         LTORG
R1       EQU   *
         DROP  12,11
PASLINE  CSECT
         DC    A(K96),F'12',A(K105),F'21',A(K111),F'22',A(K112),F'22'
         DC    A(K114),F'22',A(K115),F'22',A(K116),F'24',A(K118),F'24'
         DC    A(K119),F'24',A(K120),F'24',A(K121),F'24',A(K122),F'25'
         DC    A(K124),F'25',A(K125),F'25',A(K126),F'25',A(K127),F'25'
         DC    A(K128),F'27',A(K129),F'27',A(K130),F'27',A(K131),F'27'
         DC    A(K132),F'27',A(K133),F'28',A(K134),F'28',A(K135),F'28'
         DC    A(K136),F'28',A(K137),F'28',A(K138),F'29',A(K139),F'29'
         DC    A(K141),F'31',A(K142),F'32'
         DC    A(0)
PASDATA  CSECT
G94 DS    0F
         DC    F'6',F'-6'
         DC    V(@OBJE003)
PASRTAB  DC    F'5'
         DC    A(P93,R93),AL1(9)
         DC    X'E3C9D5E34BC9D5C9E340404040404040'
         DC    X'404040404040404040404040404040'
         DC    A(P98,R98),AL1(5)
         DC    X'C2C5D3D6E64040404040404040404040'
         DC    X'404040404040404040404040404040'
         DC    A(P101,R101),AL1(3)
         DC    X'C1C4C440404040404040404040404040'
         DC    X'404040404040404040404040404040'
         DC    A(P97,R97),AL1(3)
         DC    X'D9E4D540404040404040404040404040'
         DC    X'404040404040404040404040404040'
         DC    A(P1,R1),AL1(16)
         DC    X'A3888540948189954097999687998194'
         DC    X'404040404040404040404040404040'
PASGLOB  CSECT
GLOBSIZE EQU   *-PASGLOB
         END   P7@GO
* pasc370: 0 errors
