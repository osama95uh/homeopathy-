!include "MUI2.nsh"

Unicode True
Name "HomeoCare Pro"
OutFile "HomeoCare Pro_1.0.0_x64-setup.exe"
InstallDir "$LOCALAPPDATA\Programs\HomeoCare Pro"
RequestExecutionLevel user

!define MUI_ICON "src-tauri\icons\icon.ico"
!define MUI_UNICON "src-tauri\icons\icon.ico"
!define MUI_FINISHPAGE_RUN "$INSTDIR\homeocare-pro.exe"

!insertmacro MUI_PAGE_WELCOME
!insertmacro MUI_PAGE_DIRECTORY
!insertmacro MUI_PAGE_INSTFILES
!insertmacro MUI_PAGE_FINISH

!insertmacro MUI_UNPAGE_CONFIRM
!insertmacro MUI_UNPAGE_INSTFILES

!insertmacro MUI_LANGUAGE "English"

Section "Install"
  SetOutPath "$INSTDIR"
  File "src-tauri\target\x86_64-pc-windows-msvc\release\homeocare-pro.exe"
  File "data\knowledge.db"

  CreateDirectory "$SMPROGRAMS\HomeoCare Pro"
  CreateShortcut "$SMPROGRAMS\HomeoCare Pro\HomeoCare Pro.lnk" "$INSTDIR\homeocare-pro.exe"
  CreateShortcut "$SMPROGRAMS\HomeoCare Pro\Uninstall.lnk" "$INSTDIR\Uninstall.exe"
  CreateShortcut "$DESKTOP\HomeoCare Pro.lnk" "$INSTDIR\homeocare-pro.exe"

  WriteUninstaller "$INSTDIR\Uninstall.exe"
  WriteRegStr HKCU "Software\Microsoft\Windows\CurrentVersion\Uninstall\HomeoCare Pro" "DisplayName" "HomeoCare Pro"
  WriteRegStr HKCU "Software\Microsoft\Windows\CurrentVersion\Uninstall\HomeoCare Pro" "UninstallString" '"$INSTDIR\Uninstall.exe"'
SectionEnd

Section "Uninstall"
  Delete "$DESKTOP\HomeoCare Pro.lnk"
  RMDir /r "$SMPROGRAMS\HomeoCare Pro"
  DeleteRegKey HKCU "Software\Microsoft\Windows\CurrentVersion\Uninstall\HomeoCare Pro"
  RMDir /r "$INSTDIR"
SectionEnd
