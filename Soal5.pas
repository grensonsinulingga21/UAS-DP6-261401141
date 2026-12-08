program DompetDigital;
uses crt;
const
  MAKS = 100;
var
  data: array[1..MAKS] of integer;
  n, i, pil: integer;
  total: longint;
begin
  n := 0;
  repeat
    writeln;
    writeln('=========== MENU ===========');
    writeln('1. Cek Saldo');
    writeln('2. Top Up Saldo');
    writeln('3. Beli Tiket');
    writeln('0. Keluar');
    writeln('============================');
    write('Pilih menu: ');
    readln(pil);

    case pil of
      1: begin
           if n < MAKS then
           begin
             n := n + 1;
             write('Masukkan data: ');
             readln(data[n]);
             writeln('Data tersimpan.');
           end
           else
             writeln('Penyimpanan penuh!');
         end;
      2: begin
           if n = 0 then
             writeln('Belum ada data.')
           else
             for i := 1 to n do
               writeln(i, '. ', data[i]);
         end;
      3: begin
           total := 0;
           for i := 1 to n do
             total := total + data[i];
           writeln('Total = ', total);
         end;
      0: writeln('Terima kasih, sampai jumpa kembali!!!');
    else
      writeln('Pilihan Anda tidak valid!');
    end;
  until pil = 0;
end.