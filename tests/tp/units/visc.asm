* pasc370: ISO 7185 Pascal for S/370, segment VISC#C
VISC#C   CSECT
         EXTRN P7@INPUT,P7@OUTPT
* $init
P4       DS    0H
         ENTRY @VISC000
@VISC000 DS    0H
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
         C     9,148(,13)
         BC    10,*+14
         L     15,152(,13)
         BALR  14,15
         DC    AL1(25),AL3(7)
         LA    9,3072(,10)
         LM    10,14,3052(10)
         BCR   15,14
Q4       EQU   2968
         LTORG
R4       EQU   *
         DROP  12,11
         END
* pasc370: 0 errors
