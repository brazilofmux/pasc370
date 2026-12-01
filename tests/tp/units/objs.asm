* pasc370: ISO 7185 Pascal for S/370, segment OBJS#C
OBJS#C   CSECT
         EXTRN P7@INPUT,P7@OUTPT
* a.init
P3       DS    0H
         ENTRY @OBJS001
@OBJS001 DS    0H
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
         DC    AL1(25),AL3(20)
         LA    15,1
         ST    15,3040(,10)
         L     2,3072(,10)
         LH    3,3078(,10)
         STH   3,0(,2)
B11      EQU   P3
L11      DS    0H
         LA    9,Q3-0(10)
         L     15,3040(,10)
         LA    9,3072(,10)
         LM    10,14,3052(10)
         BCR   15,14
Q3       EQU   2968
         LTORG
R3       EQU   *
         DROP  12,11
* a.show
P4       DS    0H
         ENTRY @OBJS002
@OBJS002 DS    0H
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
         DC    AL1(25),AL3(21)
         LA    2,2
         L     15,=A(G13)
         ST    15,80(,13)
         LA    15,2
         ST    15,84(,13)
         ST    2,88(,13)
         L     15,=A(P7@OUTPT+0)
         LA    15,256(,15)
         ST    15,92(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRS)
         BALR  14,15
         L     2,3072(,10)
         LH    2,0(,2)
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
B12      EQU   P4
L12      DS    0H
         LA    9,Q4-0(10)
         LA    9,3072(,10)
         LM    10,14,3052(10)
         BCR   15,14
Q4       EQU   2968
         LTORG
R4       EQU   *
         DROP  12,11
* a.dec
P5       DS    0H
         ENTRY @OBJS003
@OBJS003 DS    0H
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
         DC    AL1(25),AL3(22)
         L     2,3072(,10)
         L     3,3072(,10)
         LH    3,0(,3)
         S     3,=F'1'
         SLL   3,16
         SRA   3,16
         STH   3,0(,2)
B14      EQU   P5
L14      DS    0H
         LA    9,Q5-0(10)
         LA    9,3072(,10)
         LM    10,14,3052(10)
         BCR   15,14
Q5       EQU   2968
         LTORG
R5       EQU   *
         DROP  12,11
* b.dec
P7       DS    0H
         ENTRY @OBJS005
@OBJS005 DS    0H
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
         DC    AL1(25),AL3(23)
         L     2,3072(,10)
         LH    2,0(,2)
         L     3,3072(,10)
         LH    3,6(,3)
         CR    2,3
         LA    2,1
         BC    2,*+6
         SLR   2,2
         LTR   2,2
         BC    8,L16
         L     2,3072(,10)
         S     9,=F'8'
         ST    2,0(,9)
         L     2,0(,9)
         S     9,=F'4'
         ST    2,0(,9)
         L     1,3048(,10)
         LR    0,1
         L     15,=A(P5)
         BALR  14,15
         LA    9,4(,9)
         LA    9,8(,9)
L16      DS    0H
B15      EQU   P7
L15      DS    0H
         LA    9,Q7-0(10)
         LA    9,3072(,10)
         LM    10,14,3052(10)
         BCR   15,14
Q7       EQU   2968
         LTORG
R7       EQU   *
         DROP  12,11
* c.show
P9       DS    0H
         ENTRY @OBJS007
@OBJS007 DS    0H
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
         DC    AL1(25),AL3(24)
         LA    2,2
         L     15,=A(G18)
         ST    15,80(,13)
         LA    15,2
         ST    15,84(,13)
         ST    2,88(,13)
         L     15,=A(P7@OUTPT+0)
         LA    15,256(,15)
         ST    15,92(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRS)
         BALR  14,15
         L     2,3072(,10)
         LH    2,0(,2)
         SLR   3,3
         ST    2,80(,13)
         ST    3,84(,13)
         L     15,=A(P7@OUTPT+0)
         LA    15,256(,15)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
         BALR  14,15
         LA    2,64
         LA    3,1
         ST    2,80(,13)
         ST    3,84(,13)
         L     15,=A(P7@OUTPT+0)
         LA    15,256(,15)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRC)
         BALR  14,15
         L     2,3072(,10)
         LH    2,8(,2)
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
         L     15,=V(P7@WLN)
         BALR  14,15
         L     15,=A(P7@OUTPT+0)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@TEND)
         BALR  14,15
         LA    15,24
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@IOCHK)
         BALR  14,15
B17      EQU   P9
L17      DS    0H
         LA    9,Q9-0(10)
         LA    9,3072(,10)
         LM    10,14,3052(10)
         BCR   15,14
Q9       EQU   2968
         LTORG
R9       EQU   *
         DROP  12,11
* $init
P2       DS    0H
         ENTRY @OBJS000
@OBJS000 DS    0H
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
         DC    AL1(25),AL3(25)
         LA    9,3072(,10)
         LM    10,14,3052(10)
         BCR   15,14
Q2       EQU   2968
         LTORG
R2       EQU   *
         DROP  12,11
OBJS#D   CSECT
         ENTRY @OBJS004
@OBJS004 DS    0F
         DC    F'6',F'-6'
         DC    A(P4)
         ENTRY @OBJS006
@OBJS006 DS    0F
         DC    F'8',F'-8'
         DC    A(P4)
         ENTRY @OBJS008
@OBJS008 DS    0F
         DC    F'10',F'-10'
         DC    A(P9)
G13      DC    X'C14000'
G18      DC    X'C34000'
         END
* pasc370: 0 errors
