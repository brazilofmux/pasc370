program disptwo(output);
{ hand-checked: a block disposed of a second time }
var
   p, q: ^integer;
begin
   new(p);
   q := p;
   dispose(p);
   writeln('once');
   dispose(q);
   writeln('twice')
end.
