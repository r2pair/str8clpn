[Setup]
AppId=STR8CLPN
AppName=STR8CLPN
; without a version, which the updater of the app cannot change
AppVerName=STR8CLPN
AppPublisher=r2pair
AppPublisherURL=https://github.com/r2pair/STR8CLPN
AppMutex=STR8CLPN
DefaultDirName={localappdata}\Programs\STR8CLPN
PrivilegesRequired=lowest
ArchitecturesAllowed=x64os
DisableProgramGroupPage=yes
UninstallDisplayIcon={app}\STR8CLPN.exe
SetupIconFile=..\assets\interpolini.ico
WizardStyle=modern
OutputDir={#output}
OutputBaseFilename={#name}-setup
Compression=lzma2/max
SolidCompression=yes
TouchDate=1980-01-01
TouchTime=00:00

[Tasks]
Name: startmenu; Description: "Start menu shortcut"
Name: sendto; Description: "Send to menu"
Name: desktop; Description: "Desktop shortcut"; Flags: unchecked

[Files]
Source: "{#output}\{#name}\*"; DestDir: "{app}"; Flags: recursesubdirs ignoreversion touch

[Icons]
Name: "{userprograms}\STR8CLPN"; Filename: "{app}\STR8CLPN.exe"; Tasks: startmenu
Name: "{usersendto}\STR8CLPN"; Filename: "{app}\STR8CLPN-cli.exe"; IconFilename: "{app}\STR8CLPN.exe"; Tasks: sendto
Name: "{usersendto}\STR8CLPN GUI"; Filename: "{app}\STR8CLPN.exe"; Tasks: sendto
Name: "{userdesktop}\STR8CLPN"; Filename: "{app}\STR8CLPN.exe"; Tasks: desktop

[InstallDelete]
Type: files; Name: "{userprograms}\STR8CLPN.lnk"; Tasks: not startmenu
Type: files; Name: "{usersendto}\STR8CLPN.lnk"; Tasks: not sendto
Type: files; Name: "{usersendto}\STR8CLPN GUI.lnk"; Tasks: not sendto
Type: files; Name: "{userdesktop}\STR8CLPN.lnk"; Tasks: not desktop

[Run]
Filename: "{app}\STR8CLPN.exe"; Description: "{cm:LaunchProgram,STR8CLPN}"; Flags: nowait postinstall skipifsilent

[UninstallDelete]
Type: filesandordirs; Name: "{app}"

[Code]
function Empty(Folder: String): Boolean;
var
  Found: TFindRec;
begin
  Result := True;
  if FindFirst(Folder + '\*', Found) then
    try
      repeat
        Result := (Found.Name = '.') or (Found.Name = '..');
      until not Result or not FindNext(Found);
    finally
      FindClose(Found);
    end;
end;

function NextButtonClick(CurPageID: Integer): Boolean;
begin
  Result := (CurPageID <> wpSelectDir) or FileExists(WizardDirValue + '\STR8CLPN.exe') or Empty(WizardDirValue);
  if not Result then
    SuppressibleMsgBox('Choose an empty folder.', mbError, MB_OK, IDOK);
end;
