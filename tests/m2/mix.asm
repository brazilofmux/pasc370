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
         DS    144X
PASCODE  CSECT
PASGLOB  CSECT
G3       DS    0D
         DS    12X
PASCODE  CSECT
PASGLOB  CSECT
G4       DS    0D
         DS    4X
PASCODE  CSECT
PASGLOB  CSECT
G5       DS    0D
         DS    4X
PASCODE  CSECT
PASGLOB  CSECT
G6       DS    0D
         DS    4X
PASCODE  CSECT
* count
P7       DS    0H
         LR    1,10
         LR    10,9
         S     10,144(,13)
         STM   11,14,3056(10)
         ST    1,3052(,10)
         ST    0,3048(,10)
         LR    12,15
         LA    11,2048(,12)
         LA    11,2048(,11)
         USING P7,12,11
         LA    9,Q7-0(10)
         CL    9,148(,13)
         BC    10,*+14
         L     15,152(,13)
         BALR  14,15
         DC    AL1(25),AL3(15)
         LA    14,2936(,10)
         L     1,3072(,10)
         MVC   0(32,14),0(1)
         SLR   2,2
         ST    2,2928(,10)
         L     2,3076(,10)
         L     3,3080(,10)
         S     9,=F'4'
         ST    3,0(,9)
         LR    15,2
         LR    14,3
         CR    2,3
         BC    2,L8
         ST    15,2932(,10)
L9       DS    0H
         L     2,2932(,10)
         CL    2,=F'255'
         BC    2,L10
         LR    1,2
         SRL   1,3
         SLR   0,0
         IC    0,2936(1,10)
         LR    14,2
         N     14,=F'7'
         SLL   0,24(14)
         SRL   0,31
         BC    15,L11
L10      DS    0H
         SLR   0,0
L11      DS    0H
         LR    2,0
         LTR   2,2
         BC    8,L12
         L     2,2928(,10)
         A     2,=F'1'
         BC    14,L13
         L     15,152(,13)
         BALR  14,15
         DC    AL1(19),AL3(17)
L13      DS    0H
         ST    2,2928(,10)
L12      DS    0H
         L     15,2932(,10)
         C     15,0(,9)
         BC    8,L8
         A     15,=F'1'
         ST    15,2932(,10)
         BC    15,L9
L8       DS    0H
         LA    9,4(,9)
         L     2,2928(,10)
         ST    2,3040(,10)
         L     15,3040(,10)
         LA    9,3072(,10)
         LM    10,14,3052(10)
         BCR   15,14
Q7       EQU   2928
         LTORG
R7       EQU   *
         DROP  12,11
* twice
P14      DS    0H
         LR    1,10
         LR    10,9
         S     10,144(,13)
         STM   11,14,3056(10)
         ST    1,3052(,10)
         ST    0,3048(,10)
         LR    12,15
         LA    11,2048(,12)
         LA    11,2048(,11)
         USING P14,12,11
         LA    9,Q14-0(10)
         CL    9,148(,13)
         BC    10,*+14
         L     15,152(,13)
         BALR  14,15
         DC    AL1(25),AL3(22)
         L     2,3072(,10)
         LA    3,2
         LR    1,3
         MR    0,2
         SLDA  0,32
         BC    14,L15
         L     15,152(,13)
         BALR  14,15
         DC    AL1(19),AL3(24)
L15      DS    0H
         LR    3,0
         LR    2,3
         ST    2,3040(,10)
         L     15,3040(,10)
         LA    9,3072(,10)
         LM    10,14,3052(10)
         BCR   15,14
Q14      EQU   2968
         LTORG
R14      EQU   *
         DROP  12,11
* sort
P16      DS    0H
         LR    1,10
         LR    10,9
         S     10,144(,13)
         STM   11,14,3056(10)
         ST    1,3052(,10)
         ST    0,3048(,10)
         LR    12,15
         LA    11,2048(,12)
         LA    11,2048(,11)
         USING P16,12,11
         LA    9,Q16-0(10)
         CL    9,148(,13)
         BC    10,*+14
         L     15,152(,13)
         BALR  14,15
         DC    AL1(25),AL3(28)
         LA    2,2
         LA    3,12
         S     9,=F'4'
         ST    3,0(,9)
         LR    15,2
         LR    14,3
         CR    2,3
         BC    2,L17
         ST    15,2964(,10)
L18      DS    0H
         L     2,3072(,10)
         L     3,2964(,10)
         BCTR  3,0
         CL    3,=F'12'
         BC    4,L19
         L     15,152(,13)
         BALR  14,15
         DC    AL1(4),AL3(30)
L19      DS    0H
         MH    3,=H'12'
         AR    2,3
         LA    14,2948(,10)
         LA    1,0(,2)
         MVC   0(12,14),0(1)
         L     2,2964(,10)
         S     2,=F'1'
         BC    14,L20
         L     15,152(,13)
         BALR  14,15
         DC    AL1(19),AL3(31)
L20      DS    0H
         ST    2,2960(,10)
L21      DS    0H
         L     2,2960(,10)
         LA    3,1
         CR    2,3
         LA    2,1
         BC    11,*+6
         SLR   2,2
         LTR   2,2
         BC    8,L23
         L     3,3072(,10)
         L     4,2960(,10)
         BCTR  4,0
         CL    4,=F'12'
         BC    4,L24
         L     15,152(,13)
         BALR  14,15
         DC    AL1(4),AL3(32)
L24      DS    0H
         MH    4,=H'12'
         AR    3,4
         L     3,0(,3)
         L     4,2948(,10)
         CR    3,4
         LA    3,1
         BC    2,*+6
         SLR   3,3
         LR    2,3
L23      DS    0H
         LTR   2,2
         BC    8,L22
         L     2,3072(,10)
         L     3,2960(,10)
         A     3,=F'1'
         BC    14,L25
         L     15,152(,13)
         BALR  14,15
         DC    AL1(19),AL3(33)
L25      DS    0H
         BCTR  3,0
         CL    3,=F'12'
         BC    4,L26
         L     15,152(,13)
         BALR  14,15
         DC    AL1(4),AL3(33)
L26      DS    0H
         MH    3,=H'12'
         AR    2,3
         L     3,3072(,10)
         L     4,2960(,10)
         BCTR  4,0
         CL    4,=F'12'
         BC    4,L27
         L     15,152(,13)
         BALR  14,15
         DC    AL1(4),AL3(33)
L27      DS    0H
         MH    4,=H'12'
         AR    3,4
         LA    14,0(,2)
         LA    1,0(,3)
         MVC   0(12,14),0(1)
         L     2,2960(,10)
         S     2,=F'1'
         BC    14,L28
         L     15,152(,13)
         BALR  14,15
         DC    AL1(19),AL3(35)
L28      DS    0H
         ST    2,2960(,10)
         BC    15,L21
L22      DS    0H
         L     2,3072(,10)
         L     3,2960(,10)
         A     3,=F'1'
         BC    14,L29
         L     15,152(,13)
         BALR  14,15
         DC    AL1(19),AL3(36)
L29      DS    0H
         BCTR  3,0
         CL    3,=F'12'
         BC    4,L30
         L     15,152(,13)
         BALR  14,15
         DC    AL1(4),AL3(36)
L30      DS    0H
         MH    3,=H'12'
         AR    2,3
         LA    14,0(,2)
         LA    1,2948(,10)
         MVC   0(12,14),0(1)
         L     15,2964(,10)
         C     15,0(,9)
         BC    8,L17
         A     15,=F'1'
         ST    15,2964(,10)
         BC    15,L18
L17      DS    0H
         LA    9,4(,9)
         LA    9,3072(,10)
         LM    10,14,3052(10)
         BCR   15,14
Q16      EQU   2944
         LTORG
R16      EQU   *
         DROP  12,11
* inner
P32      DS    0H
         LR    1,10
         LR    10,9
         S     10,144(,13)
         STM   11,14,3056(10)
         ST    1,3052(,10)
         ST    0,3048(,10)
         LR    12,15
         LA    11,2048(,12)
         LA    11,2048(,11)
         USING P32,12,11
         LA    9,Q32-0(10)
         CL    9,148(,13)
         BC    10,*+14
         L     15,152(,13)
         BALR  14,15
         DC    AL1(25),AL3(44)
         LA    2,1
         LA    3,5
         S     9,=F'4'
         ST    3,0(,9)
         LR    15,2
         LR    14,3
         CR    2,3
         BC    2,L33
         ST    15,2964(,10)
L34      DS    0H
         L     2,2964(,10)
         BCTR  2,0
         CL    2,=F'5'
         BC    4,L35
         L     15,152(,13)
         BALR  14,15
         DC    AL1(4),AL3(45)
L35      DS    0H
         SLL   2,2
         L     1,3048(,10)
         LA    1,2948(,1)
         AR    2,1
         L     3,2964(,10)
         BCTR  3,0
         CL    3,=F'5'
         BC    4,L36
         L     15,152(,13)
         BALR  14,15
         DC    AL1(4),AL3(45)
L36      DS    0H
         SLL   3,2
         L     1,3048(,10)
         LA    1,2948(,1)
         AR    3,1
         L     3,0(,3)
         L     4,3072(,10)
         L     5,2964(,10)
         LR    1,4
         MR    0,5
         SLDA  0,32
         BC    14,L37
         L     15,152(,13)
         BALR  14,15
         DC    AL1(19),AL3(46)
L37      DS    0H
         LR    4,0
         AR    3,4
         BC    14,L38
         L     15,152(,13)
         BALR  14,15
         DC    AL1(19),AL3(46)
L38      DS    0H
         ST    3,0(,2)
         L     15,2964(,10)
         C     15,0(,9)
         BC    8,L33
         A     15,=F'1'
         ST    15,2964(,10)
         BC    15,L34
L33      DS    0H
         LA    9,4(,9)
         LA    9,3072(,10)
         LM    10,14,3052(10)
         BCR   15,14
Q32      EQU   2960
         LTORG
R32      EQU   *
         DROP  12,11
* total
P39      DS    0H
         LR    1,10
         LR    10,9
         S     10,144(,13)
         STM   11,14,3056(10)
         ST    1,3052(,10)
         ST    0,3048(,10)
         LR    12,15
         LA    11,2048(,12)
         LA    11,2048(,11)
         USING P39,12,11
         LA    9,Q39-0(10)
         CL    9,148(,13)
         BC    10,*+14
         L     15,152(,13)
         BALR  14,15
         DC    AL1(25),AL3(49)
         SLR   2,2
         ST    2,2960(,10)
         LA    2,1
         LA    3,5
         S     9,=F'4'
         ST    3,0(,9)
         LR    15,2
         LR    14,3
         CR    2,3
         BC    2,L40
         ST    15,2964(,10)
L41      DS    0H
         L     2,2960(,10)
         L     3,2964(,10)
         BCTR  3,0
         CL    3,=F'5'
         BC    4,L42
         L     15,152(,13)
         BALR  14,15
         DC    AL1(4),AL3(51)
L42      DS    0H
         SLL   3,2
         L     1,3048(,10)
         LA    1,2948(,1)
         AR    3,1
         L     3,0(,3)
         AR    2,3
         BC    14,L43
         L     15,152(,13)
         BALR  14,15
         DC    AL1(19),AL3(51)
L43      DS    0H
         ST    2,2960(,10)
         L     15,2964(,10)
         C     15,0(,9)
         BC    8,L40
         A     15,=F'1'
         ST    15,2964(,10)
         BC    15,L41
L40      DS    0H
         LA    9,4(,9)
         L     2,2960(,10)
         ST    2,3040(,10)
         L     15,3040(,10)
         LA    9,3072(,10)
         LM    10,14,3052(10)
         BCR   15,14
Q39      EQU   2960
         LTORG
R39      EQU   *
         DROP  12,11
* outer
P31      DS    0H
         LR    1,10
         LR    10,9
         S     10,144(,13)
         STM   11,14,3056(10)
         ST    1,3052(,10)
         ST    0,3048(,10)
         LR    12,15
         LA    11,2048(,12)
         LA    11,2048(,11)
         USING P31,12,11
         LA    9,Q31-0(10)
         CL    9,148(,13)
         BC    10,*+14
         L     15,152(,13)
         BALR  14,15
         DC    AL1(25),AL3(54)
         LA    2,1
         LA    3,5
         S     9,=F'4'
         ST    3,0(,9)
         LR    15,2
         LR    14,3
         CR    2,3
         BC    2,L44
         ST    15,2944(,10)
L45      DS    0H
         L     2,2944(,10)
         BCTR  2,0
         CL    2,=F'5'
         BC    4,L46
         L     15,152(,13)
         BALR  14,15
         DC    AL1(4),AL3(55)
L46      DS    0H
         SLL   2,2
         LA    1,2948(,10)
         AR    2,1
         SLR   3,3
         ST    3,0(,2)
         L     15,2944(,10)
         C     15,0(,9)
         BC    8,L44
         A     15,=F'1'
         ST    15,2944(,10)
         BC    15,L45
L44      DS    0H
         LA    9,4(,9)
         LA    2,1
         S     9,=F'4'
         ST    2,0(,9)
         LR    0,10
         L     15,=A(P32)
         BALR  14,15
K47      EQU   *
         LA    9,4(,9)
         LA    2,10
         S     9,=F'4'
         ST    2,0(,9)
         LR    0,10
         L     15,=A(P32)
         BALR  14,15
K48      EQU   *
         LA    9,4(,9)
PASDATA  CSECT
G49      DC    X'96A4A3859940A396A3819340'
PASCODE  CSECT
         LA    2,12
         L     15,=A(G49)
         ST    15,80(,13)
         LA    15,12
         ST    15,84(,13)
         ST    2,88(,13)
         LA    15,344(,13)
         ST    15,92(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRS)
         BALR  14,15
         LR    0,10
         L     15,=A(P39)
         BALR  14,15
K50      EQU   *
         LR    2,15
         LA    3,1
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
         BALR  14,15
         LA    2,64
         LA    3,1
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRC)
         BALR  14,15
         L     2,2964(,10)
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
Q31      EQU   2944
         LTORG
R31      EQU   *
         DROP  12,11
* enqueue
P51      DS    0H
         LR    1,10
         LR    10,9
         S     10,144(,13)
         STM   11,14,3056(10)
         ST    1,3052(,10)
         ST    0,3048(,10)
         LR    12,15
         LA    11,2048(,12)
         LA    11,2048(,11)
         USING P51,12,11
         LA    9,Q51-0(10)
         CL    9,148(,13)
         BC    10,*+14
         L     15,152(,13)
         BALR  14,15
         DC    AL1(25),AL3(62)
         LA    15,8
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@NEW)
         BALR  14,15
         LR    2,15
         ST    2,2964(,10)
         L     2,2964(,10)
         LTR   2,2
         BC    7,L52
         L     15,152(,13)
         BALR  14,15
         DC    AL1(6),AL3(63)
L52      DS    0H
         L     3,3072(,10)
         ST    3,0(,2)
         L     2,2964(,10)
         LTR   2,2
         BC    7,L53
         L     15,152(,13)
         BALR  14,15
         DC    AL1(6),AL3(63)
L53      DS    0H
         SLR   3,3
         ST    3,4(,2)
         L     2,600(,13)
         SLR   3,3
         CR    2,3
         LA    2,1
         BC    8,*+6
         SLR   2,2
         LTR   2,2
         BC    8,L54
         L     2,2964(,10)
         ST    2,600(,13)
         BC    15,L55
L54      DS    0H
         L     2,608(,13)
         LTR   2,2
         BC    7,L56
         L     15,152(,13)
         BALR  14,15
         DC    AL1(6),AL3(64)
L56      DS    0H
         L     3,2964(,10)
         ST    3,4(,2)
L55      DS    0H
         L     2,2964(,10)
         ST    2,608(,13)
         LA    9,3072(,10)
         LM    10,14,3052(10)
         BCR   15,14
Q51      EQU   2960
         LTORG
R51      EQU   *
         DROP  12,11
* dequeue
P57      DS    0H
         LR    1,10
         LR    10,9
         S     10,144(,13)
         STM   11,14,3056(10)
         ST    1,3052(,10)
         ST    0,3048(,10)
         LR    12,15
         LA    11,2048(,12)
         LA    11,2048(,11)
         USING P57,12,11
         LA    9,Q57-0(10)
         CL    9,148(,13)
         BC    10,*+14
         L     15,152(,13)
         BALR  14,15
         DC    AL1(25),AL3(70)
         L     2,600(,13)
         ST    2,2964(,10)
         L     2,2964(,10)
         LTR   2,2
         BC    7,L58
         L     15,152(,13)
         BALR  14,15
         DC    AL1(6),AL3(72)
L58      DS    0H
         L     2,0(,2)
         ST    2,3040(,10)
         L     2,2964(,10)
         LTR   2,2
         BC    7,L59
         L     15,152(,13)
         BALR  14,15
         DC    AL1(6),AL3(73)
L59      DS    0H
         L     2,4(,2)
         ST    2,600(,13)
         L     2,2964(,10)
         ST    2,80(,13)
         LA    15,74
         ST    15,84(,13)
         LA    1,80(,13)
         L     15,=V(P7@DISP)
         BALR  14,15
         L     15,3040(,10)
         LA    9,3072(,10)
         LM    10,14,3052(10)
         BCR   15,14
Q57      EQU   2960
         LTORG
R57      EQU   *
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
         LA    3,12
         S     9,=F'4'
         ST    3,0(,9)
         LR    15,2
         LR    14,3
         CR    2,3
         BC    2,L60
         ST    15,592(,13)
L61      DS    0H
         L     2,592(,13)
         BCTR  2,0
         CL    2,=F'12'
         BC    4,L62
         L     15,152(,13)
         BALR  14,15
         DC    AL1(4),AL3(79)
L62      DS    0H
         MH    2,=H'12'
         LA    1,432(,13)
         AR    2,1
         S     9,=F'4'
         ST    2,0(,9)
         L     2,0(,9)
         L     3,592(,13)
         LA    4,37
         LR    1,3
         MR    0,4
         SLDA  0,32
         BC    14,L63
         L     15,152(,13)
         BALR  14,15
         DC    AL1(19),AL3(80)
L63      DS    0H
         LR    3,0
         LA    4,17
         LTR   4,4
         BC    2,L64
         L     15,152(,13)
         BALR  14,15
         DC    AL1(2),AL3(80)
L64      DS    0H
         LR    0,3
         SRDA  0,32
         DR    0,4
         LTR   0,0
         BC    11,*+6
         AR    0,4
         LR    3,0
         S     3,=F'8'
         BC    14,L65
         L     15,152(,13)
         BALR  14,15
         DC    AL1(19),AL3(80)
L65      DS    0H
         ST    3,0(,2)
         L     2,0(,9)
         S     9,=F'4'
         ST    2,0(,9)
         L     2,592(,13)
         S     9,=F'4'
         ST    2,0(,9)
         LR    0,10
         L     15,=A(P14)
         BALR  14,15
K66      EQU   *
         LA    9,4(,9)
         L     2,0(,9)
         LA    9,4(,9)
         LR    3,15
         LA    4,26
         LTR   4,4
         BC    2,L67
         L     15,152(,13)
         BALR  14,15
         DC    AL1(2),AL3(81)
L67      DS    0H
         LR    0,3
         SRDA  0,32
         DR    0,4
         LTR   0,0
         BC    11,*+6
         AR    0,4
         LR    3,0
         LA    4,129
         AR    4,3
         BC    14,L68
         L     15,152(,13)
         BALR  14,15
         DC    AL1(19),AL3(81)
L68      DS    0H
         LR    3,4
         CL    3,=F'255'
         BC    13,L69
         L     15,152(,13)
         BALR  14,15
         DC    AL1(5),AL3(81)
L69      DS    0H
         ST    3,4(,2)
         L     2,0(,9)
         L     3,0(,9)
         L     3,0(,3)
         A     3,=F'8'
         BC    14,L70
         L     15,152(,13)
         BALR  14,15
         DC    AL1(19),AL3(82)
L70      DS    0H
PASDATA  CSECT
G71      DC    X'03E00000000000000000000000000000'
         DC    X'00000000000000000000000000000000'
PASCODE  CSECT
         L     15,=A(G71)
         CL    3,=F'255'
         BC    2,L72
         LR    1,3
         SRL   1,3
         SLR   0,0
         IC    0,0(1,15)
         LR    14,3
         N     14,=F'7'
         SLL   0,24(14)
         SRL   0,31
         BC    15,L73
L72      DS    0H
         SLR   0,0
L73      DS    0H
         LR    3,0
         ST    3,8(,2)
         LA    9,4(,9)
         L     15,592(,13)
         C     15,0(,9)
         BC    8,L60
         A     15,=F'1'
         ST    15,592(,13)
         BC    15,L61
L60      DS    0H
         LA    9,4(,9)
         LA    2,432(,13)
         S     9,=F'4'
         ST    2,0(,9)
         LR    0,10
         L     15,=A(P16)
         BALR  14,15
K74      EQU   *
         LA    9,4(,9)
         LA    2,1
         LA    3,12
         S     9,=F'4'
         ST    3,0(,9)
         LR    15,2
         LR    14,3
         CR    2,3
         BC    2,L75
         ST    15,592(,13)
L76      DS    0H
         L     2,592(,13)
         BCTR  2,0
         CL    2,=F'12'
         BC    4,L77
         L     15,152(,13)
         BALR  14,15
         DC    AL1(4),AL3(86)
L77      DS    0H
         MH    2,=H'12'
         LA    1,432(,13)
         AR    2,1
         S     9,=F'4'
         ST    2,0(,9)
         L     2,0(,9)
         L     2,0(,2)
         LA    3,3
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
         BALR  14,15
         L     2,0(,9)
         L     2,4(,2)
         LA    3,1
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRC)
         BALR  14,15
         L     2,0(,9)
         L     2,8(,2)
         LA    3,1
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
         BALR  14,15
         LA    9,4(,9)
         L     15,592(,13)
         C     15,0(,9)
         BC    8,L75
         A     15,=F'1'
         ST    15,592(,13)
         BC    15,L76
L75      DS    0H
         LA    9,4(,9)
         LA    15,344(,13)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
PASDATA  CSECT
G78      DC    X'00000000000000000000000000000000'
         DC    X'7E000000010000000000000000000000'
PASCODE  CSECT
         L     2,=A(G78)
         LA    3,129
         LA    4,169
         S     9,=F'12'
         ST    2,0(,9)
         ST    3,4(,9)
         ST    4,8(,9)
         LR    0,10
         L     15,=A(P7)
         BALR  14,15
K79      EQU   *
         LA    9,12(,9)
         LR    2,15
         LA    3,1
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
         BALR  14,15
         LA    2,64
         LA    3,1
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRC)
         BALR  14,15
PASDATA  CSECT
G80      DC    X'00000000000000000000000000000000'
         DC    X'7FFFFFFFFFC000000000000000000000'
PASCODE  CSECT
PASDATA  CSECT
G81      DC    X'00000000000000000000000000000000'
         DC    X'00000F00000000000000000000000000'
PASCODE  CSECT
         S     9,=F'32'
         L     15,=A(G80)
         MVC   0(32,9),0(15)
         L     15,=A(G81)
         NC    0(32,9),0(15)
         L     15,=A(G80)
         XC    0(32,9),0(15)
         LA    2,0(,9)
         LA    3,146
         LA    4,153
         S     9,=F'12'
         ST    2,0(,9)
         ST    3,4(,9)
         ST    4,8(,9)
         LR    0,10
         L     15,=A(P7)
         BALR  14,15
K82      EQU   *
         LA    9,12(,9)
         LA    9,32(,9)
         LR    2,15
         LA    3,1
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
         BALR  14,15
         LA    2,64
         LA    3,1
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRC)
         BALR  14,15
         L     2,436(,13)
         S     9,=F'32'
         XC    0(32,9),0(9)
         CL    2,=F'255'
         BC    12,L83
         L     15,152(,13)
         BALR  14,15
         DC    AL1(8),AL3(90)
L83      DS    0H
         LR    1,2
         SRL   1,3
         LA    1,0(1,9)
         LR    14,2
         N     14,=F'7'
         LA    15,128
         SRL   15,0(14)
         STC   15,160(,13)
         OC    0(1,1),160(13)
         L     2,448(,13)
         CL    2,=F'255'
         BC    12,L84
         L     15,152(,13)
         BALR  14,15
         DC    AL1(8),AL3(90)
L84      DS    0H
         LR    1,2
         SRL   1,3
         LA    1,0(1,9)
         LR    14,2
         N     14,=F'7'
         LA    15,128
         SRL   15,0(14)
         STC   15,160(,13)
         OC    0(1,1),160(13)
         LA    2,0(,9)
         LA    3,129
         LA    4,169
         S     9,=F'12'
         ST    2,0(,9)
         ST    3,4(,9)
         ST    4,8(,9)
         LR    0,10
         L     15,=A(P7)
         BALR  14,15
K85      EQU   *
         LA    9,12(,9)
         LA    9,32(,9)
         LR    2,15
         S     9,=F'4'
         ST    2,0(,9)
PASDATA  CSECT
G86      DC    X'00000000000000000000000000000000'
         DC    X'00000080000000000000000000000000'
PASCODE  CSECT
         L     2,=A(G86)
         LA    3,151
         LA    4,153
         S     9,=F'12'
         ST    2,0(,9)
         ST    3,4(,9)
         ST    4,8(,9)
         LR    0,10
         L     15,=A(P7)
         BALR  14,15
K87      EQU   *
         LA    9,12(,9)
         LR    2,15
         S     9,=F'4'
         ST    2,0(,9)
         LR    0,10
         L     15,=A(P14)
         BALR  14,15
K88      EQU   *
         LA    9,4(,9)
         L     2,0(,9)
         LA    9,4(,9)
         LR    3,15
         AR    2,3
         BC    14,L89
         L     15,152(,13)
         BALR  14,15
         DC    AL1(19),AL3(91)
L89      DS    0H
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
         LA    2,5
         ST    2,576(,13)
         LA    2,135
         ST    2,580(,13)
         SLR   2,2
         ST    2,584(,13)
         L     2,576(,13)
         S     9,=F'4'
         ST    2,0(,9)
         L     2,576(,13)
         S     9,=F'4'
         ST    2,0(,9)
         LR    0,10
         L     15,=A(P14)
         BALR  14,15
K90      EQU   *
         LA    9,4(,9)
         L     2,0(,9)
         LA    9,4(,9)
         LR    3,15
         AR    2,3
         BC    14,L91
         L     15,152(,13)
         BALR  14,15
         DC    AL1(19),AL3(94)
L91      DS    0H
         ST    2,576(,13)
         L     2,580(,13)
PASDATA  CSECT
G92      DC    X'00000000000000000000000000000000'
         DC    X'7F800000000000000000000000000000'
PASCODE  CSECT
         L     15,=A(G92)
         CL    2,=F'255'
         BC    2,L93
         LR    1,2
         SRL   1,3
         SLR   0,0
         IC    0,0(1,15)
         LR    14,2
         N     14,=F'7'
         SLL   0,24(14)
         SRL   0,31
         BC    15,L94
L93      DS    0H
         SLR   0,0
L94      DS    0H
         LR    2,0
         ST    2,584(,13)
         L     2,576(,13)
         LA    3,1
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
         BALR  14,15
         LA    2,64
         LA    3,1
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRC)
         BALR  14,15
         L     2,580(,13)
         LA    3,1
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRC)
         BALR  14,15
         LA    2,64
         LA    3,1
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRC)
         BALR  14,15
         L     2,584(,13)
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
PASDATA  CSECT
G95      DC    X'00000000000000000000000000000000'
         DC    X'60000000000000000000000000000000'
PASCODE  CSECT
PASDATA  CSECT
G96      DC    X'00000000000000000000000000000000'
         DC    X'70000000000000000000000000000000'
PASCODE  CSECT
         L     1,=A(G95)
         L     15,=A(G96)
         MVC   160(32,13),0(1)
         NC    160(32,13),0(15)
         CLC   160(32,13),0(1)
         LA    2,1
         BC    8,*+6
         SLR   2,2
         LTR   2,2
         BC    8,L97
         LA    3,169
PASDATA  CSECT
G98      DC    X'00000000000000000000000000000000'
         DC    X'70000000000000000000000000000000'
PASCODE  CSECT
         L     15,=A(G98)
         CL    3,=F'255'
         BC    2,L99
         LR    1,3
         SRL   1,3
         SLR   0,0
         IC    0,0(1,15)
         LR    14,3
         N     14,=F'7'
         SLL   0,24(14)
         SRL   0,31
         BC    15,L100
L99      DS    0H
         SLR   0,0
L100     DS    0H
         LR    3,0
         X     3,=F'1'
         LR    2,3
L97      DS    0H
         LTR   2,2
         BC    8,L101
PASDATA  CSECT
G102     DC    X'A285A3408396958489A3899695A2'
PASCODE  CSECT
         LA    2,14
         L     15,=A(G102)
         ST    15,80(,13)
         LA    15,14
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
L101     DS    0H
         LR    0,10
         L     15,=A(P31)
         BALR  14,15
K103     EQU   *
         SLR   2,2
         ST    2,600(,13)
         LA    2,1
         LA    3,5
         S     9,=F'4'
         ST    3,0(,9)
         LR    15,2
         LR    14,3
         CR    2,3
         BC    2,L104
         ST    15,592(,13)
L105     DS    0H
         L     2,592(,13)
         L     3,592(,13)
         LR    1,2
         MR    0,3
         SLDA  0,32
         BC    14,L106
         L     15,152(,13)
         BALR  14,15
         DC    AL1(19),AL3(102)
L106     DS    0H
         LR    2,0
         S     9,=F'4'
         ST    2,0(,9)
         LR    0,10
         L     15,=A(P51)
         BALR  14,15
K107     EQU   *
         LA    9,4(,9)
         L     15,592(,13)
         C     15,0(,9)
         BC    8,L104
         A     15,=F'1'
         ST    15,592(,13)
         BC    15,L105
L104     DS    0H
         LA    9,4(,9)
L108     DS    0H
         L     2,600(,13)
         SLR   3,3
         CR    2,3
         LA    2,1
         BC    7,*+6
         SLR   2,2
         LTR   2,2
         BC    8,L109
         LR    0,10
         L     15,=A(P57)
         BALR  14,15
K110     EQU   *
         LR    2,15
         LA    3,4
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
         BALR  14,15
         BC    15,L108
L109     DS    0H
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
PASRTAB  DC    F'9'
         DC    A(P7,R7),AL1(5)
         DC    X'C3D6E4D5E34040404040404040404040'
         DC    X'404040404040404040404040404040'
         DC    A(P14,R14),AL1(5)
         DC    X'E3E6C9C3C54040404040404040404040'
         DC    X'404040404040404040404040404040'
         DC    A(P16,R16),AL1(4)
         DC    X'E2D6D9E3404040404040404040404040'
         DC    X'404040404040404040404040404040'
         DC    A(P32,R32),AL1(1)
         DC    X'D7404040404040404040404040404040'
         DC    X'404040404040404040404040404040'
         DC    A(P39,R39),AL1(5)
         DC    X'C5E4C5D7D34040404040404040404040'
         DC    X'404040404040404040404040404040'
         DC    A(P31,R31),AL1(5)
         DC    X'D6E4E3C5D94040404040404040404040'
         DC    X'404040404040404040404040404040'
         DC    A(P51,R51),AL1(7)
         DC    X'C5D5D8E4C5E4C5404040404040404040'
         DC    X'404040404040404040404040404040'
         DC    A(P57,R57),AL1(7)
         DC    X'C4C5D8E4C5E4C5404040404040404040'
         DC    X'404040404040404040404040404040'
         DC    A(P1,R1),AL1(16)
         DC    X'A3888540948189954097999687998194'
         DC    X'404040404040404040404040404040'
PASCODE  CSECT
PASLINE  CSECT
         DC    A(K47),F'56'
         DC    A(K48),F'56'
         DC    A(K50),F'57'
         DC    A(K66),F'81'
         DC    A(K74),F'84'
         DC    A(K79),F'88'
         DC    A(K82),F'89'
         DC    A(K85),F'90'
         DC    A(K87),F'91'
         DC    A(K88),F'91'
         DC    A(K90),F'94'
         DC    A(K103),F'100'
         DC    A(K107),F'102'
         DC    A(K110),F'103'
         DC    A(0)
PASGLOB  CSECT
GLOBSIZE EQU   *-PASGLOB
         END   P7@GO
* pasc370: 0 errors
