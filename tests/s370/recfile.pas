program recfile(output, people);
{ a file of records on a DD: one element a record, FB of its size, so
  the data set prints (after the program's output) a record a line }
type person = record
                 name: packed array [1..8] of char;
                 city: packed array [1..12] of char
              end;
var people: file of person;
    p: person;
    n: integer;
begin
   rewrite(people);
   p.name := 'WIRTH   '; p.city := 'ZURICH      '; write(people, p);
   p.name := 'HOARE   '; p.city := 'OXFORD      '; write(people, p);
   p.name := 'HANSEN  '; p.city := 'PASADENA    '; write(people, p);
   reset(people);
   n := 0;
   while not eof(people) do begin
      read(people, p);
      n := n + 1;
      writeln(n:1, ' ', p.name, ' ', p.city)
   end;
   writeln('records ', n:1)
end.
