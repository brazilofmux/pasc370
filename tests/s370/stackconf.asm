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
* copied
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
         DC    AL1(25),AL3(11)
         L     1,3076(,10)
         L     15,3080(,10)
         SR    15,1
         A     15,=F'1'
         LR    1,15
         M     0,=F'4'
         LR    2,1
         LR    15,2
         A     15,=F'7'
         N     15,=F'-8'
         SR    9,15
         C     9,148(,13)
         BC    10,L6
         L     15,152(,13)
         BALR  14,15
         DC    AL1(25),AL3(10)
L6       DS    0H
         LR    14,9
         L     0,3072(,10)
         LR    15,2
         LR    1,15
         MVCL  14,0
         ST    9,3072(,10)
         ST    9,2964(,10)
         L     1,=A(PASGLOB+400432)
         L     2,0(,1)
         LTR   2,2
         BC    7,L7
         L     15,152(,13)
         BALR  14,15
         DC    AL1(6),AL3(12)
L7       DS    0H
         L     2,0(,2)
         LA    3,77
         CR    2,3
         LA    2,1
         BC    7,*+6
         SLR   2,2
         LTR   2,2
         BC    7,L8
         L     1,=A(PASGLOB+400432)
         L     3,0(,1)
         LTR   3,3
         BC    7,L9
         L     15,152(,13)
         BALR  14,15
         DC    AL1(6),AL3(12)
L9       DS    0H
         L     1,=F'399996'
         AR    1,3
         L     3,0(,1)
         LA    4,78
         CR    3,4
         LA    3,1
         BC    7,*+6
         SLR   3,3
         LR    2,3
L8       DS    0H
         LTR   2,2
         BC    8,L10
         LA    2,9
         L     15,=A(G11)
         ST    15,80(,13)
         LA    15,9
         ST    15,84(,13)
         ST    2,88(,13)
         LA    15,344(,13)
         ST    15,92(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRS)
         BALR  14,15
K12      EQU   *
         LA    15,344(,13)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
K13      EQU   *
L10      DS    0H
         L     2,3072(,10)
         L     3,3076(,10)
         L     1,3076(,10)
         SR    3,1
         L     15,3080(,10)
         SR    15,1
         CLR   3,15
         BC    12,L14
         L     15,152(,13)
         BALR  14,15
         DC    AL1(4),AL3(13)
L14      DS    0H
         SLL   3,2
         AR    2,3
         L     3,3084(,10)
         ST    3,0(,2)
         L     2,3084(,10)
         LA    3,5
         CR    2,3
         LA    2,1
         BC    8,*+6
         SLR   2,2
         LTR   2,2
         BC    8,L15
         LA    2,9
         L     15,=A(G16)
         ST    15,80(,13)
         LA    15,9
         ST    15,84(,13)
         ST    2,88(,13)
         LA    15,344(,13)
         ST    15,92(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRS)
         BALR  14,15
K17      EQU   *
         LA    15,344(,13)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
K18      EQU   *
L15      DS    0H
         LA    2,432(,13)
         LA    3,1
         L     4,=F'100000'
         L     5,3084(,10)
         A     5,=F'1'
         BC    14,L19
         L     15,152(,13)
         BALR  14,15
         DC    AL1(19),AL3(15)
L19      DS    0H
         S     9,=F'16'
         ST    2,0(,9)
         ST    3,4(,9)
         ST    4,8(,9)
         ST    5,12(,9)
         L     1,3048(,10)
         LR    0,1
         L     15,=A(P5)
         BALR  14,15
K20      EQU   *
         LA    9,16(,9)
         LA    9,3072(,10)
         LM    10,14,3052(10)
         BCR   15,14
Q5       EQU   2960
         LTORG
R5       EQU   *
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
K21      EQU   *
         LR    9,15
         LR    10,9
         S     10,144(,13)
         LA    9,Q1-0(10)
         L     15,=F'400000'
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@NEW)
         BALR  14,15
K22      EQU   *
         LR    2,15
         L     1,=A(PASGLOB+400432)
         ST    2,0(,1)
         LA    2,1
         L     3,=F'100000'
         S     9,=F'4'
         ST    3,0(,9)
         LR    15,2
         LR    14,3
         CR    2,3
         BC    2,L23
         L     1,=A(PASGLOB+400440)
         ST    15,0(,1)
L24      DS    0H
         L     1,=A(PASGLOB+400440)
         L     2,0(,1)
         BCTR  2,0
         CL    2,=F'100000'
         BC    4,L25
         L     15,152(,13)
         BALR  14,15
         DC    AL1(4),AL3(20)
L25      DS    0H
         SLL   2,2
         LA    1,432(,13)
         AR    2,1
         L     1,=A(PASGLOB+400440)
         L     3,0(,1)
         ST    3,0(,2)
         L     1,=A(PASGLOB+400432)
         L     2,0(,1)
         LTR   2,2
         BC    7,L26
         L     15,152(,13)
         BALR  14,15
         DC    AL1(6),AL3(21)
L26      DS    0H
         L     1,=A(PASGLOB+400440)
         L     3,0(,1)
         BCTR  3,0
         CL    3,=F'100000'
         BC    4,L27
         L     15,152(,13)
         BALR  14,15
         DC    AL1(4),AL3(21)
L27      DS    0H
         SLL   3,2
         AR    2,3
         LA    3,77
         ST    3,0(,2)
         L     1,=A(PASGLOB+400440)
         L     15,0(,1)
         C     15,0(,9)
         BC    8,L23
         A     15,=F'1'
         ST    15,0(,1)
         BC    15,L24
L23      DS    0H
         LA    9,4(,9)
         L     1,=A(PASGLOB+400432)
         L     2,0(,1)
         LTR   2,2
         BC    7,L28
         L     15,152(,13)
         BALR  14,15
         DC    AL1(6),AL3(23)
L28      DS    0H
         LA    3,78
         L     1,=F'399996'
         AR    1,2
         ST    3,0(,1)
         LA    2,432(,13)
         LA    3,1
         L     4,=F'100000'
         LA    5,1
         S     9,=F'16'
         ST    2,0(,9)
         ST    3,4(,9)
         ST    4,8(,9)
         ST    5,12(,9)
         LR    0,10
         L     15,=A(P5)
         BALR  14,15
K29      EQU   *
         LA    9,16(,9)
         LA    1,80(,13)
         L     15,=V(P7@DONE)
         BALR  14,15
K30      EQU   *
         L     13,4(,13)
         LM    14,12,12(13)
         SLR   15,15
         BCR   15,14
Q1       EQU   2968
         LTORG
R1       EQU   *
         DROP  12,11
PASLINE  CSECT
         DC    A(K12),F'12',A(K13),F'12',A(K17),F'14',A(K18),F'14'
         DC    A(K20),F'15',A(K21),F'16',A(K22),F'18',A(K29),F'24'
         DC    A(K30),F'25'
         DC    A(0)
PASDATA  CSECT
G11      DC    X'88858197409396A2A3'
G16      DC    X'8689A5854084858597'
PASRTAB  DC    F'2'
         DC    A(P5,R5),AL1(6)
         DC    X'C3D6D7C9C5C440404040404040404040'
         DC    X'404040404040404040404040404040'
         DC    A(P1,R1),AL1(16)
         DC    X'A3888540948189954097999687998194'
         DC    X'404040404040404040404040404040'
PASGLOB  CSECT
G2       DS    0D
         DS    400000X
G3       DS    0D
         DS    4X
G4       DS    0D
         DS    4X
GLOBSIZE EQU   *-PASGLOB
         END   P7@GO
* pasc370: 0 errors
