unit windowww;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Math;

type
  TForm1 = class(TForm)
    In_a: TEdit;
    In_b: TEdit;
    In_c: TEdit;
    L_a: TLabel;
    L_b: TLabel;
    L_c: TLabel;
    B_Rozv: TButton;
    B_End: TButton;
    L_X1: TLabel;
    L_X2: TLabel;
    procedure B_EndClick(Sender: TObject);
    procedure B_RozvClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Form1: TForm1;

implementation

{$R *.dfm}

procedure TForm1.B_RozvClick(Sender: TObject);
var
  a, b, c, x, x1, x2, D: Real;
begin
  a := StrToFloat(In_a.Text);
  b := StrToFloat(In_b.Text);
  c := StrToFloat(In_c.Text);

  if a = 0 then
  begin
    if b = 0 then
    begin
    L_X1.Caption := '';
    L_X2.Caption := '';
    ShowMessage('Рівняння не сумісне');
    end
    else
    begin
      x1 := -c / b;
      L_X1.Caption := 'x=' + FloatToStr(x1);
      L_X2.Caption := '';
      ShowMessage('Рівняння не квадратне');
    end;
  end
  else
  begin
    D := Sqr(b) - 4*a*c;
    if D < 0 then
    begin
    L_X1.Caption := '';
    L_X2.Caption := '';
    ShowMessage('Рівняння не має дійсних розв''язкiв');
    end
    else
    begin
      if D = 0 then
      begin
      x := -b / (2*a);
      L_X1.Caption := 'x1 = x2 = ' + FloatToStr(x);
      L_X2.Caption := '';
      ShowMessage('Рівняння має два однаковi розв''язки');
      end
      else
      begin
      x1 := (-b + Sqrt(D)) / (2*a);
      x2 := (-b - Sqrt(D)) / (2*a);
      L_X1.Caption := 'x1 = ' + FloatToStr(x1);
      L_X2.Caption := 'x2 = ' + FloatToStr(x2);
      end;
    end;
  end;
end;

procedure TForm1.B_EndClick(Sender: TObject);
begin
  Close;
end;

end.
