program AverageOnMainDiagonal_v3;

var
  matrix: array[1..100, 1..100] of real;
  n, i, j: integer;
  sum, average: real;

begin
  repeat
    writeln('Enter the size of the square matrix (n from 1 to 100):');
    readln(n);
    if (n < 1) or (n > 100) then
      writeln('Invalid size! Please enter a number between 1 and 100.');
  until (n >= 1) and (n <= 100);

  writeln('Generated matrix:');
  for i := 1 to n do
  begin
    for j := 1 to n do
    begin
      matrix[i, j] := random(-100, 100);
      write(matrix[i, j]:6:0);
    end;
    writeln;
  end;

  sum := 0;
  write('Main diagonal elements: ');
  for i := 1 to n do
  begin
    write(matrix[i, i]:0:0);
    if i < n then
      write(', ');
    sum := sum + matrix[i, i];
  end;
  writeln;

  average := sum / n;

  writeln('Sum of main diagonal elements: ', sum:0:0);
  writeln('Average of main diagonal elements: ', average:0:2);
end.