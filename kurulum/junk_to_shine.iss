; Junk to Shine - Windows kurulum sihirbazi (Inno Setup 6)
; CI tarafindan derlenir: iscc /DSurum=<no> /DKaynak=<oyun klasoru> kurulum\junk_to_shine.iss

#ifndef Surum
  #define Surum "0.1"
#endif
#ifndef Kaynak
  #define Kaynak "..\build\windows"
#endif

[Setup]
AppId={{6B1C7E2A-4F3D-4E8B-9A51-2C7D8F0E1A33}
AppName=Junk to Shine
AppVersion={#Surum}
AppVerName=Junk to Shine {#Surum}
AppPublisher=Bogac Cavdar
DefaultDirName={autopf}\Junk to Shine
DefaultGroupName=Junk to Shine
DisableProgramGroupPage=yes
PrivilegesRequired=lowest
PrivilegesRequiredOverridesAllowed=dialog
OutputDir=..\build
OutputBaseFilename=JunkToShine-Kurulum
SetupIconFile=..\icon.ico
UninstallDisplayIcon={app}\icon.ico
WizardStyle=modern
Compression=lzma2/ultra64
SolidCompression=yes
ArchitecturesAllowed=x64compatible
ArchitecturesInstallIn64BitMode=x64compatible

[Languages]
Name: "turkish"; MessagesFile: "compiler:Languages\Turkish.isl"
Name: "english"; MessagesFile: "compiler:Default.isl"

[Tasks]
Name: "masaustu"; Description: "{cm:CreateDesktopIcon}"; GroupDescription: "{cm:AdditionalIcons}"

[Files]
Source: "{#Kaynak}\JunkToShine.exe"; DestDir: "{app}"; Flags: ignoreversion
Source: "{#Kaynak}\JunkToShine.pck"; DestDir: "{app}"; Flags: ignoreversion
Source: "..\icon.ico"; DestDir: "{app}"; Flags: ignoreversion

[Icons]
Name: "{group}\Junk to Shine"; Filename: "{app}\JunkToShine.exe"; IconFilename: "{app}\icon.ico"
Name: "{group}\{cm:UninstallProgram,Junk to Shine}"; Filename: "{uninstallexe}"
Name: "{autodesktop}\Junk to Shine"; Filename: "{app}\JunkToShine.exe"; IconFilename: "{app}\icon.ico"; Tasks: masaustu

[Run]
Filename: "{app}\JunkToShine.exe"; Description: "{cm:LaunchProgram,Junk to Shine}"; Flags: nowait postinstall skipifsilent
