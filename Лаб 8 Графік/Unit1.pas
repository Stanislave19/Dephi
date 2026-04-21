unit Unit1;
interface
uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, System.Actions, Vcl.ActnList,
  Vcl.Samples.Spin, Vcl.StdCtrls, Vcl.Buttons, Vcl.ExtCtrls;
type
  TForm1 = class(TForm)
    Image1: TImage;
    Edit1: TEdit;
    Edit2: TEdit;
    Edit3: TEdit;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    Button1: TButton;
    Button2: TButton;
    BitBtn1: TBitBtn;
    Label7: TLabel;
    Button3: TButton;
    Button4: TButton;
    Button5: TButton;
    CheckBox1: TCheckBox;
    CheckBox2: TCheckBox;
    CheckBox3: TCheckBox;
    SpinEdit1: TSpinEdit;
    SpinEdit2: TSpinEdit;
    SpinEdit3: TSpinEdit;
    ColorDialog1: TColorDialog;
    ColorDialog2: TColorDialog;
    ColorDialog3: TColorDialog;
    ActionList1: TActionList;
    ColorDialog4: TColorDialog;
    CheckBox4: TCheckBox;
    Button6: TButton;
    RadioGroup1: TRadioGroup;
    GroupBox1: TGroupBox;
    RadioGroup2: TRadioGroup;
    Label8: TLabel;
    Edit4: TEdit;
    Panel1: TPanel;
    Action1: TAction;
    procedure Button1Click(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    procedure Button3Click(Sender: TObject);
    procedure Button4Click(Sender: TObject);
    procedure Button5Click(Sender: TObject);
    procedure Button6Click(Sender: TObject);
    procedure RadioGroup1Click(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure FormResize(Sender: TObject);
  private
  procedure GrafFunc;
    { Private declarations }
  public
    { Public declarations }
  end;
var
  Form1: TForm1;
  MyColor1, MyColor2, MyColor3, MyColor4: TColor;
  NE: integer;
  al, bl: real;
implementation
{$R *.dfm}
Function f_polar(phi, k: Real; typeGraph: Integer): Real;
var a: Real;
Begin
  case typeGraph of  0:
    // Кардіоїда
    begin
      a := k;
      Result := a * (1 + cos(phi));
    end;
    1 : // Полярна роза
    begin
      Result := cos(k * phi);
    end;
    2:  // Архімедова спіраль
     begin
       a := k;
       Result := a * phi;
     end;
    else
    Result := 0;
  end;
End;

Function g (x: Real): Real;
Begin
  g:=x*cos(x);
End;

Function f (x: Real): Real;
Begin
  f := x*sin(x);
End;

procedure TForm1.Button1Click(Sender: TObject);
begin
  If Edit1.Text='' then
   Begin
     ShowMessage ('Введіть значення al!');
     Exit;
   End;
  al:= StrToFloat (Edit1.Text);

  If Edit2.Text = '' then
   Begin
     ShowMessage ('Введіть значення bl!');
     Exit;
   End;
  bl:= StrToFloat (Edit2.Text);

  If al >= bl then
   Begin
     ShowMessage ('Перевірте правильність вводу значень! (al < bl)');
     Exit;
   End;

  If Edit3.Text='' then
   Begin
     ShowMessage ('Введіть кількість точок Ne!');
     Exit;
   End;
  Ne:= StrToInt (Edit3.Text);

  If Ne < 20 then
   Begin
     ShowMessage ('Введіть більше, ніж 20 точок Ne!');
     Exit;
   End;

  If Ne >= 10000 then
   Begin
     ShowMessage ('Занадто багато точок! Максимум 10000.');
     Exit;
   End;

  GrafFunc;
end;

procedure TForm1.Button2Click(Sender: TObject);
begin
  Image1.Canvas.Brush.Color := clWhite;
  Image1.Canvas.FillRect(Image1.Canvas.ClipRect);
end;

procedure TForm1.Button3Click(Sender: TObject);
begin
If ColorDialog1.Execute then
    MyColor1:= ColorDialog1.Color;
end;

procedure TForm1.Button4Click(Sender: TObject);
begin
If ColorDialog2.Execute then
    MyColor2:= ColorDialog2.Color;
end;

procedure TForm1.Button5Click(Sender: TObject);
begin
If ColorDialog3.Execute then
    MyColor3:= ColorDialog3.Color;
end;

procedure TForm1.Button6Click(Sender: TObject);
begin
If ColorDialog4.Execute then
    MyColor4:= ColorDialog4.Color;
end;


procedure TForm1.FormCreate(Sender: TObject);
begin
 MyColor1 := clWhite;
  MyColor2 := clGray;
  MyColor3 := clBlue;
  MyColor4 := clRed;


  RadioGroup1Click(nil);
end;

procedure TForm1.FormResize(Sender: TObject);
begin
GrafFunc;
end;

procedure TForm1.GrafFunc;
Type
  Vector = Array [0..3000] of Real;
Var
  Xe, Ye, Ye2: Vector;
  MaxX, MaxY, MinX, MinY, Kx, Ky, Zx, Zy: Real;
  h, Krx, Kry,xx,yy, Gx, Gy: Real;
  i, KrokX, Kroky, L: Integer;
  phi, r, k: Real;
BEGIN
  if RadioGroup1.ItemIndex = 0 then
  begin
    h := (bl - al) / (Ne - 1);
    Gx:=0; Gy:=0;
    For i := 0 to Ne - 1 do
   Begin
  Xe[i] := al + i * h;
  Ye[i] := f(Xe[i]);
  Ye2[i] := g(Xe[i]);
   End;
  end
  else
  begin
    Gx:=0; Gy:=0;
    h := (bl - al) / (Ne - 1);
    phi := al;
    k := StrToFloatDef(Edit4.Text, 1.0);

    For i := 0 to Ne - 1 do
    Begin
      r := f_polar(phi, k, RadioGroup2.ItemIndex);

      Xe[i] := r * cos(phi);
      Ye[i] := r * sin(phi);
      phi := phi + h;
    End;
  end;

  MinX:=Xe[0]; MaxX:=Xe[0];
  MinY:=Ye[0]; MaxY:=Ye[0];
  if RadioGroup1.ItemIndex = 0 then
  begin
    If MaxY<Ye2[0] then MaxY :=Ye2[0];
    If MinY>Ye2[0] then MinY :=Ye2[0];
  end;

  For i:=1 to Ne-1 do
   Begin

     If MaxX<Xe[i] then MaxX :=Xe[i];
     If MinX>Xe[i] then MinX :=Xe[i];

     If MaxY<Ye[i] then MaxY :=Ye[i];
     If MinY>Ye[i] then MinY :=Ye[i];

     if RadioGroup1.ItemIndex = 0 then
     begin
       If MaxY<Ye2[i] then MaxY :=Ye2[i];
       If MinY>Ye2[i] then MinY :=Ye2[i];
     end;
   End;

  L:=70;
  Kx:= (Image1.Width - 2*L) / (MaxX - MinX);
  Ky:= (Image1.Height - 2*L) / (MinY - MaxY);
  Zx := L - Kx * MinX;
  Zy := L - Ky * MaxY;

  If (MinX*MaxX<=0) then Gx:=0;
  If (MinX*MaxX>0) then Gx:=MinX;
  If (MinX*MaxX>0) and (MinX<0) then Gx := MaxX;
  If MinY*MaxY<=0 then Gy:=0;
  If (MinY*MaxY>0) and (MinY>0) then Gy:= MinY;
  If (MinY*MaxY>0) and (MinY<0) then Gy:= MaxY;

  with Image1.Canvas do
  Begin
    Brush.Color := MyColor1;
    FillRect (ClipRect);

    If CheckBox2.Checked then
    begin
      Pen.Color:= MyColor2;
      Pen.Width:=SpinEdit1.Value;
      MoveTo (L, Round (Ky*Gy + Zy));
      LineTo (Round (Image1.Width-L), Round (Ky*Gy+Zy));
      MoveTo (Round (Kx*Gx+ Zx), L);
      lineTo (Round (Kx * Gx + Zx), Round (Image1.Height - L));
    end;

    KrokX := (Image1.Width - 2*L) div 10;
    Kroky := (Image1.Height - 2*L) div 10;

    If CheckBox1.Checked then
    begin // гратка
      for i := 0 to 10 do
      begin
        Pen.Color:= MyColor2;
        Pen.Width:=SpinEdit2.Value;
        MoveTo (L, L+i*KrokY);
        LineTo (Image1.Width-L, L+i*KrokY);
        MoveTo (L+i*KrokX,L);
        LineTo (L+i*KrokX, Image1.Height-L);
      end;
    end;

    xx := MinX; yy := MaxY;
    Krx := (MaxX - MinX) / 10;
    Kry := (MaxY - MinY) / 10;
    For i:=0 to 10 do
    Begin
      TextOut (L+i*KrokX, Image1.ClientHeight-L+5, FloatToStrF (xx, ffGeneral,4,2));
      TextOut (5, L+i*Kroky, FloatToStrF(yy, ffGeneral,4,2));
      xx:=xx+Krx; yy:=yy-Kry;
    End;

    If CheckBox3.Checked then
    begin
      Pen.Color:= MyColor3;
      Pen.Width:=SpinEdit3.Value;
      MoveTo (Round (Kx*Xe[0]+Zx), Round (Ky*Ye[0]+Zy));
      For i:=0 to Ne-1 do
        LineTo (Round (Kx*Xe[i]+Zx), Round (Ky*Ye[i]+Zy));
    end;

    If CheckBox4.Checked and (RadioGroup1.ItemIndex = 0) then
    begin
     Pen.Color:= MyColor4;
     Pen.Width:=SpinEdit3.Value;
     MoveTo (Round (Kx*Xe[0]+Zx), Round (Ky*Ye2[0]+Zy));
     For i:=0 to Ne-1 do
      LineTo (Round (Kx*Xe[i]+Zx), Round (Ky*Ye2[i]+Zy));
    End;
   END;

end;

procedure TForm1.RadioGroup1Click(Sender: TObject);
begin
if RadioGroup1.ItemIndex = 0 then //  Декартова система
  begin

    Label1.Caption := 'al =';
    Label2.Caption := 'bl =';
    GroupBox1.Visible := False;
  end
  else //Полярна система
  begin
    Label1.Caption := 'ф min =';
    Label2.Caption := 'ф max =';
    GroupBox1.Visible := True;
  end;
end;

END.
