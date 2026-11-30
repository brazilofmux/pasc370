program tpasm370;
{ asm blocks on S/370, in IFOX00's syntax: an assembler function whose
  result is left in R15, a block reading and writing a static and a
  parameter, a block's own label and a branch to it, a literal;
  hand-checked }
var total: longint; k: longint;
function triple(x: longint): longint; assembler;
asm
   L     r15,x
   LR    1,15
   AR    15,1
   AR    15,1
end;
procedure addto(var t: longint; n: longint);
begin
   asm
      L     1,t
      L     2,0(1)
      A     2,n
      ST    2,0(1)
   end
end;
begin
   total := 5;
   asm
      L     1,total
      A     1,=F'10'
      ST    1,total
   end;
   writeln(total, ' ', triple(7));
   asm
      LA    2,0
      LA    3,5
@loop:
      AR    2,3
      BCT   3,@loop
      ST    2,total
   end;
   writeln(total);
   k := 100; addto(k, 23); writeln(k)
end.
