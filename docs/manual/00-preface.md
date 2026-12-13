# Preface {-}

PASC370 is a Pascal compiler for MVS 3.8j.  It runs on MVS itself,
as the load module PASC370 in the procedures PASCLG and PASCC, and on
Linux, macOS and Windows as `pasc370`, the host compiler.  The two are
the same program and write the same assembler, byte for byte.  The
assembler goes to the system's own IFOX00.  The system's linkage
editor makes the load module, taking what the program calls from
PASCRT, PASC370's run-time library.

This manual describes the language PASC370 accepts and what its
programs do.  It is written for someone who already knows Pascal,
whether from the standard, from Turbo Pascal, or from the Pascal
compilers IBM shops ran in the early 1980s.  It is not a tutorial.

**This manual is a draft,** and PASC370 is alpha: it is complete for
what it sets out to do, and it is still changing as use finds its
bugs.  The manual's chapters are being written one at a time.  Where
the manual and the compiler disagree, report it, and say which one
you think is wrong.

## Three languages {-}

Three definitions of Pascal matter here, and this manual names them
throughout:

ISO 7185
:   ISO 7185:1990, *Information technology -- Programming languages
    -- Pascal*, at level 1, which adds conformant array parameters
    to level 0.  It is the language PASC370 compiles by default, and
    on a matter of meaning the standard's text decides wherever it
    speaks.

The era's extensions
:   What Pascal/VS and Stanford Pascal gave an MVS shop of 1979-82:
    `otherwise` in a `case`, separately compiled segments, calls to
    FORTRAN, COBOL and assembler, any file bound to a DD by name.
    None of them is recognised until a comment `(*$E+*)` turns them
    on, and none changes what a standard program means.

Turbo Pascal
:   Turbo Pascal 5.5, with what Borland Pascal 7 added that its
    programs use: units, objects, strings, typed constants, and the
    Dos, Strings, Printer and Objects units.  A source that begins
    `{$MODE TURBO}` is Turbo Pascal, and its programs print what
    Turbo Pascal prints, measured against TP itself.

The two modes are two languages, as they were two compilers: in ISO
mode a Turbo word is an ordinary identifier, and in Turbo mode
Turbo's rules apply where they differ from the standard's.  Chapter 1
lists where PASC370 differs from each of them, and from the
hardware's point of view: characters are EBCDIC and `real` is
System/370 hexadecimal floating point.

## How this manual is checked {-}

Every example marked as a program in this manual is compiled by the
host compiler each time PASC370's tests run (`make test`, through
`bench/manual.py check`), and held to what the text says it does:
compiled without a message, or refused with the message the text
quotes.  The examples marked to run are built and run on MVS 3.8j
under TK5 (`make manual-run`), and what each writes is compared, line
for line, with the output printed after it:

```{.pascal .compile .run}
program hello(output);
begin
   writeln('Hello from PASC370.')
end.
```

```{.output}
Hello from PASC370.
```

A fragment, a few lines out of a program, is shown but not compiled.

## Typography {-}

Words of the language are in `code`, as are names of data sets, DD
statements and procedures.  Section numbers in the form ISO 6.8.3.5
are ISO 7185:1990's.
