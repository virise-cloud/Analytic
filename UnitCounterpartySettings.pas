unit UnitCounterpartySettings;

interface

uses
  System.SysUtils, System.Types, System.UITypes, System.Classes, System.Variants,
  FMX.Types, FMX.Controls, FMX.Forms, FMX.Graphics, FMX.Dialogs,
  FMX.Controls.Presentation, FMX.StdCtrls, FMX.Layouts, FMX.Objects;

type
  TFormCounterpartySettings = class(TForm)
    Layout1: TLayout;
    StyleBook: TStyleBook;
    CheckBoxHead: TCheckBox;
    CheckBoxNerezident: TCheckBox;
    FlowLayoutCtrl: TFlowLayout;
    ButtonOK: TButton;
    Line2: TLine;
    procedure ButtonOKClick(Sender: TObject);
    procedure CheckBoxHeadChange(Sender: TObject);
    procedure CheckBoxNerezidentChange(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FormCounterpartySettings: TFormCounterpartySettings;

implementation

{$R *.fmx}

uses UnitAutodetectData;

procedure TFormCounterpartySettings.ButtonOKClick(Sender: TObject);
begin
  Close;
//  FormCounterpartySettings := nil;
end;

// Головное учреждение / Филиал
procedure TFormCounterpartySettings.CheckBoxHeadChange(Sender: TObject);
begin
  if (Sender as TCheckBox).IsChecked then begin
    CheckBoxNerezident.IsChecked := False;
    //FormAutodetectData.CheckBoxKontr1.OnClick(Self)
    //Form1.LabelKontrType.Text := 'Головное учреждение / Филиал';
  end else
    //Form1.LabelKontrType.Text := '';
end;

// Нерезидент
procedure TFormCounterpartySettings.CheckBoxNerezidentChange(Sender: TObject);
begin
  if (Sender as TCheckBox).IsChecked then begin
    CheckBoxHead.IsChecked := False;
    //Form1.LabelKontrType.Text := 'Нерезидент';
    //FormAutodetectData.CheckBoxKontr7.OnClick(Self)
  end else
    //Form1.LabelKontrType.Text := '';
end;

end.
