#ifndef MyAppVersion
  #define MyAppVersion "0.7.5"
#endif
#define MyAppName "WinSS"

[Setup]
AppId={{5A42D12E-AACD-40AF-B337-CFA99FB7EE42}
AppName={#MyAppName}
AppVersion={#MyAppVersion}
AppPublisher=Umay
AppPublisherURL=https://github.com/uurcanfdn1/umay-ekran-alinti-araci
AppSupportURL=https://github.com/uurcanfdn1/umay-ekran-alinti-araci/issues
DefaultDirName={localappdata}\Programs\WinSS
DefaultGroupName=WinSS
UninstallDisplayName=WinSS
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
OutputBaseFilename=Umay-WinSS-v{#MyAppVersion}-Setup
SetupLogging=yes
SetupIconFile=..\assets\winss.ico

[Files]
Source: "..\build\WinSS.exe"; DestDir: "{app}"; Flags: ignoreversion

[Icons]
Name: "{autoprograms}\WinSS"; Filename: "{app}\WinSS.exe"; WorkingDir: "{app}"

[Run]
Filename: "{app}\WinSS.exe"; Description: "WinSS ayarlarÄ±nÄ± aÃ§"; Flags: nowait postinstall skipifsilent
