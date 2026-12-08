program soal4;

uses crt;

type
  TPasien = record
    IDPasien, Nama: string;
    BiayaKonsultasi, BiayaObat, TotalBayar: longint;
  end;

var
  Pasien: array[1..30] of TPasien;
  N, i: integer;

begin
  clrscr;

  write('Jumlah pasien (1-30): ');
  readln(N);

  for i := 1 to N do
  begin
    writeln('Pasien ke-', i);

    write('ID pasien: ');
    readln(Pasien[i].IDPasien);

    write('Nama: ');
    readln(Pasien[i].Nama);

    write('Biaya konsultasi: ');
    readln(Pasien[i].BiayaKonsultasi);

    write('Biaya obat: ');
    readln(Pasien[i].BiayaObat);

    Pasien[i].TotalBayar :=
      Pasien[i].BiayaKonsultasi + Pasien[i].BiayaObat;
  end;

  writeln;
  writeln('=== REKAP TAGIHAN PASIEN ===');

  for i := 1 to N do
  begin
    writeln('ID: ', Pasien[i].IDPasien);
    writeln('Nama: ', Pasien[i].Nama);
    writeln('Total bayar: Rp ', Pasien[i].TotalBayar);
    writeln('-------------------------');
  end;

  readln;
end.

