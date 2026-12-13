# Types and their storage

This chapter is ISO 6.4: the types, what values they have on
PASC370, and how much storage each takes.  The storage matters to a
program only where it meets something outside Pascal: a file of
records another program reads (chapter 9), or a FORTRAN, COBOL or
assembler routine it calls (chapter 10).

## The simple types

`integer`
:   32 bits, two's complement, `-maxint..maxint` with `maxint`
    2147483647.  Arithmetic that leaves that range is an error that
    PASC370 catches (section 1.4).

`real`
:   System/370 long hexadecimal floating point, 8 bytes (section 1.5).

`Boolean`
:   `false` and `true`, whose ordinal numbers are 0 and 1.

`char`
:   the 256 EBCDIC codes, `chr(0)..chr(255)`, whose ordinal numbers
    are the codes (section 1.2, E.4 and E.5).

Enumerated types
:   `(red, green, blue)`: the values in the order written, numbered
    from 0.  `succ` of the last and `pred` of the first are errors,
    and caught.

Subranges
:   `1..10`, `'a'..'z'`, `green..blue`: a range of an ordinal type,
    whose values are that type's.  Assigning a value outside the
    range is an error, and caught.

In ISO mode each of these but `real` takes a word, 4 bytes, aligned
on a word, wherever it is: a variable, a record field, an element of
an unpacked array.  `real` takes 8 bytes, aligned on a word.

## Arrays

An array of n elements takes n times its element's room, where an
element's room is its size rounded up to a word.  `packed` changes
that for elements that fit a byte: a packed array of `char`,
`Boolean`, an enumeration of up to 256 values, or a subrange within
`0..255` takes a byte an element.  Packing changes nothing else: a
packed array of `integer` is an array of words.

A packed array of `char` whose index type is `1..n` is a string type
(ISO 6.4.3.2): string constants of length n can be assigned to it,
compared with it and written.

An array must be smaller than 16 megabytes, the System/370's
addressing.

```{.pascal .compile .run}
program arrays(output);
type name = packed array [1..8] of char;
var who: name; scores: array [1..3] of integer; k: integer;
begin
   who := 'PASC370 ';
   for k := 1 to 3 do scores[k] := k * k;
   writeln(who, scores[3]:3, ' ', who = 'PASC370 ', ' ',
           who < 'Z       ')
end.
```

```{.output}
PASC370   9  True  True
```

## Records

A record's fields are laid out in the order written, each on a word,
each taking its room as an array element does; `packed` does not
change a record's layout.  The variants of a variant part start at
the same offset, after the fixed fields, and the record is as large
as its largest variant.  Choosing a variant, by its tag or by
`new(p, tag)`, changes no storage: a field of a variant that is not
the active one can be used, and is not caught (section 1.4).

## Sets

A set's base type is an ordinal type whose values' ordinal numbers lie
in 0..255: `set of char`, `set of 0..255`, `set of` an enumeration.  A
set takes 32 bytes, a bit for each of the 256 possible elements, of
whatever base type.  `set of integer`, or of a subrange reaching past
255 or below 0, is refused:

```{.pascal .error expect="set elements must lie in 0..255"}
program bigset(output);
var s: set of 0..1000;
begin
   s := []
end.
```

Union `+`, intersection `*`, difference `-`, membership `in`, and
the comparisons `=`, `<>`, `<=` (is a subset of) and `>=` work as ISO
6.7.2.4 and 6.7.2.5 say.  Building a set with a member outside its
base type is an error, and caught.

```{.pascal .compile .run}
program sets(output);
var s, t: set of 0..255; i: integer;
begin
   s := [1, 3, 5..9, 255];
   t := [3, 4, 5];
   for i := 0 to 255 do if i in s * t then write(i:2);
   writeln;
   writeln(s <= s + t, ' ', s >= t, ' ', [] = s - s)
end.
```

```{.output}
 3 5
 True False  True
```

## Pointers

A pointer is a word holding a 24-bit address, or `nil`, which is 0.
`new(p)` takes the variable from the heap and `dispose(p)` gives it
back.  `new(p, t1, ..., tn)` and `dispose(p, t1, ..., tn)` take a
variant record's tags, as ISO 6.6.5.3 has them, and take or give back
the whole record's room whatever the tags.
Using `p^` when `p` is `nil` is caught, as is disposing of `nil`; a
pointer to a variable already disposed of is not (section 1.4).

The heap and the stack share the region the GO step's REGION leaves
free: PASCLG gives GO 8 megabytes.  When they meet, the program ends
with *out of memory: the heap has met the stack*, or with *stack
overflow* if it was the stack that grew.

## Files

A file variable takes 80 bytes for its state, then its buffer
variable.  Chapter 9 is files.

## Storage for other languages

Where a Pascal variable is passed to another language, or a record is
read by one, these are its equivalents:

| Pascal (ISO mode)            | bytes | COBOL                  | FORTRAN            |
|------------------------------|-------|------------------------|--------------------|
| `integer`, a subrange        | 4     | `PIC S9(9) COMP`       | `INTEGER*4`        |
| `real`                       | 8     | `COMP-2`               | `REAL*8`           |
| `Boolean`                    | 4     | `PIC S9(9) COMP`       | `LOGICAL*4`        |
| `char`                       | 4     | the last of 4 bytes    | the last of 4      |
| `packed array [1..n] of char`| n     | `PIC X(n)`             | `CHARACTER*n`      |
| an enumeration               | 4     | `PIC S9(9) COMP`       | `INTEGER*4`        |
| a pointer                    | 4     | `PIC S9(9) COMP`       | `INTEGER*4`        |

A `char` on its own is a word whose last byte holds the character.
Passed to another language through the `fortran` directive (chapter
10), its argument is the address of that byte, which FORTRAN takes as
`CHARACTER*1` or `LOGICAL*1` and COBOL as `PIC X`.  A `Boolean` PASC370 stores is 0 or 1.

## Turbo Pascal's types

In Turbo mode the types and their storage are TP 5.5's, with no
alignment:

| type                          | bytes | values                         |
|-------------------------------|-------|--------------------------------|
| `shortint`                    | 1     | -128..127                      |
| `byte`                        | 1     | 0..255                         |
| `integer`                     | 2     | -32768..32767                  |
| `word`                        | 2     | 0..65535                       |
| `longint`                     | 4     | -2147483648..2147483647        |
| `char`, `Boolean`             | 1     |                                |
| an enumeration                | 1     | 2 if it has more than 256 values |
| `real`, `single`, `double`, `extended`, `comp` | 8 | long floating point |
| `string[n]`                   | n + 1 | a length byte, then n characters |
| a pointer, a procedure type   | 4     |                                |
| a set                         | 32    | elements 0..255                |

Two of these differ from TP's own.  Every real type is eight bytes of
System/370 floating point (section 1.6), and every set takes 32
bytes, where TP sizes a set by its base type's range (`set of 0..7`
is one byte there).  Only `sizeof`, and data moved by `move`,
`fillchar` or untyped files, can see the difference.

```{.pascal .compile .run}
{$MODE TURBO}
program tpsizes;
type rec = record c: char; i: integer; b: boolean; l: longint end;
var s: string[10]; small: set of 0..7;
begin
   writeln(sizeof(rec), ' ', sizeof(s), ' ', sizeof(small))
end.
```

```{.output}
8 11 32
```
