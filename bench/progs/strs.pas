program strs(output);
{ arrays of char and records, copied and compared }
type name = packed array [1..16] of char;
     rec = record key: integer; nm: name end;
var a: array [1..200] of rec; i, j, n, swaps, rep: integer; t: rec;
begin
   for i := 1 to 200 do begin
      a[i].key := (i * 7919) mod 1000;
      a[i].nm := 'abcdefghijklmnop'
   end;
   for rep := 1 to 20 do begin
   for i := 1 to 200 do a[i].key := (i * 7919) mod 1000;
   swaps := 0;
   for i := 1 to 199 do
      for j := 200 downto i + 1 do
         if a[j - 1].key > a[j].key then begin
            t := a[j - 1]; a[j - 1] := a[j]; a[j] := t;
            swaps := swaps + 1
         end
   end;
   writeln(' ', swaps:1, ' swaps ', a[1].key:1, ' ', a[200].key:1)
end.
