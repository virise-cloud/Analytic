unit UnitKPSReceive;

interface

uses
  System.SysUtils, System.Types, System.UITypes, System.Classes, System.Variants,
  FMX.Types, FMX.Controls, FMX.Forms, FMX.Graphics, FMX.Dialogs, FMX.Objects,
  FMX.Controls.Presentation, FMX.StdCtrls, FMX.Layouts, FMX.Ani, FMX.TabControl,
  System.Rtti, FMX.Grid.Style, FMX.ScrollBox, FMX.Grid, FMX.Effects, FMX.Edit;

type
  TFormKPSReceive = class(TForm)
    StyleBook1: TStyleBook;
    TabControlKPS: TTabControl;
    TabItemG4: TTabItem;
    GridPanelLayout1: TGridPanelLayout;
    StringGrid1: TStringGrid;
    RectangleKPS1: TRectangle;
    LabelKPS1: TLabel;
    RectangleKPS2: TRectangle;
    LabelKPS2: TLabel;
    RectangleKPS3: TRectangle;
    LabelKPS3: TLabel;
    RectangleKPS4: TRectangle;
    LabelKPS4: TLabel;
    LabelKPSName: TLabel;
    LabelKPSSection: TLabel;
    RectangleKPSPlacement: TRectangle;
    RectangleKPSBG: TRectangle;
    RectangleKPSName: TRectangle;
    StringColumn1: TStringColumn;
    StringColumn2: TStringColumn;
    ShadowEffect1: TShadowEffect;
    ShadowEffect2: TShadowEffect;
    ShadowEffect3: TShadowEffect;
    ShadowEffect4: TShadowEffect;
    EditKps: TEdit;
    TabItemG7: TTabItem;
    Rectangle1: TRectangle;
    Rectangle2: TRectangle;
    GridPanelLayout2: TGridPanelLayout;
    RectangleG7KPS1: TRectangle;
    LabelG7KPS1: TLabel;
    ShadowEffect5: TShadowEffect;
    RectangleG7KPS2: TRectangle;
    LabelG7KPS2: TLabel;
    ShadowEffect6: TShadowEffect;
    RectangleG7KPS3: TRectangle;
    LabelG7KPS3: TLabel;
    ShadowEffect7: TShadowEffect;
    RectangleG7KPS4: TRectangle;
    LabelG7KPS4: TLabel;
    ShadowEffect8: TShadowEffect;
    EditKps2: TEdit;
    Rectangle7: TRectangle;
    LabelKPSName2: TLabel;
    LabelKPSSection2: TLabel;
    StringGrid2: TStringGrid;
    StringColumn3: TStringColumn;
    StringColumn4: TStringColumn;
    RectangleG7KPS5: TRectangle;
    LabelG7KPS5: TLabel;
    ShadowEffect9: TShadowEffect;
    RectangleG7KPS6: TRectangle;
    LabelG7KPS6: TLabel;
    ShadowEffect10: TShadowEffect;
    procedure RectangleKPSClick(Sender: TObject);
    procedure RectangleG7KPSClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    { Private declarations }
  public
    { Public declarations }
    procedure Fill4Group(Kps: String);
    procedure Fill7Group(Kps: String);
  end;

var
  FormKPSReceive: TFormKPSReceive;

implementation

{$R *.fmx}

procedure TFormKPSReceive.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  FormKPSReceive := nil;
end;

// Заполнение КПСа вида ХХХХ XXXXX XXXXX XXX
procedure TFormKPSReceive.Fill4Group(Kps: String);
var SeparatedKps: TArray<String>;
begin
  if AnsiPos('КРБ', Kps) > 0 then
    RectangleKPS4.Hint := 'Вид расхода'
  else
    RectangleKPS4.Hint := 'Аналитическая группа';

  Kps := StringReplace(Kps, 'КРБ ', '', []);
  Kps := StringReplace(Kps, 'КДБ ', '', []);
  var KpsForEdit := StringReplace(Kps, ' ', '', [rfReplaceAll]);
  EditKps.Text := KpsForEdit;
  SeparatedKps := Kps.Split([' ']);
  if Length(SeparatedKps) > 0 then begin
    LabelKPS1.Text := SeparatedKps[0];
    LabelKPS2.Text := SeparatedKps[1];
    LabelKPS3.Text := SeparatedKps[2];
    LabelKPS4.Text := SeparatedKps[3];
  end;
end;

// Заполнение КПСа вида X XX XXХХХ ХХ XXXX XXX
procedure TFormKPSReceive.Fill7Group(Kps: String);
var SeparatedKps: TArray<String>;
begin
  Kps := StringReplace(Kps, 'КРБ ', '', []);
  Kps := StringReplace(Kps, 'КДБ ', '', []);
  var KpsForEdit := StringReplace(Kps, ' ', '', [rfReplaceAll]);
  EditKps2.Text := KpsForEdit;
  SeparatedKps := Kps.Split([' ']);
  if Length(SeparatedKps) > 0 then begin
    LabelG7KPS1.Text := SeparatedKps[0];
    LabelG7KPS2.Text := SeparatedKps[1];
    LabelG7KPS3.Text := SeparatedKps[2];
    LabelG7KPS4.Text := SeparatedKps[3];
    LabelG7KPS5.Text := SeparatedKps[4];
    LabelG7KPS6.Text := SeparatedKps[5];
  end;
end;

procedure TFormKPSReceive.RectangleKPSClick(Sender: TObject);
begin
  if (Sender as TRectangle).Stroke.Kind = TBrushKind.Solid then begin
    (Sender as TRectangle).Stroke.Kind := TBrushKind.None;
    LabelKPSName.Opacity := 0.5;
    LabelKPSName.Text := '<Не выбрано>';
    LabelKPSSection.Visible := False;
    Exit;
  end;
  RectangleKPS1.Stroke.Kind := TBrushKind.None;
  RectangleKPS2.Stroke.Kind := TBrushKind.None;
  RectangleKPS3.Stroke.Kind := TBrushKind.None;
  RectangleKPS4.Stroke.Kind := TBrushKind.None;
  (Sender as TRectangle).Stroke.Kind := TBrushKind.Solid;
  (Sender as TRectangle).Stroke.Color := TAlphaColorRec.White;
  //LabelKPSName.Text := ((Sender as TRectangle).Children[0] as TLabel).Hint;
  LabelKPSName.Opacity := 1;
  LabelKPSSection.Visible := True;
  LabelKPSName.Text := (Sender as TRectangle).Hint;
end;

procedure TFormKPSReceive.RectangleG7KPSClick(Sender: TObject);
begin
  if (Sender as TRectangle).Stroke.Kind = TBrushKind.Solid then begin
    (Sender as TRectangle).Stroke.Kind := TBrushKind.None;
    LabelKPSName2.Opacity := 0.5;
    LabelKPSName2.Text := '<Не выбрано>';
    LabelKPSSection2.Visible := False;
    Exit;
  end;
  RectangleG7KPS1.Stroke.Kind := TBrushKind.None;
  RectangleG7KPS2.Stroke.Kind := TBrushKind.None;
  RectangleG7KPS3.Stroke.Kind := TBrushKind.None;
  RectangleG7KPS4.Stroke.Kind := TBrushKind.None;
  RectangleG7KPS5.Stroke.Kind := TBrushKind.None;
  RectangleG7KPS6.Stroke.Kind := TBrushKind.None;
  (Sender as TRectangle).Stroke.Kind := TBrushKind.Solid;
  (Sender as TRectangle).Stroke.Color := TAlphaColorRec.White;
  //LabelKPSName.Text := ((Sender as TRectangle).Children[0] as TLabel).Hint;
  LabelKPSName2.Opacity := 1;
  LabelKPSSection2.Visible := True;
  LabelKPSName2.Text := (Sender as TRectangle).Hint;
end;

end.
