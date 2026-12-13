# Expressions

This chapter is ISO 6.7, expressions, and 6.6.6, the required
functions.

## Operators and precedence

ISO Pascal has four levels of precedence, highest first:

| level | operators |
|-------|-----------|
| 1     | `not` |
| 2     | `*` `/` `div` `mod` `and` |
| 3     | `+` `-` `or` |
| 4     | `=` `<>` `<` `>` `<=` `>=` `in` |

Operators of one level are taken left to right.  Because `and` binds
tighter than `<`, a comparison joined to another needs parentheses:
`(a < b) and (c < d)`.

A sign may begin a simple expression, and only there: `-x * y` is
`-(x * y)`, and `7 div -2` is refused; it is written `7 div (-2)`.

```{.pascal .error expect="expression expected"}
program sign(output);
begin
   writeln(7 div -2)
end.
```

Turbo mode adds `shl`, `shr` and `xor`, and `not`, `and`, `or` and
`xor` on integers bit by bit; `shl`, `shr` are at level 2 and `xor` at
level 3, as in TP.

## Integer arithmetic

`+`, `-`, `*` and `div` of integers are integers.  `div` truncates
toward zero.  `i mod j` is the remainder that is never negative, and
`j` must be positive (ISO 6.7.2.2): `(-7) mod 3` is 2, and `7 mod 0`
and `7 mod (-3)` are errors, and caught.  `-7 mod 3` is `-(7 mod 3)`,
-1, by the precedence above.  A result outside `-maxint..maxint` is an
error, and caught: PASC370 does not let an integer wrap.

```{.pascal .compile .run}
program intdiv(output);
begin
   writeln(7 div 2:3, (-7) div 2:3, 7 div (-2):3);
   writeln(7 mod 3:3, (-7) mod 3:3, -7 mod 3:3)
end.
```

```{.output}
  3 -3 -3
  1  2 -1
```

## Real arithmetic

`/` always gives a real, even of two integers: `7 / 2` is 3.5.  When
one operand of `+`, `-`, `*` or a comparison is real and the other
integer, the integer is converted.  Real arithmetic is the hardware's
(section 1.5), and a result too large for it is a program interrupt
that ends the program; dividing by zero is caught as an error.

`trunc(x)` is `x` with its fraction dropped, toward zero.  `round(x)`
is the nearest integer, a half away from zero (ISO 6.6.6.3):
`round(2.5)` is 3 and `round(-2.5)` is -3.  Either is an error, and
caught, when the result is not an integer.

```{.pascal .compile .run}
program rounding(output);
begin
   writeln(round(0.5):3, round(1.5):3, round(-0.5):3, round(-1.5):3);
   writeln(trunc(1.9):3, trunc(-1.9):3, 7 / 2:6:2)
end.
```

```{.output}
  1  2 -1 -2
  1 -1  3.50
```

## Boolean operators

`and` and `or` evaluate their left operand first and their right
operand only if the left does not decide the result: `false and x` is
`false` and `true or x` is `true` without `x` being evaluated.  ISO
permits this (6.7.2.1, whose note says the operands "may not both be
evaluated"), and it lets a test guard the one after it:

```{.pascal .compile .run}
program guard(output);
type node = record value: integer end;
var p: ^node;
begin
   p := nil;
   if (p <> nil) and (p^.value = 1) then writeln('one')
   else writeln('no node')
end.
```

```{.output}
no node
```

A program that counts on both operands being evaluated, for a
function's side effect, does not get it.  Turbo mode is the same,
which is TP's default; `{$B+}` makes it evaluate both, as TP's does.

## Comparisons

Numbers compare by value, and characters and strings by their EBCDIC
codes: lower case before upper case, both before the digits (section
1.5).  Strings are compared character by character from the left, and
must be the same length.

Enumerated values compare by their order; Booleans as `false <
true`.  Sets compare with `=` and `<>`, `<=` (is a subset of) and
`>=` (is a superset of), and `in` tests a member.  Pointers compare
with `=` and `<>` only.

## The required functions

ISO 6.6.6's functions, with what they do here:

| function | result |
|----------|--------|
| `abs(x)`, `sqr(x)` | of the type of `x`; `sqr` of an integer too large is caught |
| `sin`, `cos`, `exp`, `ln`, `sqrt`, `arctan` | real; `ln` of a number not positive and `sqrt` of a negative one are caught |
| `trunc(x)`, `round(x)` | integer, as above |
| `ord(x)` | the ordinal number: a character's EBCDIC code |
| `chr(i)` | the character with code `i`; `i` outside 0..255 is caught |
| `succ(x)`, `pred(x)` | the next and previous value; past either end, caught |
| `odd(i)` | whether `i` is odd, negative `i` too |
| `eof(f)`, `eoln(f)` | chapter 9 |

## Turbo Pascal's arithmetic

In Turbo mode integers are TP's types (section 4.8), and arithmetic is
TP's: operands are widened to the larger of their types and at least
`integer`, and a result that does not fit wraps, with no error unless
`{$Q+}` asks for one.  `30000 + 30000` in `integer` is -5536.  `shl`
and `shr` shift the operand's own width, `shr` filling with zeros.  A
constant expression is worked in 32 bits, as TP 5.5 works it: with
`i` an `integer` holding -16, `i shr 2` is 16380, but the constant
`-16 shr 2` is 1073741820, in TP as here.

```{.pascal .compile .run}
{$MODE TURBO}
program tpwrap;
var i: integer; b: byte;
begin
   i := 30000; i := i + i;
   b := 200;
   writeln(i, ' ', b + b);
   i := -16;
   writeln(i shr 2, ' ', i shl 1, ' ', 6 xor 3, ' ', not 0)
end.
```

```{.output}
-5536 400
16380 -32 5 -1
```

TP's functions on numbers, `frac`, `int`, `pi`, `random`, `hi`, `lo`,
`swap` and the rest, are in chapter 11.
