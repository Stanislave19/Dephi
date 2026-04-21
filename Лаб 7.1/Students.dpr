program Students;

{$APPTYPE CONSOLE}
{$R *.res}

uses
  System.SysUtils;

Type
  Student = Record
    Fakultet: String[15];
    Prizv: String[16];
    Kurs: Integer;
  end;

Var
  i, j, N, a: Integer;
  Masyv: Array [1..5] of Student;

Procedure Poshuk;
Begin
  For i := 1 to N do
    If Masyv[i].Kurs = 3 then
      With Masyv[i] do
        Writeln(Fakultet:12, ' ', Prizv:15, ' ', Kurs);
end;

BEGIN
  Write('Enter the number of students : ');
  Readln(N);
  Writeln('Enter the faculty and the student''s last name ');
  Writeln('---------------------------------------- ');
  For i := 1 to N do
  Begin
    With Masyv[i] do
    Begin
      Write('Enter the faculty -> ');
      Readln(Fakultet);
      Write('Enter the student_s last name -> ');
      Readln(Prizv);
      Write(' Enter the course number -> ');
      ReadLn(Kurs);
    end;
  end;

  Writeln('List of third-year students');
  Writeln('Faculty      Last Name       Course');
  Writeln('---------------------------------');

  Poshuk;

  Readln;
END.
