program stackhuge(output);
{ hand-checked: a routine whose variables are larger than all the
  storage there is }
procedure p;
var a: array [1..3500000] of integer;
begin
   a[1] := 7;
   writeln('not reached', a[1])
end;
begin
   writeln('start');
   p
end.
