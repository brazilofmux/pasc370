# pasc370 -- the plan

An ISO 7185 Pascal compiler for MVS 3.8j that runs on MVS 3.8j. It reads
Pascal and emits S/370 assembler for the system's own IFOX00 and IEWL,
as cobc370 and fort370 do for COBOL and Fortran.

## Where it comes from

The compiler is p7, from `~/slow-32/pascal` (slow32-public): an ISO 7185
level 1 compiler written in ISO 7185 Pascal, one pass, Wirth style, that
compiles itself and Pascal-P5, passes P5's acceptance test (the PAT)
line for line, and refuses every compile-time error of P5's rejection
tests (the PRT). Its code generator sits in four files under `src/s32/`;
a port replaces them. This repository is that port: the front end copied
from p7, a new `src/s370/`, and a new run-time.

Front-end fixes go to p7 first and are pulled here, so the two front ends
stay one. `PROVENANCE.md` records the commit each copy came from.

## The bar

What Pascal on MVS meant in 1979-82:

- **Stanford Pascal** (SLAC, Hazeghi, Oct-79), installed on TK5 as
  `PASCAL.*`: the Zurich P-compiler with a P-code to S/370 translator.
  It predates ISO. By its own manual: text files only, files only in the
  main program, sets of 0..63, strings of at most 64 characters, no
  `goto` out of a procedure, no `dispose`, reals printed to 12 digits.
- **Pascal/VS** (IBM, 1981) and **Pascal 8000** (Australian AEC, 1978):
  licensed, not on TK5, but they define what the era expected beyond the
  Report: separate compilation, `otherwise` in `case`, files bound to
  DD names, record I/O.

pasc370 has to take all of ISO 7185, which Stanford Pascal does not, and
run its programs at least as fast. Stanford Pascal on the same system is
the speed and size oracle.

**The one exception to the era rule.**  The sibling projects (cobc370,
fort370) hold to what their era had.  Pascal is the exception, by the
user's ruling (2026-11-30): its front end is one with SLOW-32's p7, and
holding pasc370 to 1982 would mean forking it or carrying a subset of
it, which costs more than the language does.  Wirth's language is
shaped for a small one-pass compiler, so even Turbo Pascal's dialect
fits an MVS 3.8j region (the self-host shows how much room there is).
So whatever p7 takes, pasc370 takes: ISO 7185 by default, the era's
MVS extensions under `(*$E+*)`, and Turbo Pascal under
`{$MODE TURBO}`.  What truly belongs to a machine (a PC's `Port[]`
and `Mem[]`, a terminal's Crt unit, `asm` blocks) is each target's own.

## The target model

- **Characters are EBCDIC** (code page 037). `ord('A')` is 193. A char
  constant is the target's code, a string is target bytes, and string
  comparison and `set of char` follow EBCDIC order, as every compiler of
  the era did. Cross-compiled on an ASCII host, the compiler translates
  at the generator hook; compiled on MVS, the host's codes are the
  target's.
- **integer** is 32 bits, two's complement. **real** is hexadecimal
  floating point, long (8 bytes): what the machine has. Constants are
  rounded correctly from their decimal digits by the compiler.
- **Sets** are 256 bits, 32 bytes, element k in byte k/8 at mask
  `X'80'>>(k mod 8)`, so `in` is a `TM`/`IC`-and-shift and union,
  intersection and difference are one `OC`/`NC`/`XC`-and-`NC` each,
  inline; `=` is a `CLC`.
- **Linkage** is standard OS linkage (R13 save area, R14 return, R15
  entry and return code, R1 a parameter list), with frames on a stack
  in cc370's convention: word 76 of the current save area is the next
  free byte. Pascal routines are therefore recursive and reentrant, and
  the run-time can be C built with cc370 against libc370, as fort370's
  is, called without shims.
- **Frames.** p7 allocates locals downward at negative offsets; S/370
  displacements are 0..4095 unsigned. The generator maps p7's offsets
  onto positive displacements from the frame's base (known before a
  block's body is compiled, since Pascal declares every local first).
  Frames past 4K reach their far end through a second register.
- **Static links** for non-local access, as on SLOW-32; a display can
  come later if measurement says so.
- **Registers.** R13 frame, R12 code base, R14/R15 linkage, R0/R1
  scratch and the even/odd pair for `MR`/`DR`. The expression stack is
  what is left (R2-R9 at first); deeper expressions spill to the frame.
  Floating point: FPR0, 2, 4, 6.
- **Code past 4K.** A one-pass compiler cannot know a forward branch's
  distance. The generator tracks its offset in the block (p7 already
  counts bytes); the first version gives every block a second base
  register (8K), branches past the bases go through an address constant,
  and a block past what the bases reach is refused by name. Measured on
  p7 itself before anything cleverer.
- **Files** are bound to DD names. `input` is `SYSIN`, `output` is
  `SYSPRINT`; any other program parameter `f` is the DD `F` (upper case,
  eight characters). Text files are QSAM through libc370 at first.
- **Names.** External names are eight characters, upper case. Routines
  get generated labels; the entry point is the program's name.

## Bootstrap

1. The host's Free Pascal (`fpc -Miso`) builds pasc370 as a host program
   that writes S/370 assembler: the cross compiler.
2. The cross compiler compiles pasc370's own source; as370 and cc370's
   linker make `PASC370`, a load module, and its XMIT.
3. On MVS, `PASC370` compiles its own source. The gate: the assembler it
   writes is byte for byte what the cross compiler wrote. From then on
   MVS needs no host.

The compiler's source stays strict ISO 7185 level 0 (p7's rule), so FPC
can seed it. Stanford Pascal cannot: p7 uses `goto` out of procedures,
sets of char and files Stanford Pascal lacks.

## Fitting

MVS 3.8j on TK5 grants a step about 7.9MB (REGION=8192K; fort370's
`docs/FITTING.md` measured it). p7's tables are static arrays with fixed
ceilings (`head.pas`); they are measured on MVS early and cut to fit if
they must, the compiler saying by name which one a program outgrew.

## Oracles

- p7 on SLOW-32: the same program prints the same thing, except where
  EBCDIC order or hex floating point make a legitimate difference (each
  such test says so).
- The PAT, against P5's recorded output, masking what is
  implementation-defined.
- The PRT verdicts, held as p7 holds them.
- Pascal-P5 compiled by pasc370 and run on MVS: the large real program
  (`tests/run-p5.sh`: pcom compiles the PAT, pint runs it, P5's own
  output but for the lines `pat370.txt` and `p5370.txt` list).
- Stanford Pascal on TK5: speed and size.

## Milestones

- **P0:** the repository; p7's front end copied at a recorded commit;
  `src/s370/` stubs; the cross compiler builds; a test harness that
  assembles, links and runs a program on TK5 (through the runner seam
  cobc370 uses) and diffs its output.
- **P1:** p7's M1 subset on MVS: integer, boolean, char, `if`, `while`,
  `repeat`, `for`, `case`, local `goto`, nested procedures with value
  and `var` parameters, `write`/`writeln` to SYSPRINT.
- **P2:** M2: enumerations, subranges, arrays, records with variants,
  `with`, pointers, `new`/`dispose`, sets (inline).
- **P3:** M3: real (HFP), text files bound to DDs, `read`/`readln`,
  `get`/`put`, non-local `goto`, procedural parameters, `pack`/`unpack`,
  the standard functions.
- **P4:** L1 and the PAT on MVS; the PRT verdicts.
- **P5 (done 2026-11-30):** self-hosting on MVS: `PASC370` compiles
  itself to the cross compiler's bytes, built either by as370 and ld370
  on the host or by IFOX00 and IEWL on the guest. MVS package:
  `PASC370.xmit`, the run-time as an autocall library (`PASCRT`), and
  `jcl/PASCLG.jcl`.
- **P6:** against Stanford Pascal: speed, size, and the programs it
  ships with.
- **P7:** era extensions, each with its oracle and none past what
  1982 had, under `(*$E+*)`.  Done 2026-11-30 (p7 `ae15a7c9`):
  `otherwise`; segments compiled apart (PASCC) and linked with a
  program; `external` and `fortran` directives, the latter calling
  fort370 code in `tests/s370/fortcall` (integers, REAL*8, arrays, a char as LOGICAL*1); record files, a file of T
  written FB with LRECL the size of T (`tests/s370/recfile`).  Still to
  come: nothing of P7's list; explicit DD binding is
  `reset(f, 'NAME')`, Pascal/VS's form (`tests/s370/ddname`).
- **The machine's own units** (to come).  Turbo Pascal's language on
  a mainframe, not a PC: the Dos unit here is a bridge for programs
  written for DOS, mapped onto data sets.  The units MVS programmers
  would write for themselves are an OS unit's: the job and user (job
  name, user id, PARM, the return code), data sets (catalog search,
  allocation by name, attributes, PDS members), the console (WTO),
  SYSOUT; much of it libc370 has already.
- **Turbo Pascal** (beyond the era, by the user's choice: one front end
  for SLOW-32 and MVS): p7's Turbo mode, `{$MODE TURBO}`, through its
  T6 (integers, the everyday language, strings, files, units,
  pointers and procedural types, objects, asm blocks in IFOX00's
  syntax) and Borland Pascal 7's additions (T8).  On S/370: loads and
  stores as wide as the type, a narrow value parameter at its word's
  low-order end, typed constants highest byte first, Turbo's real
  format rounded on hexadecimal floating point, and its run-time
  errors and strings.  Turbo's files are data sets by name (the job's
  user id in front, as TSO's prefix), typed files FB opened for update
  with seek, and a CR or LF written into a text file ends its record.
  `tests/tp` and `tests/tperr` pass on MVS.  COBOL subprograms are called with the
  fortran directive (`tests/s370/cobcall`, a cobc370 subprogram).  Turbo Pascal is out
  of scope.
