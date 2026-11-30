   { s370/var.pas -- the S/370 code generator's variables }
   rh: integer;        { expression slots in use }
   slotf: array [0..maxslot] of boolean; { the slot holds a real (an
                                           FPR) }
   slotj: array [0..maxslot] of integer;  { its number among its kind }
   ng, nf: integer;    { general and floating slots in use }
   savk: array [1..200] of integer;       { gspill's saved slot kinds }
   savl: array [1..200] of integer;       { each call's first line }
   savtop: integer;
   labcnt: integer;    { assembly labels made }
   pc: integer;        { bytes of code in this routine, for its size }
   depth: integer;     { bytes pushed on the stack since the statement
                         began }
   curlow: integer;    { the lowest offset of the block's locals,
                         a multiple of 8; homes past nhome go below }
   maxrh: integer;     { the most slots the block has had in use }
   curlab: integer;    { the block's label: Q<curlab> EQU is R10's
                         displacement of the frame's bottom }
   curdyn: integer;    { the frame word holding the stack pointer after
                         value conformant arrays were copied, or 0 }
   curbase: integer;   { the label the code bases of this routine point
                         at }
   inmain: boolean;    { compiling the main program's body }
   mainlab: integer;   { the main program's code label }
   globsize: integer;  { bytes of program-level variables so far }
   ebc: array [char] of integer;   { a host character's EBCDIC code }
   cod: text;          { the assembler, held until a routine is
                         complete }
   dat, glb: text;     { the unit's data and static lines, gathered
                         from every routine and written once, at the
                         end: a CSECT switch for each is more changes
                         of origin than IEWL takes }
   divert: integer;    { gflush: raw lines to obj, dat or glb: 0-2 }
   havedat, haveglb: boolean; { dat and glb hold lines }
   nobrk: boolean;     { the next instruction may not begin a segment }
   labkey, labsg, labgen: array [0..lhash] of integer; { label ->
                                                         segment }
   rserial: integer;   { routines flushed, for labgen }
   zcnt: integer;      { segment symbols made }
   segbound: array [1..maxseg] of integer; { the pc each segment starts
                                             at }
   segsym: array [0..maxseg] of integer; { its symbol: Z<n>, 0 for
                                           P<base> }
   lbuf: packed array [1..lmax] of char;    { a line read back }
   started: boolean;   { the unit's first lines are written }
   separate: boolean;  { a segment or a Turbo unit: compiled apart from
                         its program, its names its own }
   cursym: integer;    { the routine being compiled }
   ncode, ndata, nglob: opname; { the unit's
                         CSECTs: PASCODE, PASDATA, PASGLOB, or a
                         segment's own }
   ncall: integer;     { the program's calls so far }
   callk, calll: array [1..maxcall] of integer; { each one's K label
                         and line }
   nrt: integer;       { routines in PASRTAB so far }
   rtlab, rtsym: array [1..maxrt] of integer; { each one's label and
                         symbol (0: the main program) }
   stdn: integer;      { gstdfile's calls }
   stdsize: integer;   { a standard file's bytes, a multiple of 8 }
   rsize: integer;     { Turbo's RandSeed's bytes, or 0 }
   discard: boolean;   { a used unit's typed constant: not written }
   quiet: boolean;     { gquietdata: the next data is such a one }
   asmblk: integer;    { an asm block: its number }
   asmbuf: packed array [1..lmax] of char; { its instruction so far }
   asmlen, asmop: integer;  { its length, its mnemonic's }
   asmlab: packed array [1..9] of char;   { its label, J<n> }
   asmlablen: integer;
   asmfield: integer;  { 0 start, 1 mnemonic, 2 operands }
   asmlines: integer;  { the block's lines written }
   asmnlab: integer;   { the block's @names }
   asmnm: array [1..64] of idname;
   asmll, asmnum: array [1..64] of integer;
   llen: integer;
