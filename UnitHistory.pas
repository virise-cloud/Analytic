unit UnitHistory;

interface

uses
  System.SysUtils, System.Types, System.UITypes, System.Classes, System.Variants,
  FMX.Types, FMX.Controls, FMX.Forms, FMX.Graphics, FMX.Dialogs, FMX.Layouts,
  FMX.ListBox, FMX.Controls.Presentation, FMX.StdCtrls, System.Rtti,
  FMX.Grid.Style, FMX.ScrollBox, FMX.Grid, FMX.Edit, FMX.SearchBox,
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, Data.DB, FireDAC.Comp.DataSet,
  FireDAC.Comp.Client, Data.Bind.Components, Data.Bind.DBScope,
  Data.Bind.EngExt, Fmx.Bind.DBEngExt, Fmx.Bind.Grid, System.Bindings.Outputs,
  Fmx.Bind.Editors, Data.Bind.Grid;

type
  TFormHistory = class(TForm)
    Layout1: TLayout;
    StyleBook1: TStyleBook;
    ButtonClearHistory: TButton;
    StringGridHistory: TStringGrid;
    EditSearchHistory: TEdit;
    LayoutGrid: TLayout;
    FDQueryHistory: TFDQuery;
    BindSourceDB1: TBindSourceDB;
    BindingsList1: TBindingsList;
    LinkGridToDataSourceBindSourceDB1: TLinkGridToDataSource;
    ClearEditButton1: TClearEditButton;
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure EditSearchHistoryChangeTracking(Sender: TObject);
    procedure StringGridHistoryDrawColumnCell(Sender: TObject;
      const Canvas: TCanvas; const Column: TColumn; const Bounds: TRectF;
      const Row: Integer; const Value: TValue; const State: TGridDrawStates);
    procedure StringGridHistoryCellDblClick(const Column: TColumn;
      const Row: Integer);
    procedure ButtonClearHistoryClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FormHistory: TFormHistory;

implementation

{$R *.fmx}

uses DM, UnitMain;

procedure TFormHistory.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  DM1.FDConnection.Close();
  FormHistory := nil;
end;

procedure TFormHistory.FormCreate(Sender: TObject);
begin
  DM1.FDConnection.Open();
  EditSearchHistoryChangeTracking(Self);
end;

// Поиск в БД
procedure TFormHistory.EditSearchHistoryChangeTracking(Sender: TObject);
begin
  if EditSearchHistory.Text = '' then begin
    FDQueryHistory.SQL.Text := 'SELECT SearchTime as "Время", LOrgName || "|" || LOrgInn as "Организация", ROrgName || "|" || ROrgInn as "Контрагент" FROM History ORDER BY SearchTime DESC';
  end else begin
    FDQueryHistory.SQL.Text := 'SELECT SearchTime as "Время", LOrgName || "|" || LOrgInn as "Организация", ROrgName || "|" || ROrgInn as "Контрагент" FROM History WHERE ru_lower(SearchTime) LIKE ru_lower(:SearchValueLike)';
    FDQueryHistory.SQL.Text := FDQueryHistory.SQL.Text + ' OR ru_lower(LOrgName) LIKE ru_lower(:SearchValueLike)';
    FDQueryHistory.SQL.Text := FDQueryHistory.SQL.Text + ' OR ru_lower(LOrgInn) LIKE ru_lower(:SearchValueLike)';
    FDQueryHistory.SQL.Text := FDQueryHistory.SQL.Text + ' OR ru_lower(ROrgName) LIKE ru_lower(:SearchValueLike)';
    FDQueryHistory.SQL.Text := FDQueryHistory.SQL.Text + ' OR ru_lower(ROrgInn) LIKE ru_lower(:SearchValueLike)';
    FDQueryHistory.ParamByName('SearchValueLike').AsString := '%' + EditSearchHistory.Text + '%';
    FDQueryHistory.SQL.Text := FDQueryHistory.SQL.Text + ' ORDER BY SearchTime DESC';
  end;

  try
    FDQueryHistory.Open();

    DM1.AutoFitStringGridColumns(StringGridHistory);
  finally

  end;
end;

// Удаление истории
procedure TFormHistory.ButtonClearHistoryClick(Sender: TObject);
begin
  FDQueryHistory.SQL.Text := 'DELETE FROM History';
  try
    FDQueryHistory.ExecSQL;
    FDQueryHistory.SQL.Text := 'UPDATE sqlite_sequence SET seq = 0 WHERE name = "History"';
    FDQueryHistory.ExecSQL;
  finally

  end;
end;

// Отрисовка ячеек
procedure TFormHistory.StringGridHistoryDrawColumnCell(Sender: TObject;
  const Canvas: TCanvas; const Column: TColumn; const Bounds: TRectF;
  const Row: Integer; const Value: TValue; const State: TGridDrawStates);
var OrgName, INN: string;
    MidY: Single;
    OrgRect, INNRect: TRectF;
begin
  if Value.IsEmpty then Exit;
  if Pos('|', Value.ToString) > 0 then begin
    OrgName := Value.ToString().Split(['|'])[0];
    INN := Value.ToString().Split(['|'])[1];
  end else begin
    OrgName := Value.ToString;
    INN := '';
  end;

  if TGridDrawState.Selected in State then
    Canvas.Fill.Color := TAlphaColors.Dodgerblue
  else
    Canvas.Fill.Color := $FF20262F;
  Canvas.FillRect(Bounds, 0, 0, [], 1);

  // Верхняя половина — название
  MidY := Bounds.Top + (Bounds.Height / 2);
  OrgRect := RectF(Bounds.Left + 5, Bounds.Top + 2, Bounds.Right - 5, MidY);
  INNRect := RectF(Bounds.Left + 5, MidY - 2, Bounds.Right - 5, Bounds.Bottom - 2);

  // Название организации
  Canvas.Fill.Color := TAlphaColors.White;
  Canvas.Font.Size := 12;
  Canvas.FillText(OrgRect, OrgName, False, 1, [], TTextAlign.Leading, TTextAlign.Center);

  // ИНН снизу серым шрифтом
  Canvas.Fill.Color := TAlphaColors.Gray;
  Canvas.Font.Size := 12;
  Canvas.FillText(INNRect, INN, False, 1, [], TTextAlign.Leading, TTextAlign.Center);
end;

// Выбор записи из таблицы
procedure TFormHistory.StringGridHistoryCellDblClick(const Column: TColumn;
  const Row: Integer);
var Inn1, Inn2: String;
begin
  if (StringGridHistory.Cells[1, Row] = '') or (StringGridHistory.Cells[2, Row] = '')  then
    Exit;

  Inn1 := StringGridHistory.Cells[1, Row].Split(['|'])[1];
  Inn2 := StringGridHistory.Cells[2, Row].Split(['|'])[1];
  Form1.EditINN1.Text := Inn1;
  Form1.EditINN2.Text := Inn2;
  Close;
end;
end.
