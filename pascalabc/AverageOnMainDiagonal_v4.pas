program AverageOnMainDiagonal_v4;

var
  matrix: array[1..100, 1..100] of real;
  n, i, j: integer;
  posCount, negCount, zeroCount: integer;
  sum, average, minDiag, maxDiag, current: real;

begin
  repeat
    writeln('Enter the size of the square matrix (n from 1 to 100):');
    readln(n);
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
  posCount := 0;
  negCount := 0;
  zeroCount := 0;
  minDiag := matrix[1, 1];
  maxDiag := matrix[1, 1];

  for i := 1 to n do
  begin
    current := matrix[i, i];
    sum := sum + current;

    if current < minDiag then
      minDiag := current;
    if current > maxDiag then
      maxDiag := current;

    if current > 0 then
      inc(posCount)
    else if current < 0 then
      inc(negCount)
    else
      inc(zeroCount);
  end;

  average := sum / n;

  writeln('Average: ', average:0:2);
  writeln('Min on main diagonal: ', minDiag:0:0);
  writeln('Max on main diagonal: ', maxDiag:0:0);
  writeln('Positive: ', posCount, ', Negative: ', negCount, ', Zeros: ', zeroCount);
end.