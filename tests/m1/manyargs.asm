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
* f
P4       DS    0H
         LR    1,10
         LR    10,9
         S     10,144(,13)
         STM   11,14,3056(10)
         ST    1,3052(,10)
         ST    0,3048(,10)
         LR    12,15
         LA    11,2048(,12)
         LA    11,2048(,11)
         USING P4,12,11
         LA    9,Q4-0(10)
         CL    9,148(,13)
         BC    10,*+14
         L     15,152(,13)
         BALR  14,15
         DC    AL1(25),AL3(6)
         L     2,3072(,10)
         L     3,3076(,10)
         LA    4,2
         LR    1,4
         MR    0,3
         SLDA  0,32
         BC    14,L5
         L     15,152(,13)
         BALR  14,15
         DC    AL1(19),AL3(7)
L5       DS    0H
         LR    4,0
         LR    3,4
         AR    2,3
         BC    14,L6
         L     15,152(,13)
         BALR  14,15
         DC    AL1(19),AL3(7)
L6       DS    0H
         L     3,3080(,10)
         LA    4,3
         LR    1,4
         MR    0,3
         SLDA  0,32
         BC    14,L7
         L     15,152(,13)
         BALR  14,15
         DC    AL1(19),AL3(7)
L7       DS    0H
         LR    4,0
         LR    3,4
         AR    2,3
         BC    14,L8
         L     15,152(,13)
         BALR  14,15
         DC    AL1(19),AL3(7)
L8       DS    0H
         L     3,3084(,10)
         LA    4,4
         LR    1,4
         MR    0,3
         SLDA  0,32
         BC    14,L9
         L     15,152(,13)
         BALR  14,15
         DC    AL1(19),AL3(7)
L9       DS    0H
         LR    4,0
         LR    3,4
         AR    2,3
         BC    14,L10
         L     15,152(,13)
         BALR  14,15
         DC    AL1(19),AL3(7)
L10      DS    0H
         L     3,3088(,10)
         LA    4,5
         LR    1,4
         MR    0,3
         SLDA  0,32
         BC    14,L11
         L     15,152(,13)
         BALR  14,15
         DC    AL1(19),AL3(7)
L11      DS    0H
         LR    4,0
         LR    3,4
         AR    2,3
         BC    14,L12
         L     15,152(,13)
         BALR  14,15
         DC    AL1(19),AL3(7)
L12      DS    0H
         L     3,3092(,10)
         LA    4,6
         LR    1,4
         MR    0,3
         SLDA  0,32
         BC    14,L13
         L     15,152(,13)
         BALR  14,15
         DC    AL1(19),AL3(7)
L13      DS    0H
         LR    4,0
         LR    3,4
         AR    2,3
         BC    14,L14
         L     15,152(,13)
         BALR  14,15
         DC    AL1(19),AL3(7)
L14      DS    0H
         L     3,3096(,10)
         LA    4,7
         LR    1,4
         MR    0,3
         SLDA  0,32
         BC    14,L15
         L     15,152(,13)
         BALR  14,15
         DC    AL1(19),AL3(7)
L15      DS    0H
         LR    4,0
         LR    3,4
         AR    2,3
         BC    14,L16
         L     15,152(,13)
         BALR  14,15
         DC    AL1(19),AL3(7)
L16      DS    0H
         L     3,3100(,10)
         LA    4,8
         LR    1,4
         MR    0,3
         SLDA  0,32
         BC    14,L17
         L     15,152(,13)
         BALR  14,15
         DC    AL1(19),AL3(7)
L17      DS    0H
         LR    4,0
         LR    3,4
         AR    2,3
         BC    14,L18
         L     15,152(,13)
         BALR  14,15
         DC    AL1(19),AL3(7)
L18      DS    0H
         L     3,3104(,10)
         LA    4,9
         LR    1,4
         MR    0,3
         SLDA  0,32
         BC    14,L19
         L     15,152(,13)
         BALR  14,15
         DC    AL1(19),AL3(8)
L19      DS    0H
         LR    4,0
         LR    3,4
         AR    2,3
         BC    14,L20
         L     15,152(,13)
         BALR  14,15
         DC    AL1(19),AL3(8)
L20      DS    0H
         L     3,3108(,10)
         LA    4,10
         LR    1,4
         MR    0,3
         SLDA  0,32
         BC    14,L21
         L     15,152(,13)
         BALR  14,15
         DC    AL1(19),AL3(8)
L21      DS    0H
         LR    4,0
         LR    3,4
         AR    2,3
         BC    14,L22
         L     15,152(,13)
         BALR  14,15
         DC    AL1(19),AL3(8)
L22      DS    0H
         L     3,3112(,10)
         LA    4,11
         LR    1,4
         MR    0,3
         SLDA  0,32
         BC    14,L23
         L     15,152(,13)
         BALR  14,15
         DC    AL1(19),AL3(9)
L23      DS    0H
         LR    4,0
         LR    3,4
         AR    2,3
         BC    14,L24
         L     15,152(,13)
         BALR  14,15
         DC    AL1(19),AL3(9)
L24      DS    0H
         ST    2,3040(,10)
         L     15,3040(,10)
         LA    9,3072(,10)
         LM    10,14,3052(10)
         BCR   15,14
Q4       EQU   2968
         LTORG
R4       EQU   *
         DROP  12,11
* p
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
         LA    9,Q25-0(10)
         CL    9,148(,13)
         BC    10,*+14
         L     15,152(,13)
         BALR  14,15
         DC    AL1(25),AL3(12)
         L     2,3112(,10)
         L     3,3072(,10)
         L     4,3076(,10)
         SR    3,4
         BC    14,L26
         L     15,152(,13)
         BALR  14,15
         DC    AL1(19),AL3(13)
L26      DS    0H
         L     4,3080(,10)
         AR    3,4
         BC    14,L27
         L     15,152(,13)
         BALR  14,15
         DC    AL1(19),AL3(13)
L27      DS    0H
         L     4,3084(,10)
         SR    3,4
         BC    14,L28
         L     15,152(,13)
         BALR  14,15
         DC    AL1(19),AL3(13)
L28      DS    0H
         L     4,3088(,10)
         AR    3,4
         BC    14,L29
         L     15,152(,13)
         BALR  14,15
         DC    AL1(19),AL3(13)
L29      DS    0H
         L     4,3092(,10)
         SR    3,4
         BC    14,L30
         L     15,152(,13)
         BALR  14,15
         DC    AL1(19),AL3(13)
L30      DS    0H
         L     4,3096(,10)
         AR    3,4
         BC    14,L31
         L     15,152(,13)
         BALR  14,15
         DC    AL1(19),AL3(13)
L31      DS    0H
         L     4,3100(,10)
         SR    3,4
         BC    14,L32
         L     15,152(,13)
         BALR  14,15
         DC    AL1(19),AL3(13)
L32      DS    0H
         L     4,3104(,10)
         AR    3,4
         BC    14,L33
         L     15,152(,13)
         BALR  14,15
         DC    AL1(19),AL3(13)
L33      DS    0H
         L     4,3108(,10)
         SR    3,4
         BC    14,L34
         L     15,152(,13)
         BALR  14,15
         DC    AL1(19),AL3(14)
L34      DS    0H
         ST    3,0(,2)
         LA    9,3072(,10)
         LM    10,14,3052(10)
         BCR   15,14
Q25      EQU   2968
         LTORG
R25      EQU   *
         DROP  12,11
* sq
P35      DS    0H
         LR    1,10
         LR    10,9
         S     10,144(,13)
         STM   11,14,3056(10)
         ST    1,3052(,10)
         ST    0,3048(,10)
         LR    12,15
         LA    11,2048(,12)
         LA    11,2048(,11)
         USING P35,12,11
         LA    9,Q35-0(10)
         CL    9,148(,13)
         BC    10,*+14
         L     15,152(,13)
         BALR  14,15
         DC    AL1(25),AL3(17)
         L     2,3072(,10)
         L     3,3072(,10)
         LR    1,2
         MR    0,3
         SLDA  0,32
         BC    14,L36
         L     15,152(,13)
         BALR  14,15
         DC    AL1(19),AL3(19)
L36      DS    0H
         LR    2,0
         ST    2,3040(,10)
         L     15,3040(,10)
         LA    9,3072(,10)
         LM    10,14,3052(10)
         BCR   15,14
Q35      EQU   2968
         LTORG
R35      EQU   *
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
K37      EQU   *
         LR    9,15
         LR    10,9
         S     10,144(,13)
         LA    9,Q1-0(10)
         LA    2,1
         LA    3,2
         LA    4,3
         LA    5,4
         LA    6,5
         LA    7,6
         LA    8,7
         ST    2,3032(,10)
         LA    2,8
         ST    3,3024(,10)
         LA    3,9
         ST    4,3016(,10)
         LA    4,10
         ST    5,3008(,10)
         LA    5,11
         S     9,=F'44'
         MVC   0(4,9),3032(10)
         MVC   4(4,9),3024(10)
         MVC   8(4,9),3016(10)
         MVC   12(4,9),3008(10)
         ST    6,16(,9)
         ST    7,20(,9)
         ST    8,24(,9)
         ST    2,28(,9)
         ST    3,32(,9)
         ST    4,36(,9)
         ST    5,40(,9)
         LR    0,10
         L     15,=A(P4)
         BALR  14,15
K38      EQU   *
         LA    9,44(,9)
         LR    2,15
         LA    3,1
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
         BALR  14,15
K39      EQU   *
         LA    15,344(,13)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
K40      EQU   *
         LA    2,10
         LA    3,1
         LA    4,9
         LA    5,2
         LA    6,8
         LA    7,3
         LA    8,7
         ST    2,3032(,10)
         LA    2,4
         ST    3,3024(,10)
         LA    3,6
         ST    4,3016(,10)
         LA    4,5
         ST    5,3008(,10)
         LA    5,432(,13)
         S     9,=F'44'
         MVC   0(4,9),3032(10)
         MVC   4(4,9),3024(10)
         MVC   8(4,9),3016(10)
         MVC   12(4,9),3008(10)
         ST    6,16(,9)
         ST    7,20(,9)
         ST    8,24(,9)
         ST    2,28(,9)
         ST    3,32(,9)
         ST    4,36(,9)
         ST    5,40(,9)
         LR    0,10
         L     15,=A(P25)
         BALR  14,15
K41      EQU   *
         LA    9,44(,9)
         L     2,432(,13)
         LA    3,1
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
         BALR  14,15
K42      EQU   *
         LA    15,344(,13)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
K43      EQU   *
         LA    2,3
         ST    2,440(,13)
         L     2,440(,13)
         S     9,=F'4'
         ST    2,0(,9)
         L     2,440(,13)
         S     9,=F'4'
         ST    2,0(,9)
         L     2,440(,13)
         S     9,=F'4'
         ST    2,0(,9)
         LR    0,10
         L     15,=A(P35)
         BALR  14,15
K44      EQU   *
         LA    9,4(,9)
         L     2,0(,9)
         LA    9,4(,9)
         LR    3,15
         AR    2,3
         BC    14,L45
         L     15,152(,13)
         BALR  14,15
         DC    AL1(19),AL3(26)
L45      DS    0H
         S     9,=F'4'
         ST    2,0(,9)
         LR    0,10
         L     15,=A(P35)
         BALR  14,15
K46      EQU   *
         LA    9,4(,9)
         L     2,0(,9)
         LA    9,4(,9)
         LR    3,15
         L     4,440(,13)
         S     9,=F'12'
         ST    2,0(,9)
         ST    3,4(,9)
         ST    4,8(,9)
         LA    2,2
         S     9,=F'4'
         ST    2,0(,9)
         LR    0,10
         L     15,=A(P35)
         BALR  14,15
K47      EQU   *
         LA    9,4(,9)
         L     2,0(,9)
         L     3,4(,9)
         L     4,8(,9)
         LA    9,12(,9)
         LR    5,15
         SR    4,5
         BC    14,L48
         L     15,152(,13)
         BALR  14,15
         DC    AL1(19),AL3(26)
L48      DS    0H
         LR    1,3
         MR    0,4
         SLDA  0,32
         BC    14,L49
         L     15,152(,13)
         BALR  14,15
         DC    AL1(19),AL3(26)
L49      DS    0H
         LR    3,0
         AR    2,3
         BC    14,L50
         L     15,152(,13)
         BALR  14,15
         DC    AL1(19),AL3(26)
L50      DS    0H
         S     9,=F'4'
         ST    2,0(,9)
         L     2,440(,13)
         S     9,=F'4'
         ST    2,0(,9)
         L     2,440(,13)
         S     9,=F'4'
         ST    2,0(,9)
         LR    0,10
         L     15,=A(P35)
         BALR  14,15
K51      EQU   *
         LA    9,4(,9)
         L     2,0(,9)
         LA    9,4(,9)
         LR    3,15
         LA    4,1
         LA    5,1
         LA    6,1
         LA    7,1
         LA    8,1
         ST    2,3032(,10)
         LA    2,1
         ST    3,3024(,10)
         LA    3,1
         S     9,=F'36'
         MVC   0(4,9),3032(10)
         MVC   4(4,9),3024(10)
         ST    4,8(,9)
         ST    5,12(,9)
         ST    6,16(,9)
         ST    7,20(,9)
         ST    8,24(,9)
         ST    2,28(,9)
         ST    3,32(,9)
         L     2,440(,13)
         S     9,=F'4'
         ST    2,0(,9)
         LR    0,10
         L     15,=A(P35)
         BALR  14,15
K52      EQU   *
         LA    9,4(,9)
         LR    2,15
         S     9,=F'4'
         ST    2,0(,9)
         LR    0,10
         L     15,=A(P35)
         BALR  14,15
K53      EQU   *
         LA    9,4(,9)
         L     2,0(,9)
         L     3,4(,9)
         L     4,8(,9)
         L     5,12(,9)
         L     6,16(,9)
         L     7,20(,9)
         L     8,24(,9)
         ST    2,3032(,10)
         L     2,28(,9)
         ST    3,3024(,10)
         L     3,32(,9)
         LA    9,36(,9)
         ST    4,3016(,10)
         LR    4,15
         ST    5,3008(,10)
         L     5,440(,13)
         S     9,=F'44'
         MVC   0(4,9),3032(10)
         MVC   4(4,9),3024(10)
         MVC   8(4,9),3016(10)
         MVC   12(4,9),3008(10)
         ST    6,16(,9)
         ST    7,20(,9)
         ST    8,24(,9)
         ST    2,28(,9)
         ST    3,32(,9)
         ST    4,36(,9)
         ST    5,40(,9)
         LR    0,10
         L     15,=A(P4)
         BALR  14,15
K54      EQU   *
         LA    9,44(,9)
         L     2,0(,9)
         LA    9,4(,9)
         LR    3,15
         AR    2,3
         BC    14,L55
         L     15,152(,13)
         BALR  14,15
         DC    AL1(19),AL3(27)
L55      DS    0H
         LA    3,1
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
         BALR  14,15
K56      EQU   *
         LA    15,344(,13)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
K57      EQU   *
         L     2,440(,13)
         A     2,=F'1'
         BC    14,L58
         L     15,152(,13)
         BALR  14,15
         DC    AL1(19),AL3(28)
L58      DS    0H
         LA    3,2
         LR    1,2
         MR    0,3
         SLDA  0,32
         BC    14,L59
         L     15,152(,13)
         BALR  14,15
         DC    AL1(19),AL3(28)
L59      DS    0H
         LR    2,0
         A     2,=F'3'
         BC    14,L60
         L     15,152(,13)
         BALR  14,15
         DC    AL1(19),AL3(28)
L60      DS    0H
         LA    3,4
         LR    1,2
         MR    0,3
         SLDA  0,32
         BC    14,L61
         L     15,152(,13)
         BALR  14,15
         DC    AL1(19),AL3(28)
L61      DS    0H
         LR    2,0
         A     2,=F'5'
         BC    14,L62
         L     15,152(,13)
         BALR  14,15
         DC    AL1(19),AL3(28)
L62      DS    0H
         LA    3,6
         LR    1,2
         MR    0,3
         SLDA  0,32
         BC    14,L63
         L     15,152(,13)
         BALR  14,15
         DC    AL1(19),AL3(28)
L63      DS    0H
         LR    2,0
         A     2,=F'7'
         BC    14,L64
         L     15,152(,13)
         BALR  14,15
         DC    AL1(19),AL3(28)
L64      DS    0H
         LA    3,8
         LR    1,2
         MR    0,3
         SLDA  0,32
         BC    14,L65
         L     15,152(,13)
         BALR  14,15
         DC    AL1(19),AL3(28)
L65      DS    0H
         LR    2,0
         A     2,=F'9'
         BC    14,L66
         L     15,152(,13)
         BALR  14,15
         DC    AL1(19),AL3(28)
L66      DS    0H
         S     2,=F'10'
         BC    14,L67
         L     15,152(,13)
         BALR  14,15
         DC    AL1(19),AL3(29)
L67      DS    0H
         A     2,=F'11'
         BC    14,L68
         L     15,152(,13)
         BALR  14,15
         DC    AL1(19),AL3(29)
L68      DS    0H
         S     2,=F'12'
         BC    14,L69
         L     15,152(,13)
         BALR  14,15
         DC    AL1(19),AL3(29)
L69      DS    0H
         A     2,=F'13'
         BC    14,L70
         L     15,152(,13)
         BALR  14,15
         DC    AL1(19),AL3(29)
L70      DS    0H
         S     2,=F'14'
         BC    14,L71
         L     15,152(,13)
         BALR  14,15
         DC    AL1(19),AL3(29)
L71      DS    0H
         A     2,=F'15'
         BC    14,L72
         L     15,152(,13)
         BALR  14,15
         DC    AL1(19),AL3(29)
L72      DS    0H
         LA    3,1
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
         BALR  14,15
K73      EQU   *
         LA    15,344(,13)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
K74      EQU   *
         LA    1,80(,13)
         L     15,=V(P7@DONE)
         BALR  14,15
K75      EQU   *
         L     13,4(,13)
         LM    14,12,12(13)
         SLR   15,15
         BCR   15,14
Q1       EQU   2944
         LTORG
R1       EQU   *
         DROP  12,11
PASLINE  CSECT
         DC    A(K37),F'19',A(K38),F'22',A(K39),F'22',A(K40),F'22'
         DC    A(K41),F'23',A(K42),F'24',A(K43),F'24',A(K44),F'26'
         DC    A(K46),F'26',A(K47),F'26',A(K51),F'27',A(K52),F'27'
         DC    A(K53),F'27',A(K54),F'27',A(K56),F'27',A(K57),F'27'
         DC    A(K73),F'29',A(K74),F'29',A(K75),F'30'
         DC    A(0)
PASDATA  CSECT
PASRTAB  DC    F'4'
         DC    A(P4,R4),AL1(1)
         DC    X'C6404040404040404040404040404040'
         DC    X'404040404040404040404040404040'
         DC    A(P25,R25),AL1(1)
         DC    X'D7404040404040404040404040404040'
         DC    X'404040404040404040404040404040'
         DC    A(P35,R35),AL1(2)
         DC    X'E2D84040404040404040404040404040'
         DC    X'404040404040404040404040404040'
         DC    A(P1,R1),AL1(16)
         DC    X'A3888540948189954097999687998194'
         DC    X'404040404040404040404040404040'
PASGLOB  CSECT
G2       DS    0D
         DS    4X
G3       DS    0D
         DS    4X
GLOBSIZE EQU   *-PASGLOB
         END   P7@GO
* pasc370: 0 errors
