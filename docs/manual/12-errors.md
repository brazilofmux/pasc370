# Run-time errors

ISO 7185 calls an error what a program must not do, and leaves it to
the processor to say whether it is found (ISO 3.1).  This chapter is
what PASC370 finds, what it says, and what it does not find.

## What a program is told

An error found while an ISO program runs ends it.  What it wrote to
its text files is written out first; then `//SYSTERM` has the error,
the line it happened at, and the routines that were running:

```
pasc370: run-time error at line 5: index out of range
pasc370:   in INNER
pasc370:   called from MIDDLE at line 9
pasc370:   called from MIDDLE at line 9, 3 times
pasc370:   called from OUTER at line 13
pasc370:   called from the main program at line 17
```

Each line after the first is a routine and the line of the call that
was running in its caller.  The calls of a recursion that repeat the
same line are told once, with how many; the traceback stops at twenty
lines, saying how many more there were.  The step ends with return
code 12.

`//SYSTERM` is where the errors go, and PASCLG gives the GO step one
written to SYSOUT; a step of one's own should have one too, or the
errors are lost.  The program's output, on `//SYSPRINT`, has
everything written before the error.

## The errors found

| Message                                       | Turbo | When                                      |
|-----------------------------------------------|-------|-------------------------------------------|
| value out of range                            | 201   | an assignment or argument outside its subrange; `succ`, `pred`, `chr` outside the type (Turbo checks these where the result is assigned) |
| index out of range                            | 201   | an index outside the array's bounds        |
| set element out of range                      | 201   | an element outside the set's base type     |
| integer overflow                              | 215   | a result past `maxint` (ISO mode; Turbo's `{$Q+}`) |
| division by zero                              | 200   | `div` or `mod` by 0, or `/` by 0.0         |
| mod by a divisor that is not positive         | 200   | `i mod j` with `j < 0` (ISO 6.7.2.2)       |
| trunc of a number too large                   | 207   | `trunc` of a real outside the integers     |
| round of a number too large                   | 207   | `round` likewise                           |
| ln of a number not greater than zero          | 207   | `ln(x)`, `x <= 0`                          |
| sqrt of a negative number                     | 207   | `sqrt(x)`, `x < 0`                         |
| no case constant matches the selector         |       | a `case` with no label for the value (ISO mode) |
| nil pointer dereferenced                      | 204   | `p^` with `p` nil                          |
| dispose of nil                                | 204   | `dispose(p)` with `p` nil                  |
| dispose of storage not given by new, or disposed of already | 204 | a second `dispose` of the same variable |
| out of memory: the heap has met the stack     | 203   | `new` with no room left                    |
| stack overflow: the stack has met the heap    | 202   | a call with no room left: often a recursion without end |
| cannot open the file                          | 2     | `reset` of a file whose DD is missing, or a data set that is not there |
| reset of a file never written                 | 2     | `reset` of a temporary file nothing has written |
| file not open for reading                     | 104   | `read` or `get` of a file being written    |
| file not open for writing                     | 105   | `write` or `put` of a file being read      |
| read past the end of a file                   | 100   | a `read` or `get` when `eof` is true       |
| a digit was expected                          | 106   | `read` of a number when the input is not one |
| integer too large                             | 106   | `read` of an integer past `maxint`         |
| real too large                                | 205   | a real result past 7.2e75, or `exp` of more than 174.67; `read` of one (Turbo: 106) |
| put with the file buffer undefined            |       | `put` before the buffer variable is assigned |
| field width less than 1                       |       | `write(x:w)` with `w < 1`                  |
| fraction digits less than 1                   |       | `write(r:w:d)` with `d < 1`                |

The Turbo column is the error's TP number: section 12.4.

## Program interrupts and abends

A fault the hardware finds, a program interrupt, is caught and told
with the machine's registers, then the traceback:

```
pasc370: program interrupt 4 (protection) at PASCODE+60
R0  008A3400  R1  008A3400  R2  00000010  R3  00000001
R4  00000001  R5  0000000A  R6  000D4FD0  R7  000D51C0
R8  000A4CF8  R9  008A3F30  R10 008A3398  R11 000A6DDC
R12 000A5DDC  R13 000A5F38  R14 400A5EFA  R15 000A5DDC
pasc370:   in POKE
pasc370:   called from the main program at line 12
```

with return code 12.  PASC370's own checks find most errors before
the hardware would; what reaches an interrupt is mostly a program that
has stored through a pointer it should not have, as the one here did.
`PASCODE+60` is the instruction's place in the program's code, which the assembler
listing of PASCLG's ASM step finds.

An abend the program does not cause itself, a job that ran out of
time (S322) or was cancelled (S222), is told as

```
pasc370: the program ended with abend S322
```

after the program's files are closed, so that what it had written is
kept; the abend then ends the step as usual.

## Turbo mode

A Turbo program's run-time errors are TP's.  The program's exit
procedures run (`ExitProc`, `ExitCode` and `ErrorAddr` are TP's);
then, unless one cleared `ErrorAddr`, TP's message is written on
`output`,

```
Runtime error 201 at line 12.
```

with the line where TP has an address, and the step ends with the
error's number as its return code: 201 here.  There is no traceback.
With `{$R-}`, the default, ranges and indices are not checked, and
with `{$Q-}` integers wrap; with `{$I-}` an I/O error sets `IOResult`
in place of ending the program (section 9.6).  `RunError(n)` is an
error of the program's own, number `n`; `halt(n)` ends the program
without one, return code `n`.

A `case` without a label for its value does nothing in Turbo mode,
and the errors with no TP number in the table above end a Turbo
program as they end an ISO one.

## What is not found

These are errors in ISO's sense that PASC370 does not find.  A program
that commits one goes on, with whatever the storage holds:

- a variable used before anything is assigned to it (ISO 6.2.3.5);
- a function that returns without assigning its result, on a path
  the compiler cannot see is taken (one that assigns it nowhere is
  refused at compile time);
- a variant's field used when the tag says another variant is active
  (ISO 6.5.3.3);
- a pointer used after `dispose` of what it points to;
- a variable changed while a `with` or a `var` parameter is using it
  in a way ISO forbids (ISO 6.8.3.10).

## Return codes

| Return code | Meaning                                               |
|-------------|-------------------------------------------------------|
| 0           | the program ran to its end                            |
| 12          | an ISO program's run-time error, a program interrupt  |
| n           | `halt(n)`; a Turbo program's run-time error n         |
| S*xxx*      | an abend: the step's completion code                  |

The PASC step's own is 0, or 8 if the program had an error (section
2.4).
