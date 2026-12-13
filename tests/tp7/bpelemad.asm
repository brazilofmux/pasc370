* pasc370: ISO 7185 Pascal for S/370
PASCODE  CSECT
         ENTRY P7@GO
PASGLOB  CSECT
CSAVE    DS    32D
         ENTRY P7@INPUT,P7@OUTPT
P7@INPUT DS    344X
P7@OUTPT DS    344X
PASLINE  CSECT
PASLTAB  DS    0F
PASCODE  CSECT
P7@GO    DS    0H
         USING *,15
         L     15,=V(@@CRT0)
         BR    15
         LTORG
         DROP  15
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
         LA    15,256(,15)
         ST    15,88(,13)
         LA    15,600(,13)
         LA    15,256(,15)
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
K8       EQU   *
         LR    9,15
         LR    10,9
         S     10,144(,13)
         LA    9,Q1-0(10)
         LA    15,1
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@MODE)
         BALR  14,15
K9       EQU   *
         LA    2,1
         LA    3,5
         S     9,=F'4'
         ST    3,0(,9)
         LR    15,2
         LR    14,3
         CR    2,3
         BC    2,L11
         LR    1,15
         A     1,=F'32768'
         CL    1,=F'65535'
         BC    13,L13
         L     15,152(,13)
         BALR  14,15
         DC    AL1(5),AL3(9)
L13      DS    0H
         LR    1,14
         A     1,=F'32768'
         CL    1,=F'65535'
         BC    13,L14
         L     15,152(,13)
         BALR  14,15
         DC    AL1(5),AL3(9)
L14      DS    0H
         STH   15,984(,13)
L12      DS    0H
         LH    2,984(,13)
         BCTR  2,0
         SLL   2,1
         LA    1,944(,13)
         AR    2,1
         LH    3,984(,13)
         LA    4,10
         LR    1,3
         MR    0,4
         LR    3,1
         SLL   3,16
         SRA   3,16
         STH   3,0(,2)
L15      DS    0H
         LH    15,984(,13)
         C     15,0(,9)
         BC    8,L11
         A     15,=F'1'
         STH   15,984(,13)
         BC    15,L12
L11      DS    0H
         LA    9,4(,9)
         SLR   2,2
         LA    3,2
         S     9,=F'4'
         ST    3,0(,9)
         LR    15,2
         LR    14,3
         CR    2,3
         BC    2,L16
         LR    1,15
         A     1,=F'32768'
         CL    1,=F'65535'
         BC    13,L18
         L     15,152(,13)
         BALR  14,15
         DC    AL1(5),AL3(10)
L18      DS    0H
         LR    1,14
         A     1,=F'32768'
         CL    1,=F'65535'
         BC    13,L19
         L     15,152(,13)
         BALR  14,15
         DC    AL1(5),AL3(10)
L19      DS    0H
         STH   15,984(,13)
L17      DS    0H
         SLR   2,2
         LA    3,3
         S     9,=F'4'
         ST    3,0(,9)
         LR    15,2
         LR    14,3
         CR    2,3
         BC    2,L21
         LR    1,15
         A     1,=F'32768'
         CL    1,=F'65535'
         BC    13,L23
         L     15,152(,13)
         BALR  14,15
         DC    AL1(5),AL3(10)
L23      DS    0H
         LR    1,14
         A     1,=F'32768'
         CL    1,=F'65535'
         BC    13,L24
         L     15,152(,13)
         BALR  14,15
         DC    AL1(5),AL3(10)
L24      DS    0H
         STH   15,992(,13)
L22      DS    0H
         LH    2,984(,13)
         SLL   2,3
         LA    1,960(,13)
         AR    2,1
         LH    3,992(,13)
         SLL   3,1
         AR    2,3
         LH    3,984(,13)
         LA    4,10
         LR    1,3
         MR    0,4
         LR    3,1
         SLL   3,16
         SRA   3,16
         LH    4,992(,13)
         AR    3,4
         SLL   3,16
         SRA   3,16
         STH   3,0(,2)
L25      DS    0H
         LH    15,992(,13)
         C     15,0(,9)
         BC    8,L21
         A     15,=F'1'
         STH   15,992(,13)
         BC    15,L22
L21      DS    0H
         LA    9,4(,9)
L20      DS    0H
         LH    15,984(,13)
         C     15,0(,9)
         BC    8,L16
         A     15,=F'1'
         STH   15,984(,13)
         BC    15,L17
L16      DS    0H
         LA    9,4(,9)
         L     2,=A(G4)
         IC    2,0(,2)
         N     2,=F'255'
         SLR   3,3
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
         BALR  14,15
K26      EQU   *
         LA    2,64
         LA    3,1
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRC)
         BALR  14,15
K27      EQU   *
         L     2,=A(G4)
         L     2,1(,2)
         LTR   2,2
         BC    7,L28
         L     15,152(,13)
         BALR  14,15
         DC    AL1(6),AL3(11)
L28      DS    0H
         LH    2,0(,2)
         SLR   3,3
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
         BALR  14,15
K29      EQU   *
         LA    2,64
         LA    3,1
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRC)
         BALR  14,15
K30      EQU   *
         L     1,=A(G5)
         L     2,0(,1)
         LTR   2,2
         BC    7,L31
         L     15,152(,13)
         BALR  14,15
         DC    AL1(6),AL3(11)
L31      DS    0H
         LH    2,0(,2)
         SLR   3,3
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
         BALR  14,15
K32      EQU   *
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
K33      EQU   *
         LA    15,600(,13)
         LA    15,256(,15)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@TEND)
         BALR  14,15
K34      EQU   *
         LA    15,12
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@IOCHK)
         BALR  14,15
K35      EQU   *
B10      EQU   P1
L10      DS    0H
         LA    9,Q1-0(10)
         LA    1,80(,13)
         L     15,=V(P7@DONE)
         BALR  14,15
K36      EQU   *
         L     13,4(,13)
         LM    14,12,12(13)
         SLR   15,15
         BCR   15,14
Q1       EQU   2968
         LTORG
R1       EQU   *
         DROP  12,11
PASLINE  CSECT
         DC    A(K8),F'7',A(K9),F'7',A(K26),F'11',A(K27),F'11'
         DC    A(K29),F'11',A(K30),F'11',A(K32),F'11',A(K33),F'11'
         DC    A(K34),F'11',A(K35),F'11',A(K36),F'12'
         DC    A(0)
PASDATA  CSECT
G4       DS    0F
         DC    XL1'04'
         DC    AL4(PASGLOB+944+2)
G5       DS    0F
         DC    AL4(PASGLOB+960+12)
PASRTAB  DC    F'1'
         DC    A(P1,R1),AL1(16)
         DC    X'A3888540948189954097999687998194'
         DC    X'404040404040404040404040404040'
PASGLOB  CSECT
G2       DS    0D
         DS    12X
G3       DS    0D
         DS    24X
G6       DS    0D
         DS    4X
G7       DS    0D
         DS    4X
GLOBSIZE EQU   *-PASGLOB
         END   P7@GO
* pasc370: 0 errors
