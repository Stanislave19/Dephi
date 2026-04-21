unit Lab_5;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.Buttons, Vcl.ExtCtrls;

type
  TForm1 = class(TForm)
    RadioGroupMethod: TRadioGroup;
    RadioGroup2: TRadioGroup;
    Label1: TLabel;
    Edit1: TEdit;
    Label2: TLabel;
    Edit2: TEdit;
    Edit3: TEdit;
    Edit4: TEdit;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    Label7: TLabel;
    Edit5: TEdit;
    Label8: TLabel;
    Edit6: TEdit;
    Button1: TButton;
    Button2: TButton;
    BitBtn1: TBitBtn;
    CheckBox1: TCheckBox;
    procedure Button1Click(Sender: TObject);
    procedure Button2Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Form1: TForm1;

implementation

{$R *.dfm}
Var a, b: Real;
    Kmax: Integer;
    m, k: Byte;

Function f(x: Real; k1: Byte): Real;
begin
  Case k1 of
    0: f := x*x - 4;
    1: f := 3*x - 4*ln(x) - 5;
  End;
end;

Function fp (x, d: Real; k1: byte): Real;
Begin
 fp := (f(x + d, k1) - f(x, k1)) / d;
End;

Function f2p (x, d: Real; k1:byte): Real;
Begin
 f2p:= (fp(x + d, d, k1) - fp(x,d,k1)) / d;
End;

Procedure MDP(a, b, Eps: Real; k1: byte; Var L: Integer; Var Result: Real);
Var c, Fc: Real;
Begin
  While (b - a > Eps) do
  Begin
    c := 0.5 * (b - a) + a;
    L := L + 1; // лічильник
    Fc := f(c, k1);
    If (Abs(Fc) < Eps) then
    Begin
      Result := c;
      Exit;
    End;
    If f(a, k1) * Fc > 0 then a := c
    else b := c;
  End;
  Result := c;
  exit;
end;

Procedure MN(a, b, Eps: Real; k1: byte; Kmax: Integer; Var L: Integer; Var Result: Real);
Var x, Dx, D: Real;
    i: Integer;
Begin
  Dx := 0.0;
  D := Eps / 100.0;
  x := b;
  if (f(x, k1) * f2p(x, D, k1) < 0) then
   x := a;
  if (f(x, k1) * f2p(x, D, k1) < 0) then
    ShowMessage('Для цього рівняння збіжність ітерацій не гарантована');
  For i := 1 to Kmax do
  Begin
    Dx := f(x, k1) / fp(x, D, k1);
    x := x - Dx;
    If (Abs(Dx) < Eps) then
    Begin
      Result := x; // ITS END
      L := i;
      exit;
    end;
  end;
ShowMessage('За задану кількість ітерацій кореня не знайдено');
EXIT;
end;

procedure TForm1.Button1Click(Sender: TObject);
begin
Var L: Integer;
VAR D, Eps, Result: Real;

L := 0;

  // Перевірка правильності введення вхідних даних
  if Edit1.Text = '' then
  Begin
    ShowMessage('Введіть число в Edit1');
    Exit;
  end;
  a := StrToFloat(Edit1.Text);

  If Edit2.Text = '' then
  Begin
    ShowMessage('Введіть число в Edit2');
    Exit;
  end;
  b := StrToFloat(Edit2.Text);

  If Edit3.Text = '' then
  Begin
    ShowMessage('Введіть число в Edit3');
    Exit;
  end;
  Eps := StrToFloat(Edit3.Text);



  If a > b then
  begin
    D := a; a := b; b := D;
    Edit1.Text := FloatToStr(a);
    Edit2.Text := FloatToStr(b);
  end;

  Case RadioGroupMethod.ItemIndex of
    0: m := 0;
    1: begin
         m := 1;
         Label5.Visible := True;
         Edit4.Visible := True;
       end;
    else ShowMessage('Не коректний вибiр');
  End;

  Case RadioGroup2.ItemIndex of
    0: k := 0;
    1: k := 1;
  end;

  if m = 0 then
  begin

    If (f(a, k)) * (f(b, k)) > 0 then
    Begin
      ShowMessage('Введіть правильний інтервал [a, b]!');
      Edit1.Clear;
      Edit2.Clear;
      Exit;
    end;
  end;

  If Abs(f(a, k)) < Eps then
  begin
    Edit5.Text := FloatToStr(a);
    Edit6.Text := IntToStr(L);
    exit;
  end;

  If Abs(f(b, k)) < Eps then
  begin
    Edit5.Text := FloatToStr(b);
    Edit6.Text := IntToStr(L);
    Exit;
  end;

  Case m of
    0: begin
         MDP(a, b, Eps, k, L, Result);
         Edit5.Text := FloatToStr(Result);
         Edit6.Text := IntToStr(L);
         Label8.Caption := 'К-ть поділів =';
         Exit;
       end;
    1: begin
         if Edit4.Text = '' then
         begin
            ShowMessage('Введіть Kmax для методу Ньютона!');
            Exit;
         end;
         Kmax := StrToInt(Edit4.Text);
         MN(a, b, Eps, k, Kmax, L, Result);
         Edit5.Text := FloatToStr(Result);
         Edit6.Text := IntToStr(L);
         Label8.Caption := 'К-ть ітерац. =';
       end;
  end;

if CheckBox1.Checked then
    begin
      // Форматний вивід
      Edit5.Text := FloatToStrF(Result, ffFixed, 8, 4);
    end
    else
    begin
      // Неформатний
      Edit5.Text := FloatToStr(Result);
    end;
    Edit6.Text := IntToStr(L);
end;





procedure TForm1.Button2Click(Sender: TObject);
begin
  Edit1.Clear;
  Edit2.Clear;
  Edit3.Clear;
  Edit4.Clear;
  Edit5.Clear;
  Edit6.Clear;


if RadioGroupMethod.ItemIndex = 0 then //  МДН
begin
 Label5.Visible := False;
 Edit4.Visible := False;
end
else //  МН
 begin
 Label5.Visible := True;
 Edit4.Visible := True;
 end;
end;


end.
