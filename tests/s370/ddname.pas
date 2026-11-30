{$E+}
program ddname(output);
{ reset(f, name) and rewrite(f, name), Pascal/VS's binding of a file
  to a name (on S/370 a DD, upper case, cut at a blank);
  hand-checked }
type name = packed array [1..12] of char;
var g: text; n: name; c: char;
procedure fill(nm: name; first: char; count: integer);
var f: text; i: integer;
begin
   rewrite(f, nm);
   for i := 0 to count - 1 do write(f, chr(ord(first) + i));
   writeln(f)
end;
procedure show(nm: name);
var f: text;
begin
   reset(f, nm);
   write(nm, ': ');
   while not eoln(f) do begin
      read(f, c);
      write(c)
   end;
   writeln
end;
begin
   fill('one         ', 'a', 5);
   fill('two         ', 'p', 3);
   show('one         ');
   show('two         ');
   { a global file, named by a variable, read back, then named again }
   n := 'two         ';
   reset(g, n);
   read(g, c);
   writeln('g ', c);
   rewrite(g, 'one      ');
   writeln(g, 'xyz');
   reset(g, 'one      ');
   read(g, c);
   writeln('g ', c);
   show('one         ')
end.
