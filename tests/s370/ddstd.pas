(*$E+*)
program ddstd(input, output);
{ hand-checked: input and output given DD names (ext/stdname) }
var
   c: char;
begin
   writeln('to the printer');
   rewrite(output, 'scr1');
   writeln('xy');
   writeln('in the data set');
   rewrite(output, 'scr2');
   reset(input, 'SCR1');
   while not eof do begin
      while not eoln do begin
         read(c);
         write(c)
      end;
      readln;
      writeln('.')
   end
end.
