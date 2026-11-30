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
PASGLOB  CSECT
G3       DS    0D
         DS    4X
PASCODE  CSECT
PASGLOB  CSECT
G4       DS    0D
         DS    4X
PASCODE  CSECT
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
         LR    9,15
         LR    10,9
         S     10,144(,13)
         LA    9,Q1-0(10)
         SLR   2,2
         LA    3,6
         S     9,=F'4'
         ST    3,0(,9)
         LR    15,2
         LR    14,3
         CR    2,3
         BC    2,L5
         ST    15,432(,13)
L6       DS    0H
         L     2,432(,13)
         C     2,=F'1'
         BC    8,L8
         C     2,=F'3'
         BC    8,L8
         BC    15,L9
L8       DS    0H
PASDATA  CSECT
G10      DC    X'96848440'
PASCODE  CSECT
         LA    3,4
         L     15,=A(G10)
         ST    15,80(,13)
         LA    15,4
         ST    15,84(,13)
         ST    3,88(,13)
         LA    15,344(,13)
         ST    15,92(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRS)
         BALR  14,15
         BC    15,L7
L9       DS    0H
         C     2,=F'2'
         BC    8,L11
         BC    15,L12
L11      DS    0H
PASDATA  CSECT
G13      DC    X'A3A69640'
PASCODE  CSECT
         LA    3,4
         L     15,=A(G13)
         ST    15,80(,13)
         LA    15,4
         ST    15,84(,13)
         ST    3,88(,13)
         LA    15,344(,13)
         ST    15,92(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRS)
         BALR  14,15
         BC    15,L7
L12      DS    0H
PASDATA  CSECT
G14      DC    X'96A3888599'
PASCODE  CSECT
         LA    3,5
         L     15,=A(G14)
         ST    15,80(,13)
         LA    15,5
         ST    15,84(,13)
         ST    3,88(,13)
         LA    15,344(,13)
         ST    15,92(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRS)
         BALR  14,15
         L     3,432(,13)
         LA    4,1
         ST    3,80(,13)
         ST    4,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
         BALR  14,15
         LA    3,64
         LA    4,1
         ST    3,80(,13)
         ST    4,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRC)
         BALR  14,15
L7       DS    0H
         L     15,432(,13)
         C     15,0(,9)
         BC    8,L5
         A     15,=F'1'
         ST    15,432(,13)
         BC    15,L6
L5       DS    0H
         LA    9,4(,9)
         LA    15,344(,13)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
         LA    2,152
         C     2,=F'129'
         BC    8,L16
         BC    15,L17
L16      DS    0H
         LA    3,129
         LA    4,1
         ST    3,80(,13)
         ST    4,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRC)
         BALR  14,15
         LA    15,344(,13)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
         BC    15,L15
L17      DS    0H
PASDATA  CSECT
G18      DC    X'9596A34081'
PASCODE  CSECT
         LA    3,5
         L     15,=A(G18)
         ST    15,80(,13)
         LA    15,5
         ST    15,84(,13)
         ST    3,88(,13)
         LA    15,344(,13)
         ST    15,92(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRS)
         BALR  14,15
         LA    15,344(,13)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
L15      DS    0H
         LA    2,1
         LA    3,2
         S     9,=F'4'
         ST    3,0(,9)
         LR    15,2
         LR    14,3
         CR    2,3
         BC    2,L19
         ST    15,432(,13)
L20      DS    0H
         L     2,432(,13)
         L     3,432(,13)
         LA    4,10
         LR    1,3
         MR    0,4
         SLDA  0,32
         BC    14,L22
         L     15,152(,13)
         BALR  14,15
         DC    AL1(19),AL3(22)
L22      DS    0H
         LR    3,0
         C     3,=F'10'
         BC    8,L24
         BC    15,L25
L24      DS    0H
PASDATA  CSECT
G26      DC    X'A38595'
PASCODE  CSECT
         LA    4,3
         L     15,=A(G26)
         ST    15,80(,13)
         LA    15,3
         ST    15,84(,13)
         ST    4,88(,13)
         LA    15,344(,13)
         ST    15,92(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRS)
         BALR  14,15
         LA    15,344(,13)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
         BC    15,L23
L25      DS    0H
PASDATA  CSECT
G27      DC    X'9596A340A385957A40'
PASCODE  CSECT
         LA    4,9
         L     15,=A(G27)
         ST    15,80(,13)
         LA    15,9
         ST    15,84(,13)
         ST    4,88(,13)
         LA    15,344(,13)
         ST    15,92(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRS)
         BALR  14,15
         L     4,432(,13)
         LA    5,10
         LR    1,4
         MR    0,5
         SLDA  0,32
         BC    14,L28
         L     15,152(,13)
         BALR  14,15
         DC    AL1(19),AL3(24)
L28      DS    0H
         LR    4,0
         LA    5,1
         ST    4,80(,13)
         ST    5,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
         BALR  14,15
         LA    15,344(,13)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
L23      DS    0H
L21      DS    0H
         L     15,432(,13)
         C     15,0(,9)
         BC    8,L19
         A     15,=F'1'
         ST    15,432(,13)
         BC    15,L20
L19      DS    0H
         LA    9,4(,9)
         SLR   2,2
         ST    2,440(,13)
         LA    2,9
         C     2,=F'1'
         BC    8,L30
         BC    15,L31
L30      DS    0H
PASDATA  CSECT
G32      DC    X'969585'
PASCODE  CSECT
         LA    3,3
         L     15,=A(G32)
         ST    15,80(,13)
         LA    15,3
         ST    15,84(,13)
         ST    3,88(,13)
         LA    15,344(,13)
         ST    15,92(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRS)
         BALR  14,15
         LA    15,344(,13)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
         BC    15,L29
L31      DS    0H
B2       EQU   P1
L2       DS    0H
         LA    9,Q1-0(10)
         L     3,440(,13)
         A     3,=F'1'
         BC    14,L33
         L     15,152(,13)
         BALR  14,15
         DC    AL1(19),AL3(32)
L33      DS    0H
         ST    3,440(,13)
         L     3,440(,13)
         LA    4,3
         CR    3,4
         LA    3,1
         BC    4,*+6
         SLR   3,3
         LTR   3,3
         BC    8,L34
         BC    15,L2
L34      DS    0H
PASDATA  CSECT
G35      DC    X'93969697858440'
PASCODE  CSECT
         LA    3,7
         L     15,=A(G35)
         ST    15,80(,13)
         LA    15,7
         ST    15,84(,13)
         ST    3,88(,13)
         LA    15,344(,13)
         ST    15,92(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRS)
         BALR  14,15
         L     3,440(,13)
         LA    4,1
         ST    3,80(,13)
         ST    4,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
         BALR  14,15
         LA    15,344(,13)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
L29      DS    0H
         L     2,440(,13)
         C     2,=F'3'
         BC    8,L37
         BC    15,L38
L37      DS    0H
PASDATA  CSECT
G39      DC    X'A388998585'
PASCODE  CSECT
         LA    3,5
         L     15,=A(G39)
         ST    15,80(,13)
         LA    15,5
         ST    15,84(,13)
         ST    3,88(,13)
         LA    15,344(,13)
         ST    15,92(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRS)
         BALR  14,15
         LA    15,344(,13)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
         BC    15,L36
L38      DS    0H
         L     15,152(,13)
         BALR  14,15
         DC    AL1(1),AL3(37)
L36      DS    0H
         LA    1,80(,13)
         L     15,=V(P7@DONE)
         BALR  14,15
         L     13,4(,13)
         LM    14,12,12(13)
         SLR   15,15
         BCR   15,14
Q1       EQU   2968
         LTORG
R1       EQU   *
         DROP  12,11
PASDATA  CSECT
PASRTAB  DC    F'1'
         DC    A(P1,R1),AL1(16)
         DC    X'A3888540948189954097999687998194'
         DC    X'404040404040404040404040404040'
PASCODE  CSECT
PASLINE  CSECT
         DC    A(0)
PASGLOB  CSECT
GLOBSIZE EQU   *-PASGLOB
         END   P7@GO
* pasc370: 0 errors
