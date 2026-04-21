unit NevtonWin;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Math;

type
  TForm1 = class(TForm)
    Label1: TLabel;
    LabelB: TLabel;
    LabelEps: TLabel;
    LabalKmax: TLabel;
    EditA: TEdit;
    EditB: TEdit;
    EditEps: TEdit;
    EditKmax: TEdit;
    ButtonCalculate: TButton;
    ButtonClear: TButton;
    MemoResult: TMemo;
    procedure ButtonCalculateClick(Sender: TObject);
    procedure ButtonClearClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Form1: TForm1;

implementation


{$R *.dfm}

procedure TForm1.ButtonCalculateClick(Sender: TObject);

var
  a, b, Eps, x, D, Dx: Real;
  i, Kmax: Integer;

   function f(x: Real): Real;
  begin
    f := 3*x - 4*Ln(x) - 5;
  end;

  function fp(x: Real): Real;
  begin
    fp := (f(x + D) - f(x)) / D;
  end;

  function fp2(x: Real): Real;
  begin
    fp2 := (fp(x + D) - fp(x)) / D;
  end;

begin
 a := StrToFloat(EditA.Text);
 b := StrToFloat(EditB.Text);
 Eps := StrToFloat(EditEps.Text);
 Kmax := StrToInt(EditKmax.Text);
 D := Eps / 100.0;
 x := b;

 if f(x) * fp2(x) < 0 then
    x := a
  else if f(x) * fp2(x) = 0 then
  begin
    MemoResult.Lines.Add('Для заданого рівняння збіжність методу Ньютона не гарантується');
  end;

  for i := 1 to Kmax do
  begin
    Dx := f(x) / fp(x);
    x := x - Dx;

    if Abs(Dx) < Eps then
    begin
      MemoResult.Lines.Add('Корiнь знайдено: x = ' + FloatToStrF(x, ffFixed, 10, 10));
      MemoResult.Lines.Add('Кiлькiсть iтерацiй: ' + IntToStr(i));
      Exit;
    end;
  end;

  MemoResult.Lines.Add('За задану кiлькiсть iтерацiй корiнь не знайдено.');
end;

procedure TForm1.ButtonClearClick(Sender: TObject);
begin
EditA.Text := '';
EditB.Text := '';
EditEps.Text := '';
EditKmax.Text := '';
MemoResult.Clear;
end;

end.
