{$E+}
program fortactual(output);
{ a fortran routine cannot be passed as a procedural actual }
function dhyp2(x, y: real): real; fortran;
procedure apply(function f(a, b: real): real);
begin
   writeln(f(1.0, 2.0))
end;
begin
   apply(dhyp2)
end.
