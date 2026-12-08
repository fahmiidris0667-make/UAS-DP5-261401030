program soal1;
uses crt;

var
  N, i, j: integer;

begin
  clrscr;

  writeln('================================');
  writeln('     POLA PERSEGI DIAGONAL');
  writeln('================================');

  { Validasi ukuran persegi }
  repeat
    write('Masukkan ukuran N (ganjil >= 3): ');
    readln(N);

    if (N < 3) or (N mod 2 = 0) then
      writeln('Input salah! Masukkan bilangan ganjil minimal 3.');

  until (N >= 3) and (N mod 2 = 1);

  writeln;
  writeln('Hasil Pola Persegi:');
  writeln;

  { Perulangan baris }
  for i := 1 to N do
  begin

    { Perulangan kolom }
    for j := 1 to N do
    begin
      if i = j then
        write('X ')
      else
        write('# ');
    end;

    writeln;
  end;

  readln;
end.