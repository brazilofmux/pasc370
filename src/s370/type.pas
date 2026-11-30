   { s370/type.pas -- the S/370 code generator's types }
   opname = packed array [1..8] of char; { a mnemonic or run-time
                                           routine }
   { a non-negative integer: d[1] lowest, base 32768 }
   bignum = record
               n: integer;
               d: array [1..bnmax] of integer
            end;
