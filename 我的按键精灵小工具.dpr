program 我的按键精灵小工具;

uses
  Vcl.Forms,
  Unit2 in 'Unit2.pas' {Form2},
  uMyUtils in 'uMyUtils.pas';

{$R *.res}

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.CreateForm(TForm2, Form2);
  Application.Run;
end.
