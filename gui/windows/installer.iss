; Inno Setup script: per-user install (no admin prompt) with Start menu shortcut.
; Build: iscc /DVersion=0.1.0 installer.iss  (expects ffmpeg.exe and ffprobe.exe in ..\target\release)

[Setup]
AppName=TG Compress
AppVersion={#Version}
AppPublisher=Sajjad Saharkhan
DefaultDirName={autopf}\TG Compress
DefaultGroupName=TG Compress
PrivilegesRequired=lowest
OutputDir=..\dist
OutputBaseFilename=TG-Compress-Setup-{#Version}-x64
ArchitecturesAllowed=x64compatible
ArchitecturesInstallIn64BitMode=x64compatible
UninstallDisplayIcon={app}\tg-compress.exe
Compression=lzma2
SolidCompression=yes

[Files]
Source: "..\target\release\tg-compress.exe"; DestDir: "{app}"
Source: "..\target\release\ffmpeg.exe"; DestDir: "{app}"
Source: "..\target\release\ffprobe.exe"; DestDir: "{app}"

[Icons]
Name: "{group}\TG Compress"; Filename: "{app}\tg-compress.exe"
Name: "{autodesktop}\TG Compress"; Filename: "{app}\tg-compress.exe"; Tasks: desktopicon

[Tasks]
Name: "desktopicon"; Description: "Create a desktop shortcut"

[Run]
Filename: "{app}\tg-compress.exe"; Description: "Launch TG Compress"; Flags: nowait postinstall skipifsilent
