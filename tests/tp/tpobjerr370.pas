program tpobjerr370;
{ hand-checked, tpobjerr on MVS: a stream that cannot be created
  reports through Error, so StreamError runs.  A data set name's
  qualifier is at most 8 characters, so the run-time cannot open
  HERC01.NOSUCHQUALIFIER.DAT: IOResult 2, ErrorInfo 2 }
uses objects;
var s: tdosstream;
procedure onerr(var st: tstream);
begin
   writeln('err ', st.status, ' ', st.errorinfo)
end;
begin
   streamerror := @onerr;
   s.init('nosuchqualifier.dat', stcreate);
   writeln('status ', s.status);
   s.done
end.
