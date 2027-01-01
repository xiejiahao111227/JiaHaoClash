[Setup]
AppId={{36CC288B-4EB6-4D78-9059-61425A3CF7D4}
AppVersion={{APP_VERSION}}
AppVerName=嘉豪Clash {{APP_VERSION}}
AppName=嘉豪Clash
AppPublisher=JiaHaoClash
AppPublisherURL=https://github.com/xiejiahao111227/JiaHaoClash
AppSupportURL=https://github.com/xiejiahao111227/JiaHaoClash
AppUpdatesURL=https://github.com/xiejiahao111227/JiaHaoClash/releases
DefaultDirName={localappdata}\Programs\JiaHaoClash
DefaultGroupName=嘉豪Clash
DisableProgramGroupPage=yes
OutputDir={{OUTPUT_DIR}}
OutputBaseFilename={{OUTPUT_BASE_FILENAME}}
Compression=lzma
SolidCompression=yes
SetupIconFile={{SETUP_ICON_FILE}}
UninstallDisplayIcon={app}\JiaHaoClash.exe
UninstallDisplayName=嘉豪Clash
WizardStyle=modern
PrivilegesRequired=lowest
ArchitecturesAllowed=x64
ArchitecturesInstallIn64BitMode=x64
VersionInfoVersion={{VERSION_INFO}}
VersionInfoProductName=嘉豪Clash
VersionInfoProductVersion={{VERSION_INFO}}
VersionInfoCompany=JiaHaoClash
VersionInfoDescription=嘉豪Clash 安装程序
VersionInfoOriginalFileName=JiaHaoClash-installer-core.exe

[Code]
const
  SYNCHRONIZE = $00100000;

function OpenProcess(dwDesiredAccess: DWORD; bInheritHandle: BOOL; dwProcessId: DWORD): THandle;
  external 'OpenProcess@kernel32.dll stdcall';
function WaitForSingleObject(hHandle: THandle; dwMilliseconds: DWORD): DWORD;
  external 'WaitForSingleObject@kernel32.dll stdcall';
function CloseHandle(hObject: THandle): BOOL;
  external 'CloseHandle@kernel32.dll stdcall';

// The app passes /updatefrom=<pid> and exits on its own, stopping the Core and
// clearing the system proxy.
function UpdatingAppPid: Integer;
begin
  Result := StrToIntDef(ExpandConstant('{param:updatefrom|0}'), 0);
end;

function IsAppUpdate: Boolean;
begin
  Result := UpdatingAppPid > 0;
end;

procedure WaitForUpdatingApp;
var
  Handle: THandle;
begin
  if not IsAppUpdate then
    Exit;
  Handle := OpenProcess(SYNCHRONIZE, False, UpdatingAppPid);
  if Handle <> 0 then
  begin
    WaitForSingleObject(Handle, 15000);
    CloseHandle(Handle);
  end;
end;

// Only processes started from this installation are stopped, so another
// JiaHaoClash or FlClash installation in a different folder is left alone.
procedure KillProcesses;
var
  AppDir: String;
  ResultCode: Integer;
begin
  AppDir := AddBackslash(ExpandConstant('{app}'));
  StringChangeEx(AppDir, '''', '''''', True);
  Exec('powershell.exe',
    '-NoProfile -NonInteractive -Command "Get-Process -Name JiaHaoClash,FlClash,FlClashCore,FlClashHelperService,flc -ErrorAction SilentlyContinue | ' +
    'Where-Object { $_.Path -and $_.Path.StartsWith(''' + AppDir + ''', [StringComparison]::OrdinalIgnoreCase) } | Stop-Process -Force"',
    '', SW_HIDE, ewWaitUntilTerminated, ResultCode);
end;

procedure UnregisterHelperService;
var
  HelperPath: String;
  ResultCode: Integer;
begin
  HelperPath := ExpandConstant('{app}\FlClashHelperService.exe');
  if FileExists(HelperPath) then
  begin
    Exec(HelperPath, 'uninstall', '', SW_HIDE, ewWaitUntilTerminated, ResultCode);
  end;
end;

// Runs the host that owns the Core, the proxy and the autostart entries.
procedure RunHost(Argument: String);
var
  HostPath: String;
  ResultCode: Integer;
begin
  HostPath := ExpandConstant('{app}\host\FlClash.exe');
  if FileExists(HostPath) then
  begin
    if IsUninstaller then
      Exec(HostPath, Argument, '', SW_HIDE, ewWaitUntilTerminated, ResultCode)
    else
      ExecAsOriginalUser(HostPath, Argument, '', SW_HIDE, ewWaitUntilTerminated, ResultCode);
  end;
end;

procedure ClearStaleProxy;
var
  AppPath: String;
  ResultCode: Integer;
begin
  AppPath := ExpandConstant('{app}\JiaHaoClash.exe');
  if FileExists(AppPath) then
  begin
    if IsUninstaller then
      Exec(AppPath, '--clear-stale-proxy', '', SW_HIDE, ewWaitUntilTerminated, ResultCode)
    else
      ExecAsOriginalUser(AppPath, '--clear-stale-proxy', '', SW_HIDE, ewWaitUntilTerminated, ResultCode);
  end;
end;

function PointsIntoApp(Value: String): Boolean;
begin
  Result := Pos(Lowercase(AddBackslash(ExpandConstant('{app}'))), Lowercase(Value)) > 0;
end;

function ProtocolSchemes: TArrayOfString;
begin
  Result := ['clash', 'clashmeta', 'flclash'];
end;

// The app registers its autostart under the unchanged FlClash id, while the
// display name and protocol commands use JiaHaoClash.exe.
procedure RepointUserRegistrations;
var
  AppPath: String;
  Schemes: TArrayOfString;
  Value: String;
  i: Integer;
begin
  AppPath := ExpandConstant('{app}\JiaHaoClash.exe');
  if RegQueryStringValue(HKCU, 'Software\Microsoft\Windows\CurrentVersion\Run', 'FlClash', Value) and PointsIntoApp(Value) then
  begin
    RegWriteStringValue(HKCU, 'Software\Microsoft\Windows\CurrentVersion\Run', 'FlClash', '"' + AppPath + '" --login');
  end;

  Schemes := ProtocolSchemes;
  for i := 0 to GetArrayLength(Schemes)-1 do
  begin
    if RegQueryStringValue(HKCU, 'Software\Classes\' + Schemes[i] + '\shell\open\command', '', Value) and PointsIntoApp(Value) then
    begin
      RegWriteStringValue(HKCU, 'Software\Classes\' + Schemes[i] + '\shell\open\command', '', '"' + AppPath + '" "%1"');
    end;
  end;
end;

procedure RemoveUserRegistrations;
var
  Schemes: TArrayOfString;
  Value: String;
  i: Integer;
begin
  if RegQueryStringValue(HKCU, 'Software\Microsoft\Windows\CurrentVersion\Run', 'FlClash', Value) and PointsIntoApp(Value) then
  begin
    RegDeleteValue(HKCU, 'Software\Microsoft\Windows\CurrentVersion\Run', 'FlClash');
    RegDeleteValue(HKCU, 'Software\Microsoft\Windows\CurrentVersion\Explorer\StartupApproved\Run', 'FlClash');
  end;

  Schemes := ProtocolSchemes;
  for i := 0 to GetArrayLength(Schemes)-1 do
  begin
    if RegQueryStringValue(HKCU, 'Software\Classes\' + Schemes[i] + '\shell\open\command', '', Value) and PointsIntoApp(Value) then
    begin
      RegDeleteKeyIncludingSubkeys(HKCU, 'Software\Classes\' + Schemes[i]);
    end;
  end;
end;

function PrepareToInstall(var NeedsRestart: Boolean): String;
begin
  WaitForUpdatingApp;
  RunHost('--quit');
  UnregisterHelperService;
  KillProcesses;
  Result := '';
end;

procedure CurStepChanged(CurStep: TSetupStep);
begin
  if CurStep = ssPostInstall then
  begin
    ClearStaleProxy;
    RepointUserRegistrations;
  end;
end;

function InitializeUninstall(): Boolean;
begin
  RunHost('--quit');
  UnregisterHelperService;
  KillProcesses;
  ClearStaleProxy;
  Result := True;
end;

procedure RemoveUserData;
begin
  DelTree(ExpandConstant('{userappdata}\JiaHaoClash\JiaHaoClash'), True, True, True);
  DelTree(ExpandConstant('{localappdata}\JiaHaoClash\JiaHaoClash'), True, True, True);
  RemoveDir(ExpandConstant('{userappdata}\JiaHaoClash'));
  RemoveDir(ExpandConstant('{localappdata}\JiaHaoClash'));
end;

procedure CurUninstallStepChanged(CurUninstallStep: TUninstallStep);
begin
  if CurUninstallStep = usPostUninstall then
  begin
    RemoveUserRegistrations;
    if not UninstallSilent and (MsgBox(CustomMessage('RemoveUserData'), mbConfirmation, MB_YESNO or MB_DEFBUTTON2) = IDYES) then
    begin
      RemoveUserData;
    end;
  end;
end;

[Languages]
Name: "chineseSimplified"; MessagesFile: "{{CHINESE_SIMPLIFIED_MESSAGES}}"
Name: "english"; MessagesFile: "compiler:Default.isl"

[CustomMessages]
english.RemoveUserData=Also delete your profiles and settings?
chineseSimplified.RemoveUserData=同时删除已有的配置和设置吗？

[Tasks]
Name: "desktopicon"; Description: "{cm:CreateDesktopIcon}"; GroupDescription: "{cm:AdditionalIcons}"; Flags: unchecked
[InstallDelete]
Type: files; Name: "{app}\rust_api.dll"
[Files]
Source: "{{SOURCE_DIR}}\*"; DestDir: "{app}"; Flags: ignoreversion recursesubdirs createallsubdirs
[Icons]
Name: "{autoprograms}\嘉豪Clash"; Filename: "{app}\JiaHaoClash.exe"
Name: "{autodesktop}\嘉豪Clash"; Filename: "{app}\JiaHaoClash.exe"; Tasks: desktopicon
[Run]
Filename: "{app}\JiaHaoClash.exe"; Description: "{cm:LaunchProgram,嘉豪Clash}"; Flags: runascurrentuser nowait postinstall skipifsilent
Filename: "{app}\JiaHaoClash.exe"; Flags: runascurrentuser nowait; Check: IsAppUpdate
