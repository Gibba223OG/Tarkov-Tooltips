; Tarkov Tooltips v1.03 -- SMALL ONLINE INSTALLER
; The verified flat installer payload is downloaded from the PUBLIC 1.03 release.
; Portable ZIP has a wrapper directory; installer payload omits the calibration
; file, which is supplied separately only when absent to preserve upgrades.
; Release asset: Tarkov-Tooltips-v1.03-Win64-InstallerPayload.zip
; Keep AppId stable for future versions.
; User must publish that exact ZIP before the online installer can complete.
#define MyAppName "Tarkov Tooltips"
#define MyAppVer "1.03"
#define MyExe "Tarkov Tooltips.exe"

[Setup]
AppId={{5560F421-52B3-4FCB-A729-FEDC8DE5BD10}
AppName={#MyAppName}
AppVersion={#MyAppVer}
AppVerName={#MyAppName} v{#MyAppVer}
AppPublisher=Gibba223OG
AppPublisherURL=https://github.com/Gibba223OG/Tarkov-Tooltips
AppSupportURL=https://github.com/Gibba223OG/Tarkov-Tooltips/issues
AppUpdatesURL=https://github.com/Gibba223OG/Tarkov-Tooltips/releases
DefaultDirName={localappdata}\Programs\Tarkov Tooltips
DisableDirPage=no
UsePreviousAppDir=yes
DefaultGroupName=Tarkov Tooltips
AllowNoIcons=yes
UninstallDisplayIcon={app}\{#MyExe}
UninstallDisplayName={#MyAppName} v{#MyAppVer}
PrivilegesRequired=lowest
WizardStyle=modern
ArchitecturesAllowed=x64compatible
CloseApplications=yes
RestartApplications=no
ChangesEnvironment=no
ArchiveExtraction=full
Compression=lzma2/max
SolidCompression=yes
OutputDir=.
OutputBaseFilename=Tarkov-Tooltips-v1.03.Win64
SetupIconFile=..\favicon.ico
; Downloaded payload is hashed and extracted; the ZIP is NOT left in {app}.

[Languages]
Name: "english"; MessagesFile: "compiler:Default.isl"

[Tasks]
Name: "desktopicon"; Description: "Create a desktop shortcut"; GroupDescription: "Additional shortcuts:"; Flags: unchecked

[Files]
Source: "https://github.com/Gibba223OG/Tarkov-Tooltips/releases/download/1.03/Tarkov-Tooltips-v1.03-Win64-InstallerPayload.zip"; DestName: "Tarkov-Tooltips-v1.03-Win64-InstallerPayload.zip"; DestDir: "{app}"; ExternalSize: 771102893; Hash: "a5f13791b323e4e4e8e4cab90aa3de256e5f8f9b55b8cd4c8cf4135c1d4ecd8a"; Flags: external download extractarchive ignoreversion recursesubdirs createallsubdirs

Source: "default-scanningConfig.json"; DestDir: "{app}\resources\ocr"; DestName: "scanningConfig.json"; Flags: onlyifdoesntexist ignoreversion

[Icons]
Name: "{group}\Tarkov Tooltips"; Filename: "{app}\{#MyExe}"
Name: "{autodesktop}\Tarkov Tooltips"; Filename: "{app}\{#MyExe}"; Tasks: desktopicon

[Run]
Filename: "{app}\Tarkov Tooltips.exe"; Description: "Launch Tarkov Tooltips"; Flags: nowait postinstall skipifsilent

[Code]
procedure RegisterExtraCloseApplicationsResources;
begin
  RegisterExtraCloseApplicationsResource(False, ExpandConstant('{app}\Tarkov Tooltips.exe'));
  RegisterExtraCloseApplicationsResource(False, ExpandConstant('{app}\resources\app.asar'));
  RegisterExtraCloseApplicationsResource(False, ExpandConstant('{app}\resources\TarkovTooltipsQtPopup\TarkovTooltipsQtPopup.exe'));
  RegisterExtraCloseApplicationsResource(False, ExpandConstant('{app}\resources\ocr\ocr_cpp.exe'));
  RegisterExtraCloseApplicationsResource(False, ExpandConstant('{app}\resources\ocr\rapidocr_worker\PriceCheckerRapidOCR.exe'));
  RegisterExtraCloseApplicationsResource(False, ExpandConstant('{app}\resources\ocr\configure_screen.exe'));
end;
