program fib(output);
{ recursion: calls and returns }
var r: integer;
function f(n: integer): integer;
begin
   if n < 2 then f := n else f := f(n - 1) + f(n - 2)
end;
begin
   r := f(27);
   writeln(' fib(27) = ', r:1)
end.
