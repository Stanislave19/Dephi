program NevtWin;

uses
  Vcl.Forms,
  NevtonWin in 'NevtonWin.pas' {Form1};

{$R *.res}

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.CreateForm(TForm1, Form1);
  Application.Run;
end.
