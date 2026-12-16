program DemoDBGrid;

uses
  Vcl.Forms,
  UFormDemo in 'UFormDemo.pas' {FormDemo};

{$R *.res}

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.Title := 'FluiDBGrid4D - Interactive Demo';
  Application.CreateForm(TFormDemo, FormDemo);
  Application.Run;
end.
