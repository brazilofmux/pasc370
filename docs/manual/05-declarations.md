# Declarations and scope

This chapter is ISO 6.2, blocks and scopes, and 6.3 to 6.6's
definitions and declarations, other than procedures and functions
(chapter 8).

## Blocks

A block declares, in this order, its labels, constants, types,
variables and procedures and functions, then has its statement part.
ISO mode holds to the order:

```{.pascal .error expect="begin"}
program late(output);
var x: integer;
const n = 1;
begin
   x := n
end.
```

Turbo mode takes the parts in any order, and any of them more than
once, as TP does.

## Labels

A label is an unsigned integer from 0 to 9999, and the number is
what names it: `1`, `01` and `001` are one label.  Each label a block
declares must prefix exactly one statement of that block's statement
part; a label declared and not defined, or defined twice, is refused.

A `goto` may leave a procedure or function for a label of a block
that encloses it (ISO 6.8.2.4).  Every activation between is ended,
and the program goes on at the label:

```{.pascal .compile .run}
program escape(output);
label 9;
var depth: integer;
procedure dive(n: integer);
begin
   if n = 0 then goto 9;
   depth := depth + 1;
   dive(n - 1)
end;
begin
   depth := 0;
   dive(5);
   writeln('not reached');
9: writeln('out after ', depth:1, ' calls')
end.
```

```{.output}
out after 5 calls
```

## Constants

In ISO mode a constant definition gives a name to a literal, a
string, or another constant, with a sign if it is a number:

```{.pascal .compile}
program consts(output);
const n = 10; m = -n; greeting = 'hello'; star = '*'; e = 2.718281828;
begin
   writeln(n, m, ' ', greeting, star, e)
end.
```

ISO has no constant expressions, and PASC370's ISO mode has none:
`const n = 2 * 3` is refused.  Turbo mode has TP's: an expression of
constants, with the operators and the functions TP allows in one
(`ord`, `chr`, `length`, `sizeof`, `hi`, `lo` and others).

Turbo mode also has typed constants: `const n: integer = 5` is a
variable with a first value, which keeps its value from one call of
its routine to the next, as TP's does.

```{.pascal .compile .run}
{$MODE TURBO}
program typed;
const base = 2 * 3 + ord('A');
procedure count;
const calls: integer = 0;
begin
   calls := calls + 1;
   write(calls, ' ')
end;
begin
   count; count; count;
   writeln(base)
end.
```

```{.output}
1 2 3 199
```

## Types

A type definition names a type.  A pointer type may name a type not
yet defined, so that records can point to one another: the name is
looked for among the type definitions of the same block, wherever
they are, before any outer definition of the name (ISO
6.2.2.9):

```{.pascal .compile}
program lists(output);
type node = integer;
procedure build;
type link = ^node;
     node = record value: integer; next: link end;
var head: link;
begin
   new(head);
   head^.next := nil
end;
begin
   build
end.
```

`link` is a pointer to the record `node`, not to the outer `node`
that is an integer.

## Variables

A variable declared in the program block is zeros when the program
starts: integers 0, reals 0.0, Booleans `false`, characters `chr(0)`,
pointers `nil`, sets empty.  A variable of a procedure or function
has no value until one is given it; using it before then is an error
PASC370 does not catch (section 1.4).  A Turbo program's variables
are the same, as TP's are: global variables zero, local ones not.

## Scope

An identifier's scope is the block it is declared in, from its
declaration to the block's end, less any block inside that declares
the same identifier again.  ISO adds a rule a one-pass compiler must
take care over: an identifier's defining point must come before any
use of it in its block (ISO 6.2.2.9).  So a block may not use an outer
identifier and then declare its own of the same name:

```{.pascal .error expect="before its declaration in this block"}
program shadow(output);
const n = 1;
procedure p;
const m = n;
      n = 2;
begin
end;
begin
   p
end.
```

A procedure or function must be declared before it is called; two
that call each other are made possible by `forward` (chapter 8).
