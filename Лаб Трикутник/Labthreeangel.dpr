program Labthreeangel;

{$APPTYPE CONSOLE}

{$R *.res}

uses System.SysUtils;

var X1, X2, X3, X4, Y1, Y2, Y3, Y4,
 S, S1, S2, S3,
 a, b, c, p,
 a1, b1, c1, p1,
 a2, b2, c2, p2,
 a3, b3, c3, p3: Real;
Var Eps: Real;

function Distanse(x1, y1, x2, y2: Real): Real;
Begin
  Result := Sqrt(Sqr(x2 - x1) + Sqr(y2 - y1));
End;

function Area(x1, y1, x2, y2, x3, y3: Real): Real;
begin
  a := Distanse(x1, y1, x2, y2);
  b := Distanse(x2, y2, x3, y3);
  c := Distanse(x3, y3, x1, y1);
  p := (a + b + c) / 2;
  Result := Sqrt(p * (p - a) * (p - b) * (p - c));//0.5 * Abs(x1*(y2 - y3) + x2*(y3 - y1) + x3*(y1 - y2));
end;


Begin
 Write('Задайте координати триктника:');
 Readln(X1, Y1, X2, Y2, X3, Y3);
 Eps := 0.0001;

 S := Area(X1, Y1, X2, Y2, X3, Y3);

 while True do
  Begin
  Write('Введiть координати x i y точки 4: ');
  ReadLn(X4, Y4);

  S1 := Area(X1, Y1, X2, Y2, X4, Y4);
  S2 := Area(X2, Y2, X3, Y3, X4, Y4);
  S3 := Area(X3, Y3, X1, Y1, X4, Y4);

   if  (Distanse(X4, Y4, X1, Y1) <= Eps) or
       (Distanse(X4, Y4, X2, Y2) <= Eps) or
       (Distanse(X4, Y4, X3, Y3) <= Eps) then
   begin
    Writeln('Точка збiгається з вершиною трикутника');
   end;
   if (Abs(Distanse(X1, Y1, X4, Y4) + Distanse(X4, Y4, X2, Y2) - Distanse(X1, Y1, X2, Y2)) < Eps)
   or (Abs(Distanse(X2, Y2, X4, Y4) + Distanse(X4, Y4, X3, Y3) - Distanse(X2, Y2, X3, Y3)) < Eps)
   or (Abs(Distanse(X3, Y3, X4, Y4) + Distanse(X4, Y4, X1, Y1) - Distanse(X3, Y3, X1, Y1)) < Eps) then
   Begin

    Writeln('Точка лежить на сторонi трикутника');
   end
   else If Abs(S - (S1 + S2 + S3)) < Eps then
   begin
    Writeln ('Точка 4 є в серединi трикутника : ');
   End
  else
   begin
    Writeln('Точка знаходиться поза трикутником');
   end;
  End;
end.
