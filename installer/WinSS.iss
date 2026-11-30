#ifndef MyAppVersion
  #define MyAppVersion "0.7.6"
#endif
#define MyAppName "Ekran Alıntı Aracı"

[Setup]
AppId={{5A42D12E-AACD-40AF-B337-CFA99FB7EE42}
AppName={#MyAppName}
AppVersion={#MyAppVersion}
AppPublisher=Umay
AppPublisherURL=https://github.com/uurcanfdn1/umay-ekran-alinti-araci
AppSupportURL=https://github.com/uurcanfdn1/umay-ekran-alinti-araci/issues
DefaultDirName={localappdata}\Programs\WinSS
DefaultGroupName=Ekran Alıntı Aracı
UninstallDisplayName=Ekran Alıntı Aracı
UninstallDisplayIcon={app}\WinSS.exe
PrivilegesRequired=lowest
ArchitecturesAllowed=x64
MinVersion=10.0
DisableProgramGroupPage=yes
WizardStyle=modern
Compression=lzma2
SolidCompression=yes
CloseApplications=yes
RestartApplications=no
OutputDir=..\dist
OutputBaseFilename=Ekran-Alinti-Araci-v{#MyAppVersion}-Setup
SetupLogging=yes
SetupIconFile=..\assets\winss.ico

[Files]
Source: "..\build\WinSS.exe"; DestDir: "{app}"; Flags: ignoreversion

[InstallDelete]
Type: files; Name: "{autoprograms}\WinSS.lnk"

[Icons]
Name: "{autoprograms}\Ekran Alıntı Aracı"; Filename: "{app}\WinSS.exe"; WorkingDir: "{app}"

[Run]
Filename: "{app}\WinSS.exe"; Description: "Ekran Alıntı Aracı ayarlarını aç"; Flags: nowait postinstall skipifsilent
