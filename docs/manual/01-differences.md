# What PASC370 is

## The language it compiles

PASC370 compiles ISO 7185 Pascal at level 1: all of the standard,
conformant array parameters included.  It is held to the Pascal
Acceptance Test (the PAT, Pascal-P5's), whose output on MVS is P5's
line for line except where the standard lets the answer differ
(section 1.5).  A program the standard accepts, PASC370 accepts, and
it means what the standard says it means.

Two other languages are available on request, and neither is a
superset that changes the standard's meaning:

- the era's extensions, after a comment `(*$E+*)`: chapter 10;
- Turbo Pascal 5.5, in a source that begins `{$MODE TURBO}`: section
  1.6 and chapter 11.

The standard asks a processor to define its implementation-defined
features (ISO Annex E), to document its implementation-dependent
ones (Annex F), and to say which errors it does not detect (ISO
5.1 f).  Sections 1.2 to 1.4 do that.

## Implementation-defined features {#impl-defined}

These are the eighteen of ISO Annex E, with the section of the
standard that asks for each.

E.1 (ISO 6.1.7) Characters
:   The value of a string character is its EBCDIC code.  Source read
    on MVS is EBCDIC already.  Source the host compiler reads is
    ASCII (or Latin-1), and is translated by code page 1047, except
    that `|` is X'6A': these are the codes Hercules gives the card
    reader and the printer, so a source moves between a host and the
    guest unchanged.

E.2 (ISO 6.1.9) Alternative tokens
:   All are provided: `(.` and `.)` for `[` and `]`, `@` for `^`, and
    `(*` and `*)` for `{` and `}`.

E.3 (ISO 6.4.2.2) `real`
:   System/370 long hexadecimal floating point: 64 bits, a 56-bit
    fraction in base 16, magnitudes from about 5.4E-79 to 7.2E+75.
    The precision is 53 to 56 bits, so 15 to 16 significant decimal
    digits.  Decimal constants and decimal input are converted
    exactly, rounded to the nearest value; output is exact.

E.4, E.5 (ISO 6.4.2.2) `char`
:   The 256 EBCDIC codes, and a character's ordinal number is its
    code: `ord(' ')` is 64, `ord('0')` 240, `ord('A')` 193,
    `ord('a')` 129.  The digits are contiguous, as the standard
    requires; the letters are not (section 1.5).

E.6 (ISO 6.4.3.5) Characters prohibited from text files
:   None, but one has a meaning of its own.  A text file is a
    sequence of records, a line each, and X'25', EBCDIC's line feed,
    written into a line ends its record as `writeln` does.  A line's
    trailing blanks are not kept: card images and printer lines are
    padded with blanks, so a line read has its trailing blanks
    removed, and `eoln` comes after the last non-blank character.  A
    line longer than the data set's records goes on in the next
    record.

E.7 (ISO 6.6.5.2) When `reset`, `rewrite`, `put` and `get` happen
:   Reading is lazy: `reset` and `get` read nothing until the buffer
    variable, `eof` or `eoln` needs it, so a program can write a
    prompt before its first read.  Output is written a record at a
    time, when a line ends.

E.8 (ISO 6.7.2.2) `maxint`
:   2147483647.  An integer is a 32-bit word.

E.9 (ISO 6.7.2.2) Accuracy of real arithmetic
:   That of the System/370 long floating-point instructions, which
    truncate rather than round.  `sqrt`, `ln`, `exp`, `sin`, `cos`
    and `arctan` are libc370's.

E.10 to E.12 (ISO 6.9.3.1) Default field widths
:   An integer, 11 characters; a real, 22; a Boolean, 5.

E.13, E.14 (ISO 6.9.3.4.1) A real's exponent
:   Two digits, after a lower-case `e`: `1.500000000000000e+00`.  Two
    digits hold every exponent the hardware has.

E.15 (ISO 6.9.3.5) The spelling of Boolean values
:   `True` and `False`.

E.16 (ISO 6.9.5) `page`
:   Writes a form feed, which on a printed data set starts a new page.

E.17 (ISO 6.10) Binding of file program parameters
:   A file named in the program heading is bound to the DD statement
    of the same name, its first eight characters in upper case:
    `program p(input, output, master)` reads and writes `//MASTER`.
    `input` is `//SYSIN` and `output` is `//SYSPRINT`.  A file
    variable no program parameter names is temporary, kept in storage,
    and gone when the program ends.

E.18 (ISO 6.10) `reset` and `rewrite` of `input` and `output`
:   They do nothing.  `input` cannot be read again from the start, nor
    `output` emptied: what has gone to a card reader or a printer
    cannot be taken back.  `rewrite(input)` and `reset(output)` are
    errors.

```{.pascal .compile .run}
program widths(output);
{ the default widths: integer 11, real 22, Boolean 5 }
begin
   writeln('[', 12, ']');
   writeln('[', 1.5, ']');
   writeln('[', true, '][', false, ']')
end.
```

```{.output}
[         12]
[ 1.500000000000000e+00]
[ True][False]
```

## Implementation-dependent features

Annex F's are orders of evaluation, and PASC370's order is the
obvious one throughout: left to right.  The operands of a dyadic
operator are evaluated left before right (F.5), and the right operand
of `and` or `or` only if the left does not decide the result, as ISO
6.7.2.1's note permits (section 6.4).  The actual parameters
of a call first to last (F.6, F.8), the index expressions of a
variable left to right (F.2), and the members of a set constructor in
the order written (F.3, F.4).  An assignment evaluates the variable's
indexes, then the expression (F.7).  A program that depends on any of
this is not portable, but on PASC370 it gets the same answer every
time.

```{.pascal .compile .run}
program order(output);
var a: array [1..3] of integer; k: integer;
function f(n: integer): integer;
begin
   write(n:2);
   f := n
end;
begin
   k := f(1) - f(2) * f(3);
   writeln;
   a[f(1)] := f(2);
   writeln
end.
```

```{.output}
 1 2 3
 1 2
```

A program parameter that is not a file (F.10) is bound to nothing
outside the program: it is the program's variable of that name and
no more.  Either kind must be declared as a variable of the program,
all but `input` and `output` (ISO 6.10).  F.1 and F.9 do not arise: no character is prohibited, and a
page is a form feed like any other character.

## Errors

The standard calls *errors* the things a program may do that its
processor is permitted to leave undetected (ISO 3.1), and asks that a
processor say which it does not detect (ISO 5.1 f).  PASC370 catches these, at run time, and ends
the program with a message and a traceback on `//SYSTERM` and the
step's return code 12 (chapter 12):

- an array index, or a value assigned to a subrange, out of range;
- a set element out of its base type's range;
- integer overflow, division by zero (`div`, or `/` of reals), and
  `mod` by a divisor not positive;
- `trunc` or `round` of a real too large for an integer;
- a real result too large, past 7.2E+75;
- `ln` of a number not positive, `sqrt` of a negative one;
- a `case` selector no label matches;
- a nil pointer dereferenced, or disposed;
- the heap or the stack exhausted;
- reading past the end of a file, reading a file not open for
  reading, writing one not open for writing, and input that is not a
  number where one is read;
- a field width or a number of fraction digits less than 1.

These it does not catch:

- a variable used before it has a value (it has whatever its storage
  held: program-level variables start as zeros);
- a function that ends without assigning its result on the path it
  took (one that assigns it nowhere is refused when compiled);
- a variant field used when another variant is active;
- a pointer used after the variable it points to was disposed;
- an undefined value assigned, compared or written.

A `for` loop's control variable assigned in the loop, directly or by
a procedure the loop calls, is refused when the program is compiled:
the standard's rule against *threatening* it (ISO 6.8.3.9) is one a
compiler can check, and PASC370 does.

```{.pascal .compile}
program unseen(output);
{ an error PASC370 does not catch: f(0) has no result }
function f(x: integer): integer;
begin
   if x > 0 then f := 1
end;
begin
   writeln(f(0))
end.
```

## The machine {#the-machine}

Two things about System/370 show through the standard's words.

**EBCDIC.**  The standard promises that the digits are in order and
contiguous, and that the letters are in alphabetical order, but not
that the letters are contiguous; in EBCDIC they are not.  `'a'..'i'`,
`'j'..'r'` and `'s'..'z'` are three runs with gaps between them, as
are the capitals, so `succ('i')` is not `'j'`, and `ord('z') -
ord('a')` is 40, not 25.  Lower case sorts before upper case, and
both before the digits.  A program that walks the alphabet with `succ`,
or sizes an array by `ord('z') - ord('a')`, works differently here;
one that compares letters, or tests `c in ['a'..'z']`, does not.  (A
set `['a'..'z']` holds 41 characters, the 26 letters and 15 others.)

```{.pascal .compile .run}
program ebcdic(output);
var c: char; n: integer;
begin
   writeln(ord('a'):4, ord('i'):4, ord('j'):4, ord('z'):4);
   n := 0;
   for c := 'a' to 'z' do n := n + 1;
   writeln(n:4);
   writeln('a' < 'A', ' ', 'Z' < '0')
end.
```

```{.output}
 129 137 145 169
  41
 True  True
```

**Hexadecimal floating point.**  `real`'s fraction is base 16, so its
precision depends on the leading digit: 53 bits at the least.  Its
range is smaller than the IEEE double precision of other machines,
about 7.2E+75, and its smallest magnitude larger, about 5.4E-79.  A
program that prints many digits of a computed value may print digits
that differ from another machine's in the last place or two.  The
PAT's 45 lines that differ on MVS are all one or the other of these
two: characters' codes and order, and hexadecimal floating point's
precision.

## Turbo Pascal

A source that begins `{$MODE TURBO}` is compiled as Turbo Pascal 5.5,
and its programs print what TP prints: PASC370's tests in Turbo mode
are held to output recorded from TP itself.  The language is TP's;
what differs is what has to:

- Characters are EBCDIC.  `ord('A')` is 193, `chr(65)` is not `'A'`,
  and `'a' < 'A'` is `TRUE`.  A program that does arithmetic on
  character codes, or assumes ASCII's order, needs changing; one that
  uses `upcase`, `ord` and `chr` consistently does not.
- `real`, `single`, `double`, `extended` and `comp` are all System/370
  long floating point, eight bytes: `sizeof(real)` is 8, not 6.  They
  are written as TP writes a `real`: `3.3333333333E-01`.
- `integer` is 16 bits and wraps as TP's does; `longint` is 32.  A
  pointer is 4 bytes, a 24-bit address, with no segment and offset.
- A run-time error prints TP's message, with the line of the error in
  place of TP's address, `Runtime error 201 at line 6.`, and ends the
  step with TP's error number as its return code.  As in TP, range
  checks are off until `{$R+}`.  PASC370 catches a nil pointer
  dereferenced (error 204) where TP would write over low memory.
- Files are data sets.  `assign(f, 'OUT.TXT')` names the data set
  `HERC01.OUT.TXT`, the job's user in front as TSO puts its prefix;
  `'DD:NAME'` names a DD statement; a path's `\` and `/` become the
  qualifiers' dots.  Chapter 9 has the rest.
- The Crt unit, which drives a PC's screen, is not provided; Dos,
  Strings, Printer and Objects are (chapter 11).

```{.pascal .compile .run}
{$MODE TURBO}
program sizes;
begin
   writeln(sizeof(integer), ' ', sizeof(longint), ' ',
           sizeof(real), ' ', sizeof(pointer));
   writeln(ord('A'), ' ', 'a' < 'A');
   writeln(1.0 / 3.0)
end.
```

```{.output}
2 4 8 4
193 TRUE
 3.3333333333E-01
```
