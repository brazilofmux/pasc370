program sieve(output);
{ the sieve of Eratosthenes, 8191 flags, 2000 times }
const n = 8190;
var flags: array [0..n] of boolean;
    i, k, prime, count, iter: integer;
begin
   for iter := 1 to 2000 do begin
      count := 0;
      for i := 0 to n do flags[i] := true;
      for i := 0 to n do
         if flags[i] then begin
            prime := i + i + 3;
            k := i + prime;
            while k <= n do begin
               flags[k] := false;
               k := k + prime
            end;
            count := count + 1
         end
   end;
   writeln(' ', count:1, ' primes')
end.
