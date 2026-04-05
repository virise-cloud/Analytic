unit UnitMain;

interface

uses
  System.SysUtils, System.Types, System.UITypes, System.Classes, System.Variants,
  FMX.Types, FMX.Controls, FMX.Forms, FMX.Graphics, FMX.Dialogs,
  FMX.Controls.Presentation, FMX.Edit, System.Net.URLClient,
  System.Net.HttpClient, System.Net.HttpClientComponent, FMX.Memo.Types,
  FMX.ScrollBox, FMX.Memo, JSON, FMX.StdCtrls, System.Math.Vectors,
  FMX.Controls3D, FMX.Layers3D, FMX.Menus, FMX.Layouts, System.ImageList,
  FMX.ImgList, FMX.ComboEdit, FMX.ListBox, FMX.Objects, FMX.TabControl, FMX.Ani,
  System.Rtti, FMX.Grid.Style, FMX.Grid, FMX.ListView.Types,
  FMX.ListView.Appearances, FMX.ListView.Adapters.Base, FMX.ListView,
  FMX.ExtCtrls, FMX.Effects, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, Data.DB,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, System.Bindings.Outputs,
  Fmx.Bind.Editors, Data.Bind.EngExt, Fmx.Bind.DBEngExt, Data.Bind.Components,
  Data.Bind.DBScope, FMX.SearchBox, System.StrUtils, Xml.XMLDoc, Xml.XMLIntf, System.Generics.Collections, System.RegularExpressions, Vcl.Dialogs, Winapi.ShellAPI;

const
  CurrentVersion = 'v1.0.0';

type
  TgetOrgType = reference to function: Integer;
  TgetTransType = reference to function: Integer;
  TgetKontrType = reference to function: Integer;
type
  TMyThread = class(TThread)
  protected
    //procedure Execute; override;
  end;
type
  TForm1 = class(TForm)
    NetHTTPClientReestr1: TNetHTTPClient;
    NetHTTPClientReestr2: TNetHTTPClient;
    MemoFullName1: TMemo;
    AniIndicator1: TAniIndicator;
    LabelStatus1: TLabel;
    StyleBook1: TStyleBook;
    GridPanelLayout1: TGridPanelLayout;
    LayoutINN1: TLayout;
    LayoutINN2: TLayout;
    ImageList: TImageList;
    ButtonSwap: TButton;
    Layout3: TLayout;
    Layout4: TLayout;
    Layout5: TLayout;
    MemoFullName2: TMemo;
    LayoutButtonSwap: TLayout;
    Line1: TLine;
    GridPanelLayout2: TGridPanelLayout;
    LabelFullName1: TLabel;
    LabelFullName2: TLabel;
    TabControl1: TTabControl;
    TabItemLeftMain: TTabItem;
    TabItemLeftSecond: TTabItem;
    TabItemLeftOkved: TTabItem;
    VertScrollBoxLeft: TVertScrollBox;
    LabelBudgetLvl: TLabel;
    TabControl2: TTabControl;
    TabItem4: TTabItem;
    TabItem5: TTabItem;
    MemoBudgetLvlName1: TMemo;
    Layout7: TLayout;
    GridPanelLayoutOS: TGridPanelLayout;
    LabelTypeRasch: TLabel;
    GridPanelLayoutOS1: TGridPanelLayout;
    FloatAnimation3: TFloatAnimation;
    LabelFreeIn: TLabel;
    Panel1: TPanel;
    LabelKPS1: TLabel;
    LabelSchet1: TLabel;
    LabelKEK1: TLabel;
    Panel2: TPanel;
    LabelFreeOut: TLabel;
    GridPanelLayoutOS2: TGridPanelLayout;
    LabelKPS2: TLabel;
    LabelSchet2: TLabel;
    LabelKEK2: TLabel;
    VertScrollBoxRosstat: TVertScrollBox;
    Line3: TLine;
    Line4: TLine;
    Line5: TLine;
    Line6: TLine;
    Line2: TLine;
    Line7: TLine;
    Line8: TLine;
    Line9: TLine;
    Line11: TLine;
    Line12: TLine;
    Line13: TLine;
    Line14: TLine;
    Line15: TLine;
    Line16: TLine;
    PanelBudgetLvl: TPanel;
    PanelBudget: TPanel;
    LabelBudget: TLabel;
    MemoBudgetName1: TMemo;
    PanelKbk: TPanel;
    LabelKbk: TLabel;
    MemoKbkName1: TMemo;
    EditBudgetLvlCode1: TEdit;
    EditBudgetCode1: TEdit;
    EditKbkCode1: TEdit;
    Line17: TLine;
    Line18: TLine;
    ImageListStatus: TImageList;
    EditINN1: TEdit;
    LabelINN1: TLabel;
    EditINN2: TEdit;
    Label1: TLabel;
    PopupBoxINN1: TPopupBox;
    PopupBoxINN2: TPopupBox;
    ButtonAutodetectSettings: TButton;
    PanelOkopf: TPanel;
    LabelOkopf: TLabel;
    MemoOkopfName: TMemo;
    EditOkopfCode: TEdit;
    ShadowEffect1: TShadowEffect;
    ShadowEffect2: TShadowEffect;
    ShadowEffect4: TShadowEffect;
    ShadowEffect5: TShadowEffect;
    ShadowEffect6: TShadowEffect;
    ShadowEffect3: TShadowEffect;
    LabelOrgCount1: TLabel;
    LabelOrgCount2: TLabel;
    PanelOkopf2: TPanel;
    LabelOkopf2: TLabel;
    MemoOkopfName2: TMemo;
    EditOkopfCode2: TEdit;
    PanelBudgetLvl2: TPanel;
    LabelBudgetLvl2: TLabel;
    MemoBudgetLvlName2: TMemo;
    EditBudgetLvlCode2: TEdit;
    PanelBudget2: TPanel;
    LabelBudget2: TLabel;
    MemoBudgetName2: TMemo;
    EditBudgetCode2: TEdit;
    PanelKbk2: TPanel;
    LabelKbk2: TLabel;
    MemoKbkName2: TMemo;
    EditKbkCode2: TEdit;
    VertScrollBoxRight: TVertScrollBox;
    LabelKPSOS1: TLabel;
    RectangleKPSOS1: TRectangle;
    GlyphStatus1: TGlyph;
    Layout1: TLayout;
    AniIndicator2: TAniIndicator;
    GlyphStatus2: TGlyph;
    LabelStatus2: TLabel;
    ListBoxOrg2: TListBox;
    SearchBox2: TSearchBox;
    FloatAnimation2: TFloatAnimation;
    ListBoxOrg1: TListBox;
    SearchBox1: TSearchBox;
    FloatAnimation1: TFloatAnimation;
    LabelSchetOS1: TLabel;
    LabelKEKOS1: TLabel;
    LabelKPSOS2: TLabel;
    LabelSchetOS2: TLabel;
    LabelKEKOS2: TLabel;
    LayoutMenu: TLayout;
    SpeedButtonUpdate: TSpeedButton;
    Line20: TLine;
    SpeedButtonSettings: TSpeedButton;
    RectangleMenuBG: TRectangle;
    ButtonKontrSettings: TButton;
    ShadowEffect7: TShadowEffect;
    ButtonCalcInfo: TButton;
    ShadowEffect8: TShadowEffect;
    LabelKontrType: TLabel;
    TabControlTransfer: TTabControl;
    TabItemOS: TTabItem;
    TabItemMZ: TTabItem;
    TabItemArenda: TTabItem;
    GridPanelLayoutMZ: TGridPanelLayout;
    GridPanelLayoutMZ1: TGridPanelLayout;
    Label4: TLabel;
    Line21: TLine;
    Label5: TLabel;
    Line22: TLine;
    Label6: TLabel;
    Line23: TLine;
    Line24: TLine;
    LabelKPSMZ1: TLabel;
    LabelSchetMZ1: TLabel;
    LabelKEKMZ1: TLabel;
    Line30: TLine;
    Panel4: TPanel;
    LabelFreeOut2: TLabel;
    GridPanelLayoutMZ2: TGridPanelLayout;
    Label17: TLabel;
    Line31: TLine;
    Label18: TLabel;
    Line32: TLine;
    Label19: TLabel;
    Line33: TLine;
    LabelKPSMZ2: TLabel;
    LabelSchetMZ2: TLabel;
    LabelKEKMZ2: TLabel;
    LabelFreeIn2: TLabel;
    GridPanelLayoutArenda: TGridPanelLayout;
    GridPanelLayoutArenda1: TGridPanelLayout;
    Label2: TLabel;
    Line10: TLine;
    Label3: TLabel;
    Line19: TLine;
    Label7: TLabel;
    Line25: TLine;
    Line26: TLine;
    Line27: TLine;
    Rectangle2: TRectangle;
    LabelKPSArenda: TLabel;
    Line28: TLine;
    LabelSchetArenda: TLabel;
    Line29: TLine;
    Line34: TLine;
    LabelKEKArenda: TLabel;
    Panel3: TPanel;
    LabelFreeArenda: TLabel;
    LabelError1: TLabel;
    SpeedButtonHistory: TSpeedButton;
    EllipsesEditButton1: TEllipsesEditButton;
    EllipsesEditButton2: TEllipsesEditButton;
    LayoutUpdateNotif: TLayout;
    LabelUpdateNotif: TLabel;
    ButtonUpdateStart: TButton;
    ButtonUpdateHoldOver: TButton;
    RectangleUpdateNotif: TRectangle;
    LayoutUpdateNotifCtrl: TLayout;
    TimerMessage: TTimer;
    ShadowEffect9: TShadowEffect;
    ShadowEffect10: TShadowEffect;
    ShadowEffect11: TShadowEffect;
    VertScrollBoxLeft2: TVertScrollBox;
    PanelKpp: TPanel;
    LabelKpp1: TLabel;
    EditKpp1: TEdit;
    PanelReestrCode1: TPanel;
    LabelReestrCode1: TLabel;
    EditReestrCode1: TEdit;
    PanelRosstat3: TPanel;
    LabelOkved: TLabel;
    PanelOktmo1: TPanel;
    LabelOktmo1: TLabel;
    MemoOktmoName1: TMemo;
    EditOktmoCode1: TEdit;
    PanelAddress1: TPanel;
    LabelAddress1: TLabel;
    MemoAddress1: TMemo;
    EditRegionCode1: TEdit;
    StringGridOkved: TStringGrid;
    PanelRosstat2: TPanel;
    LabelOkpo: TLabel;
    EditOkpoCode: TEdit;
    StringColumnOkvedCode: TStringColumn;
    StringColumnOkvedName: TStringColumn;
    PanelRosstat1: TPanel;
    ButtonOpenRosstat: TButton;
    Panel11: TPanel;
    ColorAnimation1: TColorAnimation;
    RectangleKPSOS2: TRectangle;
    ColorAnimation2: TColorAnimation;
    ClearEditButton1: TClearEditButton;
    ClearEditButton2: TClearEditButton;
    VertScrollBox1: TVertScrollBox;
    PanelKpp2: TPanel;
    LabelKpp2: TLabel;
    EditKpp2: TEdit;
    PanelReestrCode2: TPanel;
    LabelReestrCode2: TLabel;
    EditReestrCode2: TEdit;
    PanelOktmo2: TPanel;
    LabelOktmo2: TLabel;
    MemoOktmoName2: TMemo;
    EditOktmoCode2: TEdit;
    PanelAddress2: TPanel;
    LabelAddress2: TLabel;
    MemoAddress2: TMemo;
    EditRegionCode2: TEdit;
    PanelFsgs: TPanel;
    LabelFsgs: TLabel;
    MemoFsgs: TMemo;
    EditFsgs: TEdit;
    NetHTTPClientChecko1: TNetHTTPClient;
    PanelOgrn1: TPanel;
    LabelOgrn1: TLabel;
    EditOgrn1: TEdit;
    PanelOgrn2: TPanel;
    LabelOgrn2: TLabel;
    EditOgrn2: TEdit;
    NetHTTPClientChecko2: TNetHTTPClient;
    NetHTTPClientCheckoPage1: TNetHTTPClient;
    NetHTTPClientCheckoPage2: TNetHTTPClient;
    SpeedButtonUpdate1: TSpeedButton;
    SpeedButtonUpdate2: TSpeedButton;
    NetHTTPClientCheckUpdate: TNetHTTPClient;
    procedure EditINNChange(Sender: TObject);
    procedure NetHTTPClientReestr1RequestCompleted(const Sender: TObject;
      const AResponse: IHTTPResponse);
    procedure ButtonSwapClick(Sender: TObject);
    procedure PopupBoxINNMouseWheel(Sender: TObject; Shift: TShiftState;
      WheelDelta: Integer; var Handled: Boolean);
    procedure MenuItemParserClick(Sender: TObject);
    procedure NetHTTPClientReestr2RequestCompleted(const Sender: TObject;
      const AResponse: IHTTPResponse);
    procedure ListBoxOrgChange(Sender: TObject);
    procedure PopupBoxINNClick(Sender: TObject);
    procedure EllipsesEditButtonClick(Sender: TObject);
    procedure ListBoxOrgDblClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure SwitchHeadOrgClick(Sender: TObject);
    procedure EditINNChangeTracking(Sender: TObject);
    procedure SpeedButtonSettingsClick(Sender: TObject);
    procedure ButtonAutodetectSettingsClick(Sender: TObject);
    procedure ButtonKontrSettingsClick(Sender: TObject);
    procedure TimerMessageTimer(Sender: TObject);
    procedure ButtonUpdateHoldOverClick(Sender: TObject);
    procedure RectangleKPSClick(Sender: TObject);
    procedure RectangleKPSOS2Click(Sender: TObject);
    procedure NetHTTPClientReestr1RequestException(const Sender: TObject;
      const AError: Exception);
    procedure NetHTTPClientReestr2RequestException(const Sender: TObject;
      const AError: Exception);
    procedure FormResize(Sender: TObject);
    procedure StringGridOkvedDrawColumnCell(Sender: TObject;
      const Canvas: TCanvas; const Column: TColumn; const Bounds: TRectF;
      const Row: Integer; const Value: TValue; const State: TGridDrawStates);
    procedure SpeedButtonHistoryClick(Sender: TObject);
    procedure NetHTTPClientChecko1RequestCompleted(const Sender: TObject;
      const AResponse: IHTTPResponse);
    procedure NetHTTPClientCheckoPage1RequestCompleted(const Sender: TObject;
      const AResponse: IHTTPResponse);
    procedure SpeedButtonUpdateClick(Sender: TObject);
    procedure NetHTTPClientChecko2RequestCompleted(const Sender: TObject;
      const AResponse: IHTTPResponse);
    procedure NetHTTPClientCheckoPage2RequestCompleted(const Sender: TObject;
      const AResponse: IHTTPResponse);
    procedure ButtonCalcInfoClick(Sender: TObject);
    procedure NetHTTPClientCheckUpdateRequestCompleted(const Sender: TObject;
      const AResponse: IHTTPResponse);
  private
    { Private declarations }
    LeftINNObjects, RightINNObjects: TList<TControl>;
    procedure CheckUpdates();
    procedure ClearAnalytic();
    procedure GetOrgs(Sender: TObject);
    procedure ClearOrgFields(Sender: TObject);
    procedure FillOrgFields(Sender: TObject; RecordNum, FullName, Kpp, Ogrn, ReestrCode, Okpo, StatusCode, Address,
  OktmoCode, OkopfCode, BudgetLvlCode, BudgetCode, KbkCode, RegionCode: String);
    //function GetOkopfName(OkopfCode: String): String;
    procedure SetStatusCode(statusCode: String; LabelStatus: TLabel; GlyphStatus: TGlyph);

    procedure AddCheckoDataToDM(HTMLBody: String);

    procedure DetermineOrgs();
    function IsValidOrg(OkopfCode: String; var OrgType: String): Boolean;
    Function GetAgency(ParentNode: IXMLNode): IXMLNode;
    function GetAccount(ParentNode: IXMLNode; var counterpartyType: String): IXMLNode;
    function GetPropDictValue(MainNode: IXMLNode; DictName: String; id: String): String;
    procedure SetTransfer(MainNode, FromNode: IXMLNode; AgencyID: Integer);
    procedure FillAnalytic(labelKPS, labelSchet, labelKEK: TLabel; kps, schet, kek: String);

    function GetJsonText(Path: String): String;
    function CountChar(Str: String; ch: Char): Integer;

    procedure SendCheckoGetHref(EditInn: TObject);
    procedure SendCheckoGetPage(Href: String; EditInn: TObject);
    function GetCheckoOkved(Href: String): TList<TStringList>;
  public
    { Public declarations }
    procedure SendAsyncGet(Inn: String; Sender: TObject);
    procedure AddReestrDataToDM(JSONData: TJSONObject; IndexStr: String);
    procedure Transfer();
  end;

var
  Form1: TForm1;
implementation

{$R *.fmx}

uses UnitParser, DM, UnitOrgs, UnitSettings, UnitAutodetectData,
  UnitCounterpartySettings, UnitKPSReceive, UnitHistory, UnitSchema;

procedure TForm1.FormCreate(Sender: TObject);
begin
  Caption := Caption + ' ' + CurrentVersion;
  leftINNObjects := TList<TControl>.Create;
  leftINNObjects.Add(MemoFullName1);
  leftINNObjects.Add(MemoBudgetLvlName1);
  leftINNObjects.Add(EditBudgetLvlCode1);
  leftINNObjects.Add(MemoBudgetName1);
  leftINNObjects.Add(EditBudgetCode1);
  leftINNObjects.Add(MemoKbkName1);
  leftINNObjects.Add(EditKbkCode1);
  leftINNObjects.Add(MemoOkopfName);
  leftINNObjects.Add(EditOkopfCode);
  leftINNObjects.Add(EditKpp1);
  leftINNObjects.Add(EditOgrn1);
  leftINNObjects.Add(EditReestrCode1);
  leftINNObjects.Add(MemoOktmoName1);
  leftINNObjects.Add(EditOktmoCode1);
  leftINNObjects.Add(MemoAddress1);
  leftINNObjects.Add(EditRegionCode1);
  leftINNObjects.Add(EditOkpoCode);
  leftINNObjects.Add(EditFsgs);
  leftINNObjects.Add(MemoFsgs);

  rightINNObjects := TList<TControl>.Create;
  rightINNObjects.Add(MemoFullName2);
  rightINNObjects.Add(MemoBudgetLvlName2);
  rightINNObjects.Add(EditBudgetLvlCode2);
  rightINNObjects.Add(MemoBudgetName2);
  rightINNObjects.Add(EditBudgetCode2);
  rightINNObjects.Add(MemoKbkName2);
  rightINNObjects.Add(EditKbkCode2);
  rightINNObjects.Add(MemoOkopfName2);
  rightINNObjects.Add(EditOkopfCode2);
  rightINNObjects.Add(EditKpp2);
  rightINNObjects.Add(EditOgrn2);
  rightINNObjects.Add(EditReestrCode2);
  rightINNObjects.Add(MemoOktmoName2);
  rightINNObjects.Add(EditOktmoCode2);
  rightINNObjects.Add(MemoAddress2);
  rightINNObjects.Add(EditRegionCode2);

  if not Assigned(FormCounterpartySettings) then Application.CreateForm(TFormCounterpartySettings, FormCounterpartySettings);
  if not Assigned(FormAutodetectData) then Application.CreateForm(TFormAutodetectData, FormAutodetectData);

  CheckUpdates();
end;

// Проверка обновления на github
procedure TForm1.CheckUpdates();
var MyThread: TMyThread;
    ReposURL: string;
begin
  MyThread := TMyThread.Create(True);
  MyThread.FreeOnTerminate := True;
  ReposURL := 'https://api.github.com/repos/virise-cloud/Analytic/releases/latest';

  MyThread.CreateAnonymousThread(procedure begin
    NetHTTPClientCheckUpdate.Get(ReposURL);
  end).Start;
end;

// При получении ответа от github
procedure TForm1.NetHTTPClientCheckUpdateRequestCompleted(const Sender: TObject;
  const AResponse: IHTTPResponse);
var LatestVersion, DownloadUrl: string;
    JSONObject: TJSONObject;
    JSONArray: TJSONArray;
begin
  JsonObject := TJsonObject.Create;
  try
    JsonObject.Parse(TEncoding.UTF8.getBytes(AResponse.ContentAsString(TEncoding.UTF8)), 0);
    JsonObject.TryGetValue('tag_name', LatestVersion);
    JsonObject.TryGetValue('assets[1].browser_download_url', DownloadUrl);
    if CompareText(LatestVersion, CurrentVersion) > 0 then begin
      if MessageDlg('Доступна новая версия '+LatestVersion+'. Скачать новую версию?', mtConfirmation, [mbYes, mbNo], 0) = mrYes then begin
        ShellExecute(0,'open',PChar(DownloadUrl),nil,nil,0);
      end;
    end;
  finally
    JsonObject.Free;
    NetHTTPClientCheckUpdate.Free;
  end;
end;

// При изменении размера окна
procedure TForm1.FormResize(Sender: TObject);
begin
  StringColumnOkvedName.Width := StringGridOkved.Width - StringColumnOkvedCode.Width - 30;
end;

// Поменять учреждения местами
procedure TForm1.ButtonSwapClick(Sender: TObject);
var inn1, inn2: String;
begin
  inn1 := EditINN1.Text;
  inn2 := EditINN2.Text;
  EditINN2.Text := '';
  EditINN1.Text := inn2;
  EditINN2.Text := inn1;
end;

// Обновление данных организации
procedure TForm1.SpeedButtonUpdateClick(Sender: TObject);
var innText: String;
begin
  if ((Sender as TSpeedButton).Name = 'SpeedButtonUpdate1') and (Length(Trim(EditInn1.Text)) = 10) then begin
    innText := Trim(EditInn1.Text);
    clearOrgFields(EditInn1);
    clearAnalytic;
    sendAsyncGet(innText, EditInn1);
  end;
  if ((Sender as TSpeedButton).Name = 'SpeedButtonUpdate2') and (Length(Trim(EditInn2.Text)) = 10) then begin
    innText := Trim(EditInn2.Text);
    clearOrgFields(EditInn2);
    clearAnalytic;
    sendAsyncGet(innText, EditInn2);
  end;
end;

// --------------------------- ПОЛУЧЕНИЕ ОРГАНИЗАЦИИ -----------------------------------------------
// При изменении поля ИНН (после нажатия на Enter)
procedure TForm1.EditINNChange(Sender: TObject);
begin
  // Pass
end;

// При изменении поля ИНН (мгновенное срабатывание)
procedure TForm1.EditINNChangeTracking(Sender: TObject);
begin
  StringColumnOkvedName.Width := StringGridOkved.Width - StringColumnOkvedCode.Width - 30;
  clearOrgFields(Sender);
  clearAnalytic;
  var InnEdit := (Sender as TEdit).Text;
  if (Length(Trim(InnEdit)) = 10) then
    GetOrgs(Sender);
  if Length(Trim(InnEdit)) = 12 then
    DetermineOrgs();
end;

// Очистка данных об организации
procedure TForm1.clearOrgFields(Sender: TObject);
begin
  var innText := Trim((Sender as TEdit).Text);
  if (Sender as TEdit).Name = 'EditINN1' then begin
    for var fields in leftINNObjects do begin
      if fields is TMemo then
        (fields as TMemo).Lines.Clear
      else if fields is TEdit then
        (fields as TEdit).Text := '';
    end;
    LabelStatus1.Visible := False;
    GlyphStatus1.Opacity := 0;
    LabelOrgCount1.Text := '0 / 0';
    LabelOrgCount1.Visible := false;
    ListBoxOrg1.Height := 0;
    ListBoxOrg1.Clear;
    LabelError1.Visible := False;
    StringGridOkved.RowCount := 0;
  end else begin
    for var fields in rightINNObjects do begin
      if fields is TMemo then
        (fields as TMemo).Lines.Clear
      else if fields is TEdit then
        (fields as TEdit).Text := '';
    end;
    LabelStatus2.Visible := False;
    GlyphStatus2.Opacity := 0;
    LabelOrgCount2.Text := '0 / 0';
    LabelOrgCount2.Visible := false;
    ListBoxOrg2.Height := 0;
    ListBoxOrg2.Clear;
  end;
end;

// Получение организации по ИНН (из БД или обращением к сайту)
procedure TForm1.GetOrgs(Sender: TObject);
var orgQuery: TFDQuery;
    innText: String;
    Item: TListBoxItem;
begin
  innText := Trim((Sender as TEdit).Text);
  orgQuery := DM1.getRecordByInn(innText);
  try
    if orgQuery.RecordCount = 0 then begin
      sendAsyncGet(innText, Sender);
      Exit;
    end;
    while not orgQuery.Eof do begin
      if (Sender as TEdit).Name = 'EditINN1' then Item := TListBoxItem.Create(ListBoxOrg1)
      else Item := TListBoxItem.Create(ListBoxOrg2);

      Item.Text := IfThen(orgQuery.FieldByName('ShortName').AsString <> '', orgQuery.FieldByName('ShortName').AsString, orgQuery.FieldByName('fullName').AsString);
      Item.ItemData.Detail := DM1.GetOkopfName(orgQuery.FieldByName('OkopfCode').AsString);
      Item.TagString := orgQuery.FieldByName('RecordNum').AsString;
      var ItemHeight := Length(Item.Text) div 30;
      Item.Height := 37 + (15 * ItemHeight);

      if (Sender as TEdit).Name = 'EditINN1' then ListBoxOrg1.AddObject(Item)
      else ListBoxOrg2.AddObject(Item);

      orgQuery.Next;
    end;

    if (Sender as TEdit).Name = 'EditINN1' then begin
      LabelOrgCount1.Text := '1 / ' + IntToStr(orgQuery.RecordCount);
      LabelOrgCount1.Visible := True;
      ListBoxOrg1.ItemIndex := 0; // Вызов заполнения данных по организации
      ListBoxOrg1.ListItems[0].ItemData.Accessory := TListBoxItemData.TAccessory(3);
    end else begin
      LabelOrgCount2.Text := '1 / ' + IntToStr(orgQuery.RecordCount);
      LabelOrgCount2.Visible := True;
      ListBoxOrg2.ItemIndex := 0; // Вызов заполнения данных по организации
      ListBoxOrg2.ListItems[0].ItemData.Accessory := TListBoxItemData.TAccessory(3);
    end;
    DetermineOrgs();
  finally
    orgQuery.Close;
    DM1.FDConnection.Close;
  end;
end;

// Получение названия ОКОПФ по его коду
{function TForm1.GetOkopfName(OkopfCode: String): String;
var RootObj: TJSONObject;
    OkopfArray: TJSONArray;
    OkopfName: String;
begin
  try
    RootObj := TJSONObject.ParseJSONValue(GetJSONText('Data/okopf.json')) as TJSONObject;
    if Assigned(RootObj) then
      for var Elem in RootObj do begin
        OkopfArray := Elem.JsonValue as TJSONArray;
        for var i := 0 to OkopfArray.Count-1 do
          if OkopfArray.Items[i].Value = OkopfCode then begin
            OkopfName := Elem.JSONString.Value;
            break;
          end;
      end;
    if OkopfName <> '' then
      Result := OkopfName
    else Result := 'Не определено';
  finally
    RootObj.Free;
  end;
end;  }

// Заполнение полей с данными организации
procedure TForm1.fillOrgFields(Sender: TObject; RecordNum, FullName, Kpp, Ogrn, ReestrCode, Okpo, StatusCode, Address,
  OktmoCode, OkopfCode, BudgetLvlCode, BudgetCode, KbkCode, RegionCode: String);
var FieldFullName, FieldOkopfName, FieldBudgetLvlName, FieldBudgetName, FieldKbkName, FieldOktmoName, FieldAddress: TMemo;
    FieldOkopfCode, FieldBudgetLvlCode, FieldBudgetCode, FieldKbkCode, FieldKpp, FieldOgrn, FieldReestrCode, FieldOktmoCode,
    FieldRegionCode: TEdit;
    LabelStatus: TLabel;
    GlyphStatus: TGlyph;
begin
  if (Sender as TEdit).Name = 'EditINN1' then begin
    FieldFullName := MemoFullName1;
    FieldOkopfName := MemoOkopfName;
    FieldOkopfCode := EditOkopfCode;
    FieldBudgetLvlName := MemoBudgetLvlName1;
    FieldBudgetLvlCode := EditBudgetLvlCode1;
    FieldBudgetName := MemoBudgetName1;
    FieldBudgetCode := EditBudgetCode1;
    FieldKbkName := MemoKbkName1;
    FieldKbkCode := EditKbkCode1;
    FieldKpp := EditKpp1;
    FieldOgrn := EditOgrn1;
    FieldReestrCode := EditReestrCode1;
    FieldOktmoName := MemoOktmoName1;
    FieldOktmoCode := EditOktmoCode1;
    FieldAddress := MemoAddress1;
    FieldRegionCode := EditRegionCode1;
    LabelStatus := LabelStatus1;
    GlyphStatus := GlyphStatus1;
    EditOkpoCode.Text := Okpo;
    var OkvedList := DM1.GetOkved(RecordNum);
    StringGridOkved.RowCount := OkvedList.Count;
    for var i := 0 to OkvedList.Count-1 do begin
      StringGridOkved.Cells[0, i] := OkvedList[i];
      StringGridOkved.Cells[1, i] := DM1.GetValueByCode('Okved', OkvedList[i]);
    end;
    var FsgsCode := DM1.GetFsgs(RegionCode);
    EditFsgs.Text := FsgsCode[0];
    MemoFsgs.Text := FsgsCode[1];
  end else begin
    FieldFullName := MemoFullName2;
    FieldOkopfName := MemoOkopfName2;
    FieldOkopfCode := EditOkopfCode2;
    FieldBudgetLvlName := MemoBudgetLvlName2;
    FieldBudgetLvlCode := EditBudgetLvlCode2;
    FieldBudgetName := MemoBudgetName2;
    FieldBudgetCode := EditBudgetCode2;
    FieldKbkName := MemoKbkName2;
    FieldKbkCode := EditKbkCode2;
    FieldKpp := EditKpp2;
    FieldOgrn := EditOgrn2;
    FieldReestrCode := EditReestrCode2;
    FieldOktmoName := MemoOktmoName2;
    FieldOktmoCode := EditOktmoCode2;
    FieldAddress := MemoAddress2;
    FieldRegionCode := EditRegionCode2;
    LabelStatus := LabelStatus2;
    GlyphStatus := GlyphStatus2;
  end;

  FieldFullName.Text := FullName;
  FieldOkopfName.Text := DM1.GetValueByCode('Okopf', OkopfCode);
  FieldOkopfCode.Text := OkopfCode;
  FieldBudgetLvlName.Text := DM1.GetValueByCode('BudgetLvl', BudgetLvlCode);
  FieldBudgetLvlCode.Text := BudgetLvlCode;
  FieldBudgetName.Text := DM1.GetValueByCode('Budget', BudgetCode);
  FieldBudgetCode.Text := BudgetCode;
  FieldKbkName.Text := DM1.GetValueByCode('Kbk', KbkCode);
  FieldKbkCode.Text := KbkCode;
  FieldKpp.Text := Kpp;
  FieldOgrn.Text := Ogrn;
  FieldReestrCode.Text := ReestrCode;
  FieldOktmoName.Text := DM1.GetValueByCode('Oktmo', OktmoCode);
  FieldOktmoCode.Text := OktmoCode;
  FieldAddress.Text := Address;
  FieldRegionCode.Text := RegionCode;

  LabelStatus.Visible := True;
  GlyphStatus.Opacity := 1;
  setStatusCode(statusCode, LabelStatus, GlyphStatus);
end;

// Установка статуса организации
procedure TForm1.setStatusCode(statusCode: String; LabelStatus: TLabel; GlyphStatus: TGlyph);
begin
  case StrToInt(statusCode) of
    1: begin
        LabelStatus.Text := 'Действующая';
        GlyphStatus.ImageIndex := 0;
       end;
    2: begin
        LabelStatus.Text := 'Недействующая';
        GlyphStatus.ImageIndex := 1;
       end;
    4: begin
        LabelStatus.Text := 'Специальные указания';
        GlyphStatus.ImageIndex := 2;
       end;
    5: begin
        LabelStatus.Text := 'Получено с Чекко';
        GlyphStatus.ImageIndex := 3;
       end;  
       else
        LabelStatus.Text := 'Неизвестно';
        GlyphStatus.Opacity := 0;
  end;
end;

// Раскрытие списка филиалов
procedure TForm1.PopupBoxINNClick(Sender: TObject);
const
  CollapsedHeight = 0;
var
  Anim: TFloatAnimation;
  ExpandedHeight: Real;
begin
//  var myHTTP := TNetHTTPClient.Create(self);
//  var response := myHTTP.Get('https://checko.ru/search/tips?query=7736050003');
//  showMessage(response.ContentAsString(TEncoding.UTF8));
  if (Sender as TPopupBox).Name = 'PopupBoxINN1' then begin
    if ListBoxOrg1.Items.Count > 0 then begin
      ExpandedHeight := 0;
      ExpandedHeight := ExpandedHeight + SearchBox1.Height;
      for var i := 0 to ListBoxOrg1.Count-1 do begin
        ExpandedHeight := ExpandedHeight + ListBoxOrg1.ListItems[i].Height;
        if ExpandedHeight >= 426 then break;
      end;

      FloatAnimation1.StartValue := ListBoxOrg1.Height;
      if ListBoxOrg1.Height > CollapsedHeight then begin
        FloatAnimation1.StopValue := CollapsedHeight;
      end
      else begin
        FloatAnimation1.StopValue := ExpandedHeight;
      end;
      FloatAnimation1.Start;
    end;
  end else begin
    if ListBoxOrg2.Items.Count > 0 then begin
      ExpandedHeight := 0;
      ExpandedHeight := ExpandedHeight + SearchBox2.Height;
      for var i := 0 to ListBoxOrg2.Count-1 do begin
        ExpandedHeight := ExpandedHeight + ListBoxOrg2.ListItems[i].Height;
        if ExpandedHeight >= 426 then break;
      end;

      FloatAnimation2.StartValue := ListBoxOrg2.Height;
      if ListBoxOrg2.Height > CollapsedHeight then begin
        FloatAnimation2.StopValue := CollapsedHeight;
      end
      else begin
        FloatAnimation2.StopValue := ExpandedHeight;
      end;
      FloatAnimation2.Start;
    end;
  end;
end;

// Вращение списка организаций колесом мыши
procedure TForm1.PopupBoxINNMouseWheel(Sender: TObject; Shift: TShiftState;
  WheelDelta: Integer; var Handled: Boolean);
begin
  if (Sender as TPopupBox).Name = 'PopupBoxINN1' then begin
    if (WheelDelta > 0) and (ListBoxOrg1.ItemIndex > 0) then
      ListBoxOrg1.ItemIndex := ListBoxOrg1.ItemIndex - 1;
    if (WheelDelta < 0) and (ListBoxOrg1.ItemIndex+1 <= ListBoxOrg1.Items.Count-1) then
      ListBoxOrg1.ItemIndex := ListBoxOrg1.ItemIndex + 1;
  end else begin
    if (WheelDelta > 0) and (ListBoxOrg2.ItemIndex > 0) then
      ListBoxOrg2.ItemIndex := ListBoxOrg2.ItemIndex - 1;
    if (WheelDelta < 0) and (ListBoxOrg2.ItemIndex+1 <= ListBoxOrg2.Items.Count-1) then
      ListBoxOrg2.ItemIndex := ListBoxOrg2.ItemIndex + 1;
  end;
end;

// Выбор организации из списка
procedure TForm1.ListBoxOrgChange(Sender: TObject);
var orgQuery: TFDQuery;
    SelectedEdit: TEdit;
    SelectedLabelOrgCount: TLabel;
    SelectedListBox: TListBox;
begin
  if ((Sender as TListBoxItem).GetParentComponent as TListBox).ItemIndex < 0 then Exit;

  orgQuery := DM1.getRecordByRecordNum(((Sender as TListBoxItem).GetParentComponent as TListBox).ListItems[((Sender as TListBoxItem).GetParentComponent as TListBox).ItemIndex].TagString);
  try
    if (Sender as TListBoxItem).GetParentComponent.Name = 'ListBoxOrg1' then begin
      SelectedEdit := EditINN1;
      SelectedLabelOrgCount := LabelOrgCount1;
      SelectedListBox := ListBoxOrg1;
    end else begin
      SelectedEdit := EditINN2;
      SelectedLabelOrgCount := LabelOrgCount2;
      SelectedListBox := ListBoxOrg2;
    end;
    FillOrgFields(SelectedEdit, orgQuery.FieldByName('RecordNum').AsString,
      orgQuery.FieldByName('FullName').AsString,
      orgQuery.FieldByName('Kpp').AsString,
      orgQuery.FieldByName('Ogrn').AsString,
      orgQuery.FieldByName('ReestrCode').AsString,
      orgQuery.FieldByName('Okpo').AsString,
      orgQuery.FieldByName('StatusCode').AsString,
      orgQuery.FieldByName('Address').AsString,
      orgQuery.FieldByName('OktmoCode').AsString,
      orgQuery.FieldByName('OkopfCode').AsString,
      orgQuery.FieldByName('BudgetLvlCode').AsString,
      orgQuery.FieldByName('BudgetCode').AsString,
      orgQuery.FieldByName('KbkCode').AsString,
      orgQuery.FieldByName('RegionCode').AsString);
    SelectedLabelOrgCount.Text := IntToStr(SelectedListBox.ItemIndex+1) + ' / ' + IntToStr(SelectedListBox.Count);
  finally
    orgQuery.Free;
    DM1.FDConnection.Close;
  end;

  for var i := 0 to ((Sender as TListBoxItem).GetParentComponent as TListBox).Items.Count-1 do
    ((Sender as TListBoxItem).GetParentComponent as TListBox).ListItems[i].ItemData.Accessory := TListBoxItemData.TAccessory(0);
  ((Sender as TListBoxItem).GetParentComponent as TListBox).ListItems[((Sender as TListBoxItem).GetParentComponent as TListBox).ItemIndex].ItemData.Accessory := TListBoxItemData.TAccessory(3);
end;

// Двойной клик по организации в списке, закрытие списка организаций
procedure TForm1.ListBoxOrgDblClick(Sender: TObject);
begin
  if (Sender as TListBox).Name = 'ListBoxOrg1' then PopupBoxINNClick(PopupBoxINN1)
  else PopupBoxINNClick(PopupBoxINN2);
end;

// Настройка контрагента
procedure TForm1.ButtonKontrSettingsClick(Sender: TObject);
begin
  FormCounterpartySettings.showModal();
end;

// Изменение данных о контрагенте (головное / филиал, нерезидент)
procedure TForm1.SwitchHeadOrgClick(Sender: TObject);
begin
  //clearAnalytic;
  //transfer;
end;

// --------------------------- ОБРАЩЕНИЕ К САЙТУ РЕЕСТРА -----------------------
// Отправка запроса на сайт реестра
procedure TForm1.sendAsyncGet(inn: String; Sender: TObject);
var
  MyThread: TMyThread;
begin
  EditINN1.Enabled := False;
  EditINN2.Enabled := False;
  PopupBoxINN1.Enabled := False;
  PopupBoxINN2.Enabled := False;
  
  MyThread := TMyThread.Create(True);
  MyThread.FreeOnTerminate := True;
  MyThread.Queue(nil, procedure begin
    if (Sender as TEdit).Name = 'EditINN1' then begin
      AniIndicator1.Visible := True;
      AniIndicator1.enabled := True;
      LabelStatus1.Text := 'Поиск по базе реестра budget.gov.ru...';
      LabelStatus1.Visible := True;
    end else begin
      AniIndicator2.Visible := True;
      AniIndicator2.enabled := True;
      LabelStatus2.Text := 'Поиск по базе реестра budget.gov.ru...';
      LabelStatus2.Visible := True;
    end;
  end);

  MyThread.CreateAnonymousThread(procedure begin
    if (Sender as TEdit).Name = 'EditINN1' then begin
      NetHTTPClientReestr1.Get(Format('https://www.budget.gov.ru/epbs/registry/rubp/data?filtersearch=%s&pageSize=200', [(Sender as TEdit).Text]));
      MyThread.Queue(nil, procedure begin
        AniIndicator1.enabled := False;
        AniIndicator1.Visible := False;
    end);
    end
    else begin
      NetHTTPClientReestr2.Get(Format('https://www.budget.gov.ru/epbs/registry/rubp/data?filtersearch=%s&pageSize=200', [(Sender as TEdit).Text]));
      MyThread.Queue(nil, procedure begin
        AniIndicator2.enabled := False;
        AniIndicator2.Visible := False;
    end);
    end;
  end).Start;
end;

// По окончанию запроса левого поля
procedure TForm1.NetHTTPClientReestr1RequestCompleted(const Sender: TObject;
  const AResponse: IHTTPResponse);
var JSONObject: TJSONObject;
    recordCount, pageCount: String;
begin
  JsonObject := TJsonObject.Create;
  try
    JsonObject.Parse(TEncoding.UTF8.getBytes(AResponse.ContentAsString(TEncoding.UTF8)), 0);
    JsonObject.TryGetValue('pageCount', pageCount);
    if StrToInt(pageCount) <= 0 then begin
      //LabelStatus1.Text := 'Нет данных с реестра. Учреждение не найдено или происходит обновление сайта реестра.';
      LabelStatus1.Text := 'Нет данных с реестра. Поиск в checko...';
      SendCheckoGetHref(EditInn1);
      //TimerMessage.Enabled := True;
    end
    else begin
      JsonObject.TryGetValue('recordCount', recordCount);
      //LabelStatus1.Text := 'Получение данных об учреждении...';

      for var i := 0 to StrToInt(recordCount)-1 do begin
         AddReestrDataToDM(JsonObject, intToStr(i));
      end;
      GetOrgs(EditINN1);
    end;
  finally
    JSONObject.Free;
    EditINN1.Enabled := True;
    EditINN2.Enabled := True;
    PopupBoxINN1.Enabled := True;
    PopupBoxINN2.Enabled := True;
  end;
end;

// При недоступности реестра
procedure TForm1.NetHTTPClientReestr1RequestException(const Sender: TObject;
  const AError: Exception);
begin
  showMessage(AError.Message);
  LabelStatus1.Text := 'Нет ответа от реестра.';
  TimerMessage.Enabled := True;
  EditINN1.Enabled := True;
  EditINN2.Enabled := True;
  PopupBoxINN1.Enabled := True;
  PopupBoxINN2.Enabled := True;
end;

// По окончанию запроса правого поля
procedure TForm1.NetHTTPClientReestr2RequestCompleted(const Sender: TObject;
  const AResponse: IHTTPResponse);
var JSONObject: TJSONObject;
    recordCount, pageCount, idForm: String;
begin
  JsonObject := TJsonObject.Create;
  try
    JsonObject.Parse(TEncoding.UTF8.getBytes(AResponse.ContentAsString(TEncoding.UTF8)), 0);
    JsonObject.TryGetValue('pageCount', pageCount);
    if StrToInt(pageCount) <= 0 then begin
      //LabelStatus2.Text := 'Нет данных с реестра. Учреждение не найдено или происходит обновление сайта реестра.';
      LabelStatus2.Text := 'Нет данных с реестра. Поиск в checko...';
      SendCheckoGetHref(EditInn2);
      //TimerMessage.Enabled := True;
    end
    else begin
      JsonObject.TryGetValue('recordCount', recordCount);
      //LabelStatus2.Text := 'Получение данных об учреждении...';

      for var i := 0 to StrToInt(recordCount)-1 do begin
        AddReestrDataToDM(JsonObject, intToStr(i));
      end;
      GetOrgs(EditINN2);
    end;
  finally
    JSONObject.Free;
    EditINN1.Enabled := True;
    EditINN2.Enabled := True;
    PopupBoxINN1.Enabled := True;
    PopupBoxINN2.Enabled := True;
  end;
end;

// При недоступности реестра
procedure TForm1.NetHTTPClientReestr2RequestException(const Sender: TObject;
  const AError: Exception);
begin
  LabelStatus2.Text := 'Нет ответа от реестра.';
  TimerMessage.Enabled := True;
  EditINN1.Enabled := True;
  EditINN2.Enabled := True;
  PopupBoxINN1.Enabled := True;
  PopupBoxINN2.Enabled := True;
end;

// Скрытие сообщения после неудачного запроса на сайт реестра
procedure TForm1.TimerMessageTimer(Sender: TObject);
begin
  if (LabelStatus1.Text = 'Нет данных с реестра. Учреждение не найдено или происходит обновление сайта реестра.') or
     (LabelStatus1.Text ='Нет ответа от реестра.') then begin
    LabelStatus1.Text := '';
    LabelStatus1.Visible := False;
  end
  else if (LabelStatus2.Text = 'Нет данных с реестра. Учреждение не найдено или происходит обновление сайта реестра.') or
          (LabelStatus1.Text ='Нет ответа от реестра.') then begin
    LabelStatus2.Text := '';
    LabelStatus2.Visible := False;
  end;
  TimerMessage.Enabled := False;
end;

// Отправка запроса на Чекко для получение страницы
procedure TForm1.SendCheckoGetHref(EditInn: TObject);
var MyThread2: TMyThread;
begin
  MyThread2 := TMyThread.Create(True);
  MyThread2.FreeOnTerminate := True;
  MyThread2.CreateAnonymousThread(procedure begin
    if (EditInn as TEdit).Name = 'EditINN1' then
      NetHTTPClientChecko1.Get(Format('https://checko.ru/search/tips?query=%s', [(EditInn as TEdit).Text]))
    else
      NetHTTPClientChecko2.Get(Format('https://checko.ru/search/tips?query=%s', [(EditInn as TEdit).Text]));
  end).Start;
end;

// Ответ в виде JSON с checko
procedure TForm1.NetHTTPClientChecko1RequestCompleted(const Sender: TObject;
  const AResponse: IHTTPResponse);
var JSONArray: TJSONArray;
    JSONObject: TJSONObject;
    Content, Href: string;
    Match: TMatch;
begin
  JSONArray := TJSONObject.ParseJSONValue(AResponse.ContentAsString(TEncoding.UTF8)) as TJSONArray;
  try
    if JSONArray.Count > 0 then begin
      JSONObject := JSONArray.Items[0] as TJSONObject;
      Content := JSONObject.GetValue<string>('content');
      Match := TRegEx.Match(Content, 'href="([^"]+)"');
      if Match.Success then begin
        Href := Match.Groups[1].Value;
        SendCheckoGetPage(Href, EditINN1);
      end;
    end;
  finally
    JSONArray.Free;
  end;
end;

procedure TForm1.NetHTTPClientChecko2RequestCompleted(const Sender: TObject;
  const AResponse: IHTTPResponse);
var JSONArray: TJSONArray;
    JSONObject: TJSONObject;
    Content, Href: string;
    Match: TMatch;
begin
  JSONArray := TJSONObject.ParseJSONValue(AResponse.ContentAsString(TEncoding.UTF8)) as TJSONArray;
  try
    if JSONArray.Count > 0 then begin
      JSONObject := JSONArray.Items[0] as TJSONObject;
      Content := JSONObject.GetValue<string>('content');
      Match := TRegEx.Match(Content, 'href="([^"]+)"');
      if Match.Success then begin
        Href := Match.Groups[1].Value;
        SendCheckoGetPage(Href, EditINN2);
      end;
    end;
  finally
    JSONArray.Free;
  end;
end;

// Отправка запроса на Чекко для получения учреждения
procedure TForm1.SendCheckoGetPage(Href: String; EditInn: TObject);
var FullHref: String;
    MyThread3: TMyThread;
begin
  FullHref := 'https://checko.ru'+Href;
  MyThread3 := TMyThread.Create(True);
  MyThread3.FreeOnTerminate := True;
  MyThread3.CreateAnonymousThread(procedure begin
    if (EditInn as TEdit).Name = 'EditINN1' then
      NetHTTPClientCheckoPage1.Get(FullHref)
    else
      NetHTTPClientCheckoPage2.Get(FullHref);
  end).Start;
end;

// Ответ от checko - html страница с данными учреждения
procedure TForm1.NetHTTPClientCheckoPage1RequestCompleted(const Sender: TObject;
  const AResponse: IHTTPResponse);
var HTMLResponse: String;
begin
  HTMLResponse := AResponse.ContentAsString(TEncoding.UTF8);
  HTMLResponse := Copy(HTMLResponse, Pos('<body', HTMLResponse), HTMLResponse.Length-Pos('<body', HTMLResponse)+1);
  AddCheckoDataToDM(HTMLResponse);
  GetOrgs(EditINN1);
end;

procedure TForm1.NetHTTPClientCheckoPage2RequestCompleted(const Sender: TObject;
  const AResponse: IHTTPResponse);
var HTMLResponse: String;
begin
  HTMLResponse := AResponse.ContentAsString(TEncoding.UTF8);
  HTMLResponse := Copy(HTMLResponse, Pos('<body', HTMLResponse), HTMLResponse.Length-Pos('<body', HTMLResponse)+1);
  AddCheckoDataToDM(HTMLResponse);
  GetOrgs(EditINN2);
end;

// Передача данных реестра в БД
procedure TForm1.AddReestrDataToDM(JSONData: TJSONObject; IndexStr: String);
  function GetJSONValue(fieldName: String):String;
  var FieldResult: String;
  begin
    JSONData.TryGetValue(FieldName, FieldResult);
    Result := FieldResult;
  end;
var Organization, Oktmo, Okopf, BudgetLvl, Budget, Kbk, Region: TStringList;
    Okved: TList<TStringList>;
    areaName, areaType, localType, localName, cityType, cityName, streetType, streetName, house, regionType, regionName: String;
    OkvedArray: TJSONArray;
    OkvedObj: TJSONObject;
    OkvedCode, OkvedName, OkvedKind: string;
begin
  Organization := TStringList.Create;
  Oktmo := TStringList.Create;
  Okopf := TStringList.Create;
  BudgetLvl := TStringList.Create;
  Budget := TStringList.Create;
  Kbk := TStringList.Create;
  Region := TStringList.Create;
  Okved := TList<TStringList>.Create;
  try
    Organization.Add(GetJSONValue(Format('data[%s].info.recordNum', [IndexStr])));
    Organization.Add(GetJSONValue(Format('data[%s].info.inn', [IndexStr])));
    Organization.Add(GetJSONValue(Format('data[%s].info.fullName', [IndexStr])));
    Organization.Add(GetJSONValue(Format('data[%s].info.shortName', [IndexStr])));
    Organization.Add(GetJSONValue(Format('data[%s].info.kpp', [IndexStr])));
    Organization.Add(GetJSONValue(Format('data[%s].info.ogrn', [IndexStr])));
    Organization.Add(GetJSONValue(Format('data[%s].info.code', [IndexStr])));
    Organization.Add(GetJSONValue(Format('data[%s].info.okpoCode', [IndexStr])));
    Organization.Add(GetJSONValue(Format('data[%s].info.statusCode', [IndexStr])));
    var Address := '';
    cityName := GetJSONValue(Format('data[%s].info.cityName', [IndexStr]));
    areaName := GetJSONValue(Format('data[%s].info.areaName', [IndexStr]));
    if areaName <> '' then begin
      areaType := GetJSONValue(Format('data[%s].info.areaType', [IndexStr]));
      localType := GetJSONValue(Format('data[%s].info.localType', [IndexStr]));
      localName := GetJSONValue(Format('data[%s].info.localName', [IndexStr]));
      Address :=  areaName + ' ' + areaType + ' ' + localType + ' ' + localName;
    end else if cityName <> '' then begin
      cityType := GetJSONValue(Format('data[%s].info.cityType', [IndexStr]));
      Address := cityType + ' ' + cityName;
    end else begin
      regionType := GetJSONValue(Format('data[%s].info.regionType', [IndexStr]));
      regionName := GetJSONValue(Format('data[%s].info.regionName', [IndexStr]));
      Address := regionType + ' ' + regionName;
    end;
    streetType := GetJSONValue(Format('data[%s].info.streetType', [IndexStr]));
    streetName := GetJSONValue(Format('data[%s].info.streetName', [IndexStr]));
    house := GetJSONValue(Format('data[%s].info.house', [IndexStr]));
    Address := Address + ', ' + streetType + ' ' + streetName + ', ' + house;
    Organization.Add(Address);

    Oktmo.Add(GetJSONValue(Format('data[%s].info.oktmoCode', [IndexStr])));
    Oktmo.Add(GetJSONValue(Format('data[%s].info.oktmoName', [IndexStr])));

    Okopf.Add(GetJSONValue(Format('data[%s].info.okopfCode', [IndexStr])));
    Okopf.Add(GetJSONValue(Format('data[%s].info.okopfName', [IndexStr])));

    BudgetLvl.Add(GetJSONValue(Format('data[%s].info.budgetLvlCode', [IndexStr])));
    BudgetLvl.Add(GetJSONValue(Format('data[%s].info.budgetLvlName', [IndexStr])));

    Budget.Add(GetJSONValue(Format('data[%s].info.budgetCode', [IndexStr])));
    Budget.Add(GetJSONValue(Format('data[%s].info.budgetName', [IndexStr])));

    Kbk.Add(GetJSONValue(Format('data[%s].info.kbkCode', [IndexStr])));
    Kbk.Add(GetJSONValue(Format('data[%s].info.kbkName', [IndexStr])));

    Region.Add(GetJSONValue(Format('data[%s].info.regionCode', [IndexStr])));
    Region.Add(GetJSONValue(Format('data[%s].info.regionName', [IndexStr])));

    OkvedArray := JSONData.GetValue<TJSONArray>(Format('data[%s].activities', [IndexStr]));
    if Assigned(OkvedArray) then begin
      for var i := 0 to OkvedArray.Count-1 do begin
        OkvedObj := OkvedArray.Items[i] as TJSONObject;
        OkvedObj.TryGetValue('activityCode', OkvedCode);
        OkvedObj.TryGetValue('activityName', OkvedName);
        OkvedObj.TryGetValue('activityKind', OkvedKind);
        var OkvedItem := TStringList.Create;
        OkvedItem.Add(OkvedCode);
        OkvedItem.Add(OkvedName);
        OkvedItem.Add(OkvedKind);
        Okved.Add(OkvedItem);
      end;
    end;

    DM1.addRecord(Organization, Oktmo, Okopf, BudgetLvl, Budget, Kbk, Region, Okved);

  finally
    Organization.Free;
    Oktmo.Free;
    Okopf.Free;
    BudgetLvl.Free;
    Budget.Free;
    Kbk.Free;
    Region.Free;
    Okved.Free;
  end;
end;

// Передача данных из Чекко в БД
procedure TForm1.AddCheckoDataToDM(HTMLBody: String);
var Match: TMatch;
    Matches: TMatchCollection;
    ShortNamePattern, FullNamePattern, RequiresPattern, AddressPattern, OkvedPattern: String;
    Code, Value, CodeName: String;
    Organization, Oktmo, Okopf: TStringList;
    RecordNum, ShortName, FullName, Ogrn, Inn, Kpp, Okpo, Address: String;
    OkvedLink: String;
    Okved: TList<TStringList>;
begin
  Organization := TStringList.Create;
  Oktmo := TStringList.Create;
  Okopf := TStringList.Create;

  ShortNamePattern := '<h1 id="cn"[^>]*>(.*)<\/h1>';
  FullNamePattern := '<span id="cfn"[^>]*>(.*)<\/span>';
  RequiresPattern := '<th.*>([^<]+)<span.*?><\/span><\/th>[\s\S].*\<span[^>]*[^>]*\>(\d+)\<\/span\>[\s\S].*?>([^<]+)<';
  AddressPattern := '<span id="copy-address"[^>]*>.{6}, (.*)<\/span>';
  OkvedPattern := '<h2.*><a .* href="(.*)">Виды деятельности ОКВЭД-2';
  try
    Match := TRegEx.Match(HTMLBody, ShortNamePattern);
    if Match.Success then
      ShortName := Match.Groups[1].Value;
    ShortName := StringReplace(ShortName, '&quot;', '"', [rfReplaceAll]);

    Match := TRegEx.Match(HTMLBody, FullNamePattern);
    if Match.Success then
      FullName := Match.Groups[1].Value;
    FullName := StringReplace(FullName, '&quot;', '"', [rfReplaceAll]);

    Match := TRegEx.Match(HTMLBody, AddressPattern);
    if Match.Success then
      Address := Match.Groups[1].Value;

    Matches := TRegEx.Matches(HTMLBody, RequiresPattern);
    for var i := 0 to Matches.Count-1 do begin
      Code := Matches.Item[i].Groups[1].Value;
      Value := Matches.Item[i].Groups[2].Value;
      CodeName := Matches.Item[i].Groups[3].Value;
      CodeName := StringReplace(CodeName, '&quot;', '"', [rfReplaceAll]);
      if Code = 'ОГРН' then begin
        Ogrn := Value;
      end;
      if Code = 'ИНН' then begin
        Inn := Value;
      end;
      if Code = 'КПП' then begin
        Kpp := Value;
      end;
      if Code = 'ОКПО' then begin
        Okpo := Value;
      end;
      if Code = 'Код ОКОПФ' then begin
        Okopf.Add(Value);
        Okopf.Add(CodeName);
      end;
      if Code = 'Код ОКТМО' then begin
        Oktmo.Add(Value);
        Oktmo.Add(CodeName);
      end;
    end;
    Match := TRegEx.Match(HTMLBody, OkvedPattern);
    if Match.Success then
      OkvedLink := Match.Groups[1].Value;
    Okved := GetCheckoOkved(OkvedLink);

    var DBRecord := DM1.getRecordByInn(Inn);
    if DBRecord.RecordCount > 0 then
      RecordNum := DBRecord.FieldByName('RecordNum').AsString
    else
      RecordNum := DM1.GenerateCheckoRecordNum();
    
    Organization.Add(RecordNum);
    Organization.Add(Inn);
    Organization.Add(FullName);
    Organization.Add(ShortName);
    Organization.Add(Kpp);
    Organization.Add(Ogrn);
    Organization.Add('');
    Organization.Add(Okpo);
    Organization.Add('5');
    Organization.Add(Address);

    DM1.addRecord(Organization, Oktmo, Okopf, nil, nil, nil, nil, Okved);
  finally
    Organization.Free;
    Oktmo.Free;
    Okopf.Free;
    Okved.Free;
  end;
end;

function TForm1.GetCheckoOkved(Href: String): TList<TStringList>;
var FullHref: String;
    OkvedHttpClient: TNetHTTPClient;
    OkvedPage: String;
    OkvedMatches: TMatchCollection;
    Okved: TList<TStringList>;
    OkvedCode, OkvedName, OkvedKind: String;
begin
  FullHref := 'https://checko.ru'+Href;
  OkvedHttpClient := TNetHTTPClient.Create(nil);
  Okved := TList<TStringList>.Create;
  try
    var HttpPage := OkvedHttpClient.Get(FullHref);
    OkvedPage := HttpPage.ContentAsString(TEncoding.UTF8);
    OkvedMatches := TRegEx.Matches(OkvedPage, '<td.*>(.*)<\/td>*[\s\S].*<a.*>(.*)<\/a>');
    for var i := 0 to OkvedMatches.Count-1 do begin
      OkvedCode := OkvedMatches.Item[i].Groups[1].Value;
      OkvedName := OkvedMatches.Item[i].Groups[2].Value;
      if i = 0 then
        OkvedKind := 'основной'
      else OkvedKind := '';
      var OkvedItem := TStringList.Create;
      OkvedItem.Add(OkvedCode);
      OkvedItem.Add(OkvedName);
      OkvedItem.Add(OkvedKind);
      Okved.Add(OkvedItem);
    end;
    Result := Okved;
  finally
    OkvedHttpClient.Free;
  end;
end;

// --------------------------- ОПРЕДЕЛЕНИЕ АНАЛИТИКИ -----------------------------------------------
// Очистка аналитики
procedure TForm1.clearAnalytic();
begin
  LabelKPSOS1.Text := '';
  LabelSchetOS1.Text := '';
  LabelKEKOS1.Text := '';
  LabelKPSOS2.Text := '';
  LabelSchetOS2.Text := '';
  LabelKEKOS2.Text := '';

  LabelKPSMZ1.Text := '';
  LabelSchetMZ1.Text := '';
  LabelKEKMZ1.Text := '';
  LabelKPSMZ2.Text := '';
  LabelSchetMZ2.Text := '';
  LabelKEKMZ2.Text := '';
end;

// Определение типа учреждения
procedure TForm1.DetermineOrgs();
var orgType, kontrType: String;
begin
  FormAutodetectData.ClearKontr();
  FormAutodetectData.ClearOrg();
  
  if isValidOrg(EditOkopfCode.Text, orgType) and ((Length(Trim(EditINN1.Text)) = 10) or (Length(Trim(EditINN1.Text)) = 12)) then
  begin
    if orgType = 'Казенные учреждения' then
      FormAutodetectData.CheckBoxOrg1.IsChecked := True
    else
      FormAutodetectData.CheckBoxOrg2.IsChecked := True;
  end else if (EditINN1.Text <> '') then
    LabelError1.Visible := True;
    
  if Length(Trim(EditINN2.Text)) > 0 then begin
    
    kontrType := DM1.GetOkopfName(EditOkopfCode2.Text);
    if (Trim(EditINN1.Text) = Trim(EditINN2.Text)) then
      FormAutodetectData.CheckBoxKontr1.IsChecked := True
    else if (Length(Trim(EditINN2.Text)) = 12) then
      FormAutodetectData.CheckBoxKontr6.IsChecked := True
    else if kontrType = 'Казенные учреждения' then
      FormAutodetectData.CheckBoxKontr2.IsChecked := True
    else if (kontrType = 'Автономные учреждения') or (kontrType = 'Бюджетные учреждения') then
      FormAutodetectData.CheckBoxKontr3.IsChecked := True
    else if (kontrType = 'ГУП') or (kontrType = 'МУП') or (kontrType = 'Госкорпорации') or (kontrType = 'Госкомпании') or (kontrType = 'ППК') then
      FormAutodetectData.CheckBoxKontr4.IsChecked := True
    else FormAutodetectData.CheckBoxKontr5.IsChecked := True;
  end;

  if ((Length(Trim(EditINN1.Text)) = 10) or (Length(Trim(EditINN1.Text)) = 12)) and
    (Length(Trim(EditINN2.Text)) = 10) or (Length(Trim(EditINN2.Text)) = 12) then
      Transfer();
end;

// Проверка, что учреждение КУ, АУ или БУ
Function TForm1.isValidOrg(OkopfCode: String; var orgType: String): Boolean;
begin
  orgType := DM1.GetOkopfName(OkopfCode);
  if (orgType = 'Казенные учреждения') or (orgType = 'Автономные учреждения') or (orgType = 'Бюджетные учреждения') or (orgType = 'Филиалы') then
    Result := True
  else Result := False;
end;

// Определение аналитики передач
Procedure TForm1.Transfer();
var XMLDoc: IXMLDocument;
    ConfigNode, TransfersNode, AgencyNode, TransferNode, AccountNode, FromNode: IXMLNode;
    counterpartyType: String;
begin
  XMLDoc := TXMLDocument.Create(nil);
  try
    XMLDoc.LoadFromFile('Data/configuration_optimized.xml');
    XMLDoc.Active := True;

    clearAnalytic();

    ConfigNode := XMLDoc.DocumentElement;
    TransfersNode := ConfigNode.ChildNodes.FindNode('transfers');

    AgencyNode := GetAgency(TransfersNode);
    if Assigned(AgencyNode) then begin
      for var i := 0 to AgencyNode.ChildNodes.Count-1 do begin
        TransferNode := AgencyNode.ChildNodes[i];
        if Assigned(TransferNode) then
          AccountNode := getAccount(TransferNode, counterpartyType);
          if Assigned(AccountNode) then begin
            LabelTypeRasch.Text := 'Вид расчетов: ' + GetPropDictValue(ConfigNode, 'accountTypes', AccountNode.Attributes['ref']);
            if AccountNode.ChildNodes.Count = 1 then
              FromNode := AccountNode.ChildNodes.FindNode('from')
            else
              for var j := 0 to AccountNode.ChildNodes.Count-1 do
                if (AccountNode.ChildNodes[j].NodeName = 'from') and (AccountNode.ChildNodes[j].Attributes['counterpartyType'] = counterpartyType) then begin
                  FromNode := AccountNode.ChildNodes[j];
                end;
            if Assigned(FromNode) then
              setTransfer(ConfigNode, FromNode, i);
          end;
      end;
    end;
    if (GlyphStatus1.Opacity <> 0) and (GlyphStatus2.Opacity <> 0) then begin
      var CurrentDateTime := FormatDateTime('dd.mm.yyyy hh:mm:ss', Now);
      DM1.SaveToHistory(CurrentDateTime, MemoFullName1.Text, EditINN1.Text, MemoFullName2.Text, EditINN2.Text);
    end;
  finally
    XMLDoc := nil;
  end;
end;

// Получение ноды учреждения
Function TForm1.GetAgency(ParentNode: IXMLNode): IXMLNode;
var ReqOkopf: String;
begin
  for var i := 0 to FormAutodetectData.LayoutOrgData.ChildrenCount-1 do
    if (FormAutodetectData.LayoutOrgData.Children[i] is TCheckbox) and ((FormAutodetectData.LayoutOrgData.Children[i] as TCheckbox).IsChecked) then begin
      ReqOkopf := (FormAutodetectData.LayoutOrgData.Children[i] as TCheckbox).Text;
      Break;
    end;

  for var i := 0 to ParentNode.ChildNodes.Count-1 do
    if (ParentNode.ChildNodes[i].NodeName = 'agency') and (ParentNode.ChildNodes[i].Attributes['okopf'] = ReqOkopf) then begin
      Result := ParentNode.ChildNodes[i];
      break;
    end;
end;

// Получение ноды расчетов
function TForm1.GetAccount(ParentNode: IXMLNode; var counterpartyType: String): IXMLNode;
var ReqOkopf, AccountRef: String;
begin
  for var i := 0 to FormAutodetectData.LayoutKontrData.ChildrenCount-1 do
    if (FormAutodetectData.LayoutKontrData.Children[i] is TCheckbox) and ((FormAutodetectData.LayoutKontrData.Children[i] as TCheckbox).IsChecked) then begin
      ReqOkopf := (FormAutodetectData.LayoutKontrData.Children[i] as TCheckbox).Text;
      Break;
    end;
  counterpartyType := ReqOkopf;

  AccountRef := '0';
  if ReqOkopf = 'Головное учреждение / Филиал' then AccountRef := '1';
  if (ReqOkopf = 'Казенное учреждение') or (ReqOkopf = 'Автономное / Бюджетное учреждение') then begin
    if (EditBudgetLvlCode1.Text = EditBudgetLvlCode2.Text) and (EditKbkCode1.Text = EditKbkCode2.Text) then AccountRef := '2';
    if (EditBudgetLvlCode1.Text = EditBudgetLvlCode2.Text) and (EditKbkCode1.Text <> EditKbkCode2.Text) then AccountRef := '3';
    if (EditBudgetLvlCode1.Text <> EditBudgetLvlCode2.Text) and (EditKbkCode1.Text <> EditKbkCode2.Text) then AccountRef := '4';
  end;
  if ReqOkopf = 'Организация гос сектора - ГУП, МУП, Госкорпорация, ППК' then AccountRef := '5';
  if (ReqOkopf = 'Организация, не относящаяся к гос сектору') or
     (ReqOkopf = 'ИП / Физ. лицо') or
     (ReqOkopf = 'Нерезидент') then AccountRef := '6';

  for var i := 0 to ParentNode.ChildNodes.Count-1 do
    if (ParentNode.ChildNodes[i].NodeName = 'account') and (ParentNode.ChildNodes[i].Attributes['ref'] = AccountRef) then begin
      Result := ParentNode.ChildNodes[i];
      break;
    end;
end;

// Получение значения справочника
function TForm1.GetPropDictValue(MainNode: IXMLNode; DictName: String; id: String): String;
var PropDictNode, DictNode: IXMLNode;
begin
  PropDictNode := MainNode.ChildNodes.FindNode('propertyDict');
  DictNode := PropDictNode.ChildNodes.FindNode(DictName);
  for var i := 0 to DictNode.ChildNodes.Count-1 do
    if DictNode.ChildNodes[i].Attributes['id'] = id then begin
      Result := DictNode.ChildNodes[i].Attributes['value'];
      break;
    end;
end;

// Установка аналитики
procedure TForm1.setTransfer(MainNode, FromNode: IXMLNode; AgencyID: Integer);
var TransferDetail, PatternsNode, PatternNode: IXMLNode;
    //propertyRef: String;
    kpsIndicator, kps, schet, kek: String;
begin
  for var i := 0 to FromNode.ChildNodes.Count-1 do begin
    TransferDetail := FromNode.ChildNodes[i];
    //propertyRef := GetPropDictValue(MainNode, 'propertyTypes', TransferDetail.Attributes['propertyRef']);
    PatternsNode := MainNode.ChildNodes.FindNode('patterns');
    for var j := 0 to PatternsNode.ChildNodes.Count-1 do
      if PatternsNode.ChildNodes[j].Attributes['id'] = TransferDetail.Attributes['kpsPattern'] then begin
        kpsIndicator := PatternsNode.ChildNodes[j].Attributes['indicator'];
        kps := PatternsNode.ChildNodes[j].Attributes['base'];
        var kpsEnd := GetPropDictValue(MainNode, 'kpses', TransferDetail.Attributes['kpsRef']);
        kps := StringReplace(kps, '{code}', kpsEnd, []);
        break;
      end;

    kps := kpsIndicator + ' ' + kps;
    schet := GetPropDictValue(MainNode, 'schets', TransferDetail.Attributes['schetRef']);
    kek := GetPropDictValue(MainNode, 'keks', TransferDetail.Attributes['kekRef']);

    if TransferDetail.Attributes['propertyRef'] = 'os' then
      case AgencyID of
        0: fillAnalytic(LabelKPSOS1, LabelSchetOS1, LabelKEKOS1, kps, schet, kek);
        1: fillAnalytic(LabelKPSOS2, LabelSchetOS2, LabelKEKOS2, kps, schet, kek);
      end;

    if TransferDetail.Attributes['propertyRef'] = 'mz' then
      case AgencyID of
        0: fillAnalytic(LabelKPSMZ1, LabelSchetMZ1, LabelKEKMZ1, kps, schet, kek);
        1: fillAnalytic(LabelKPSMZ2, LabelSchetMZ2, LabelKEKMZ2, kps, schet, kek);
      end;

    if TransferDetail.Attributes['propertyRef'] = 'arenda' then
      fillAnalytic(LabelKPSArenda, LabelSchetArenda, LabelKEKArenda, kps, schet, kek);
  end;
end;

// Заполнение аналитики
procedure TForm1.fillAnalytic(labelKPS, labelSchet, labelKEK: TLabel; kps, schet, kek: String);
begin
  labelKPS.Text := kps;
  labelSchet.Text := schet;
  labelKEK.Text := kek;
end;

// --------------------------- МЕНЮ -----------------------------------------------
// Обновление базы
procedure TForm1.MenuItemParserClick(Sender: TObject);
begin
  if not Assigned(FormParser) then Application.CreateForm(TFormParser, FormParser);
  FormParser.ShowModal();
end;

// Настройки программы
procedure TForm1.SpeedButtonSettingsClick(Sender: TObject);
begin
  if not Assigned(FormSettings) then Application.CreateForm(TFormSettings, FormSettings);
  FormSettings.ShowModal();
end;

// История
procedure TForm1.SpeedButtonHistoryClick(Sender: TObject);
begin
  if not Assigned(FormHistory) then Application.CreateForm(TFormHistory, FormHistory);
  FormHistory.ShowModal();
end;

// Настройка автоопределения аналитики
procedure TForm1.ButtonAutodetectSettingsClick(Sender: TObject);
begin
  FormAutodetectData.ShowModal();
end;

// Схема расчетов
procedure TForm1.ButtonCalcInfoClick(Sender: TObject);
begin
  if not Assigned(FormSchema) then Application.CreateForm(TFormSchema, FormSchema);
  FormSchema.ShowModal();
end;

// --------------------------- АВТООБНОВЛЕНИЕ -----------------------------------------------
// Отложить обновление
procedure TForm1.ButtonUpdateHoldOverClick(Sender: TObject);
begin
  LayoutUpdateNotif.Visible := False;
end;

// --------------------------- ЭЛЕМЕНТЫ АНАЛИТИКИ -----------------------------------------------
procedure TForm1.RectangleKPSClick(Sender: TObject);
begin
  if not Assigned(FormKPSReceive) then Application.CreateForm(TFormKPSReceive, FormKPSReceive);
  if CountChar(((Sender as TRectangle).Children[0] as TLabel).Text, ' ') > 5 then begin
    FormKPSReceive.Fill7Group(((Sender as TRectangle).Children[0] as TLabel).Text);
    FormKPSReceive.TabControlKPS.ActiveTab := FormKPSReceive.TabItemG7;
  end
  else begin
    FormKPSReceive.Fill4Group(((Sender as TRectangle).Children[0] as TLabel).Text);
    FormKPSReceive.TabControlKPS.ActiveTab := FormKPSReceive.TabItemG4;
  end;
  FormKPSReceive.ShowModal();
end;

procedure TForm1.RectangleKPSOS2Click(Sender: TObject);
begin
  //if not Assigned(FormKPSReceive) then Application.CreateForm(TFormKPSReceive, FormKPSReceive);

  //FormKPSReceive.ShowModal();
end;

// --------------------------- ДРУГОЕ -----------------------------------------------
// Открыть организации из БД
procedure TForm1.EllipsesEditButtonClick(Sender: TObject);
begin
  if not Assigned(FormOrgs) then Application.CreateForm(TFormOrgs, FormOrgs);
  FormOrgs.editCreator := (Sender as TEllipsesEditButton).GetParentComponent.Name;
  FormOrgs.SelectRow(((Sender as TEllipsesEditButton).GetParentComponent as TEdit).Text);
  FormOrgs.showModal()
end;

// Получение содержимого JSON файла
function TForm1.getJsonText(path: String): String;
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

// Подсчет количества символов в строке
function TForm1.CountChar(Str: String; ch: Char): Integer;
var res: Integer;
begin
  res := 0;
  for var i := 1 to Length(Str) do
    if Str[i] = ch then Inc(res);
  Result := res;
end;

// Закрашивание первой строки в таблице ОКВЭДов (основной)
procedure TForm1.StringGridOkvedDrawColumnCell(Sender: TObject;
  const Canvas: TCanvas; const Column: TColumn; const Bounds: TRectF;
  const Row: Integer; const Value: TValue; const State: TGridDrawStates);
begin
  if (Row = 0) then begin
    var R := Bounds;
    R.Inflate(1, 1);
    Canvas.Fill.Color := $FF33455E;
    Canvas.FillRect(R,0,0,[],1);
    Canvas.Fill.Color := TAlphaColorRec.White;
    Canvas.FillText(Bounds, Value.ToString, False, 1, [], TTextAlign.Leading, TTextAlign.Center);
  end;
end;


end.
