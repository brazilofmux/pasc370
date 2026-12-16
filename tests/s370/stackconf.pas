program stackconf(output);
{ hand-checked: conformant arrays copied by value, until the stack
  meets the heap, whose block is as it was each time }
type
   big = array [1..100000] of integer;
var
   x: big;
   h: ^big;
   i: integer;
procedure copied(a: array [l..u: integer] of integer; n: integer);
begin
   if (h^[1] <> 77) or (h^[100000] <> 78) then writeln('heap lost');
   a[l] := n;
   if n = 5 then writeln('five deep');
   copied(x, n + 1)
end;
begin
   new(h);
   for i := 1 to 100000 do begin
      x[i] := i;
      h^[i] := 77
   end;
   h^[100000] := 78;
   copied(x, 1)
end.
