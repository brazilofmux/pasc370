# The era's extensions

An IBM shop of 1979 to 1982 that ran Pascal ran Pascal/VS or Stanford
Pascal, and its programs used what those compilers added to the
standard: a default in `case`, separate compilation, calls to FORTRAN
and assembler, files named at run time, a return code.  PASC370 has
these, in the forms they had there, after a comment that turns them
on:

```
(*$E+*)
```

or `{$E+}`, anywhere before their first use; `(*$E-*)` turns them off
again.  Without it, a program is ISO 7185 and nothing here is
recognised: `otherwise`, `segment`, `external`, `fortran` and `halt`
are ordinary identifiers, which a standard program may use as it
likes.  None of the extensions changes what a standard program means.

## otherwise

`otherwise`, after a `case` statement's last case, takes the
statements to run when no label matches, in place of the error ISO
makes of it:

```{.pascal .compile .run}
(*$E+*)
program grade(output);
var score: integer;
begin
   for score := 4 to 7 do
      case score of
         5: writeln(score:2, ' pass');
         6, 7: writeln(score:2, ' good')
      otherwise
         writeln(score:2, ' fail')
      end
end.
```

```{.output}
 4 fail
 5 pass
 6 good
 7 good
```

## halt

`halt` ends the program, its files closed, with return code 0;
`halt(n)` ends it with return code `n`, which the job's later steps
can test with `COND`:

```{.pascal .compile}
(*$E+*)
program check(input, output);
var n, bad: integer;
begin
   bad := 0;
   while not eof do begin
      readln(n);
      if n < 0 then bad := bad + 1
   end;
   writeln(bad:1, ' negative');
   if bad > 0 then halt(4)
end.
```

A program that declares its own `halt` calls its own.

## Files named at run time

`reset(f, name)` and `rewrite(f, name)` bind the file `f` to the DD
statement a string names, as Pascal/VS did: the string's first word,
in upper case, cut to eight characters.  The file may be any text file
or file of records, local to a procedure or not, and need not be a
program parameter:

```{.pascal .compile}
(*$E+*)
program copyall(output);
var f, g: text; c: char;
begin
   reset(f, 'OLDMAST ');
   rewrite(g, 'NEWMAST ');
   while not eof(f) do begin
      while not eoln(f) do begin
         read(f, c);
         write(g, c)
      end;
      readln(f);
      writeln(g)
   end
end.
```

runs with `//GO.OLDMAST` and `//GO.NEWMAST` DD statements.

## Segments

A segment is declarations and routines with no main program, compiled
on its own (by PASCC, section 2.6) and linked with the programs that
use it.  It begins `segment name;` in place of a program heading, and
ends with `.`:

```{.pascal .compile}
(*$E+*)
segment stats;
function mean(a, b, c: real): real;
begin
   mean := (a + b + c) / 3
end;
.
```

Its outermost procedures and functions are entry points, named after
them in upper case and cut to eight characters; its variables are its
own; `input` and `output` are the program's.  A program declares what
it calls with the directive `external`, and the linkage editor joins
the two (section 2.6):

```{.pascal .compile}
(*$E+*)
program report(output);
function mean(a, b, c: real): real; external;
begin
   writeln(mean(1.0, 2.0, 6.0):6:2)
end.
```

The program and the segment must agree about the parameters: nothing
checks it but the result.

## Calling FORTRAN, COBOL and assembler

A procedure or function declared with the directive `fortran` is
called by standard OS linkage, as FORTRAN IV, fort370 and COBOL
expect: register 1 points to a list of the arguments' addresses, the
last marked with the high bit, 13 to a save area, 14 holds the return
address, and 15 the entry point.  Every argument goes by address: a
`var` argument's own, and a value argument's copy.  A function's
result comes back in register 0, or floating-point register 0 if it
is `real`, as FORTRAN returns it:

```{.pascal .compile}
(*$E+*)
program fortcall(output);
type ivec = array [1..5] of integer;
var a: ivec; i: integer;
function isum(n: integer; var v: ivec): integer; fortran;
function dhyp2(x, y: real): real; fortran;
begin
   for i := 1 to 5 do a[i] := i * i;
   writeln(isum(5, a):1, dhyp2(3.0, 4.0):6:1)
end.
```

with, in FORTRAN,

```
      INTEGER FUNCTION ISUM(N, A)
      INTEGER N, A(N), I
      ISUM = 0
      DO 10 I = 1, N
         ISUM = ISUM + A(I)
   10 CONTINUE
      END
      DOUBLE PRECISION FUNCTION DHYP2(X, Y)
      DOUBLE PRECISION X, Y
      DHYP2 = X*X + Y*Y
      END
```

`real` is FORTRAN's `DOUBLE PRECISION`; the other equivalents are in
section 4.7.  The routine's object deck goes into `//LKED.SYSIN`, or
an INCLUDE card for it (section 2.6).

A COBOL subprogram is called the same way, its `USING` items the
arguments: a record of an `integer` and a `packed array [1..4] of
char` is a group of `PIC S9(9) COMP` and `PIC X(4)`.  A COBOL
subprogram leaves its `RETURN-CODE` in register 15, not 0; and an
assembler routine is whatever its author makes it.  A routine whose
result is in register 15 is reached through a few lines of assembler
that copy it to register 0: `examples/ispf` in PASC370's source does
this for ISPF's ISPLINK, which makes an ISPF dialog in Pascal.

## The traceback

A run-time error or a program interrupt ends the program with a
traceback on `//SYSTERM`, as Stanford Pascal's did: the routine where
it happened, and each caller with the line of its call.  It is there
without `(*$E+*)`, and chapter 12 describes it.

## Files of records for other programs

A `file of` a record is written as fixed-length records of the
record's size, one value to a record, so that a COBOL program, a sort
or a utility reads what Pascal wrote: section 9.5.  This too needs no
`(*$E+*)`.
