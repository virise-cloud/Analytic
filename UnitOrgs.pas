unit UnitOrgs;

interface

uses
  System.SysUtils, System.Types, System.UITypes, System.Classes, System.Variants,
  FMX.Types, FMX.Controls, FMX.Forms, FMX.Graphics, FMX.Dialogs, FMX.Layouts,
  FMX.ListBox, FMX.Controls.Presentation, FMX.Edit, FMX.SearchBox, FMX.StdCtrls,
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, Data.DB, FireDAC.Comp.DataSet,
  FireDAC.Comp.Client, System.Rtti, FMX.Grid.Style, Data.Bind.EngExt,
  Fmx.Bind.DBEngExt, Fmx.Bind.Grid, System.Bindings.Outputs, Fmx.Bind.Editors,
  Data.Bind.Components, Data.Bind.Grid, FMX.ScrollBox, FMX.Grid,
  Data.Bind.DBScope, System.ImageList, FMX.ImgList, FMX.Objects, FMX.Effects, JSON, FireDAC.Phys.SQLiteWrapper, FireDAC.Phys.SQLite;

type
  TMyThread = class(TThread)
  protected
    //procedure Execute; override;
  end;
type
  TFormOrgs = class(TForm)
    StyleBook1: TStyleBook;
    ListBoxOrgs: TListBox;
    CheckBoxNoFillials: TCheckBox;
    LayoutContent: TLayout;
    Layout2: TLayout;
    EditSearch: TEdit;
    CheckBoxInactive: TCheckBox;
    GridLayout1: TGridLayout;
    StatusBar: TStatusBar;
    LabelFieldCount: TLabel;
    FDQueryTable: TFDQuery;
    BindSourceDB1: TBindSourceDB;
    StringGridOrgs: TStringGrid;
    BindingsList1: TBindingsList;
    LinkGridToDataSourceBindSourceDB1: TLinkGridToDataSource;
    ClearEditButton1: TClearEditButton;
    ImageListStatus: TImageList;
    ComboBoxFields: TComboBox;
    SpeedButtonPrev: TSpeedButton;
    SpeedButtonNext: TSpeedButton;
    LabelPage: TLabel;    procedure FormCreate(Sender: TObject);
    procedure ListBoxOrgsViewportPositionChange(Sender: TObject;
      const OldViewportPosition, NewViewportPosition: TPointF;
      const ContentSizeChanged: Boolean);
    procedure EditSearchChange(Sender: TObject);
    procedure CheckBoxNoFillialsChange(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure ListBoxOrgsDblClick(Sender: TObject);
    procedure EditSearchChangeTracking(Sender: TObject);
    procedure StringGridOrgsCellDblClick(const Column: TColumn;
      const Row: Integer);
    procedure CheckBoxInactiveChange(Sender: TObject);
    procedure ComboBoxFieldsChange(Sender: TObject);
    procedure StringGridOrgsDrawColumnCell(Sender: TObject;
      const Canvas: TCanvas; const Column: TColumn; const Bounds: TRectF;
      const Row: Integer; const Value: TValue; const State: TGridDrawStates);
    procedure SpeedButtonPrevClick(Sender: TObject);
    procedure SpeedButtonNextClick(Sender: TObject);
  private
    { Private declarations }
    procedure loadNextBatch;
  public
    { Public declarations }
    var EditCreator: String;
    procedure SelectRow(Value: String);
  end;

var
  FormOrgs: TFormOrgs;
  PageLimit, PageOffset: Integer;
  RecordCount: String;
  OldSearchText: String;

implementation

{$R *.fmx}

uses DM, UnitMain;

procedure TFormOrgs.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  DM1.FDConnection.Close;
  FormOrgs := nil;
end;

procedure TFormOrgs.FormCreate(Sender: TObject);
var SB: TScrollBar;
begin
  DM1.FDConnection.Open();
  PageLimit := 500;
  PageOffset := 0;
  RecordCount := DM1.countField();
  EditSearchChangeTracking(Self);
  for var i := 1 to FDQueryTable.Fields.Count-1 do
    ComboBoxFields.Items.Add(FDQueryTable.Fields[i].DisplayName);
  ComboBoxFields.ItemIndex := 0;

  {ListBoxFields.Clear;
  for var i := 0 to FDQueryTable.Fields.Count-1 do
    ListBoxFields.Items.Add(FDQueryTable.Fields[i].DisplayName);
  ListBoxFields.ListItems[1].IsChecked := True;      }

  {LastID := '0';
  fieldCount := DM1.countField;
  loadNextBatch;}
end;

// Выделение строки с выбранным учреждением
procedure TFormOrgs.SelectRow(Value: String);
var InnValue: String;
begin
  if Trim(Value) <> '' then
    FDQueryTable.Locate('Inn', Trim(Value),[]);
end;

// Предыдущие записи БД
procedure TFormOrgs.SpeedButtonPrevClick(Sender: TObject);
begin
  if PageOffset > 0 then begin
    Dec(PageOffset);
    EditSearchChangeTracking(Self);
  end;
end;

// Следующие записи БД
procedure TFormOrgs.SpeedButtonNextClick(Sender: TObject);
begin
  //if PageOffset * PageLimit < StrToInt(RecordCount) then
  Inc(PageOffset);
  EditSearchChangeTracking(Self);
end;

// --------------------------- ПОИСК ПО БД -----------------------------------------------
// Строка поиска
procedure TFormOrgs.EditSearchChange(Sender: TObject);
begin
  //pass
end;

// Поиск без подтверждения нажатием
procedure TFormOrgs.EditSearchChangeTracking(Sender: TObject);
var MyThread: TMyThread;
begin
  if OldSearchText <> EditSearch.Text then
    PageOffset := 0;

  if EditSearch.Text = '' then begin
    FDQueryTable.SQL.Text := 'SELECT StatusCode, FullName, Inn, Kpp, Okpo, OktmoCode FROM Organizations WHERE 1=1';
  end else begin
    FDQueryTable.SQL.Text := 'SELECT StatusCode, FullName, Inn, Kpp, Okpo, OktmoCode FROM Organizations WHERE ru_lower(' + FDQueryTable.Fields[ComboBoxFields.ItemIndex+1].FieldName + ') LIKE ru_lower(:SearchValueLike)';
    FDQueryTable.ParamByName('SearchValueLike').AsString := '%' + EditSearch.Text + '%';
  end;

  if CheckBoxNoFillials.IsChecked then begin // Без филиалов
      FDQueryTable.SQL.Text := FDQueryTable.SQL.Text + ' AND ru_lower(FullName) NOT LIKE "%филиал%"';
      var CodesList := DM1.GetOkopfCodeList('Филиалы');
      for var i := 0 to CodesList.Count-1 do begin
        FDQueryTable.SQL.Text := FDQueryTable.SQL.Text + ' AND OkopfCode <> '+QuotedStr(CodesList[i]);
      end;
      CodesList.Free;
  end;
  if CheckBoxInactive.IsChecked then // Без ликвидированных
    FDQueryTable.SQL.Text := FDQueryTable.SQL.Text + ' AND StatusCode <> "2"';
  FDQueryTable.SQL.Text := FDQueryTable.SQL.Text + Format(' LIMIT %d OFFSET %d',[PageLimit, PageOffset*PageLimit]);
  FDQueryTable.Open();

  FDQueryTable.FieldByName('FullName').DisplayLabel     := 'Полное наименование';
  FDQueryTable.FieldByName('Inn').DisplayLabel          := 'ИНН';
  FDQueryTable.FieldByName('Kpp').DisplayLabel          := 'КПП';
  FDQueryTable.FieldByName('Okpo').DisplayLabel         := 'ОКПО';
  FDQueryTable.FieldByName('OktmoCode').DisplayLabel    := 'ОКТМО';
  FDQueryTable.FieldByName('StatusCode').DisplayLabel   := 'Статус';

  DM1.AutoFitStringGridColumns(StringGridOrgs);
  LabelFieldCount.Text := 'Отображаемые записи: ' + IntToStr(PageOffset*PageLimit+1) + '-' + IntToStr((PageOffset+1)*PageLimit+1) + ' / ' + RecordCount;
  LabelPage.Text := 'Страница: ' + IntToStr(PageOffset+1);
  OldSearchText := EditSearch.Text;
end;

// Выбор поля для поиска
procedure TFormOrgs.ComboBoxFieldsChange(Sender: TObject);
begin
  EditSearchChangeTracking(Self);
end;

// --------------------------- ФИЛЬТРАЦИЯ -----------------------------------------------
// Без филиалов
procedure TFormOrgs.CheckBoxNoFillialsChange(Sender: TObject);
begin
  EditSearchChangeTracking(Self);
end;

// Без ликвидированных
procedure TFormOrgs.CheckBoxInactiveChange(Sender: TObject);
begin
  EditSearchChangeTracking(Self);
end;

procedure TFormOrgs.ListBoxOrgsDblClick(Sender: TObject);
begin
  {if ListBoxOrgs.ItemIndex > -1 then begin
    if EditCreator = 'EditINN1' then Form1.EditINN1.Text := ListBoxOrgs.ListItems[ListBoxOrgs.ItemIndex].ItemData.Detail
    else Form1.EditINN2.Text := ListBoxOrgs.ListItems[ListBoxOrgs.ItemIndex].ItemData.Detail;
    Close;
  end;}
end;

procedure TFormOrgs.ListBoxOrgsViewportPositionChange(Sender: TObject;
  const OldViewportPosition, NewViewportPosition: TPointF;
  const ContentSizeChanged: Boolean);
begin
  //if (ListBoxOrgs.Items.Count > 99) and ((NewViewportPosition.Y + ListBoxOrgs.Height) >= ListBoxOrgs.ContentBounds.Height - 10) and (ListBoxOrgs.Items.Count mod 100 = 0) then
  //  LoadNextBatch;  // Вызываем загрузку следующей порции данных
  //if (NewViewportPosition.Y + ListBoxOrgs.Height) >= ListBoxOrgs.ContentBounds.Height - 10) then
end;

procedure TFormOrgs.loadNextBatch;
const BATCH_SIZE = 100;
var orgsQuery: TFDQuery;
begin
  {try
    if Length(EditSearch.Text) = 0 then orgsQuery := DM1.loadBatch(LastID, BATCH_SIZE, CheckBoxNoFillials.IsChecked)
    else orgsQuery := DM1.loadBatch(LastID, BATCH_SIZE, CheckBoxNoFillials.IsChecked, EditSearch.Text);
    while not orgsQuery.Eof do begin
      ListBoxOrgs.Items.Add(orgsQuery.FieldByName('fullName').AsString);
      ListBoxOrgs.ListItems[ListBoxOrgs.Items.Count-1].Text := orgsQuery.FieldByName('fullName').AsString;
      ListBoxOrgs.ListItems[ListBoxOrgs.Items.Count-1].ItemData.Detail := orgsQuery.FieldByName('inn').AsString;
      ListBoxOrgs.ListItems[ListBoxOrgs.Items.Count-1].Height := 37;
      var itemHeight := Length(ListBoxOrgs.ListItems[ListBoxOrgs.Items.Count-1].Text) div 30;
      ListBoxOrgs.ListItems[ListBoxOrgs.Items.Count-1].Height := ListBoxOrgs.ListItems[ListBoxOrgs.Items.Count-1].Height + (15 * itemHeight);

      LastID := orgsQuery.FieldByName('recordNum').AsString;
      orgsQuery.Next;
    end;
    LabelFieldCount.Text := 'Отображено записей: ' + IntToStr(ListBoxOrgs.Items.Count) + ' / ' + fieldCount;
  finally
    orgsQuery.Close;
    orgsQuery.Free;
    DM1.FDConnection.Close;
  end;}
end;

// Выбор строки с учреждением
procedure TFormOrgs.StringGridOrgsCellDblClick(const Column: TColumn;
  const Row: Integer);
begin
  if EditCreator = 'EditINN1' then
    Form1.EditINN1.Text := StringGridOrgs.Cells[2, Row]
  else
    Form1.EditINN2.Text := StringGridOrgs.Cells[2, Row];
  Close;
end;

// Отрисовка иконки статуса
procedure TFormOrgs.StringGridOrgsDrawColumnCell(Sender: TObject;
  const Canvas: TCanvas; const Column: TColumn; const Bounds: TRectF;
  const Row: Integer; const Value: TValue; const State: TGridDrawStates);
var StatusCode, ImgIndex: Integer;
    IconRect: TRectF;
    IconBitmap: TBitmap;
begin
  if Column.Header <> 'Статус' then Exit;
  if Value.IsEmpty then Exit;

  StatusCode := StrToIntDef(Value.ToString(), 0);
  case StatusCode of
    1: ImgIndex := 0;
    2: ImgIndex := 1;
    4: ImgIndex := 2;
    5: ImgIndex := 3;
  else
    ImgIndex := -1;
  end;

  if (ImgIndex >= 0) and (ImgIndex < ImageListStatus.Source.Count) then begin
    // Центрируем иконку в ячейке
    IconRect.Left := Bounds.Left + (Bounds.Width - 16) / 2;
    IconRect.Top := Bounds.Top + (Bounds.Height - 16) / 2;
    IconRect.Right := IconRect.Left + 16;
    IconRect.Bottom := IconRect.Top + 16;
    ImageListStatus.Draw(Canvas, IconRect, ImgIndex, 1);

  end;
end;

end.
