program JumlahPenumpang;
const
  MAKS = 30;
var
  data: array[1..30] of integer;
  n, i, maks_, mins, idxMaks, idxMin: integer;
  total: longint;
  rata: real;
begin
  repeat
    write('Jumlah data (1..', MAKS, '): ');
    readln(n);
  until (n >= 1) and (n <= MAKS);

  total := 0;
  for i := 1 to n do
  begin
    write('Data ke-', i, ': ');
    readln(data[i]);
    total := total + data[i];
  end;
  rata := total / n;

  maks_ := data[1];  idxMaks := 1;
  for i := 2 to n do
  begin
    if data[i] > maks_ then
    begin
      maks_ := data[i];
      idxMaks := i;
    end;
  end;

  writeln('Total     : ', total);
  writeln('Rata-rata : ', rata:0:2);
  writeln('Maksimum  : ', maks_, ' (indeks ', idxMaks, ')');
end.