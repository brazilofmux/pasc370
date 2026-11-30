* pasc370: ISO 7185 Pascal for S/370, segment MIDDLE#C
MIDDLE#C CSECT
         EXTRN P7@INPUT,P7@OUTPT
         EXTRN P7@RSEED
* remember
P9       DS    0H
         ENTRY @MIDD002
@MIDD002 DS    0H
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
         DC    AL1(25),AL3(12)
         LA    15,2952(,10)
         ST    15,80(,13)
         LA    15,12
         ST    15,84(,13)
         L     15,3076(,10)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@SASG)
         BALR  14,15
         L     2,=V(@MIDD001)
         IC    3,3075(,10)
         N     3,=F'255'
         STC   3,0(,2)
         L     2,=V(@MIDD001)
         S     9,=F'256'
         S     9,=F'4'
         ST    2,0(,9)
         LA    2,2952(,10)
         LA    3,4(,9)
         S     9,=F'8'
         ST    2,0(,9)
         ST    3,4(,9)
         L     1,3048(,10)
         LR    0,1
         L     15,=V(@BASE003)
         BALR  14,15
         LA    9,8(,9)
         L     2,0(,9)
         LA    9,4(,9)
         LA    15,1(,2)
         ST    15,80(,13)
         LA    15,12
         ST    15,84(,13)
         LA    15,0(,9)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@SASG)
         BALR  14,15
         LA    9,256(,9)
         L     1,3048(,10)
         LR    0,1
         L     15,=V(@HELP002)
         BALR  14,15
B12      EQU   P9
L12      DS    0H
         LA    9,Q9-0(10)
         LA    9,3072(,10)
         LM    10,14,3052(10)
         BCR   15,14
Q9       EQU   2952
         LTORG
R9       EQU   *
         DROP  12,11
* which
P10      DS    0H
         ENTRY @MIDD003
@MIDD003 DS    0H
         LR    1,10
         LR    10,9
         S     10,144(,13)
         STM   11,14,3056(10)
         ST    1,3052(,10)
         ST    0,3048(,10)
         LR    12,15
         LA    11,2048(,12)
         LA    11,2048(,11)
         USING P10,12,11
         LA    9,Q10-0(10)
         CL    9,148(,13)
         BC    10,*+14
         L     15,152(,13)
         BALR  14,15
         DC    AL1(25),AL3(15)
         L     2,3072(,10)
         S     9,=F'256'
         LA    15,0(,9)
         ST    15,80(,13)
         L     15,=A(G14)
         ST    15,84(,13)
         LA    15,6
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@SARR)
         BALR  14,15
         LA    15,0(,2)
         ST    15,80(,13)
         LA    15,12
         ST    15,84(,13)
         LA    15,0(,9)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@SASG)
         BALR  14,15
         LA    9,256(,9)
B13      EQU   P10
L13      DS    0H
         LA    9,Q10-0(10)
         L     15,3040(,10)
         LA    9,3072(,10)
         LM    10,14,3052(10)
         BCR   15,14
Q10      EQU   2968
         LTORG
R10      EQU   *
         DROP  12,11
* describe
P11      DS    0H
         ENTRY @MIDD004
@MIDD004 DS    0H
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
         DC    AL1(25),AL3(17)
         L     2,3072(,10)
         L     3,=V(@MIDD001)
         LA    4,97
         S     9,=F'256'
         LA    0,1
         STC   0,0(,9)
         STC   4,1(,9)
         S     9,=F'256'
         LA    15,0(,9)
         ST    15,80(,13)
         LA    15,1(,3)
         ST    15,84(,13)
         LA    15,256(,9)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@SCAT)
         BALR  14,15
         L     3,=V(@MIDD001)
         IC    3,0(,3)
         N     3,=F'255'
         LA    4,240
         AR    4,3
         LR    3,4
         N     3,=F'255'
         S     9,=F'256'
         LA    0,1
         STC   0,0(,9)
         STC   3,1(,9)
         LA    15,256(,9)
         ST    15,80(,13)
         LA    15,256(,9)
         ST    15,84(,13)
         LA    15,0(,9)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@SCAT)
         BALR  14,15
         LA    3,97
         S     9,=F'256'
         LA    0,1
         STC   0,0(,9)
         STC   3,1(,9)
         LA    15,512(,9)
         ST    15,80(,13)
         LA    15,512(,9)
         ST    15,84(,13)
         LA    15,0(,9)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@SCAT)
         BALR  14,15
         LA    15,512(,9)
         ST    15,80(,13)
         LA    15,512(,9)
         ST    15,84(,13)
         L     15,=V(@BASE001)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@SCAT)
         BALR  14,15
         LA    15,0(,2)
         ST    15,80(,13)
         LA    15,12
         ST    15,84(,13)
         LA    15,512(,9)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@SASG)
         BALR  14,15
         LA    9,1024(,9)
B15      EQU   P11
L15      DS    0H
         LA    9,Q11-0(10)
         L     15,3040(,10)
         LA    9,3072(,10)
         LM    10,14,3052(10)
         BCR   15,14
Q11      EQU   2968
         LTORG
R11      EQU   *
         DROP  12,11
* $init
P8       DS    0H
         ENTRY @MIDD000
@MIDD000 DS    0H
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
         DC    AL1(25),AL3(21)
         LA    9,3072(,10)
         LM    10,14,3052(10)
         BCR   15,14
Q8       EQU   2968
         LTORG
R8       EQU   *
         DROP  12,11
MIDDLE#D CSECT
G14      DC    X'948984849385'
MIDDLE#G CSECT
         ENTRY @MIDD001
@MIDD001 DS    0D
         DC    16XL1'00'
         END
* pasc370: 0 errors
