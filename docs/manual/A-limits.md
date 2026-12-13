# Appendix A: limits {-}

ISO 7185 leaves a processor's limits to the processor (ISO 5.1).  The
compiler's tables are of fixed size; a program that fills one is
refused with a message saying which.  These are the sizes.

## The compiler's tables {-}

| What                                              | Limit    |
|---------------------------------------------------|----------|
| characters in an identifier, all significant      | 250      |
| characters in a string constant                   | 1024     |
| characters of all identifiers in scope            | 200000   |
| identifiers in scope                              | 8000     |
| types, all the program                            | 4000     |
| formal parameters, all the program's routines     | 8000     |
| parameters in one routine's list                  | 64       |
| record fields, all the program's records          | 8000     |
| labels in scope                                   | 1000     |
| `goto`s to labels not yet defined                 | 1000     |
| case constants of the `case` statements open      | 4000     |
| real constants                                    | 4000     |
| nested scopes: the program and its routines       | 64       |
| nested `with` statements                          | 32       |
| nested `for` statements                           | 64       |
| nested loops, for `break` and `continue`          | 64       |
| pointer types naming a type not yet declared      | 200      |
| program parameters                                | 32       |
| Turbo units, one compilation's                    | 32       |
| statement sequences, all the program              | 200000   |

On MVS a source line is a card, read to column 80, so a string
constant there is at most 78 characters; a longer one is joined from
pieces with Turbo's `+`, or written in parts.  The host compiler reads
lines of any length.

## The program {-}

| What                                              | Limit                |
|---------------------------------------------------|----------------------|
| a set's elements                                  | ordinal values 0..255 |
| an array or record                                | less than 16 MB      |
| `integer` (ISO mode)                              | -2147483647..2147483647 |
| `real`                                            | about 5.4e-79..7.2e75, 15 to 16 digits |
| routines told by name in a traceback              | 4000                 |
| calls told by line in a traceback                 | 20000                |

A routine has no limit on its size: past what one base register
reaches, the compiler divides its code into segments of its own.  The
calls past the 20000th, and calls in a separately compiled segment or
unit, are told in a traceback without their line.

## Storage {-}

The program's stack and heap share one area: the largest free area of
the GO step's region, less 512 KB that the run-time library keeps for
its own buffers.  The stack grows down from its top and the heap up
from its bottom; when they meet, the program ends with *stack
overflow* or *out of memory* (chapter 12).  PASCLG's GO step has
`REGION=8192K`; a program that needs more says so on the EXEC:

```
//RUN      EXEC PASCLG,MEM=BIGSORT,REGION.GO=12288K
```

The compiler itself needs about 3.6 MB of stack for its tables, and
PASCLG's PASC step has 8192K.
