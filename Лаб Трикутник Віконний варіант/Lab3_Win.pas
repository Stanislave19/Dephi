unit Lab3_Win;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.ExtCtrls;

type
  TForm1 = class(TForm)
    Vertex1: TLabel;
    Vertex2: TLabel;
    Vertex3: TLabel;
    EditX1: TEdit;
    EditY1: TEdit;
    EditX2: TEdit;
    EditY2: TEdit;
    EditX3: TEdit;
    EditY3: TEdit;
    Label1: TLabel;
    EditX4: TEdit;
    EditY4: TEdit;
    ButtonCalculate: TButton;
    ButtonCLear: TButton;
    ButtonExit: TButton;
    Label2: TLabel;
    LabelResult: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    Label7: TLabel;
    Label8: TLabel;
    Label9: TLabel;
    Label10: TLabel;
    procedure ButtonCalculateClick(Sender: TObject);
    procedure ButtonExitClick(Sender: TObject);
    procedure ButtonCLearClick(Sender: TObject);
  private
  X1, Y1, X2, Y2, X3, Y3, X4, Y4: Real;
    S, S1, S2, S3: Real;
    Eps: Real;
    function Distanse(x1, y1, x2, y2: Real): Real;
    function Area(x1, y1, x2, y2, x3, y3: Real): Real;
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Form1: TForm1;

implementation

{$R *.dfm}
procedure TForm1.ButtonCalculateClick(Sender: TObject);
begin
if (EditX1.Text = '') or (EditY1.Text = '') or (EditX2.Text = '') or (EditY2.Text = '') or
     (EditX3.Text = '') or (EditY3.Text = '') or (EditX4.Text = '') or (EditY4.Text = '') then
  begin
    ShowMessage('Заповнiть усi поля координат!');
    Exit;
  end;
  X1 := StrToFloat(EditX1.Text);
  Y1 := StrToFloat(EditY1.Text);
  X2 := StrToFloat(EditX2.Text);
  Y2 := StrToFloat(EditY2.Text);
  X3 := StrToFloat(EditX3.Text);
  Y3 := StrToFloat(EditY3.Text);
  X4 := StrToFloat(EditX4.Text);
  Y4 := StrToFloat(EditY4.Text);
  Eps := 0.0001;

  S := Area(X1, Y1, X2, Y2, X3, Y3);
  if S < Eps then
  begin
    LabelResult.Caption := 'Трикутник вироджений (площа ≈ 0)!';
    Exit;
  end;

S1 := Area(X1, Y1, X2, Y2, X4, Y4);
S2 := Area(X2, Y2, X3, Y3, X4, Y4);
S3 := Area(X3, Y3, X1, Y1, X4, Y4);

  if (Distanse(X4, Y4, X1, Y1) <= Eps) or
     (Distanse(X4, Y4, X2, Y2) <= Eps) or
     (Distanse(X4, Y4, X3, Y3) <= Eps) then
    LabelResult.Caption := 'Точка збігається з вершиною трикутника'
  else if (Abs(Distanse(X1, Y1, X4, Y4) + Distanse(X4, Y4, X2, Y2) - Distanse(X1, Y1, X2, Y2)) < Eps) or
          (Abs(Distanse(X2, Y2, X4, Y4) + Distanse(X4, Y4, X3, Y3) - Distanse(X2, Y2, X3, Y3)) < Eps) or
          (Abs(Distanse(X3, Y3, X4, Y4) + Distanse(X4, Y4, X1, Y1) - Distanse(X3, Y3, X1, Y1)) < Eps) then
    LabelResult.Caption := 'Точка лежить на стороні трикутника'
  else if Abs(S - (S1 + S2 + S3)) < Eps then
    LabelResult.Caption := 'Точка є всередині трикутника'
  else
    LabelResult.Caption := 'Точка знаходиться поза трикутником';
end;

procedure TForm1.ButtonCLearClick(Sender: TObject);
begin
 EditX1.Text := '';
 EditY1.Text := '';
 EditX2.Text := '';
 EditY2.Text := '';
 EditX3.Text := '';
 EditY3.Text := '';
 EditX4.Text := '';
 EditY4.Text := '';
 LabelResult.Caption := '';
end;

procedure TForm1.ButtonExitClick(Sender: TObject);
begin
close;
end;

function TForm1.Distanse(x1, y1, x2, y2: Real): Real;
begin
  Result := Sqrt(Sqr(x2 - x1) + Sqr(y2 - y1));
end;

function TForm1.Area(x1, y1, x2, y2, x3, y3: Real): Real;
var
  a, b, c, p: Real;
begin
  a := Distanse(x1, y1, x2, y2);
  b := Distanse(x2, y2, x3, y3);
  c := Distanse(x3, y3, x1, y1);
  p := (a + b + c) / 2;
  Result := Sqrt(p * (p - a) * (p - b) * (p - c)); //0.5 * Abs(x1*(y2 - y3) + x2*(y3 - y1) + x3*(y1 - y2));
end;

end.
