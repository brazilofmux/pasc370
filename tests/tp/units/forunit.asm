* pasc370: ISO 7185 Pascal for S/370, segment FORUNI#C
FORUNI#C CSECT
         EXTRN P7@INPUT,P7@OUTPT
* bump
P3       DS    0H
         ENTRY @FORU002
@FORU002 DS    0H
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
         DC    AL1(25),AL3(7)
         LA    2,1
         LA    3,3
         S     9,=F'4'
         ST    3,0(,9)
         LR    15,2
         LR    14,3
         CR    2,3
         BC    2,L5
         LR    1,15
         A     1,=F'32768'
         CL    1,=F'65535'
         BC    13,L7
         L     15,152(,13)
         BALR  14,15
         DC    AL1(5),AL3(8)
L7       DS    0H
         LR    1,14
         A     1,=F'32768'
         CL    1,=F'65535'
         BC    13,L8
         L     15,152(,13)
         BALR  14,15
         DC    AL1(5),AL3(8)
L8       DS    0H
         L     1,=V(@FORU001)
         STH   15,0(,1)
L6       DS    0H
         L     1,=V(@FORU001)
         LH    2,0(,1)
         SLR   3,3
         ST    2,80(,13)
         ST    3,84(,13)
         L     15,=A(P7@OUTPT+0)
         LA    15,256(,15)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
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
L9       DS    0H
         L     1,=V(@FORU001)
         LH    15,0(,1)
         C     15,0(,9)
         BC    8,L5
         A     15,=F'1'
         STH   15,0(,1)
         BC    15,L6
L5       DS    0H
         LA    9,4(,9)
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
         ENTRY @FORU000
@FORU000 DS    0H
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
         DC    AL1(25),AL3(10)
         SLR   2,2
         L     1,=V(@FORU001)
         STH   2,0(,1)
B10      EQU   P2
L10      DS    0H
         LA    9,Q2-0(10)
         LA    9,3072(,10)
         LM    10,14,3052(10)
         BCR   15,14
Q2       EQU   2968
         LTORG
R2       EQU   *
         DROP  12,11
FORUNI#G CSECT
         ENTRY @FORU001
@FORU001 DS    0D
         DC    4XL1'00'
         END
* pasc370: 0 errors
