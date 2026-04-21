program TwoM;

{$APPTYPE CONSOLE}

{$R *.res}

uses
  System.SysUtils;

var
  a, b, c, x, x1, x2, Eps, D, Dx: Real;
  Lich, i, Kmax, choose: Integer;
  found: Boolean;

function f(x: Real): Real;
begin
  f := x * x - 4;
end;

function fp(x: Real): Real;
begin
  fp := (f(x + D) - f(x)) / D;
end;

function fp2(x: Real): Real;
begin
  fp2 := (fp(x + D) - fp(x)) / D;
end;

BEGIN
  Writeln('Оберiть метод');
  Writeln('Щоб обрати метод МДН введiть 0');
  Writeln('Щоб обрати метод Ньютона введiть 1');
  Readln(choose);

  if choose = 0 then
  begin
    Write('Ведiть значення а: ');
    Readln(a);
    Write('Ведiть значення b: ');
    Readln(b);
    Write('Ведiть точнiсть Eps: ');
    Readln(Eps);

    Writeln('Табулювання функцiї f(x)');
    x := a;
    found := False;

    while x <= b do
    begin
      Writeln('x = ', x:0:6, '   f(x) =', f(x):0:6);
      x := x + 1;
    end;

    x := a;
    while x < b do
    begin
      if (x + 1 <= b) and (f(x) * f(x + 1) <= 0) then
      begin
        x1 := x;
        x2 := x + 1;
        found := True;
        Writeln('Знайдено пiдiнтервал зi змiною знака: [', x1:0:6, ', ', x2:0:6, ']');
        Break;
      end;
      x := x + 1;
    end;

    if not found then
    begin
      Writeln('Не знайдено пiдiнтервалу. Коренiв може не бути.');
      Readln;
      Exit;
    end;

    a := x1;
    b := x2;

    if Abs(f(a)) < Eps then
    begin
      Writeln('Корiнь або наближене значення до кореня: ', a:0:6);
      Writeln('Кiлькiсть iтерацiй: 0');
      Readln;
      Exit;
    end;

    if Abs(f(b)) < Eps then
    begin
      Writeln('Корiнь або наближене значення до кореня: ', b:0:6);
      Writeln('Кiлькiсть iтерацiй: 0');
      Readln;
      Exit;
    end;

    if f(a) * f(b) >= 0 then
    begin
      Writeln('Коренiв данного рiвняння на цьому iнтервалi немає');
      Readln;
      Exit;
    end;

    Lich := 0;
    while Abs(b - a) >= Eps do
    begin
      c := a + 0.5 * (b - a);
      Lich := Lich + 1;

      if Abs(f(c)) < Eps then
        Break;

      if f(a) * f(c) < 0 then
        b := c
      else
        a := c;
    end;

    Writeln('Корiнь або наближене значення до кореня: ', c:0:6);
    Writeln('Кiлькiсть iтерацiй: ', Lich);
    Readln;
  end
  else if choose = 1 then
  begin
    Write('Ведiть значення а: ');
    Readln(a);
    Write('Введiть значення b: ');
    Readln(b);
    Write('Введiть точнiсть Eps: ');
    Readln(Eps);
    Write('Введiть максимальну кiлькiсть iтерацiй Kmax: ');
    Readln(Kmax);

    D := Eps / 100.0;
    x := b;

    if f(x) * fp2(x) < 0 then
      x := a
    else if f(x) * fp2(x) = 0 then
      Writeln('Для заданого рiвняння збiжнiсть методу Ньютона не гарантується');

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

    Writeln('За задану кiлькiсть iтерацій корiнь з точнiстю Eps не знайдено.');
    Readln;
  end
  else
  begin
    Writeln('Некоректний вибір методу');
    Readln;
  end;
END.
