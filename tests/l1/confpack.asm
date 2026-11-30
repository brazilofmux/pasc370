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
PASGLOB  CSECT
G2       DS    0D
         DS    8X
PASCODE  CSECT
PASGLOB  CSECT
G3       DS    0D
         DS    40X
PASCODE  CSECT
PASGLOB  CSECT
G4       DS    0D
         DS    4X
PASCODE  CSECT
PASGLOB  CSECT
G5       DS    0D
         DS    32X
PASCODE  CSECT
* packin
P6       DS    0H
         LR    1,10
         LR    10,9
         S     10,144(,13)
         STM   11,14,3056(10)
         ST    1,3052(,10)
         ST    0,3048(,10)
         LR    12,15
         LA    11,2048(,12)
         LA    11,2048(,11)
         USING P6,12,11
         LA    9,Q6-0(10)
         CL    9,148(,13)
         BC    10,*+14
         L     15,152(,13)
         BALR  14,15
         DC    AL1(25),AL3(10)
         L     2,3072(,10)
         L     3,3084(,10)
         L     4,3088(,10)
         L     1,3092(,10)
         L     15,3096(,10)
         SR    15,1
         LR    5,15
         L     1,3076(,10)
         SR    3,1
         L     15,3080(,10)
         SR    15,1
         SR    15,5
         LTR   15,15
         BC    10,L7
         L     15,152(,13)
         BALR  14,15
         DC    AL1(4),AL3(11)
L7       DS    0H
         CLR   3,15
         BC    12,L8
         L     15,152(,13)
         BALR  14,15
         DC    AL1(4),AL3(11)
L8       DS    0H
         SLL   3,2
         AR    2,3
         LA    15,0(,2)
         ST    15,80(,13)
         LA    15,0(,4)
         ST    15,84(,13)
         LR    15,5
         A     15,=F'1'
         ST    15,88(,13)
         LA    15,4
         ST    15,92(,13)
         LA    15,1
         ST    15,96(,13)
         LA    1,80(,13)
         L     15,=V(P7@PACK)
         BALR  14,15
         LA    9,3072(,10)
         LM    10,14,3052(10)
         BCR   15,14
Q6       EQU   2968
         LTORG
R6       EQU   *
         DROP  12,11
* unpackto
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
         CL    9,148(,13)
         BC    10,*+14
         L     15,152(,13)
         BALR  14,15
         DC    AL1(25),AL3(16)
         L     2,3072(,10)
         L     3,3084(,10)
         L     4,3096(,10)
         L     1,3076(,10)
         L     15,3080(,10)
         SR    15,1
         LR    5,15
         L     1,3088(,10)
         SR    4,1
         L     15,3092(,10)
         SR    15,1
         SR    15,5
         LTR   15,15
         BC    10,L10
         L     15,152(,13)
         BALR  14,15
         DC    AL1(4),AL3(17)
L10      DS    0H
         CLR   4,15
         BC    12,L11
         L     15,152(,13)
         BALR  14,15
         DC    AL1(4),AL3(17)
L11      DS    0H
         SLL   4,2
         AR    3,4
         LA    15,0(,2)
         ST    15,80(,13)
         LA    15,0(,3)
         ST    15,84(,13)
         LR    15,5
         A     15,=F'1'
         ST    15,88(,13)
         LA    15,1
         ST    15,92(,13)
         LA    15,4
         ST    15,96(,13)
         LA    1,80(,13)
         L     15,=V(P7@PACK)
         BALR  14,15
         LA    9,3072(,10)
         LM    10,14,3052(10)
         BCR   15,14
Q9       EQU   2968
         LTORG
R9       EQU   *
         DROP  12,11
* fixedz
P12      DS    0H
         LR    1,10
         LR    10,9
         S     10,144(,13)
         STM   11,14,3056(10)
         ST    1,3052(,10)
         ST    0,3048(,10)
         LR    12,15
         LA    11,2048(,12)
         LA    11,2048(,11)
         USING P12,12,11
         LA    9,Q12-0(10)
         CL    9,148(,13)
         BC    10,*+14
         L     15,152(,13)
         BALR  14,15
         DC    AL1(25),AL3(21)
         L     2,3072(,10)
         L     3,3084(,10)
         L     1,3076(,10)
         SR    3,1
         L     15,3080(,10)
         SR    15,1
         A     15,=F'-5'
         LTR   15,15
         BC    10,L13
         L     15,152(,13)
         BALR  14,15
         DC    AL1(4),AL3(22)
L13      DS    0H
         CLR   3,15
         BC    12,L14
         L     15,152(,13)
         BALR  14,15
         DC    AL1(4),AL3(22)
L14      DS    0H
         SLL   3,2
         AR    2,3
         LA    15,0(,2)
         ST    15,80(,13)
         LA    15,432(,13)
         ST    15,84(,13)
         LA    15,6
         ST    15,88(,13)
         LA    15,4
         ST    15,92(,13)
         LA    15,1
         ST    15,96(,13)
         LA    1,80(,13)
         L     15,=V(P7@PACK)
         BALR  14,15
         LA    9,3072(,10)
         LM    10,14,3052(10)
         BCR   15,14
Q12      EQU   2968
         LTORG
R12      EQU   *
         DROP  12,11
* fixeda
P15      DS    0H
         LR    1,10
         LR    10,9
         S     10,144(,13)
         STM   11,14,3056(10)
         ST    1,3052(,10)
         ST    0,3048(,10)
         LR    12,15
         LA    11,2048(,12)
         LA    11,2048(,11)
         USING P15,12,11
         LA    9,Q15-0(10)
         CL    9,148(,13)
         BC    10,*+14
         L     15,152(,13)
         BALR  14,15
         DC    AL1(25),AL3(26)
         L     2,3072(,10)
         LA    3,5
         L     1,3076(,10)
         L     15,3080(,10)
         SR    15,1
         LR    4,15
         LA    1,1
         SR    3,1
         LA    15,10
         SR    15,1
         SR    15,4
         LTR   15,15
         BC    10,L16
         L     15,152(,13)
         BALR  14,15
         DC    AL1(4),AL3(27)
L16      DS    0H
         CLR   3,15
         BC    12,L17
         L     15,152(,13)
         BALR  14,15
         DC    AL1(4),AL3(27)
L17      DS    0H
         SLL   3,2
         LA    1,440(,13)
         AR    3,1
         LA    15,0(,2)
         ST    15,80(,13)
         LA    15,0(,3)
         ST    15,84(,13)
         LR    15,4
         A     15,=F'1'
         ST    15,88(,13)
         LA    15,1
         ST    15,92(,13)
         LA    15,4
         ST    15,96(,13)
         LA    1,80(,13)
         L     15,=V(P7@PACK)
         BALR  14,15
         LA    9,3072(,10)
         LM    10,14,3052(10)
         BCR   15,14
Q15      EQU   2968
         LTORG
R15      EQU   *
         DROP  12,11
* deep
P21      DS    0H
         LR    1,10
         LR    10,9
         S     10,144(,13)
         STM   11,14,3056(10)
         ST    1,3052(,10)
         ST    0,3048(,10)
         LR    12,15
         LA    11,2048(,12)
         LA    11,2048(,11)
         USING P21,12,11
         LA    9,Q21-0(10)
         CL    9,148(,13)
         BC    10,*+14
         L     15,152(,13)
         BALR  14,15
         DC    AL1(25),AL3(38)
         LA    2,1
         LA    3,50
         S     9,=F'4'
         ST    3,0(,9)
         LR    15,2
         LR    14,3
         CR    2,3
         BC    2,L22
         ST    15,2764(,10)
L23      DS    0H
         L     2,2764(,10)
         BCTR  2,0
         CL    2,=F'50'
         BC    4,L24
         L     15,152(,13)
         BALR  14,15
         DC    AL1(4),AL3(39)
L24      DS    0H
         SLL   2,2
         LA    1,2768(,10)
         AR    2,1
         L     3,3072(,10)
         LCR   3,3
         BC    14,L25
         L     15,152(,13)
         BALR  14,15
         DC    AL1(19),AL3(39)
L25      DS    0H
         ST    3,0(,2)
         L     15,2764(,10)
         C     15,0(,9)
         BC    8,L22
         A     15,=F'1'
         ST    15,2764(,10)
         BC    15,L23
L22      DS    0H
         LA    9,4(,9)
         L     2,3072(,10)
         SLR   3,3
         CR    2,3
         LA    2,1
         BC    8,*+6
         SLR   2,2
         LTR   2,2
         BC    8,L26
         L     1,3048(,10)
         L     15,=A(B20)
         L     14,=A(L20)
         LR    10,1
         LR    12,15
         LA    11,2048(,12)
         LA    11,2048(,11)
         L     9,2964(,10)
         BCR   15,14
L26      DS    0H
         L     2,3072(,10)
         S     2,=F'1'
         BC    14,L27
         L     15,152(,13)
         BALR  14,15
         DC    AL1(19),AL3(41)
L27      DS    0H
         S     9,=F'4'
         ST    2,0(,9)
         L     1,3048(,10)
         LR    0,1
         L     15,=A(P21)
         BALR  14,15
K28      EQU   *
         LA    9,4(,9)
         LA    9,3072(,10)
         LM    10,14,3052(10)
         BCR   15,14
Q21      EQU   2760
         LTORG
R21      EQU   *
         DROP  12,11
* burn
P29      DS    0H
         LR    1,10
         LR    10,9
         S     10,144(,13)
         STM   11,14,3056(10)
         ST    1,3052(,10)
         ST    0,3048(,10)
         LR    12,15
         LA    11,2048(,12)
         LA    11,2048(,11)
         USING P29,12,11
         LA    9,Q29-0(10)
         CL    9,148(,13)
         BC    10,*+14
         L     15,152(,13)
         BALR  14,15
         DC    AL1(25),AL3(45)
         LA    2,1
         LA    3,100
         S     9,=F'4'
         ST    3,0(,9)
         LR    15,2
         LR    14,3
         CR    2,3
         BC    2,L30
         ST    15,2564(,10)
L31      DS    0H
         L     2,2564(,10)
         BCTR  2,0
         CL    2,=F'100'
         BC    4,L32
         L     15,152(,13)
         BALR  14,15
         DC    AL1(4),AL3(46)
L32      DS    0H
         SLL   2,2
         LA    1,2568(,10)
         AR    2,1
         LA    3,999
         ST    3,0(,2)
         L     15,2564(,10)
         C     15,0(,9)
         BC    8,L30
         A     15,=F'1'
         ST    15,2564(,10)
         BC    15,L31
L30      DS    0H
         LA    9,4(,9)
         L     2,3072(,10)
         SLR   3,3
         CR    2,3
         LA    2,1
         BC    8,*+6
         SLR   2,2
         LTR   2,2
         BC    8,L33
         L     2,2964(,10)
         S     2,=F'999'
         BC    14,L34
         L     15,152(,13)
         BALR  14,15
         DC    AL1(19),AL3(48)
L34      DS    0H
         ST    2,3040(,10)
         BC    15,L35
L33      DS    0H
         L     2,3072(,10)
         S     2,=F'1'
         BC    14,L36
         L     15,152(,13)
         BALR  14,15
         DC    AL1(19),AL3(48)
L36      DS    0H
         S     9,=F'4'
         ST    2,0(,9)
         L     1,3048(,10)
         LR    0,1
         L     15,=A(P29)
         BALR  14,15
K37      EQU   *
         LA    9,4(,9)
         LR    2,15
         L     3,2568(,10)
         AR    2,3
         BC    14,L38
         L     15,152(,13)
         BALR  14,15
         DC    AL1(19),AL3(48)
L38      DS    0H
         S     2,=F'999'
         BC    14,L39
         L     15,152(,13)
         BALR  14,15
         DC    AL1(19),AL3(49)
L39      DS    0H
         ST    2,3040(,10)
L35      DS    0H
         L     15,3040(,10)
         LA    9,3072(,10)
         LM    10,14,3052(10)
         BCR   15,14
Q29      EQU   2560
         LTORG
R29      EQU   *
         DROP  12,11
* jumps
P18      DS    0H
         LR    1,10
         LR    10,9
         S     10,144(,13)
         STM   11,14,3056(10)
         ST    1,3052(,10)
         ST    0,3048(,10)
         LR    12,15
         LA    11,2048(,12)
         LA    11,2048(,11)
         USING P18,12,11
         LA    9,Q18-0(10)
         CL    9,148(,13)
         BC    10,*+14
         L     15,152(,13)
         BALR  14,15
         DC    AL1(25),AL3(50)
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
         LR    14,9
         L     0,3072(,10)
         LR    15,2
         LR    1,15
         MVCL  14,0
         ST    9,3072(,10)
         ST    9,2964(,10)
         SLR   2,2
         ST    2,2956(,10)
         L     2,3076(,10)
         ST    2,2960(,10)
B19      EQU   P18
L19      DS    0H
         L     9,2964(,10)
         L     2,3072(,10)
         L     3,2960(,10)
         L     1,3076(,10)
         SR    3,1
         L     15,3080(,10)
         SR    15,1
         CLR   3,15
         BC    12,L40
         L     15,152(,13)
         BALR  14,15
         DC    AL1(4),AL3(53)
L40      DS    0H
         SLL   3,2
         AR    2,3
         L     3,3072(,10)
         L     4,2960(,10)
         L     1,3076(,10)
         SR    4,1
         L     15,3080(,10)
         SR    15,1
         CLR   4,15
         BC    12,L41
         L     15,152(,13)
         BALR  14,15
         DC    AL1(4),AL3(53)
L41      DS    0H
         SLL   4,2
         AR    3,4
         L     3,0(,3)
         LA    4,2
         LR    1,3
         MR    0,4
         SLDA  0,32
         BC    14,L42
         L     15,152(,13)
         BALR  14,15
         DC    AL1(19),AL3(53)
L42      DS    0H
         LR    3,0
         ST    3,0(,2)
         L     2,2956(,10)
         L     3,3072(,10)
         L     4,2960(,10)
         L     1,3076(,10)
         SR    4,1
         L     15,3080(,10)
         SR    15,1
         CLR   4,15
         BC    12,L43
         L     15,152(,13)
         BALR  14,15
         DC    AL1(4),AL3(54)
L43      DS    0H
         SLL   4,2
         AR    3,4
         L     3,0(,3)
         AR    2,3
         BC    14,L44
         L     15,152(,13)
         BALR  14,15
         DC    AL1(19),AL3(54)
L44      DS    0H
         ST    2,2956(,10)
         L     2,2960(,10)
         A     2,=F'1'
         BC    14,L45
         L     15,152(,13)
         BALR  14,15
         DC    AL1(19),AL3(55)
L45      DS    0H
         ST    2,2960(,10)
         L     2,2960(,10)
         L     3,3080(,10)
         CR    2,3
         LA    2,1
         BC    13,*+6
         SLR   2,2
         LTR   2,2
         BC    8,L46
         BC    15,L19
L46      DS    0H
         L     2,3084(,10)
         S     9,=F'4'
         ST    2,0(,9)
         LR    0,10
         L     15,=A(P21)
         BALR  14,15
K47      EQU   *
         LA    9,4(,9)
PASDATA  CSECT
G48      DC    X'9596A34099858183888584'
PASCODE  CSECT
         LA    2,11
         L     15,=A(G48)
         ST    15,80(,13)
         LA    15,11
         ST    15,84(,13)
         ST    2,88(,13)
         LA    15,344(,13)
         ST    15,92(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRS)
         BALR  14,15
         LA    15,344(,13)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
B20      EQU   P18
L20      DS    0H
         L     9,2964(,10)
         L     2,2956(,10)
         S     9,=F'4'
         ST    2,0(,9)
         LA    2,20
         S     9,=F'4'
         ST    2,0(,9)
         LR    0,10
         L     15,=A(P29)
         BALR  14,15
K49      EQU   *
         LA    9,4(,9)
         L     2,0(,9)
         LA    9,4(,9)
         LR    3,15
         AR    2,3
         BC    14,L50
         L     15,152(,13)
         BALR  14,15
         DC    AL1(19),AL3(59)
L50      DS    0H
         ST    2,2956(,10)
         L     2,3076(,10)
         L     3,3080(,10)
         S     9,=F'4'
         ST    3,0(,9)
         LR    15,2
         LR    14,3
         CR    2,3
         BC    2,L51
         ST    15,2960(,10)
L52      DS    0H
         L     2,3072(,10)
         L     3,2960(,10)
         L     1,3076(,10)
         SR    3,1
         L     15,3080(,10)
         SR    15,1
         CLR   3,15
         BC    12,L53
         L     15,152(,13)
         BALR  14,15
         DC    AL1(4),AL3(60)
L53      DS    0H
         SLL   3,2
         AR    2,3
         L     2,0(,2)
         LA    3,4
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
         BALR  14,15
         L     15,2960(,10)
         C     15,0(,9)
         BC    8,L51
         A     15,=F'1'
         ST    15,2960(,10)
         BC    15,L52
L51      DS    0H
         LA    9,4(,9)
PASDATA  CSECT
G54      DC    X'40A37E'
PASCODE  CSECT
         LA    2,3
         L     15,=A(G54)
         ST    15,80(,13)
         LA    15,3
         ST    15,84(,13)
         ST    2,88(,13)
         LA    15,344(,13)
         ST    15,92(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRS)
         BALR  14,15
         L     2,2956(,10)
         LA    3,1
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
         BALR  14,15
         LA    15,344(,13)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
         LA    9,3072(,10)
         LM    10,14,3052(10)
         BCR   15,14
Q18      EQU   2952
         LTORG
R18      EQU   *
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
         LR    9,15
         LR    10,9
         S     10,144(,13)
         LA    9,Q1-0(10)
         LA    2,1
         LA    3,10
         S     9,=F'4'
         ST    3,0(,9)
         LR    15,2
         LR    14,3
         CR    2,3
         BC    2,L55
         ST    15,480(,13)
L56      DS    0H
         L     2,480(,13)
         BCTR  2,0
         CL    2,=F'10'
         BC    4,L57
         L     15,152(,13)
         BALR  14,15
         DC    AL1(4),AL3(65)
L57      DS    0H
         SLL   2,2
         LA    1,440(,13)
         AR    2,1
         L     3,480(,13)
         LA    4,129
         AR    4,3
         BC    14,L58
         L     15,152(,13)
         BALR  14,15
         DC    AL1(19),AL3(65)
L58      DS    0H
         LR    3,4
         S     3,=F'1'
         BC    14,L59
         L     15,152(,13)
         BALR  14,15
         DC    AL1(19),AL3(65)
L59      DS    0H
         CL    3,=F'255'
         BC    13,L60
         L     15,152(,13)
         BALR  14,15
         DC    AL1(5),AL3(65)
L60      DS    0H
         ST    3,0(,2)
         L     15,480(,13)
         C     15,0(,9)
         BC    8,L55
         A     15,=F'1'
         ST    15,480(,13)
         BC    15,L56
L55      DS    0H
         LA    9,4(,9)
         LA    2,440(,13)
         LA    3,1
         LA    4,10
         LA    5,3
         LA    6,432(,13)
         LA    7,1
         LA    8,6
         S     9,=F'28'
         ST    2,0(,9)
         ST    3,4(,9)
         ST    4,8(,9)
         ST    5,12(,9)
         ST    6,16(,9)
         ST    7,20(,9)
         ST    8,24(,9)
         LR    0,10
         L     15,=A(P6)
         BALR  14,15
K61      EQU   *
         LA    9,28(,9)
         LA    2,6
         LA    15,432(,13)
         ST    15,80(,13)
         LA    15,6
         ST    15,84(,13)
         ST    2,88(,13)
         LA    15,344(,13)
         ST    15,92(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRS)
         BALR  14,15
         LA    15,344(,13)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
PASDATA  CSECT
G62      DC    X'E4E5E6E7E8E9'
PASCODE  CSECT
         LA    14,432(,13)
         L     1,=A(G62)
         MVC   0(6,14),0(1)
         LA    2,432(,13)
         LA    3,1
         LA    4,6
         LA    5,440(,13)
         LA    6,1
         LA    7,10
         LA    8,2
         S     9,=F'28'
         ST    2,0(,9)
         ST    3,4(,9)
         ST    4,8(,9)
         ST    5,12(,9)
         ST    6,16(,9)
         ST    7,20(,9)
         ST    8,24(,9)
         LR    0,10
         L     15,=A(P9)
         BALR  14,15
K63      EQU   *
         LA    9,28(,9)
         LA    2,1
         LA    3,10
         S     9,=F'4'
         ST    3,0(,9)
         LR    15,2
         LR    14,3
         CR    2,3
         BC    2,L64
         ST    15,480(,13)
L65      DS    0H
         L     2,480(,13)
         BCTR  2,0
         CL    2,=F'10'
         BC    4,L66
         L     15,152(,13)
         BALR  14,15
         DC    AL1(4),AL3(70)
L66      DS    0H
         SLL   2,2
         LA    1,440(,13)
         AR    2,1
         L     2,0(,2)
         LA    3,1
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRC)
         BALR  14,15
         L     15,480(,13)
         C     15,0(,9)
         BC    8,L64
         A     15,=F'1'
         ST    15,480(,13)
         BC    15,L65
L64      DS    0H
         LA    9,4(,9)
         LA    15,344(,13)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
         LA    2,1
         LA    3,10
         S     9,=F'4'
         ST    3,0(,9)
         LR    15,2
         LR    14,3
         CR    2,3
         BC    2,L67
         ST    15,480(,13)
L68      DS    0H
         L     2,480(,13)
         BCTR  2,0
         CL    2,=F'10'
         BC    4,L69
         L     15,152(,13)
         BALR  14,15
         DC    AL1(4),AL3(72)
L69      DS    0H
         SLL   2,2
         LA    1,440(,13)
         AR    2,1
         L     3,480(,13)
         LA    4,146
         AR    4,3
         BC    14,L70
         L     15,152(,13)
         BALR  14,15
         DC    AL1(19),AL3(72)
L70      DS    0H
         LR    3,4
         S     3,=F'1'
         BC    14,L71
         L     15,152(,13)
         BALR  14,15
         DC    AL1(19),AL3(72)
L71      DS    0H
         CL    3,=F'255'
         BC    13,L72
         L     15,152(,13)
         BALR  14,15
         DC    AL1(5),AL3(72)
L72      DS    0H
         ST    3,0(,2)
         L     15,480(,13)
         C     15,0(,9)
         BC    8,L67
         A     15,=F'1'
         ST    15,480(,13)
         BC    15,L68
L67      DS    0H
         LA    9,4(,9)
         LA    2,440(,13)
         LA    3,1
         LA    4,10
         LA    5,5
         S     9,=F'16'
         ST    2,0(,9)
         ST    3,4(,9)
         ST    4,8(,9)
         ST    5,12(,9)
         LR    0,10
         L     15,=A(P12)
         BALR  14,15
K73      EQU   *
         LA    9,16(,9)
         LA    2,6
         LA    15,432(,13)
         ST    15,80(,13)
         LA    15,6
         ST    15,84(,13)
         ST    2,88(,13)
         LA    15,344(,13)
         ST    15,92(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRS)
         BALR  14,15
         LA    15,344(,13)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
PASDATA  CSECT
G74      DC    X'F1F2F3F4F5F6'
PASCODE  CSECT
         LA    14,432(,13)
         L     1,=A(G74)
         MVC   0(6,14),0(1)
         LA    2,432(,13)
         LA    3,1
         LA    4,6
         S     9,=F'12'
         ST    2,0(,9)
         ST    3,4(,9)
         ST    4,8(,9)
         LR    0,10
         L     15,=A(P15)
         BALR  14,15
K75      EQU   *
         LA    9,12(,9)
         LA    2,1
         LA    3,10
         S     9,=F'4'
         ST    3,0(,9)
         LR    15,2
         LR    14,3
         CR    2,3
         BC    2,L76
         ST    15,480(,13)
L77      DS    0H
         L     2,480(,13)
         BCTR  2,0
         CL    2,=F'10'
         BC    4,L78
         L     15,152(,13)
         BALR  14,15
         DC    AL1(4),AL3(77)
L78      DS    0H
         SLL   2,2
         LA    1,440(,13)
         AR    2,1
         L     2,0(,2)
         LA    3,1
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRC)
         BALR  14,15
         L     15,480(,13)
         C     15,0(,9)
         BC    8,L76
         A     15,=F'1'
         ST    15,480(,13)
         BC    15,L77
L76      DS    0H
         LA    9,4(,9)
         LA    15,344(,13)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
         SLR   2,2
         LA    3,7
         S     9,=F'4'
         ST    3,0(,9)
         LR    15,2
         LR    14,3
         CR    2,3
         BC    2,L79
         ST    15,480(,13)
L80      DS    0H
         L     2,480(,13)
         CL    2,=F'8'
         BC    4,L81
         L     15,152(,13)
         BALR  14,15
         DC    AL1(4),AL3(79)
L81      DS    0H
         SLL   2,2
         LA    1,488(,13)
         AR    2,1
         L     3,480(,13)
         ST    3,0(,2)
         L     15,480(,13)
         C     15,0(,9)
         BC    8,L79
         A     15,=F'1'
         ST    15,480(,13)
         BC    15,L80
L79      DS    0H
         LA    9,4(,9)
         LA    2,488(,13)
         SLR   3,3
         LA    4,7
         LA    5,5
         S     9,=F'16'
         ST    2,0(,9)
         ST    3,4(,9)
         ST    4,8(,9)
         ST    5,12(,9)
         LR    0,10
         L     15,=A(P18)
         BALR  14,15
K82      EQU   *
         LA    9,16(,9)
         LA    2,488(,13)
         SLR   3,3
         LA    4,7
         SLR   5,5
         S     9,=F'16'
         ST    2,0(,9)
         ST    3,4(,9)
         ST    4,8(,9)
         ST    5,12(,9)
         LR    0,10
         L     15,=A(P18)
         BALR  14,15
K83      EQU   *
         LA    9,16(,9)
         SLR   2,2
         LA    3,7
         S     9,=F'4'
         ST    3,0(,9)
         LR    15,2
         LR    14,3
         CR    2,3
         BC    2,L84
         ST    15,480(,13)
L85      DS    0H
         L     2,480(,13)
         CL    2,=F'8'
         BC    4,L86
         L     15,152(,13)
         BALR  14,15
         DC    AL1(4),AL3(82)
L86      DS    0H
         SLL   2,2
         LA    1,488(,13)
         AR    2,1
         L     2,0(,2)
         LA    3,2
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
         BALR  14,15
         L     15,480(,13)
         C     15,0(,9)
         BC    8,L84
         A     15,=F'1'
         ST    15,480(,13)
         BC    15,L85
L84      DS    0H
         LA    9,4(,9)
         LA    15,344(,13)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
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
PASDATA  CSECT
PASRTAB  DC    F'8'
         DC    A(P6,R6),AL1(6)
         DC    X'D7C1C3D2C9D540404040404040404040'
         DC    X'404040404040404040404040404040'
         DC    A(P9,R9),AL1(8)
         DC    X'E4D5D7C1C3D2E3D64040404040404040'
         DC    X'404040404040404040404040404040'
         DC    A(P12,R12),AL1(6)
         DC    X'C6C9E7C5C4E940404040404040404040'
         DC    X'404040404040404040404040404040'
         DC    A(P15,R15),AL1(6)
         DC    X'C6C9E7C5C4C140404040404040404040'
         DC    X'404040404040404040404040404040'
         DC    A(P21,R21),AL1(4)
         DC    X'C4C5C5D7404040404040404040404040'
         DC    X'404040404040404040404040404040'
         DC    A(P29,R29),AL1(4)
         DC    X'C2E4D9D5404040404040404040404040'
         DC    X'404040404040404040404040404040'
         DC    A(P18,R18),AL1(5)
         DC    X'D1E4D4D7E24040404040404040404040'
         DC    X'404040404040404040404040404040'
         DC    A(P1,R1),AL1(16)
         DC    X'A3888540948189954097999687998194'
         DC    X'404040404040404040404040404040'
PASCODE  CSECT
PASLINE  CSECT
         DC    A(K28),F'41'
         DC    A(K37),F'48'
         DC    A(K47),F'57'
         DC    A(K49),F'59'
         DC    A(K61),F'66'
         DC    A(K63),F'69'
         DC    A(K73),F'73'
         DC    A(K75),F'76'
         DC    A(K82),F'80'
         DC    A(K83),F'81'
         DC    A(0)
PASGLOB  CSECT
GLOBSIZE EQU   *-PASGLOB
         END   P7@GO
* pasc370: 0 errors
