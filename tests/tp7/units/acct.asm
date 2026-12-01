* pasc370: ISO 7185 Pascal for S/370, segment ACCT#C
ACCT#C   CSECT
         EXTRN P7@INPUT,P7@OUTPT
* account.init
P3       DS    0H
         ENTRY @ACCT001
@ACCT001 DS    0H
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
         DC    AL1(25),AL3(18)
         LA    15,1
         ST    15,3040(,10)
         L     2,3072(,10)
         L     3,3076(,10)
         ST    3,4(,2)
         L     2,3072(,10)
         SLR   3,3
         STH   3,8(,2)
         L     2,3072(,10)
         S     9,=F'256'
         LA    15,0(,9)
         ST    15,80(,13)
         L     15,=A(G8)
         ST    15,84(,13)
         LA    15,6
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@SARR)
         BALR  14,15
         LA    15,10(,2)
         ST    15,80(,13)
         LA    15,10
         ST    15,84(,13)
         LA    15,0(,9)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@SASG)
         BALR  14,15
         LA    9,256(,9)
B7       EQU   P3
L7       DS    0H
         LA    9,Q3-0(10)
         L     15,3040(,10)
         LA    9,3072(,10)
         LM    10,14,3052(10)
         BCR   15,14
Q3       EQU   2968
         LTORG
R3       EQU   *
         DROP  12,11
* account.deposit
P4       DS    0H
         ENTRY @ACCT002
@ACCT002 DS    0H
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
         DC    AL1(25),AL3(24)
         L     2,3072(,10)
         L     3,3072(,10)
         L     3,4(,3)
         L     4,3076(,10)
         AR    3,4
         ST    3,4(,2)
         L     2,3072(,10)
         LA    2,8(,2)
         LH    3,0(,2)
         A     3,=F'1'
         STH   3,0(,2)
B9       EQU   P4
L9       DS    0H
         LA    9,Q4-0(10)
         LA    9,3072(,10)
         LM    10,14,3052(10)
         BCR   15,14
Q4       EQU   2968
         LTORG
R4       EQU   *
         DROP  12,11
* account.balance
P5       DS    0H
         ENTRY @ACCT003
@ACCT003 DS    0H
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
         DC    AL1(25),AL3(29)
         L     2,3072(,10)
         L     2,4(,2)
         LA    3,1000
         LR    1,2
         MR    0,3
         LR    2,1
         L     3,3072(,10)
         LH    3,8(,3)
         AR    2,3
         ST    2,3040(,10)
B10      EQU   P5
L10      DS    0H
         LA    9,Q5-0(10)
         L     15,3040(,10)
         LA    9,3072(,10)
         LM    10,14,3052(10)
         BCR   15,14
Q5       EQU   2968
         LTORG
R5       EQU   *
         DROP  12,11
* $init
P2       DS    0H
         ENTRY @ACCT000
@ACCT000 DS    0H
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
         DC    AL1(25),AL3(32)
         LA    9,3072(,10)
         LM    10,14,3052(10)
         BCR   15,14
Q2       EQU   2968
         LTORG
R2       EQU   *
         DROP  12,11
ACCT#D   CSECT
         ENTRY @ACCT004
@ACCT004 DS    0F
         DC    F'21',F'-21'
G8       DC    X'9596829684A800'
         END
* pasc370: 0 errors
