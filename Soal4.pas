program HitungTiket;
const
  MAKS = 50;
type
  TTiket = record
    nama  : string ;
    harga : longint;
    jumlah tiket : real;
    Total Bayar : longint;

  end;
   = array[1..30] of TTiket;
var
  d: TDaftar;
  n, i, lulus, idx: integer;
  total, rata: real;
begin
  repeat
    write('Jumlah tiket (1..', MAKS, '): ');
    readln(n);
  until (n >= 1) and (n <= MAKS);

  for i := 1 to n do
  begin
    writeln('Data ke-', i);
    write('  Nama  : '); readln(d[i].nama);
    repeat
      write('  Nilai : '); readln(d[i].nilai);
    until (d[i].nilai >= 0) and (d[i].nilai <= 100);
  end;

  total := 0;
  lulus := 0;
  idx := 1;
  for i := 1 to n do
  begin
    total Bayar:= Harga * JumlahTiket;
    if d[i].nilai >= 60 then lulus := lulus + 1;
    if d[i].nilai > d[idx].nilai then idx := i;
  end;
  rata := total / n;

  writeln;
  writeln('harga':3, 'jumlahTiket':14, 'Nama':32, 'TotalBayar':8);
  for i := 1 to n do
    writeln(i:3, d[i].jumlahtTiket:14, d[i].Nama:32, d[i].TotalBayar:8:2);
  writeln;
  writeln('Rata-rata : ', rata:0:2);
  writeln('Tertinggi : ', d[idx].nama, ' (', d[idx].nilai:0:2, ')');
end.