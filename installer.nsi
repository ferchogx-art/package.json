!include "MUI2.nsh"

Name "POS 58mm"
OutFile "dist\POS-58mm-Setup-1.0.0.exe"
InstallDir "$LOCALAPPDATA\POS 58mm"
InstallDirRegKey HKCU "Software\POS 58mm" "InstallDir"
RequestExecutionLevel user

!define MUI_ABORTWARNING

!insertmacro MUI_PAGE_WELCOME
!insertmacro MUI_PAGE_DIRECTORY
!insertmacro MUI_PAGE_INSTFILES
!insertmacro MUI_PAGE_FINISH

!insertmacro MUI_LANGUAGE "Spanish"

Section "Principal"
  SetOutPath "$INSTDIR"
  File /r "dist\win-unpacked\*"

  WriteRegStr HKCU "Software\POS 58mm" "InstallDir" "$INSTDIR"
  WriteUninstaller "$INSTDIR\Uninstall.exe"

  CreateDirectory "$SMPROGRAMS\POS 58mm"
  CreateShortCut "$SMPROGRAMS\POS 58mm\POS 58mm.lnk" "$INSTDIR\POS 58mm.exe"
  CreateShortCut "$DESKTOP\POS 58mm.lnk" "$INSTDIR\POS 58mm.exe"
  CreateShortCut "$SMPROGRAMS\POS 58mm\Desinstalar POS 58mm.lnk" "$INSTDIR\Uninstall.exe"
SectionEnd

Section "Uninstall"
  Delete "$DESKTOP\POS 58mm.lnk"
  Delete "$SMPROGRAMS\POS 58mm\POS 58mm.lnk"
  Delete "$SMPROGRAMS\POS 58mm\Desinstalar POS 58mm.lnk"
  RMDir "$SMPROGRAMS\POS 58mm"

  Delete "$INSTDIR\Uninstall.exe"
  RMDir /r "$INSTDIR"

  DeleteRegKey HKCU "Software\POS 58mm"
SectionEnd
