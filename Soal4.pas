program soal4;
uses crt;

type
    Tpasien = record
    IDPasien, nama : string;
    BiayaKonsultasi, BiayaObat, TotalBayar : longint;
end;

var 
    data : array[1..30] of Tpasien;
    i, n : integer;

function HitungTotalBayar(BiayaKonsultasi, BiayaObat: longint) : longint;
begin
    HitungTotalBayar := BiayaKonsultasi + BiayaObat;
end;

begin
    clrscr;
    write('masukkan jumlah pasien: '); readln(n);
    for i:=1 to n do 
    begin
        writeln('pasien ke-', i);
        with data[i] do
        begin
            write('nama: '); readln(nama);
            write('id: '); readln(IDPasien);
            write('biaya konsultasi: '); readln(BiayaKonsultasi);
            write('biaya obat: '); readln(BiayaObat);
        end
    end;

    writeln('===rekap tagihan===');
    for i:= 1 to n do 
    begin
        writeln('pasien ke-', i);
        with data[i] do
        begin
            writeln('nama: ', nama);
            writeln('id: ', IDPasien);
            writeln('tagihan: ', HitungTotalBayar(BiayaKonsultasi, BiayaObat));
            writeln;
        end
    end;
end.