unit UnitSettings;

interface

uses
  System.SysUtils, System.Types, System.UITypes, System.Classes, System.Variants,
  FMX.Types, FMX.Controls, FMX.Forms, FMX.Graphics, FMX.Dialogs, FMX.TabControl,
  System.Rtti, FMX.Grid.Style, FMX.Grid, FMX.Controls.Presentation,
  FMX.ScrollBox, FMX.StdCtrls, FMX.Layouts, FMX.ListBox, JSON, System.IOUtils, FireDAC.Comp.Client;

type
  TFormSettings = class(TForm)
    TabControl1: TTabControl;
    TabItemOkopf: TTabItem;
    TabItemConfiguration: TTabItem;
    StringGridOkopfList: TStringGrid;
    CheckColumnFilial: TCheckColumn;
    CheckColumnKU: TCheckColumn;
    CheckColumnAU: TCheckColumn;
    CheckColumnGup: TCheckColumn;
    GridPanelMain: TGridPanelLayout;
    GridPanelLayout1: TGridPanelLayout;
    GridPanelLayout2: TGridPanelLayout;
    FlowLayout1: TFlowLayout;
    ButtonUpdateListSave: TButton;
    StringColumnOkopfCode: TStringColumn;
    StringColumnOkopfName: TStringColumn;
    Layout1: TLayout;
    Layout2: TLayout;
    Label1: TLabel;
    Label2: TLabel;
    ListBoxOrgType: TListBox;
    ListBoxOkopf: TListBox;
    ListBoxHeader1: TListBoxHeader;
    Label3: TLabel;
    S: TListBoxHeader;
    StyleBook1: TStyleBook;
    TabItem1: TTabItem;
    GroupBoxDB: TGroupBox;
    Layout3: TLayout;
    CheckBoxDBAutoupdate: TCheckBox;
    LayoutNotif: TLayout;
    LabelUpdatePeriod: TLabel;
    ComboBoxNotifPeriod: TComboBox;
    Layout4: TLayout;
    LabelBDSize: TLabel;
    ButtonClearBD: TButton;
    CheckColumnBU: TCheckColumn;
    CheckColumnMup: TCheckColumn;
    CheckColumnGoskorp: TCheckColumn;
    CheckColumnGoskomp: TCheckColumn;
    CheckColumnPpk: TCheckColumn;
    CheckBoxEditOkopf: TCheckBox;
    procedure ButtonUpdateListSaveClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure ListBoxOrgTypeChange(Sender: TObject);
    procedure StringGridOkopfListCellClick(const Column: TColumn;
      const Row: Integer);
    procedure StringGridOkopfListEditingDone(Sender: TObject; const ACol,
      ARow: Integer);
    procedure CheckBoxEditOkopfChange(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure ButtonClearBDClick(Sender: TObject);
  private
    { Private declarations }
    procedure fillOrgsType();
    procedure fillOkopfGrid();
  public
    { Public declarations }
  end;

var
  FormSettings: TFormSettings;

implementation

{$R *.fmx}

uses DM;

procedure TFormSettings.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  FormSettings := nil;
end;

procedure TFormSettings.FormCreate(Sender: TObject);
begin
  fillOrgsType();
  fillOkopfGrid();
  var DBFileSize := TFile.GetSize(ExtractFilePath(ParamStr(0)) + 'Data\Bases\AnalyticDB.db') / (1024*1024);
  LabelBDSize.Text := Format('Размер базы данных: %.2f МБ', [DBFileSize]);
end;

// --------------------------- ТИПЫ УЧРЕЖДЕНИЙ -----------------------------------------------
// Заполнение листбокса Виды учреждений
procedure TFormSettings.fillOrgsType();
//var RootObj: TJSONObject;
var OkopfList: TStringList;
begin
  ListBoxOrgType.Clear;
  {try
    RootObj := TJSONObject.ParseJSONValue(DM1.GetJsonText('Data/okopf.json')) as TJSONObject;
    if Assigned(RootObj) then begin
      for var Pair in RootObj do
        ListBoxOrgType.items.Add(Pair.JsonString.Value);
    end;
  finally
    RootObj.Free;
  end;      }
  OkopfList := DM1.GetOkopfList;
  for var i := 0 to OkopfList.Count-1 do
    ListBoxOrgType.items.Add(OkopfList[i]);
  OkopfList.Free;
end;

// Заполнение листбокса ОКОПФ
procedure TFormSettings.ListBoxOrgTypeChange(Sender: TObject);
{var Key: String;
    RootObj: TJSONObject;
    OkopfArray: TJSONArray;}
var OkopfList: TStringList;
begin
  if ListBoxOrgType.ItemIndex < 0 then
    Exit;

  ListBoxOkopf.Clear;

  {Key := ListBoxOrgType.Items[ListBoxOrgType.itemIndex];
  try
    RootObj := TJSONObject.ParseJSONValue(DM1.GetJsonText('Data/okopf.json')) as TJSONObject;
    if Assigned(RootObj) then
      OkopfArray := RootObj.GetValue<TJSONArray>(Key);
      if Assigned(OkopfArray) then
        for var i := 0 to OkopfArray.Count-1 do
          ListBoxOkopf.Items.Add(OkopfArray.Items[i].Value)
  finally
    RootObj.Free;
  end;   }
  OkopfList := DM1.GetOkopfCodeList(ListBoxOrgType.Items[ListBoxOrgType.itemIndex]);
  for var i := 0 to OkopfList.Count-1 do
    ListBoxOkopf.Items.Add(OkopfList[i]);
  OkopfList.Free;
end;

// Заполнение таблицы
procedure TFormSettings.fillOkopfGrid();
//var RootObj: TJSONObject;
var OkopfTable: TFDQuery;
begin
  OkopfTable := DM1.GetOkopfTable();
  StringGridOkopfList.BeginUpdate;
  try
    while not OkopfTable.Eof do begin
      StringGridOkopfList.RowCount := StringGridOkopfList.RowCount + 1;
      StringGridOkopfList.cells[0, StringGridOkopfList.RowCount-1] := BoolToStr(False, True);
      StringGridOkopfList.cells[1, StringGridOkopfList.RowCount-1] := BoolToStr(False, True);
      StringGridOkopfList.cells[2, StringGridOkopfList.RowCount-1] := BoolToStr(False, True);
      StringGridOkopfList.cells[3, StringGridOkopfList.RowCount-1] := BoolToStr(False, True);
      StringGridOkopfList.cells[4, StringGridOkopfList.RowCount-1] := BoolToStr(False, True);
      StringGridOkopfList.cells[5, StringGridOkopfList.RowCount-1] := BoolToStr(False, True);
      StringGridOkopfList.cells[6, StringGridOkopfList.RowCount-1] := BoolToStr(False, True);
      StringGridOkopfList.cells[7, StringGridOkopfList.RowCount-1] := BoolToStr(False, True);
      StringGridOkopfList.cells[8, StringGridOkopfList.RowCount-1] := BoolToStr(False, True);
      StringGridOkopfList.Cells[9, StringGridOkopfList.RowCount-1] := OkopfTable.FieldByName('OkopfCode').AsString;
      StringGridOkopfList.Cells[10, StringGridOkopfList.RowCount-1] := OkopfTable.FieldByName('OkopfName').AsString;
      if OkopfTable.FieldByName('OrgTypeID').AsString <> '' then
        StringGridOkopfList.cells[OkopfTable.FieldByName('OrgTypeID').AsInteger-1, StringGridOkopfList.RowCount-1] := BoolToStr(True, True);
      OkopfTable.Next;
    end;
  finally
    OkopfTable.Free;
    StringGridOkopfList.EndUpdate;
  end;
end;

// Редактирование
procedure TFormSettings.CheckBoxEditOkopfChange(Sender: TObject);
begin
  StringGridOkopfList.Enabled := CheckBoxEditOkopf.IsChecked;
  ButtonUpdateListSave.Enabled := CheckBoxEditOkopf.IsChecked;
end;

// Сохранение изменений
procedure TFormSettings.ButtonUpdateListSaveClick(Sender: TObject);
var newOkopfValues: TStringList;
    Okopf: String;
    Value: Integer;
begin
  newOkopfValues := TStringList.Create;
  try
    for var i := 0 to StringGridOkopfList.RowCount-1 do begin
      Okopf := StringGridOkopfList.Cells[9,i];
      for var j := 0 to StringGridOkopfList.ColumnCount-3 do begin
        Value := 0;
        if StringGridOkopfList.Cells[j,i] = BoolToStr(True, True) then begin
          Value := j+1;
          break;
        end;
      end;
      DM1.SetNewOkopf(Okopf, Value);
    end;
  finally
    newOkopfValues.Free;
    DM1.FDConnection.Close;
  end;
end;

// Нажатие на галочку
procedure TFormSettings.StringGridOkopfListCellClick(const Column: TColumn;
  const Row: Integer);
begin
  if Column.Index < 9 then
    for var i := 0 to StringGridOkopfList.ColumnCount-3 do
      if i <> Column.Index then
        StringGridOkopfList.Cells[i, Row] := BoolToStr(False, True);
end;

// Гарантия, что будет нажата одна галочка в строке
procedure TFormSettings.StringGridOkopfListEditingDone(Sender: TObject;
  const ACol, ARow: Integer);
begin
  StringGridOkopfListCellClick(StringGridOkopfList.Columns[ACol], ARow);
end;

// Очистка организаций в БД
procedure TFormSettings.ButtonClearBDClick(Sender: TObject);
begin
  if MessageDlg('Очистить все организации в базе данных?', TMsgDlgType.mtConfirmation,
                [TMsgDlgBtn.mbYes, TMsgDlgBtn.mbNo], 0) = mrYes then
    DM1.ClearOrgsDB();
end;

end.
