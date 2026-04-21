program Lab3;

{$APPTYPE CONSOLE}

{$R *.res}

uses
  System.SysUtils;

Function f(x: Real): Real;
Begin
 f := x * x - 4;
End;

var a, b, c, x, x1, x2, Eps: Real;
var Lich, L, Lmax: Integer;
var found: Boolean;


BEGIN
 Write('Ведiть значення а: ');
 Readln(a);
 Write('Ведiть значення b: ');
 Readln(b);
 Write('Ведiть точнiсть Eps: ');
 Readln(Eps);
 Write('Введіть Lmax ');
 Readln(Lmax);




   Writeln('Табулювання функцiї f(x)');
   x := a;
   found := False;
   L := 0;


while (x <= b) and (L < Lmax) do
 begin
 Writeln('x = ', x:0:6, '    f(x) = ', f(x):0:6);


 if (f(x) * f(x + 2.75) <= 0) and (x + 2.75 <= b) then
  begin
  x1 := x;
  x2 := x + 2.75;
  found := True;
  Writeln('Знайдено пiдiнтервал зi змiною знака: [', x1:0:6, ', ', x2:0:6, ']');
  end;

 x := x + 2.75;
 Inc(L);
 end;

if not found then
 begin
  Writeln('За заданний лiмiт ітерацій не знайдено пiдiнтервалу зі зміною знаку. Коренiв на цьому iнтервалi може не бути.');
  Readln;
  exit;
 end;

  a := x1;
  b := x2;

While (Lich < Lmax) and (Abs(b - a) >= Eps) do
begin
if Abs(f(a)) < Eps then
  begin
    Writeln('Корiнь або наближене значення до кореня: ', a:0:6);
    Writeln('Кiлькiсть iтерацiй: 0');
    Readln;
    exit;
  end;
if Abs(f(b)) < Eps then
  begin
  Writeln('Корiнь або наближене значення до кореня: ', b:0:6);
  Writeln('Кiлькiсть iтерацiй: 0');
  Readln;
  exit;
  end;

 if f(a) * f(b) >= 0 then
 begin
   Writeln('Коренiв данного рiвняння на цьому iнтервалi немає');
   Readln;
   exit;
 end;
 Lich := 0;
 begin
 c := a + 0.5 * (b - a);
 Lich := Lich + 1;

  if Abs(f(c)) < Eps then
  begin
    Break;
  end;

  if f(a) * f(c) < 0 then
  begin
   b := c
  end else
  begin
   a := c;
  end;
 end;
end;

if Abs(f(c)) < Eps then
begin
Writeln('Корінь або наближене значення до кореня: ', c:0:6);
Writeln('Кількість ітерацій: ', Lich);
end
else
begin
 Writeln('За задану к-сть ітерацій (', Lmax, ') не знайдено розв"язок з потрібною точністю.');
end;
Readln;
END.