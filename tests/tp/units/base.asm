* pasc370: ISO 7185 Pascal for S/370, segment BASE#C
BASE#C   CSECT
         EXTRN P7@INPUT,P7@OUTPT
* shout
P3       DS    0H
         ENTRY @BASE003
@BASE003 DS    0H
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
         DC    AL1(25),AL3(13)
         LA    15,2952(,10)
         ST    15,80(,13)
         LA    15,12
         ST    15,84(,13)
         L     15,3072(,10)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@SASG)
         BALR  14,15
         L     2,=V(@BASE002)
         LH    3,0(,2)
         A     3,=F'1'
         STH   3,0(,2)
         LA    15,2932(,10)
         ST    15,80(,13)
         LA    15,12
         ST    15,84(,13)
         LA    15,2952(,10)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@SASG)
         BALR  14,15
         LA    2,1
         IC    3,2932(,10)
         N     3,=F'255'
         S     9,=F'4'
         ST    3,0(,9)
         LR    15,2
         LR    14,3
         CR    2,3
         BC    2,L6
         LR    1,15
         A     1,=F'32768'
         CL    1,=F'65535'
         BC    13,L8
         L     15,152(,13)
         BALR  14,15
         DC    AL1(5),AL3(15)
L8       DS    0H
         LR    1,14
         A     1,=F'32768'
         CL    1,=F'65535'
         BC    13,L9
         L     15,152(,13)
         BALR  14,15
         DC    AL1(5),AL3(15)
L9       DS    0H
         STH   15,2948(,10)
L7       DS    0H
         LH    2,2948(,10)
         LA    1,2932(,10)
         AR    2,1
         LH    3,2948(,10)
         LA    1,2932(,10)
         AR    3,1
         IC    3,0(,3)
         N     3,=F'255'
         ST    3,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@UPC)
         BALR  14,15
         LR    3,15
         STC   3,0(,2)
L10      DS    0H
         LH    15,2948(,10)
         C     15,0(,9)
         BC    8,L6
         A     15,=F'1'
         STH   15,2948(,10)
         BC    15,L7
L6       DS    0H
         LA    9,4(,9)
         L     2,3076(,10)
         LA    15,0(,2)
         ST    15,80(,13)
         LA    15,12
         ST    15,84(,13)
         LA    15,2932(,10)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@SASG)
         BALR  14,15
B5       EQU   P3
L5       DS    0H
         LA    9,Q3-0(10)
         L     15,3040(,10)
         LA    9,3072(,10)
         LM    10,14,3052(10)
         BCR   15,14
Q3       EQU   2928
         LTORG
R3       EQU   *
         DROP  12,11
* which
P4       DS    0H
         ENTRY @BASE004
@BASE004 DS    0H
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
         DC    AL1(25),AL3(18)
         L     2,3072(,10)
         S     9,=F'256'
         LA    15,0(,9)
         ST    15,80(,13)
         L     15,=A(G12)
         ST    15,84(,13)
         LA    15,4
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
B11      EQU   P4
L11      DS    0H
         LA    9,Q4-0(10)
         L     15,3040(,10)
         LA    9,3072(,10)
         LM    10,14,3052(10)
         BCR   15,14
Q4       EQU   2968
         LTORG
R4       EQU   *
         DROP  12,11
* $init
P2       DS    0H
         ENTRY @BASE000
@BASE000 DS    0H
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
         SLR   2,2
         L     1,=V(@BASE002)
         STH   2,0(,1)
         LA    2,9
         L     15,=A(G14)
         ST    15,80(,13)
         LA    15,9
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
         LA    15,21
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@IOCHK)
         BALR  14,15
B13      EQU   P2
L13      DS    0H
         LA    9,Q2-0(10)
         LA    9,3072(,10)
         LM    10,14,3052(10)
         BCR   15,14
Q2       EQU   2968
         LTORG
R2       EQU   *
         DROP  12,11
BASE#D   CSECT
         ENTRY @BASE001
@BASE001 DS    0F
         DC    XL1'05'
         DC    XL1'88'
         DC    XL1'85'
         DC    XL1'93'
         DC    XL1'93'
         DC    XL1'96'
         DC    7XL1'00'
G12      DC    X'8281A28500'
G14      DC    X'8281A28540899589A300'
BASE#G   CSECT
         ENTRY @BASE002
@BASE002 DS    0D
         DC    4XL1'00'
         END
* pasc370: 0 errors
