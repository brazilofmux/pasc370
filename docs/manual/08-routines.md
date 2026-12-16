# Procedures and functions

This chapter is ISO 6.6, procedure and function declarations, and the
parameters of 6.6.3.

## Declarations

A procedure or function is declared in a block, after its variables,
and is known from its heading on, so it can call itself.  Two that
call each other are written with `forward`: the first heading is
given in full, followed by `forward`, and the body later under the
name alone (ISO 6.6.1):

```{.pascal .compile}
program mutual(output);
function odd2(n: integer): boolean; forward;
function even2(n: integer): boolean;
begin
   if n = 0 then even2 := true else even2 := odd2(n - 1)
end;
function odd2;
begin
   if n = 0 then odd2 := false else odd2 := even2(n - 1)
end;
begin
   writeln(even2(10))
end.
```

Procedures and functions nest to any depth up to 64 scopes, and a
nested one reaches the variables of those around it.  Recursion is
limited only by the stack: a deep enough recursion ends with *stack
overflow*, and its traceback counts the repeated calls rather than
listing them (chapter 12).

A function's result is assigned to its name in its body.  In ISO mode
the result is a simple type or a pointer (ISO 6.6.2); a function
that assigns its result nowhere is refused, and one that ends without
assigning it on the path it took returns whatever was there (section
1.4).

## Parameters

A *value* parameter is a copy of the argument, which can be any
expression of a compatible type.  A *variable* parameter, `var`, is
the argument itself, which must be a variable; neither a field of a
packed record nor a component of a packed array may be one (ISO
6.6.3.3).  It is the innermost structure that counts: an element of an
unpacked array that is a field of a packed record may.  Turbo mode, as
TP, allows them all.  Arguments are evaluated first to last (section 1.3).

A procedure or function may itself be a parameter, its heading
written in the parameter list.  The argument may be a routine nested
in another, and when it is called it reaches the variables of the
activation that passed it:

```{.pascal .compile .run}
program passing(output);
procedure apply(function f(x: integer): integer; n: integer);
begin
   writeln(f(n):4)
end;
procedure outer(base: integer);
   function addbase(x: integer): integer;
   begin
      addbase := x + base
   end;
begin
   apply(addbase, 5)
end;
begin
   outer(100);
   outer(200)
end.
```

```{.output}
 105
 205
```

A list holds up to 64 parameters.

## Conformant arrays

ISO level 1's conformant array parameters take arrays of any bounds
of the given index type.  The bound identifiers are values in the
routine; the array is a `var` parameter or a value one, and packed or
not, and may have more than one dimension:

```{.pascal .compile .run}
program conform(output);
var a: array [1..3] of integer; b: array [-2..2] of integer;
    k: integer;
function sum(var x: array [lo..hi: integer] of integer): integer;
var i, s: integer;
begin
   s := 0;
   for i := lo to hi do s := s + x[i];
   sum := s
end;
procedure backward(s: packed array [lo..hi: integer] of char);
var i: integer;
begin
   for i := hi downto lo do write(s[i]);
   writeln
end;
begin
   for k := 1 to 3 do a[k] := k;
   for k := -2 to 2 do b[k] := k * 10 + 1;
   writeln(sum(a):4, sum(b):4);
   backward('hello')
end.
```

```{.output}
   6   5
olleh
```

## Directives

`forward` is ISO's.  The era's extensions add `external`, for a
routine of a separately compiled segment, and `fortran`, for one
written in FORTRAN, COBOL or assembler (chapter 10).

## Turbo Pascal's parameters

Turbo mode has TP's parameters as well as ISO's: `const` parameters,
passed as `var` ones are but not to be assigned; untyped `var`
parameters, `var buf`, taking a variable of any type, for `move`,
`fillchar` and the like; BP 7's open arrays, `array of integer`,
indexed from 0 to `high(a)`; and procedural types, whose variables
hold a procedure or function declared at the outermost level.

```{.pascal .compile .run}
{$MODE TURBO}
program tpparms;
type fn = function(x: integer): integer;
var g: fn; s: string; arr: array [5..8] of integer; i: integer;
function dbl(x: integer): integer; far;
begin
   dbl := 2 * x
end;
function greet(const who: string): string;
begin
   greet := 'hi ' + who
end;
procedure total(const a: array of integer);
var i, t: integer;
begin
   t := 0;
   for i := low(a) to high(a) do t := t + a[i];
   writeln(t, ' ', high(a))
end;
begin
   g := dbl;
   writeln(g(21), ' ', greet('there'));
   for i := 5 to 8 do arr[i] := i - 4;
   total(arr)
end.
```

```{.output}
42 hi there
10 3
```

A heading may be written again in full at the body, after `forward`
or in a unit's implementation, and must then be the same as before,
parameter names included.  A Turbo function may also return a string.
`exit` leaves a procedure or function at once.
