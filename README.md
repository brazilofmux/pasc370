# pasc370

An ISO 7185 Pascal compiler for MVS 3.8j, intended to run on MVS 3.8j
itself and emit S/370 assembler for the system's own IFOX00 and IEWL,
as [cobc370](https://github.com/brazilofmux/cobc370) and
[fort370](https://github.com/brazilofmux/fort370) do for COBOL and
FORTRAN.

The front end is p7, the self-hosting ISO 7185 level 1 compiler from
the SLOW-32 tree ([slow32-public](https://github.com/brazilofmux/slow32-public),
`pascal/`; `PROVENANCE.md`). The S/370 code generator and the
run-time are new here.

## Where it stands

**Alpha.**  It is ready to try and is still changing: until development
finds an end point and use starts finding the bugs, the code is alpha.
Programs that break it are welcome as issues.

As of 2026-12-16 (TK5 Update 6):

- **It compiles itself on MVS.**  `PASC370`, built by its host build,
  compiles its own 14,000 lines on MVS 3.8j, read from cards, and
  writes the host's 145,739 lines of assembler byte for byte
  (`bench/selfhost.sh`).  Built on MVS by PASCLG (PASC370, IFOX00,
  IEWL), it does the same (`bench/selfhost-mvs.sh`).
- **ISO 7185, held to the PAT** (Pascal-P5's acceptance test): P5's
  own output line for line, but for 45 lines that EBCDIC order or
  hexadecimal floating point legitimately change (`tests/run-pat.sh`,
  `tests/pat370.txt`).  **Pascal-P5 itself** (10,000 lines), built by
  pasc370, runs the PAT on MVS (`tests/run-p5.sh`).
- **Turbo Pascal 5.5 and Borland Pascal 7**, under `{$MODE TURBO}`:
  units, objects, strings, PChar, the Dos, Strings, Printer and
  Objects units, held to TP's own output; through p7, to SWAG's
  programs, 207 of which print exactly what TP prints.
- **283 test programs** pass on MVS (`tests/run-tests.sh`), and 276 of
  them again when compiled, assembled and linked on the guest through
  PASCLG (`CLG=1 tests/run-tests.sh`); of the other seven, five need
  FORTRAN or COBOL compiled on the host, or scratch DDs, and two hold
  tabs, which the card reader makes blanks.
- **Against Stanford Pascal** on the same system it is faster on a
  sieve, a record sort and a real loop, and level on recursion
  (`bench/results-2026-11-30.txt`).
- **It installs on MVS** from XMIT files or one tape (`make mvs`;
  `docs/INSTALL-MVS.txt`): the compiler, the run-time as an autocall
  library, the units' source and objects, and the procedures PASCLG
  and PASCC.

Characters are EBCDIC, as Hercules' default code page has them; `real`
is hexadecimal floating point, long, with exact decimal conversion both
ways.  Files are bound to DD names (`input` is SYSIN, `output` SYSPRINT,
any other program parameter its own name); files no parameter names are
temporary and kept in storage.  Routines of any size compile: past what
two code bases reach, the generator cuts them into segments.

## The era's extensions

ISO 7185 is the default, and nothing below is recognised until a
comment `(*$E+*)` (or `{$E+}`) turns the extensions on: what Pascal/VS
and Stanford Pascal gave an MVS shop of 1979-82.

- `otherwise` in a `case`: statements run when no label matches.
- `segment name;` in place of a program heading: declarations and
  routines with no main program, compiled on their own (`jcl/PASCC.jcl`)
  and linked with the program (PASCLG's `//LKED.SYSIN`).  The outermost
  routines are entry points named after them (upper case, cut to
  eight); its variables are its own; `input` and `output` are the
  program's.
- `procedure p(...); external;` calls a segment's routine;
  `function f(...): real; fortran;` calls FORTRAN (or assembler) by
  standard OS linkage, every argument by address, the result in R0 or
  FPR0, as FORTRAN IV and fort370 return it (`tests/s370/fortcall`).
  A COBOL subprogram is called the same way (`tests/s370/cobcall`,
  compiled by cobc370); with a few lines of assembler, so is ISPF:
  `examples/ispf` is a dialog in Pascal, its panel's fields Pascal
  variables.
- `reset(f, 'NAME')` and `rewrite(f, 'NAME')` bind any file, a local
  one too, to the DD a string names (upper case, to eight characters).
- A run-time error or program interrupt gives a traceback: the routine,
  and each caller with the line of its call, as Stanford's did.
- A `file of` records is written one element a record, FB with LRECL
  the element's size, for COBOL and the utilities to read.

## Turbo Pascal

p7 also speaks Turbo Pascal 5.5's dialect, and so does pasc370: a
source that begins `{$MODE TURBO}` is Turbo Pascal, its `$` options
Turbo's.  Integers are Turbo's (`shortint`, `byte`, `integer`, `word`
and `longint`: 8, 8, 16, 16 and 32 bits, wrapping as Turbo's do), and
there are typed constants, `case ... else`, `inc`/`dec`, `shl`/`shr`/
`xor`, hexadecimal `$` constants, Turbo's strings (`length`, `copy`,
`pos`, `insert`, `delete`, `str`, `val`, `+`), `halt`, `random`,
Turbo's way of writing reals and booleans, and Turbo's files:
`assign`, `append`, `close`, `erase`, `rename`, `IOResult` under
`{$I-}`, typed files with `seek`, `filepos` and `filesize`, and untyped
files with `blockread` and `blockwrite`.  On MVS `assign(f,
'OUT.TXT')` names the data set HERC01.OUT.TXT (the job's user id in
front, as TSO puts its prefix), `'DD:NAME'` a DD, and a CR or LF a
program writes into a text file ends its record.  Units
(`unit`, `interface`, `implementation`, `uses`) compile apart and link
with the program, their exports named `@`, the unit's first four
letters and their place in its interface (`@BASE003`); the Dos unit
works on MVS, ParamStr gives the step's PARM, and Crt (an ANSI
terminal's) does not.  Its tests (`tests/tp`,
`tests/tperr`) expect Turbo Pascal 5.5's own output, recorded from TP
itself, and pass on MVS but where EBCDIC, big-endian storage or MVS's
records legitimately differ (`NAME.exp370`).  It is one front end for both: the language
is the same on SLOW-32 and on MVS 3.8j.

## Using it

    make                       # out/pasc370, the cross compiler (needs fpc)
    make check-asm test        # the host checks CI runs on every platform
    make runtime               # out/rt, the run-time (needs cc370, as370)
    out/pasc370 prog.pas prog.asm
    bench/run370.py prog.pas[:input]   # compile, link, run on TK5
    make mvs                   # out/mvs: PASC370.xmit, PASCRT.xmit,
                               # PASCRT.upd, PASC370.aws (a tape)

The language reference manual is `docs/manual` (`make manual` builds
its HTML and PDF); each release carries the PDF.

Each release carries the cross compiler for Linux, macOS and Windows,
built and checked by CI on its own platform, and the MVS package, whose
SHA256s in the notes `make mvs` reproduces (`CHANGES.md`).

Built and tested with Free Pascal 3.2.2 (`-Miso`) as the seed, and
mvslovers' cc370 at c562900 (1.6.4-dev; 1.6.3's as370 cuts the
compiler's own assembler short) with libc370 2.29.2 for the run-time.

`bench/run370.py` needs `tk5-run` (or `RUNNER=`) to submit a deck and
collect its output, and fort370's HEXIN on the guest
(`HERC01.FORT370.UTIL`).

## License

MIT. See `LICENSE`.
