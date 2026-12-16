# Source text

This chapter is ISO 6.1, the lexical tokens, with what PASC370 adds
in its two other languages.

## Lines and characters

A source is lines of characters.  On MVS each line is a record of a
card-image data set, read to column 80: there is no sequence field,
and a deck must not carry sequence numbers.  On the host, a line can
be any length.  Trailing blanks mean nothing, so a line that ends in
the middle of a token is not possible except for a string, which must
close on its own line:

```{.pascal .error expect="string not closed on its line"}
program broken(output);
begin
   writeln('a string
            on two lines')
end.
```

Letters are the same in either case everywhere but in strings:
`WriteLn`, `writeln` and `WRITELN` are one identifier.  Section 1.2
(E.1) says how the host's ASCII becomes EBCDIC.

## Identifiers

An identifier is a letter followed by letters and digits.  Every
character of it is significant, however long it is.  In ISO mode an
underscore is not a letter:

```{.pascal .error expect="character not allowed here"}
program under(output);
var my_count: integer;
begin
   my_count := 0
end.
```

In Turbo mode it is, as in TP.

## Reserved words

ISO's 35 word symbols are reserved:

> `and` `array` `begin` `case` `const` `div` `do` `downto` `else`
> `end` `file` `for` `function` `goto` `if` `in` `label` `mod` `nil`
> `not` `of` `or` `packed` `procedure` `program` `record` `repeat`
> `set` `then` `to` `type` `until` `var` `while` `with`

The era's extensions add no reserved word: `otherwise` means
something only where a `case` statement's labels end, and `segment`,
`external` and `fortran` are directives, like `forward`.  A program
that uses any of them as an identifier still compiles under
`(*$E+*)`.

Turbo mode reserves TP's words besides: `asm` `constructor`
`destructor` `implementation` `inherited` `interface` `object` `shl`
`shr` `string` `unit` `uses` `xor`.  In ISO mode these are ordinary
identifiers.

## Numbers

An unsigned integer is decimal digits, and its value must not pass
`maxint`, 2147483647.  A real has digits on both sides of its point,
an exponent, or both: `1.5`, `1e10`, `2.5E-3`; `1.` and `.5` are not
reals.  A real constant must be within the range of `real` (section
1.5): `1.0e100` is refused.

In Turbo mode `$` introduces a hexadecimal integer of up to 32 bits,
`$FF` or `$7FFFFFFF`; `$FFFFFFFF` is -1.  It takes `1.e3` for a real,
though not `1.`, and needs no blank between a number and a word:
`1to 3`.

## Strings

A string is characters between apostrophes, an apostrophe in it
written twice: `'it''s'`.  ISO strings have at least one character; a
string of one is a `char` constant.  A string can be up to 1024
characters, but it must close on the line where it opened, so a source
read on MVS, 80 columns to the line, holds strings of up to 78; a
longer one is built from pieces, or read as data.  A tab or another
control character in a string is itself; anywhere else it is a blank.
A tab sent to MVS through Hercules' card reader is blanks already,
to the next column of eight: `chr(5)` is the tab that survives it.

Turbo mode allows the empty string `''`, and two ways of naming a
character by its code, joined to a string with no blank between:
`#13` is `chr(13)`, and `^M` is control-M, `chr(13)` too.  The code is
EBCDIC's: `#65` is not `'A'` here, as it is on a PC.  A code past 255
loses all but its low byte, as in TP.

```{.pascal .compile .run}
{$MODE TURBO}
program codes;
begin
   writeln(ord('A'), ' ', ord(#193), ' ', #193 = 'A');
   writeln(length('it''s'), ' ', length(''))
end.
```

```{.output}
193 193 TRUE
4 0
```

## Comments

A comment opens with `{` or `(*` and closes with `}` or `*)`, either
closer for either opener (ISO 6.1.8): `{ like this *)` is a comment.
Comments do not nest: the first closer ends the comment, whatever
opened it.  Turbo mode is the same; `//` does not start a comment in
TP 5.5 and does not here.

## Lexical alternatives

`(.` and `.)` may be written for `[` and `]`, and `@` for `^` (ISO
6.1.9).  They matter on a 3270 or a card punch that has no brackets:

```{.pascal .compile .run}
program alt(output);
var a: array (.1..3.) of integer; p: @integer;
begin
   new(p);
   p@ := 7;
   a(.2.) := p^;
   writeln(a[2]:1)
end.
```

```{.output}
7
```

## Options

A comment whose first character is `$` holds options for the
compiler: letters, each followed by `+` or `-`, separated by commas,
`(*$E+,L-*)`.  In ISO mode PASC370 knows two letters, and passes over
the others, as Stanford Pascal and Pascal/VS's sources use more:

`E`
:   `(*$E+*)`: the era's extensions (chapter 10) from here on.

`L`
:   `(*$L-*)` and `(*$L+*)`: the listing off and on (section 2.4).

`{$MODE TURBO}` at the head of a source makes it Turbo Pascal
(chapter 11), and `{$MODE ISO}` is the default.  Turbo mode's options
are TP's own, its switches `R`, `I`, `B`, `V`, `S`, `Q` and `N` among
them, and its conditionals `$DEFINE`, `$UNDEF`, `$IFDEF`, `$IFNDEF`,
`$IFOPT`, `$ELSE` and `$ENDIF` (section 11.1).
