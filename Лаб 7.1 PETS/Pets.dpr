program Pets;

{$APPTYPE CONSOLE}

{$R *.res}

uses
  System.SysUtils;
Type
  TAnimal = Record
    Kind: String[20];
    Name: String[20];
    Age: Integer;
    Sex: Boolean;
    MyChar : Char;
    weight : Real;
  end;

Var
  PetList: Array[1..5] of TAnimal;
  i, N: Integer;
  C: String;

BEGIN
  Write('Скiльки улюбленцiв будемо вводити? ');
  Readln(N);

  Writeln('Введіть данi про улюбленцiв');
  For i := 1 to N do
  Begin
    Writeln('--- Улюбленець №', i, ' ---');
    With PetList[i] do
    Begin
      Write('  Вид (кiт/собака/тощо) -> ');
      Readln(Kind);
      Write('  Кличка -> ');
      Readln(Name);
      Write('  Вiк -> ');
      Readln(Age);
      Write('  Вагу -> ');
      Readln(weight);
      Write('  Стать (1 - вiн / 0 - вона) -> ');
      Readln(C);
      if  C = '1' then
       Sex := True
      else
       Sex := False;
      Write('  Символ який у вас асоцiюється з улюбленцем -> ');
      Readln(MyChar);
    End;
  End;
  Writeln;
  Writeln('==================================');
  Writeln('Ваш список улюбленцiв');

  For i := 1 to N do
  Begin
    With PetList[i] do
    Begin
      Writeln;
      Writeln('  Улюбленець: ', Name);
      Writeln('  Вид: ', Kind);
      Writeln('  Вiк: ', Age);
      Writeln('  Вага: ', weight);
      Writeln('  Стать: ', Sex);
      Writeln('  Символ: ', MyChar);
    End;
  End;
  Readln;
END.
