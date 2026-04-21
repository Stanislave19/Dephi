program MetotNevton;

{$APPTYPE CONSOLE}


uses
  System.SysUtils, Math;

var a, b, Eps, x, D, Dx: Real;
var i, Kmax: Integer;

function f(x: real):real;
begin
  f :=  3*x - 4 * Ln(x) - 5;
end;

function fp(x: real):real;
begin
  fp := (f(x + D) - f(x)) / D;
end;

function fp2(x: real):real;
begin
  fp2 :=  (fp(x + D) - fp(x)) / D;
end;


BEGIN
Write('Ведiть значення а: ');
 Readln(a);
 Write('Введiть значення b: ');
 Readln(b);
 Write('Введiть точнiсть Eps: ');
 Readln(Eps);
 Write('Введiть максимальну кiлькiсть iтерацiй Kmax: ');
 Readln(Kmax);
 x := b;
 D := Eps / 100.0;

 if f(x) * fp2(x)< 0  then
  begin
    x := a;
  end else if f(x) * fp2(x) = 0 then
   begin
    Write('Для заданого рівняння збіжність методу Ньютона не гарантується');
   end;

  for i := 1 to Kmax do
  begin
   Dx := f(x) / fp(x);
    x := x - Dx;

  if Abs(Dx) < Eps then
   begin
     Writeln('Корiнь знайдено: x = ', x:0:10);
     Writeln('Кiлькiсть iтерацiй: ', i);
     Readln;
     Exit;
   end;
  end;

Writeln('За задану кількість ітерацій корінь з точністю Eps не знайдено.');
Readln;
END.
