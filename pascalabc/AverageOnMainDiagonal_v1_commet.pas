program AverageOnMainDiagonal; // Назва програми

var
  matrix: array[1..100, 1..100] of real; // Двовимірний масив дійсних чисел розміром до 100x100
  n, i, j: integer; // n — розмір матриці, i та j — лічильники циклів
  sum, average: real; // sum — сума елементів головної діагоналі, average — середнє арифметичне

begin // Початок основного блоку програми
  writeln('Enter the size of the square matrix (n):'); // Виводимо запит розміру матриці
  readln(n); // Зчитуємо розмір матриці n

  writeln('Enter the elements of the matrix:'); // Виводимо запит на введення елементів
  for i := 1 to n do // Цикл по рядках матриці від 1 до n
    for j := 1 to n do // Цикл по стовпцях матриці від 1 до n
      read(matrix[i, j]); // Зчитуємо елемент матриці в рядку i та стовпці j

  sum := 0; // Обнуляємо змінну суми перед підрахунком
  for i := 1 to n do // Проходимо по головній діагоналі (індекси [i, i])
    sum := sum + matrix[i, i]; // Додаємо елемент головної діагоналі до суми

  average := sum / n; // Обчислюємо середнє арифметичне елементів головної діагоналі

  writeln('The average of the main diagonal elements is: ', average:0:2); // Виводимо результат із 2 знаками після коми
end. // Кінець програми