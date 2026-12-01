program bplast370;
{ hand-checked: TCollection.LastThat and FirstThat calling a test local
  to the caller, which reads the caller's own variable (the static
  link the S/370 asm in units/objects.pas passes), and ForEach
  summing into it }
uses objects;
type pint = ^tint;
     tint = object(tobject) v: integer; constructor init(a: integer);
            end;
constructor tint.init(a: integer);
begin
  tobject.init; v := a
end;
procedure run;
var c: tcollection; limit, sum, i: integer; p: pint;
  function below(it: pint): boolean; far;
  begin below := it^.v < limit end;
  procedure add(it: pint); far;
  begin sum := sum + it^.v end;
begin
  c.init(10, 5);
  for i := 1 to 6 do c.insert(new(pint, init(i * 10)));
  limit := 35;
  p := c.lastthat(@below); writeln(p^.v);
  p := c.firstthat(@below); writeln(p^.v);
  limit := 5;
  writeln(c.lastthat(@below) = nil);
  sum := 0; c.foreach(@add); writeln(sum)
end;
begin
  run
end.
