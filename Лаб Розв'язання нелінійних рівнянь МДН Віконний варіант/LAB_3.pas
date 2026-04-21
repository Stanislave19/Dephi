unit LAB_3;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls;

type
  TForm1 = class(TForm)
    LabelA: TLabel;
    LabelB: TLabel;
    LabelEps: TLabel;
    LabelLmax: TLabel;
    EditA: TEdit;
    EditB: TEdit;
    EditEps: TEdit;
    EditLmax: TEdit;
    Output: TMemo;
    ButtonCalculate: TButton;
    procedure ButtonCalculateClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Form1: TForm1;

implementation

{$R *.dfm}

function f(x: Real): Real;
begin
  f := x * x - 4;
end;

procedure TForm1.ButtonCalculateClick(Sender: TObject);

var
  a, b, c, x, x1, x2, Eps: Real;
  Lich, Lmax, L: Integer;
  found: Boolean;

BEGIN
Output.Clear;

a := StrToFloat(EditA.Text);
b := StrToFloat(EditB.Text);
Eps := StrToFloat(EditEps.Text);
Lmax := StrToInt(EditLmax.Text);
L := 0;
x := a;
x1 := 0;
x2 := 0;
found := False;
c := 0;

Output.Lines.Add('Табулювання функції f(x)');
while (x <= b) and (L < Lmax) do
  begin
    Output.Lines.Add('x = ' + FloatToStr(x) + '    f(x) = ' + FloatToStr(f(x)));

    if (x + 1 <= b) and (f(x) * f(x + 1) <= 0) then
    begin
      x1 := x;
      x2 := x + 1;
      found := True;
      Output.Lines.Add('Знайдено підінтервал зі зміною знака: [' + FloatToStr(x1) + ', ' + FloatToStr(x2) + ']');
      Break;
    end;
    x := x + 1;
    Inc(L);
  end;

  if not found then
  begin
    Output.Lines.Add('--------------------------------------------------');
    if L >= Lmax then
      Output.Lines.Add('Перевищено ліміт кроків табулювання (' + IntToStr(Lmax) + ').')
    else
      Output.Lines.Add('Не знайдено підінтервалу. Коренів на заданому діапазоні  може не бути.');
    Exit;
  end;
  a := x1;
  b := x2;

  if Abs(f(a)) < Eps then
  begin
    Output.Lines.Add('Корінь : ' + FloatToStr(a));
    Output.Lines.Add('Кількість ітерацій: 0');
    Exit;
  end;
  if Abs(f(b)) < Eps then
  begin
    Output.Lines.Add('Корінь : ' + FloatToStr(b));
    Output.Lines.Add('Кількість ітерацій: 0');
    Exit;
  end;

  Lich := 0;
  while Abs(b - a) >= Eps do
  begin
    c := a + 0.5 * (b - a);
    Inc(Lich);
    if Abs(f(c)) < Eps then Break;
    if f(a) * f(c) < 0 then
      b := c
    else
      a := c;
  end;

  Output.Lines.Add('Корінь або наближене значення: ' + FloatToStr(c));
  Output.Lines.Add('Кількість ітерацій: ' + IntToStr(Lich));
END;
END.
