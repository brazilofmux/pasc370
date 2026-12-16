# Statements

This chapter is ISO 6.8, statements.

## Simple statements

An assignment `v := e` evaluates the variable's indexes, then the
expression (section 1.3), and stores the value.  An integer may be
assigned to a real variable; nothing else changes type.  A value
assigned to a subrange is checked, and one outside it is caught.

A procedure statement calls a procedure (chapter 8).  A `goto`
statement is in section 7.5.  The empty statement does nothing, and
is what lets a `;` stand before `end`.

## Compound and conditional statements

`begin ... end` makes a sequence of statements one statement.

`if b then s1 else s2` runs one or the other.  An `else` belongs to
the nearest `if` that has none.

`case e of ... end` runs the statement whose label is the value of
`e`.  Its labels are constants of `e`'s type, each used once in the
statement.  ISO has no default: a value no label matches is an error,
and caught (ISO 6.8.3.5):

```
pasc370: run-time error at line 5: no case constant matches the selector
```

The era's extensions add `otherwise`, after the last case, for the
statements to run when no label matches (chapter 10).  Turbo mode
has TP's `else` there instead, and ranges as labels, such as `1..5`:

```{.pascal .compile .run}
{$MODE TURBO}
program tpcase;
var n: integer;
begin
   for n := 0 to 9 do
      case n of
         1..3: write('low ');
         4, 6: write('even ');
         5: write('five ')
      else
         write('- ')
      end;
   writeln
end.
```

```{.output}
- low low low even five even - - -
```

A Turbo `case` with no `else` and no matching label does nothing, as
in TP.  As in TP, too, Turbo mode does not refuse labels that repeat
or ranges that overlap: the first label that matches, in the order
written, is the one taken.  ISO mode refuses a label used twice.

## Repetitive statements

`while b do s` tests first; `repeat ... until b` tests after, so its
statements run at least once.

`for v := e1 to e2 do s` (or `downto`) evaluates `e1` and `e2` once,
before the loop, and runs `s` with `v` taking each value from one to
the other; if `e1` is past `e2`, `s` never runs.  `v` is a variable of
the block, of an ordinal type, and nothing in the loop may assign to
it: that is checked when the program is compiled (section 1.4).
After the loop its value is undefined (ISO 6.8.3.9): a program must
not use it.  Turbo mode, as TP, assigns both bounds to `v` before the
loop: a constant that does not fit `v` is refused, and another is cut
to its width, or an error under `{$R+}`.

The values a `for` over characters takes are every code between its
bounds, so in EBCDIC `'h' to 'j'` is not three characters but ten:

```{.pascal .compile .run}
program walk(output);
var c: char; n: integer;
begin
   n := 0;
   for c := 'h' to 'j' do n := n + 1;
   writeln(n:3);
   n := 0;
   for c := 'a' to 'z' do
      if c in ['a'..'i', 'j'..'r', 's'..'z'] then n := n + 1;
   writeln(n:3)
end.
```

```{.output}
 10
 26
```

The loop from `'a'` to `'z'` takes 41 codes, and the test picks out
the 26 that are letters: in EBCDIC the lower-case letters are three
runs, `'a'..'i'`, `'j'..'r'` and `'s'..'z'`, and the capitals three
more, `'A'..'I'`, `'J'..'R'`, `'S'..'Z'`.  `c in ['a'..'z']` is true
of 15 characters that are not letters.

Turbo mode adds Borland Pascal 7's `break`, which leaves the loop
it is in, and `continue`, which goes on to its next turn; and TP's
`exit`, which leaves the procedure or function.

## The with statement

`with r do s` lets the fields of the record `r` be named alone, with
no `r.` before them.  `r` is evaluated once, when the `with` begins: if it is `p^`,
the record is the one `p` pointed to then.  `with` statements may be
nested 32 deep.

## Goto

A label prefixes a statement, and `goto` goes to it.  The label must
prefix a statement of the statement sequence that contains the
`goto`, or of one that contains that: a `goto` may leave a loop, an
`if` or a compound statement, but may not go into one (ISO 6.8.1):

```{.pascal .error expect="goto into a statement"}
program into(output);
label 1;
var i: integer;
begin
   goto 1;
   for i := 1 to 3 do begin
1:    writeln(i)
   end
end.
```

A `goto` may also leave a procedure or function for a label of an
enclosing block (section 5.2).
