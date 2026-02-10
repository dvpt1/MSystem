{ДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДЉ®­ое®ў „.‹.ДДДДД}
{                                                                              }
{                             Џа®Ја ¬¬  Є®¤Ёа®ўЄЁ                              }
{                                                                              }
{ДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДД}
{ДДДДДДДДДДДДДДДДДДДДДДДДДДTurbo Pascal  Version 5.0ДДДДДДДДДДДДДДДДДДДДДДДДДДД}
{ДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДCopyright (c)ДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДД}
{ДДДДДДДДДДДДДДДДДДДДДДДД1983,88 Borland InternationalДДДДДДДДДДДДДДДДДДДДДДДДД}
{ДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДДД}
program CipheKey;

uses Crt, Dos;

var
  N : array[0..1999] of word;
  dN, MaxN, i, j : word;
  F : text;

begin
  MaxN:=2000;
  Randomize;
  for i:=0 to MaxN-1 do N[i]:=i;
  while not Keypressed do begin
    j:=Random(MaxN);
    i:=Random(MaxN);
    dN:=N[i];
    N[i]:=N[j];
    N[j]:=dN;
  end;
  Assign(F,'cipher.tbl');
  Rewrite(F);
  for i:=0 to MaxN-1 do begin
    if (i mod 10) = 0 then begin
       writeln(F);
       write(F,'           dw  ',N[i])
    end else write(F,',',N[i]);
  end;
  writeln(F);
  Close(F);
end.
