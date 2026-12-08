program soal5;
uses crt;

var 
    berat, tinggi, suhu: real;
    pilih : integer;
    lagi : char;

begin
    clrscr;
    repeat 
        writeln('1. hitung indeks massa tubuh');
        writeln('2. cek kategori suhu tubuh');
        writeln('3. hitung kebutuhan air');
        writeln('4. keluar'); writeln;
        writeln('masukkan pilihan (1-4): '); readln(pilih);

        case pilih of
        1: write('tinggi (dalam meter): '); readln(tinggi); write('berat: '); readln(berat); writeln('bmi: ', berat/(tinggi*tinggi)); write('ke menu lagi? (y/n): '); readln(lagi);
        2: write('suhu: '); readln(suhu); if suhu < 37.5 then writeln('normal') else writeln('demam');write('ke menu lagi? (y/n): '); readln(lagi);
        3: write('berat: '); readln(berat); writeln('Kebutuhan Air Minum Harian: ', berat*30, 'ml'); write('ke menu lagi? (y/n): '); readln(lagi);
        4: write('sampai jumpa.');
        end;

    until (pilih=4) or (lagi='N');
end,