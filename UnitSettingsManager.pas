unit UnitSettingsManager;

interface

uses
  System.SysUtils, System.Classes, System.JSON, System.IOUtils, System.Generics.Collections;

type
  TSettingsManager = class
  private
    class var FFilePath: string;
    class constructor Create;
  public
    const settingsFile = 'settings.json';
    class function getSettings(setting: String): String;
    class procedure SaveSettings(settings: TList<TPair<String, String>>);

    class procedure SetFilePath(const APath: string);
    class function GetFilePath: string;
  end;

implementation

{ TSettingsManager }

class constructor TSettingsManager.Create;
begin
  // По умолчанию файл настроек в той же папке, что и EXE
  FFilePath := TPath.Combine(ExtractFilePath(ParamStr(0)), settingsFile);
end;

class procedure TSettingsManager.SetFilePath(const APath: string);
begin
  FFilePath := APath;
end;

class function TSettingsManager.GetFilePath: string;
begin
  Result := FFilePath;
end;

// Получение настройки
class function TSettingsManager.getSettings(setting: String): String;
var
  JSONStr: string;
  JSONResult: TJSONObject;

  settings: TList<TPair<String, String>>;
  settingsPair: TPair<String, String>;
begin
  if TFile.Exists(FFilePath) then begin
    JSONStr := TFile.ReadAllText(FFilePath, TEncoding.UTF8);
    JSONResult := TJSONObject.ParseJSONValue(JSONStr) as TJSONObject;
    try
      if (JSONResult.GetValue<string>(setting) <> '') then
        Result := JSONResult.GetValue<string>(setting);
    except on E: Exception do begin
      settings := TList<TPair<String, String>>.Create;
      settings.Add(settingsPair.Create(setting, ''));
      saveSettings(settings);
      raise Exception.Create('Ошибка при чтении JSON-файла: ' + E.Message);
      settings.Free;
    end;
    end;
    JSONResult.Free;
  end;
end;

// Сохранение настроек
class procedure TSettingsManager.SaveSettings(settings: TList<TPair<String, String>>);
var JSON: TJSONObject;
    JSONText: string;
begin
   if TFile.Exists(SettingsFile) then
    JSONText := TFile.ReadAllText(SettingsFile)
  else JSONText := '{}';

  JSON := TJSONObject.ParseJSONValue(JSONText) as TJSONObject;
  if not assigned(JSON) then JSON := TJSONObject.Create;

  try
    try
      for var i := 0 to settings.Count-1 do begin
        if JSON.Values[settings[i].Key] <> nil then JSON.RemovePair(settings[i].Key);
        JSON.AddPair(settings[i].Key, settings[i].Value);
      end;
      TFile.WriteAllText(FFilePath, JSON.ToJSON(), TEncoding.UTF8);
    except on E: Exception do
      raise Exception.Create('Ошибка при записи JSON-файла: ' + E.Message);
    end;
  finally
    settings.Free;
  end;
end;

end.
