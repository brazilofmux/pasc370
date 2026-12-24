# Changes

Releases are named for their date.  Each carries the cross compiler
for Linux, macOS and Windows, built and checked by CI on its own
platform, and the MVS package, built by `make mvs` with its clock
pinned so that the SHA256s in the notes reproduce.

## 2026-12-24

Turbo mode held closer to TP 5.5, and two faults of S/370's own: a
Turbo call with more than 4 KB of strings made for it did not assemble,
and a second `dispose` of a variable spoiled the heap without a word.
PASC370 is alpha.

Some Turbo programs that compiled are now refused, as TP 5.5 refuses
them: `f^`, `get` and `put`, `seek` of a text file, a unit used twice,
a virtual method whose heading differs from the inherited one's, and a
virtual constructor.  A Turbo text read a character at a time gives
#13 and #10 at a line's end, where it gave a blank; and a program sees
the names of the units its own `uses` lists, not of those they use.

Built with mvslovers' cc370 at c562900 (1.6.4-dev) and libc370 2.29.2.
The front end at p7 39209f35.

- Turbo: a call with more than 4 KB of strings made for it, and an
  object whose link to its virtual methods lies as far in, assemble:
  the compiler wrote a displacement past 4095.
- `dispose` of a variable already disposed of is an error (Turbo's 204),
  where it spoiled the heap.
- Turbo text files: `read` of a character at a line's end gives #13 and
  #10; a #26 ends the text; a number is taken whole, as `val` takes it,
  hexadecimal too; `SeekEof` and `SeekEoln`.
- Turbo files: TP's error for each misuse (104 and 105 for a file not
  open, 5 for a rename onto a data set that is there and for a write to
  one opened with FileMode 0); `append` of a data set that is not there
  is error 2, where it made one.
- Turbo objects: one passed by value to an ancestor is the ancestor;
  `new(p, init(...))` gives `p` the object once it is built; with `$R+`
  a virtual call on an object never constructed is error 210.
- Turbo sets: an element is an integer's low byte, and a variable keeps
  only those its type's bytes hold.  With `$R+`, `inc` and `dec` of a
  subrange are checked; `chr`, `succ` and `pred` are not until assigned.
- Turbo: a string too long for its typed constant is cut; PChar typed
  constants; `uses` gives a unit's own names, not those of the units it
  uses; Dos's GetCBreak, SetCBreak, GetVerify and SetVerify, and
  DiskFree of the current drive.
- Turbo refuses, as TP does: a method's heading that differs from the
  inherited virtual one's, a virtual constructor, `dispose(p, m)` with
  `m` no destructor, a unit used twice, `seek` of a text file, and
  `f^`, `get` and `put`.
- `{$I file}` is told as an include file not found; the host's driver
  (bench/run370.py) puts the file in its place.
- `(*$E+*)`: `reset(input, name)` and `rewrite(output, name)` open the
  DD they name; `otherwise` may follow a constant with no statement.

## 2026-12-15

This replaces 2026-12-13, in which a correct program could go wrong:
files inside arrays, records and `new` variables were not set up, and
two ways of running out of stack were not found.  Errors at the end of
a line named the next one.  Most of it was found writing the manual of
p7, the front end's other compiler.  PASC370 is alpha.

Some programs that compiled are now refused, as the standard or TP 5.5
refuses them: a program parameter never declared; in Turbo mode, a
`for` bound that does not fit its variable, a repeated heading that
differs, and an assignment to a `const` parameter.

Built with mvslovers' cc370 at c562900 (1.6.4-dev) and libc370 2.29.2.
The front end at p7 c7c1877d.

- Files inside other variables: a local array or record with a file in
  it, and one made by `new`, starts with its files closed, where it
  took whatever the storage held; they are closed when the routine
  ends, when a `goto` leaves it, and by `dispose` (and Turbo's FreeMem
  and Release).
- A run-time or compile-time error in the last thing on a line names
  that line, not the next one's.
- A real result too large is the error "real too large", with its line
  (Turbo's 205), where it was a program interrupt and the registers;
  so is `exp` past 174.67.
- -2147483648 `div` -1 is an integer overflow, where the divide
  instruction stopped the program; in Turbo mode it wraps, and `mod`
  gives 0.
- A tab or other control character in a string is itself, where it was
  read as a blank; the host compiler gives a tab EBCDIC's code, X'05'.
  (Hercules' card reader makes blanks of a tab before PASC370 sees it.)
- `-maxint - 1` is a constant.  Turbo's integer constants wrap at 32
  bits, and `trunc`, `round` and `abs` of a real constant are
  constants.
- An unpacked array or record inside a packed one gives its components
  as `var` parameters (ISO 6.6.3.3); Turbo refuses no component.
- A program parameter that is not declared is refused (ISO 6.10).
- Turbo: `system.inc` is the standard one whatever the program calls
  its own; `1to`, `1.e3`, `#256`, repeated variant labels, and a
  constant `succ` or `pred` past its type are taken, as TP 5.5 does.
- "div by zero" is now "division by zero".
- A stack overflow is found when one routine's variables are larger than
  all the storage left, and when a conformant array passed by value is
  copied: the program went on, and stored outside its stack.
- A `case` with no label for the value names the line of the `case`, not
  of its last label.
- Turbo: the bounds of a `for` are assigned to its variable first, as TP
  does, so `for b := 1 to i` ends when `i` does not fit `b` (it ran for
  ever), and a constant that does not fit is refused.  A heading written
  again at a routine's body must be the one before (TP's error 131), and
  a `const` parameter stays one there.

## 2026-12-13

The language reference manual, and the fixes writing it found.
`docs/manual` describes the language PASC370 compiles, ISO 7185, the
era's extensions and Turbo Pascal, and what its programs do on MVS:
twelve chapters and an appendix, each example compiled on every test
run and the runnable ones run on TK5 and held to the output printed
after them.  The release carries it as `pasc370.pdf`.  A compile with
an error now ends PASC with return code 8, so PASCLG goes no further;
and run-time errors name their line, and a missing DD its name.
PASC370 is alpha: complete for what it sets out to do, still finding
its bugs.

Built with mvslovers' cc370 at c562900 (1.6.4-dev) and libc370 2.29.2.

- The front end at p7 120775e4: a type named in a parameter list no
  longer moves the parameters after it onto other frame slots; a
  value parameter may control a Turbo `for` (TP 5.5 takes it; ISO and
  a var parameter still may not); `e` after `..` or `.)` is not an
  exponent; a quote in text `$IFDEF` skips is not a string; `$IFOPT`
  reads its letter; a `$DEFINE` name is compared to 63 characters, as
  TP's.  Objects: a stream that cannot be created reports through
  Error, so StreamError runs.
- A Turbo case range whose span does not fit in an integer (or whose
  low bound is -2147483648) is tested with two comparisons; the
  compiler overflowed working it out.
- The run-time, as TP 5.5: Val of a number past range gives its code
  (decimal stops at 2147483647 whatever the sign, hex takes all 32
  bits), and of a real past hexadecimal floating point's range, one
  past the end; reading such a real is IOResult 106; Round and Trunc
  reach -2147483648; BlockRead and BlockWrite after an error report
  none done.
- A run-time error the run-time library finds itself (a digit expected
  on input, a field width below 1, a file not open) names the line of
  the call, where it said line 0: each call into the run-time has its
  return point and line in PASLINE beside the Pascal calls'.
- Turbo: `assign(input, name); reset(input)`, and the same for
  `output` and `rewrite`, opens the file named, as TP 5.5 does (2 for
  a missing one); they were passed over (p7 a63b8e7a,
  tests/tp/tpasgio).
- A compile with an error ends with return code 8 (the host compiler
  exits 8) and writes no assembler, so PASCLG's ASM, LKED and GO steps
  do not run; the PASC step said 0 and an MNOTE stopped ASM.  And
  under (*$E+*), `halt` and `halt(n)` end an ISO program with return
  code n, as Pascal/VS's did (p7 d259c58e, tests/ext/haltn and
  ownhalt).
- A file that cannot be opened names its DD statement: "cannot open
  the file, DD DATA".
- The reference manual is begun: docs/manual, checked by
  bench/manual.py (`make test`, `make manual-run`), built by `make
  manual`.
- bench/run370.py writes each program's SYSPRINT and SYSTERM empty
  before it runs: one the program never opened (an abend, or Turbo's
  halt) had no end of file, and printing it read what the track held
  before.  run-tests.sh's batches are 18 programs, for the two steps.

## 2026-12-01

Turbo Pascal, on MVS's terms.  `{$MODE TURBO}` on a program's first
line takes Turbo Pascal 5.5's dialect and Borland Pascal 7's
additions; without it PASC370 is the ISO 7185 compiler it was, its
extensions under `(*$E+*)` as before.  Held to real programs: of SWAG's
parts Turbo Pascal 5.5 compiles, p7 compiles 561, refuses 467 by name
as the PC's, and leaves one; 207 programs print exactly what TP prints.
The PC is not emulated: Mem, Port, Intr, MsDos, inline, interrupt
routines, Graph, Overlay and Turbo3 are refused, and Crt is not
supplied.  Files are data sets, the Dos unit searches the catalog, and
units are found by name in PASC370.UNITS on MVS.  PASC370 still
compiles itself on TK5 (Update 6), byte for byte with the host.

Built with mvslovers' cc370 at e11b81c (1.6.4-dev): as370 1.6.3 cut a
source past 131,072 statements short, and the compiler's own assembler
is 135,774 lines (mvslovers/cc370#955).  That cc370 also keeps the
test after an add or subtract, so the run-time's signed branches after
arithmetic that overflows go the right way (mvslovers/cc370#951).

- **Turbo Pascal 5.5's dialect**, `{$MODE TURBO}`, from p7: Turbo's
  integers, typed constants, strings and routines, held to TP 5.5's own
  output (`tests/tp`).  On S/370 the generator loads and stores each
  type at its width, big-endian, and the run-time writes reals as TP
  does from exact digits of the hexadecimal float.
- Turbo's files (T3): `assign` to a data set name (the job's user id in
  front, as TSO's prefix) or `DD:` name, `append`, `close`, `erase`,
  `rename`, `IOResult` and `{$I-}`, typed files opened for update with
  `seek`, `filepos`, `filesize`, untyped files with `blockread` and
  `blockwrite`.  A CR or LF a Turbo program writes into a text file ends
  its record.
- Turbo's units (T4): compiled apart, linked with the program, their
  initialisations called in order; exports named `@`, four letters of
  the unit and their place in its interface.  The Dos unit, ParamCount
  and ParamStr (the PARM), RandSeed shared with the program's units.
- An object's data and statics are gathered and written once, before
  END: a CSECT switch per constant was more changes of origin than IEWL
  takes, once the compiler grew past 100,000 lines of assembler.
- Turbo's pointers and procedural types (T5): `pointer`, `@`, `addr`,
  casts, `absolute`, procedural variables called through, `GetMem`,
  `FreeMem`, `Mark`, `Release`, `MemAvail`, `Move`, `FillChar`.  Mark
  and Release are the heap's own pointer: it grows up from one end.
- Turbo Pascal 5.5's objects (T6): inheritance, virtual methods,
  constructors and destructors, `new` and `dispose` with them,
  `TypeOf`; and conditional compilation.  A virtual-method table is
  data, an ENTRY name when a unit exports the type.
- `asm` blocks and `assembler` routines (T7), in IFOX00's syntax: a
  local is `D(10)`, a program static `D(13)`, `r1`..`r15` registers,
  an `@name` the block's own label; the block stays in one code
  segment (`tests/tp/tpasm370`).
- Borland Pascal 7's additions (T8): `break` and `continue`, `{$Q+}`,
  `Include` and `Exclude`, open arrays, `const` parameters,
  `inherited`, `private`; asm blocks' apostrophe constants pass
  through as written (`tests/tp7`, held to FPC -Mtp).
- What SWAG's programs needed (S1): case ranges, constant expressions
  of strings, characters and reals (folded exactly, rounded once),
  caret characters, labels named by identifiers, exit procedures
  (ExitProc, ExitCode, ErrorAddr), FileMode.  The Dos unit on MVS:
  FindFirst and FindNext search the catalog under the user's prefix,
  GetFAttr, GetFTime, FSearch, FExpand on data sets; GetDir is the
  prefix; ChDir and MkDir have no directories to work on.  The Printer
  unit's Lst is a SYSOUT data set.
- Pascal the language, not the PC (S2, the user's ruling): Port,
  PortW, the Dos unit's Registers, Intr and MsDos are gone; Mem,
  absolute at a segment and offset, inline, interrupt routines and the
  Graph, Overlay and Turbo3 units are refused (error 123).
- What SWAG's runs found (S3): Val stores its code before its value;
  a real divided by zero is run-time error 200; `{$N+}` writes reals as
  the 8087 does (18 digits; HFP's 56 bits give truer last digits than
  the 8087's double); Truncate cuts a data set short (by writing it
  again); a DOS path's directories are a data set name's qualifiers and
  its drive letter is dropped; NUL reads nothing and discards what is
  written.  Endless recursion was already run-time error 202 here (the
  stack meets the heap); its message no longer needs the heap.
- SWAG's second round: constructors return whether they built, and
  `Fail` undoes `new(p, Init)`; HeapError (called from the run-time's
  allocator, its answer 0, 1 or 2 as TP's); InOutRes; RandSeed the
  run-time's, so a unit may use Random alone; char arrays of any bounds
  as strings.  A variable cast to a narrower ordinal, `word(l)`, is its
  low-order bytes, as TP programs mean it, on a big-endian machine too.
- TP's file records (S5): a Turbo file variable begins with TP's
  256-byte TextRec, which the run-time keeps (Mode, RecSize, Name,
  BufPtr) as TP's does.  Text-file device drivers: a program's
  OpenFunc, InOutFunc, FlushFunc and CloseFunc are called through the
  record, reading and writing its buffer.  A text file may be read as
  an untyped one for a while by writing its Mode and RecSize, as
  SWAG's programs do.
- Borland Pascal 7's PChar and the Strings unit (S4a/S4b): literals
  are PChars too, zero-based char arrays, p[i], PChar arithmetic, typed
  constants holding addresses (@v, @a[i], routines).  The PASLINE table
  is packed to the card.
- Borland Pascal 7's Objects unit (S4c): collections, streams, ForEach,
  FirstThat and LastThat calling a local procedure (S/370 assembler in
  the shared unit, under `{$IFDEF CPU370}`, the target's own symbol);
  RunError; typed object constants with their VMT link.
- `#n` and `^X` are the character whose code is n in EBCDIC, as `chr(n)`
  is: the cross compiler gave `#33` as ASCII's `!`, the compiler on MVS
  as EBCDIC 33.
- Turbo programs through PASCLG on MVS, units too: each unit compiled
  on MVS by PASCC from its stream, its object linked in by INCLUDE.
  Move and FillChar call the run-time's own routines: libc370's memmove
  and memset are private in PASCRT, so a program using them did not
  link on MVS.
- Units on MVS: `{$UNITLIB}` and PASC370 finds each unit a program uses
  by name in the PDS on ULIB (the run-time reads a library there as its
  members, each after a mark line).  The package ships PASC370.UNITS
  (Dos, Printer, Strings, Objects: source) and PASC370.UNITOBJ (their
  objects, for INCLUDE), on the tape as files 5 and 6 and as XMITs;
  PASCLG and PASCC name them (docs/INSTALL-MVS.txt, section 7).
- The front end at p7 bf352755.
- docs/INSTALL-MVS.txt: source sent by FTP under code page 037 (TK5
  Update 6's FTPD) loses `[ ] ^`, which PASC370 takes at 1047's places.

## 2026-11-30

The first release.

An ISO 7185 Pascal compiler, level 1, for MVS 3.8j that runs on MVS
3.8j: PASC370 reads Pascal and writes S/370 assembler for IFOX00 and
IEWL, and compiles its own source on the guest to the cross compiler's
bytes.  The front end is p7 (slow32-public, `pascal/`); the S/370 code
generator and the run-time are this repository's.

- **The language.**  All of ISO 7185 level 1: conformant arrays,
  procedural parameters, non-local goto, files of any type, sets of 256
  elements, packed structures and pack/unpack.  The PAT (Pascal-P5's
  acceptance test) prints P5's own output but for 45 lines EBCDIC and
  hexadecimal floating point legitimately change, and P5 itself, built
  by pasc370, runs the PAT on MVS.
- **The era's extensions**, under `(*$E+*)`, as Pascal/VS and Stanford
  Pascal had them: `otherwise` in `case`; segments compiled apart
  (PASCC) and linked with a program, their routines `external`; the
  `fortran` directive, standard OS linkage to FORTRAN (fort370 or
  FORTRAN IV), COBOL subprograms or assembler; `reset(f, 'NAME')` and
  `rewrite(f, 'NAME')` binding any file to a DD.
- **On MVS.**  Characters are EBCDIC; `real` is long hexadecimal
  floating point, converted exactly both ways.  Files are DD names; a
  file of records is FB with LRECL its element's size.  The compiler
  lists its source on SYSPRINT with each error after its line.  A
  run-time error names its line and gives a traceback, each caller with
  the line of its call; an abend still writes what the program wrote.
  The stack and heap share the region, each checked against the other.
- **Against Stanford Pascal** (Oct-79, on TK5): faster on a sieve, a
  record sort and a real loop, level on recursion
  (`bench/results-2026-11-30.txt`).
- **The package.**  PASC370.xmit (the compiler), PASCRT.xmit or
  PASCRT.upd (the run-time as an autocall library), PASC370.aws (all of
  it on a tape for Hercules), and the procedures PASCLG and PASCC
  (`docs/INSTALL-MVS.txt`).
