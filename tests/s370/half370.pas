program half370(output);
{ hand-checked (ISO 6.9.3.4): a half is written rounded away from zero,
  and a minus only before a digit not 0 (m3/realhalf, but for its reals
  past hex floating point's range) }
begin
   writeln(2.25:4:1, 0.125:6:2, -2.25:5:1, 0.5:4:1, 125.0:8, 12.5:8);
   writeln(2.5e22:7, 0.05:4:1, 9.95:4:1, 99.5:8);
   writeln(-0.001:6:2, -0.0:5:1, -0.0:10, -0.006:6:2, -1e-9:12)
end.
