program rovf370(output);
{ hand-checked: a real past 7.2e75 stops the program at its own line,
  with a traceback, as any other error }
var x: real;
procedure square(var y: real);
begin
   y := y
        * y
end;
begin
   x := 1.0e40;
   writeln(x * 1.0e30, x / 1.0e-30);
   square(x)
end.
