program Lab2_Win;

uses
  Vcl.Forms,
  Lab3_Win in 'Lab3_Win.pas' {Form1};

{$R *.res}

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.CreateForm(TForm1, Form1);
  Application.Run;
end.
