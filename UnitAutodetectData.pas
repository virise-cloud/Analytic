unit UnitAutodetectData;

interface

uses
  System.SysUtils, System.Types, System.UITypes, System.Classes, System.Variants,
  FMX.Types, FMX.Controls, FMX.Forms, FMX.Graphics, FMX.Dialogs, FMX.StdCtrls,
  FMX.Layouts, FMX.Controls.Presentation, FMX.Objects;

type
  TFormAutodetectData = class(TForm)
    LayoutOrg: TLayout;
    LayoutKontragent: TLayout;
    StyleBook1: TStyleBook;
    LabelOrg: TLabel;
    CheckBoxOrg: TCheckBox;
    LayoutOrgData: TLayout;
    CheckBoxOrg1: TCheckBox;
    CheckBoxOrg2: TCheckBox;
    LabelKontragent: TLabel;
    CheckBoxKontr: TCheckBox;
    LayoutKontrData: TLayout;
    CheckBoxKontr1: TCheckBox;
    CheckBoxKontr2: TCheckBox;
    CheckBoxKontr3: TCheckBox;
    CheckBoxKontr4: TCheckBox;
    CheckBoxKontr5: TCheckBox;
    CheckBoxKontr6: TCheckBox;
    CheckBoxKontr7: TCheckBox;
    FlowLayout1: TFlowLayout;
    ButtonOK: TButton;
    Line1: TLine;
    Line2: TLine;
    procedure CheckBoxOrgChange(Sender: TObject);
    procedure CheckBoxKontrChange(Sender: TObject);
    procedure CheckBoxOrgsClick(Sender: TObject);
    procedure CheckBoxKontrsClick(Sender: TObject);
    procedure CheckBoxKontrsChange(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure ButtonOKClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    procedure ClearOrg();
    procedure ClearKontr();
  end;

var
  FormAutodetectData: TFormAutodetectData;

implementation

{$R *.fmx}

uses UnitMain;

procedure TFormAutodetectData.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  CheckBoxOrg.IsChecked := False;
  CheckBoxKontr.IsChecked := False;
  Form1.Transfer();
end;

procedure TFormAutodetectData.ButtonOKClick(Sender: TObject);
begin
  Close;
end;

// Редактирование учреждения
procedure TFormAutodetectData.CheckBoxOrgChange(Sender: TObject);
begin
  LayoutOrgData.Enabled := CheckBoxOrg.IsChecked;
end;

// Редактирование контрагента
procedure TFormAutodetectData.CheckBoxKontrChange(Sender: TObject);
begin
  LayoutKontrData.Enabled := CheckBoxKontr.IsChecked;
end;

// --- Учреждение --------------------------------------------------------------
procedure TFormAutodetectData.CheckBoxOrgsClick(Sender: TObject);
begin
  for var i := 0 to LayoutOrgData.ChildrenCount-1 do
    if (LayoutOrgData.Children[i] is TCheckbox) and (LayoutOrgData.Children[i] <> Sender) then
      (LayoutOrgData.Children[i] as TCheckbox).IsChecked := False;
end;

// --- Контрагент --------------------------------------------------------------
procedure TFormAutodetectData.CheckBoxKontrsClick(Sender: TObject);
begin
  for var i := 0 to LayoutKontrData.ChildrenCount-1 do begin
    if (LayoutKontrData.Children[i] is TCheckbox) and (LayoutKontrData.Children[i] <> Sender) then
      (LayoutKontrData.Children[i] as TCheckbox).IsChecked := False;
  end;
end;

procedure TFormAutodetectData.CheckBoxKontrsChange(Sender: TObject);
begin
  if (Sender as TCheckBox).IsChecked then
    Form1.LabelKontrType.Text := (Sender as TCheckBox).Text
  else
    Form1.LabelKontrType.Text := '';
end;

// Очищение организации
procedure TFormAutodetectData.ClearOrg();
begin
  CheckBoxOrg1.IsChecked := False;
  CheckBoxOrg2.IsChecked := False;
end;

// Очищение контрагента
procedure TFormAutodetectData.ClearKontr();
begin
  CheckBoxKontr1.IsChecked := False;
  CheckBoxKontr2.IsChecked := False;
  CheckBoxKontr3.IsChecked := False;
  CheckBoxKontr4.IsChecked := False;
  CheckBoxKontr5.IsChecked := False;
  CheckBoxKontr6.IsChecked := False;
  CheckBoxKontr7.IsChecked := False;
end;
end.
