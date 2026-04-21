program Project1;

{$APPTYPE CONSOLE}
{$R *.res}

uses
  System.SysUtils;

const
  FileName = 'demo.txt';

Var
  A, M, M_Unique: Array [1..100] of Integer;
  i, j, k, R, C, k_unique: Integer;
  F: TextFile;
  S: String;

BEGIN

  Randomize;

  Writeln('Масив А :');
  for i := 1 to 100 do
  begin
    A[i] := Random(500);
    Write(A[i], ' ');
  end;
  Writeln;

  k := 0;
  for i := 1 to 100 do
  begin
    if (A[i] mod 3 = 1) AND (A[i] mod 5 = 2) then
    begin
      k := k + 1;
      M[k] := A[i];
    end;
  end;
  if k = 0 then
  begin
    Writeln('Не знайдено чисел, що вiдповiдають критерiям (mod 3 = 1 ТА mod 5 = 2).');
  end
  else if k = 1 then
  begin
    Writeln('Знайдено лише одне число. Сортування не потрiбне: ', M[1]);
  end
  else
  begin
    Writeln('Знайдено ', k, ' чисел.');
    for i := 1 to k - 1 do
      for j := i + 1 to k do
      begin
        if M[i] > M[j] then
        begin
          R := M[i];
          M[i] := M[j];
          M[j] := R;
        end;
      end;
  end;

  if k > 0 then
  begin
    k_unique := 1;
    M_Unique[1] := M[1];

    for i := 2 to k do
    begin
      if M[i] <> M[i-1] then
      begin
        k_unique := k_unique + 1;
        M_Unique[k_unique] := M[i];
      end;
    end;

    Writeln('Знайдено ', k_unique, ' унiкальних чисел.');
  end
  else
  begin
    k_unique := 0;
  end;

  if k_unique > 0 then
  begin
    AssignFile(F, FileName);

    Rewrite(F);

    Writeln(F,k_unique);
    Writeln;
    for i := 1 to k_unique do
    begin
    Writeln(F, M_Unique[i]);
    end;

    CloseFile(F);

    Writeln('Що лежить в ', FileName);
    AssignFile(F, FileName);
    Reset(F);

    while not Eof(F) do
    begin
    Readln(F, S);
    Writeln(S);
    end;

  CloseFile(F);

  end;
  Writeln('Чи хочете вивести ще раз масив з файлу? (1 так, 0 нi)');
  Readln(C);
  if C = 1  then
  begin
  AssignFile(F, FileName);

  Reset(F);
  while not Eof(F) do
   begin
   Readln(F, S);
   Writeln(S);
   end;

   CloseFile(F);
  end else
  Writeln('Ну добре...');
readln;
END.

