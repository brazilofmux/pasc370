program tpdos370;
{ hand-checked: the Dos unit on MVS -- FindFirst and FindNext search
  the catalog under the user's prefix (SRCH*.* is HERC01.SRCH*.*),
  every data set an archive file; GetFAttr, FSearch, FExpand on data
  sets the program makes and erases }
uses dos;
var s: searchrec; f: text; g: file; a: word; n: integer;
procedure mk(nm: string);
begin
  assign(f, nm); rewrite(f); writeln(f, 'x'); close(f)
end;
begin
  mk('SRCHA.TXT'); mk('SRCHB.PAS'); mk('SRCHC.TXT');
  findfirst('SRCH*.*', anyfile, s);
  while doserror = 0 do begin
    writeln(s.name, ' ', s.attr);
    findnext(s)
  end;
  writeln('end ', doserror);
  n := 0;
  findfirst('SRCH*.TXT', archive, s);
  while doserror = 0 do begin n := n + 1; findnext(s) end;
  writeln('txt ', n);
  findfirst('NOSUCH*.*', anyfile, s); writeln('none ', doserror);
  assign(g, 'SRCHA.TXT'); getfattr(g, a); writeln('attr ', a, ' ',
      doserror);
  assign(g, 'SRCHNOPE.TXT'); getfattr(g, a); writeln('nope ', doserror);
  writeln(fsearch('SRCHB.PAS', ''), ' [', fsearch('SRCHZ.PAS', ''),
      ']');
  writeln(pos('.SRCHC.TXT', fexpand('srchc.txt')) > 0);
  assign(f, 'SRCHA.TXT'); erase(f);
  assign(f, 'SRCHB.PAS'); erase(f);
  assign(f, 'SRCHC.TXT'); erase(f);
  findfirst('SRCH*.*', anyfile, s); writeln('after ', doserror)
end.
