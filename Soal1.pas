Program SegitigaSikusiku;
uses crt;
procedure PolaDeret;
var
  n, i, j: integer;
  a, b, c, total: longint;
begin
  clrscr;
  n := BacaAngka('N (1-20): ', 1, 20);

  for i := 1 to n do
  begin
    for j := 1 to n - i do write(' ');
    for j := 1 to 2 * i - 1 do write('*');
    writeln;
  end;

  total := 0;
  for i := 1 to n do
  begin
    write(2 * i - 1, ' ');
    total := total + (2 * i - 1);
  end;
  writeln('= ', total);

  a := 1;
  b := 1;
  i := 1;
  while i <= n do
  begin
    write(a, ' ');
    c := a + b;
    a := b;
    b := c;
    i := i + 1;
  end;
  writeln;
end;
end.

