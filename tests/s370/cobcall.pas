{$E+}
program cobcall(output);
{ a COBOL subprogram (cobcall.cbl, compiled by cobc370) called with
  the fortran directive: OS linkage, every argument by address, as
  CALL ... USING passes them }
type outrec = record
                 val: integer;
                 tag: packed array [1..4] of char
              end;
var o: outrec;
    k: integer;
procedure subadd(var inval: integer; var res: outrec); fortran;
begin
   k := 41;
   o.tag := '----';
   subadd(k, o);
   writeln('subadd ', o.val:1, ' ', o.tag);
   k := -1000;
   subadd(k, o);
   writeln('subadd ', o.val:1, ' ', o.tag)
end.
