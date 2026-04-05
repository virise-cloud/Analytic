unit DM;

interface

uses
  System.SysUtils, System.Classes, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Error, FireDAC.UI.Intf, FireDAC.Phys.Intf, FireDAC.Stan.Def,
  FireDAC.Stan.Pool, FireDAC.Stan.Async, FireDAC.Phys, FireDAC.Phys.SQLite,
  FireDAC.Phys.SQLiteDef, FireDAC.Stan.ExprFuncs,
  FireDAC.Phys.SQLiteWrapper.Stat, FireDAC.FMXUI.Wait, FireDAC.Stan.Param,
  FireDAC.DatS, FireDAC.DApt.Intf, FireDAC.DApt, Data.DB, FireDAC.Comp.DataSet,
  FireDAC.Comp.Client, Vcl.Forms, Vcl.Dialogs, System.Generics.Collections, JSON, FireDAC.Phys.SQLiteWrapper, FMX.Grid, System.Types, FMX.Graphics;

type
  TDM1 = class(TDataModule)
    FDConnection: TFDConnection;
    FDQuery: TFDQuery;
    procedure DataModuleCreate(Sender: TObject);
  private
    { Private declarations }
     WC1 : TFDPhysSQLiteDriverLink;
     SQLiteFunction: TFDSQLiteFunction;
    /// <summary> Проверяет и добавляет запись в БД </summary>
    procedure CheckRecordInTable(Table:String; Data: TStringList);
    function MakeSQLQuery(Table:String; Data: TStringList; InsertMode: String): String;
    procedure checkOkopf(Okopf: TStringList);
  public
    { Public declarations }

    procedure AddRecord(Organization, Oktmo, Okopf, BudgetLvl, Budget, Kbk, Region: TStringList; Okved: TList<TStringList>);
    function getRecordByInn(inn: String): TFDQuery;
    function getRecordByRecordNum(recordNum: String): TFDQuery;
    function loadBatch(lastID: String; batchSize: Integer; notFillials: boolean): TFDQuery; overload;
    function loadBatch(lastID: String; batchSize: Integer; notFillials: boolean; prompt: String): TFDQuery; overload;
    function countField(): String;
    function GetTableFields(tableName: String): TStringlist;
    procedure CheckOkved(Data: TList<TStringList>);
    function GetValueByCode(TableName, Code: String): String;
    function GetOkved(RecordNum: String): TStringList;
    function GetFsgs(RegionCode: String): TStringList;
    function GetJsonText(path: String): String;
    procedure SaveToHistory(time, orgName1, orgInn1, orgName2, orgInn2: String);
    function GenerateCheckoRecordNum(): String;
    procedure ClearOrgsDB();

    procedure ru_lower(AFunc: TSQLiteFunctionInstance;
      AInputs: TSQLiteInputs; AOutput: TSQLiteOutput; var AUserData: TObject);
    procedure AutoFitStringGridColumns(Grid: TStringGrid);
    
    function GetOkopfName(OkopfCode: String): String;
    function GetOkopfCodeList(OkopfName: String): TStringList;
    function GetOkopfList(): TStringList;
    function GetOkopfTable(): TFDQuery;
    procedure SetNewOkopf(OkopfCode: String; Value: Integer);
  end;

var
  DM1: TDM1;

implementation

{%CLASSGROUP 'FMX.Controls.TControl'}

{$R *.dfm}

procedure TDM1.DataModuleCreate(Sender: TObject);
begin
  FDConnection.DriverName:='SQLite';
  FDConnection.Params.DriverID:='SQLite';
  FDConnection.ConnectionName:= ExtractFilePath(Application.ExeName) + 'Data\Bases\AnalyticDB.db';
  FDConnection.Params.Database := ExtractFilePath(Application.ExeName) + 'Data\Bases\AnalyticDB.db';

  WC1 := TFDPhysSQLiteDriverLink.Create(nil);
  SQLiteFunction := TFDSQLiteFunction.Create(nil);
  SQLiteFunction.DriverLink := WC1;
  SQLiteFunction.FunctionName := 'ru_lower';
  SQLiteFunction.ArgumentsCount := 1;
  SQLiteFunction.OnCalculate := ru_lower;
  SQLiteFunction.Active := True;
end;

// --------------------------- ДОБАВЛЕНИЕ В БД -----------------------------------------------
// Добавление записи об учреждении
procedure TDM1.AddRecord(Organization, Oktmo, Okopf, BudgetLvl, Budget, Kbk, Region: TStringList; Okved: TList<TStringList>);
begin
  FDConnection.Open;
  if Oktmo <> nil then 
    CheckRecordInTable('Oktmo', Oktmo);
  if Okopf <> nil then 
    CheckOkopf(Okopf);
  if BudgetLvl <> nil then 
    CheckRecordInTable('BudgetLvl', BudgetLvl);
  if Budget <> nil then 
    CheckRecordInTable('Budget', Budget);
  if Kbk <> nil then 
    CheckRecordInTable('Kbk', Kbk);
  if Region <> nil then 
    CheckRecordInTable('Regions', Region);
  if Okved <> nil then 
    CheckOkved(Okved);

  if Oktmo <> nil then Organization.Add(Oktmo[0])
  else Organization.Add('');
  if Okopf <> nil then Organization.Add(Okopf[0])
  else Organization.Add('');
  if BudgetLvl <> nil then Organization.Add(BudgetLvl[0])
  else Organization.Add('');
  if Budget <> nil then Organization.Add(Budget[0])
  else Organization.Add('');
  if Kbk <> nil then Organization.Add(Kbk[0])
  else Organization.Add('');
  if Region <> nil then Organization.Add(Region[0])
  else Organization.Add('');

  FDQuery.SQL.Text := MakeSQLQuery('Organizations', Organization, 'REPLACE');
  try
    try
      FDQuery.ExecSQL;
    except on E:Exception do raise;
    end;
  finally
    FDQuery.Close;
  end;
  // Добавление ОКВЭД
  for var OkvedIndex := 0 to Okved.Count-1 do begin
    var OkvedItem := Okved[OkvedIndex];
    if OkvedItem[2] = '1' then begin
      FDQuery.SQL.Text := 'INSERT OR IGNORE INTO Organizations_Okved (RecordNum, OkvedCode, Main) VALUES (:RecordNum,:OkvedCode,:Main)';
      FDQuery.ParamByName('Main').AsString := OkvedItem[2];
    end else
      FDQuery.SQL.Text := 'INSERT OR IGNORE INTO Organizations_Okved (RecordNum, OkvedCode) VALUES (:RecordNum,:OkvedCode)';
    FDQuery.ParamByName('RecordNum').AsString := Organization[0];
    FDQuery.ParamByName('OkvedCode').AsString := OkvedItem[0];
    try
      FDQuery.ExecSQL;
    finally
      FDQuery.Close;
    end;
  end;
  FDConnection.Close;
end;

// Проверка что значение справочника уже есть в таблице
procedure TDM1.CheckRecordInTable(Table:String; Data: TStringList);
begin
  FDQuery.SQL.Text := MakeSQLQuery(Table, Data, 'IGNORE');
  try
    try
      FDQuery.ExecSQL;
    except on E:Exception do raise;
    end;
  finally
    FDQuery.Close;
  end;
end;

// Проверка что ОКВЭДы уже есть в таблице
procedure TDM1.CheckOkved(Data: TList<TStringList>);
begin
  for var i := 0 to Data.Count-1 do begin
    var DataItem := Data[i];
    if DataItem[2] = 'основной' then
      DataItem[2] := '1'
    else
      DataItem[2] := '';
    FDQuery.SQL.Text := MakeSQLQuery('Okved', DataItem, 'IGNORE');
    try
      try
        FDQuery.ExecSQL;
      except on E:Exception do raise;
      end;
    finally
      FDQuery.Close;
    end;
  end;
end;

procedure TDM1.checkOkopf(Okopf: TStringList);
begin
  FDQuery.SQL.Text := 'INSERT OR IGNORE INTO Okopf (OkopfCode, OkopfName) VALUES (';
  for var i := 0 to Okopf.Count-1 do begin
    FDQuery.SQL.Text := FDQuery.SQL.Text + QuotedStr(Trim(Okopf[i]));
    if i < Okopf.Count-1 then
      FDQuery.SQL.Text := FDQuery.SQL.Text + ',';
  end;
  FDQuery.SQL.Text := FDQuery.SQL.Text + ')';
  try
    try
      FDQuery.ExecSQL;
      except on E:Exception do raise;
      end;
    finally
      FDQuery.Close;
    end;
end;

function TDM1.MakeSQLQuery(Table:String; Data: TStringList; InsertMode: String): String;
var TableFields: TStringList;
    SQLText, Values: String;
begin
  TableFields := GetTableFields(Table);
  SQLText := 'INSERT OR '+InsertMode+' INTO '+Table+' (';
  Values := 'VALUES (';
  for var i := 0 to TableFields.Count-1 do begin
    SQLText := SQLText + tableFields[i];
    Values := Values + QuotedStr(Trim(Data[i]));
    if i < TableFields.Count-1 then begin
      SQLText := SQLText + ',';
      Values := Values + ',';
    end;
  end;
  SQLText := SQLText + ') ' + Values + ')';
  Result := SQLText;
  TableFields.Free;
end;

// --------------------------- ПОИСК В БД -----------------------------------------------
// Получение записи по ИНН
function TDM1.getRecordByInn(inn: String): TFDQuery;
var newFDQuery: TFDQuery;
begin
  newFDQuery := TFDQuery.Create(DM1);
  newFDQuery.Connection := FDConnection;
  FDConnection.Open;
  newFDQuery.SQL.Text := 'Select * From Organizations Where inn = :Value1 AND okopfCode <> "" ORDER BY okopfCode DESC, shortName ASC';
  newFDQuery.ParamByName('Value1').AsString := inn;
  try
    newFDQuery.Open();
    Result := newFDQuery;
  finally

  end;
end;

// Получение записи по ID записи
function TDM1.getRecordByRecordNum(recordNum: String): TFDQuery;
var newFDQuery: TFDQuery;
begin
  newFDQuery := TFDQuery.Create(DM1);
  newFDQuery.Connection := FDConnection;
  FDConnection.Open;
  newFDQuery.SQL.Text := 'Select * From Organizations Where recordNum = :Value1 AND okopfCode <> ""';
  newFDQuery.ParamByName('Value1').AsString := recordNum;
  try
    newFDQuery.Open();
    Result := newFDQuery;
  finally

  end;
end;

// Получение наименование поля справочника по коду
function TDM1.GetValueByCode(TableName, Code: String): String;
var newFDQuery: TFDQuery;
    TableFields: TStringList;
begin
  TableFields := GetTableFields(TableName);
  newFDQuery := TFDQuery.Create(DM1);
  newFDQuery.Connection := FDConnection;
  FDConnection.Open;
  newFDQuery.SQL.Text := 'SELECT '+TableFields[1]+' FROM '+TableName+' WHERE ' +TableFields[0]+' = :CodeValue';
  newFDQuery.ParamByName('CodeValue').AsString := Code;
  try
    newFDQuery.Open();
    Result := newFDQuery.FieldByName(TableFields[1]).AsString;
  finally
    newFDQuery.Free;
  end;
end;

function TDM1.loadBatch(lastID: String; batchSize: Integer; notFillials: boolean): TFDQuery;
var newFDQuery: TFDQuery;
begin
  {newFDQuery := TFDQuery.Create(DM1);
  newFDQuery.Connection := FDConnection;
  FDConnection.Open;
  if notFillials then begin
    newFDQuery.SQL.Text := 'SELECT recordNum, fullName, inn FROM Organizations WHERE (recordNum > :LastID) AND (okopfCode <> :okopf1 AND okopfCode <> :okopf2 AND okopfCode <> :okopf3 AND okopfCode <> :okopf4) ORDER BY recordNum LIMIT :BatchSize';
    newFDQuery.ParamByName('okopf1').AsString := '30002';
    //newFDQuery.ParamByName('okopf2').AsString := '71600';
    newFDQuery.ParamByName('okopf2').AsString := '00090';
    newFDQuery.ParamByName('okopf3').AsString := '30003';
    newFDQuery.ParamByName('okopf4').AsString := '75103';
    //newFDQuery.ParamByName('fullName1').AsString := 'Филиал';
    //newFDQuery.ParamByName('fullName2').AsString := 'ФИЛИАЛ';
    //newFDQuery.ParamByName('fullName3').AsString := 'филиал';
  end
  else
    newFDQuery.SQL.Text := 'SELECT recordNum, fullName, inn FROM Organizations WHERE recordNum > :LastID ORDER BY recordNum LIMIT :BatchSize';
  newFDQuery.ParamByName('LastID').AsString := lastID;
  newFDQuery.ParamByName('BatchSize').AsInteger := batchSize;
  try
    newFDQuery.Open();
    Result := newFDQuery;
  finally

  end;     }
end;

function TDM1.loadBatch(lastID: String; batchSize: Integer; notFillials: boolean; prompt: String): TFDQuery;
var newFDQuery: TFDQuery;
begin
  {newFDQuery := TFDQuery.Create(DM1);
  newFDQuery.Connection := FDConnection;
  FDConnection.Open;
  if notFillials then begin
    newFDQuery.SQL.Text := 'SELECT recordNum, fullName, inn FROM Organizations WHERE (recordNum > :LastID) AND (fullName LIKE :prompt OR inn LIKE :prompt) AND (okopfCode <> :okopf1 AND okopfCode <> :okopf2 AND okopfCode <> :okopf3 AND okopfCode <> :okopf4) ORDER BY recordNum LIMIT :BatchSize';
    newFDQuery.ParamByName('okopf1').AsString := '30002';
    //newFDQuery.ParamByName('okopf2').AsString := '71600';
    newFDQuery.ParamByName('okopf2').AsString := '00090';
    newFDQuery.ParamByName('okopf3').AsString := '30003';
    newFDQuery.ParamByName('okopf4').AsString := '75103';
  end
  else
    newFDQuery.SQL.Text := 'SELECT recordNum, fullName, inn FROM Organizations WHERE (recordNum > :LastID) AND (fullName LIKE :prompt OR inn LIKE :prompt) ORDER BY recordNum LIMIT :BatchSize';
  newFDQuery.ParamByName('LastID').AsString := lastID;
  newFDQuery.ParamByName('BatchSize').AsInteger := batchSize;
  newFDQuery.ParamByName('prompt').AsString := '%' + prompt + '%';
  try
    newFDQuery.Open();
    Result := newFDQuery;
  finally

  end;  }
end;

// Получение кол-ва записей в таблице организаций
function TDM1.countField(): String;
begin
  FDConnection.Open;
  FDQuery.SQL.Text := 'Select Count(Inn) as num From Organizations';
  try
    FDQuery.Open;
    Result := FDQuery.FieldByName('num').asString;
  finally
    FDQuery.Close;
    FDConnection.Close;
  end;
end;

// Получение полей таблицы
function TDM1.GetTableFields(tableName: String): TStringlist;
var newFDQuery: TFDQuery;
begin
  Result := TStringList.Create;
  newFDQuery := TFDQuery.Create(DM1);
  newFDQuery.Connection := FDConnection;
  newFDQuery.SQL.Text := 'pragma table_info('+tableName+');';
  try
    newFDQuery.Open;
    try
      while not newFDQuery.Eof do begin
        Result.Add(newFDQuery.FieldByName('name').AsString);
        newFDQuery.Next;
      end;
    except
      Result.Free;
      raise;
    end;
  finally
    newFDQuery.Free;
  end;
end;

// Получение списка ОКВЭДов учреждения
function TDM1.GetOkved(RecordNum: String): TStringList;
var newFDQuery: TFDQuery;
    OkvedList: TStringList;
begin
  newFDQuery := TFDQuery.Create(DM1);
  newFDQuery.Connection := FDConnection;
  FDConnection.Open;
  newFDQuery.SQL.Text := 'SELECT OkvedCode FROM Organizations_Okved WHERE RecordNum = :RecordNum ORDER BY Main DESC, OkvedCode';
  newFDQuery.ParamByName('RecordNum').AsString := RecordNum;
  try
    newFDQuery.Open();
    OkvedList := TStringList.Create;
    while not newFDQuery.Eof do begin
      OkvedList.Add(newFDQuery.FieldByName('OkvedCode').AsString);
      newFDQuery.Next;
    end;
    Result := OkvedList;
  finally
    newFDQuery.Free;
  end;
end;

// Получение ФСГС
function TDM1.GetFsgs(RegionCode: String): TStringList;
var newFDQuery: TFDQuery;
begin
  Result := TStringList.Create;
  newFDQuery := TFDQuery.Create(DM1);
  newFDQuery.Connection := FDConnection;
  newFDQuery.SQL.Text := 'SELECT FsgsCode, FsgsName FROM Fsgs WHERE RegionCode = :RegionCode';
  newFDQuery.ParamByName('RegionCode').AsString := RegionCode;
  try
    newFDQuery.Open();
    Result.Add(newFDQuery.FieldByName('FsgsCode').AsString);
    Result.Add(newFDQuery.FieldByName('FsgsName').AsString);
  finally
    newFDQuery.Free;
  end;
end;

// Получение содержимого JSON файла
function TDM1.GetJsonText(path: String): String;
var JSONFile: TStringList;
begin
  JSONFile := TStringList.Create;
  try
    JSONFile.LoadFromFile(path, TEncoding.UTF8);
    Result := JSONFile.Text;
  finally
    JSONFile.Free;
  end;
end;

// Генерация кода для организации из Чекко
function TDM1.GenerateCheckoRecordNum(): String;
var newFDQuery: TFDQuery;
    RecordID: String;
begin
  newFDQuery := TFDQuery.Create(DM1);
  newFDQuery.Connection := FDConnection;
  newFDQuery.SQL.Text := 'SELECT substr(RecordNum,2,length(RecordNum)) as RecordNum FROM Organizations WHERE RecordNum LIKE "C%" ORDER BY RecordNum DESC LIMIT 1';
  try
    newFDQuery.Open();
    if newFDQuery.RecordCount = 0 then
      RecordID := 'C1'
    else begin
      var LastID := newFDQuery.FieldByName('RecordNum').AsInteger;
      RecordID := 'C' + IntToStr(LastID+1);
    end;
    Result := RecordID;
  finally
    newFDQuery.Free;
  end;
end;

// Форматирование к нижнему регистру для поиска записи
procedure TDM1.ru_lower(AFunc: TSQLiteFunctionInstance;
      AInputs: TSQLiteInputs; AOutput: TSQLiteOutput; var AUserData: TObject);
begin
  AOutput.AsString := AInputs[0].AsString.ToLower;
end;

// Сохранение в историю
procedure TDM1.SaveToHistory(time, orgName1, orgInn1, orgName2, orgInn2: String);
var newFDQuery: TFDQuery;
begin
  newFDQuery := TFDQuery.Create(DM1);
  newFDQuery.Connection := FDConnection;
  newFDQuery.SQL.Text := 'INSERT INTO History (SearchTime, LOrgName, LOrgInn, ROrgName, ROrgInn) VALUES (:time, :orgName1, :orgInn1, :orgName2, :orgInn2)';
  newFDQuery.ParamByName('time').AsString := time;
  newFDQuery.ParamByName('orgName1').AsString := orgName1;
  newFDQuery.ParamByName('orgInn1').AsString := orgInn1;
  newFDQuery.ParamByName('orgName2').AsString := orgName2;
  newFDQuery.ParamByName('orgInn2').AsString := orgInn2;
  try
    newFDQuery.ExecSQL;
  finally
    newFDQuery.Free;
  end;
end;

// Автоширина колонок
procedure TDM1.AutoFitStringGridColumns(Grid: TStringGrid);
var
  Col, Row: Integer;
  Column: TColumn;
  CellText: string;
  TextWidth, MaxWidth: Single;
  Canvas: TCanvas;
  R: TRectF;
begin
  Canvas := Grid.Canvas;
  Canvas.Font.Assign(Grid.TextSettings.Font);

  for Col := 0 to Grid.ColumnCount - 1 do
  begin
    Column := Grid.Columns[Col];
    MaxWidth := 0;

    // учитываем заголовок
    CellText := Column.Header;
    R := RectF(0, 0, 0, 0);
    TextWidth := Canvas.TextWidth(CellText) + 20; // + отступы
    if TextWidth > MaxWidth then
      MaxWidth := TextWidth;

    // перебираем все строки
    for Row := 0 to Grid.RowCount - 1 do
    begin
      CellText := Grid.Cells[Col, Row];
      TextWidth := Canvas.TextWidth(CellText) + 20;
      if TextWidth > MaxWidth then
        MaxWidth := TextWidth;
    end;

    if MaxWidth > 410 then
       Column.Width := 410
    else
      Column.Width := MaxWidth;
  end;
end;

procedure TDM1.ClearOrgsDB();
var newFDQuery: TFDQuery;
begin
  newFDQuery := TFDQuery.Create(DM1);
  newFDQuery.Connection := FDConnection;
  newFDQuery.SQL.Text := 'DELETE FROM Organizations; DELETE FROM Organizations_Okved';
  try
    newFDQuery.ExecSQL;
  finally
    newFDQuery.Free;
  end;
end;

// --------------------------- РАБОТА С ОКОПФ ----------------------------------
// Получение названия ОКОПФ по его коду
function TDM1.GetOkopfName(OkopfCode: String): String;
var newFDQuery: TFDQuery;
begin
  newFDQuery := TFDQuery.Create(DM1);
  newFDQuery.Connection := FDConnection;
  newFDQuery.SQL.Text := 'Select TypeName From OrgTypes LEFT JOIN Okopf ON OrgTypes.ID = Okopf.OrgTypeID WHERE Okopf.OkopfCode = :OkopfCode';
  newFDQuery.ParamByName('OkopfCode').AsString := OkopfCode;
  try
    newFDQuery.Open();
    if newFDQuery.RecordCount > 0 then
      Result := newFDQuery.FieldByName('TypeName').AsString
    else Result := 'Не определено';
  finally
    newFDQuery.Free;
  end;
end;

// Получение кодов ОКОПФ, соответствующие названию
function TDM1.GetOkopfCodeList(OkopfName: String):TStringList;
var newFDQuery: TFDQuery;
    CodesList: TStringList;
begin
  newFDQuery := TFDQuery.Create(DM1);
  newFDQuery.Connection := FDConnection;
  newFDQuery.SQL.Text := 'SELECT OkopfCode FROM Okopf LEFT JOIN OrgTypes ON Okopf.OrgTypeID = OrgTypes.ID WHERE OrgTypes.TypeName = :OkopfName';
  newFDQuery.ParamByName('OkopfName').AsString := OkopfName;
  CodesList := TStringList.Create;
  try
    newFDQuery.Open();
    for var i := 0 to newFDQuery.RecordCount-1 do begin
      CodesList.Add(newFDQuery.FieldByName('OkopfCode').AsString);  
      newFDQuery.Next;   
    end;
    Result := CodesList;
  finally
    newFDQuery.Free;
  end;
end;

// Получение всех видов ОКОПФ
function TDM1.GetOkopfList(): TStringList;
var newFDQuery: TFDQuery;
    OkopfList: TStringList;
begin
  newFDQuery := TFDQuery.Create(DM1);
  newFDQuery.Connection := FDConnection;
  newFDQuery.SQL.Text := 'SELECT TypeName FROM OrgTypes';
  OkopfList := TStringList.Create;
  try 
    newFDQuery.Open();
    while not newFDQuery.Eof do begin
      OkopfList.Add(newFDQuery.FieldByName('TypeName').AsString);
      newFDQuery.Next;
    end;
    Result := OkopfList;
  finally
    newFDQuery.Free;
  end;
end;

function TDM1.GetOkopfTable(): TFDQuery;
var newFDQuery: TFDQuery;
begin
  newFDQuery := TFDQuery.Create(DM1);
  newFDQuery.Connection := FDConnection;
  newFDQuery.SQL.Text := 'SELECT * FROM Okopf WHERE OkopfCode <> ""';
  try
    newFDQuery.Open();
    Result := newFDQuery;
  finally

  end;
end;

procedure TDM1.SetNewOkopf(OkopfCode: String; Value: Integer);
var newFDQuery: TFDQuery;
begin
  newFDQuery := TFDQuery.Create(DM1);
  newFDQuery.Connection := FDConnection;
  newFDQuery.SQL.Text := 'UPDATE Okopf SET OrgTypeID = :Value WHERE OkopfCode = :OkopfCode';
  if Value = 0 then
    newFDQuery.SQL.Text := StringReplace(newFDQuery.SQL.Text, ':Value','Null',[])
  else
    newFDQuery.ParamByName('Value').AsInteger := Value;
  newFDQuery.ParamByName('OKopfCode').AsString := OkopfCode;
  try
    newFDQuery.ExecSQL;
  finally
    newFDQuery.Free;
  end;
end;
end.
