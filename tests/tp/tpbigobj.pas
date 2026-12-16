program tpbigobj;
{ hand-checked: an object whose link to its virtual methods lies more
  than 4095 bytes in, past an S/370 displacement; by value too }
{$R+}
type
   ta = object
      a: array [1..5000] of char;
      constructor init(c: char);
      procedure p; virtual;
   end;
   tb = object(ta)
      procedure p; virtual;
   end;
var
   x: ta;
   y: tb;
   q: ^ta;
constructor ta.init(c: char); begin a[5000] := c end;
procedure ta.p; begin writeln('ta ', a[5000]) end;
procedure tb.p; begin writeln('tb ', a[5000]) end;
procedure byval(o: ta); begin o.p end;
begin
   x.init('x');
   y.init('y');
   x.p;
   q := @y;
   q^.p;
   byval(y);
   writeln(typeof(q^) = typeof(tb), ' ', typeof(x) = typeof(tb))
end.
