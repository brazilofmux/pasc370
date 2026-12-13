# Using PASC370

## What is installed

PASC370 is four libraries and two procedures (`docs/INSTALL-MVS.txt`
installs them, from XMIT files or from one tape):

`HERC01.PASC370.LOAD`
:   the load module PASC370, the compiler.

`HERC01.PASC370.PASCRT`
:   the run-time library: object decks the linkage editor takes by
    automatic call, PASC370's run-time and the parts of libc370 it
    uses.

`HERC01.PASC370.UNITS` and `HERC01.PASC370.UNITOBJ`
:   Turbo Pascal's units Dos, Strings, Printer and Objects: their
    source, where the compiler finds a unit by name, and their object
    decks, for the linkage editor (chapter 11).

PASCLG
:   the procedure that compiles, assembles, links and runs a program.

PASCC
:   the procedure that compiles and assembles into an object library:
    for segments (chapter 10) and units (chapter 11).

The names here are the ones the procedures carry; a system that keeps
the libraries elsewhere changes them in the procedures once.

## Compiling and running a program: PASCLG

PASCLG has four steps:

PASC
:   PASC370 reads the source from `//SRC` and writes S/370 assembler.

ASM
:   IFOX00, the system's assembler, makes the object deck.

LKED
:   IEWL, the linkage editor, makes the load module, taking what the
    program calls from PASCRT.

GO
:   the program runs.

The source is a member of a library, named by `SRCLIB` and `MEM`, or
cards in the job:

```
//HELLO    JOB (1),'PASCAL',CLASS=A,MSGCLASS=A
//RUN      EXEC PASCLG
//PASC.SRC DD *
program hello(output);
begin
   writeln('Hello from PASC370.')
end.
/*
```

or, for a member `HERC01.PASC370.SRC(HELLO)`:

```
//RUN      EXEC PASCLG,MEM=HELLO
```

PASC370 reads a source line to column 80, so a deck must not carry
sequence numbers in columns 73 to 80.  The compiler needs about 4
megabytes: PASCLG gives the PASC step `REGION=8192K`.

## The program's files

In the GO step, `input` is `//SYSIN` and `output` is `//SYSPRINT`.
PASCLG gives the GO step `//SYSIN DD DUMMY`, an empty input, and a
printed `//SYSPRINT`; a program's data comes in with `//GO.SYSIN`:

```
//RUN      EXEC PASCLG,MEM=SUM
//GO.SYSIN DD *
 3
 4
 5
/*
```

```{.pascal .compile .run}
program sum(input, output);
var n, total: integer;
begin
   total := 0;
   while not eof do begin
      readln(n);
      total := total + n
   end;
   writeln('total ', total:1)
end.
```

```{.input}
 3
 4
 5
```

```{.output}
total 12
```

Any other file the program heading names is the DD statement of that
name, in upper case and cut to eight characters, which the GO step
needs: a program `master(input, output, oldmast, newmast)` runs with

```
//GO.OLDMAST DD DSN=HERC01.MASTER.OLD,DISP=SHR
//GO.NEWMAST DD DSN=HERC01.MASTER.NEW,DISP=(NEW,CATLG),
//            UNIT=SYSDA,SPACE=(TRK,(5,5))
```

Chapter 9 has the records each kind of file reads and writes, and
the DCB a new data set takes.

## Messages and return codes

The PASC step lists the source on `//SYSPRINT`, its lines numbered.
A comment `(*$L-*)` stops the listing at that point and `(*$L+*)`
starts it again.  An error is reported on the listing after the line
where it was found:

```
     1  program bad(output);
     2  var i: integer;
     3  begin
     4     i := 'x';
p7: line 4: types do not match
```

PASC370 stops at the first error: the listing ends there, and nothing
after it is checked.  A compile with an error ends with return code 8,
and writes no assembler, so PASCLG's ASM, LKED and GO steps do not
run.  A compile without one ends with 0.  The host compiler's exit
status is the same, 8 or 0, so a Makefile stops at a failed compile.

A program that runs to its end gives the GO step return code 0.  A
run-time error ends it with return code 12, and its message and
traceback are on `//SYSTERM` (chapter 12):

```
pasc370: run-time error at line 5: index out of range
pasc370:   in P
pasc370:   called from the main program at line 9
```

A Turbo Pascal program ends as TP's does: `halt(n)` gives return code
`n`, and a run-time error prints TP's message on `output` and gives
TP's error number as the return code (`Runtime error 201 at line
6.`, return code 201).

## The step's PARM

A Turbo Pascal program reads the GO step's PARM through `ParamCount`
and `ParamStr`, its words separated by blanks, as TP reads a command
line:

```
//RUN      EXEC PASCLG,PARM.GO='ALPHA BETA'
```

```{.pascal .compile}
{$MODE TURBO}
program args;
var i: integer;
begin
   writeln(ParamCount);
   for i := 1 to ParamCount do writeln(i, ' ', ParamStr(i))
end.
```

prints `2`, `1 ALPHA` and `2 BETA`.  An ISO program has no way to read
it.

## Compiling without running: PASCC

PASCC is PASCLG's first two steps.  The object deck goes to
`OBJLIB(MEM)`, a library of FB 80 records (`HERC01.PASC370.OBJ`
unless `OBJLIB` says otherwise):

```
//SEG      EXEC PASCC,MEM=STATS
```

It compiles the pieces a program is linked with: a segment of the
era's extensions (chapter 10), or a Turbo Pascal unit of one's own
(chapter 11).  PASCLG links them in through `//LKED.SYSIN`, which can
hold object decks or INCLUDE cards:

```
//RUN      EXEC PASCLG,MEM=REPORT
//LKED.OBJLIB DD DSN=HERC01.PASC370.OBJ,DISP=SHR
//LKED.SYSIN DD *
 INCLUDE OBJLIB(STATS)
/*
```

The INCLUDE cards stand alone in `//LKED.SYSIN`: PASCLG reaches it
through `DDNAME=SYSIN`, and MVS passes over anything concatenated to
such a reference.

## The host compiler

The same compiler runs on Linux, macOS and Windows, as `pasc370`, and
writes the same assembler, byte for byte:

```
pasc370 prog.pas prog.asm
```

Its source is ASCII, translated to EBCDIC as the card reader would
(section 1.2, E.1).  Its messages go to the terminal; it lists the
source only under `(*$L+*)`.  The assembler it writes is IFOX00's: it
goes to MVS as cards, to be assembled, linked with PASCRT and run
there, as PASCLG's last three steps do.  A Turbo program's units are
compiled first, each on its own, and the program after them;
`bench/run370.py` in PASC370's source does all of this and runs the
program on a TK5 system, and its tests use it.

Section 1.2's E.1 says why a source moves between the host and MVS
unchanged: the characters are the ones Hercules' card reader and
printer use.  A source sent to MVS by FTP is another matter: an FTP
server translating with code page 037 changes `[`, `]` and `^`
(`docs/INSTALL-MVS.txt`).
