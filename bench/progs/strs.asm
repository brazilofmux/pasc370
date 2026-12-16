* pasc370: ISO 7185 Pascal for S/370
PASCODE  CSECT
         ENTRY P7@GO
PASGLOB  CSECT
CSAVE    DS    32D
         ENTRY P7@INPUT,P7@OUTPT
P7@INPUT DS    88X
P7@OUTPT DS    88X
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
         ST    15,88(,13)
         LA    15,344(,13)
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
K9       EQU   *
         LR    9,15
         LR    10,9
         S     10,144(,13)
         LA    9,Q1-0(10)
         LA    2,1
         LA    3,200
         S     9,=F'4'
         ST    3,0(,9)
         LR    15,2
         LR    14,3
         CR    2,3
         BC    2,L10
         L     1,=A(PASGLOB+4432)
         ST    15,0(,1)
L11      DS    0H
         L     1,=A(PASGLOB+4432)
         L     2,0(,1)
         BCTR  2,0
         CL    2,=F'200'
         BC    4,L12
         L     15,152(,13)
         BALR  14,15
         DC    AL1(4),AL3(8)
L12      DS    0H
         MH    2,=H'20'
         LA    1,432(,13)
         AR    2,1
         L     1,=A(PASGLOB+4432)
         L     3,0(,1)
         L     4,=F'7919'
         LR    1,3
         MR    0,4
         SLDA  0,32
         BC    14,L13
         L     15,152(,13)
         BALR  14,15
         DC    AL1(19),AL3(8)
L13      DS    0H
         LR    3,0
         LA    4,1000
         LTR   4,4
         BC    2,L14
         L     15,152(,13)
         BALR  14,15
         DC    AL1(2),AL3(8)
L14      DS    0H
         LR    0,3
         SRDA  0,32
         DR    0,4
         LTR   0,0
         BC    11,*+6
         AR    0,4
         LR    3,0
         ST    3,0(,2)
         L     1,=A(PASGLOB+4432)
         L     2,0(,1)
         BCTR  2,0
         CL    2,=F'200'
         BC    4,L15
         L     15,152(,13)
         BALR  14,15
         DC    AL1(4),AL3(9)
L15      DS    0H
         MH    2,=H'20'
         LA    1,432(,13)
         AR    2,1
         LA    14,4(,2)
         L     1,=A(G16)
         MVC   0(16,14),0(1)
         L     1,=A(PASGLOB+4432)
         L     15,0(,1)
         C     15,0(,9)
         BC    8,L10
         A     15,=F'1'
         ST    15,0(,1)
         BC    15,L11
L10      DS    0H
         LA    9,4(,9)
         LA    2,1
         LA    3,20
         S     9,=F'4'
         ST    3,0(,9)
         LR    15,2
         LR    14,3
         CR    2,3
         BC    2,L17
         L     1,=A(PASGLOB+4464)
         ST    15,0(,1)
L18      DS    0H
         LA    2,1
         LA    3,200
         S     9,=F'4'
         ST    3,0(,9)
         LR    15,2
         LR    14,3
         CR    2,3
         BC    2,L19
         L     1,=A(PASGLOB+4432)
         ST    15,0(,1)
L20      DS    0H
         L     1,=A(PASGLOB+4432)
         L     2,0(,1)
         BCTR  2,0
         CL    2,=F'200'
         BC    4,L21
         L     15,152(,13)
         BALR  14,15
         DC    AL1(4),AL3(12)
L21      DS    0H
         MH    2,=H'20'
         LA    1,432(,13)
         AR    2,1
         L     1,=A(PASGLOB+4432)
         L     3,0(,1)
         L     4,=F'7919'
         LR    1,3
         MR    0,4
         SLDA  0,32
         BC    14,L22
         L     15,152(,13)
         BALR  14,15
         DC    AL1(19),AL3(12)
L22      DS    0H
         LR    3,0
         LA    4,1000
         LTR   4,4
         BC    2,L23
         L     15,152(,13)
         BALR  14,15
         DC    AL1(2),AL3(12)
L23      DS    0H
         LR    0,3
         SRDA  0,32
         DR    0,4
         LTR   0,0
         BC    11,*+6
         AR    0,4
         LR    3,0
         ST    3,0(,2)
         L     1,=A(PASGLOB+4432)
         L     15,0(,1)
         C     15,0(,9)
         BC    8,L19
         A     15,=F'1'
         ST    15,0(,1)
         BC    15,L20
L19      DS    0H
         LA    9,4(,9)
         SLR   2,2
         L     1,=A(PASGLOB+4456)
         ST    2,0(,1)
         LA    2,1
         LA    3,199
         S     9,=F'4'
         ST    3,0(,9)
         LR    15,2
         LR    14,3
         CR    2,3
         BC    2,L24
         L     1,=A(PASGLOB+4432)
         ST    15,0(,1)
L25      DS    0H
         LA    2,200
         L     1,=A(PASGLOB+4432)
         L     3,0(,1)
         A     3,=F'1'
         BC    14,L26
         L     15,152(,13)
         BALR  14,15
         DC    AL1(19),AL3(15)
L26      DS    0H
         S     9,=F'4'
         ST    3,0(,9)
         LR    15,2
         LR    14,3
         CR    2,3
         BC    4,L27
         L     1,=A(PASGLOB+4440)
         ST    15,0(,1)
L28      DS    0H
         L     1,=A(PASGLOB+4440)
         L     2,0(,1)
         S     2,=F'1'
         BC    14,L29
         L     15,152(,13)
         BALR  14,15
         DC    AL1(19),AL3(16)
L29      DS    0H
         BCTR  2,0
         CL    2,=F'200'
         BC    4,L30
         L     15,152(,13)
         BALR  14,15
         DC    AL1(4),AL3(16)
L30      DS    0H
         MH    2,=H'20'
         LA    1,432(,13)
         AR    2,1
         L     2,0(,2)
         L     1,=A(PASGLOB+4440)
         L     3,0(,1)
         BCTR  3,0
         CL    3,=F'200'
         BC    4,L31
         L     15,152(,13)
         BALR  14,15
         DC    AL1(4),AL3(16)
L31      DS    0H
         MH    3,=H'20'
         LA    1,432(,13)
         AR    3,1
         L     3,0(,3)
         CR    2,3
         LA    2,1
         BC    2,*+6
         SLR   2,2
         LTR   2,2
         BC    8,L32
         L     1,=A(PASGLOB+4440)
         L     2,0(,1)
         S     2,=F'1'
         BC    14,L33
         L     15,152(,13)
         BALR  14,15
         DC    AL1(19),AL3(17)
L33      DS    0H
         BCTR  2,0
         CL    2,=F'200'
         BC    4,L34
         L     15,152(,13)
         BALR  14,15
         DC    AL1(4),AL3(17)
L34      DS    0H
         MH    2,=H'20'
         LA    1,432(,13)
         AR    2,1
         L     14,=A(PASGLOB+4472)
         LA    1,0(,2)
         MVC   0(20,14),0(1)
         L     1,=A(PASGLOB+4440)
         L     2,0(,1)
         S     2,=F'1'
         BC    14,L35
         L     15,152(,13)
         BALR  14,15
         DC    AL1(19),AL3(17)
L35      DS    0H
         BCTR  2,0
         CL    2,=F'200'
         BC    4,L36
         L     15,152(,13)
         BALR  14,15
         DC    AL1(4),AL3(17)
L36      DS    0H
         MH    2,=H'20'
         LA    1,432(,13)
         AR    2,1
         L     1,=A(PASGLOB+4440)
         L     3,0(,1)
         BCTR  3,0
         CL    3,=F'200'
         BC    4,L37
         L     15,152(,13)
         BALR  14,15
         DC    AL1(4),AL3(17)
L37      DS    0H
         MH    3,=H'20'
         LA    1,432(,13)
         AR    3,1
         LA    14,0(,2)
         LA    1,0(,3)
         MVC   0(20,14),0(1)
         L     1,=A(PASGLOB+4440)
         L     2,0(,1)
         BCTR  2,0
         CL    2,=F'200'
         BC    4,L38
         L     15,152(,13)
         BALR  14,15
         DC    AL1(4),AL3(17)
L38      DS    0H
         MH    2,=H'20'
         LA    1,432(,13)
         AR    2,1
         LA    14,0(,2)
         L     1,=A(PASGLOB+4472)
         MVC   0(20,14),0(1)
         L     1,=A(PASGLOB+4456)
         L     2,0(,1)
         A     2,=F'1'
         BC    14,L39
         L     15,152(,13)
         BALR  14,15
         DC    AL1(19),AL3(18)
L39      DS    0H
         L     1,=A(PASGLOB+4456)
         ST    2,0(,1)
L32      DS    0H
         L     1,=A(PASGLOB+4440)
         L     15,0(,1)
         C     15,0(,9)
         BC    8,L27
         BCTR  15,0
         ST    15,0(,1)
         BC    15,L28
L27      DS    0H
         LA    9,4(,9)
         L     1,=A(PASGLOB+4432)
         L     15,0(,1)
         C     15,0(,9)
         BC    8,L24
         A     15,=F'1'
         ST    15,0(,1)
         BC    15,L25
L24      DS    0H
         LA    9,4(,9)
         L     1,=A(PASGLOB+4464)
         L     15,0(,1)
         C     15,0(,9)
         BC    8,L17
         A     15,=F'1'
         ST    15,0(,1)
         BC    15,L18
L17      DS    0H
         LA    9,4(,9)
         LA    2,64
         LA    3,1
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRC)
         BALR  14,15
K40      EQU   *
         L     1,=A(PASGLOB+4456)
         L     2,0(,1)
         LA    3,1
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
         BALR  14,15
K41      EQU   *
         LA    2,7
         L     15,=A(G42)
         ST    15,80(,13)
         LA    15,7
         ST    15,84(,13)
         ST    2,88(,13)
         LA    15,344(,13)
         ST    15,92(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRS)
         BALR  14,15
K43      EQU   *
         L     2,432(,13)
         LA    3,1
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
         BALR  14,15
K44      EQU   *
         LA    2,64
         LA    3,1
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRC)
         BALR  14,15
K45      EQU   *
         L     1,=A(PASGLOB+4412)
         L     2,0(,1)
         LA    3,1
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
         BALR  14,15
K46      EQU   *
         LA    15,344(,13)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
K47      EQU   *
         LA    1,80(,13)
         L     15,=V(P7@DONE)
         BALR  14,15
K48      EQU   *
         L     13,4(,13)
         LM    14,12,12(13)
         SLR   15,15
         BCR   15,14
Q1       EQU   2968
         LTORG
R1       EQU   *
         DROP  12,11
PASLINE  CSECT
         DC    A(K9),F'5',A(K40),F'21',A(K41),F'21',A(K43),F'21'
         DC    A(K44),F'21',A(K45),F'21',A(K46),F'21',A(K47),F'21'
         DC    A(K48),F'22'
         DC    A(0)
PASDATA  CSECT
G16      DC    X'81828384858687888991929394959697'
G42      DC    X'40A2A68197A240'
PASRTAB  DC    F'1'
         DC    A(P1,R1),AL1(16)
         DC    X'A3888540948189954097999687998194'
         DC    X'404040404040404040404040404040'
PASGLOB  CSECT
G2       DS    0D
         DS    4000X
G3       DS    0D
         DS    4X
G4       DS    0D
         DS    4X
G5       DS    0D
         DS    4X
G6       DS    0D
         DS    4X
G7       DS    0D
         DS    4X
G8       DS    0D
         DS    20X
GLOBSIZE EQU   *-PASGLOB
         END   P7@GO
* pasc370: 0 errors
