program Method_Cramera;

{$APPTYPE CONSOLE}

{$R *.res}

uses
  System.SysUtils;

const
  N = 3;

type
  TMatrix = array[1..N, 1..N] of Real;
  TVector = array[1..N] of Real;

function Det(a1, a2, a3, a4, a5, a6, a7, a8, a9: Real): Real;
begin
  Result := (a1 * a5 * a9) + (a2 * a6 * a7) + (a3 * a4 * a8)
          - (a3 * a5 * a7) - (a2 * a4 * a9) - (a1 * a6 * a8);
end;

procedure Cramerar(Var A: TMatrix; Var b: TVector);
Var
   mainDet, detX, detY, detZ: Real;
   x: TVector;

begin

    mainDet := Det(A[1,1], A[1,2], A[1,3],
                   A[2,1], A[2,2], A[2,3],
                   A[3,1], A[3,2], A[3,3]);

    WriteLn('Головний визначник = ', mainDet:0:4);

    if Abs(mainDet) <= 1E-10 then
    begin
      WriteLn('Головний визначник дорiвнює нулю. Система не має єдиного розв''язку.');
    end
    else
    begin

      detX := Det(b[1], A[1,2], A[1,3],
                  b[2], A[2,2], A[2,3],
                  b[3], A[3,2], A[3,3]);

      detY := Det(A[1,1], b[1], A[1,3],
                  A[2,1], b[2], A[2,3],
                  A[3,1], b[3], A[3,3]);

      detZ := Det(A[1,1], A[1,2], b[1],
                  A[2,1], A[2,2], b[2],
                  A[3,1], A[3,2], b[3]);

      WriteLn('Допомiжний визначник x = ', detX:0:4);
      WriteLn('Допомiжний визначник y = ', detY:0:4);
      WriteLn('Допомiжний визначник z = ', detZ:0:4);

      x[1] := detX / mainDet;
      x[2] := detY / mainDet;
      x[3] := detZ / mainDet;
WriteLn('x = ', x[1]:0:4);
WriteLn('y = ', x[2]:0:4);
WriteLn('z = ', x[3]:0:4);
    end;
end;


var
  A: TMatrix;
  b: TVector;
  x: TVector;
  i, j: Integer;


begin
    WriteLn('Введiть коефiцiєнти матрицi A (9 чисел, по рядках):');
    for i := 1 to N do
    begin
      Write('Рядок ', i, ': ');
      for j := 1 to N do
        Read(A[i, j]);
      ReadLn;
    end;

    WriteLn;
    Write('Введiть вектор вiльних членiв b (3 числа): ');
    for i := 1 to N do
      Read(b[i]);
    ReadLn;
Cramerar(A, b);
readln;

end.
