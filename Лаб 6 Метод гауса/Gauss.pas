unit Gauss;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.Grids, Vcl.StdCtrls;

type Matr = Array [1..5, 1..5] of Real;
     Vec = Array [1..5] of Real;
  TForm1 = class(TForm)
    Label1: TLabel;
    Edit1: TEdit;
    Button1: TButton;
    Label2: TLabel;
    StringGrid1: TStringGrid;
    StringGrid2: TStringGrid;
    StringGrid3: TStringGrid;
    Label3: TLabel;
    Label4: TLabel;
    Button2: TButton;
    Button3: TButton;
    procedure Button3Click(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure Button2Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;
  Const Eps = 0.00001;

var
  N: Integer;
  Form1: TForm1;

implementation

{$R *.dfm}

procedure Gausss(Var A: Matr; Var B: Vec; N: Integer; Var X: Vec);
Var
 i, j, k: Integer;
 R: Double;
// Прямий хід алгоритму Гауса
Begin
For i := 1 to N - 1 do
 Begin
 k := i;
 R := Abs(A[i, i]);
 For j := i + 1 to N do
 Begin
 If (Abs(A[j, i]) > R) then
 Begin
 k := j;
 R := Abs(A[j, i]);
 end;
 end;
If (R < Eps) then
 Begin
 Application.MessageBox('Cистема вироджена','Помилка!!!',MB_OK);
 Halt;
 end
else
 If (k <> i) then
 Begin
 R := B[k];
 B[k]:= B[i];
 B[i]:=R;
 For j := i to N do
 Begin
 R := A[k, j];
 A[k, j] := A[i, j];
 A[i, j] := R;
 end;
 end;
R := A[i,i];
B[i] := B[i] / R;
For j := 1 to N do
 A[i, j] := A[i, j] / R;
For k := i + 1 to N do
 Begin
 R := A[k, i];
 B[k] := B[k] - R * B[i];
 A[k,i] := 0;
 For j := i + 1 to N do
 A[k, j] := A[k, j] - R * A[i, j];
 end;
end;
If (Abs(A[N, N]) < Eps) then
 Begin
 Application.MessageBox('Cистема вироджена','Помилка!!!',MB_OK);
 Halt;
 end
else
// Зворотний хід алгоритму Гауса
 X[n] := B[n] /A[N, N];
 For i := N - 1 downto 1 do
 Begin
 R := B[i];
 For j := i + 1 to N do
 R := R - A[i,j] * X[j];
 X[i] := R;
 end;
end;

procedure TForm1.Button1Click(Sender: TObject);
begin
N := StrToInt(Edit1.Text);
StringGrid1.ColCount := N;
StringGrid1.RowCount := N;
StringGrid2.rowCount := N;
StringGrid3.rowCount := N;
end;

procedure TForm1.Button2Click(Sender: TObject);
Var
 A: Matr;
 b, x: Vec;
 i, j: Integer;
begin
For i := 1 to N do
 For j := 1 to N do
 Begin
 a[i,j] := StrToFloat(StringGrid1.Cells[j - 1, i - 1]);
 b[j] := StrToFloat(StringGrid2.Cells[0, j - 1]);
 end;
 Gausss(a, b, N, x); // виклик процедури методу Гауса

For i := 1 to N do
 For j := 1 to N do
 // для наглядності
 StringGrid1.Cells[j - 1, i - 1] := FloatToStr(a[i, j]);

 For i := 1 to N do
 Begin
 StringGrid3.Cells[0, i - 1] := FloatToStr(x[i]);
 end;
end;

procedure TForm1.Button3Click(Sender: TObject);
begin
close;
end;

end.
