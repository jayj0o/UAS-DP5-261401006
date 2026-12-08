program soal1;
uses crt;

var
    i, j, n: integer;

begin
    clrscr;
    repeat 
    begin
        write('input n: '); readln(n);
    end;
    until (n >= 1) and (n mod 2 = 1);

    for i:=1 to n do
        begin
            for j:=1 to n do 
            begin
                if i = j then write('x')
                else write('#');
            end; writeln;
        end;
    
end.