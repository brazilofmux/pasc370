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
* greet
P9       DS    0H
         LR    1,10
         LR    10,9
         S     10,144(,13)
         STM   11,14,3056(10)
         ST    1,3052(,10)
         ST    0,3048(,10)
         LR    12,15
         LA    11,2048(,12)
         LA    11,2048(,11)
         USING P9,12,11
         LA    9,Q9-0(10)
         C     9,148(,13)
         BC    10,*+14
         L     15,152(,13)
         BALR  14,15
         DC    AL1(25),AL3(20)
         LA    14,2960(,10)
         L     1,=A(G10)
         MVC   0(8,14),0(1)
         LA    2,1
         LA    3,40
         S     9,=F'4'
         ST    3,0(,9)
         LR    15,2
         LR    14,3
         CR    2,3
         BC    2,L11
         ST    15,2956(,10)
L12      DS    0H
         L     2,2956(,10)
         BCTR  2,0
         CL    2,=F'40'
         BC    4,L13
         L     15,152(,13)
         BALR  14,15
         DC    AL1(4),AL3(22)
L13      DS    0H
         LA    1,472(,13)
         AR    2,1
         LA    3,64
         STC   3,0(,2)
         L     15,2956(,10)
         C     15,0(,9)
         BC    8,L11
         A     15,=F'1'
         ST    15,2956(,10)
         BC    15,L12
L11      DS    0H
         LA    9,4(,9)
         LA    2,1
         LA    3,7
         S     9,=F'4'
         ST    3,0(,9)
         LR    15,2
         LR    14,3
         CR    2,3
         BC    2,L14
         ST    15,2956(,10)
L15      DS    0H
         L     2,2956(,10)
         BCTR  2,0
         CL    2,=F'40'
         BC    4,L16
         L     15,152(,13)
         BALR  14,15
         DC    AL1(4),AL3(23)
L16      DS    0H
         LA    1,472(,13)
         AR    2,1
         L     3,2956(,10)
         BCTR  3,0
         CL    3,=F'8'
         BC    4,L17
         L     15,152(,13)
         BALR  14,15
         DC    AL1(4),AL3(23)
L17      DS    0H
         LA    1,2960(,10)
         AR    3,1
         IC    3,0(,3)
         N     3,=F'255'
         STC   3,0(,2)
         L     15,2956(,10)
         C     15,0(,9)
         BC    8,L14
         A     15,=F'1'
         ST    15,2956(,10)
         BC    15,L15
L14      DS    0H
         LA    9,4(,9)
         LA    2,32
         ST    2,2952(,10)
L18      DS    0H
         L     2,2952(,10)
         SLR   3,3
         CR    2,3
         LA    2,1
         BC    2,*+6
         SLR   2,2
         LTR   2,2
         BC    8,L20
         L     3,2952(,10)
         BCTR  3,0
         CL    3,=F'40'
         BC    4,L21
         L     15,152(,13)
         BALR  14,15
         DC    AL1(4),AL3(25)
L21      DS    0H
         LA    1,432(,13)
         AR    3,1
         IC    3,0(,3)
         N     3,=F'255'
         LA    4,64
         CR    3,4
         LA    3,1
         BC    8,*+6
         SLR   3,3
         LR    2,3
L20      DS    0H
         LTR   2,2
         BC    8,L19
         L     2,2952(,10)
         S     2,=F'1'
         BC    14,L22
         L     15,152(,13)
         BALR  14,15
         DC    AL1(19),AL3(25)
L22      DS    0H
         ST    2,2952(,10)
         BC    15,L18
L19      DS    0H
         LA    2,1
         L     3,2952(,10)
         S     9,=F'4'
         ST    3,0(,9)
         LR    15,2
         LR    14,3
         CR    2,3
         BC    2,L23
         ST    15,2956(,10)
L24      DS    0H
         L     2,2956(,10)
         LA    3,7
         AR    3,2
         BC    14,L25
         L     15,152(,13)
         BALR  14,15
         DC    AL1(19),AL3(26)
L25      DS    0H
         LR    2,3
         BCTR  2,0
         CL    2,=F'40'
         BC    4,L26
         L     15,152(,13)
         BALR  14,15
         DC    AL1(4),AL3(26)
L26      DS    0H
         LA    1,472(,13)
         AR    2,1
         L     3,2956(,10)
         BCTR  3,0
         CL    3,=F'40'
         BC    4,L27
         L     15,152(,13)
         BALR  14,15
         DC    AL1(4),AL3(26)
L27      DS    0H
         LA    1,432(,13)
         AR    3,1
         IC    3,0(,3)
         N     3,=F'255'
         STC   3,0(,2)
         L     15,2956(,10)
         C     15,0(,9)
         BC    8,L23
         A     15,=F'1'
         ST    15,2956(,10)
         BC    15,L24
L23      DS    0H
         LA    9,4(,9)
         L     2,2952(,10)
         LA    3,8
         AR    3,2
         BC    14,L28
         L     15,152(,13)
         BALR  14,15
         DC    AL1(19),AL3(27)
L28      DS    0H
         LR    2,3
         BCTR  2,0
         CL    2,=F'40'
         BC    4,L29
         L     15,152(,13)
         BALR  14,15
         DC    AL1(4),AL3(27)
L29      DS    0H
         LA    1,472(,13)
         AR    2,1
         LA    3,75
         STC   3,0(,2)
         LA    9,3072(,10)
         LM    10,14,3052(10)
         BCR   15,14
Q9       EQU   2952
         LTORG
R9       EQU   *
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
K30      EQU   *
         LR    9,15
         LR    10,9
         S     10,144(,13)
         LA    9,Q1-0(10)
         LA    2,1
         LA    3,40
         S     9,=F'4'
         ST    3,0(,9)
         LR    15,2
         LR    14,3
         CR    2,3
         BC    2,L31
         ST    15,520(,13)
L32      DS    0H
         L     2,520(,13)
         BCTR  2,0
         CL    2,=F'40'
         BC    4,L33
         L     15,152(,13)
         BALR  14,15
         DC    AL1(4),AL3(30)
L33      DS    0H
         LA    1,432(,13)
         AR    2,1
         LA    3,64
         STC   3,0(,2)
         L     2,520(,13)
         BCTR  2,0
         CL    2,=F'40'
         BC    4,L34
         L     15,152(,13)
         BALR  14,15
         DC    AL1(4),AL3(30)
L34      DS    0H
         LA    1,472(,13)
         AR    2,1
         LA    3,64
         STC   3,0(,2)
         L     15,520(,13)
         C     15,0(,9)
         BC    8,L31
         A     15,=F'1'
         ST    15,520(,13)
         BC    15,L32
L31      DS    0H
         LA    9,4(,9)
         L     2,=A(G35)
         L     3,=A(G36)
         LA    4,432(,13)
         L     5,=A(G37)
         LA    6,40
         S     9,=F'20'
         ST    2,0(,9)
         ST    3,4(,9)
         ST    4,8(,9)
         ST    5,12(,9)
         ST    6,16(,9)
         L     1,0(,9)
         ST    1,80(,13)
         L     1,4(,9)
         ST    1,84(,13)
         L     1,8(,9)
         ST    1,88(,13)
         L     1,12(,9)
         ST    1,92(,13)
         LA    1,16(,9)
         ST    1,96(,13)
         OI    96(13),X'80'
         LA    1,80(,13)
         L     15,=V(ISPL5)
         BALR  14,15
         LR    15,0
         LA    9,20(,9)
         LR    2,15
         ST    2,512(,13)
         L     2,=A(G38)
         L     3,=A(G39)
         LA    4,472(,13)
         L     5,=A(G40)
         LA    6,40
         S     9,=F'20'
         ST    2,0(,9)
         ST    3,4(,9)
         ST    4,8(,9)
         ST    5,12(,9)
         ST    6,16(,9)
         L     1,0(,9)
         ST    1,80(,13)
         L     1,4(,9)
         ST    1,84(,13)
         L     1,8(,9)
         ST    1,88(,13)
         L     1,12(,9)
         ST    1,92(,13)
         LA    1,16(,9)
         ST    1,96(,13)
         OI    96(13),X'80'
         LA    1,80(,13)
         L     15,=V(ISPL5)
         BALR  14,15
         LR    15,0
         LA    9,20(,9)
         LR    2,15
         ST    2,512(,13)
         L     2,=A(G41)
         L     3,=A(G42)
         L     4,=A(G43)
         S     9,=F'12'
         ST    2,0(,9)
         ST    3,4(,9)
         ST    4,8(,9)
         L     1,0(,9)
         ST    1,80(,13)
         L     1,4(,9)
         ST    1,84(,13)
         L     1,8(,9)
         ST    1,88(,13)
         OI    88(13),X'80'
         LA    1,80(,13)
         L     15,=V(ISPL3)
         BALR  14,15
         LR    15,0
         LA    9,12(,9)
         LR    2,15
         ST    2,512(,13)
L44      DS    0H
         L     2,=A(G45)
         L     3,=A(G46)
         S     9,=F'8'
         ST    2,0(,9)
         ST    3,4(,9)
         L     1,0(,9)
         ST    1,80(,13)
         L     1,4(,9)
         ST    1,84(,13)
         OI    84(13),X'80'
         LA    1,80(,13)
         L     15,=V(ISPL2)
         BALR  14,15
         LR    15,0
         LA    9,8(,9)
         LR    2,15
         ST    2,512(,13)
         L     2,512(,13)
         SLR   3,3
         CR    2,3
         LA    2,1
         BC    8,*+6
         SLR   2,2
         LTR   2,2
         BC    8,L47
         LR    0,10
         L     15,=A(P9)
         BALR  14,15
K48      EQU   *
L47      DS    0H
         L     2,512(,13)
         SLR   3,3
         CR    2,3
         LA    2,1
         BC    7,*+6
         SLR   2,2
         LTR   2,2
         BC    8,L44
         L     2,=A(G49)
         L     3,=A(G50)
         L     4,=A(G51)
         S     9,=F'12'
         ST    2,0(,9)
         ST    3,4(,9)
         ST    4,8(,9)
         L     1,0(,9)
         ST    1,80(,13)
         L     1,4(,9)
         ST    1,84(,13)
         L     1,8(,9)
         ST    1,88(,13)
         OI    88(13),X'80'
         LA    1,80(,13)
         L     15,=V(ISPL3)
         BALR  14,15
         LR    15,0
         LA    9,12(,9)
         LR    2,15
         ST    2,512(,13)
         L     2,=A(G52)
         L     3,=A(G53)
         S     9,=F'8'
         ST    2,0(,9)
         ST    3,4(,9)
         L     1,0(,9)
         ST    1,80(,13)
         L     1,4(,9)
         ST    1,84(,13)
         OI    84(13),X'80'
         LA    1,80(,13)
         L     15,=V(ISPL2)
         BALR  14,15
         LR    15,0
         LA    9,8(,9)
         LR    2,15
         ST    2,512(,13)
         LA    1,80(,13)
         L     15,=V(P7@DONE)
         BALR  14,15
K54      EQU   *
         L     13,4(,13)
         LM    14,12,12(13)
         SLR   15,15
         BCR   15,14
Q1       EQU   2968
         LTORG
R1       EQU   *
         DROP  12,11
PASLINE  CSECT
         DC    A(K30),F'28',A(K48),F'36',A(K54),F'40'
         DC    A(0)
PASDATA  CSECT
G10      DC    X'C8859393966B4040'
G35      DC    X'E5C4C5C6C9D5C540'
G36      DC    X'4DD7D5C1D4C55D40'
G37      DC    X'C3C8C1D940404040'
G38      DC    X'E5C4C5C6C9D5C540'
G39      DC    X'4DD7D4E2C75D4040'
G40      DC    X'C3C8C1D940404040'
G41      DC    X'E5C7C5E340404040'
G42      DC    X'4DD7D5C1D4C55D40'
G43      DC    X'D7D9D6C6C9D3C540'
G45      DC    X'C4C9E2D7D3C1E840'
G46      DC    X'D7C1E2C3C8C94040'
G49      DC    X'E5D7E4E340404040'
G50      DC    X'4DD7D5C1D4C55D40'
G51      DC    X'D7D9D6C6C9D3C540'
G52      DC    X'E5C4C5D3C5E3C540'
G53      DC    X'5C40404040404040'
PASRTAB  DC    F'2'
         DC    A(P9,R9),AL1(5)
         DC    X'C7D9C5C5E34040404040404040404040'
         DC    X'404040404040404040404040404040'
         DC    A(P1,R1),AL1(16)
         DC    X'A3888540948189954097999687998194'
         DC    X'404040404040404040404040404040'
PASGLOB  CSECT
G2       DS    0D
         DS    40X
G3       DS    0D
         DS    40X
G4       DS    0D
         DS    4X
G5       DS    0D
         DS    4X
GLOBSIZE EQU   *-PASGLOB
         END   P7@GO
* pasc370: 0 errors
