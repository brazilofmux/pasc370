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
* ta.init
P2       DS    0H
         LR    1,10
         LR    10,9
         S     10,144(,13)
         STM   11,14,3056(10)
         ST    1,3052(,10)
         ST    0,3048(,10)
         LR    12,15
         LA    11,2048(,12)
         LA    11,2048(,11)
         USING P2,12,11
         LA    9,Q2-0(10)
         C     9,148(,13)
         BC    10,*+14
         L     15,152(,13)
         BALR  14,15
         DC    AL1(25),AL3(18)
         LA    15,1
         ST    15,3040(,10)
         L     2,3072(,10)
         IC    3,3079(,10)
         N     3,=F'255'
         L     1,=F'4999'
         AR    1,2
         STC   3,0(,1)
B10      EQU   P2
L10      DS    0H
         LA    9,Q2-0(10)
         L     15,3040(,10)
         LA    9,3072(,10)
         LM    10,14,3052(10)
         BCR   15,14
Q2       EQU   2968
         LTORG
R2       EQU   *
         DROP  12,11
* ta.p
P3       DS    0H
         LR    1,10
         LR    10,9
         S     10,144(,13)
         STM   11,14,3056(10)
         ST    1,3052(,10)
         ST    0,3048(,10)
         LR    12,15
         LA    11,2048(,12)
         LA    11,2048(,11)
         USING P3,12,11
         LA    9,Q3-0(10)
         C     9,148(,13)
         BC    10,*+14
         L     15,152(,13)
         BALR  14,15
         DC    AL1(25),AL3(19)
         LA    2,3
         L     15,=A(G12)
         ST    15,80(,13)
         LA    15,3
         ST    15,84(,13)
         ST    2,88(,13)
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,92(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRS)
         BALR  14,15
K13      EQU   *
         L     2,3072(,10)
         L     1,=F'4999'
         AR    1,2
         IC    2,0(,1)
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
K14      EQU   *
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
K15      EQU   *
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@TEND)
         BALR  14,15
K16      EQU   *
         LA    15,19
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@IOCHK)
         BALR  14,15
K17      EQU   *
B11      EQU   P3
L11      DS    0H
         LA    9,Q3-0(10)
         LA    9,3072(,10)
         LM    10,14,3052(10)
         BCR   15,14
Q3       EQU   2968
         LTORG
R3       EQU   *
         DROP  12,11
* tb.p
P5       DS    0H
         LR    1,10
         LR    10,9
         S     10,144(,13)
         STM   11,14,3056(10)
         ST    1,3052(,10)
         ST    0,3048(,10)
         LR    12,15
         LA    11,2048(,12)
         LA    11,2048(,11)
         USING P5,12,11
         LA    9,Q5-0(10)
         C     9,148(,13)
         BC    10,*+14
         L     15,152(,13)
         BALR  14,15
         DC    AL1(25),AL3(20)
         LA    2,3
         L     15,=A(G19)
         ST    15,80(,13)
         LA    15,3
         ST    15,84(,13)
         ST    2,88(,13)
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,92(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRS)
         BALR  14,15
K20      EQU   *
         L     2,3072(,10)
         L     1,=F'4999'
         AR    1,2
         IC    2,0(,1)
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
K21      EQU   *
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
K22      EQU   *
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@TEND)
         BALR  14,15
K23      EQU   *
         LA    15,20
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@IOCHK)
         BALR  14,15
K24      EQU   *
B18      EQU   P5
L18      DS    0H
         LA    9,Q5-0(10)
         LA    9,3072(,10)
         LM    10,14,3052(10)
         BCR   15,14
Q5       EQU   2968
         LTORG
R5       EQU   *
         DROP  12,11
* byval
P25      DS    0H
         LR    1,10
         LR    10,9
         S     10,144(,13)
         STM   11,14,3056(10)
         ST    1,3052(,10)
         ST    0,3048(,10)
         LR    12,15
         LA    11,2048(,12)
         LA    11,2048(,11)
         USING P25,12,11
         L     9,=A(Q25-0)
         AR    9,10
         C     9,148(,13)
         BC    10,*+14
         L     15,152(,13)
         BALR  14,15
         DC    AL1(25),AL3(21)
         L     14,=F'-2036'
         LA    14,0(14,10)
         L     1,3072(,10)
         LR    0,1
         L     15,=F'5004'
         LR    1,15
         MVCL  14,0
         L     15,=A(G4)
         ST    15,2964(,10)
         L     2,=F'-2036'
         AR    2,10
         S     9,=F'8'
         ST    2,0(,9)
         L     15,0(,9)
         L     14,=F'5000'
         L     15,0(14,15)
         ST    15,80(,13)
         LA    15,21
         ST    15,84(,13)
         LA    1,80(,13)
         L     15,=V(P7@VCHK)
         BALR  14,15
K27      EQU   *
         L     2,0(,9)
         L     14,=F'5000'
         L     2,0(14,2)
         L     2,8(,2)
         S     9,=F'8'
         ST    2,0(,9)
         L     2,8(,9)
         S     9,=F'4'
         ST    2,0(,9)
         L     15,4(,9)
         LR    0,10
         BALR  14,15
K28      EQU   *
         LA    9,4(,9)
         LA    9,16(,9)
B26      EQU   P25
L26      DS    0H
         L     9,=A(Q25-0)
         AR    9,10
         LA    9,3072(,10)
         LM    10,14,3052(10)
         BCR   15,14
Q25      EQU   -2040
         LTORG
R25      EQU   *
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
K29      EQU   *
         LR    9,15
         LR    10,9
         S     10,144(,13)
         LA    9,Q1-0(10)
         LA    15,1
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@MODE)
         BALR  14,15
K30      EQU   *
         LA    2,944(,13)
         S     9,=F'8'
         ST    2,0(,9)
         L     2,0(,9)
         L     3,=A(G4)
         L     14,=F'5000'
         ST    3,0(14,2)
         L     2,0(,9)
         LA    3,167
         S     9,=F'8'
         ST    2,0(,9)
         ST    3,4(,9)
         LR    0,10
         L     15,=A(P2)
         BALR  14,15
K32      EQU   *
         LA    9,8(,9)
         LR    2,15
         LA    9,8(,9)
         L     2,=A(PASGLOB+5952)
         S     9,=F'8'
         ST    2,0(,9)
         L     2,0(,9)
         L     3,=A(G6)
         L     14,=F'5000'
         ST    3,0(14,2)
         L     2,0(,9)
         LA    3,168
         S     9,=F'8'
         ST    2,0(,9)
         ST    3,4(,9)
         LR    0,10
         L     15,=A(P2)
         BALR  14,15
K33      EQU   *
         LA    9,8(,9)
         LR    2,15
         LA    9,8(,9)
         LA    2,944(,13)
         S     9,=F'8'
         ST    2,0(,9)
         L     15,0(,9)
         L     14,=F'5000'
         L     15,0(14,15)
         ST    15,80(,13)
         LA    15,25
         ST    15,84(,13)
         LA    1,80(,13)
         L     15,=V(P7@VCHK)
         BALR  14,15
K34      EQU   *
         L     2,0(,9)
         L     14,=F'5000'
         L     2,0(14,2)
         L     2,8(,2)
         S     9,=F'8'
         ST    2,0(,9)
         L     2,8(,9)
         S     9,=F'4'
         ST    2,0(,9)
         L     15,4(,9)
         LR    0,10
         BALR  14,15
K35      EQU   *
         LA    9,4(,9)
         LA    9,16(,9)
         L     2,=A(PASGLOB+5952)
         L     1,=A(PASGLOB+10960)
         ST    2,0(,1)
         L     1,=A(PASGLOB+10960)
         L     2,0(,1)
         LTR   2,2
         BC    7,L36
         L     15,152(,13)
         BALR  14,15
         DC    AL1(6),AL3(27)
L36      DS    0H
         S     9,=F'8'
         ST    2,0(,9)
         L     15,0(,9)
         L     14,=F'5000'
         L     15,0(14,15)
         ST    15,80(,13)
         LA    15,27
         ST    15,84(,13)
         LA    1,80(,13)
         L     15,=V(P7@VCHK)
         BALR  14,15
K37      EQU   *
         L     2,0(,9)
         L     14,=F'5000'
         L     2,0(14,2)
         L     2,8(,2)
         S     9,=F'8'
         ST    2,0(,9)
         L     2,8(,9)
         S     9,=F'4'
         ST    2,0(,9)
         L     15,4(,9)
         LR    0,10
         BALR  14,15
K38      EQU   *
         LA    9,4(,9)
         LA    9,16(,9)
         L     2,=A(PASGLOB+5952)
         S     9,=F'4'
         ST    2,0(,9)
         LR    0,10
         L     15,=A(P25)
         BALR  14,15
K39      EQU   *
         LA    9,4(,9)
         L     1,=A(PASGLOB+10960)
         L     2,0(,1)
         LTR   2,2
         BC    7,L40
         L     15,152(,13)
         BALR  14,15
         DC    AL1(6),AL3(29)
L40      DS    0H
         L     14,=F'5000'
         L     2,0(14,2)
         L     3,=A(G6)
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
K41      EQU   *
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
K42      EQU   *
         LA    2,944(,13)
         L     14,=F'5000'
         L     2,0(14,2)
         L     3,=A(G6)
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
         LA    15,29
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@IOCHK)
         BALR  14,15
K46      EQU   *
B31      EQU   P1
L31      DS    0H
         LA    9,Q1-0(10)
         LA    1,80(,13)
         L     15,=V(P7@DONE)
         BALR  14,15
K47      EQU   *
         L     13,4(,13)
         LM    14,12,12(13)
         SLR   15,15
         BCR   15,14
Q1       EQU   2968
         LTORG
R1       EQU   *
         DROP  12,11
PASLINE  CSECT
         DC    A(K13),F'19',A(K14),F'19',A(K15),F'19',A(K16),F'19'
         DC    A(K17),F'19',A(K20),F'20',A(K21),F'20',A(K22),F'20'
         DC    A(K23),F'20',A(K24),F'20',A(K27),F'21',A(K28),F'21'
         DC    A(K29),F'21',A(K30),F'21',A(K32),F'23',A(K33),F'24'
         DC    A(K34),F'25',A(K35),F'25',A(K37),F'27',A(K38),F'27'
         DC    A(K39),F'28',A(K41),F'29',A(K42),F'29',A(K43),F'29'
         DC    A(K44),F'29',A(K45),F'29',A(K46),F'29',A(K47),F'30'
         DC    A(0)
PASDATA  CSECT
G4 DS    0F
         DC    F'5004',F'-5004'
         DC    A(P3)
G6 DS    0F
         DC    F'5004',F'-5004'
         DC    A(P5)
G12      DC    X'A3814000'
G19      DC    X'A3824000'
PASRTAB  DC    F'5'
         DC    A(P2,R2),AL1(7)
         DC    X'E3C14BC9D5C9E3404040404040404040'
         DC    X'404040404040404040404040404040'
         DC    A(P3,R3),AL1(4)
         DC    X'E3C14BD7404040404040404040404040'
         DC    X'404040404040404040404040404040'
         DC    A(P5,R5),AL1(4)
         DC    X'E3C24BD7404040404040404040404040'
         DC    X'404040404040404040404040404040'
         DC    A(P25,R25),AL1(5)
         DC    X'C2E8E5C1D34040404040404040404040'
         DC    X'404040404040404040404040404040'
         DC    A(P1,R1),AL1(16)
         DC    X'A3888540948189954097999687998194'
         DC    X'404040404040404040404040404040'
PASGLOB  CSECT
G7       DS    0D
         DS    5004X
G8       DS    0D
         DS    5004X
G9       DS    0D
         DS    4X
GLOBSIZE EQU   *-PASGLOB
         END   P7@GO
* pasc370: 0 errors
