(*$E+*)
program paschi(output);
{ An ISPF dialog in Pascal: VDEFINE ties two Pascal variables to the
  panel's fields, DISPLAY shows the panel until END, and VGET and
  VPUT keep the name in the user's profile from run to run.  ISPLINK
  is reached through ISPL, a few lines of assembler: one entry for
  each number of arguments, its return code as the function's. }
type
   c8 = packed array [1..8] of char;
   c40 = packed array [1..40] of char;
var
   name, msg: c40;
   rc, i: integer;
function ispl2(svc, a: c8): integer; fortran;
function ispl3(svc, a, b: c8): integer; fortran;
function ispl5(svc, a: c8; var v: c40; fmt: c8;
               len: integer): integer; fortran;
procedure greet;
var h: c8; k, n: integer;
begin
   h := 'Hello,  ';
   for k := 1 to 40 do msg[k] := ' ';
   for k := 1 to 7 do msg[k] := h[k];
   n := 32;
   while (n > 0) and (name[n] = ' ') do n := n - 1;
   for k := 1 to n do msg[7 + k] := name[k];
   msg[8 + n] := '.'
end;
begin
   for i := 1 to 40 do begin name[i] := ' '; msg[i] := ' ' end;
   rc := ispl5('VDEFINE ', '(PNAME) ', name, 'CHAR    ', 40);
   rc := ispl5('VDEFINE ', '(PMSG)  ', msg, 'CHAR    ', 40);
   rc := ispl3('VGET    ', '(PNAME) ', 'PROFILE ');
   repeat
      rc := ispl2('DISPLAY ', 'PASCHI  ');
      if rc = 0 then greet
   until rc <> 0;
   rc := ispl3('VPUT    ', '(PNAME) ', 'PROFILE ');
   rc := ispl2('VDELETE ', '*       ')
end.
