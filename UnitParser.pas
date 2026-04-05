unit UnitParser;

interface

uses
  System.SysUtils, System.Types, System.UITypes, System.Classes, System.Variants,
  FMX.Types, FMX.Controls, FMX.Forms, FMX.Graphics, FMX.Dialogs, Fmx.DialogService,
  FMX.Layouts, FMX.StdCtrls, FMX.Edit, FMX.Controls.Presentation, FMX.Menus,
  FMX.ListBox, FMX.EditBox, FMX.SpinBox, FMX.Effects, FMX.Memo.Types,
  FMX.ScrollBox, FMX.Memo, System.Net.URLClient, System.Net.HttpClient,
  System.Net.HttpClientComponent, JSON, FMX.TabControl, System.Rtti,
  FMX.Grid.Style, System.ImageList, FMX.ImgList, FMX.Grid, ComObj,
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.UI.Intf, FireDAC.Stan.Def,
  FireDAC.Stan.Pool, FireDAC.Phys, FireDAC.FMXUI.Wait, Data.Bind.EngExt,
  Fmx.Bind.DBEngExt, Fmx.Bind.Grid, System.Bindings.Outputs, Fmx.Bind.Editors,
  Data.DB, FireDAC.Comp.Client, Data.Bind.Components, Data.Bind.Grid,
  Data.Bind.DBScope, FireDAC.Comp.DataSet, FMX.TreeView;

type
  TMyThread = class(TThread)
  protected
    //procedure Execute; override;
  end;

type
  TFormParser = class(TForm)
    StyleBook1: TStyleBook;
    OpenDialogOrgs: TOpenDialog;
    Edit1: TEdit;
    EllipsesEditButton1: TEllipsesEditButton;
    GridPanelLayout1: TGridPanelLayout;
    SpinBoxPageSize: TSpinBox;
    Layout1: TLayout;
    Label1: TLabel;
    RadioButton1: TRadioButton;
    RadioButton2: TRadioButton;
    EditApiUrl: TEdit;
    ButtonStartStop: TButton;
    ButtonBreak: TButton;
    Panel1: TPanel;
    NetHTTPClient: TNetHTTPClient;
    StatusBar1: TStatusBar;
    LabelPagesCounter: TLabel;
    LabelOrgsCounter: TLabel;
    NetHTTPClient1: TNetHTTPClient;
    AniIndicator: TAniIndicator;
    LabelPageLoad: TLabel;
    CheckBoxDuplicates: TCheckBox;
    PanelLogSettings: TPanel;
    CheckBoxLogError: TCheckBox;
    ShadowEffect1: TShadowEffect;
    EditStartPage: TEdit;
    LabelPage: TLabel;
    TabControl1: TTabControl;
    TabItemOrgsUpdate: TTabItem;
    TabItemDicts: TTabItem;
    Layout2: TLayout;
    ComboBoxDBTables: TComboBox;
    LabelDict: TLabel;
    TabControl2: TTabControl;
    TabItem1: TTabItem;
    TabItem2: TTabItem;
    StringGridDictData: TStringGrid;
    Layout3: TLayout;
    StringGridImportData: TStringGrid;
    ImageList1: TImageList;
    SpeedButtonOpenFolder: TSpeedButton;
    SpeedButtonStartImport: TSpeedButton;
    OpenDialogDict: TOpenDialog;
    EditDictPath: TEdit;
    LabelDictInfo: TLabel;
    FDQueryDictViewer: TFDQuery;
    BindSourceDB1: TBindSourceDB;
    BindingsList1: TBindingsList;
    LinkGridToDataSourceBindSourceDB1: TLinkGridToDataSource;
    LabelFindPageCount: TLabel;
    TreeViewLog: TTreeView;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure ButtonStartStopClick(Sender: TObject);
    procedure NetHTTPClientRequestCompleted(const Sender: TObject;
      const AResponse: IHTTPResponse);
    procedure NetHTTPClient1RequestCompleted(const Sender: TObject;
      const AResponse: IHTTPResponse);
    procedure SpeedButtonOpenFolderClick(Sender: TObject);
    procedure SpeedButtonStartImportClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure ComboBoxDBTablesChange(Sender: TObject);
    procedure NetHTTPClient1RequestError(const Sender: TObject;
      const AError: string);
    procedure NetHTTPClientRequestError(const Sender: TObject;
      const AError: string);
  private
    { Private declarations }
    allRecordCount, recordCounter, orgCounter, pageCounter, findedPagesCount: Integer;
    procedure sendAsyncGet(pageNum: String; pageSize: String);
    procedure getOrgs(pageNum: String; pageSize: String);
    procedure printLog(TreeViewItem:TTreeViewItem; msg: String);
  public
    { Public declarations }
  end;

var
  FormParser: TFormParser;

implementation

{$R *.fmx}

uses DM, UnitMain;

procedure TFormParser.FormCreate(Sender: TObject);
begin
  //FDConnection1.DriverName:='SQLite';
  //FDConnection1.Params.DriverID:='SQLite';
  //FDConnection1.ConnectionName:= ExtractFilePath(ParamStr(0)) + 'Data\Bases\AnalyticDB.db';;
  //FDConnection1.Params.Database := ExtractFilePath(ParamStr(0)) + 'Data\Bases\AnalyticDB.db';
  //FDConnection1.Open();

end;

procedure TFormParser.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  DM1.FDConnection.Close();
  FormParser := nil;
end;

procedure TFormParser.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
var lResult: boolean;
begin
  {//CanClose:=MessageBox(screen,pchar('Завершить работу мастера загрузки данных?'),pchar('Закрытие мастера'),36)=IDYes
  TDialogService.MessageDialog('fgf', TMsgDlgType.mtConfirmation,[ TMsgDlgBtn.mbYes, TMsgDlgBtn.mbCancel ], TMsgDlgBtn.mbYes, 0, procedure(const AResult: TModalResult)
    begin
      case AResult of
        mrYes:    lResult:=true;
        mrCancel: lResult:=false;
      end;
    end);

    CanClose := lResult;     }
end;

// Кнопка Старта
procedure TFormParser.ButtonStartStopClick(Sender: TObject);
begin
  if (Sender as TButton).Text = 'Старт' then begin
    with (Sender as TButton) do begin
      Text := 'Стоп';
      Hint := 'Стоп';
      StyleLookup := 'pausetoolbutton';
      ButtonStartStop.Tag := 1;
      //orgCounter := 0;
      pageCounter := 0;
      recordCounter := 0;
      SpinBoxPageSize.Enabled := False;
      EditApiUrl.Enabled := False;
      EditStartPage.Enabled := false;
      CheckBoxDuplicates.Enabled := False;
      RadioButton1.Enabled := False;
      RadioButton2.Enabled := False;
      sendAsyncGet(EditStartPage.Text, SpinBoxPageSize.Text);
    end;
  end else begin
    with (Sender as TButton) do begin
      Text := 'Старт';
      Hint := 'Старт';
      StyleLookup := 'playtoolbutton';
      ButtonStartStop.Tag := 0;
      SpinBoxPageSize.Enabled := True;
      EditApiUrl.Enabled := True;
      EditStartPage.Enabled := True;
      RadioButton1.Enabled := True;
      RadioButton2.Enabled := True;
      CheckBoxDuplicates.Enabled := True;
      AniIndicator.Visible := False;
      AniIndicator.enabled := False;
      LabelPageLoad.Visible := False;
    end;
  end;
end;

// --------------------------- ПРЕДВАРИТЕЛЬНЫЙ ЗАПРОС --------------------------
// Отправка запроса
procedure TFormParser.sendAsyncGet(pageNum: String; pageSize: String);
var
  MyThread: TMyThread;
begin
  MyThread := TMyThread.Create(True);
  MyThread.FreeOnTerminate := True;

  MyThread.Queue(nil, procedure begin
    AniIndicator.Visible := True;
    AniIndicator.enabled := True;
    LabelPageLoad.Visible := True;
  end);

  MyThread.CreateAnonymousThread(procedure begin
    NetHTTPClient.Get(Format('https://www.budget.gov.ru/epbs/registry/ubpandnubp/data?pageNum=%s&pageSize=%s', [pageNum, pageSize]));
  end).Start;
end;

// Получение ответа от сайта реестра
procedure TFormParser.NetHTTPClientRequestCompleted(const Sender: TObject;
  const AResponse: IHTTPResponse);
var JSONObject: TJSONObject;
    pageCount: String;
begin
  JsonObject := TJsonObject.Create;
  JsonObject.Parse(TEncoding.UTF8.getBytes(AResponse.ContentAsString(TEncoding.UTF8)), 0);
  JsonObject.TryGetValue('pageCount', pageCount);
  JsonObject.TryGetValue('recordCount', allRecordCount);
  LabelFindPageCount.Text := 'Обнаружено пакетов: ' + pageCount;
  findedPagesCount := StrToInt(pageCount);
  if StrToInt(pageCount) <= 0 then showMessage('Нет доступа к реестру (возможно обновление)')
  else if ButtonStartStop.Tag = 1 then
    //getOrgs(EditStartPage.Text, SpinBoxPageSize.Text);
    NetHTTPClient1RequestCompleted(Sender, AResponse);
  JsonObject.Free;
end;

// Ошибка получения ответа
procedure TFormParser.NetHTTPClientRequestError(const Sender: TObject;
  const AError: string);
begin
  NetHTTPClient1RequestError(Sender, AError);
end;

// --------------------------- ПОЛУЧЕНИЕ УЧРЕЖДЕНИЙ ----------------------------
// Получение организаций с сайта реестра
procedure TFormParser.getOrgs(pageNum: String; pageSize: String);
var
  MyThread2: TMyThread;
begin
  MyThread2 := TMyThread.Create(True);
  MyThread2.FreeOnTerminate := True;

  AniIndicator.Visible := True;
  AniIndicator.enabled := True;
  LabelPageLoad.Visible := True;

  MyThread2.CreateAnonymousThread(procedure begin
    NetHTTPClient1.Get(Format('https://www.budget.gov.ru/epbs/registry/ubpandnubp/data?pageNum=%s&pageSize=%s', [EditStartPage.Text, pageSize]));
  end).Start;
end;

// При получении
procedure TFormParser.NetHTTPClient1RequestCompleted(const Sender: TObject;
  const AResponse: IHTTPResponse);
var JSONObject: TJSONObject;
    recordNum, fullName, shortName, inn, okopfName, okopfCode, oktmoName, oktmoCode, budgetLvlName, budgetLvlCode, budgetName, budgetCode, kbkName, kbkCode, statusCode:String;
    pageNum, pageCount, pageSize: String;
    PackageSizeMB: Double;
begin
  AniIndicator.Visible := False;
  AniIndicator.enabled := False;
  LabelPageLoad.Visible := False;

  JsonObject := TJsonObject.Create;
  JsonObject.Parse(TEncoding.UTF8.getBytes(AResponse.ContentAsString(TEncoding.UTF8)), 0);

  JsonObject.TryGetValue('pageNum', pageNum);
  JsonObject.TryGetValue('pageCount', pageCount);
  JsonObject.TryGetValue('pageSize', pageSize);
  EditStartPage.Text := IntToStr(StrToInt(pageNum) + 1);

  PackageSizeMB := Length(AResponse.ContentAsString(TEncoding.UTF8)) * SizeOf(Char) / 1024 / 1024;

  var ParentTreeViewItem := TTreeViewItem.Create(TreeViewLog);
  TreeViewLog.AddObject(ParentTreeViewItem);
  ParentTreeViewItem.Collapse;
  PrintLog(ParentTreeViewItem, 'Получен пакет №' + pageNum + ', записей: '+ pageSize +' (' + Format('%.2f МБ', [PackageSizeMB]) + ')');

  LabelPage.Text := 'Обрабатываемый пакет: ' + pageNum;

  for var i := 0 to StrToInt(SpinBoxPageSize.Text)-1 do begin
    if ButtonStartStop.Tag = 1 then begin
      var ChildTreeViewItem := TTreeViewItem.Create(ParentTreeViewItem);
      ParentTreeViewItem.AddObject(ChildTreeViewItem);
      JsonObject.TryGetValue(Format('data[%s].info.fullName', [intToStr(i)]), fullName);
      JsonObject.TryGetValue(Format('data[%s].info.shortName', [intToStr(i)]), shortName);
      JsonObject.TryGetValue(Format('data[%s].info.inn', [intToStr(i)]), inn);
      try
        Form1.AddReestrDataToDM(JsonObject, intToStr(i));
        if shortName <> '' then
          printLog(ChildTreeViewItem, 'Добавление ' + inn + ' (' + shortName + ')')
        else
          printLog(ChildTreeViewItem, 'Добавление ' + inn + ' (' + fullName + ')');
        //inc(orgCounter);
      except on E:Exception do
        if CheckBoxLogError.IsChecked then begin
          if ansiPos('UNIQUE constraint failed', E.Message) > 0 then printLog(ChildTreeViewItem, 'ОШИБКА: Дублирование записи (ИНН ' + inn + ')')
          else printLog(ChildTreeViewItem, 'ОШИБКА: ' + E.Message + ' (ИНН ' + inn + ')');
        end;
      end;
      TreeViewLog.ViewportPosition := PointF(0, TreeViewLog.ContentBounds.Height);
      Application.ProcessMessages;
      inc(recordCounter);
      LabelOrgsCounter.Text := 'Обработано записей: ' + IntToStr(recordCounter) + ' / ' + IntToStr(allRecordCount);
    end else break;
  end;
    inc(pageCounter);
    //LabelPagesCounter.Text := 'Обработано пакетов: ' + IntToStr(pageCounter) + ' / ' + IntToStr(findedPagesCount-StrToInt(EditStartPage.Text)+1);

    try
      if (StrToInt(pageNum) <= StrToInt(pageCount)) and (ButtonStartStop.Tag = 1) then begin
        getOrgs(EditStartPage.Text, SpinBoxPageSize.Text);
      end;
    finally

    end;
    JsonObject.Free;
end;

// При ошибке ответа
procedure TFormParser.NetHTTPClient1RequestError(const Sender: TObject;
  const AError: string);
begin
  var ParentTreeViewItem := TTreeViewItem.Create(TreeViewLog);
  TreeViewLog.AddObject(ParentTreeViewItem);
  printLog(ParentTreeViewItem, 'Ошибка при обработке страницы №' + EditStartPage.Text + ' (' + AError + '). Повтор');

  getOrgs(EditStartPage.Text, SpinBoxPageSize.Text);
end;

// Вывод лога
procedure TFormParser.printLog(TreeViewItem:TTreeViewItem; msg: String);
var today: TDateTime;
begin
  today := Now;
  TreeViewItem.Text := '[' + TimeToStr(today) + '] ' + msg;
end;

// --------------------------- СПРАВОЧНИКИ -----------------------------------------------
// Открыть таблицу БД
procedure TFormParser.ComboBoxDBTablesChange(Sender: TObject);
begin
  DM1.FDConnection.Open();
  FDQueryDictViewer.SQL.Text := 'Select * From ' + ComboBoxDBTables.Text;
  try
    FDQueryDictViewer.Open();
  finally

  end;
end;

// Открыть файл Excel
procedure TFormParser.SpeedButtonOpenFolderClick(Sender: TObject);
var Excel, Workbook, Worksheet: OleVariant;
    MaxRow, MaxCol: Integer;
    Column: TStringColumn;
begin
  if ComboBoxDBTables.Text = '' then begin
    ShowMessage('Для начала выберите обновляемый справочник!');
    Exit;
  end;

  if OpenDialogDict.Execute then begin
    EditDictPath.Text := OpenDialogDict.FileName;
    Excel := CreateOleObject('Excel.Application');
    try
      SpeedButtonStartImport.Enabled := False;
      StringGridImportData.BeginUpdate;
      StringGridImportData.ClearColumns;
      Excel.Visible := False;
      Workbook := Excel.Workbooks.Open(OpenDialogDict.FileName);
      Worksheet := Workbook.WorkSheets[1];
      MaxRow := Worksheet.UsedRange.Rows.Count-1;
      MaxCol := Worksheet.UsedRange.Columns.Count;

      StringGridImportData.RowCount := MaxRow;
      for var i := 1 to MaxCol do begin
        Column := TStringColumn.Create(StringGridImportData);
        Column.Header := Worksheet.Cells[1, i].Text;
        Column.Parent := StringGridImportData;
      end;

      for var Row := 1 to MaxRow do
        for var Col := 1 to MaxCol do
          StringGridImportData.Cells[Col-1, Row-1] := Worksheet.Cells[Row+1, Col].Text;

      Workbook.Close(False);
    finally
      Excel.Quit;
      SpeedButtonStartImport.Enabled := True;
      StringGridImportData.EndUpdate;
    end;
  end;
end;

// Импорт данных в таблицу БД
procedure TFormParser.SpeedButtonStartImportClick(Sender: TObject);
var newFDQuery: TFDQuery;
    tableFields: TStringList;
    Values: String;
begin
  if OpenDialogDict.FileName = '' then begin
    showMessage('Выберите файл для загрузки!');
    Exit;
  end;

  if StringGridDictData.ColumnCount <> StringGridImportData.ColumnCount then begin
    showMessage('Количество колонок должно совпадать!');
    Exit;
  end;

  for var i := 0 to StringGridImportData.ColumnCount-1 do
    if Trim(StringGridDictData.Columns[i].Header) <> Trim(StringGridImportData.Columns[i].Header) then begin
      showMessage('Названия колонок должно совпадать!');
      Exit;
    end;

  newFDQuery := TFDQuery.Create(FormParser);
  tableFields := DM1.GetTableFields(ComboBoxDBTables.Text);
  try
    newFDQuery.Connection := DM1.FDConnection;
    if StringGridImportData.RowCount = 0 then Exit;

    for var Row := 0 to StringGridImportData.RowCount-1 do begin
      newFDQuery.SQL.Text := 'INSERT OR REPLACE INTO ' + ComboBoxDBTables.Text + ' (';
      Values := 'VALUES (';
      for var fields := 0 to tableFields.Count-1 do begin
        newFDQuery.SQL.Text := newFDQuery.SQL.Text + tableFields[fields];
        Values := Values + QuotedStr(Trim(StringGridImportData.Cells[fields, Row]));
        if fields < tableFields.Count-1 then begin
          newFDQuery.SQL.Text := newFDQuery.SQL.Text + ',';
          Values := Values + ',';
        end;
      end;
      newFDQuery.SQL.Text := newFDQuery.SQL.Text + ') ' + Values + ')';
      newFDQuery.ExecSQL;
    end;
  finally
    newFDQuery.Close;
  end;
end;

end.
