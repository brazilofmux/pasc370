* pasc370: ISO 7185 Pascal for S/370, segment DICE#C
DICE#C   CSECT
         EXTRN P7@INPUT,P7@OUTPT
         EXTRN P7@RSEED
* roll
P3       DS    0H
         ENTRY @DICE001
@DICE001 DS    0H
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
         DC    AL1(25),AL3(8)
         LA    2,6
         ST    2,84(,13)
         L     15,=A(P7@RSEED+0)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@RAND)
         BALR  14,15
         LR    2,15
         A     2,=F'1'
         SLL   2,16
         SRL   2,16
         STH   2,3040(,10)
B4       EQU   P3
L4       DS    0H
         LA    9,Q3-0(10)
         LH    15,3040(,10)
         LA    9,3072(,10)
         LM    10,14,3052(10)
         BCR   15,14
Q3       EQU   2968
         LTORG
R3       EQU   *
         DROP  12,11
* $init
P2       DS    0H
         ENTRY @DICE000
@DICE000 DS    0H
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
         DC    AL1(25),AL3(11)
         LA    9,3072(,10)
         LM    10,14,3052(10)
         BCR   15,14
Q2       EQU   2968
         LTORG
R2       EQU   *
         DROP  12,11
         END
* pasc370: 0 errors
