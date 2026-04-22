; WiFiQRCodeGen Installer Script
; This script creates an installer for the WiFi QR Code Generator WPF application

!include "MUI2.nsh"

; General Configuration
Name "WiFi QR Code Generator"
OutFile "WiFiQRCodeGen_Installer.exe"
Unicode True
InstallDir "$PROGRAMFILES\WiFiQRCodeGen"
InstallDirRegKey HKCU "Software\WiFiQRCodeGen" ""
RequestExecutionLevel admin

; Modern UI Configuration
!define MUI_ABORTWARNING
!define MUI_ICON "${NSISDIR}\Contrib\Graphics\Icons\modern-install.ico"
!define MUI_UNICON "${NSISDIR}\Contrib\Graphics\Icons\modern-uninstall.ico"

; Pages
!insertmacro MUI_PAGE_WELCOME
!insertmacro MUI_PAGE_DIRECTORY
!insertmacro MUI_PAGE_INSTFILES
!insertmacro MUI_PAGE_FINISH

!insertmacro MUI_UNPAGE_WELCOME
!insertmacro MUI_UNPAGE_CONFIRM
!insertmacro MUI_UNPAGE_INSTFILES
!insertmacro MUI_UNPAGE_FINISH

; Languages
!insertmacro MUI_LANGUAGE "English"

; Installer Section
Section "Install" SecInstall
    SetOutPath "$INSTDIR"
    File /r "bin\Debug\net10.0-windows\*.*"

    ; Create desktop shortcut
    CreateShortCut "$DESKTOP\WiFi QR Code Generator.lnk" "$INSTDIR\WiFiQRCodeGen.exe" "" "$INSTDIR\WiFiQRCodeGen.exe" 0

    ; Create start menu entries
    CreateDirectory "$SMPROGRAMS\WiFi QR Code Generator"
    CreateShortCut "$SMPROGRAMS\WiFi QR Code Generator\WiFi QR Code Generator.lnk" "$INSTDIR\WiFiQRCodeGen.exe" "" "$INSTDIR\WiFiQRCodeGen.exe" 0
    CreateShortCut "$SMPROGRAMS\WiFi QR Code Generator\Uninstall.lnk" "$INSTDIR\Uninstall.exe" "" "$INSTDIR\Uninstall.exe" 0

    ; Registry information for add/remove programs
    WriteRegStr HKLM "Software\Microsoft\Windows\CurrentVersion\Uninstall\WiFiQRCodeGen" "DisplayName" "WiFi QR Code Generator"
    WriteRegStr HKLM "Software\Microsoft\Windows\CurrentVersion\Uninstall\WiFiQRCodeGen" "UninstallString" "$INSTDIR\Uninstall.exe"
    WriteRegStr HKLM "Software\Microsoft\Windows\CurrentVersion\Uninstall\WiFiQRCodeGen" "QuietUninstallString" "$INSTDIR\Uninstall.exe /S"
    WriteRegStr HKLM "Software\Microsoft\Windows\CurrentVersion\Uninstall\WiFiQRCodeGen" "InstallLocation" "$INSTDIR"
    WriteRegStr HKLM "Software\Microsoft\Windows\CurrentVersion\Uninstall\WiFiQRCodeGen" "DisplayIcon" "$INSTDIR\WiFiQRCodeGen.exe"
    WriteRegStr HKLM "Software\Microsoft\Windows\CurrentVersion\Uninstall\WiFiQRCodeGen" "Publisher" "Your Name"
    WriteRegStr HKLM "Software\Microsoft\Windows\CurrentVersion\Uninstall\WiFiQRCodeGen" "HelpLink" "https://github.com/yourusername/WiFiQRCodeGen"
    WriteRegStr HKLM "Software\Microsoft\Windows\CurrentVersion\Uninstall\WiFiQRCodeGen" "URLUpdateInfo" "https://github.com/yourusername/WiFiQRCodeGen"
    WriteRegStr HKLM "Software\Microsoft\Windows\CurrentVersion\Uninstall\WiFiQRCodeGen" "URLInfoAbout" "https://github.com/yourusername/WiFiQRCodeGen"
    WriteRegStr HKLM "Software\Microsoft\Windows\CurrentVersion\Uninstall\WiFiQRCodeGen" "DisplayVersion" "1.0.0"
    WriteRegDWORD HKLM "Software\Microsoft\Windows\CurrentVersion\Uninstall\WiFiQRCodeGen" "NoModify" 1
    WriteRegDWORD HKLM "Software\Microsoft\Windows\CurrentVersion\Uninstall\WiFiQRCodeGen" "NoRepair" 1
    WriteRegDWORD HKLM "Software\Microsoft\Windows\CurrentVersion\Uninstall\WiFiQRCodeGen" "EstimatedSize" 1024 ; Approximate size in KB

    ; Create uninstaller
    WriteUninstaller "$INSTDIR\Uninstall.exe"
SectionEnd

; Uninstaller Section
Section "Uninstall"
    ; Remove files
    Delete "$INSTDIR\WiFiQRCodeGen.exe"
    Delete "$INSTDIR\WiFiQRCodeGen.dll"
    Delete "$INSTDIR\WiFiQRCodeGen.pdb"
    Delete "$INSTDIR\WiFiQRCodeGen.deps.json"
    Delete "$INSTDIR\WiFiQRCodeGen.runtimeconfig.json"
    Delete "$INSTDIR\QRCoder.dll"
    Delete "$INSTDIR\Uninstall.exe"

    ; Remove shortcuts
    Delete "$DESKTOP\WiFi QR Code Generator.lnk"
    Delete "$SMPROGRAMS\WiFi QR Code Generator\WiFi QR Code Generator.lnk"
    Delete "$SMPROGRAMS\WiFi QR Code Generator\Uninstall.lnk"
    RMDir "$SMPROGRAMS\WiFi QR Code Generator"

    ; Remove directories
    RMDir "$INSTDIR"

    ; Remove registry keys
    DeleteRegKey HKLM "Software\Microsoft\Windows\CurrentVersion\Uninstall\WiFiQRCodeGen"
    DeleteRegKey HKCU "Software\WiFiQRCodeGen"
SectionEnd