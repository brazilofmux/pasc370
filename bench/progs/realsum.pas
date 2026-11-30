program realsum(output);
{ real arithmetic in a loop }
var i: integer; s, x: real;
begin
   s := 0.0;
   x := 1.0;
   for i := 1 to 2000000 do begin
      s := s + x * 0.5;
      x := x + 1.0
   end;
   writeln(' ', s:20:2)
end.
