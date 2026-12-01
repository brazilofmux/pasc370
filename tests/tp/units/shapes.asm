* pasc370: ISO 7185 Pascal for S/370, segment SHAPES#C
SHAPES#C CSECT
         EXTRN P7@INPUT,P7@OUTPT
* area
P3       DS    0H
         ENTRY @SHAP003
@SHAP003 DS    0H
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
         DC    AL1(25),AL3(12)
         L     2,=V(@SHAP001)
         LH    3,0(,2)
         A     3,=F'1'
         STH   3,0(,2)
         LH    2,3074(,10)
         LH    3,3078(,10)
         LR    1,2
         MR    0,3
         LR    2,1
         SLL   2,16
         SRA   2,16
         ST    2,3040(,10)
B6       EQU   P3
L6       DS    0H
         LA    9,Q3-0(10)
         L     15,3040(,10)
         LA    9,3072(,10)
         LM    10,14,3052(10)
         BCR   15,14
Q3       EQU   2968
         LTORG
R3       EQU   *
         DROP  12,11
* move
P4       DS    0H
         ENTRY @SHAP004
@SHAP004 DS    0H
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
         DC    AL1(25),AL3(16)
         L     2,=V(@SHAP001)
         LH    3,0(,2)
         A     3,=F'1'
         STH   3,0(,2)
         L     2,3072(,10)
         L     3,3072(,10)
         LH    3,0(,3)
         LH    4,3078(,10)
         AR    3,4
         SLL   3,16
         SRA   3,16
         STH   3,0(,2)
         L     2,3072(,10)
         L     3,3072(,10)
         LH    3,2(,3)
         LH    4,3082(,10)
         AR    3,4
         SLL   3,16
         SRA   3,16
         STH   3,2(,2)
B7       EQU   P4
L7       DS    0H
         LA    9,Q4-0(10)
         LA    9,3072(,10)
         LM    10,14,3052(10)
         BCR   15,14
Q4       EQU   2968
         LTORG
R4       EQU   *
         DROP  12,11
* $init
P2       DS    0H
         ENTRY @SHAP000
@SHAP000 DS    0H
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
         DC    AL1(25),AL3(19)
         LA    2,100
         L     1,=V(@SHAP001)
         STH   2,0(,1)
         L     2,=V(@SHAP002)
         LA    3,1
         STH   3,0(,2)
         L     2,=V(@SHAP002)
         LA    3,2
         STH   3,2(,2)
         LA    2,7
         L     1,=A(SHAPES#G+16)
         STH   2,0(,1)
         LA    2,11
         L     15,=A(G9)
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
         LA    15,22
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@IOCHK)
         BALR  14,15
B8       EQU   P2
L8       DS    0H
         LA    9,Q2-0(10)
         LA    9,3072(,10)
         LM    10,14,3052(10)
         BCR   15,14
Q2       EQU   2968
         LTORG
R2       EQU   *
         DROP  12,11
SHAPES#D CSECT
G9       DC    X'A288819785A240899589A300'
SHAPES#G CSECT
         ENTRY @SHAP001
@SHAP001 DS    0D
         DC    4XL1'00'
         ENTRY @SHAP002
@SHAP002 DS    0D
         DC    4XL1'00'
G5       DS    0D
         DC    4XL1'00'
         END
* pasc370: 0 errors
