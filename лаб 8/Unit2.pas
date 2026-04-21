unit Unit2;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants,
  System.Classes, Vcl.Graphics, Vcl.Controls, Vcl.Forms, Vcl.Dialogs,
  Vcl.StdCtrls, Vcl.Buttons, System.Actions, Vcl.ActnList, Vcl.ExtCtrls,
  Vcl.Samples.Spin;

type
  TForm2 = class(TForm)
    BitBtn1: TBitBtn;
    Button1: TButton; // Намалювати
    Button2: TButton; // Очистити
    Button3: TButton; // Колір фону
    Button4: TButton; // Колір ф1
    Button5: TButton; // Колір ф2
    Button6: TButton; // Колір тратки
    ActionList1: TActionList;
    CheckBox1: TCheckBox; // Гратка
    CheckBox2: TCheckBox; // Осі
    CheckBox3: TCheckBox; // Графік
    CheckBox4: TCheckBox; // f1
    CheckBox5: TCheckBox; // f2
    ColorDialog1: TColorDialog; // Для фону
    ColorDialog2: TColorDialog; // Для ф1
    ColorDialog3: TColorDialog; // Для ф2
    ColorDialog4: TColorDialog; // *** ДОДАНО (для тратки) ***
    Edit1: TEdit; // a
    Edit2: TEdit; // b
    Edit3: TEdit; // n
    Label1, Label2, Label3: TLabel;
    Image1: TImage;
    Label4, Label5, Label6: TLabel;
    SpinEdit1: TSpinEdit; // Товщина осей
    SpinEdit2: TSpinEdit; // Товщина гратки
    SpinEdit3: TSpinEdit; // Товщина графіка
    Label7: TLabel;
    Panel1: TPanel;
    RadioGroup1: TRadioGroup;
    // ScrollBar1: TScrollBar; // ВИДАЛЕНО (не використовується)
    procedure Button1Click(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    procedure Button3Click(Sender: TObject);
    procedure Button4Click(Sender: TObject);
    procedure Button5Click(Sender: TObject);
    procedure Button6Click(Sender: TObject);
    procedure BitBtn1Click(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure FormResize(Sender: TObject);
  private
    procedure GrafFunc;
  public
  end;

var
  Form2: TForm2;
  ColorBack, ColorGrid, ColorFunc1, ColorFunc2: TColor;
  Ne: integer;
  al, bl: real;

implementation

{$R *.dfm}

function f1(x: real): real;
begin
  f1 := x * sin(x);
end;

function f2(x: real): real;
begin
  f2 := x * cos(x);
end;

procedure TForm2.GrafFunc;
type
  Vector = array [0 .. 1000] of real; // Максимум 1001 точка
var
  Xe, Ye1, Ye2: Vector;
  MaxX, MaxY, MinX, MinY, Kx, Ky, Zx, Zy: real;
  h, Krx, Kry, xx, yy, Gx, Gy: real;
  i, KrokX, KrokY, L, TickLen: integer;
  ImgW, ImgH: integer;
  AxisGridIndexX, AxisGridIndexY: integer;
  i_data: real;
begin
  // Встановлюємо розмір бітмапа рівним розміру компонента
  if (Image1.Width > 0) and (Image1.Height > 0) then
    Image1.Picture.Bitmap.SetSize(Image1.Width, Image1.Height)
  else
    Exit; // Виходимо, якщо компонент ще не створено

  // Отримуємо актуальні розміри
  ImgW := Image1.Width;
  ImgH := Image1.Height;

  // Перевірка на коректність даних (для очистки)
  if (Ne < 2) or (al = bl) then
  begin
    Image1.Canvas.Brush.Color := ColorBack;
    Image1.Canvas.FillRect(Rect(0, 0, ImgW, ImgH));
    Exit;
  end;

  h := (bl - al) / (Ne - 1);
  Xe[0] := al;
  for i := 0 to Ne - 1 do
  begin
    Ye1[i] := f1(Xe[i]);
    Ye2[i] := f2(Xe[i]);
    Xe[i + 1] := Xe[i] + h;
  end;

  MinX := Xe[0];
  MaxX := Xe[Ne - 1];
  MinY := Ye1[0];
  MaxY := Ye1[0];
  for i := 1 to Ne - 1 do
  begin
    if MaxY < Ye1[i] then
      MaxY := Ye1[i];
    if MinY > Ye1[i] then
      MinY := Ye1[i];
    if MaxY < Ye2[i] then
      MaxY := Ye2[i];
    if MinY > Ye2[i] then
      MinY := Ye2[i];
  end;
  if MaxX = MinX then
    MaxX := MinX + 1E-6;
  if MaxY = MinY then
    MaxY := MinY + 1E-6;

  L := 50; // Відступ
  if (ImgW <= 2 * L) or (ImgH <= 2 * L) then
    Exit; // Занадто мало місця
  Kx := (ImgW - 2 * L) / (MaxX - MinX);
  Ky := (ImgH - 2 * L) / (MinY - MaxY); // Y-вісь інвертована
  Zx := (ImgW * MinX - L * (MinX + MaxX)) / (MinX - MaxX);
  Zy := (ImgH * MaxY - L * (MinY + MaxY)) / (MaxY - MinY);

  if MinX * MaxX <= 0 then
    Gx := 0
  else if (MinX * MaxX > 0) and (MinX < 0) then
    Gx := MaxX
  else
    Gx := MinX;
  if MinY * MaxY <= 0 then
    Gy := 0
  else if (MinY * MaxY > 0) and (MinY < 0) then
    Gy := MaxY
  else
    Gy := MinY;

  if (MaxX - MinX = 0) then
    i_data := 0
  else
    i_data := 10 * (Gx - MinX) / (MaxX - MinX);
  AxisGridIndexX := Round(i_data);
  if AxisGridIndexX < 0 then
    AxisGridIndexX := 0;
  if AxisGridIndexX > 10 then
    AxisGridIndexX := 10;

  if (MaxY - MinY = 0) then
    i_data := 0
  else
    i_data := 10 * (MaxY - Gy) / (MaxY - MinY);
  AxisGridIndexY := Round(i_data);
  if AxisGridIndexY < 0 then
    AxisGridIndexY := 0;
  if AxisGridIndexY > 10 then
    AxisGridIndexY := 10;

  with Image1.Canvas do
  begin
    // Очистка
    Brush.Color := ColorBack;
    FillRect(Rect(0, 0, ImgW, ImgH));

    KrokX := (ImgW - 2 * L) div 10;
    KrokY := (ImgH - 2 * L) div 10;
    if (KrokX = 0) or (KrokY = 0) then
      Exit;

    // Малюємо Осі
    if CheckBox2.Checked then
    begin
      Pen.Color := ColorGrid;
      Pen.Width := SpinEdit1.Value;
      MoveTo(L, L + AxisGridIndexY * KrokY);
      LineTo(ImgW - L, L + AxisGridIndexY * KrokY);
      MoveTo(L + AxisGridIndexX * KrokX, L);
      LineTo(L + AxisGridIndexX * KrokX, ImgH - L);
    end;

    // Малюємо Гратку
    if CheckBox1.Checked then
    begin
      Pen.Color := ColorGrid;
      Pen.Width := SpinEdit2.Value;
      for i := 0 to 10 do
      begin
        if (not CheckBox2.Checked) or (i <> AxisGridIndexY) then
        begin
          MoveTo(L, L + i * KrokY);
          LineTo(ImgW - L, L + i * KrokY);
        end;
        if (not CheckBox2.Checked) or (i <> AxisGridIndexX) then
        begin
          MoveTo(L + i * KrokX, L);
          LineTo(L + i * KrokX, ImgH - L);
        end;
      end;
    end;

    // Малюємо підписи осей
    xx := MinX;
    yy := MaxY;
    Krx := (MaxX - MinX) / 10;
    Kry := (MaxY - MinY) / 10;
    TickLen := 5;
    Font.Color := ColorGrid;
    Font.Size := 8;
    for i := 0 to 10 do
    begin
      // Низ
      MoveTo(L + i * KrokX, ImgH - L);
      LineTo(L + i * KrokX, ImgH - L + TickLen);
      TextOut(L + i * KrokX - 10, ImgH - L + TickLen + 2,
        FloatToStrF(xx, ffGeneral, 4, 2));
      // Верх
      MoveTo(L + i * KrokX, L);
      LineTo(L + i * KrokX, L - TickLen);
      TextOut(L + i * KrokX - 10, L - TickLen - 12,
        FloatToStrF(xx, ffGeneral, 4, 2));
      // Лівий бік
      MoveTo(L, L + i * KrokY);
      LineTo(L - TickLen, L + i * KrokY);
      TextOut(L - 40, L + i * KrokY - 6, FloatToStrF(yy, ffGeneral, 4, 2));
      // Правий бік
      MoveTo(ImgW - L, L + i * KrokY);
      LineTo(ImgW - L + TickLen, L + i * KrokY);
      TextOut(ImgW - L + TickLen + 4, L + i * KrokY - 6,
        FloatToStrF(yy, ffGeneral, 4, 2));

      xx := xx + Krx;
      yy := yy - Kry;
    end;

    // --- Малюємо ГРАФІКИ ФУНКЦІЙ ---
    if not CheckBox3.Checked then
      Exit;
    if CheckBox4.Checked then
    begin
      Pen.Color := ColorFunc1;
      Pen.Width := SpinEdit3.Value;
      MoveTo(Round(Kx * Xe[0] + Zx), Round(Ky * Ye1[0] + Zy));
      for i := 0 to Ne - 1 do
        LineTo(Round(Kx * Xe[i] + Zx), Round(Ky * Ye1[i] + Zy));
    end;
    if CheckBox5.Checked then
    begin
      Pen.Color := ColorFunc2;
      Pen.Width := SpinEdit3.Value;
      MoveTo(Round(Kx * Xe[0] + Zx), Round(Ky * Ye2[0] + Zy));
      for i := 0 to Ne - 1 do
        LineTo(Round(Kx * Xe[i] + Zx), Round(Ky * Ye2[i] + Zy));
    end;
  end;
end;

procedure TForm2.BitBtn1Click(Sender: TObject);
begin
  Close;
end;

procedure TForm2.Button1Click(Sender: TObject); // Намалювати
begin
  if Edit1.Text = '' then
  begin
    ShowMessage('Введіть значення a!');
    Exit;
  end;
  if Edit2.Text = '' then
  begin
    ShowMessage('Введіть значення b!');
    Exit;
  end;
  if Edit3.Text = '' then
  begin
    ShowMessage('Введіть кількість точок Ne!');
    Exit;
  end;
  al := StrToFloat(Edit1.Text);
  bl := StrToFloat(Edit2.Text);
  Ne := StrToInt(Edit3.Text);
  if al >= bl then
  begin
    ShowMessage('Перевірте правильність меж!');
    Exit;
  end;
  if Ne < 20 then
  begin
    ShowMessage('Введіть більше ніж 20 точок!');
    Exit;
  end;

  // *** ВИПРАВЛЕНО: Додано перевірку на переповнення масиву ***
  if Ne > 1000 then
  begin
    ShowMessage('Кількість точок не може перевищувати 1000!');
    Exit;
  end;

  if CheckBox3.Checked and (not CheckBox4.Checked) and (not CheckBox5.Checked)
  then
  begin
    ShowMessage('Оберіть хоча б одну функцію для побудови!');
    Exit;
  end;
  GrafFunc;
end;

procedure TForm2.Button2Click(Sender: TObject); // Очистити
begin
  // Скидаємо глобальні змінні
  al := 0;
  bl := 0;
  Ne := 0; // Це змусить GrafFunc очистити екран

  Edit1.Text := '';
  Edit2.Text := '';
  Edit3.Text := '';

  // Викликаємо GrafFunc.
  GrafFunc;
end;

procedure TForm2.Button3Click(Sender: TObject); // Колір фону
begin
  if ColorDialog1.Execute then
  begin
    ColorBack := ColorDialog1.Color;
    GrafFunc;
  end;
end;

procedure TForm2.Button4Click(Sender: TObject); // Колір ф1
begin
  if ColorDialog2.Execute then
  begin
    ColorFunc1 := ColorDialog2.Color;
    GrafFunc;
  end;
end;

procedure TForm2.Button5Click(Sender: TObject); // Колір ф2
begin
  if ColorDialog3.Execute then
  begin
    ColorFunc2 := ColorDialog3.Color;
    GrafFunc;
  end;
end;

procedure TForm2.Button6Click(Sender: TObject); // Колір тратки
begin
  // *** ВИПРАВЛЕНО: Використовуємо ColorDialog4 ***
  if ColorDialog4.Execute then
  begin
    ColorGrid := ColorDialog4.Color;
    GrafFunc;
  end;
end;

procedure TForm2.FormCreate(Sender: TObject);
begin
  ColorBack := clWhite;
  ColorGrid := clGray;
  ColorFunc1 := clRed;
  ColorFunc2 := clBlue;
  al := 0;
  bl := 0;
  Ne := 0;

  Edit1.Text := '-15';
  Edit2.Text := '15';
  Edit3.Text := '100';

  CheckBox1.Checked := True;
  CheckBox2.Checked := True;
  CheckBox3.Checked := True;
  CheckBox4.Checked := True;
  CheckBox5.Checked := True;

  GrafFunc;
end;

procedure TForm2.FormResize(Sender: TObject);
begin
  GrafFunc;
end;

end.
