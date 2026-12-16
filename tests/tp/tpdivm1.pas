program tpdivm1;
{ hand-checked: a longint wraps, divided by -1; its remainder is 0 }
var i, j, k: longint;
begin
   i := -maxlongint - 1; j := -1; k := 7;
   writeln(i div j, ' ', i mod j, ' ', k div j, ' ', k mod j);
   writeln(i div -1, ' ', i mod -1)
end.
