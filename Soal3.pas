program soal3;
uses crt;

var 
    nama : string;
    med, konsul, total : longint;
    isBPJS : char;

function HitungTotalBiaya(konsultasi, obat: longint) : longint;
begin
    HitungTotalBiaya := konsultasi + obat;
end;

procedure CetakTagihan(nama:string; total:longint; isBPJS:char);
begin
    writeln('===TAGIHAN===');
    writeln('nama :', nama);
    if (isBPJS = 'Y') or (isBPJS = 'y') then writeln('total: Rp0')
    else writeln('total: ', total);
end;

begin
    clrscr;
    write('masukkan nama: '); readln(nama);
    write('biaya konsultasi: '); readln(konsul);
    write('biaya obat: '); readln(med);
    write('BPJS? (Y/N): '); readln(isBPJS);
    total := HitungTotalBiaya(konsul, med);
    CetakTagihan(nama, total, isBPJS);
end.