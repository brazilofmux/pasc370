program expovf(output);
{ hand-checked: exp past the machine's largest real is an error }
var x: real;
begin
   x := 174;
   writeln(exp(x) > 1e75);
   x := exp(x + 1)
end.
