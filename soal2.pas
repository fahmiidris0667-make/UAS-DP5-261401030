program soal2;
uses crt;

var
  Suhu: array[1..50] of real;
  N, i, Demam: integer;
  Total, RataRata, Tertinggi: real;

begin
  clrscr;

  write('Jumlah pasien (1-50): ');
  readln(N);

  Total := 0;
  Demam := 0;

  for i := 1 to N do
  begin
    write('Suhu pasien ke-', i, ': ');
    readln(Suhu[i]);

    Total := Total + Suhu[i];

    if Suhu[i] >= 37.5 then
      Demam := Demam + 1;
  end;

  Tertinggi := Suhu[1];

  for i := 1 to N do
    if Suhu[i] > Tertinggi then
      Tertinggi := Suhu[i];

  RataRata := Total / N;

  writeln('Rata-rata suhu: ', RataRata:0:2);
  writeln('Suhu tertinggi: ', Tertinggi:0:2);
  writeln('Jumlah pasien demam: ', Demam);

  readln;
end.
