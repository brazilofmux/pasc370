* pasc370: ISO 7185 Pascal for S/370
PASCODE  CSECT
         ENTRY P7@GO
PASGLOB  CSECT
CSAVE    DS    32D
         ENTRY P7@INPUT,P7@OUTPT
P7@INPUT DS    88X
P7@OUTPT DS    88X
         ENTRY P7@RSEED
P7@RSEED DS    8X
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
         LR    9,15
         LR    10,9
         S     10,144(,13)
         LA    9,Q1-0(10)
         LA    15,1
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@MODE)
         BALR  14,15
         L     2,=F'-2'
         LA    3,2
         S     9,=F'4'
         ST    3,0(,9)
         LR    15,2
         LR    14,3
         CR    2,3
         BC    2,L13
         LR    1,15
         A     1,=F'32768'
         CL    1,=F'65535'
         BC    13,L15
         L     15,152(,13)
         BALR  14,15
         DC    AL1(5),AL3(12)
L15      DS    0H
         LR    1,14
         A     1,=F'32768'
         CL    1,=F'65535'
         BC    13,L16
         L     15,152(,13)
         BALR  14,15
         DC    AL1(5),AL3(12)
L16      DS    0H
         STH   15,512(,13)
L14      DS    0H
         LH    2,512(,13)
         A     2,=F'2'
         SLL   2,1
         LA    1,440(,13)
         AR    2,1
         LH    3,512(,13)
         LA    4,10
         LR    1,3
         MR    0,4
         LR    3,1
         SLL   3,16
         SRA   3,16
         STH   3,0(,2)
L17      DS    0H
         LH    15,512(,13)
         C     15,0(,9)
         BC    8,L13
         A     15,=F'1'
         STH   15,512(,13)
         BC    15,L14
L13      DS    0H
         LA    9,4(,9)
         LA    2,129
         LA    3,133
         S     9,=F'4'
         ST    3,0(,9)
         LR    15,2
         LR    14,3
         CR    2,3
         BC    2,L18
         STC   15,536(,13)
L19      DS    0H
         IC    2,536(,13)
         N     2,=F'255'
         A     2,=F'-129'
         SLL   2,1
         LA    1,456(,13)
         AR    2,1
         IC    3,536(,13)
         N     3,=F'255'
         S     3,=F'129'
         STH   3,0(,2)
L20      DS    0H
         IC    15,536(,13)
         N     15,=F'255'
         C     15,0(,9)
         BC    8,L18
         A     15,=F'1'
         STC   15,536(,13)
         BC    15,L19
L18      DS    0H
         LA    9,4(,9)
         LA    2,153
         STC   2,472(,13)
         LA    2,135
         STC   2,473(,13)
         LA    2,130
         STC   2,474(,13)
         LA    2,1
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
         DC    AL1(5),AL3(16)
L23      DS    0H
         LR    1,14
         A     1,=F'32768'
         CL    1,=F'65535'
         BC    13,L24
         L     15,152(,13)
         BALR  14,15
         DC    AL1(5),AL3(16)
L24      DS    0H
         STH   15,512(,13)
L22      DS    0H
         L     2,=F'-1'
         LA    3,1
         S     9,=F'4'
         ST    3,0(,9)
         LR    15,2
         LR    14,3
         CR    2,3
         BC    2,L26
         LR    1,15
         A     1,=F'32768'
         CL    1,=F'65535'
         BC    13,L28
         L     15,152(,13)
         BALR  14,15
         DC    AL1(5),AL3(16)
L28      DS    0H
         LR    1,14
         A     1,=F'32768'
         CL    1,=F'65535'
         BC    13,L29
         L     15,152(,13)
         BALR  14,15
         DC    AL1(5),AL3(16)
L29      DS    0H
         STH   15,520(,13)
L27      DS    0H
         LH    2,512(,13)
         BCTR  2,0
         MH    2,=H'6'
         LA    1,480(,13)
         AR    2,1
         LH    3,520(,13)
         A     3,=F'1'
         SLL   3,1
         AR    2,3
         LH    3,512(,13)
         LA    4,10
         LR    1,3
         MR    0,4
         LR    3,1
         SLL   3,16
         SRA   3,16
         LH    4,520(,13)
         AR    3,4
         SLL   3,16
         SRA   3,16
         STH   3,0(,2)
L30      DS    0H
         LH    15,520(,13)
         C     15,0(,9)
         BC    8,L26
         A     15,=F'1'
         STH   15,520(,13)
         BC    15,L27
L26      DS    0H
         LA    9,4(,9)
L25      DS    0H
         LH    15,512(,13)
         C     15,0(,9)
         BC    8,L21
         A     15,=F'1'
         STH   15,512(,13)
         BC    15,L22
L21      DS    0H
         LA    9,4(,9)
         LA    2,5
         LA    3,9
         S     9,=F'4'
         ST    3,0(,9)
         LR    15,2
         LR    14,3
         CR    2,3
         BC    2,L31
         LR    1,15
         A     1,=F'32768'
         CL    1,=F'65535'
         BC    13,L33
         L     15,152(,13)
         BALR  14,15
         DC    AL1(5),AL3(17)
L33      DS    0H
         LR    1,14
         A     1,=F'32768'
         CL    1,=F'65535'
         BC    13,L34
         L     15,152(,13)
         BALR  14,15
         DC    AL1(5),AL3(17)
L34      DS    0H
         STH   15,512(,13)
L32      DS    0H
         LH    2,512(,13)
         A     2,=F'-5'
         LA    1,504(,13)
         AR    2,1
         LH    3,512(,13)
         LA    4,165
         AR    4,3
         LR    3,4
         SLL   3,16
         SRA   3,16
         S     3,=F'5'
         SLL   3,16
         SRA   3,16
         N     3,=F'255'
         STC   3,0(,2)
L35      DS    0H
         LH    15,512(,13)
         C     15,0(,9)
         BC    8,L31
         A     15,=F'1'
         STH   15,512(,13)
         BC    15,L32
L31      DS    0H
         LA    9,4(,9)
         SLR   2,2
         STH   2,528(,13)
         L     2,=F'-2'
         LA    3,2
         S     9,=F'4'
         ST    3,0(,9)
         LR    15,2
         LR    14,3
         CR    2,3
         BC    2,L36
         LR    1,15
         A     1,=F'32768'
         CL    1,=F'65535'
         BC    13,L38
         L     15,152(,13)
         BALR  14,15
         DC    AL1(5),AL3(19)
L38      DS    0H
         LR    1,14
         A     1,=F'32768'
         CL    1,=F'65535'
         BC    13,L39
         L     15,152(,13)
         BALR  14,15
         DC    AL1(5),AL3(19)
L39      DS    0H
         STH   15,512(,13)
L37      DS    0H
         LH    2,528(,13)
         LH    3,512(,13)
         A     3,=F'2'
         SLL   3,1
         LA    1,440(,13)
         AR    3,1
         LH    3,0(,3)
         LH    4,512(,13)
         A     4,=F'3'
         SLL   4,16
         SRA   4,16
         LR    1,3
         MR    0,4
         LR    3,1
         SLL   3,16
         SRA   3,16
         AR    2,3
         SLL   2,16
         SRA   2,16
         STH   2,528(,13)
L40      DS    0H
         LH    15,512(,13)
         C     15,0(,9)
         BC    8,L36
         A     15,=F'1'
         STH   15,512(,13)
         BC    15,L37
L36      DS    0H
         LA    9,4(,9)
         LH    2,528(,13)
         SLR   3,3
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
         BALR  14,15
         LA    2,64
         LA    3,1
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRC)
         BALR  14,15
         LH    2,440(,13)
         SLR   3,3
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
         BALR  14,15
         LA    2,64
         LA    3,1
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRC)
         BALR  14,15
         LH    2,448(,13)
         SLR   3,3
         ST    2,80(,13)
         ST    3,84(,13)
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
         LA    15,20
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@IOCHK)
         BALR  14,15
         LA    2,129
         LA    3,133
         S     9,=F'4'
         ST    3,0(,9)
         LR    15,2
         LR    14,3
         CR    2,3
         BC    2,L41
         STC   15,536(,13)
L42      DS    0H
         IC    2,536(,13)
         N     2,=F'255'
         A     2,=F'-129'
         SLL   2,1
         LA    1,456(,13)
         AR    2,1
         LH    2,0(,2)
         SLR   3,3
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
         BALR  14,15
         LA    15,21
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@IOCHK)
         BALR  14,15
L43      DS    0H
         IC    15,536(,13)
         N     15,=F'255'
         C     15,0(,9)
         BC    8,L41
         A     15,=F'1'
         STC   15,536(,13)
         BC    15,L42
L41      DS    0H
         LA    9,4(,9)
         LA    15,344(,13)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
         LA    15,22
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@IOCHK)
         BALR  14,15
         SLR   2,2
         LA    3,2
         S     9,=F'4'
         ST    3,0(,9)
         LR    15,2
         LR    14,3
         CR    2,3
         BC    2,L44
         STC   15,544(,13)
L45      DS    0H
         IC    2,544(,13)
         N     2,=F'255'
         LA    1,472(,13)
         AR    2,1
         IC    2,0(,2)
         N     2,=F'255'
         LA    3,1
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRC)
         BALR  14,15
         LA    15,23
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@IOCHK)
         BALR  14,15
L46      DS    0H
         IC    15,544(,13)
         N     15,=F'255'
         C     15,0(,9)
         BC    8,L44
         A     15,=F'1'
         STC   15,544(,13)
         BC    15,L45
L44      DS    0H
         LA    9,4(,9)
         LA    15,344(,13)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
         LA    15,24
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@IOCHK)
         BALR  14,15
         LA    2,1
         LA    3,3
         S     9,=F'4'
         ST    3,0(,9)
         LR    15,2
         LR    14,3
         CR    2,3
         BC    2,L47
         LR    1,15
         A     1,=F'32768'
         CL    1,=F'65535'
         BC    13,L49
         L     15,152(,13)
         BALR  14,15
         DC    AL1(5),AL3(25)
L49      DS    0H
         LR    1,14
         A     1,=F'32768'
         CL    1,=F'65535'
         BC    13,L50
         L     15,152(,13)
         BALR  14,15
         DC    AL1(5),AL3(25)
L50      DS    0H
         STH   15,512(,13)
L48      DS    0H
         L     2,=F'-1'
         LA    3,1
         S     9,=F'4'
         ST    3,0(,9)
         LR    15,2
         LR    14,3
         CR    2,3
         BC    2,L52
         LR    1,15
         A     1,=F'32768'
         CL    1,=F'65535'
         BC    13,L54
         L     15,152(,13)
         BALR  14,15
         DC    AL1(5),AL3(26)
L54      DS    0H
         LR    1,14
         A     1,=F'32768'
         CL    1,=F'65535'
         BC    13,L55
         L     15,152(,13)
         BALR  14,15
         DC    AL1(5),AL3(26)
L55      DS    0H
         STH   15,520(,13)
L53      DS    0H
         LH    2,512(,13)
         BCTR  2,0
         MH    2,=H'6'
         LA    1,480(,13)
         AR    2,1
         LH    3,520(,13)
         A     3,=F'1'
         SLL   3,1
         AR    2,3
         LH    2,0(,2)
         LA    3,4
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRI)
         BALR  14,15
         LA    15,26
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@IOCHK)
         BALR  14,15
L56      DS    0H
         LH    15,520(,13)
         C     15,0(,9)
         BC    8,L52
         A     15,=F'1'
         STH   15,520(,13)
         BC    15,L53
L52      DS    0H
         LA    9,4(,9)
         LA    15,344(,13)
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@WLN)
         BALR  14,15
         LA    15,28
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@IOCHK)
         BALR  14,15
L51      DS    0H
         LH    15,512(,13)
         C     15,0(,9)
         BC    8,L47
         A     15,=F'1'
         STH   15,512(,13)
         BC    15,L48
L47      DS    0H
         LA    9,4(,9)
         LA    2,9
         LA    3,5
         S     9,=F'4'
         ST    3,0(,9)
         LR    15,2
         LR    14,3
         CR    2,3
         BC    4,L57
         LR    1,15
         A     1,=F'32768'
         CL    1,=F'65535'
         BC    13,L59
         L     15,152(,13)
         BALR  14,15
         DC    AL1(5),AL3(29)
L59      DS    0H
         LR    1,14
         A     1,=F'32768'
         CL    1,=F'65535'
         BC    13,L60
         L     15,152(,13)
         BALR  14,15
         DC    AL1(5),AL3(29)
L60      DS    0H
         STH   15,512(,13)
L58      DS    0H
         LH    2,512(,13)
         A     2,=F'-5'
         LA    1,504(,13)
         AR    2,1
         IC    2,0(,2)
         N     2,=F'255'
         LA    3,1
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRC)
         BALR  14,15
         LA    15,29
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@IOCHK)
         BALR  14,15
L61      DS    0H
         LH    15,512(,13)
         C     15,0(,9)
         BC    8,L57
         BCTR  15,0
         STH   15,512(,13)
         BC    15,L58
L57      DS    0H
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
         IC    2,504(,13)
         N     2,=F'255'
         LA    3,1
         ST    2,80(,13)
         ST    3,84(,13)
         LA    15,344(,13)
         ST    15,88(,13)
         LA    1,80(,13)
         L     15,=V(P7@WRC)
         BALR  14,15
         IC    2,508(,13)
         N     2,=F'255'
         LA    3,1
         ST    2,80(,13)
         ST    3,84(,13)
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
         LA    15,31
         ST    15,80(,13)
         LA    1,80(,13)
         L     15,=V(P7@IOCHK)
         BALR  14,15
B12      EQU   P1
L12      DS    0H
         LA    9,Q1-0(10)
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
PASLINE  CSECT
         DC    A(0)
PASDATA  CSECT
PASRTAB  DC    F'1'
         DC    A(P1,R1),AL1(16)
         DC    X'A3888540948189954097999687998194'
         DC    X'404040404040404040404040404040'
PASGLOB  CSECT
G2       DS    0D
         DS    12X
G3       DS    0D
         DS    12X
G4       DS    0D
         DS    4X
G5       DS    0D
         DS    20X
G6       DS    0D
         DS    8X
G7       DS    0D
         DS    4X
G8       DS    0D
         DS    4X
G9       DS    0D
         DS    4X
G10      DS    0D
         DS    4X
G11      DS    0D
         DS    4X
GLOBSIZE EQU   *-PASGLOB
         END   P7@GO
* pasc370: 0 errors
