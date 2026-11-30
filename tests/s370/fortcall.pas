{$E+}
program fortcall(output);
{ calls into FORTRAN, compiled by fort370 (fortcall.f): standard OS
  linkage, every argument by address }
type ivec = array [1..5] of integer;
     rvec = array [1..3] of real;
var a: ivec;
    r: rvec;
    i, k: integer;
    ch: char;
function dhyp2(x, y: real): real; fortran;
function isum(n: integer; var v: ivec): integer; fortran;
procedure scale(n: integer; var v: rvec; f: real); fortran;
procedure bump(var k: integer); fortran;
procedure ccopy(c: char; var d: char); fortran;
begin
   for i := 1 to 5 do a[i] := i * i;
   writeln('isum ', isum(5, a):1);
   writeln('hyp2 ', dhyp2(3.0, 4.0):5:1);
   for i := 1 to 3 do r[i] := i;
   scale(3, r, 2.5);
   for i := 1 to 3 do write(r[i]:6:2);
   writeln;
   k := 41;
   bump(k);
   writeln('bump ', k:1);
   writeln('nested ', isum(2, a) + trunc(dhyp2(1.0, 2.0)):1);
   ch := '?';
   ccopy('Q', ch);
   writeln('char ', ch, ' ', ord(ch) = ord('Q'))
end.
