   { s370/const.pas -- the S/370 code generator's constants }
   bias = 3072;        { the frame register, R10, holds the frame's top
                         less this, so that p7's negative offsets and
                         the parameter words above the top are
                         displacements }
   offsl = -24;        { frame: the static link (the enclosing frame's
                         R10) }
   offres = -32;       {        a function's result, 8 bytes }
   maxslot = 24;       { expression slots; each has an 8-byte spill
                         home }
   offspill = -40;     {        slot i's home: offspill - 8 * i,
                         for the first nhome slots; a deeper slot's
                         home is below the locals }
   maxrt = 4000;       { routines named in PASRTAB, for tracebacks }
   maxcall = 20000;    { calls with an entry in PASLINE }
   nhome = 8;          { the homes above the locals }
   ngpr = 7;           { general registers for expressions: R2 .. R8 }
   nfpr = 4;           { floating registers for expressions: 0 2 4 6 }
   cplist = 80;        { CSAVE: a run-time call's parameter list, 16
                         words }
   cbias = 144;        { CSAVE: the word holding bias }
   climit = 148;       { CSAVE: the lowest the stack may grow to }
   cerr = 152;         { CSAVE: the error stub's address }
   cstkov = 156;       { CSAVE: the stack-overflow stub's address }
   cscr = 160;         { CSAVE: 32 bytes of scratch, for sets }
   csavesz = 256;      { CSAVE's size }
   cpusym = 'cpu370          ';  { the machine's conditional
                                   symbol (units/objects.pas) }
   tprec = 256;        { Turbo: TP's file record (TextRec's layout),
                         which a file variable begins with, before
                         the run-time's state }
   extlen = 8;         { the characters of a name known outside: the
                         linkage editor's }
   unitlen = 4;        { a Turbo unit's name: its exports are '@', its
                         first four characters and their place in its
                         interface (gen.pas wextname), so two units'
                         names must differ in their first four }
   sbase = 200000000;  { input's item address; output's is sbase +
                         its size.  A program holds them in PASGLOB
                         after CSAVE, a segment reaches them as
                         P7@INPUT and P7@OUTPT }
   rbase = 300000000;  { a System variable the run-time keeps
                         (gcvar): rbase + 16k }
   gbase = 100000000;  { a program-level variable's item address is
                         gbase + its offset in PASGLOB, which CSAVE
                         heads: it is that offset(R13) }

   { storage the target decides; the front end lays out types with
     these }
   scalarsize = 4;     { integer, boolean, char, enumeration, subrange,
                         pointer }
   realsize = 8;       { real: hexadecimal floating point, long }
   setsize = 32;       { a set: 256 bits }
   filehdr = 80;       { a file variable's run-time state, before its
                         buffer }
   bnmax = 200;        { a big number's digits, base 32768: 3000 bits }
   seglimit = 7900;    { bytes of code and literals a segment of a
                         routine may take: its two code bases reach 8K }
   farcost = 32;       { bytes a branch out of its segment may grow by }
   lhash = 16384;      { the labels of one routine, hashed }
   maxseg = 400;       { segments in one routine }
   lmax = 256;         { characters in a line of assembler }
