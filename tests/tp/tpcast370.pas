program tpcast370;
{ hand-checked: a variable cast to a narrower ordinal is its low-order
  bytes, wherever the variable lives -- a value parameter's word, an
  enclosing routine's local, through a pointer, a typed constant; and
  read as well as written }
const k: longint = $12345678;
var l: longint; p: ^longint;
procedure outer;
var m: longint;
  procedure inner;
  begin word(m) := $BEEF; writeln(byte(m), ' ', word(m))
  end;
begin m := $10000; inner; writeln(m) end;
procedure par(i: integer; v: longint);
begin
  writeln(byte(i), ' ', word(v), ' ', byte(v));
  byte(i) := 9; word(v) := 1; writeln(i, ' ', v)
end;
begin
  outer;
  par($0102, $00030004);
  new(p); p^ := $70008; writeln(word(p^)); word(p^) := 2; writeln(p^);
  writeln(byte(k), ' ', word(k));
  l := -1; byte(l) := 0; writeln(l)
end.
