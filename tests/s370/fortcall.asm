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
K12      EQU   *
         LR    9,15
         LR    10,9
         S     10,144(,13)
         LA    9,Q1-0(10)
         LA    2,1
         LA    3,5
         S     9,=F'4'
         ST    3,0(,9)
         LR    15,2
         LR    14,3
         CR    2,3
         BC    2,L13
         ST    15,480(,13)
L14      DS    0H
         L     2,480(,13)
         BCTR  2,0
         CL    2,=F'5'
         BC    4,L15
         L     15,152(,13)
         BALR  14,15
         DC    AL1(4),AL3(17)
L15      DS    0H
         SLL   2,2
         LA    1,432(,13)
         AR    2,1
         L     3,480(,13)
         L     4,480(,13)
         LR    1,3
         MR    0,4
         SLDA  0,32
         BC    14,L16
         L     15,152(,13)
         BALR  14,15
         DC    AL1(19),AL3(17)
L16      DS    0H
         LR    3,0
         ST    3,0(,2)
         L     15,480(,13)
         C     15,0(,9)
         BC    8,L13
         A     15,=F'1'
         ST    15,480(,13)
         BC    15,L14
L13      DS    0H
         LA    9,4(,9)
         LA    2,5
         L     15,=A(G17)
         ST    15,80(,13)
         LA    15,5
         ST    15,84(,13)
         ST    2,88(,13)
         LA    15,344(,13)
         ST    15,92(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRS)
         BALR  14,15
K18      EQU   *
         LA    2,5
         LA    3,432(,13)
         S     9,=F'8'
         ST    2,0(,9)
         ST    3,4(,9)
         LA    1,0(,9)
         ST    1,80(,13)
         L     1,4(,9)
         ST    1,84(,13)
         OI    84(13),X'80'
         LA    1,80(,13)
         L     15,=V(ISUM)
         BALR  14,15
         LR    15,0
         LA    9,8(,9)
         LR    2,15
         LA    3,1
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
         BALR  14,15
K19      EQU   *
         LA    15,344(,13)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
K20      EQU   *
         LA    2,5
         L     15,=A(G21)
         ST    15,80(,13)
         LA    15,5
         ST    15,84(,13)
         ST    2,88(,13)
         LA    15,344(,13)
         ST    15,92(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRS)
         BALR  14,15
K22      EQU   *
         LD    0,=X'4130000000000000'
         LD    2,=X'4140000000000000'
         S     9,=F'16'
         STD   0,0(,9)
         STD   2,8(,9)
         LA    1,0(,9)
         ST    1,80(,13)
         LA    1,8(,9)
         ST    1,84(,13)
         OI    84(13),X'80'
         LA    1,80(,13)
         L     15,=V(DHYP2)
         BALR  14,15
         STD   0,160(,13)
         LM    0,1,160(13)
         LA    9,16(,9)
         STM   0,1,160(13)
         LD    0,160(,13)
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
K23      EQU   *
         LD    0,3032(,10)
         LA    15,344(,13)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
K24      EQU   *
         LA    2,1
         LA    3,3
         S     9,=F'4'
         ST    3,0(,9)
         LR    15,2
         LR    14,3
         CR    2,3
         BC    2,L25
         ST    15,480(,13)
L26      DS    0H
         L     2,480(,13)
         BCTR  2,0
         CL    2,=F'3'
         BC    4,L27
         L     15,152(,13)
         BALR  14,15
         DC    AL1(4),AL3(20)
L27      DS    0H
         SLL   2,3
         LA    1,456(,13)
         AR    2,1
         L     3,480(,13)
         LR    1,3
         X     1,=X'80000000'
         ST    1,164(,13)
         MVC   160(4,13),=X'4E000000'
         LD    0,160(,13)
         SD    0,=X'4E00000080000000'
         STD   0,160(,13)
         LD    0,160(,13)
         STD   0,0(,2)
         L     15,480(,13)
         C     15,0(,9)
         BC    8,L25
         A     15,=F'1'
         ST    15,480(,13)
         BC    15,L26
L25      DS    0H
         LA    9,4(,9)
         LA    2,3
         LA    3,456(,13)
         LD    0,=X'4128000000000000'
         S     9,=F'16'
         ST    2,0(,9)
         ST    3,4(,9)
         STD   0,8(,9)
         LA    1,0(,9)
         ST    1,80(,13)
         L     1,4(,9)
         ST    1,84(,13)
         LA    1,8(,9)
         ST    1,88(,13)
         OI    88(13),X'80'
         LA    1,80(,13)
         L     15,=V(SCALE)
         BALR  14,15
         LA    9,16(,9)
         LA    2,1
         LA    3,3
         S     9,=F'4'
         ST    3,0(,9)
         LR    15,2
         LR    14,3
         CR    2,3
         BC    2,L28
         ST    15,480(,13)
L29      DS    0H
         L     2,480(,13)
         BCTR  2,0
         CL    2,=F'3'
         BC    4,L30
         L     15,152(,13)
         BALR  14,15
         DC    AL1(4),AL3(22)
L30      DS    0H
         SLL   2,3
         LA    1,456(,13)
         AR    2,1
         LR    1,2
         LD    0,0(,1)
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
K31      EQU   *
         LD    0,3032(,10)
         L     15,480(,13)
         C     15,0(,9)
         BC    8,L28
         A     15,=F'1'
         ST    15,480(,13)
         BC    15,L29
L28      DS    0H
         LA    9,4(,9)
         LA    15,344(,13)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
K32      EQU   *
         LA    2,41
         ST    2,488(,13)
         LA    2,488(,13)
         S     9,=F'4'
         ST    2,0(,9)
         L     1,0(,9)
         ST    1,80(,13)
         OI    80(13),X'80'
         LA    1,80(,13)
         L     15,=V(BUMP)
         BALR  14,15
         LA    9,4(,9)
         LA    2,5
         L     15,=A(G33)
         ST    15,80(,13)
         LA    15,5
         ST    15,84(,13)
         ST    2,88(,13)
         LA    15,344(,13)
         ST    15,92(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRS)
         BALR  14,15
K34      EQU   *
         L     2,488(,13)
         LA    3,1
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
         BALR  14,15
K35      EQU   *
         LA    15,344(,13)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
K36      EQU   *
         LA    2,7
         L     15,=A(G37)
         ST    15,80(,13)
         LA    15,7
         ST    15,84(,13)
         ST    2,88(,13)
         LA    15,344(,13)
         ST    15,92(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRS)
         BALR  14,15
K38      EQU   *
         LA    2,2
         LA    3,432(,13)
         S     9,=F'8'
         ST    2,0(,9)
         ST    3,4(,9)
         LA    1,0(,9)
         ST    1,80(,13)
         L     1,4(,9)
         ST    1,84(,13)
         OI    84(13),X'80'
         LA    1,80(,13)
         L     15,=V(ISUM)
         BALR  14,15
         LR    15,0
         LA    9,8(,9)
         LR    2,15
         S     9,=F'4'
         ST    2,0(,9)
         LD    0,=X'4110000000000000'
         LD    2,=X'4120000000000000'
         S     9,=F'16'
         STD   0,0(,9)
         STD   2,8(,9)
         LA    1,0(,9)
         ST    1,80(,13)
         LA    1,8(,9)
         ST    1,84(,13)
         OI    84(13),X'80'
         LA    1,80(,13)
         L     15,=V(DHYP2)
         BALR  14,15
         STD   0,160(,13)
         LM    0,1,160(13)
         LA    9,16(,9)
         L     2,0(,9)
         LA    9,4(,9)
         STM   0,1,160(13)
         LD    0,160(,13)
         STD   0,80(,13)
         STD   0,3024(,10)
         LA    1,80(,13)
         L     15,=V(P7@TRUNC)
         BALR  14,15
K39      EQU   *
         LD    0,3024(,10)
         LR    0,15
         LR    15,0
         LR    3,15
         AR    2,3
         BC    14,L40
         L     15,152(,13)
         BALR  14,15
         DC    AL1(19),AL3(27)
L40      DS    0H
         LA    3,1
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
         BALR  14,15
K41      EQU   *
         LA    15,344(,13)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
K42      EQU   *
         LA    2,111
         ST    2,496(,13)
         LA    2,216
         LA    3,496(,13)
         S     9,=F'8'
         ST    2,0(,9)
         ST    3,4(,9)
         LA    1,0(,9)
         LA    1,3(,1)
         ST    1,80(,13)
         L     1,4(,9)
         LA    1,3(,1)
         ST    1,84(,13)
         OI    84(13),X'80'
         LA    1,80(,13)
         L     15,=V(CCOPY)
         BALR  14,15
         LA    9,8(,9)
         LA    2,5
         L     15,=A(G43)
         ST    15,80(,13)
         LA    15,5
         ST    15,84(,13)
         ST    2,88(,13)
         LA    15,344(,13)
         ST    15,92(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRS)
         BALR  14,15
K44      EQU   *
         L     2,496(,13)
         LA    3,1
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRC)
         BALR  14,15
K45      EQU   *
         LA    2,64
         LA    3,1
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRC)
         BALR  14,15
K46      EQU   *
         L     2,496(,13)
         LA    3,216
         CR    2,3
         LA    2,1
         BC    8,*+6
         SLR   2,2
         LA    3,5
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRB)
         BALR  14,15
K47      EQU   *
         LA    15,344(,13)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
K48      EQU   *
         LA    1,80(,13)
         L     15,=V(P7@DONE)
         BALR  14,15
K49      EQU   *
         L     13,4(,13)
         LM    14,12,12(13)
         SLR   15,15
         BCR   15,14
Q1       EQU   2968
         LTORG
R1       EQU   *
         DROP  12,11
PASLINE  CSECT
         DC    A(K12),F'15',A(K18),F'18',A(K19),F'18',A(K20),F'18'
         DC    A(K22),F'19',A(K23),F'19',A(K24),F'19',A(K31),F'22'
         DC    A(K32),F'23',A(K34),F'26',A(K35),F'26',A(K36),F'26'
         DC    A(K38),F'27',A(K39),F'27',A(K41),F'27',A(K42),F'27'
         DC    A(K44),F'30',A(K45),F'30',A(K46),F'30',A(K47),F'30'
         DC    A(K48),F'30',A(K49),F'31'
         DC    A(0)
PASDATA  CSECT
G17      DC    X'89A2A49440'
G21      DC    X'88A897F240'
G33      DC    X'82A4949740'
G37      DC    X'9585A2A3858440'
G43      DC    X'8388819940'
PASRTAB  DC    F'1'
         DC    A(P1,R1),AL1(16)
         DC    X'A3888540948189954097999687998194'
         DC    X'404040404040404040404040404040'
PASGLOB  CSECT
G2       DS    0D
         DS    20X
G3       DS    0D
         DS    24X
G4       DS    0D
         DS    4X
G5       DS    0D
         DS    4X
G6       DS    0D
         DS    4X
GLOBSIZE EQU   *-PASGLOB
         END   P7@GO
* pasc370: 0 errors
