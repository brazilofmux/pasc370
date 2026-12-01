* pasc370: ISO 7185 Pascal for S/370, segment HELPER#C
HELPER#C CSECT
         EXTRN P7@INPUT,P7@OUTPT
* tick
P3       DS    0H
         ENTRY @HELP002
@HELP002 DS    0H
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
         CL    9,148(,13)
         BC    10,*+14
         L     15,152(,13)
         BALR  14,15
         DC    AL1(25),AL3(6)
         L     2,=V(@HELP001)
         LH    3,0(,2)
         A     3,=F'1'
         STH   3,0(,2)
B4       EQU   P3
L4       DS    0H
         LA    9,Q3-0(10)
         LA    9,3072(,10)
         LM    10,14,3052(10)
         BCR   15,14
Q3       EQU   2968
         LTORG
R3       EQU   *
         DROP  12,11
* $init
P2       DS    0H
         ENTRY @HELP000
@HELP000 DS    0H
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
         CL    9,148(,13)
         BC    10,*+14
         L     15,152(,13)
         BALR  14,15
         DC    AL1(25),AL3(7)
         LA    2,100
         L     1,=V(@HELP001)
         STH   2,0(,1)
         LA    2,11
         L     15,=A(G6)
         ST    15,80(,13)
         LA    15,11
         ST    15,84(,13)
         ST    2,88(,13)
         L     15,=A(P7@OUTPT+0)
         LA    15,256(,15)
         ST    15,92(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRS)
         BALR  14,15
         L     15,=A(P7@OUTPT+0)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
         L     15,=A(P7@OUTPT+0)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@TEND)
         BALR  14,15
         LA    15,9
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@IOCHK)
         BALR  14,15
B5       EQU   P2
L5       DS    0H
         LA    9,Q2-0(10)
         LA    9,3072(,10)
         LM    10,14,3052(10)
         BCR   15,14
Q2       EQU   2968
         LTORG
R2       EQU   *
         DROP  12,11
HELPER#D CSECT
G6       DC    X'88859397859940899589A300'
HELPER#G CSECT
         ENTRY @HELP001
@HELP001 DS    0D
         DC    4XL1'00'
         END
* pasc370: 0 errors
