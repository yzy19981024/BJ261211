#define MyAppName "一方报价管理系统"
#define MyAppVersion "1.0.0"
[Setup]
AppId={{C68D4E8B-7E8B-4C5D-A8D8-BA0A10000001}}
AppName={#MyAppName}
AppVersion={#MyAppVersion}
DefaultDirName={autopf}\BJ261211
DefaultGroupName={#MyAppName}
OutputDir=dist
OutputBaseFilename=BJ261211_Windows_Setup
Compression=lzma2
SolidCompression=yes
WizardStyle=modern
PrivilegesRequired=lowest
Uninstallable=yes
; 用户数据继续存放在 %LOCALAPPDATA%\QuoteLookup，卸载时不删除。
[Files]
Source: "dist\BJ261211\*"; DestDir: "{app}"; Flags: recursesubdirs createallsubdirs
[Icons]
Name: "{group}\一方报价管理系统"; Filename: "{app}\BJ261211.exe"
Name: "{autodesktop}\一方报价管理系统"; Filename: "{app}\BJ261211.exe"
[Run]
Filename: "{app}\BJ261211.exe"; Description: "启动一方报价管理系统"; Flags: postinstall nowait skipifsilent
