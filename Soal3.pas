program HitungTotalTiket;
uses crt;
type
  TArr = array[1..100] of integer;   

function HitungTotal(const a: TArr; n: integer): longint;
var
  i: integer;
  t: longint;
begin
  t := 0;
  for i := 1 to n do
    t := t + a[i];
  HitungTotal := t;                  
end;

function HitungRata(const a: TArr; n: integer): real;
begin
  HitungRata := HitungTotal(a, n) / n;
end;

function CariMaks(const a: TArr; n: integer): integer;
var
  i, m: integer;
begin
  m := a[1];
  for i := 2 to n do
    if a[i] > m then m := a[i];
  CariMaks := m;
end;

function IsPrima(x: integer): boolean;
var
  i: integer;
begin
  IsPrima := x >= 2;
  for i := 2 to x - 1 do
    if x mod i = 0 then IsPrima := false;
end;

procedure BacaData(var a: TArr; var n: integer);   
var
  i: integer;
begin
  repeat
    write('Jumlah data (1..100): ');
    readln(n);
  until (n >= 1) and (n <= 100);
  for i := 1 to n do
  begin
    write('Data ke-', i, ': ');
    readln(a[i]);
  end;
end;

procedure TampilData(const a: TArr; n: integer);
var
  i: integer;
begin
  for i := 1 to n do
    write(a[i], ' ');
  writeln;
end;

procedure Tukar(var x, y: integer);
var
  t: integer;
begin
  t := x;
  x := y;
  y := t;
end;

var
  data: TArr;
  n: integer;
begin
  BacaData(data, n);
  TampilData(data, n);
  writeln('Total     : ', HitungTotal(data, n));
  writeln('Rata-rata : ', HitungRata(data, n):0:2);
  writeln('Maksimum  : ', CariMaks(data, n));
  if IsPrima(n) then
    writeln(n, ' adalah bilangan prima')
  else
    writeln(n, ' bukan bilangan prima');
end.