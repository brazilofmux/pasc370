program divleast(output);
{ hand-checked: -2147483648 div -1 does not fit, which DR answers with
  a program interrupt; a divisor of -1 otherwise }
var i, j: integer;
begin
   j := -1;
   i := 7;
   writeln(i div j, (-i) div j, i div (-1));
   i := -maxint - 1;
   writeln(i div 2);
   i := i div j
end.
