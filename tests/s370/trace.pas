program trace(output);
var a: array [1..5] of integer;
procedure inner(k: integer);
begin
   a[k] := 1
end;
procedure middle(k: integer);
begin
   if k > 0 then middle(k - 1) else inner(9)
end;
procedure outer;
begin
   middle(3)
end;
begin
   writeln('start');
   outer
end.
