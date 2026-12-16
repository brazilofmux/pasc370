
{ -------------------------------------------- s370/gen.pas: emitting }

{ S/370 assembler for IFOX00 (and as370 on a host).

  Registers.  R13 holds CSAVE, one save area for calls into the C
  run-time, and never changes: such a call is LA 1,plist / L 15,=V(name)
  / BALR 14,15, and the callee's STM/LM keeps R2-R12.  CSAVE heads
  PASGLOB, so a program-level variable is offset(13) when it lies
  within 4K of PASGLOB, and =A(PASGLOB+offset) past that.  R12 and R11
  are the code bases of the routine being run (8K), R10 its frame, R9
  the stack pointer, R0, R1, R14 and R15 scratch, never live across a
  g* call.  Expressions are evaluated in slots, used as a stack: a
  general slot j is register 2 + j mod 7, a floating one FPR
  2 * (j mod 4).  When an eighth general slot (fifth floating) is
  taken, the one 7 (4) below goes to its home in the frame, and comes
  back when the slot above it is freed.  So which slots are in
  registers depends only on how many are in use, and a branch must
  leave as many in use as its target has: the routines here that
  branch free first, with loads, which keep the condition code.  An
  item's r is the register: 2..8, or
  16 + f for FPR f.

  Frames.  The stack grows down.  A routine's frame top is the stack
  pointer at its call; the arguments lie above it, word k at top + 4k.
  R10 holds top - bias, so p7's negative frame offsets and the arguments
  are displacements from R10.  Below the top: the caller's R10..R14 (STM
  10,14), the static link, a function's result, the slots' homes, then
  the locals.

  Calls.  The caller stores the argument words below the stack pointer,
  passes the static link in R0, and BALRs with R14; the callee's exit
  restores R10..R14 with one LM.  A function's value comes back in R15,
  a real in R0:R1.  Program-level variables are static, in PASDATA;
  constants too.  Literals (=F, =A) go in each routine's own pool. }

{ the upper case of a lower-case letter, whatever the character set }
function upc(c: char): char;
var
   lows, ups: packed array [1..26] of char;
   i: integer;
begin
   lows := 'abcdefghijklmnopqrstuvwxyz';
   ups := 'ABCDEFGHIJKLMNOPQRSTUVWXYZ';
   upc := c;
   for i := 1 to 26 do
      if lows[i] = c then upc := ups[i]
end;

{ a CSECT's or external name, without its trailing blanks }
procedure wcsname(var f: text; var n: opname);
var
   k: integer;
begin
   for k := 1 to 8 do
      if n[k] <> ' ' then write(f, n[k])
end;

procedure wsect(var n: opname);
var
   k: integer;
begin
   for k := 1 to 8 do write(cod, n[k]);
   writeln(cod, ' CSECT')
end;

{ the name s is known by outside: a segment's routine, its own name in
  upper case cut to extlen; a Turbo unit's export, '@', the unit's name
  cut to four, and its place in the interface in three digits (the
  unit's initialisation 000) -- eight characters, the linkage editor's }
procedure wextname(s: integer);
var
   k, n, u, v: integer;
   c: char;
begin
   u := syms[s].unit;
   if u = 0 then begin
      n := syms[s].len;
      if n > extlen then n := extlen;
      for k := 0 to n - 1 do begin
         c := upc(pool[syms[s].name + k]);
         if c = '.' then c := '#';   { a method's: type.method }
         write(cod, c)
      end
   end else begin
      write(cod, '@');
      n := ulen[u];
      if n > 4 then n := 4;
      for k := 0 to n - 1 do begin
         c := upc(parpool[uname[u] + k]);
         if c = '_' then c := '#';
         write(cod, c)
      end;
      v := syms[s].uord;
      write(cod, v div 100 mod 10:1, v div 10 mod 10:1, v mod 10:1)
   end
end;

{ how many characters wextname writes }
function extnlen(s: integer): integer;
var
   n: integer;
begin
   if syms[s].unit = 0 then begin
      n := syms[s].len;
      if n > extlen then n := extlen
   end else begin
      n := ulen[syms[s].unit];
      if n > 4 then n := 4;
      n := n + 4
   end;
   extnlen := n
end;

function ndigits(n: integer): integer;
var
   k: integer;
begin
   k := 1;
   while n >= 10 do begin
      n := n div 10;
      k := k + 1
   end;
   ndigits := k
end;

procedure wname(o: opname);
var
   i: integer;
begin
   i := 1;
   while i <= 8 do
      if o[i] = ' ' then
         i := 9
      else begin
         write(cod, o[i]);
         i := i + 1
      end
end;

{ a run-time routine's external name: C's, as cc370 spells it }
procedure wrtname(o: opname);
var
   i: integer;
   c: char;
begin
   i := 1;
   while i <= 8 do begin
      c := o[i];
      if c = ' ' then
         i := 9
      else begin
         if c = '_' then write(cod, '@')
         else write(cod, upc(c));
         i := i + 1
      end
   end
end;

{ an instruction: the operation in column 10, operands from 16 }
{ a pseudo-operation: no instruction, never the start of a segment }
procedure wps(o: opname);
begin
   write(cod, '         ', o: 6)
end;

{ an instruction.  Held in cod, its line begins with its offset in the
  routine, pc, for gflush to place segments by: '!pc ', or '~pc ' when
  the next instruction must stay in its segment (a branch to *+n) }
procedure wop(o: opname);
begin
   if nobrk then write(cod, '~') else write(cod, '!');
   nobrk := false;
   write(cod, pc:1, ' ', '         ', o: 6)
end;

procedure wlab(n: integer);
begin
   write(cod, 'L', n:1)
end;

{ label n defined here }
procedure glabel(lab: integer);
begin
   wlab(lab);
   write(cod, ' ': 8 - ndigits(lab));
   writeln(cod, 'DS    0H')
end;

function gnewlabel: integer;
begin
   labcnt := labcnt + 1;
   gnewlabel := labcnt
end;

function gregs: integer;
begin
   gregs := rh
end;

function gpc: integer;
begin
   gpc := pc
end;

{ the name of routine s, as a comment; cut to fit IFOX00's card, whose
  column 72 marks a continuation }
procedure gcomment(s: integer);
var
   k, n: integer;
begin
   write(cod, '* ');
   n := syms[s].len;
   if n > 60 then n := 60;
   for k := 0 to n - 1 do write(cod, pool[syms[s].name + k]);
   writeln(cod)
end;

{ o r1,r2 }
procedure rr(o: opname; a, b: integer);
begin
   wop(o);
   writeln(cod, a:1, ',', b:1);
   pc := pc + 2
end;

{ o r,d(x,b) }
procedure rx(o: opname; r, d, x, b: integer);
begin
   wop(o);
   write(cod, r:1, ',', d:1);
   if x <> 0 then writeln(cod, '(', x:1, ',', b:1, ')')
   else if b <> 0 then writeln(cod, '(,', b:1, ')')
   else writeln(cod);
   pc := pc + 4
end;

procedure rf(o: opname; r, v: integer); forward;

{ o r,d(b), d of any size: past 4095 it goes in an index register, r
  itself for a load, else R14 }
procedure rxd(o: opname; r, d, b: integer);
var
   x: integer;
begin
   if d <= 4095 then rx(o, r, d, 0, b)
   else begin
      x := 14;
      if (o = 'L       ') or (o = 'LA      ') then
         if (r <> 0) and (r <> b) then x := r;
      rf('L       ', x, d);
      rx(o, r, 0, x, b)
   end
end;

{ o r,=F'v' }
procedure rf;
begin
   wop(o);
   writeln(cod, r:1, ',=F''', v:1, '''');
   pc := pc + 8
end;

{ o r1,r3,d(b), as STM and LM }
procedure rs(o: opname; a, c, d, b: integer);
begin
   wop(o);
   writeln(cod, a:1, ',', c:1, ',', d:1, '(', b:1, ')');
   pc := pc + 4
end;

{ a shift: o r,n }
procedure sh(o: opname; r, n: integer);
begin
   wop(o);
   writeln(cod, r:1, ',', n:1);
   pc := pc + 4
end;

{ o d1(n,b1),d2(b2), n bytes, 1 to 256 }
procedure ss(o: opname; d1, n, b1, d2, b2: integer);
begin
   wop(o);
   writeln(cod, d1:1, '(', n:1, ',', b1:1, '),', d2:1, '(', b2:1, ')');
   pc := pc + 6
end;

{ BC mask,label: held as '%pc mask label', for gflush to make far when
  the label is in another segment }
procedure bc(mask, lab: integer);
begin
   writeln(cod, '%', pc:1, ' ', mask:1, ' ', lab:1);
   pc := pc + 4
end;

procedure gjump(lab: integer);
begin
   bc(15, lab)
end;

{ r := v }
procedure loadimm(r, v: integer);
begin
   if v = 0 then rr('SLR     ', r, r)
   else if (v > 0) and (v < 4096) then rx('LA      ', r, v, 0, 0)
   else rf('L       ', r, v)
end;

{ r := r + v, with no overflow check }
procedure addimm(r, v: integer);
begin
   if v = 0 then
   else if v = -1 then rr('BCTR    ', r, 0)
   else rf('A       ', r, v)
end;

{ the run-time error code, at the line of the last symbol taken in
  (prevline: symline is already the next one's, which may be on the
  line after the statement): a stub that never returns }
procedure grterror(code: integer);
begin
   rx('L       ', 15, cerr, 0, 13);
   rr('BALR    ', 14, 15);
   wps('DC      ');
   writeln(cod, 'AL1(', code:1, '),AL3(', prevline:1, ')');
   pc := pc + 4
end;

{ the error unless the condition code is in mask }
procedure gerrunless(mask, code: integer);
var
   lab: integer;
begin
   lab := gnewlabel;
   bc(mask, lab);
   grterror(code);
   glabel(lab)
end;

{ call run-time routine o; its parameter list is at cplist(13) }
procedure gretmark(line: integer); forward;

{ a call into the run-time: its return point and line in PASLINE too,
  so an error the run-time finds (a digit expected, a field width)
  says the line it was called from }
procedure callc(o: opname);
begin
   rx('LA      ', 1, cplist, 0, 13);
   wop('L       ');
   write(cod, '15,=V(');
   wrtname(o);
   writeln(cod, ')');
   pc := pc + 8;
   rr('BALR    ', 14, 15);
   gretmark(prevline)
end;

{ ------------------------------------------- what the target decides }

{ Big numbers, for real constants: exact, so a constant comes out the
  same whatever machine the compiler runs on. }

{ drop high zero digits }
procedure bntrim(var a: bignum);
var
   done: boolean;
begin
   done := false;
   while not done do
      if a.n = 0 then done := true
      else if a.d[a.n] = 0 then a.n := a.n - 1
      else done := true
end;

procedure bnset(var a: bignum; v: integer);
begin
   a.n := 0;
   while v > 0 do begin
      a.n := a.n + 1;
      a.d[a.n] := v mod 32768;
      v := v div 32768
   end
end;

{ a := a * k + c, k and c below 32768 }
procedure bnmuladd(var a: bignum; k, c: integer);
var
   i, t: integer;
begin
   for i := 1 to a.n do begin
      t := a.d[i] * k + c;
      a.d[i] := t mod 32768;
      c := t div 32768
   end;
   if c > 0 then begin
      if a.n = bnmax then error(45);
      a.n := a.n + 1;
      a.d[a.n] := c
   end
end;

procedure bnshr1(var a: bignum);
var
   i, c: integer;
begin
   c := 0;
   for i := a.n downto 1 do begin
      a.d[i] := a.d[i] + c * 32768;
      c := a.d[i] mod 2;
      a.d[i] := a.d[i] div 2
   end;
   bntrim(a)
end;

function bnbits(var a: bignum): integer;
var
   t, k: integer;
begin
   if a.n = 0 then
      bnbits := 0
   else begin
      t := a.d[a.n];
      k := 0;
      while t > 0 do begin
         t := t div 2;
         k := k + 1
      end;
      bnbits := 15 * (a.n - 1) + k
   end
end;

{ a < b: -1, a = b: 0, a > b: 1 }
function bncmp(var a, b: bignum): integer;
var
   i, r: integer;
begin
   if a.n <> b.n then begin
      if a.n < b.n then bncmp := -1 else bncmp := 1
   end else begin
      r := 0;
      i := a.n;
      while (r = 0) and (i >= 1) do begin
         if a.d[i] < b.d[i] then r := -1
         else if a.d[i] > b.d[i] then r := 1;
         i := i - 1
      end;
      bncmp := r
   end
end;

{ a := a - b, a >= b }
procedure bnsub(var a, b: bignum);
var
   i, t, c: integer;
begin
   c := 0;
   for i := 1 to a.n do begin
      t := a.d[i] - c;
      if i <= b.n then t := t - b.d[i];
      if t < 0 then begin
         t := t + 32768;
         c := 1
      end else
         c := 0;
      a.d[i] := t
   end;
   bntrim(a)
end;

{ floor(a / b), b > 0 }
function fdiv(a, b: integer): integer;
begin
   if a >= 0 then fdiv := a div b
   else fdiv := -((-a + b - 1) div b)
end;

{ The hexadecimal floating-point long nearest num / den (num and den
  above 0), negated if neg, rounded to even: its entry in reals }
function hfpquot(var num, den: bignum; neg: boolean): integer;
var
   q: array [0..64] of boolean;
   fb: array [0..56] of boolean;
   i, s, l, t, m, x, c0, c1, c2, c3, p: integer;
   sticky, up, carry: boolean;
begin
   c0 := 0;
   c1 := 0;
   c2 := 0;
   c3 := 0;
   { the quotient num / den * 2^s has 61 or 62 bits }
   s := 61 - (bnbits(num) - bnbits(den));
   if s > 0 then
      for i := 1 to s do bnmuladd(num, 2, 0)
   else
      for i := 1 to -s do bnmuladd(den, 2, 0);
   for i := 1 to 63 do bnmuladd(den, 2, 0);
   for i := 63 downto 0 do begin
      if bncmp(num, den) >= 0 then begin
         bnsub(num, den);
         q[i] := true
      end else
         q[i] := false;
      bnshr1(den)
   end;
   q[64] := false;
   sticky := num.n > 0;
   l := 64;
   while not q[l] do l := l - 1;
   l := l + 1;
   { the value is q * 2^-s, of l - s bits before the binary point;
     the fraction keeps 53 to 56 of them, t (a multiple of 4) is the
     binary exponent of its lowest bit, m the bits of q dropped }
   t := -4 * fdiv(-(l - s - 56), 4);
   m := t + s;
   for i := 0 to 55 do fb[i] := q[m + i];
   fb[56] := false;
   for i := 0 to m - 2 do
      if q[i] then sticky := true;
   up := false;
   if q[m - 1] then
      if sticky or fb[0] then up := true;
   if up then begin
      carry := true;
      i := 0;
      while carry and (i <= 56) do begin
         fb[i] := not fb[i];
         carry := not fb[i];
         i := i + 1
      end;
      if fb[56] then begin
         for i := 0 to 56 do fb[i] := false;
         fb[52] := true;
         t := t + 4
      end
   end;
   x := t div 4 + 78;
   if x > 127 then error(45);
   if x >= 0 then begin
      p := 1;
      for i := 0 to 15 do begin
         if fb[i] then c0 := c0 + p;
         if fb[i + 16] then c1 := c1 + p;
         if fb[i + 32] then c2 := c2 + p;
         p := p * 2
      end;
      p := 1;
      for i := 48 to 55 do begin
         if fb[i] then c3 := c3 + p;
         p := p * 2
      end;
      c3 := c3 + x * 256;
      if neg then c3 := c3 + 32768
   end;
   hfpquot := newreal(c0, c1, c2, c3)
end;

{ The hexadecimal floating-point long nearest realdig[1..realnd] *
  10^e10, negated if neg, rounded to even: its entry in reals.  The
  realrec holds its 64 bits, c3 the highest 16 (sign, excess-64 exponent
  of 16, the fraction's first two hex digits). }
function gcreal(neg: boolean; e10: integer): integer;
var
   num, den: bignum;
   first, i: integer;
   zero: boolean;
begin
   first := 1;
   while (first < realnd) and (realdig[first] = 0) do
      first := first + 1;
   zero := realdig[first] = 0;
   if not zero then
      if realnd - first + 1 + e10 > 77 then error(45)
      else if realnd - first + 1 + e10 < -80 then zero := true;
   if not zero then begin
      bnset(num, 0);
      for i := first to realnd do bnmuladd(num, 10, realdig[i]);
      bnset(den, 1);
      if e10 >= 0 then
         for i := 1 to e10 do bnmuladd(num, 10, 0)
      else
         for i := 1 to -e10 do bnmuladd(den, 10, 0);
      gcreal := hfpquot(num, den, neg)
   end else
      gcreal := newreal(0, 0, 0, 0)
end;

{ a := a + b }
procedure bnadd(var a, b: bignum);
var
   i, t, c, n: integer;
begin
   n := a.n;
   if b.n > n then n := b.n;
   c := 0;
   for i := 1 to n do begin
      t := c;
      if i <= a.n then t := t + a.d[i];
      if i <= b.n then t := t + b.d[i];
      a.d[i] := t mod 32768;
      c := t div 32768
   end;
   a.n := n;
   if c > 0 then begin
      if a.n = bnmax then error(45);
      a.n := a.n + 1;
      a.d[a.n] := c
   end
end;

{ c := a * b }
procedure bnmul(var a, b, c: bignum);
var
   i, j, t, k: integer;
begin
   c.n := a.n + b.n;
   if c.n > bnmax then error(45);
   for i := 1 to c.n do c.d[i] := 0;
   for i := 1 to a.n do begin
      k := 0;
      for j := 1 to b.n do begin
         t := c.d[i + j - 1] + a.d[i] * b.d[j] + k;
         c.d[i + j - 1] := t mod 32768;
         k := t div 32768
      end;
      j := i + b.n;
      while k > 0 do begin
         t := c.d[j] + k;
         c.d[j] := t mod 32768;
         k := t div 32768;
         j := j + 1
      end
   end;
   bntrim(c)
end;

{ real constant i as its fraction f, 14 hexadecimal digits (an integer),
  its exponent e and its sign: the value is f * 16^(e - 78) }
procedure realparts(i: integer; var f: bignum; var e: integer;
                    var neg: boolean);
var
   k, v: integer;
begin
   neg := reals[i].c3 >= 32768;
   e := reals[i].c3 div 256 mod 128;
   bnset(f, 0);
   v := reals[i].c3 mod 256;
   bnmuladd(f, 16, v div 16);
   bnmuladd(f, 16, v mod 16);
   v := reals[i].c2;
   for k := 1 to 4 do begin
      bnmuladd(f, 16, v div 4096);
      v := v mod 4096 * 16
   end;
   v := reals[i].c1;
   for k := 1 to 4 do begin
      bnmuladd(f, 16, v div 4096);
      v := v mod 4096 * 16
   end;
   v := reals[i].c0;
   for k := 1 to 4 do begin
      bnmuladd(f, 16, v div 4096);
      v := v mod 4096 * 16
   end
end;

{ num * 16^n (n above 0) or den * 16^-n }
procedure bnscale(var num, den: bignum; n: integer);
var
   i: integer;
begin
   if n > 0 then
      for i := 1 to n do bnmuladd(num, 16, 0)
   else
      for i := 1 to -n do bnmuladd(den, 16, 0)
end;

{ Turbo's constant expressions: a op b, real constants a and b, worked
  exactly and rounded once to the nearest, as a literal is }
function gcrealop(op: symbol; a, b: integer): integer;
var
   fa, fb, num, den: bignum;
   ea, eb, e, i, n: integer;
   na, nb, neg: boolean;
begin
   realparts(a, fa, ea, na);
   realparts(b, fb, eb, nb);
   bnset(den, 1);
   if (op = splus) or (op = sminus) then begin
      if op = sminus then nb := not nb;
      if fa.n = 0 then ea := eb;
      if fb.n = 0 then eb := ea;
      e := ea;
      if eb < e then e := eb;
      for i := 1 to ea - e do bnmuladd(fa, 16, 0);
      for i := 1 to eb - e do bnmuladd(fb, 16, 0);
      if na = nb then begin
         num := fa;
         bnadd(num, fb);
         neg := na
      end else if bncmp(fa, fb) >= 0 then begin
         num := fa;
         bnsub(num, fb);
         neg := na
      end else begin
         num := fb;
         bnsub(num, fa);
         neg := nb
      end;
      bnscale(num, den, e - 78)
   end else if op = sstar then begin
      bnmul(fa, fb, num);
      neg := na <> nb;
      bnscale(num, den, ea + eb - 156)
   end else begin
      if fb.n = 0 then error(44);
      num := fa;
      den := fb;
      neg := na <> nb;
      bnscale(num, den, ea - eb)
   end;
   { a result too large is told at the line of the last operand }
   i := symline;
   n := symfile;
   atprev;
   if num.n = 0 then gcrealop := newreal(0, 0, 0, 0)
   else gcrealop := hfpquot(num, den, neg);
   symline := i;
   symfile := n
end;

{ Turbo's constant trunc (rnd false) or round of real constant i, from
  its hexadecimal digits; kept negative, which reaches one further }
function gcrealtoint(i: integer; rnd: boolean): integer;
var
   k, n, d, v, w: integer;
begin
   n := reals[i].c3 div 256 mod 128 - 64;   { digits before the point }
   v := 0;
   if n > 8 then overflow;
   if n >= 0 then
      for k := 0 to n do begin
         { digit k, from 0, of the fraction's fourteen }
         if k < 2 then w := reals[i].c3 mod 256 * 256
         else if k < 6 then w := reals[i].c2
         else w := reals[i].c1;
         if k < 2 then d := k else d := (k - 2) mod 4;
         while d > 0 do begin
            w := w mod 4096 * 16;
            d := d - 1
         end;
         d := w div 4096;
         if k = n then begin
            if not rnd or (d < 8) then d := 0 else d := 1
         end else begin
            if v < -134217728 then overflow;
            v := v * 16
         end;
         if v < -maxint - 1 + d then overflow;
         v := v - d
      end;
   if reals[i].c3 < 32768 then begin
      if v < -maxint then overflow;
      v := -v
   end;
   gcrealtoint := v
end;

{ real constant i without its sign }
function gcrealabs(i: integer): integer;
begin
   if reals[i].c3 >= 32768 then
      gcrealabs := newreal(reals[i].c0, reals[i].c1, reals[i].c2,
                           reals[i].c3 - 32768)
   else
      gcrealabs := i
end;

{ real constant i negated }
function gcrealneg(i: integer): integer;
var
   c3: integer;
begin
   c3 := reals[i].c3;
   if c3 >= 32768 then c3 := c3 - 32768
   else if (c3 <> 0) or (reals[i].c2 <> 0) or (reals[i].c1 <> 0) or
           (reals[i].c0 <> 0) then c3 := c3 + 32768;
   gcrealneg := newreal(reals[i].c0, reals[i].c1, reals[i].c2, c3)
end;

{ the integer v as a real constant.  The digits of a real literal the
  scanner has read and the parser not yet used are kept }
function gcrealint(v: integer): integer;
var
   neg: boolean;
   k, i, savend: integer;
   tmp: array [1..12] of integer;
   save: array [1..maxidlen] of integer;
begin
   savend := realnd;
   for i := 1 to realnd do save[i] := realdig[i];
   neg := v < 0;
   v := abs(v);
   k := 0;
   repeat
      k := k + 1;
      tmp[k] := v mod 10;
      v := v div 10
   until v = 0;
   realnd := k;
   for i := 1 to k do realdig[i] := tmp[k + 1 - i];
   gcrealint := gcreal(neg, 0);
   realnd := savend;
   for i := 1 to savend do realdig[i] := save[i]
end;

{ the EBCDIC code of host character c: through a table made from the
  host's own characters, so the same source gives the same codes on an
  ASCII host and on MVS.  The codes are the ones Hercules' default code
  page gives the card reader and the printers, which is how source and
  output cross between a host and TK5: code page 1047's, but for the
  vertical bar, X'6A' }
procedure initebc;
var
   s1: packed array [1..48] of char;
   s2: packed array [1..47] of char;
   code: array [1..95] of integer;
   c: char;
   i, j: integer;
   taken: array [0..255] of boolean;
   printable: array [char] of boolean;
   procedure run(from, n, base: integer);
   var
      k: integer;
   begin
      for k := 0 to n - 1 do code[from + k] := base + k
   end;
begin
   s1 := ' !"#$%&''()*+,-./0123456789:;<=>?@ABCDEFGHIJKLMNO';
   s2 := 'PQRSTUVWXYZ[\]^_`abcdefghijklmnopqrstuvwxyz{|}~';
   code[1] := 64;  code[2] := 90;  code[3] := 127; code[4] := 123;
   code[5] := 91;  code[6] := 108; code[7] := 80;  code[8] := 125;
   code[9] := 77;  code[10] := 93; code[11] := 92; code[12] := 78;
   code[13] := 107; code[14] := 96; code[15] := 75; code[16] := 97;
   run(17, 10, 240);
   code[27] := 122; code[28] := 94; code[29] := 76; code[30] := 126;
   code[31] := 110; code[32] := 111; code[33] := 124;
   run(34, 9, 193); run(43, 9, 209); run(52, 8, 226);
   code[60] := 173; code[61] := 224; code[62] := 189; code[63] := 95;
   code[64] := 109; code[65] := 121;
   run(66, 9, 129); run(75, 9, 145); run(84, 8, 162);
   code[92] := 192; code[93] := 106; code[94] := 208; code[95] := 161;
   for c := chr(0) to chr(255) do ebc[c] := ord(c);
   for i := 1 to 48 do ebc[s1[i]] := code[i];
   for i := 1 to 47 do ebc[s2[i]] := code[48 + i];
   { every other character keeps its own code, unless a printable one
     took it: then it takes one of the codes no printable one has, so
     that the table is a permutation and gcharof its inverse }
   for i := 0 to 255 do taken[i] := false;
   for c := chr(0) to chr(255) do printable[c] := false;
   for i := 1 to 95 do taken[code[i]] := true;
   for i := 1 to 48 do printable[s1[i]] := true;
   for i := 1 to 47 do printable[s2[i]] := true;
   j := 0;
   for c := chr(0) to chr(255) do
      if not printable[c] then
         if taken[ord(c)] then begin
            while (j < 255) and (taken[j] or not printable[chr(j)]) do
               j := j + 1;
            ebc[c] := j;
            j := j + 1
         end;
   { a tab is X'05' in EBCDIC, 9 on an ASCII host (the two change
     places: still a permutation) }
   if ord(' ') = 32 then begin
      ebc[chr(9)] := 5;
      ebc[chr(5)] := 9
   end
end;

function gchar(c: char): integer;
begin
   gchar := ebc[c]
end;

{ The unit library, ulib (the $UNITLIB directive): each member a mark
  line, chr(28)
  and the unit's name (any case, blanks after it; a name past 8
  characters may be its first 8, as an MVS member's is), then the
  unit's text up to the next mark or the end.  pasc370 presents a
  partitioned data set this way, so this ISO code is both targets'. }
function gunitopen;
var
   buf: idname;
   k, n, i: integer;
   found, same: boolean;
begin
   found := false;
   if unitlib then begin
      reset(ulib);
      while not found and not eof(ulib) do
         if ulib^ = chr(28) then begin
            get(ulib);
            k := 0;
            while not eoln(ulib) and (k < maxidlen) do begin
               k := k + 1;
               read(ulib, buf[k])
            end;
            while (k > 0) and (buf[k] = ' ') do k := k - 1;
            readln(ulib);
            n := len;
            if (n > 8) and (k = 8) then n := 8;
            same := k = n;
            for i := 1 to n do
               if same then same := lower[buf[i]] = lower[nm[i]];
            found := same
         end else
            readln(ulib)
   end;
   gunitopen := found
end;

{ ulib at the end of the unit's text: the end, or the next mark }
function gulibend;
begin
   if eof(ulib) then gulibend := true
   else gulibend := ulib^ = chr(28)
end;

{ the host character whose code is v: gchar's inverse (the table is a
  permutation) }
function gcharof;
var
   c, r: char;
begin
   r := chr(0);
   for c := chr(0) to chr(255) do
      if ebc[c] = v then r := c;
   gcharof := r
end;

function galign(n: integer): integer;
begin
   galign := (n + 3) div 4 * 4
end;

{ ------------------------------------------------------------- slots }

function physg(j: integer): integer;
begin
   physg := 2 + j mod ngpr
end;

function physf(j: integer): integer;
begin
   physf := 16 + 2 * (j mod nfpr)
end;

{ the frame displacement of slot i's home }
function homed(i: integer): integer;
var
   d: integer;
begin
   if i < nhome then d := bias + offspill - 8 * i
   else d := bias + curlow - 8 * (i - nhome + 1);
   if d < 0 then begin
      { the locals take R10's reach: no room for a deeper home }
      error(37);
      d := 0
   end;
   homed := d
end;

{ the slot holding general (or floating) number j }
function slotidx(f: boolean; j: integer): integer;
var
   i, s: integer;
begin
   s := -1;
   for i := 0 to rh - 1 do
      if slotf[i] = f then
         if slotj[i] = j then s := i;
   slotidx := s
end;

procedure spill(f: boolean; j: integer);
var
   s: integer;
begin
   s := slotidx(f, j);
   if f then rx('STD     ', physf(j) - 16, homed(s), 0, 10)
   else rx('ST      ', physg(j), homed(s), 0, 10)
end;

procedure reload(f: boolean; j: integer);
var
   s: integer;
begin
   s := slotidx(f, j);
   if f then rx('LD      ', physf(j) - 16, homed(s), 0, 10)
   else rx('L       ', physg(j), homed(s), 0, 10)
end;

function getreg: integer;
begin
   if rh = maxslot then error(37);
   if ng >= ngpr then spill(false, ng - ngpr);
   slotf[rh] := false;
   slotj[rh] := ng;
   rh := rh + 1;
   if rh > maxrh then maxrh := rh;
   ng := ng + 1;
   getreg := physg(ng - 1)
end;

{ a floating slot (named for SLOW-32's even-odd pair) }
function getpair: integer;
begin
   if rh = maxslot then error(37);
   if nf >= nfpr then spill(true, nf - nfpr);
   slotf[rh] := true;
   slotj[rh] := nf;
   rh := rh + 1;
   if rh > maxrh then maxrh := rh;
   nf := nf + 1;
   getpair := physf(nf - 1)
end;

{ free the top slot, whatever register it is handed; a register below 2
  is no slot }
procedure freereg(r: integer);
begin
   if r >= 2 then begin
      rh := rh - 1;
      if slotf[rh] then begin
         nf := nf - 1;
         if nf >= nfpr then reload(true, nf - nfpr)
      end else begin
         ng := ng - 1;
         if ng >= ngpr then reload(false, ng - ngpr)
      end
   end
end;

procedure freepair(r: integer);
begin
   freereg(r)
end;

function isreal(var x: item): boolean;
begin
   isreal := typs[x.typ].form = freal
end;

procedure gfreeval(var x: item);
begin
   if (x.mode = mind) or (x.mode = mreg) then freereg(x.r)
end;

procedure gfree(var x: item);
begin
   gfreeval(x)
end;

procedure gstatement;
begin
   rh := 0;
   ng := 0;
   nf := 0
end;

{ -------------------------------------------------------- addressing }

{ the frame register of level l into a register: 10 if it is ours, else
  the static links walked into s }
function framereg(l, s: integer): integer;
var
   k: integer;
begin
   if l = level then
      framereg := 10
   else begin
      rx('L       ', s, bias + offsl, 0, 10);
      for k := 1 to level - l - 1 do
         rx('L       ', s, bias + offsl, 0, s);
      framereg := s
   end
end;

{ the address constant of label n into register s }
procedure acon(s: integer; c: char; n: integer);
begin
   wop('L       ');
   writeln(cod, s:1, ',=A(', c, n:1, ')');
   pc := pc + 8
end;

{ the bytes a scalar of type t takes (4 but in Turbo mode, where
  byte, shortint, char and boolean take 1 and integer and word 2), and
  whether it is signed }
function tsize(t: integer): integer;
begin
   tsize := scalarsize;
   if t > 0 then
      if typs[t].size < scalarsize then tsize := typs[t].size
end;

{ the address of the unit's static CSECT + d, past R13's reach, into
  register s }
procedure gfarglob(s, d: integer);
begin
   wop('L       ');
   write(cod, s:1, ',=A(');
   wcsname(cod, nglob);
   writeln(cod, '+', d:1, ')');
   pc := pc + 8
end;

{ the bytes TP's record adds to a standard file: tprec in Turbo mode }
function stdrec: integer;
begin
   if turbo then stdrec := tprec else stdrec := 0
end;

{ b and d for a static variable, its item address adr at least gbase:
  a program's in PASGLOB (from R13 within 4K); a segment's own in its
  CSECT, and the standard files, its program's, by name }
procedure staticbd(adr, s: integer; var b, d: integer);
var
   k: integer;
   near: boolean;
begin
   near := false;
   if adr >= rbase then begin
      { a System variable of the run-time's }
      k := (adr - rbase) div 16;
      wop('L       ');
      write(cod, s:1, ',=V(');
      if k = 1 then write(cod, 'P7FMODE')
      else if k = 2 then write(cod, 'P7EXPROC')
      else if k = 3 then write(cod, 'P7EXCODE')
      else if k = 4 then write(cod, 'P7ERADDR')
      else if k = 5 then write(cod, 'P7IORES')
      else if k = 6 then write(cod, 'P7HEAPER')
      else write(cod, 'P7RSEED');
      writeln(cod, ')');
      pc := pc + 8;
      d := (adr - rbase) mod 16;
      b := s
   end else if adr >= sbase then begin
      k := adr - sbase;
      if separate then begin
         wop('L       ');
         write(cod, s:1, ',=A(P7@');
         if k < stdsize then write(cod, 'INPUT+', k:1)
         else write(cod, 'OUTPT+', k - stdsize:1);
         writeln(cod, ')');
         pc := pc + 8
      end else begin
         { each standard file has TP's record too in Turbo mode, which
           gstdfile did not yet know of }
         d := csavesz + k div stdsize * (stdsize + stdrec) +
              k mod stdsize;
         near := true
      end
   end else if separate then gfarglob(s, adr - gbase)
   else begin
      d := adr - gbase;
      near := true
   end;
   if adr >= rbase then
   else if near and (d <= 4095) then b := 13
   else begin
      if near then gfarglob(s, d);
      b := s;
      d := 0
   end
end;

{ b and d such that d(b) addresses x, d in 0..4095; s is the scratch
  register to use if one is needed (1, 14 or 15).  x is a variable:
  mglob, mlocal, mind, mtemp or mstk }
procedure addrof(var x: item; s: integer; var b, d: integer);
begin
   if (x.mode = mglob) and (x.adr >= gbase) then
      staticbd(x.adr, s, b, d)
   else if (x.mode = mglob) and (x.adr < 0) then begin
      { a Turbo unit's variable or typed constant, by its name }
      wop('L       ');
      write(cod, s:1, ',=V(');
      wextname(-x.adr);
      writeln(cod, ')');
      pc := pc + 8;
      b := s;
      d := 0
   end else if x.mode = mglob then begin
      acon(s, 'G', x.adr);
      b := s;
      d := 0
   end else if x.mode = mlocal then begin
      b := framereg(x.lev, s);
      d := bias + x.adr;
      { a parameter word (above the frame's top) holding a value
        narrower than a word, in Turbo mode: the caller stored it a
        whole word, so on S/370 it is the word's low-order end }
      if x.adr >= 0 then
         if not isreal(x) then d := d + scalarsize - tsize(x.typ)
   end else if x.mode = mind then begin
      b := x.r;
      d := x.adr
   end else if x.mode = mtemp then begin
      b := 9;
      d := depth - x.adr
   end else begin { mstk }
      rxd('L       ', s, depth - x.lev, 9);
      b := s;
      d := x.adr
   end;
   if (d < 0) or (d > 4095) then begin
      if b = s then rf('A       ', s, d)
      else begin
         rf('L       ', s, d);
         rr('AR      ', s, b)
      end;
      b := s;
      d := 0
   end
end;

{ the address of x into register r }
procedure gaddrto(r: integer; var x: item);
var
   b, d: integer;
begin
   addrof(x, r, b, d);
   if (b <> r) or (d <> 0) then rx('LA      ', r, d, 0, b)
end;

{ x's address in a slot of its own (mind's register is reused) }
procedure gaddr(var x: item);
var
   r: integer;
begin
   if x.mode = mind then begin
      if x.adr <> 0 then gaddrto(x.r, x)
   end else begin
      r := getreg;
      gaddrto(r, x);
      x.r := r
   end;
   x.mode := mreg
end;

{ the address of label n (a G label) into register r: the address of a
  static item }
procedure gla(r, n: integer);
var
   b, d: integer;
begin
   if n < 0 then begin
      wop('L       ');
      write(cod, r:1, ',=V(');
      wextname(-n);
      writeln(cod, ')');
      pc := pc + 8
   end else if n < gbase then acon(r, 'G', n)
   else begin
      staticbd(n, r, b, d);
      if (b <> r) or (d <> 0) then rx('LA      ', r, d, 0, b)
   end
end;

{ the data label of real constant i: reals are loaded from literals }
{ real constant i's eight bytes, as X'...' }
procedure wrealx(i: integer);
var
   p: array [1..4] of integer;
   k, j, h: integer;
   hex: packed array [1..16] of char;
begin
   hex := '0123456789ABCDEF';
   p[1] := reals[i].c3;
   p[2] := reals[i].c2;
   p[3] := reals[i].c1;
   p[4] := reals[i].c0;
   write(cod, 'X''');
   for k := 1 to 4 do begin
      h := 4096;
      for j := 1 to 4 do begin
         write(cod, hex[p[k] div h mod 16 + 1]);
         h := h div 16
      end
   end;
   write(cod, '''')
end;

{ the literal of real constant i: reals are loaded from literals }
procedure wreal(i: integer);
begin
   write(cod, '=');
   wrealx(i)
end;

{ a real x into a floating slot }
procedure grealload(var x: item);
var
   f, b, d: integer;
begin
   if x.mode = mconst then begin
      f := getpair;
      wop('LD      ');
      write(cod, f - 16:1, ',');
      wreal(x.val);
      writeln(cod);
      pc := pc + 12
   end else if x.mode = mind then begin
      addrof(x, 1, b, d);
      if b = x.r then begin
         rr('LR      ', 1, b);
         b := 1
      end;
      freereg(x.r);
      f := getpair;
      rx('LD      ', f - 16, d, 0, b)
   end else begin
      f := getpair;
      addrof(x, 1, b, d);
      rx('LD      ', f - 16, d, 0, b)
   end;
   x.r := f;
   x.mode := mreg;
   x.pk := false
end;

{ register r := the scalar of type t at d(b): a packed array's byte
  (pk), or as wide as its type, sign- or zero-extended }
procedure wload(r, t: integer; pk: boolean; b, d: integer);
var
   n: integer;
begin
   n := tsize(t);
   if pk then n := 0;
   if (n = 0) or (n = 1) then begin
      rx('IC      ', r, d, 0, b);
      if (n = 1) and (typs[t].lo < 0) then begin
         sh('SLL     ', r, 24);
         sh('SRA     ', r, 24)
      end else
         rf('N       ', r, 255)
   end else if n = 2 then begin
      rx('LH      ', r, d, 0, b);
      if typs[t].lo >= 0 then rf('N       ', r, 65535)
   end else
      rx('L       ', r, d, 0, b)
end;

{ the scalar of type t at d(b) := register r }
procedure wstore(r, t: integer; pk: boolean; b, d: integer);
var
   n: integer;
begin
   n := tsize(t);
   if pk or (n = 1) then rx('STC     ', r, d, 0, b)
   else if n = 2 then rx('STH     ', r, d, 0, b)
   else rx('ST      ', r, d, 0, b)
end;

{ x into a slot }
procedure gload(var x: item);
var
   r, b, d: integer;
begin
   if isreal(x) and (x.mode <> mreg) then
      grealload(x)
   else if x.mode = mconst then begin
      r := getreg;
      loadimm(r, x.val);
      x.r := r
   end else if x.mode <> mreg then begin
      if x.mode = mind then r := x.r else r := getreg;
      addrof(x, 1, b, d);
      wload(r, x.typ, x.pk, b, d);
      x.r := r
   end;
   x.mode := mreg;
   x.pk := false
end;

{ x is a variable parameter's slot: make it the variable }
procedure gderef(var x: item);
var
   t: integer;
begin
   t := x.typ;
   x.typ := tnil;
   gload(x);
   x.typ := t;
   x.mode := mind;
   x.adr := 0
end;

{ x := y, reals }
procedure grealstore(var x, y: item);
var
   b, d: integer;
begin
   gload(y);
   addrof(x, 1, b, d);
   rx('STD     ', y.r - 16, d, 0, b);
   freereg(y.r);
   if x.mode = mind then freereg(x.r)
end;

{ x := y, freeing what both held }
procedure gstore(var x, y: item);
var
   r, b, d: integer;
begin
   if isreal(x) then
      grealstore(x, y)
   else begin
      gload(y);
      r := y.r;
      addrof(x, 1, b, d);
      wstore(r, x.typ, x.pk, b, d);
      freereg(r);
      if x.mode = mind then freereg(x.r)
   end
end;

{ --------------------------------------------------------- operators }

{ r := 1 if the condition code is in mask, else 0 }
procedure gcondval(r, mask: integer);
begin
   rx('LA      ', r, 1, 0, 0);
   nobrk := true;
   wop('BC      ');
   writeln(cod, mask:1, ',*+6');
   pc := pc + 4;
   rr('SLR     ', r, r)
end;

{ the branch mask for a relation, after a compare of left with right }
function relmask(op: symbol): integer;
begin
   if op = seql then relmask := 8
   else if op = sneq then relmask := 7
   else if op = slss then relmask := 4
   else if op = sleq then relmask := 13
   else if op = sgtr then relmask := 2
   else relmask := 11
end;

{ a run-time error unless lo <= register r <= hi; R1 is the scratch }
procedure chkreg(r, lo, hi: integer);
var
   wide: boolean;
begin
   wide := false;
   if lo < 0 then
      if hi > maxint + lo - 1 then wide := true;
   if wide then begin
      rf('C       ', r, lo);
      gerrunless(11, 5);
      rf('C       ', r, hi);
      gerrunless(13, 5)
   end else if lo = 0 then begin
      rf('CL      ', r, hi);
      gerrunless(13, 5)
   end else begin
      rr('LR      ', 1, r);
      addimm(1, -lo);
      rf('CL      ', 1, hi - lo);
      gerrunless(13, 5)
   end
end;

{ a run-time error unless lo <= x <= hi; x loaded, and kept }
procedure gcheck(var x: item; lo, hi: integer);
begin
   if rangecheck then chkreg(x.r, lo, hi)
end;

{ r := r - lo, then the error code unless 0 <= r < n }
procedure grange(r, lo, n, code: integer);
begin
   if lo <> 0 then addimm(r, -lo);
   rf('CL      ', r, n);
   gerrunless(4, code)
end;

{ an integer overflow's error, after the instruction that sets the
  condition code; Turbo's integers wrap, unchecked }
procedure govf;
begin
   if not turbo or qcheck then gerrunless(14, 19)
end;

{ x := x * y in register x, y a register; overflow is an error }
procedure gmul(xr, yr: integer);
begin
   rr('LR      ', 1, xr);
   rr('MR      ', 0, yr);
   if turbo and not qcheck then
      rr('LR      ', xr, 1)
   else begin
      sh('SLDA    ', 0, 32);
      govf;
      rr('LR      ', xr, 0)
   end
end;

{ x := x op y, both integers or both booleans.  When x is in a register
  and y is not, y is loaded above it; otherwise x goes above y, and the
  result moves down into y's register. }
procedure gop(op: symbol; var x, y: item);
var
   swapped, byneg1: boolean;
   l1, l2: integer;
begin
   if (x.mode = mreg) and (y.mode = mconst) and
      ((op = splus) or (op = sminus)) then begin
      if y.val <> 0 then begin
         if op = splus then rf('A       ', x.r, y.val)
         else rf('S       ', x.r, y.val);
         govf
      end
   end else begin
      swapped := x.mode <> mreg;
      { DR stops the program at -2147483648 by -1, whose quotient does
        not fit: a divisor of -1 goes another way }
      byneg1 := true;
      if y.mode = mconst then byneg1 := y.val = -1;
      gload(y);
      if swapped then gload(x);
      if op = sdiv then begin
         rr('LTR     ', y.r, y.r);
         gerrunless(7, 3);
         if byneg1 then begin
            l1 := gnewlabel;
            l2 := gnewlabel;
            rf('C       ', y.r, -1);
            bc(7, l1);
            rr('LCR     ', x.r, x.r);
            govf;
            gjump(l2);
            glabel(l1)
         end;
         rr('LR      ', 0, x.r);
         sh('SRDA    ', 0, 32);
         rr('DR      ', 0, y.r);
         rr('LR      ', x.r, 1);
         if byneg1 then glabel(l2)
      end else if (op = smod) and turbo then begin
         { Turbo: the remainder, the dividend's sign; only a zero
           divisor is an error }
         rr('LTR     ', y.r, y.r);
         gerrunless(7, 3);
         if byneg1 then begin
            l1 := gnewlabel;
            l2 := gnewlabel;
            rf('C       ', y.r, -1);
            bc(7, l1);
            rr('SLR     ', x.r, x.r);
            gjump(l2);
            glabel(l1)
         end;
         rr('LR      ', 0, x.r);
         sh('SRDA    ', 0, 32);
         rr('DR      ', 0, y.r);
         rr('LR      ', x.r, 0);
         if byneg1 then glabel(l2)
      end else if op = smod then begin
         rr('LTR     ', y.r, y.r);
         gerrunless(2, 2);
         rr('LR      ', 0, x.r);
         sh('SRDA    ', 0, 32);
         rr('DR      ', 0, y.r);
         rr('LTR     ', 0, 0);
         nobrk := true;
         wop('BC      ');
         writeln(cod, '11,*+6');
         pc := pc + 4;
         rr('AR      ', 0, y.r);
         rr('LR      ', x.r, 0)
      end else if op = splus then begin
         rr('AR      ', x.r, y.r);
         govf
      end else if op = sminus then begin
         rr('SR      ', x.r, y.r);
         govf
      end else if op = sstar then
         gmul(x.r, y.r)
      else if op = sand then
         rr('NR      ', x.r, y.r)
      else if op = sor then
         rr('OR      ', x.r, y.r)
      else if op = sxor then
         rr('XR      ', x.r, y.r)
      else if (op = sshl) or (op = sshr) then begin
         { Turbo: the count from a register, as an address }
         if op = sshl then wop('SLL     ') else wop('SRL     ');
         writeln(cod, x.r:1, ',0(', y.r:1, ')');
         pc := pc + 4
      end else begin
         rr('CR      ', x.r, y.r);
         gcondval(x.r, relmask(op))
      end;
      if swapped then begin
         rr('LR      ', y.r, x.r);
         freereg(x.r);
         x.r := y.r
      end else
         freereg(y.r)
   end;
   x.mode := mreg
end;

procedure gneg(var x: item);
begin
   gload(x);
   rr('LCR     ', x.r, x.r);
   govf
end;

procedure gnot(var x: item);
begin
   gload(x);
   rf('X       ', x.r, 1)
end;

procedure gabs(var x: item);
begin
   gload(x);
   rr('LPR     ', x.r, x.r);
   govf
end;

procedure gsqr(var x: item);
begin
   gload(x);
   gmul(x.r, x.r)
end;

procedure godd(var x: item);
begin
   gload(x);
   rf('N       ', x.r, 1)
end;

{ succ and pred: x + v, which must stay in lo..hi (integer: must fit) }
procedure gaddconst(var x: item; v: integer; int: boolean;
                    lo, hi: integer);
begin
   gload(x);
   rf('A       ', x.r, v);
   if int then govf
   else gcheck(x, lo, hi)
end;

{ ------------------------------------------------------------- jumps }

{ to lab unless x (a boolean) is true; x is freed before the branch, so
  that the branch leaves the slots as its target has them }
procedure gfjump(var x: item; lab: integer);
begin
   if x.mode = mconst then begin
      if x.val = 0 then gjump(lab)
   end else begin
      gload(x);
      rr('LTR     ', x.r, x.r);
      freereg(x.r);
      bc(8, lab)
   end
end;

procedure gbackfjump(var x: item; lab, labpc: integer);
begin
   gfjump(x, lab)
end;

{ case: to lab if register r holds v }
procedure gcasetest(r, v, lab: integer);
begin
   rf('C       ', r, v);
   bc(8, lab)
end;

procedure gcaseerror;
begin
   grterror(1)
end;

{ for: x the control variable, a the initial value and b the final, both
  loaded, b above a.  Skips to lend if the loop runs no times; else sets
  x. The final value goes in a stack slot (a becomes it), so the loop
  holds no register: the branch back and the branches out leave the
  slots alone. }
procedure gforbegin(var x, a, b: item; up: boolean; lend: integer;
                    check: boolean; lo, hi: integer);
var
   bb, d, k: integer;
begin
   rf('S       ', 9, 4);
   depth := depth + 4;
   rx('ST      ', b.r, 0, 0, 9);
   rr('LR      ', 15, a.r);
   rr('LR      ', 14, b.r);
   rr('CR      ', a.r, b.r);
   freereg(b.r);
   freereg(a.r);
   k := 2;
   if not up then k := 4;
   bc(k, lend);
   if check then begin
      chkreg(15, lo, hi);
      chkreg(14, lo, hi)
   end;
   addrof(x, 1, bb, d);
   wstore(15, x.typ, x.pk, bb, d);
   a.mode := mtemp;
   a.adr := depth;
   a.r := 0
end;

{ for, after the body: the control variable stepped, unless it has
  reached the final value }
procedure gforend(var x, a: item; up: boolean; ltop, lend: integer);
var
   b, d: integer;
begin
   addrof(x, 1, b, d);
   wload(15, x.typ, x.pk, b, d);
   rxd('C       ', 15, depth - a.adr, 9);
   bc(8, lend);
   if up then rf('A       ', 15, 1) else rr('BCTR    ', 15, 0);
   wstore(15, x.typ, x.pk, b, d);
   gjump(ltop);
   glabel(lend)
end;

{ -------------------------------------------- segments of a routine }

{ A routine's code is held in cod until it is complete; then gflush
  writes it to obj.  A routine larger than its two code bases reach is
  cut into segments, each with its own bases and literal pool, entered
  by loading R12 and R11 afresh: a branch to a label in another segment
  loads them from the target segment's symbol.  Which segment a label is
  in is known only once the routine is complete, which is why it is
  held. }

{ label n is in segment g of this routine }
procedure labset(n, g: integer);
var
   h: integer;
begin
   h := n mod lhash;
   while (labgen[h] = rserial) and (labkey[h] <> n) do
      h := (h + 1) mod lhash;
   labgen[h] := rserial;
   labkey[h] := n;
   labsg[h] := g
end;

{ the segment of label n, or -1 if it is not this routine's }
function labget(n: integer): integer;
var
   h, g: integer;
   done: boolean;
begin
   h := n mod lhash;
   g := -1;
   done := false;
   while not done do
      if labgen[h] <> rserial then done := true
      else if labkey[h] = n then begin
         g := labsg[h];
         done := true
      end else
         h := (h + 1) mod lhash;
   labget := g
end;

{ the next line of cod into lbuf }
procedure getline;
begin
   llen := 0;
   while not eoln(cod) do begin
      if llen < lmax then llen := llen + 1;
      read(cod, lbuf[llen])
   end;
   readln(cod)
end;

{ the number at lbuf[k] on, k left after it and the blank that ends it }
function lnum(var k: integer): integer;
var
   v: integer;
begin
   v := 0;
   while (k <= llen) and (lbuf[k] >= '0') and (lbuf[k] <= '9') do begin
      v := v * 10 + (ord(lbuf[k]) - ord('0'));
      k := k + 1
   end;
   k := k + 1;
   lnum := v
end;

procedure wsegsym(g: integer);
begin
   if segsym[g] = 0 then write(obj, 'P', curbase:1)
   else write(obj, 'Z', segsym[g]:1)
end;

{ the start of segment g: the last one's literals, then its bases }
procedure wsegstart(g: integer);
var
   z: integer;
begin
   z := segsym[g];
   writeln(obj, '         BC    15,Y', z:1);
   writeln(obj, '         LTORG');
   write(obj, 'Y', z:1);
   writeln(obj, ' ': 8 - ndigits(z), 'BALR  12,0');
   writeln(obj, '         DROP  12,11');
   write(obj, 'Z', z:1);
   writeln(obj, ' ': 8 - ndigits(z), 'DS    0H');
   writeln(obj, '         USING Z', z:1, ',12,11');
   writeln(obj, '         LA    11,2048(,12)');
   writeln(obj, '         LA    11,2048(,11)')
end;

{ lbuf[k..llen] to obj, as a line, with one write: a string written in
  a narrower field gives its first characters (ISO 7185 6.9.3.6) }
{ the line read is n's CSECT statement }
function iscsect(var n: opname): boolean;
var
   k: integer;
   same: boolean;
   cs: packed array [1..6] of char;
begin
   cs := ' CSECT';
   same := llen = 14;
   if same then
      for k := 1 to 8 do
         if lbuf[k] <> n[k] then same := false;
   if same then
      for k := 9 to 14 do
         if lbuf[k] <> cs[k - 8] then same := false;
   iscsect := same
end;

{ n's CSECT statement, then the lines gathered in f, to obj }
procedure wgathered(var n: opname; var f: text);
var
   c: char;
   k: integer;
begin
   for k := 1 to 8 do write(obj, n[k]);
   writeln(obj, ' CSECT');
   reset(f);
   while not eof(f) do begin
      while not eoln(f) do begin
         read(f, c);
         write(obj, c)
      end;
      readln(f);
      writeln(obj)
   end;
   rewrite(f)
end;

{ the line read, from column k, to obj.  A data or static line (after
  the data or static CSECT's statement, up to the code's) goes to dat
  or glb instead, and they go out once, before END }
procedure wrest(k: integer);
var
   i: integer;
   done: boolean;
begin
   done := false;
   if k = 1 then begin
      if iscsect(ndata) then begin
         divert := 1;
         done := true
      end else if iscsect(nglob) then begin
         divert := 2;
         done := true
      end else if iscsect(ncode) then begin
         divert := 0;
         done := true
      end else if (llen >= 12) and (lbuf[1] = ' ') and
                  (lbuf[10] = 'E') and (lbuf[11] = 'N') and
                  (lbuf[12] = 'D') then
         if (llen = 12) or (lbuf[13] = ' ') then begin
            if havedat then wgathered(ndata, dat);
            if haveglb then wgathered(nglob, glb);
            havedat := false;
            haveglb := false;
            divert := 0
         end
   end;
   if done then
   else if divert = 1 then begin
      havedat := true;
      if llen >= k then write(dat, lbuf: llen);
      writeln(dat)
   end else if divert = 2 then begin
      haveglb := true;
      if llen >= k then write(glb, lbuf: llen);
      writeln(glb)
   end else begin
      if k <= llen then begin
         if k > 1 then
            for i := k to llen do lbuf[i - k + 1] := lbuf[i];
         write(obj, lbuf: llen - k + 1)
      end;
      writeln(obj)
   end
end;

{ the unit's first lines, straight to obj before its first routine:
  only by then is it known whether it is a program or a segment }
procedure wprologue;
var
   k: integer;
begin
   started := true;
   if separate then begin
      write(obj, '* pasc370: ISO 7185 Pascal for S/370, segment ');
      wcsname(obj, ncode);
      writeln(obj);
      for k := 1 to 8 do write(obj, ncode[k]);
      writeln(obj, ' CSECT');
      writeln(obj, '         EXTRN P7@INPUT,P7@OUTPT')
   end else begin
      writeln(obj, '* pasc370: ISO 7185 Pascal for S/370');
      writeln(obj, 'PASCODE  CSECT');
      writeln(obj, '         ENTRY P7@GO');
      writeln(obj, 'PASGLOB  CSECT');
      writeln(obj, 'CSAVE    DS    ', csavesz div 8:1, 'D');
      writeln(obj, '         ENTRY P7@INPUT,P7@OUTPT');
      writeln(obj, 'P7@INPUT DS    ', stdsize + stdrec:1, 'X');
      writeln(obj, 'P7@OUTPT DS    ', stdsize + stdrec:1, 'X');
      writeln(obj, 'PASLINE  CSECT');
      writeln(obj, 'PASLTAB  DS    0F');
      writeln(obj, 'PASCODE  CSECT');
      writeln(obj, 'P7@GO    DS    0H');
      writeln(obj, '         USING *,15');
      writeln(obj, '         L     15,=V(@@CRT0)');
      writeln(obj, '         BR    15');
      writeln(obj, '         LTORG');
      writeln(obj, '         DROP  15')
   end
end;

procedure gflush;
var
   k, p, m, n, g, t, nseg, segpc, nbr: integer;
   prevnob, isinst: boolean;
begin
   if not started then wprologue;
   rserial := rserial + 1;
   nseg := 0;
   segsym[0] := 0;
   { the segments, and the segment of each label: none, when the
     routine fits its two code bases }
   reset(cod);
   segpc := 0;
   nbr := 0;
   prevnob := false;
   if pc + 64 <= seglimit then
      while not eof(cod) do readln(cod);
   while not eof(cod) do begin
      getline;
      if llen > 0 then begin
         isinst := (lbuf[1] = '!') or (lbuf[1] = '~') or
                   (lbuf[1] = '%');
         if isinst then begin
            k := 2;
            p := lnum(k);
            if not prevnob then
               if p - segpc + nbr * farcost > seglimit then begin
                  if nseg = maxseg then error(103);
                  nseg := nseg + 1;
                  zcnt := zcnt + 1;
                  segbound[nseg] := p;
                  segsym[nseg] := zcnt;
                  segpc := p;
                  nbr := 0
               end;
            if lbuf[1] = '%' then nbr := nbr + 1;
            prevnob := lbuf[1] = '~'
         end else if llen > 1 then
            if (lbuf[1] = 'L') and (lbuf[2] >= '0') and
               (lbuf[2] <= '9') then begin
               k := 2;
               labset(lnum(k), nseg)
            end
      end
   end;
   { the routine, written }
   reset(cod);
   g := 0;
   while not eof(cod) do begin
      getline;
      if llen = 0 then
         writeln(obj)
      else if (lbuf[1] = '!') or (lbuf[1] = '~') or
              (lbuf[1] = '%') then begin
         k := 2;
         p := lnum(k);
         if g < nseg then
            if p = segbound[g + 1] then begin
               g := g + 1;
               wsegstart(g)
            end;
         if lbuf[1] = '%' then begin
            m := lnum(k);
            n := lnum(k);
            t := labget(n);
            if (t < 0) or (t = g) then
               writeln(obj, '         BC    ', m:1, ',L', n:1)
            else begin
               if m <> 15 then
                  writeln(obj, '         BC    ', 15 - m:1, ',*+22');
               writeln(obj, '         L     15,=A(L', n:1, ')');
               write(obj, '         L     12,=A(');
               wsegsym(t);
               writeln(obj, ')');
               writeln(obj, '         LA    11,2048(,12)');
               writeln(obj, '         LA    11,2048(,11)');
               writeln(obj, '         BCR   15,15')
            end
         end else
            wrest(k)
      end else if (llen > 2) and (lbuf[1] = '*') and
                  (lbuf[2] = '@') then begin
         { a statement label: B<n>, the base of its segment, for a goto
           from an enclosed routine }
         k := 3;
         n := lnum(k);
         t := labget(n);
         if t < 0 then t := 0;
         write(obj, 'B', n:1, ' ': 8 - ndigits(n), 'EQU   ');
         wsegsym(t);
         writeln(obj)
      end else
         wrest(1)
   end;
   rewrite(cod)
end;

{ ------------------------------------------------------------- calls }

{ slot i (general or floating) into storage at d(b): from its register,
  or from its home when it has been spilled }
procedure slotto(i, d, b: integer);
var
   j: integer;
begin
   j := slotj[i];
   if slotf[i] then begin
      if j >= nf - nfpr then rx('STD     ', physf(j) - 16, d, 0, b)
      else ss('MVC     ', d, 8, b, homed(i), 10)
   end else begin
      if j >= ng - ngpr then rx('ST      ', physg(j), d, 0, b)
      else ss('MVC     ', d, 4, b, homed(i), 10)
   end
end;

{ the bytes slot i takes in storage }
function slotsize(i: integer): integer;
begin
   if slotf[i] then slotsize := 8 else slotsize := 4
end;

{ before a Pascal call: push the slots in use; save is where their kinds
  are kept, mark the stack's depth after }
procedure gspill(var save, mark: integer);
var
   i, n, off: integer;
begin
   n := 0;
   for i := 0 to rh - 1 do n := n + slotsize(i);
   if savtop + rh + 1 > 200 then error(37);
   if n > 0 then begin
      rf('S       ', 9, n);
      depth := depth + n;
      off := 0;
      for i := 0 to rh - 1 do begin
         slotto(i, off, 9);
         off := off + slotsize(i)
      end
   end;
   for i := 0 to rh - 1 do begin
      savtop := savtop + 1;
      savk[savtop] := ord(slotf[i])
   end;
   savtop := savtop + 1;
   savk[savtop] := rh;
   savl[savtop] := prevline;
   save := savtop;
   mark := depth;
   gstatement
end;

{ the stack as it was at mark: set temporaries made since are gone }
procedure grelease(mark: integer);
begin
   if depth > mark then begin
      rxd('LA      ', 9, depth - mark, 9);
      depth := mark
   end
end;

function gtempmark: integer;
begin
   gtempmark := depth
end;

{ a set temporary, uninitialised }
procedure gtemp(var x: item);
begin
   rf('S       ', 9, setsize);
   depth := depth + setsize;
   x.mode := mtemp;
   x.adr := depth;
   x.r := 0;
   x.pk := false
end;

{ the static link for a routine whose body is at level body, into R0 }
procedure gstatlink(body: integer);
var
   k: integer;
begin
   if level = body - 1 then
      rr('LR      ', 0, 10)
   else begin
      rx('L       ', 1, bias + offsl, 0, 10);
      for k := 1 to level - body do
         rx('L       ', 1, bias + offsl, 0, 1);
      rr('LR      ', 0, 1)
   end
end;

{ The front end's hooks for a machine whose expression registers run
  out.  Slots past R8 and FPR 6 have homes in the frame here (spill),
  up to maxslot in all (more is error 37), so no expression is tight
  and the rest are never called }
function gtight: boolean;
begin
   gtight := false
end;

procedure gunspill(var x: item; save, mark: integer);
begin
   error(37)
end;

procedure gargstore(var t: item; var n: integer; nw: integer);
begin
   error(37)
end;

procedure gargstored(var t: item; n: integer);
begin
   error(37)
end;

{ the argument words, the slots in use, stored below the stack pointer;
  returns their bytes }
function gargs: integer;
var
   i, n, off: integer;
begin
   n := 0;
   for i := 0 to rh - 1 do n := n + slotsize(i);
   if n > 0 then begin
      rf('S       ', 9, n);
      off := 0;
      for i := 0 to rh - 1 do begin
         slotto(i, off, 9);
         off := off + slotsize(i)
      end
   end;
   gargs := n
end;

{ after a call: drop the arguments, the set temporaries the arguments
  made, and bring back what gspill pushed }
procedure gaftercall(n, save, mark: integer);
var
   i, k, off, r: integer;
begin
   if n > 0 then rxd('LA      ', 9, n, 9);
   gstatement;
   grelease(mark);
   k := savk[save];
   savtop := save - k - 1;
   off := 0;
   for i := 0 to k - 1 do begin
      if savk[savtop + 1 + i] = 1 then begin
         r := getpair;
         rx('LD      ', r - 16, off, 0, 9);
         off := off + 8
      end else begin
         r := getreg;
         rx('L       ', r, off, 0, 9);
         off := off + 4
      end
   end;
   if off > 0 then begin
      rx('LA      ', 9, off, 0, 9);
      depth := depth - off
   end
end;

{ the entry address of routine s into register r: its label, or its
  name when it is external }
procedure gentry(r, s: integer);
begin
   if syms[s].ext = 1 then begin
      wop('L       ');
      write(cod, r:1, ',=V(');
      wextname(s);
      writeln(cod, ')');
      pc := pc + 8
   end else acon(r, 'P', syms[s].adr)
end;

{ a Pascal call's return point and its line, in PASLINE, for a
  traceback to say where a routine was called from }
procedure gretmark;
var
   n: integer;
begin
   if not separate and (ncall < maxcall) then begin
      n := gnewlabel;
      write(cod, 'K', n:1);
      write(cod, ' ': 8 - ndigits(n));
      writeln(cod, 'EQU   *');
      ncall := ncall + 1;
      callk[ncall] := n;
      calll[ncall] := line
   end
end;

function ischar(t: integer): boolean;
begin
   if typs[t].form = fsubr then t := typs[t].base;
   ischar := typs[t].form = fchar
end;

{ call fortran routine s by OS linkage: R1 on a list of addresses in
  CSAVE, the last marked X'80'.  The argument words are pushed as for
  a Pascal call; a value argument is passed as its word's address, a
  variable or structured one as the address the word holds.  A char
  is the word's last byte, LOGICAL*1 or INTEGER*1 to FORTRAN.  The
  result comes back in R0 or FPR0 and moves to where gresult looks }
procedure gfortcall(s, save, mark: integer);
var
   n, i, p, t, off: integer;
begin
   n := gargs;
   off := 0;
   for i := 0 to syms[s].npar - 1 do begin
      p := syms[s].par + i;
      t := pars[p].typ;
      if pars[p].isvar or not isscalar(t) then
         rx('L       ', 1, off, 0, 9)
      else rx('LA      ', 1, off, 0, 9);
      if ischar(t) then rx('LA      ', 1, 3, 0, 1);
      rx('ST      ', 1, cplist + 4 * i, 0, 13);
      if not pars[p].isvar and (typs[t].form = freal) then
         off := off + 8
      else off := off + 4
   end;
   if syms[s].npar > 0 then begin
      wop('OI      ');
      writeln(cod, cplist + 4 * (syms[s].npar - 1):1, '(13),X''80''');
      pc := pc + 4
   end;
   rx('LA      ', 1, cplist, 0, 13);
   wop('L       ');
   write(cod, '15,=V(');
   wextname(s);
   writeln(cod, ')');
   pc := pc + 8;
   rr('BALR    ', 14, 15);
   if syms[s].cls = cfunc then
      if typs[syms[s].typ].form = freal then begin
         rx('STD     ', 0, cscr, 0, 13);
         rs('LM      ', 0, 1, cscr, 13)
      end else rr('LR      ', 15, 0);
   gaftercall(n, save, mark)
end;

{ call routine s, whose body is at level body, its argument words in
  the slots }
procedure gcall(s, body, save, mark: integer);
var
   n: integer;
begin
   if syms[s].ext = 2 then gfortcall(s, save, mark)
   else begin
      n := gargs;
      gstatlink(body);
      gentry(15, s);
      rr('BALR    ', 14, 15);
      gretmark(savl[save]);
      gaftercall(n, save, mark)
   end
end;

{ a function's result, into a slot }
procedure gresult(var x: item);
begin
   if isreal(x) then begin
      x.r := getpair;
      rs('STM     ', 0, 1, cscr, 13);
      rx('LD      ', x.r - 16, cscr, 0, 13)
   end else begin
      x.r := getreg;
      rr('LR      ', x.r, 15)
   end;
   x.mode := mreg;
   x.pk := false
end;

function gresultslot: integer;
begin
   gresultslot := offres
end;

{ the frame offset of parameter word k of nw: above the frame's top }
function gparadr(k, nw: integer): integer;
begin
   gparadr := 4 * k
end;

{ the first free frame offset below the header and the slots' homes }
function gframestart(nw: integer): integer;
begin
   gframestart := offspill - 8 * nhome
end;

function gparword(var k: integer; words: integer;
                  real: boolean): integer;
begin
   gparword := k;
   k := k + words
end;

{ the code bases: R12 at label base, R11 4K on }
procedure gbases(c: char; base: integer);
begin
   rr('LR      ', 12, 15);
   rx('LA      ', 11, 2048, 0, 12);
   rx('LA      ', 11, 2048, 0, 11);
   wps('USING   ');
   writeln(cod, c, base:1, ',12,11')
end;

{ the stack pointer: f bytes below the frame's top }
{ R9 := the bottom of block lab's frame, less depth; low is the
  block's lowest local.  The frame's size waits on its deepest
  expression, so it is Q<lab>, an EQU after the block's code }
procedure gspaddr(r, base, lab, low, depth: integer);
begin
   if bias + low - 8 * (maxslot - nhome) - depth >= 0 then begin
      wop('LA      ');
      writeln(cod, r:1, ',Q', lab:1, '-', depth:1, '(', base:1, ')');
      pc := pc + 4
   end else begin
      wop('L       ');
      writeln(cod, r:1, ',=A(Q', lab:1, '-', depth:1, ')');
      pc := pc + 8;
      rr('AR      ', r, base)
   end
end;

procedure gsetsp(lab, low, depth: integer);
begin
   gspaddr(9, 10, lab, low, depth)
end;

{ a routine for PASRTAB: its label, and its symbol or 0 for main }
procedure rtenter(s, lab: integer);
begin
   if nrt < maxrt then begin
      nrt := nrt + 1;
      rtlab[nrt] := lab;
      rtsym[nrt] := s
   end
end;

procedure gprocentry(s, lab, nw, lowest: integer);
begin
   cursym := s;
   rtenter(s, lab);
   curlow := -((-lowest + 7) div 8 * 8);
   maxrh := 0;
   curlab := lab;
   curdyn := 0;
   curbase := lab;
   pc := 0;
   gcomment(s);
   write(cod, 'P', lab:1);
   write(cod, ' ': 8 - ndigits(lab));
   writeln(cod, 'DS    0H');
   if syms[s].ext = 3 then begin
      { a segment's outermost routine: known outside by its name }
      write(cod, '         ENTRY ');
      wextname(s);
      writeln(cod);
      wextname(s);
      write(cod, ' ': 9 - extnlen(s));
      writeln(cod, 'DS    0H')
   end;
   rr('LR      ', 1, 10);
   rr('LR      ', 10, 9);
   rx('S       ', 10, cbias, 0, 13);
   rs('STM     ', 11, 14, bias - 16, 10);
   rx('ST      ', 1, bias - 20, 0, 10);
   rx('ST      ', 0, bias + offsl, 0, 10);
   gbases('P', lab);
   gsetsp(lab, curlow, 0);
   { signed: a frame larger than the storage below it takes R9 past 0 }
   rx('C       ', 9, climit, 0, 13);
   nobrk := true;
   wop('BC      ');
   writeln(cod, '10,*+14');
   pc := pc + 4;
   nobrk := true;
   { the error stub with code 25, stack overflow, and this line }
   rx('L       ', 15, cerr, 0, 13);
   nobrk := true;
   rr('BALR    ', 14, 15);
   nobrk := true;
   wps('DC      ');
   writeln(cod, 'AL1(25),AL3(', symline:1, ')');
   pc := pc + 4
end;

{ the end of a routine: its literals, and its size checked }
procedure gendroutine;
var
   n: integer;
begin
   n := maxrh - nhome;
   if n < 0 then n := 0;
   write(cod, 'Q', curlab:1);
   write(cod, ' ': 8 - ndigits(curlab));
   writeln(cod, 'EQU   ', bias + curlow - 8 * n:1);
   writeln(cod, '         LTORG');
   { the routine's end, for PASRTAB }
   write(cod, 'R', curlab:1);
   write(cod, ' ': 8 - ndigits(curlab));
   writeln(cod, 'EQU   *');

   wps('DROP    ');
   writeln(cod, '12,11');
   gflush
end;

procedure gprocexit(isfunc, real: boolean);
begin
   if real then rs('LM      ', 0, 1, bias + offres, 10)
   else if isfunc then
      if syms[cursym].cls <> cfunc then
         { a Turbo constructor's boolean (gsetresult): a word }
         rx('L       ', 15, bias + offres, 0, 10)
      else
         { a narrow function result (Turbo) was stored as wide as it
           is }
         wload(15, syms[cursym].typ, false, 10, bias + offres);
   rx('LA      ', 9, bias, 0, 10);
   rs('LM      ', 10, 14, bias - 20, 10);
   rr('BCR     ', 15, 14);
   gendroutine
end;

{ main: PASMAIN, called by the run-time's C main as main(argc, argv).
  It takes a save area from the C stack as CSAVE, and p7_init gives it
  the Pascal stack }
procedure gmainentry(inlab, outlab: integer);
begin
   rtenter(0, mainlab);
   curbase := mainlab;
   inmain := true;
   pc := 0;
   writeln(cod, '* the main program');
   writeln(cod, '         ENTRY PASMAIN');
   write(cod, 'P', mainlab:1);
   write(cod, ' ': 8 - ndigits(mainlab));
   writeln(cod, 'DS    0H');
   writeln(cod, 'PASMAIN  DS    0H');
   rs('STM     ', 14, 12, 12, 13);
   gbases('P', mainlab);
   rr('LR      ', 2, 1);
   { CSAVE heads PASGLOB; the C stack goes on where the caller's }
   wop('L       ');
   writeln(cod, '15,=A(PASGLOB)');
   pc := pc + 8;
   rx('ST      ', 13, 4, 0, 15);
   rx('ST      ', 15, 8, 0, 13);
   rx('L       ', 0, 76, 0, 13);
   rr('LR      ', 13, 15);
   rx('ST      ', 0, 76, 0, 13);
   { p7_init(argc, argv, input, output, csave, globals, their size) }
   ss('MVC     ', cplist, 8, 13, 0, 2);
   gla(15, inlab);
   if turbo then rx('LA      ', 15, tprec, 0, 15);
   rx('ST      ', 15, cplist + 8, 0, 13);
   gla(15, outlab);
   if turbo then rx('LA      ', 15, tprec, 0, 15);
   rx('ST      ', 15, cplist + 12, 0, 13);
   rx('ST      ', 13, cplist + 16, 0, 13);
   rx('LA      ', 15, csavesz, 0, 13);
   rx('ST      ', 15, cplist + 20, 0, 13);
   wop('L       ');
   writeln(cod, '15,=A(GLOBSIZE-', csavesz:1, ')');
   pc := pc + 8;
   rx('ST      ', 15, cplist + 24, 0, 13);
   wop('L       ');
   writeln(cod, '15,=A(PASRTAB)');
   pc := pc + 8;
   rx('ST      ', 15, cplist + 28, 0, 13);
   wop('L       ');
   writeln(cod, '15,=A(PASLTAB)');
   pc := pc + 8;
   rx('ST      ', 15, cplist + 32, 0, 13);
   callc('p7_init ');
   { the main program's frame: the header and the slots' homes }
   rr('LR      ', 9, 15);
   rr('LR      ', 10, 9);
   rx('S       ', 10, cbias, 0, 13);
   curlow := gframestart(0);
   maxrh := 0;
   curlab := mainlab;
   curdyn := 0;
   gsetsp(mainlab, curlow, 0);
   if turbo then begin
      { Turbo's ways of writing and its run-time errors (2: its reals
        as the 8087's, $N+); after the frame, since p7_init's result
        (the stack) came in R15 }
      if n87 then rx('LA      ', 15, 3, 0, 0)
      else rx('LA      ', 15, 1, 0, 0);
      rx('ST      ', 15, cplist, 0, 13);
      callc('p7_mode ')
   end
end;

procedure gmainexit;
begin
   callc('p7_done ');
   rx('L       ', 13, 4, 0, 13);
   rs('LM      ', 14, 12, 12, 13);
   rr('SLR     ', 15, 15);
   rr('BCR     ', 15, 14);
   gendroutine;
   inmain := false
end;

{ a program-level variable of size bytes; its label }
function gglobal(size: integer): integer;
var
   n: integer;
begin
   n := gnewlabel;
   wsect(nglob);
   write(cod, 'G', n:1);
   write(cod, ' ': 8 - ndigits(n));
   writeln(cod, 'DS    0D');
   if separate then begin
      { no run-time clears a segment's statics: they are zeros in
        the deck }
      wps('DC      ');
      writeln(cod, size:1, 'XL1''00''');
      gglobal := gbase + globsize
   end else begin
      wps('DS      ');
      writeln(cod, size:1, 'X');
      gglobal := gbase + csavesz + globsize + stdn * stdrec
   end;
   wsect(ncode);
   globsize := globsize + (size + 7) div 8 * 8
end;

{ live floating slots are saved around a call into C, which may use the
  floating registers }
procedure fsave(isload: boolean);
var
   i, j: integer;
begin
   for i := 0 to rh - 1 do
      if slotf[i] then begin
         j := slotj[i];
         if j >= nf - nfpr then
            if isload then
               rx('LD      ', physf(j) - 16, homed(i), 0, 10)
            else rx('STD     ', physf(j) - 16, homed(i), 0, 10)
      end
end;

{ call run-time routine o, its parameter list built; the floating slots
  kept }
procedure gcallrt(o: opname);
begin
   fsave(false);
   callc(o);
   fsave(true)
end;

{ parameter word k of a run-time call: register r }
procedure parg(k, r: integer);
begin
   rx('ST      ', r, cplist + 4 * k, 0, 13)
end;

{ parameter word k: the constant v }
procedure pargimm(k, v: integer);
begin
   loadimm(15, v);
   parg(k, 15)
end;

{ parameter word k: the address of x }
procedure pargadr(k: integer; var x: item);
begin
   gaddrto(15, x);
   parg(k, 15)
end;

{ parameter word k: file f as the run-time sees it -- in Turbo mode
  past TP's record, which the variable begins with }
procedure pargfile(k: integer; var f: item);
begin
   gaddrto(15, f);
   if turbo then rx('LA      ', 15, tprec, 0, 15);
   parg(k, 15)
end;

{ parameter words k and k+1: the real in floating register r }
procedure pargreal(k, r: integer);
begin
   rx('STD     ', r - 16, cplist + 4 * k, 0, 13)
end;

{ call run-time routine o with the top n slots as its arguments }
procedure gcallrtn(o: opname; n: integer);
var
   i: integer;
begin
   for i := 0 to n - 1 do parg(i, physg(slotj[rh - n + i]));
   gcallrt(o);
   for i := 1 to n do freereg(2)
end;

procedure ginit;
var
   i: integer;
begin
   rewrite(cod);
   rewrite(dat);
   rewrite(glb);
   divert := 0;
   havedat := false;
   haveglb := false;
   nobrk := false;
   rserial := 0;
   for i := 0 to lhash do labgen[i] := 0;
   zcnt := 0;
   initebc;
   gstatement;
   savtop := 0;
   labcnt := 0;
   pc := 0;
   depth := 0;
   curdyn := 0;
   inmain := false;
   globsize := 0;
   mainlab := gnewlabel;
   started := false;
   separate := false;
   discard := false;
   quiet := false;
   { on MVS (an EBCDIC host) the compiler lists its source on SYSPRINT,
     as the era's compilers did; a cross compiler on an ASCII host
     lists only when an L+ option asks }
   listing := ord('A') = 193;
   ncode := 'PASCODE ';
   ndata := 'PASDATA ';
   nglob := 'PASGLOB ';
   stdn := 0;
   stdsize := 0;
   nrt := 0;
   ncall := 0
end;

{ input (first) and output, size bytes each: their item addresses.
  A program keeps them after CSAVE; inituniverse calls this before
  the heading says whether it is one }
function gstdfile(size: integer): integer;
begin
   stdn := stdn + 1;
   stdsize := (size + 7) div 8 * 8;
   gstdfile := sbase + (stdn - 1) * stdsize;
   globsize := globsize + stdsize
end;

{ Turbo's RandSeed, size bytes: its item address.  The run-time's
  (P7RSEED), so that a unit may use it without the program }
function gstdvar(size: integer): integer;
begin
   gstdvar := rbase + 16 * 7
end;

{ a segment: its CSECTs are its name, cut to six, and #C, #D, #G }
procedure gunitbegin;
var
   k: integer;
begin
   ncode := '        ';
   for k := 1 to 6 do
      if k <= idlen then ncode[k] := upc(idbuf[k]);
   ndata := ncode;
   nglob := ncode;
   separate := true;
   k := idlen;
   if k > 6 then k := 6;
   ncode[k + 1] := '#';
   ncode[k + 2] := 'C';
   ndata[k + 1] := '#';
   ndata[k + 2] := 'D';
   nglob[k + 1] := '#';
   nglob[k + 2] := 'G';
   globsize := 0
end;

procedure gunitend;
begin
end;

{ routine s is external (1) or fortran (2): called by its name, which
  the call's V-constant makes an external reference.  A fortran call
  takes its parameter list in CSAVE }
procedure gextern(s: integer);
begin
   if syms[s].ext = 2 then
      if syms[s].npar > 16 then error(103)
end;

{ -------------------------------------------------- structures, sets }

{ an address in frame word off of this block: o r,off }
procedure frx(o: opname; r, off: integer);
begin
   if (bias + off >= 0) and (bias + off <= 4095) then
      rx(o, r, bias + off, 0, 10)
   else begin
      rf('L       ', 14, bias + off);
      rx(o, r, 0, 14, 10)
   end
end;

{ n bytes from the address in R1 to the address in R14 }
procedure gmoven(n: integer);
begin
   if n <= 0 then
   else if n <= 256 then ss('MVC     ', 0, n, 14, 0, 1)
   else begin
      rr('LR      ', 0, 1);
      rf('L       ', 15, n);
      rr('LR      ', 1, 15);
      rr('MVCL    ', 14, 0)
   end
end;

{ x := y, n bytes, both addressable; frees what they held }
procedure gcopy(var x, y: item; n: integer);
begin
   gaddrto(14, x);
   gaddrto(1, y);
   gmoven(n);
   gfree(y);
   gfree(x)
end;

{ a structured value parameter: copy what its slot points at into the
  frame }
procedure gcopyin(slot, local, n: integer);
begin
   frx('LA      ', 14, local);
   frx('L       ', 1, slot);
   gmoven(n)
end;

procedure gselectable(var x: item);
begin
   if ((x.mode = mglob) and (x.adr < gbase)) or (x.mode = mtemp) or
      ((x.mode = mlocal) and (x.lev <> level)) then begin
      gaddr(x);
      x.mode := mind;
      x.adr := 0
   end
end;

{ Turbo's variable cast T(x), x still its own type: an ordinal seen
  as a narrower ordinal is its low-order bytes, as TP's programs mean
  it (word(l) the low word); big-endian, those are the last.  Else the
  same storage }
procedure gvarcast(var x: item; t: integer);
var
   d: integer;
begin
   if isordinal(x.typ) and isordinal(t) then begin
      d := typs[x.typ].size - typs[t].size;
      { a value parameter's word of this frame: addrof finds its
        low-order end by the type it is seen as }
      if (x.mode = mlocal) and (x.adr >= 0) and (x.lev = level) then
         d := 0;
      if d > 0 then begin
         gselectable(x);
         x.adr := x.adr + d
      end
   end
end;

{ register r := r * n }
procedure gscale(r, n: integer);
var
   k, sh2: integer;
begin
   if n > 1 then begin
      k := 1;
      sh2 := 0;
      while k < n do begin
         k := k * 2;
         sh2 := sh2 + 1
      end;
      if k = n then sh('SLL     ', r, sh2)
      else if n < 32768 then begin
         wop('MH      ');
         writeln(cod, r:1, ',=H''', n:1, '''');
         pc := pc + 6
      end else begin
         rr('LR      ', 1, r);
         rf('M       ', 0, n);
         rr('LR      ', r, 1)
      end
   end
end;

{ x := the element whose offset is in i's register }
procedure gelement(var x, i: item);
begin
   if x.mode = mind then begin
      rr('AR      ', x.r, i.r);
      freereg(i.r)
   end else begin
      gaddrto(1, x);
      rr('AR      ', i.r, 1);
      x.mode := mind;
      x.r := i.r;
      x.adr := 0
   end
end;

procedure gindex(var x, i: item; lo, hi, n: integer; pk: boolean);
begin
   if i.mode = mconst then begin
      if (i.val < lo) or (i.val > hi) then error(53);
      gselectable(x);
      x.adr := x.adr + (i.val - lo) * n
   end else begin
      gload(i);
      { grange takes lo off the index as it checks it }
      if rangecheck then grange(i.r, lo, hi - lo + 1, 4)
      else if lo <> 0 then addimm(i.r, -lo);
      gscale(i.r, n);
      gelement(x, i)
   end;
   x.pk := pk
end;

{ ------------------------------------------------- conformant arrays }

{ a bound word (mlocal), a constant, or a value in a register, into
  register d: 1 or 15 }
procedure gscratch(d: integer; var b: item);
var
   r: integer;
begin
   if b.mode = mconst then loadimm(d, b.val)
   else if b.mode = mreg then rr('LR      ', d, b.r)
   else begin
      r := framereg(b.lev, d);
      if (bias + b.adr >= 0) and (bias + b.adr <= 4095) then
         rx('L       ', d, bias + b.adr, 0, r)
      else begin
         rf('L       ', 14, bias + b.adr);
         rx('L       ', d, 0, 14, r)
      end
   end
end;

procedure gspan(var s, lo, hi: item);
var
   r: integer;
begin
   if (lo.mode = mconst) and (hi.mode = mconst) then begin
      s.mode := mconst;
      s.val := hi.val - lo.val
   end else begin
      r := getreg;
      gscratch(1, lo);
      gscratch(15, hi);
      rr('SR      ', 15, 1);
      rr('LR      ', r, 15);
      s.mode := mreg;
      s.r := r
   end;
   s.typ := tint;
   s.pk := false
end;

procedure gcsize(var s, lo, hi, st: item; rnd: boolean);
var
   r: integer;
begin
   if st.mode = mreg then r := st.r else r := getreg;
   gscratch(1, lo);
   gscratch(15, hi);
   rr('SR      ', 15, 1);
   rf('A       ', 15, 1);
   if st.mode = mreg then begin
      rr('LR      ', 1, 15);
      rr('MR      ', 0, r);
      rr('LR      ', r, 1)
   end else if st.val = 1 then
      rr('LR      ', r, 15)
   else begin
      rr('LR      ', 1, 15);
      rf('M       ', 0, st.val);
      rr('LR      ', r, 1)
   end;
   if rnd then begin
      rf('A       ', r, 3);
      rf('N       ', r, -4)
   end;
   s.mode := mreg;
   s.r := r;
   s.typ := tint;
   s.pk := false
end;

procedure gcindex(var x, i, lo, hi, span, st: item; pk: boolean);
begin
   gscratch(1, lo);
   rr('SR      ', i.r, 1);
   gscratch(15, hi);
   rr('SR      ', 15, 1);
   if (span.mode <> mconst) or (span.val <> 0) then begin
      if span.mode = mconst then addimm(15, -span.val)
      else rr('SR      ', 15, span.r);
      rr('LTR     ', 15, 15);
      gerrunless(10, 4)
   end;
   rr('CLR     ', i.r, 15);
   gerrunless(12, 4);
   if st.mode = mconst then gscale(i.r, st.val)
   else begin
      rr('LR      ', 1, i.r);
      rr('MR      ', 0, st.r);
      rr('LR      ', i.r, 1);
      freereg(st.r)
   end;
   gelement(x, i);
   x.pk := pk
end;

{ x := y, n bytes, n in the slot on top (or a constant) }
procedure gcopyv(var x, y, n: item);
begin
   if n.mode = mconst then begin
      gaddrto(14, x);
      gaddrto(1, y);
      gmoven(n.val)
   end else begin
      gaddrto(14, x);
      gaddrto(1, y);
      rr('LR      ', 0, 1);
      rr('LR      ', 15, n.r);
      rr('LR      ', 1, 15);
      rr('MVCL    ', 14, 0);
      freereg(n.r)
   end;
   gfree(y);
   gfree(x)
end;

{ a value conformant array: n bytes (in the slot on top, freed) copied
  from where its slot points to below the stack pointer; the slot then
  points at the copy }
procedure gconfin(slot: integer; var n: item);
begin
   rr('LR      ', 15, n.r);
   rf('A       ', 15, 7);
   rf('N       ', 15, -8);
   rr('SR      ', 9, 15);
   rx('C       ', 9, climit, 0, 13);
   gerrunless(10, 25);
   rr('LR      ', 14, 9);
   frx('L       ', 0, slot);
   rr('LR      ', 15, n.r);
   rr('LR      ', 1, 15);
   rr('MVCL    ', 14, 0);
   frx('ST      ', 9, slot);
   freereg(n.r)
end;

procedure gdynbase(slot: integer);
begin
   frx('ST      ', 9, slot);
   curdyn := slot
end;

{ pack and unpack: as gpack, the number of elements span + 1 }
procedure gpackv(var src, dst, span: item; ss2, ds: integer);
begin
   pargadr(0, src);
   pargadr(1, dst);
   if span.mode = mconst then pargimm(2, span.val + 1)
   else begin
      rr('LR      ', 15, span.r);
      rf('A       ', 15, 1);
      parg(2, 15)
   end;
   pargimm(3, ss2);
   pargimm(4, ds);
   gcallrt('p7_pack ');
   if span.mode = mreg then freereg(span.r);
   gfree(dst);
   gfree(src)
end;

{ x := x^, x a pointer }
procedure gderefptr(var x: item);
begin
   gload(x);
   rr('LTR     ', x.r, x.r);
   gerrunless(7, 6);
   x.mode := mind;
   x.adr := 0;
   x.pk := false
end;

{ new(x), n bytes; files: there are files among them }
procedure gnew(var x: item; n: integer; files: boolean);
var
   y: item;
begin
   pargimm(0, n);
   if files then gcallrt('p7_newz ') else gcallrt('p7_new  ');
   y.mode := mreg;
   y.typ := x.typ;
   y.r := getreg;
   y.pk := false;
   rr('LR      ', y.r, 15);
   gstore(x, y)
end;

{ dispose(x): the run-time knows its block's size, and closes the files
  in it; n and files are SLOW-32's }
procedure gdispose(var x: item; n: integer; files: boolean);
begin
   gload(x);
   parg(0, x.r);
   pargimm(1, prevline);
   gcallrt('p7_disp ');
   freereg(x.r)
end;

{ start a constant in the unit's data CSECT, label G<n> }
procedure dbegin(n: integer);
begin
   wsect(ndata);
   write(cod, 'G', n:1);
   write(cod, ' ': 8 - ndigits(n))
end;

procedure dend;
begin
   wsect(ncode)
end;

{ a byte v, as two hex digits }
procedure whex(v: integer);
var
   hex: packed array [1..16] of char;
begin
   hex := '0123456789ABCDEF';
   write(cod, hex[v div 16 + 1], hex[v mod 16 + 1])
end;

{ the string in strbuf, as data: a static item }
procedure gstrlit(var x: item);
var
   n, i: integer;
begin
   n := gnewlabel;
   dbegin(n);
   for i := 1 to strlen do begin
      if (i - 1) mod 24 = 0 then begin
         if i > 1 then begin
            writeln(cod, '''');
            write(cod, '         ')
         end;
         write(cod, 'DC    X''')
      end;
      whex(gchar(strbuf[i]))
   end;
   if turbo then begin
      { a #0 after, so that the literal is a PChar too }
      if strlen = 0 then write(cod, 'DC    X''');
      writeln(cod, '00''')
   end else if strlen = 0 then writeln(cod, 'DS    0C')
   else writeln(cod, '''');
   dend;
   x.mode := mglob;
   x.adr := n;
   x.r := 0;
   x.pk := false
end;

{ a constant set, as data: a static item.  Element k is bit X'80' >>
  (k mod 8) of byte k div 8 }
procedure gconstset(var bits: setbits; var x: item);
var
   n, i, j, b, p: integer;
begin
   n := gnewlabel;
   dbegin(n);
   write(cod, 'DC    X''');
   for i := 0 to 31 do begin
      b := 0;
      p := 128;
      for j := 0 to 7 do begin
         if bits[8 * i + j] then b := b + p;
         p := p div 2
      end;
      whex(b);
      if i = 15 then begin
         writeln(cod, '''');
         write(cod, '         DC    X''')
      end
   end;
   writeln(cod, '''');
   dend;
   x.mode := mglob;
   x.adr := n;
   x.r := 0;
   x.pk := false
end;

{ an SS instruction on two set operands: o x,y, 32 bytes }
procedure setss(o: opname; var x, y: item);
var
   bx, dx, by, dy: integer;
begin
   addrof(x, 1, bx, dx);
   addrof(y, 15, by, dy);
   ss(o, dx, setsize, bx, dy, by)
end;

procedure gsettemp(var bits: setbits; anybits: boolean; var t: item);
var
   c: item;
begin
   if anybits then gconstset(bits, c);
   gtemp(t);
   if anybits then setss('MVC     ', t, c)
   else setss('XC      ', t, t)
end;

{ the element e (loaded) into the set temporary t }
procedure gsetadd(var t, e: item);
var
   b, d: integer;
begin
   rf('CL      ', e.r, setmax);
   gerrunless(12, 8);
   addrof(t, 14, b, d);
   rr('LR      ', 1, e.r);
   sh('SRL     ', 1, 3);
   rx('LA      ', 1, d, 1, b);
   rr('LR      ', 14, e.r);
   rf('N       ', 14, 7);
   rx('LA      ', 15, 128, 0, 0);
   wop('SRL     ');
   writeln(cod, '15,0(14)');
   pc := pc + 4;
   rx('STC     ', 15, cscr, 0, 13);
   ss('OC      ', 0, 1, 1, cscr, 13);
   freereg(e.r)
end;

{ the elements a..b (loaded, b above a) into the set temporary t }
procedure gsetrange(var t, a, b: item);
begin
   pargadr(0, t);
   parg(1, a.r);
   parg(2, b.r);
   pargimm(3, prevline);
   gcallrt('p7_srng ');
   freereg(b.r);
   freereg(a.r)
end;

{ x := x op y, sets: + - * }
procedure gsetop(op: symbol; var x, y: item);
var
   t: item;
begin
   gtemp(t);
   setss('MVC     ', t, x);
   if op = splus then setss('OC      ', t, y)
   else if op = sstar then setss('NC      ', t, y)
   else begin
      setss('NC      ', t, y);
      setss('XC      ', t, x)
   end;
   gfree(y);
   gfree(x);
   t.typ := x.typ;
   x := t
end;

{ x := x rel y, sets: = <> <= >=; a boolean in a slot }
procedure gsetrel(op: symbol; var x, y: item);
var
   bx, dx, by, dy, m: integer;
begin
   if op = sgeq then begin
      addrof(y, 1, bx, dx);
      addrof(x, 15, by, dy)
   end else begin
      addrof(x, 1, bx, dx);
      addrof(y, 15, by, dy)
   end;
   if (op = seql) or (op = sneq) then
      ss('CLC     ', dx, setsize, bx, dy, by)
   else begin
      { a <= b when a * b = a }
      ss('MVC     ', cscr, setsize, 13, dx, bx);
      ss('NC      ', cscr, setsize, 13, dy, by);
      ss('CLC     ', cscr, setsize, 13, dx, bx)
   end;
   gfree(y);
   gfree(x);
   x.r := getreg;
   x.mode := mreg;
   x.pk := false;
   if op = sneq then m := 7 else m := 8;
   gcondval(x.r, m)
end;

{ x := x in y; x loaded, y a set above it }
procedure gin(var x, y: item);
var
   b, d, lz, le: integer;
begin
   addrof(y, 15, b, d);
   lz := gnewlabel;
   le := gnewlabel;
   rf('CL      ', x.r, setmax);
   bc(2, lz);
   rr('LR      ', 1, x.r);
   sh('SRL     ', 1, 3);
   rr('SLR     ', 0, 0);
   rx('IC      ', 0, d, 1, b);
   rr('LR      ', 14, x.r);
   rf('N       ', 14, 7);
   wop('SLL     ');
   writeln(cod, '0,24(14)');
   pc := pc + 4;
   sh('SRL     ', 0, 31);
   gjump(le);
   glabel(lz);
   rr('SLR     ', 0, 0);
   glabel(le);
   gfree(y);
   rr('LR      ', x.r, 0)
end;

{ x := x rel y, strings of n characters }
procedure gstrrel(op: symbol; var x, y: item; n: integer);
var
   bx, dx, by, dy: integer;
begin
   if n <= 256 then begin
      addrof(x, 1, bx, dx);
      addrof(y, 15, by, dy);
      ss('CLC     ', dx, n, bx, dy, by)
   end else begin
      gaddrto(14, x);
      gaddrto(1, y);
      rr('LR      ', 0, 1);
      rf('L       ', 15, n);
      rr('LR      ', 1, 15);
      rr('CLCL    ', 14, 0)
   end;
   gfree(y);
   gfree(x);
   x.r := getreg;
   x.mode := mreg;
   x.pk := false;
   gcondval(x.r, relmask(op))
end;

{ write(f, x: w), x a string of n characters, w loaded above x }
procedure gwrstr(o: opname; var x, w: item; n: integer; var f: item);
begin
   pargadr(0, x);
   pargimm(1, n);
   parg(2, w.r);
   pargfile(3, f);
   gcallrt(o);
   freereg(w.r);
   gfree(x)
end;

{ short-circuit and/or: x (loaded) decides alone when it is false (and)
  or true (or); the right operand's code is jumped over }
function gshortbegin(op: symbol; var x: item): integer;
var
   lab: integer;
begin
   lab := gnewlabel;
   rr('LTR     ', x.r, x.r);
   if op = sand then bc(8, lab) else bc(7, lab);
   gshortbegin := lab
end;

procedure gshortend(var x, y: item; lab: integer);
begin
   gload(y);
   rr('LR      ', x.r, y.r);
   freereg(y.r);
   glabel(lab)
end;

{ ------------------------------------------------------------- reals }

{ the slot of x's register, or n if it holds none }
function slotofx(var x: item; n: integer): integer;
var
   i, s: integer;
begin
   s := n;
   if (x.mode = mreg) or (x.mode = mind) then
      for i := 0 to rh - 1 do
         if slotf[i] = (x.r >= 16) then
            if slotf[i] then begin
               if physf(slotj[i]) = x.r then
                  if slotj[i] >= nf - nfpr then s := i
            end else if physg(slotj[i]) = x.r then
               if slotj[i] >= ng - ngpr then s := i;
   if s > n then s := n;
   slotofx := s
end;

{ free every slot from base up; then the result -- the real in FPR src,
  or the integer in R15 -- into a slot at base }
procedure gsettle(base: integer; var x: item; real: boolean;
                  src: integer);
var
   p, i, s: integer;
begin
   { a real already in the slot at base stays there: the slots above
     go }
   s := -1;
   if real then
      for i := 0 to rh - 1 do
         if slotf[i] then
            if physf(slotj[i]) = src then
               if slotj[i] >= nf - nfpr then s := i;
   if s = base then begin
      while rh > base + 1 do freereg(2);
      x.r := src;
      x.mode := mreg;
      x.pk := false
   end else begin
   if real then rx('STD     ', src - 16, cscr, 0, 13);
   while rh > base do freereg(2);
   if real then begin
      p := getpair;
      rx('LD      ', p - 16, cscr, 0, 13)
   end else begin
      p := getreg;
      rr('LR      ', p, 15)
   end;
   x.r := p;
   x.mode := mreg;
   x.pk := false
   end
end;

{ the integer in register r as a real, into floating register f }
procedure gfloat(f, r: integer);
begin
   rr('LR      ', 1, r);
   wop('X       ');
   writeln(cod, '1,=X''80000000''');
   pc := pc + 8;
   rx('ST      ', 1, cscr + 4, 0, 13);
   wop('MVC     ');
   writeln(cod, cscr:1, '(4,13),=X''4E000000''');
   pc := pc + 10;
   rx('LD      ', f - 16, cscr, 0, 13);
   wop('SD      ');
   writeln(cod, f - 16:1, ',=X''4E00000080000000''');
   pc := pc + 12
end;

{ x as a real in a floating slot above everything; x an integer or a
  real }
function gaspair(var x: item): integer;
var
   p: integer;
begin
   if isreal(x) then begin
      if x.mode <> mreg then gload(x);
      gaspair := x.r
   end else begin
      gload(x);
      p := getpair;
      gfloat(p, x.r);
      gaspair := p
   end
end;

procedure grealop(op: symbol; var x, y: item);
var
   base, px, py: integer;
begin
   base := slotofx(y, slotofx(x, rh));
   px := gaspair(x);
   py := gaspair(y);
   if op in [splus, sminus, sstar, sslash] then begin
      if op = splus then rr('ADR     ', px - 16, py - 16)
      else if op = sminus then rr('SDR     ', px - 16, py - 16)
      else if op = sstar then rr('MDR     ', px - 16, py - 16)
      else begin
         rr('LTDR    ', py - 16, py - 16);
         gerrunless(7, 3);
         rr('DDR     ', px - 16, py - 16)
      end;
      gretmark(prevline);     { where an exponent overflow stops }
      gsettle(base, x, true, px)
   end else begin
      rr('CDR     ', px - 16, py - 16);
      gcondval(15, relmask(op));
      gsettle(base, x, false, 15)
   end
end;

procedure gtoreal(var x: item);
var
   base, p: integer;
begin
   base := slotofx(x, rh);
   p := gaspair(x);
   gsettle(base, x, true, p)
end;

procedure grealneg(var x: item);
begin
   gload(x);
   rr('LCDR    ', x.r - 16, x.r - 16)
end;

{ a run-time routine of a real: o returns a real (r) or an integer }
procedure grealcall(o: opname; var x: item; r: boolean);
var
   base: integer;
begin
   base := slotofx(x, rh);
   gload(x);
   pargreal(0, x.r);
   fsave(false);
   if o = 'atan    ' then callc('p7_atan ')
   else if o = 'exp     ' then callc('p7_exp  ')
   else callc(o);
   if r then rx('STD     ', 0, cscr + 8, 0, 13);
   fsave(true);
   if r then rx('LD      ', x.r - 16, cscr + 8, 0, 13)
   else rr('LR      ', 0, 15);
   if r then gsettle(base, x, true, x.r)
   else begin
      rr('LR      ', 15, 0);
      gsettle(base, x, false, 15)
   end
end;

{ abs, sqr, sqrt of a real: code 1, 2, 14 }
procedure grealfn(code: integer; var x: item);
begin
   gload(x);
   if code = 1 then rr('LPDR    ', x.r - 16, x.r - 16)
   else if code = 2 then begin
      rr('MDR     ', x.r - 16, x.r - 16);
      gretmark(prevline)
   end
   else grealcall('p7_sqrt ', x, true)
end;

procedure gtrunc(var x: item);
begin
   grealcall('p7_trunc', x, false)
end;

{ write(f, x: w: d), x a real, w and d loaded above it }
procedure gwrreal(var x, w, d, f: item);
begin
   pargreal(0, x.r);
   parg(2, w.r);
   parg(3, d.r);
   pargfile(4, f);
   gcallrt('p7_wrr  ');
   freereg(d.r);
   freereg(w.r);
   freepair(x.r)
end;

{ ------------------------------------------------------------- files }

procedure gfilecall(o: opname; var f: item);
begin
   pargfile(0, f);
   gcallrt(o)
end;

procedure gfileopen(o: opname; var f: item; n: integer; text: boolean);
begin
   pargfile(0, f);
   pargimm(1, n);
   pargimm(2, ord(text));
   gcallrt(o)
end;

{ x := o(f), an integer (a real if real); f keeps its register }
procedure gfilefn(o: opname; var f, x: item; real: boolean);
begin
   pargfile(0, f);
   fsave(false);
   callc(o);
   if real then rx('STD     ', 0, cscr + 8, 0, 13);
   fsave(true);
   if real then begin
      x.r := getpair;
      rx('LD      ', x.r - 16, cscr + 8, 0, 13)
   end else begin
      x.r := getreg;
      rr('LR      ', x.r, 15)
   end;
   x.mode := mreg;
   x.pk := false
end;

procedure gfbuf(var f, x: item);
begin
   pargfile(0, f);
   gcallrt('p7_fbuf ');
   x.r := getreg;
   rr('LR      ', x.r, 15);
   x.mode := mind;
   x.adr := 0;
   x.pk := false
end;

procedure gfilebuf(var x: item);
var
   r: integer;
begin
   pargfile(0, x);
   gcallrt('p7_fbuf ');
   if x.mode = mind then r := x.r else r := getreg;
   rr('LR      ', r, 15);
   x.mode := mind;
   x.r := r;
   x.adr := 0;
   x.pk := false
end;

{ write routine o with the top n slots, then file f }
procedure gwrite(o: opname; n: integer; var f: item);
var
   i: integer;
begin
   for i := 0 to n - 1 do parg(i, physg(slotj[rh - n + i]));
   pargfile(n, f);
   gcallrt(o);
   for i := 1 to n do freereg(2)
end;

{ the variable of n bytes at frame offset adr, a file or with files in
  it: o (p7_finit or p7_fcls) }
procedure glocalfile(o: opname; adr, n: integer);
begin
   frx('LA      ', 15, adr);
   parg(0, 15);
   pargimm(1, n);
   gcallrt(o)
end;

{ program parameter k names the file variable at label lab: bound to the
  DD of its name }
procedure gfbind(lab, k: integer);
var
   n, i: integer;
begin
   n := gnewlabel;
   dbegin(n);
   write(cod, 'DC    X''');
   for i := 0 to pplen[k] - 1 do
      if i < 8 then whex(gchar(upc(parpool[ppname[k] + i])));
   writeln(cod, '''');
   dend;
   gla(15, lab);
   if turbo then rx('LA      ', 15, tprec, 0, 15);
   parg(0, 15);
   pargimm(1, k);
   gla(15, n);
   parg(2, 15);
   if pplen[k] < 8 then pargimm(3, pplen[k]) else pargimm(3, 8);
   gcallrt('p7_fbind')
end;

{ reset(f, s) or rewrite(f, s): f's DD is the one string s names (a
  packed array of char, its length its index type's); f stays for the
  open that follows, s is freed }
procedure gfname(var f, s: item);
begin
   pargfile(0, f);
   pargadr(1, s);
   pargimm(2, typs[s.typ].hi - typs[s.typ].lo + 1);
   gcallrt('p7_fname');
   gfree(s)
end;

{ x := o(f), a boolean; f's register, if any, is freed first }
procedure gfilepred(o: opname; var f, x: item);
begin
   pargfile(0, f);
   gcallrt(o);
   gfree(f);
   x.r := getreg;
   rr('LR      ', x.r, 15);
   x.mode := mreg;
   x.pk := false
end;

{ ---------------------------------------- non-local goto, procedures }

{ goto label lab of the block at level tlev, whose lowest frame offset
  is low: back to its frame and its code bases, its stack as at a
  statement, then the jump }
procedure gnonlocal(lab, tlev, low, dyn: integer);
var
   k: integer;
begin
   { the files of the routines left are closed while the stack still
     holds them: those below the stack pointer there will be (a block's
     own conformant arrays, lower still, hold no files) }
   rx('L       ', 1, bias + offsl, 0, 10);
   for k := 1 to level - tlev - 1 do
      rx('L       ', 1, bias + offsl, 0, 1);
   if tlev = 0 then gspaddr(15, 1, mainlab, gframestart(0), 0)
   else gspaddr(15, 1, syms[active[tlev]].adr,
                -((-low + 7) div 8 * 8), 0);
   parg(0, 15);
   gcallrt('p7_fgoto');
   rx('L       ', 1, bias + offsl, 0, 10);
   for k := 1 to level - tlev - 1 do
      rx('L       ', 1, bias + offsl, 0, 1);
   acon(15, 'B', lab);
   acon(14, 'L', lab);
   rr('LR      ', 10, 1);
   rr('LR      ', 12, 15);
   rx('LA      ', 11, 2048, 0, 12);
   rx('LA      ', 11, 2048, 0, 11);
   if tlev = 0 then gsetsp(mainlab, gframestart(0), 0)
   else if dyn <> 0 then frx('L       ', 9, dyn)
   else gsetsp(syms[active[tlev]].adr, -((-low + 7) div 8 * 8), 0);
   rr('BCR     ', 15, 14)
end;

{ the address of the frame slot adr of level l, into R1 }
procedure gslot(l, adr: integer);
var
   b: integer;
begin
   b := framereg(l, 1);
   if (bias + adr >= 0) and (bias + adr <= 4095) then
      rx('LA      ', 1, bias + adr, 0, b)
   else begin
      rf('L       ', 14, bias + adr);
      rx('LA      ', 1, 0, 14, b)
   end
end;

procedure gcallformal(l, adr, save, mark: integer);
var
   n: integer;
begin
   n := gargs;
   gslot(l, adr);
   rx('L       ', 15, 0, 0, 1);
   rx('L       ', 0, 4, 0, 1);
   rr('BALR    ', 14, 15);
   gretmark(savl[save]);
   gaftercall(n, save, mark)
end;

{ procedure s as an argument: two words, its code address and static
  link }
procedure gprocarg(s: integer);
var
   t, u, k, body: integer;
begin
   t := getreg;
   u := getreg;
   if syms[s].isformal then begin
      gslot(syms[s].lev, syms[s].adr);
      rx('L       ', t, 0, 0, 1);
      rx('L       ', u, 4, 0, 1)
   end else begin
      gentry(t, s);
      body := syms[s].lev + 1;
      if level = body - 1 then
         rr('LR      ', u, 10)
      else begin
         rx('L       ', u, bias + offsl, 0, 10);
         for k := 1 to level - body do
            rx('L       ', u, bias + offsl, 0, u)
      end
   end
end;

procedure gpack(var src, dst: item; n, ss2, ds: integer);
begin
   pargadr(0, src);
   pargadr(1, dst);
   pargimm(2, n);
   pargimm(3, ss2);
   pargimm(4, ds);
   gcallrt('p7_pack ');
   gfree(dst);
   gfree(src)
end;

procedure gsetcheck(var y: item; lo, hi: integer);
begin
   if rangecheck then begin
      pargadr(0, y);
      pargimm(1, lo);
      pargimm(2, hi);
      pargimm(3, prevline);
      gcallrt('p7_schk ')
   end
end;

{ Turbo: the set y (addressable) with no element outside lo..hi, a
  temporary if it was not one }
procedure gsetmask(var y: item; lo, hi: integer);
var
   t: item;
begin
   if y.mode <> mtemp then begin
      gtemp(t);
      t.typ := y.typ;
      gcopy(t, y, setsize);
      y := t
   end;
   pargadr(0, y);
   pargimm(1, lo);
   pargimm(2, hi);
   gcallrt('p7_smsk ')
end;

{ a with statement's record x (made selectable): an address in a
  register goes into a stack slot, where spills cannot take it }
procedure gwith(var x: item);
begin
   if x.mode = mind then begin
      rf('S       ', 9, 4);
      depth := depth + 4;
      rx('ST      ', x.r, 0, 0, 9);
      freereg(x.r);
      x.mode := mstk;
      x.lev := depth;
      x.r := 0
   end
end;

procedure gwithfield(var w, x: item; off: integer);
begin
   x := w;
   if w.mode = mstk then begin
      x.r := getreg;
      rxd('L       ', x.r, depth - w.lev, 9);
      x.mode := mind
   end;
   x.adr := w.adr + off
end;

{ a statement's label: the stack pointer is set from the frame }
procedure glabelstmt(lab: integer);
begin
   writeln(cod, '*@', lab:1);
   glabel(lab);
   if curdyn = 0 then
      gsetsp(curlab, curlow, depth)
   else begin
      frx('L       ', 9, curdyn);
      if depth > 0 then rf('S       ', 9, depth)
   end
end;

{ the end: the size of the program-level variables, and END.  After an
  error this may come in the middle of a routine }
{ ------------------------------------------------------ Turbo's units

  A unit's exports are named by the unit and their place in its
  interface (syms[].uord, which every compilation counts alike): '@',
  the unit's name cut to four, and the place in three digits; its
  initialisation is place 0.  So BASE's third export is @BASE003. }

{ unit variable s of size bytes: its label, -s; defined here (the
  unit's own compilation: zeros in the deck) or only used }
function gunitvar(s, size: integer; define: boolean): integer;
begin
   if define then begin
      wsect(nglob);
      write(cod, '         ENTRY ');
      wextname(s);
      writeln(cod);
      wextname(s);
      writeln(cod, ' DS    0D');
      writeln(cod, '         DC    ', size:1, 'XL1''00''');
      wsect(ncode);
      { the CSECT's other statics are placed by offset: count this }
      globsize := globsize + (size + 7) div 8 * 8
   end;
   gunitvar := -s
end;

{ a unit's typed constant s, its data to follow (gdatum ... gdataend):
  its label, -s }
function gunitdata(s: integer): integer;
begin
   wsect(ndata);
   write(cod, '         ENTRY ');
   wextname(s);
   writeln(cod);
   wextname(s);
   writeln(cod, ' DS    0F');
   gunitdata := -s
end;

{ the program's start: unit u's initialisation, routine s, called }
procedure gunitinit(s: integer);
begin
   wop('L       ');
   write(cod, '15,=V(');
   wextname(s);
   writeln(cod, ')');
   pc := pc + 8;
   rr('BALR    ', 14, 15)
end;

{ ------------------------------------------------- Turbo Pascal

  p7's Turbo mode (the MODE TURBO directive), the language of Turbo
  Pascal 5.5.  Its integers are 1, 2 or 4 bytes (wload and wstore),
  worked in 32-bit registers and cut to their width again (gnorm);
  a narrow value parameter is the low-order end of its word, S/370
  being big-endian (addrof).  The rest is here: typed constants as
  data, highest byte first; Turbo's routines; and its strings. }

{ a typed constant's data begins, in the unit's data CSECT, at label n }
procedure gdatabegat(n: integer);
begin
   { a used unit's typed constant (gquietdata): its data is its own
     object's, and the copy the front end parses here is never referred
     to; it is not written (in a unit's own compilation it would come
     before the unit's name, in a CSECT of the program's) }
   discard := quiet;
   if not discard then begin
      wsect(ndata);
      write(cod, 'G', n:1);
      write(cod, ' ': 8 - ndigits(n));
      writeln(cod, 'DS    0F')
   end
end;

{ the same, at a new label: that label }
function gdatabegin: integer;
var
   n: integer;
begin
   n := gnewlabel;
   gdatabegat(n);
   gdatabegin := n
end;

{ size bytes (1, 2 or 4) of value v, the highest first: S/370 is
  big-endian, and Turbo's data are packed to the byte }
procedure gdatum(size, v: integer);
begin
   if discard then
   else if size = 4 then
      writeln(cod, '         DC    FL4''', v:1, '''')
   else begin
      if v < 0 then
         if size = 1 then v := v + 256 else v := v + 65536;
      write(cod, '         DC    XL', size:1, '''');
      if size = 2 then whex(v div 256 mod 256);
      whex(v mod 256);
      writeln(cod, '''')
   end
end;

{ a set typed constant, setsize bytes: element k in byte k div 8 at
  X'80' shr (k mod 8), as gconstset lays constant sets out }
procedure gdataset(var bits: setbits);
var
   i, n, v: integer;
begin
   if not discard then
   for i := 0 to setsize - 1 do begin
      v := 0;
      for n := 0 to 7 do
         v := v * 2 + ord(bits[i * 8 + n]);
      gdatum(1, v)
   end
end;

{ n bytes of zero }
procedure gdataspace(n: integer);
begin
   if (n > 0) and not discard then
      writeln(cod, '         DC    ', n:1, 'XL1''00''')
end;

{ real constant i, as data }
procedure gdatareal(i: integer);
begin
   if not discard then begin
      write(cod, '         DC    ');
      wrealx(i);
      writeln(cod)
   end
end;

{ a typed constant's pointer: the address of global adr (an item
  address: a label, a static, a standard file, a System variable or a
  unit's symbol), off bytes in; or of routine s's code when s > 0 }
procedure gdataaddr(adr, s, off: integer);
var
   k: integer;
begin
   if not discard then begin
      { AL4 and VL4: Turbo's data are packed to the byte, and an A or
        V constant would align itself to a word }
      write(cod, '         DC    ');
      if s > 0 then begin
         if syms[s].ext = 1 then begin
            write(cod, 'VL4(');
            wextname(s)
         end else write(cod, 'AL4(P', syms[s].adr:1)
      end else if adr < 0 then begin
         { a unit's symbol: a V-con, or with an offset an A-con of it
           declared EXTRN (a V-con takes none) }
         if off = 0 then write(cod, 'VL4(') else begin
            write(cod, 'EXTRN ');
            wextname(-adr);
            writeln(cod);
            write(cod, '         DC    A(')
         end;
         wextname(-adr)
      end else if adr < gbase then write(cod, 'AL4(G', adr:1)
      else if adr < sbase then begin
         write(cod, 'AL4(');
         if separate then wcsname(cod, nglob)
         else write(cod, 'PASGLOB');
         write(cod, '+', adr - gbase:1)
      end else if adr < rbase then begin
         k := adr - sbase;
         if k < stdsize then write(cod, 'AL4(P7@INPUT+', k:1)
         else write(cod, 'AL4(P7@OUTPT+', k - stdsize:1)
      end else begin
         k := (adr - rbase) div 16;
         write(cod, 'VL4(');
         if k = 1 then write(cod, 'P7FMODE')
         else if k = 2 then write(cod, 'P7EXPROC')
         else if k = 3 then write(cod, 'P7EXCODE')
         else if k = 4 then write(cod, 'P7ERADDR')
         else if k = 5 then write(cod, 'P7IORES')
         else if k = 6 then write(cod, 'P7HEAPER')
         else write(cod, 'P7RSEED')
      end;
      if off <> 0 then write(cod, '+', off:1);
      writeln(cod, ')')
   end
end;

procedure gdataend;
begin
   if not discard then wsect(ncode);
   discard := false
end;

{ the front end: a used unit's typed constant follows (on), or no more }
procedure gquietdata(on: boolean);
begin
   quiet := on
end;

{ halt(x): the files closed, the program ended with x as its return
  code }
procedure ghalt(var x: item);
begin
   gload(x);
   parg(0, x.r);
   freereg(x.r);
   gcallrt('p7_halt ')
end;

{ randomize: seed (the RandSeed variable) from the clock }
procedure grandomize(var seed: item);
begin
   pargadr(0, seed);
   gcallrt('p7_randz')
end;

{ random(n) (real false: n in a register, the result there too) or
  random (real: x becomes the real), seed the RandSeed variable;
  TP 5.5's generator }
procedure grandom(var seed, x: item; real: boolean);
begin
   if real then begin
      pargadr(0, seed);
      fsave(false);
      callc('p7_randr');
      rx('STD     ', 0, cscr + 8, 0, 13);
      fsave(true);
      x.r := getpair;
      rx('LD      ', x.r - 16, cscr + 8, 0, 13)
   end else begin
      parg(1, x.r);
      pargadr(0, seed);
      gcallrt('p7_rand ');
      rr('LR      ', x.r, 15)
   end;
   x.mode := mreg;
   x.pk := false
end;

{ upcase(x), x a char: its capital, by the run-time's toupper, which
  knows EBCDIC's three ranges of letters }
procedure gupcase(var x: item);
begin
   gload(x);
   parg(0, x.r);
   gcallrt('p7_upc  ');
   rr('LR      ', x.r, 15)
end;

{ x reduced to type t's width: Turbo's integer, word, byte and
  shortint live in registers as their own values, so a result worked
  in 32 bits is cut and extended again }
procedure gnorm(var x: item; t: integer);
var
   n: integer;
begin
   n := tsize(t);
   gload(x);
   if n = 1 then begin
      if typs[t].lo < 0 then begin
         sh('SLL     ', x.r, 24);
         sh('SRA     ', x.r, 24)
      end else
         rf('N       ', x.r, 255)
   end else if n = 2 then begin
      sh('SLL     ', x.r, 16);
      if typs[t].lo < 0 then sh('SRA     ', x.r, 16)
      else sh('SRL     ', x.r, 16)
   end
end;

{ x := not x, bit by bit (Turbo) }
procedure gbitnot(var x: item);
begin
   gload(x);
   rf('X       ', x.r, -1)
end;

{ Turbo's hi (code 18), lo (19) and swap (20) of x }
procedure gbyteop(code: integer; var x: item);
begin
   gload(x);
   if code = 18 then begin
      sh('SRL     ', x.r, 8);
      rf('N       ', x.r, 255)
   end else if code = 19 then
      rf('N       ', x.r, 255)
   else begin
      rr('LR      ', 1, x.r);
      rf('N       ', 1, 255);
      sh('SLL     ', 1, 8);
      sh('SRL     ', x.r, 8);
      rf('N       ', x.r, 255);
      rr('OR      ', x.r, 1)
   end
end;

{ inc(x, n) (up) or dec(x, n): x is the variable's address in x.r
  (mode mind, adr 0), n a constant or a register above it; the store
  cuts the result to x's width.  With $R+ the result is checked to be
  in lo..hi, unless hi is less than lo }
procedure gincrc(var x, n: item; up: boolean; lo, hi: integer);
var
   t: integer;
begin
   t := getreg;
   wload(t, x.typ, x.pk, x.r, 0);
   if n.mode = mconst then begin
      if up then addimm(t, n.val) else addimm(t, -n.val)
   end else begin
      if up then rr('AR      ', t, n.r)
      else rr('SR      ', t, n.r)
   end;
   if rangecheck and (lo <= hi) then chkreg(t, lo, hi);
   wstore(t, x.typ, x.pk, x.r, 0);
   freereg(t);
   if n.mode <> mconst then freereg(n.r);
   freereg(x.r)
end;

{ a temporary of n bytes on the stack, released with the statement }
procedure gtempn(var x: item; n: integer);
begin
   n := (n + 7) div 8 * 8;
   rf('S       ', 9, n);
   depth := depth + n;
   x.mode := mtemp;
   x.adr := depth;
   x.r := 0;
   x.pk := false
end;

procedure gfilestr(var f, x: item; n: integer);
begin
   pargfile(0, f);
   pargadr(1, x);
   pargimm(2, n);
   gcallrt('p7_rdt  ');
   gfree(x)
end;

{ ------------------------------------------------- Turbo's strings

  A Turbo string is a length byte and up to 255 characters.  A string
  value that is not a variable's is made in a 256-byte temporary on the
  stack (t, typed by the front end); the operations are run-time
  routines. }

{ the string parameter's value, from the address in its parameter
  word slot into its frame place local, at most n characters }
procedure gstrcopyin(slot, local, n: integer);
begin
   frx('LA      ', 15, local);
   parg(0, 15);
   pargimm(1, n);
   frx('L       ', 15, slot);
   parg(2, 15);
   gcallrt('p7_sasg ')
end;

{ t := the n characters at x (a packed array of char) as a string }
procedure gstrarr(var x, t: item; n: integer);
begin
   gtempn(t, 256);
   pargadr(0, t);
   pargadr(1, x);
   pargimm(2, n);
   gcallrt('p7_sarr ');
   gfree(x)
end;

{ x := x + y: into x if it is a temporary, else into a new one }
procedure gstrcat(var x, y: item);
var
   d: item;
begin
   if x.mode = mtemp then d := x else gtempn(d, 256);
   pargadr(0, d);
   pargadr(1, x);
   pargadr(2, y);
   gcallrt('p7_scat ');
   gfree(y);
   gfree(x);
   x := d
end;

{ t := a string of the one character in register x.r }
procedure gstrchar(var x, t: item);
var
   b, d: integer;
begin
   gtempn(t, 256);
   addrof(t, 1, b, d);
   rx('LA      ', 0, 1, 0, 0);
   rx('STC     ', 0, d, 0, b);
   rx('STC     ', x.r, d + 1, 0, b);
   freereg(x.r)
end;

{ x := (x op y), two strings, or (charx true) the char in x.r (or a
  constant) and the string y; in EBCDIC's order }
procedure gstrcmp(op: symbol; var x, y: item; charx: boolean);
var
   z: item;
begin
   if not charx then pargadr(0, x)
   else if x.mode = mconst then pargimm(0, x.val)
   else parg(0, x.r);
   pargadr(1, y);
   if charx then gcallrt('p7_ccmp ') else gcallrt('p7_tcmp ');
   gfree(y);
   if not charx then gfree(x)
   else if x.mode <> mconst then freereg(x.r);
   x.r := getreg;
   rr('LR      ', x.r, 15);
   x.mode := mreg;
   x.pk := false;
   z.mode := mconst;
   z.typ := x.typ;
   z.val := 0;
   z.lev := 0;
   z.adr := 0;
   z.r := 0;
   z.pk := false;
   gop(op, x, z)
end;

{ x := copy(x, i, n), i and n loaded above x }
procedure gstrcopy(var x, i, n: item);
var
   d: item;
begin
   gtempn(d, 256);
   pargadr(0, d);
   pargadr(1, x);
   parg(2, i.r);
   parg(3, n.r);
   gcallrt('p7_copy ');
   freereg(n.r);
   freereg(i.r);
   gfree(x);
   x := d
end;

{ delete(s, i, n), i and n loaded }
procedure gstrdel(var s, i, n: item);
begin
   pargadr(0, s);
   parg(1, i.r);
   parg(2, n.r);
   gcallrt('p7_del  ');
   freereg(n.r);
   freereg(i.r);
   gfree(s)
end;

{ t := the empty string, as data }
procedure gstrempty(var t: item);
var
   n: integer;
begin
   n := gdatabegin;
   gdatum(1, 0);
   gdataend;
   t.mode := mglob;
   t.adr := n;
   t.r := 0;
   t.pk := false
end;

{ insert(x, s, i): s a variable of at most n characters, i loaded }
procedure gstrins(var x, s, i: item; n: integer);
begin
   pargadr(0, x);
   pargadr(1, s);
   pargimm(2, n);
   parg(3, i.r);
   gcallrt('p7_ins  ');
   freereg(i.r);
   gfree(s);
   gfree(x)
end;

{ x := pos(x, y), strings }
procedure gstrpos(var x, y: item);
begin
   pargadr(0, x);
   pargadr(1, y);
   gcallrt('p7_pos  ');
   gfree(y);
   gfree(x);
   x.r := getreg;
   rr('LR      ', x.r, 15);
   x.mode := mreg;
   x.pk := false
end;

{ a string function's result: a temporary made before the call, its
  address the hidden last argument word }
procedure gstrresult(var t: item);
begin
   gtempn(t, 256)
end;

{ the address of string temporary t, as an argument word }
procedure gstrarg(var t: item);
var
   r: integer;
begin
   r := getreg;
   gaddrto(r, t)
end;

{ str(x: w: d, s): x an integer (w loaded, d unused) or a real (w and d
  loaded), s a variable of at most n characters }
procedure gstrstr(var x, w, d, s: item; n: integer; real: boolean);
begin
   if real then begin
      pargreal(0, x.r);
      parg(2, w.r);
      parg(3, d.r);
      pargadr(4, s);
      pargimm(5, n);
      gcallrt('p7_strr ')
   end else begin
      parg(0, x.r);
      parg(1, w.r);
      pargadr(2, s);
      pargimm(3, n);
      gcallrt('p7_stri ')
   end;
   gfree(s);
   if real then freereg(d.r);
   freereg(w.r);
   freereg(x.r)
end;

{ x := y, strings, x holding at most n characters }
procedure gstrasg(var x, y: item; n: integer);
begin
   pargadr(0, x);
   pargimm(1, n);
   pargadr(2, y);
   gcallrt('p7_sasg ');
   gfree(y);
   gfree(x)
end;

{ val(s, v, c): each an address in a register (mode mind, adr 0), in
  that order; v takes the number as wide as its type, c the position
  of the first wrong character or 0 }
procedure gval(var s, v, c: item; real: boolean);
begin
   { the run-time writes the code as a word, in CSAVE's scratch; it
     goes to c as wide as c is (a Turbo integer is two bytes) }
   pargadr(0, s);
   rx('LA      ', 15, cscr + 24, 0, 13);
   parg(1, 15);
   { the code first, then the value, as Turbo stores them: val(s, i, i)
     leaves the value }
   if real then begin
      fsave(false);
      callc('p7_valr ');
      rx('L       ', 1, cscr + 24, 0, 13);
      wstore(1, c.typ, false, c.r, 0);
      rx('STD     ', 0, 0, 0, v.r);
      fsave(true)
   end else begin
      gcallrt('p7_vali ');
      rx('L       ', 1, cscr + 24, 0, 13);
      wstore(1, c.typ, false, c.r, 0);
      wstore(15, v.typ, false, v.r, 0)
   end;
   freereg(c.r);
   freereg(v.r);
   gfree(s)
end;

{ write(f, x: w), x a string, w loaded }
procedure gwrtstr(var x, w, f: item);
begin
   pargadr(0, x);
   parg(1, w.r);
   pargfile(2, f);
   gcallrt('p7_wrt  ');
   freereg(w.r);
   gfree(x)
end;

{ ---------------------------------------------- Turbo's file routines }

{ o(f, s): s a Turbo string (assign, rename) }
procedure gfilestr2(o: opname; var f, s: item);
begin
   pargfile(0, f);
   pargadr(1, s);
   gcallrt(o);
   gfree(s)
end;

{ o(f, n), n loaded (seek) }
procedure gfileint(o: opname; var f, n: item);
begin
   pargfile(0, f);
   parg(1, n.r);
   gcallrt(o);
   freereg(n.r)
end;

{ o(f, x): x a variable, by its address (a typed file's read and
  write) }
procedure gfilevar(o: opname; var f, x: item);
begin
   pargfile(0, f);
   pargadr(1, x);
   gcallrt(o);
   gfree(x)
end;

{ reset or rewrite of an untyped file, its record size n loaded }
procedure gfileopenr(o: opname; var f, n: item);
begin
   pargfile(0, f);
   parg(1, n.r);
   pargimm(2, 0);
   gcallrt(o);
   freereg(n.r)
end;

{ blockread or blockwrite(f, x, n, got): x's address in a register, n
  loaded, got a variable's address (mode mind) or the constant 0.  The
  run-time writes the count as a word, in CSAVE's scratch; it goes to
  got as wide as got is (a word is two bytes) }
procedure gblock(o: opname; var f, x, n, got: item);
begin
   pargfile(0, f);
   parg(1, x.r);
   parg(2, n.r);
   if got.mode = mconst then pargimm(3, 0)
   else begin
      rx('LA      ', 15, cscr + 24, 0, 13);
      parg(3, 15)
   end;
   gcallrt(o);
   if got.mode <> mconst then begin
      rx('L       ', 15, cscr + 24, 0, 13);
      wstore(15, got.typ, false, got.r, 0);
      freereg(got.r)
   end;
   freereg(n.r);
   freereg(x.r)
end;

{ ------------------------------------- Turbo's pointers and routines }

{ x := the entry address of routine s (outermost: no static link) }
procedure gprocaddr(s: integer; var x: item);
begin
   x.r := getreg;
   gentry(x.r, s);
   x.mode := mreg;
   x.pk := false
end;

{ a procedural variable's value v, kept in a temporary t before a call
  through it pushes the slots }
procedure gprocsave(var v, t: item);
begin
   gload(v);
   gtempn(t, 4);
   rxd('ST      ', v.r, depth - t.adr, 9);
   freereg(v.r)
end;

{ a call through the entry address kept in temporary t, its argument
  words in the slots; the routine is outermost, so its static link does
  not matter }
procedure gcallind(var t: item; save, mark: integer);
var
   n: integer;
begin
   n := gargs;
   { gargs moved the stack pointer down by n }
   rxd('L       ', 15, depth - t.adr + n, 9);
   rr('LR      ', 0, 10);
   rr('BALR    ', 14, 15);
   gretmark(savl[save]);
   gaftercall(n, save, mark)
end;

{ Move(src, dst, n) and FillChar(x, n, v): addresses in registers, n
  and v loaded }
procedure gmove(var s, d, n: item);
begin
   parg(0, d.r);
   parg(1, s.r);
   parg(2, n.r);
   { not libc's memmove: PASCRT keeps it private }
   gcallrt('p7_move ');
   freereg(n.r);
   freereg(d.r);
   freereg(s.r)
end;

procedure gfill(var x, n, v: item);
begin
   parg(0, x.r);
   parg(1, v.r);
   parg(2, n.r);
   gcallrt('p7_fill ');   { memset, by the run-time's own name }
   freereg(v.r);
   freereg(n.r);
   freereg(x.r)
end;

{ o(x, n), x the address of a pointer variable in a register, n loaded
  or 0: GetMem, FreeMem, Mark, Release }
procedure gheap(o: opname; var x, n: item);
begin
   parg(0, x.r);
   if n.mode = mreg then parg(1, n.r) else pargimm(1, 0);
   gcallrt(o);
   if n.mode = mreg then freereg(n.r);
   freereg(x.r)
end;

{ x := MemAvail or MaxAvail }
procedure gmemavail(var x: item);
begin
   gcallrt('p7_mavl ');
   x.r := getreg;
   rr('LR      ', x.r, 15);
   x.mode := mreg;
   x.pk := false
end;

{ ----------------------------------------------- Turbo's asm blocks

  An asm block's lines are IFOX00's: an instruction a line or a ';'
  apart, its mnemonic first, its operands after a blank and without
  any, an @name at its start a label of the block's own.  They are put
  in IFOX00's columns, in upper case (but within quotes), r1 .. r15
  made 1 .. 15, and the front end's Pascal names made what IFOX00
  takes: a variable of the routine's own frame D(10), a program's
  static D(13), a routine its label, a constant its value.  The block
  stays in one of its routine's segments, its branches within reach of
  R12. }

{ a block begins: its number }
function gasmbegin: integer;
begin
   asmblk := gnewlabel;
   asmlen := 0;
   asmop := 0;
   asmlablen := 0;
   asmfield := 0;
   asmlines := 0;
   asmnlab := 0;
   gasmbegin := asmblk
end;

procedure asmput(c: char);
begin
   if asmlen < lmax - 20 then begin
      asmlen := asmlen + 1;
      asmbuf[asmlen] := c
   end
end;

procedure asmputn(v: integer);
var
   d: packed array [1..12] of char;
   k, n: integer;
   neg: boolean;
begin
   neg := v < 0;
   if neg then v := -v;
   n := 0;
   repeat
      n := n + 1;
      d[n] := chr(ord('0') + v mod 10);
      v := v div 10
   until v = 0;
   if neg then asmput('-');
   for k := n downto 1 do asmput(d[k])
end;

{ a blank between an instruction's words: the one after the mnemonic
  begins the operands; IFOX00's operands have none }
procedure gasmspace;
begin
   if asmfield = 1 then asmfield := 2
end;

procedure gasmchar(c: char);
begin
   if asmfield = 0 then begin
      if (c = ':') and (asmlablen > 0) then c := ' '
      else begin
         asmfield := 1;
         asmop := 0
      end
   end;
   if c <> ' ' then begin
      if asmfield = 1 then asmop := asmop + 1;
      asmput(c)
   end
end;

{ the end of an instruction: its line, in IFOX00's columns, counted as
  six bytes for the segment's reach }
procedure gasmeol;
var
   k, n: integer;
   q: boolean;
   c: char;
begin
   if (asmlen > 0) or (asmlablen > 0) then begin
      { r1 .. r15 are registers, upper case but within quotes }
      q := false;
      n := 0;
      k := 1;
      while k <= asmlen do begin
         c := asmbuf[k];
         if c = '''' then q := not q;
         if not q and ((c = 'r') or (c = 'R')) and (k < asmlen) and
            ((k = 1) or (k = asmop + 1) or
             not (asmbuf[k - 1] in ['A'..'I', 'J'..'R',
              'S'..'Z', 'a'..'i', 'j'..'r', 's'..'z', '0'..'9', '@',
              '#', '$'])) then
            if asmbuf[k + 1] in ['0'..'9'] then begin
               k := k + 1;
               c := asmbuf[k]
            end;
         if not q then c := upc(c);
         n := n + 1;
         asmbuf[n] := c;
         k := k + 1
      end;
      asmlen := n;
      if asmlines = 0 then write(cod, '!') else write(cod, '~');
      write(cod, pc:1, ' ');
      for k := 1 to asmlablen do write(cod, asmlab[k]);
      write(cod, ' ': 9 - asmlablen);
      if asmlen = 0 then writeln(cod, 'DS    0H')
      else begin
         for k := 1 to asmop do write(cod, asmbuf[k]);
         if asmop < 6 then write(cod, ' ': 6 - asmop)
         else write(cod, ' ');
         for k := asmop + 1 to asmlen do write(cod, asmbuf[k]);
         writeln(cod)
      end;
      pc := pc + 6;
      asmlines := asmlines + 1
   end;
   asmlen := 0;
   asmop := 0;
   asmlablen := 0;
   asmfield := 0
end;

{ a variable's place: lev 0 a static one, else the routine's own
  frame, plus off }
procedure gasmmem(lev, adr, off: integer);
var
   d: integer;
begin
   if asmfield = 0 then asmfield := 1;
   d := -1;
   if lev = 0 then begin
      if (adr >= gbase) and (adr < sbase) and not separate then
         d := adr - gbase + off
   end else
      d := bias + adr + off;
   if (d < 0) or (d > 4095) then
      error(107)
   else begin
      asmputn(d);
      asmput('(');
      if lev = 0 then asmputn(13) else asmputn(10);
      asmput(')')
   end
end;

{ a routine: its entry's name }
procedure gasmproc(s: integer);
var
   k, n: integer;
begin
   if asmfield = 0 then asmfield := 1;
   if syms[s].ext = 1 then begin
      { its external name, as wextname writes it, into the line }
      n := extnlen(s);
      if syms[s].unit = 0 then
         for k := 0 to n - 1 do
            asmput(upc(pool[syms[s].name + k]))
      else begin
         asmput('@');
         for k := 0 to n - 5 do
            asmput(upc(parpool[uname[syms[s].unit] + k]));
         asmputn(syms[s].uord div 100 mod 10);
         asmputn(syms[s].uord div 10 mod 10);
         asmputn(syms[s].uord mod 10)
      end
   end else begin
      asmput('P');
      asmputn(syms[s].adr)
   end
end;

procedure gasmnum(v: integer);
begin
   if asmfield = 0 then asmfield := 1;
   asmputn(v)
end;

{ block b's own label @name, the name in idbuf: J and a number of its
  own; at an instruction's start it is defined there }
procedure gasmlabel(b: integer);
var
   k, j, n: integer;
   same: boolean;
begin
   n := 0;
   for k := 1 to asmnlab do
      if asmll[k] = idlen then begin
         same := true;
         for j := 1 to idlen do
            if asmnm[k][j] <> idbuf[j] then same := false;
         if same then n := k
      end;
   if n = 0 then begin
      if asmnlab = 64 then error(107)
      else begin
         asmnlab := asmnlab + 1;
         n := asmnlab;
         asmnm[n] := idbuf;
         asmll[n] := idlen;
         asmnum[n] := gnewlabel
      end
   end;
   if n > 0 then
      if (asmfield = 0) and (asmlen = 0) and (asmlablen = 0) then begin
         asmlab[1] := 'J';
         asmlablen := 1;
         j := asmnum[n];
         k := 1;
         while k <= j div 10 do k := k * 10;
         while k > 0 do begin
            asmlablen := asmlablen + 1;
            asmlab[asmlablen] := chr(ord('0') + j div k mod 10);
            k := k div 10
         end
      end else begin
         if asmfield = 0 then asmfield := 1;
         asmput('J');
         asmputn(asmnum[n])
      end
end;

procedure gasmend;
begin
   gasmeol
end;

{ ------------------------------------------- Borland Pascal 7's ways }

{ break or continue: the stack back to the loop's depth d (a with's
  slot inside the loop is gone), then to lab }
procedure gloopjump(lab, d: integer);
begin
   if depth > d then rxd('LA      ', 9, depth - d, 9);
   gjump(lab)
end;

{ $Q+: x, worked in 32 bits, must fit type t's width (a 16-bit work
  type), or it is an integer overflow }
procedure gnormq(var x: item; t: integer);
var
   y: item;
begin
   gload(x);
   y := x;
   y.r := getreg;
   rr('LR      ', y.r, x.r);
   gnorm(y, t);
   rr('CR      ', y.r, x.r);
   gerrunless(8, 19);
   freereg(y.r)
end;

{ Include (p7_sadd) or Exclude (p7_sdel) of element e, loaded, in set
  s }
procedure gsetelem(o: opname; var s, e: item);
begin
   pargadr(0, s);
   parg(1, e.r);
   pargimm(2, prevline);
   gcallrt(o);
   freereg(e.r);
   gfree(s)
end;

{ ---------------------------------------------------- Turbo's objects }

{ object type t's virtual-method table: its label, or a unit's export }
procedure wvmt(t: integer);
begin
   if typs[t].vmtsym <> 0 then wextname(typs[t].vmtsym)
   else write(cod, 'G', typs[t].vmtlab:1)
end;

{ register r := the address of type t's virtual-method table }
procedure vmtaddr(r, t: integer);
begin
   wop('L       ');
   write(cod, r:1, ',=');
   if typs[t].vmtsym <> 0 then write(cod, 'V(') else write(cod, 'A(');
   wvmt(t);
   writeln(cod, ')');
   pc := pc + 8
end;

{ a typed constant's pointer to object type t's table (a TStreamRec's
  VmtLink): AL4/VL4, as Turbo's data are packed }
procedure gdatavmt(t: integer);
begin
   if not discard then begin
      write(cod, '         DC    ');
      if typs[t].vmtsym <> 0 then write(cod, 'VL4(')
      else write(cod, 'AL4(');
      wvmt(t);
      writeln(cod, ')')
   end
end;

{ Turbo's RunError(x): run-time error x at this line }
procedure grunerror(var x: item);
begin
   gload(x);
   parg(0, x.r);
   freereg(x.r);
   pargimm(1, prevline);
   gcallrt('p7_runer')
end;

{ object type t's virtual-method table, as data: its instances' size and
  the size negated (as TP's has them), then each virtual method's entry
  address, slot k at 8 + 4(k - 1) }
procedure gvmtbegin(t: integer);
begin
   if not quiet then begin
      wsect(ndata);
      if typs[t].vmtsym <> 0 then begin
         write(cod, '         ENTRY ');
         wvmt(t);
         writeln(cod)
      end;
      wvmt(t);
      writeln(cod, ' DS    0F');
      writeln(cod, '         DC    F''', typs[t].size:1, ''',F''',
              -typs[t].size:1, '''')
   end
end;

procedure gvmtslot(s: integer);
begin
   if not quiet then begin
      write(cod, '         DC    ');
      if syms[s].ext = 1 then write(cod, 'V(') else write(cod, 'A(');
      if syms[s].ext = 1 then wextname(s)
      else write(cod, 'P', syms[s].adr:1);
      writeln(cod, ')')
   end
end;

procedure gvmtend;
begin
   if not quiet then wsect(ncode)
end;

{ with $R+, a virtual call's check that a constructor has set the link
  at off in the instance whose address temporary ts holds }
procedure gvirtcheck(var ts: item; off: integer);
begin
   if rangecheck then begin
      rxd('L       ', 15, depth - ts.adr, 9);
      rxd('L       ', 15, off, 15);
      parg(0, 15);
      pargimm(1, prevline);
      gcallrt('p7_vchk ')
   end
end;

{ the link at adr in this routine's frame set to object type t's table }
procedure gvmtlocal(adr, t: integer);
begin
   vmtaddr(15, t);
   frx('ST      ', 15, adr)
end;

{ a method call's Self: the instance's address, from temporary ts, in
  the next slot }
procedure gselfarg(var ts: item);
var
   r: integer;
begin
   r := getreg;
   rxd('L       ', r, depth - ts.adr, 9)
end;

{ vt := the entry address in slot k of the table whose link is at off
  in the instance whose address temporary ts holds (a virtual call) }
procedure gvirt(var ts, vt: item; off, k: integer);
var
   r: integer;
begin
   r := getreg;
   rxd('L       ', r, depth - ts.adr, 9);
   rxd('L       ', r, off, r);
   rx('L       ', r, 8 + 4 * (k - 1), 0, r);
   gtempn(vt, 4);
   rxd('ST      ', r, depth - vt.adr, 9);
   freereg(r)
end;

{ the instance whose address temporary ts holds is a t: its link set
  to t's table, as a constructor's caller does }
procedure gsetvmt(var ts: item; off, t: integer);
var
   r, v: integer;
begin
   r := getreg;
   v := getreg;
   rxd('L       ', r, depth - ts.adr, 9);
   vmtaddr(v, t);
   rxd('ST      ', v, off, r);
   freereg(v);
   freereg(r)
end;

{ x := TypeOf: t's table's address (byvar false), or the link at off in
  instance x }
procedure gtypeof(var x: item; t, off: integer; byvar: boolean);
begin
   if byvar then begin
      gaddr(x);
      rxd('L       ', x.r, off, x.r)
   end else begin
      x.r := getreg;
      vmtaddr(x.r, t)
   end;
   x.mode := mreg;
   x.pk := false
end;

{ x := y, objects of n bytes: all but x's link to its table at off,
  which TP's assignment leaves as it was }
procedure gobjcopy(var x, y: item; n, off: integer);
begin
   pargadr(0, x);
   pargadr(1, y);
   pargimm(2, n);
   pargimm(3, off);
   gcallrt('p7_ocopy');
   gfree(y);
   gfree(x)
end;

{ x := the word temporary ts holds, in a register }
procedure gtempload(var ts, x: item);
begin
   x.r := getreg;
   rxd('L       ', x.r, depth - ts.adr, 9);
   x.mode := mreg;
   x.pk := false
end;

{ x := a new block of n bytes, its address in a register }
procedure gnewptr(var x: item; n: integer; files: boolean);
begin
   pargimm(0, n);
   if files then gcallrt('p7_newz ') else gcallrt('p7_new  ');
   x.r := getreg;
   rr('LR      ', x.r, 15);
   x.mode := mreg;
   x.pk := false
end;

{ Dispose of the block whose address temporary ts holds }
procedure gdisptemp(var ts: item);
begin
   rxd('L       ', 15, depth - ts.adr, 9);
   parg(0, 15);
   pargimm(1, prevline);
   gcallrt('p7_disp ')
end;

{ a Turbo constructor's result, v (1: built, 0: Fail), a word in the
  result slot it returns from (gprocexit) }
procedure gsetresult(v: integer);
begin
   rx('LA      ', 15, v, 0, 0);
   rx('ST      ', 15, bias + offres, 0, 10)
end;

{ after new(p, Init): the constructor's boolean b; if it failed, the
  object in temporary ts is disposed of and the temporary made nil;
  lab is where a caller's own nil store goes past (glabel it) }
procedure gnewfail(var b, ts: item; var lab: integer);
begin
   lab := gnewlabel;
   gload(b);
   rr('LTR     ', b.r, b.r);
   freereg(b.r);
   bc(7, lab);
   gdisptemp(ts);
   rr('SR      ', 15, 15);
   rxd('ST      ', 15, depth - ts.adr, 9)
end;

{ Turbo's case lo..hi: to lab if register r holds a value in it.
  hi - lo + 1, and -lo, overflow in this compiler when the span does
  not fit or lo is -maxint-1: two signed comparisons then.  (lo <
  -maxint, not lo = -maxint - 1: p7 cannot fold -maxint - 1) }
procedure gcaserange(r, lo, hi, lab: integer);
var
   k: integer;
   wide: boolean;
begin
   wide := lo < -maxint;
   if not wide then
      if lo <= 0 then
         if hi >= maxint + lo then wide := true;
   if wide then begin
      k := gnewlabel;
      rf('C       ', r, lo);
      bc(4, k);
      rf('C       ', r, hi);
      bc(2, k);
      gjump(lab);
      glabel(k)
   end else begin
      rr('LR      ', 1, r);
      addimm(1, -lo);
      rf('CL      ', 1, hi - lo + 1);
      bc(4, lab)
   end
end;

{ a System variable the run-time keeps (k: 1 FileMode, 2 ExitProc,
  3 ExitCode, 4 ErrorAddr): its item address, rbase + 16k, which
  staticbd makes the run-time's own name }
function gcvar(k: integer): integer;
begin
   gcvar := rbase + 16 * k
end;

{ o(s), s a Turbo string, and the line: ChDir, MkDir, RmDir }
procedure gstrrt(o: opname; var s: item);
begin
   pargadr(0, s);
   pargimm(1, prevline);
   gcallrt(o);
   gfree(s)
end;

{ GetDir(d, s): d loaded, s a string variable of at most max }
procedure ggetdir(var d, s: item; max: integer);
begin
   parg(0, d.r);
   freereg(d.r);
   pargadr(1, s);
   pargimm(2, max);
   gcallrt('p7_gdir ');
   gfree(s)
end;

{ Turbo's ParamCount: the words of the step's PARM }
procedure gparamcount(var x: item);
begin
   gcallrt('p7_pcnt ');
   x.r := getreg;
   rr('LR      ', x.r, 15);
   x.mode := mreg;
   x.pk := false
end;

{ Turbo's ParamStr(x), x loaded: a string temporary }
procedure gparamstr(var x: item);
var
   d: item;
begin
   gtempn(d, 256);
   pargadr(0, d);
   parg(1, x.r);
   gcallrt('p7_pstr ');
   freereg(x.r);
   x := d
end;

{ Turbo's IOResult }
procedure gioresult(var x: item);
begin
   gcallrt('p7_iores');
   x.r := getreg;
   rr('LR      ', x.r, 15);
   x.mode := mreg;
   x.pk := false
end;

{ $I+: after an I/O operation, its error ends the program }
procedure giochk;
begin
   pargimm(0, prevline);
   gcallrt('p7_iochk')
end;

{ PASRTAB, the routines for a traceback: their count, then for each
  its first and last address and its name, a length and 31 bytes }
procedure wrtab;
var
   i, k, n, s: integer;
   nm: packed array [1..31] of char;
begin
   wsect(ndata);
   writeln(cod, 'PASRTAB  DC    F''', nrt:1, '''');
   for i := 1 to nrt do begin
      s := rtsym[i];
      for k := 1 to 31 do nm[k] := ' ';
      if s = 0 then begin
         nm := 'the main program               ';
         n := 16
      end else begin
         n := syms[s].len;
         if n > 31 then n := 31;
         for k := 1 to n do nm[k] := upc(pool[syms[s].name + k - 1])
      end;
      writeln(cod, '         DC    A(P', rtlab[i]:1, ',R', rtlab[i]:1,
              '),AL1(', n:1, ')');
      write(cod, '         DC    X''');
      for k := 1 to 16 do whex(gchar(nm[k]));
      writeln(cod, '''');
      write(cod, '         DC    X''');
      for k := 17 to 31 do whex(gchar(nm[k]));
      writeln(cod, '''')
   end;
   wsect(ncode)
end;

procedure gfinish(n: integer);
var
   k, col, w: integer;
begin
   { a Pascal program cannot set its step's return code; the assembler
     can, so a compile that failed fails its assembly too, and a
     procedure's COND stops there }
   if n > 0 then
      writeln(cod, '         MNOTE 12,''PASC370 FOUND ', n:1,
              ' ERRORS''');
   if separate then writeln(cod, '         END')
   else begin
      wrtab;
      { the calls' return points and lines, all at the end: a CSECT
        switch at each call, or each routine, is more changes of
        origin than IEWL takes }
      { as many to a card as column 71 holds: one each was more than
        a quarter of the compiler's own assembler }
      writeln(cod, 'PASLINE  CSECT');
      col := 0;
      for k := 1 to ncall do begin
         w := 8 + ndigits(callk[k]) + ndigits(calll[k]);
         if (col > 0) and (col + 1 + w > 71) then begin
            writeln(cod);
            col := 0
         end;
         if col = 0 then begin
            write(cod, '         DC    ');
            col := 15
         end else begin
            write(cod, ',');
            col := col + 1
         end;
         write(cod, 'A(K', callk[k]:1, '),F''', calll[k]:1, '''');
         col := col + w
      end;
      if col > 0 then writeln(cod);
      writeln(cod, '         DC    A(0)');
      writeln(cod, 'PASGLOB  CSECT');
      writeln(cod, 'GLOBSIZE EQU   *-PASGLOB');
      writeln(cod, '         END   P7@GO')
   end;
   writeln(cod, '* pasc370: ', n:1, ' errors');
   gflush
end;
