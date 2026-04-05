program ProjectAnalytic;

uses
  System.StartUpCopy,
  FMX.Forms,
  UnitMain in 'UnitMain.pas' {Form1},
  UnitParser in 'UnitParser.pas' {FormParser},
  DM in 'DM.pas' {DM1: TDataModule},
  UnitOrgs in 'UnitOrgs.pas' {FormOrgs},
  UnitKPSReceive in 'UnitKPSReceive.pas' {FormKPSReceive},
  UnitSettings in 'UnitSettings.pas' {FormSettings},
  UnitAutodetectData in 'UnitAutodetectData.pas' {FormAutodetectData},
  UnitCounterpartySettings in 'UnitCounterpartySettings.pas' {FormCounterpartySettings},
  UnitSettingsManager in 'UnitSettingsManager.pas',
  UnitHistory in 'UnitHistory.pas' {FormHistory},
  UnitSchema in 'UnitSchema.pas' {FormSchema};

{$R *.res}

begin
  Application.Initialize;
  Application.CreateForm(TDM1, DM1);
  Application.CreateForm(TForm1, Form1);
  //Application.CreateForm(TFormSchema, FormSchema);
  //Application.CreateForm(TFormKPSReceive, FormKPSReceive);
  //Application.CreateForm(TFormSettings, FormSettings);
  Application.CreateForm(TFormAutodetectData, FormAutodetectData);
  //Application.CreateForm(TFormCounterpartySettings, FormCounterpartySettings);
  //Application.CreateForm(TFormHistory, FormHistory);
  //Application.CreateForm(TFormOrgs, FormOrgs);
  //Application.CreateForm(TFormParser, FormParser);
  Application.Run;
end.
