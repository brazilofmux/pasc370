# Turbo Pascal

A source whose first line is

```
{$MODE TURBO}
```

is Turbo Pascal 5.5, with Borland Pascal 7's PChar, `break`,
`continue` and open arrays.  Its options are Turbo's, its run-time
errors TP's, and it means what it means to TP, held to TP's own output
by PASC370's tests.  This chapter says what is there, and where MVS
makes it differ from TP on a PC.  For the language itself, TP 5.5's
*Reference Guide* is the book.

## Options and conditional compilation

Turbo mode takes TP's switches, in `{$...}` comments:

| Switch | Default | On                                           |
|--------|---------|----------------------------------------------|
| `R`    | `-`     | range checks: subranges, indices, `chr`      |
| `I`    | `+`     | I/O errors end the program; off, `IOResult`  |
| `B`    | `-`     | `and` and `or` evaluate both operands        |
| `Q`    | `-`     | integer overflow checked (BP 7's)            |
| `S`    | `+`     | the stack checked at each call               |
| `V`    | `+`     | a `var` string must have the declared length |
| `N`    | `-`     | reals written as TP writes the 8087's        |

TP's other letters, `A`, `D`, `E`, `F`, `G`, `K`, `L`, `O`, `P`, `T`,
`W`, `X` and `Y`, are taken and do nothing; `{$M ...}`, the stack and
heap sizes, likewise.  `{$L file}`, the PC's machine code, is refused;
so is `{$I file}`, an include file, as `include file not found`,
unless an `{$IFDEF}` passes over it: a step on MVS has nowhere to look
for one.  Its text goes in by hand; or, from PASC370's source on
another machine, `python3 bench/run370.py --streams prog.pas dir`
writes `dir/main.pas`, the program with its units and the files it
includes in their places, marked so that an error is told at the
file's own line.

`{$DEFINE x}`, `{$UNDEF x}`, `{$IFDEF x}`, `{$IFNDEF x}`, `{$IFOPT
R+}`, `{$ELSE}` and `{$ENDIF}` are TP's.  The symbols defined to begin
with are TP 5.5's `VER55` and `MSDOS`, since the program is written
for TP under DOS, and `CPU370`, the machine, for a unit's `asm`
blocks (section 11.8).  `CPU86` and `CPU87` are not defined.

## Types

The integer types are TP's sizes, and wrap as TP's do:

| Type       | Bytes | Values                    |
|------------|-------|---------------------------|
| `shortint` | 1     | -128..127                 |
| `byte`     | 1     | 0..255                    |
| `integer`  | 2     | -32768..32767             |
| `word`     | 2     | 0..65535                  |
| `longint`  | 4     | -2147483648..2147483647   |

`real`, `single`, `double`, `extended` and `comp` are all System/370
long floating point, 8 bytes (section 4.1): a program written for the
8087's precision gets more than TP's `real` and less than its
`extended`.  `{$N+}` changes only how they are written.

A `string` is TP's: a length byte and up to 255 characters, or
`string[n]` for n of them; `s[0]` is the length, as a `char`.  `PChar`
is a pointer to characters ending in `#0`.  Sets are 32 bytes, however
few their elements (TP's are sized by their range: section 4.8); but a
variable keeps only the elements TP's would have had room for, and an
element is an integer's low byte, as in TP.

Storage is big-endian.  A `word` or a `longint` holds its
most-significant byte first, where the PC holds its least, so a
program that looks at a number's bytes through `absolute`, a variant
record or a cast sees them in the other order.  A cast of a variable
to a narrower type is its low-order bytes, as on the PC.

## Characters

Characters are EBCDIC (section 1.2, E.1).  `'A'` is `#193`, not
`#65`, and a blank is `#64`.  `#13` is EBCDIC's CR too, but its LF
is `#37`; written to a text file, `#10` ends the line as `#13` and
`#37` do, so that a PC program's CR LF still makes one record.  A
program that writes `chr(65)` or tests `ch >= #32` means the PC's
codes and gets something else; one that writes `'A'` and `ord('A')`
gets what it means.  `upcase` and the string routines know EBCDIC's
letters, which are not one run of codes (section 1.5).

## Strings

```{.pascal .compile .run}
{$MODE TURBO}
program words;
var s, t: string; n, code: integer;
begin
   s := 'pascal on mvs';
   s[1] := upcase(s[1]);
   insert(' 3.8j', s, length(s) + 1);
   writeln(s, ' (', length(s), ')');
   writeln(copy(s, 11, 3), ' at ', pos('mvs', s));
   delete(s, 1, 7);
   writeln(s);
   str(42:5, t);
   writeln('[', t, ']');
   val('123x', n, code);
   writeln('val stops at ', code);
   t := 'abc' + ' ' + 'def';
   writeln(t, ' ', t < 'abd')
end.
```

```{.output}
Pascal on mvs 3.8j (18)
mvs at 11
on mvs 3.8j
[   42]
val stops at 4
abc def TRUE
```

A string assigned more characters than it holds keeps the first ones,
a typed constant too.
Strings compare by character code, in EBCDIC's order: lower-case
letters before upper, and both before digits.

## Units

A unit is TP's: `unit name;`, an `interface` part, an
`implementation` part and an optional initialisation, compiled on its
own and used by `uses`:

```{.pascal .compile}
{$MODE TURBO}
unit money;
interface
type cents = longint;
function show(c: cents): string;
implementation
function show(c: cents): string;
var s: string;
begin
   str(c div 100, s);
   show := s + '.' + chr(ord('0') + c mod 100 div 10)
           + chr(ord('0') + c mod 10)
end;
end.
```

On MVS a unit is compiled by PASCC (section 2.6) into a library of
object decks, and its source goes where the compiler can find it when
a program uses it: a member named for the unit in the library on
PASC's `ULIB` DD.  A program that uses units says so on its first
line,

```
{$MODE TURBO}{$UNITLIB}
```

and its LKED step INCLUDEs each unit's object deck, and those of the
units they use in turn.  `docs/INSTALL-MVS.txt` gives the JCL.  A
unit's exported names are `@`, the unit's first four letters and a
number, their place in its interface: units link together without
their names meeting, whatever their routines are called.

A program, or a unit, sees the names its own `uses` lists export, the
last unit's first, and not those of the units they use in turn, but
for `unit.name`.

## Objects

TP 5.5's objects: fields and methods, inheritance, `virtual` methods
and their constructors, BP 7's `private`, `new` and `dispose` with a
constructor or destructor, and `TypeOf`:

```{.pascal .compile .run}
{$MODE TURBO}
program shapes;
type
   pshape = ^tshape;
   tshape = object
      name: string[10];
      constructor init(n: string);
      function area: real; virtual;
      procedure show;
   end;
   psquare = ^tsquare;
   tsquare = object(tshape)
      side: real;
      constructor init(s: real);
      function area: real; virtual;
   end;
constructor tshape.init(n: string);
begin
   name := n
end;
function tshape.area: real;
begin
   area := 0
end;
procedure tshape.show;
begin
   writeln(name, ' ', area:0:2)
end;
constructor tsquare.init(s: real);
begin
   tshape.init('square');
   side := s
end;
function tsquare.area: real;
begin
   area := side * side
end;
var p: pshape;
begin
   p := new(psquare, init(3));
   p^.show;
   dispose(p);
   p := new(pshape, init('point'));
   p^.show;
   dispose(p)
end.
```

```{.output}
square 9.00
point 0.00
```

`show`, a method of `tshape`, calls the `area` of the object it is
given: the virtual method table finds it.  Under `{$R+}` a virtual
call on an object no constructor has set up is error 210.  A virtual
method's heading must be the inherited one's, and a constructor cannot
be virtual.

## The standard units

Four of TP's and BP 7's units are supplied, compiled, in
`HERC01.PASC370.UNITS` and `UNITOBJ`:

`Dos`
:   the date and time, the step's environment, and the file routines
    on data sets: `FindFirst` and `FindNext` search the catalog under
    the user's prefix (`'SRCH*.*'` finds `HERC01.SRCH*.*`), and every
    data set is an archive file.  `GetFAttr`, `GetFTime`, `FSearch`
    and `FExpand` work on data set names.

`Printer`
:   `Lst`, a text file written to a SYSOUT data set.

`Strings`
:   BP 7's routines on PChar strings: `StrCopy`, `StrCat`, `StrComp`,
    `StrUpper` and the rest.

`Objects`
:   BP 7's collections and streams: `TCollection`,
    `TSortedCollection`, `TStringCollection`, `TDosStream`,
    `TBufStream` and the others.  It uses `Dos`, so a program using
    it INCLUDEs both.

`Crt` is not supplied.  Its screen is a PC's, written with a
terminal's escape sequences, which mean nothing to a 3270 or a
printer.

## What the PC has and MVS has not

- `mem`, `memw`, `meml`, `port` and `portw`, the PC's memory and
  ports, are refused at compile time, as are `interrupt` procedures,
  `inline` and `{$L}`.
- An `asm` block is System/370 assembler in IFOX00's syntax, not the
  8086's: a source that keeps both says `{$IFDEF CPU370}`.  An
  operand may name the routine's parameters and variables, and the
  program's (`L 1,total`), the compiler supplying the base register
  and displacement; a label in the block begins with `@`.  Registers
  10, 12 and 13 hold the routine's frame, its code's base and the
  program's statics, and must be as they were at the block's end; an
  `assembler` function leaves its result in register 15.  `tests/tp/tpasm370.pas` in PASC370's
  source shows each.
- `absolute` may lay a variable over another, but not at an address
  (`absolute $40:$17`).
- `ParamStr` and `ParamCount` are the words of the GO step's PARM
  (section 2.5); `ParamStr(0)` is the program's name.
- A run-time error writes TP's message on `output`, `Runtime error 201
  at line 12.`, with the line in place of TP's address, and ends the
  step with the error's number as its return code.  `halt(n)` ends it
  with `n` (chapter 12).
- Text files' lines are records (chapter 9); a file name is a data
  set's (section 9.6).  `read(f, c)` at a line's end gives `#13` and
  then `#10`, as TP does, whatever the record held; a record's
  trailing blanks are not read, and the last line always has an end.
  A `#26` ends the text.
- `f^`, `get` and `put` are refused: TP's files have no buffer.
- `mkdir` and `rmdir` are error 5, as there are no directories.
