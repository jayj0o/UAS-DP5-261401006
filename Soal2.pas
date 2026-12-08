program soal2;
uses crt;

var
    suhu : array[1..50] of real;
    i, n : integer;
    max, min, mean, total : real;
    demam : integer;

begin
    clrscr;
    write('masukkan jumlah data: '); readln(n);
    for i := 1 to n do
    begin
        write('masukkan suhu pasien ke-',i, ': '); readln (suhu[i]);
    end;

    total := 0;
    for i:=1 to n do 
    begin
        total := total + suhu[i];
        mean := total / n;
    end;

    max := suhu[1];
    min := suhu[1];
    for i:=1 to n do 
    begin
        if suhu[i] > max then max := suhu[i];
        if suhu[i] < min  then min := suhu[i]; 
    end;

    demam := 0;
    for i:= 1 to n do 
    begin
        if suhu[i] >= 37.5 then demam := demam + 1;
    end;

    writeln('rata-rata suhu pasien: ', mean:0:2);
    writeln('suhu tertinggi: ', max:0:2);
    writeln('suhu terendah: ', min:0:2);
    writeln('jumlah pasien yg terindikasi demam: ', demam);
end.