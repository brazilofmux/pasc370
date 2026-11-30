* pasc370: ISO 7185 Pascal for S/370, segment LIB#C
LIB#C    CSECT
         EXTRN P7@INPUT,P7@OUTPT
LIB#G    CSECT
G2       DS    0D
         DC    4XL1'00'
LIB#C    CSECT
LIB#G    CSECT
G3       DS    0D
         DC    16XL1'00'
LIB#C    CSECT
* twice
P5       DS    0H
         ENTRY TWICE
TWICE    DS    0H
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
         CL    9,148(,13)
         BC    10,*+14
         L     15,152(,13)
         BALR  14,15
         DC    AL1(25),AL3(11)
         L     1,=A(LIB#G+0)
         L     2,0(,1)
         A     2,=F'1'
         BC    14,L6
         L     15,152(,13)
         BALR  14,15
         DC    AL1(19),AL3(12)
L6       DS    0H
         L     1,=A(LIB#G+0)
         ST    2,0(,1)
         L     2,3072(,10)
         LA    3,2
         LR    1,3
         MR    0,2
         SLDA  0,32
         BC    14,L7
         L     15,152(,13)
         BALR  14,15
         DC    AL1(19),AL3(14)
L7       DS    0H
         LR    3,0
         LR    2,3
         ST    2,3040(,10)
         L     15,3040(,10)
         LA    9,3072(,10)
         LM    10,14,3052(10)
         BCR   15,14
Q5       EQU   2968
         LTORG
R5       EQU   *
         DROP  12,11
* bump
P8       DS    0H
         ENTRY BUMP
BUMP     DS    0H
         LR    1,10
         LR    10,9
         S     10,144(,13)
         STM   11,14,3056(10)
         ST    1,3052(,10)
         ST    0,3048(,10)
         LR    12,15
         LA    11,2048(,12)
         LA    11,2048(,11)
         USING P8,12,11
         LA    9,Q8-0(10)
         CL    9,148(,13)
         BC    10,*+14
         L     15,152(,13)
         BALR  14,15
         DC    AL1(25),AL3(16)
         L     2,3072(,10)
         L     3,3072(,10)
         L     3,0(,3)
         L     4,3076(,10)
         AR    3,4
         BC    14,L9
         L     15,152(,13)
         BALR  14,15
         DC    AL1(19),AL3(17)
L9       DS    0H
         A     3,=F'10'
         BC    14,L10
         L     15,152(,13)
         BALR  14,15
         DC    AL1(19),AL3(18)
L10      DS    0H
         ST    3,0(,2)
         LA    9,3072(,10)
         LM    10,14,3052(10)
         BCR   15,14
Q8       EQU   2968
         LTORG
R8       EQU   *
         DROP  12,11
* show
P11      DS    0H
         ENTRY SHOW
SHOW     DS    0H
         LR    1,10
         LR    10,9
         S     10,144(,13)
         STM   11,14,3056(10)
         ST    1,3052(,10)
         ST    0,3048(,10)
         LR    12,15
         LA    11,2048(,12)
         LA    11,2048(,11)
         USING P11,12,11
         LA    9,Q11-0(10)
         CL    9,148(,13)
         BC    10,*+14
         L     15,152(,13)
         BALR  14,15
         DC    AL1(25),AL3(20)
         L     2,3072(,10)
         S     9,=F'4'
         ST    2,0(,9)
         L     1,3048(,10)
         LR    0,1
         L     15,=A(P4)
         BALR  14,15
         LA    9,4(,9)
LIB#D    CSECT
G12      DC    X'93898240A28896A640'
LIB#C    CSECT
         LA    2,9
         L     15,=A(G12)
         ST    15,80(,13)
         LA    15,9
         ST    15,84(,13)
         ST    2,88(,13)
         L     15,=A(P7@OUTPT+0)
         ST    15,92(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRS)
         BALR  14,15
         L     2,3072(,10)
         LA    3,1
         ST    2,80(,13)
         ST    3,84(,13)
         L     15,=A(P7@OUTPT+0)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
         BALR  14,15
LIB#D    CSECT
G13      DC    X'4083819393A240'
LIB#C    CSECT
         LA    2,7
         L     15,=A(G13)
         ST    15,80(,13)
         LA    15,7
         ST    15,84(,13)
         ST    2,88(,13)
         L     15,=A(P7@OUTPT+0)
         ST    15,92(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRS)
         BALR  14,15
         L     1,=A(LIB#G+0)
         L     2,0(,1)
         LA    3,1
         ST    2,80(,13)
         ST    3,84(,13)
         L     15,=A(P7@OUTPT+0)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
         BALR  14,15
         L     15,=A(P7@OUTPT+0)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
         LA    9,3072(,10)
         LM    10,14,3052(10)
         BCR   15,14
Q11      EQU   2968
         LTORG
R11      EQU   *
         DROP  12,11
* hyp
P14      DS    0H
         ENTRY HYP
HYP      DS    0H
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
         DC    AL1(25),AL3(25)
         LD    0,3072(,10)
         L     1,=A(LIB#G+8)
         STD   0,0(,1)
         LD    0,3080(,10)
         L     1,=A(LIB#G+16)
         STD   0,0(,1)
         L     1,=A(LIB#G+8)
         LD    0,0(,1)
         MDR   0,0
         L     1,=A(LIB#G+16)
         LD    2,0(,1)
         MDR   2,2
         ADR   0,2
         STD   0,80(,13)
         STD   0,3032(,10)
         LA    1,80(,13)
         L     15,=V(P7@SQRT)
         BALR  14,15
         STD   0,168(,13)
         LD    0,3032(,10)
         LD    0,168(,13)
         STD   0,3040(,10)
         LM    0,1,3040(10)
         LA    9,3072(,10)
         LM    10,14,3052(10)
         BCR   15,14
Q14      EQU   2968
         LTORG
R14      EQU   *
         DROP  12,11
* total
P15      DS    0H
         ENTRY TOTAL
TOTAL    DS    0H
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
         DC    AL1(25),AL3(31)
         L     2,3076(,10)
         SLR   3,3
         ST    3,0(,2)
         LA    2,1
         LA    3,3
         S     9,=F'4'
         ST    3,0(,9)
         LR    15,2
         LR    14,3
         CR    2,3
         BC    2,L16
         ST    15,2964(,10)
L17      DS    0H
         L     2,3076(,10)
         L     3,3076(,10)
         L     3,0(,3)
         L     4,3072(,10)
         L     5,2964(,10)
         BCTR  5,0
         CL    5,=F'3'
         BC    4,L18
         L     15,152(,13)
         BALR  14,15
         DC    AL1(4),AL3(33)
L18      DS    0H
         SLL   5,2
         AR    4,5
         L     4,0(,4)
         AR    3,4
         BC    14,L19
         L     15,152(,13)
         BALR  14,15
         DC    AL1(19),AL3(34)
L19      DS    0H
         ST    3,0(,2)
         L     15,2964(,10)
         C     15,0(,9)
         BC    8,L16
         A     15,=F'1'
         ST    15,2964(,10)
         BC    15,L17
L16      DS    0H
         LA    9,4(,9)
         LA    9,3072(,10)
         LM    10,14,3052(10)
         BCR   15,14
Q15      EQU   2960
         LTORG
R15      EQU   *
         DROP  12,11
* apply
P20      DS    0H
         ENTRY APPLY
APPLY    DS    0H
         LR    1,10
         LR    10,9
         S     10,144(,13)
         STM   11,14,3056(10)
         ST    1,3052(,10)
         ST    0,3048(,10)
         LR    12,15
         LA    11,2048(,12)
         LA    11,2048(,11)
         USING P20,12,11
         LA    9,Q20-0(10)
         CL    9,148(,13)
         BC    10,*+14
         L     15,152(,13)
         BALR  14,15
         DC    AL1(25),AL3(36)
LIB#D    CSECT
G21      DC    X'81979793A840'
LIB#C    CSECT
         LA    2,6
         L     15,=A(G21)
         ST    15,80(,13)
         LA    15,6
         ST    15,84(,13)
         ST    2,88(,13)
         L     15,=A(P7@OUTPT+0)
         ST    15,92(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRS)
         BALR  14,15
         L     2,3080(,10)
         S     9,=F'4'
         ST    2,0(,9)
         LA    1,3072(,10)
         L     15,0(,1)
         L     0,4(,1)
         BALR  14,15
         LA    9,4(,9)
         LR    2,15
         LA    3,1
         ST    2,80(,13)
         ST    3,84(,13)
         L     15,=A(P7@OUTPT+0)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
         BALR  14,15
         L     15,=A(P7@OUTPT+0)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
         LA    9,3072(,10)
         LM    10,14,3052(10)
         BCR   15,14
Q20      EQU   2968
         LTORG
R20      EQU   *
         DROP  12,11
* helper
P4       DS    0H
         ENTRY HELPER
HELPER   DS    0H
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
         DC    AL1(25),AL3(40)
         L     1,=A(LIB#G+0)
         L     2,0(,1)
         L     3,3072(,10)
         AR    2,3
         BC    14,L22
         L     15,152(,13)
         BALR  14,15
         DC    AL1(19),AL3(42)
L22      DS    0H
         L     1,=A(LIB#G+0)
         ST    2,0(,1)
         LA    9,3072(,10)
         LM    10,14,3052(10)
         BCR   15,14
Q4       EQU   2968
         LTORG
R4       EQU   *
         DROP  12,11
         END
* pasc370: 0 errors
