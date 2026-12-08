program soal3;
uses crt;
var
    nama : string;
    konsultasi,obat, total : longint;
    bpjs: char;

    function hitunngtotalbiaya(konsultasi,obat : longint);
 begin
    hitunngtotalbiaya := konsultasi + obat;
 end;

procedure CetakTagihan(nama : string;total:longint);
begin
    writeln;
    writeln('nama pasien: ', nama);

    if (bpjs = 'Y') or (BPJS = 'y') then
    writeln('Total pembayaran: Rp 0')
    else
    writeln('Total pembayaran: Rp ', Total);
end;

begin
    clrscr
    write('nama pasien:');
    readln(nama);
    write('biaya konsultasi:');
    readln(konsultasi);
    write('biaya obat:');
    readln(obat);
    write('menggunakan bpjs (y/T):');
    readln(bpjs);
    total := HitungTotalBiaya(konsultasi,obat);
    cetak Tagiham(nama,total,bPJS);
    readln;
end.

