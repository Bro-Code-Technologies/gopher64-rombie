; The N64 engine's setup (Inno Setup 7): installs the download's files for the current Windows user, with no
; administrator, and registers the rombie-n64:// link the way the engine's own first run does. package.ps1 compiles it
; with the version and the staged files:
;   ISCC /DAppVersion=<version> /DStage=<staged folder> /O<output folder> rombie\setup.iss
#ifndef AppVersion
  #error AppVersion is not defined: build the setup with package.ps1
#endif
#ifndef Stage
  #error Stage is not defined: build the setup with package.ps1
#endif

[Setup]
; Fixed for good: a later setup finds the install by it, and a new one would install a second copy.
AppId={{D0CB1331-688F-4804-90D4-156DFF1915F1}
AppName=Rombie N64 Engine
AppVersion={#AppVersion}
VersionInfoVersion={#AppVersion}
AppPublisher=Bro Code Technologies LLC
AppPublisherURL=https://rombie.app
AppSupportURL=https://rombie.app/docs#n64
PrivilegesRequired=lowest
SetupArchitecture=x64
ArchitecturesAllowed=x64compatible
MinVersion=10.0
; A fixed folder, so an update lands where the link already points.
DefaultDirName={autopf}\Rombie N64 Engine
DisableDirPage=yes
DisableProgramGroupPage=yes
UninstallDisplayName=Rombie N64 Engine
UninstallDisplayIcon={app}\rombie-n64-engine.exe
OutputBaseFilename=rombie-n64-engine-setup
Compression=lzma2/ultra64
SolidCompression=yes
WizardStyle=modern
; The engine has no window, so Restart Manager can't ask it to close: once the player chooses to close it, force it.
CloseApplications=force
; Rombie starts the engine, never the setup.
RestartApplications=no

[Languages]
Name: "en"; MessagesFile: "compiler:Default.isl"

[Messages]
FinishedHeadingLabel=The N64 engine is set up
FinishedLabelNoIcons=Rombie starts it whenever you play an N64 game, so you never need to start it yourself. To remove it, use Installed apps in Windows Settings.

[Files]
Source: "{#Stage}\*"; DestDir: "{app}"; Flags: ignoreversion recursesubdirs createallsubdirs

[Registry]
; The values register (src/rombie.rs) writes, so running the engine by hand afterwards changes nothing.
Root: HKCU; Subkey: "Software\Classes\rombie-n64"; ValueType: string; ValueName: ""; ValueData: "URL:Rombie N64 Engine"; Flags: uninsdeletekey
Root: HKCU; Subkey: "Software\Classes\rombie-n64"; ValueType: string; ValueName: "URL Protocol"; ValueData: ""
Root: HKCU; Subkey: "Software\Classes\rombie-n64\DefaultIcon"; ValueType: string; ValueName: ""; ValueData: """{app}\rombie-n64-engine.exe"",0"
Root: HKCU; Subkey: "Software\Classes\rombie-n64\shell\open\command"; ValueType: string; ValueName: ""; ValueData: """{app}\rombie-n64-engine.exe"" --link ""%1"""

[UninstallDelete]
; The engine's log and settings. Development engines on other ports keep theirs in RombieN64-<port>, which stay.
Type: filesandordirs; Name: "{localappdata}\RombieN64"
