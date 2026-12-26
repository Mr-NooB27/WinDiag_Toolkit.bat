@echo off
title IT Support Diagnostics & Cleanup Toolkit
color 0A

:MENU
cls
echo ========================================================
echo        IT SUPPORT DIAGNOSTICS ^& CLEANUP TOOLKIT
echo ========================================================
echo  [1] Run Network Repair (Flush DNS + Renew IP)
echo  [2] Test Internet ^& DNS Connectivity
echo  [3] Clear Windows Temp ^& Browser Cache Files
echo  [4] Generate System Health Report (Saved to Desktop)
echo  [5] Run System File Checker (Requires Admin)
echo  [6] Exit
echo ========================================================
set /p choice="Select an option (1-6): "

if "%choice%"=="1" goto NET_REPAIR
if "%choice%"=="2" goto NET_TEST
if "%choice%"=="3" goto CLEANUP
if "%choice%"=="4" goto SYS_REPORT
if "%choice%"=="5" goto SFC_SCAN
if "%choice%"=="6" exit
goto MENU

:NET_REPAIR
cls
echo [*] Flushing DNS Resolver Cache...
ipconfig /flushdns
echo [*] Releasing Current IP Address...
ipconfig /release
echo [*] Renewing IP Address...
ipconfig /renew
echo.
echo [+] Network repair completed!
pause
goto MENU

:NET_TEST
cls
echo [*] Testing Connectivity to Google DNS (8.8.8.8)...
ping -n 4 8.8.8.8
echo.
echo [*] Testing DNS Resolution (google.com)...
ping -n 4 google.com
echo.
pause
goto MENU

:CLEANUP
cls
echo [*] Cleaning User Temp Files...
del /s /f /q "%temp%\*.*" >nul 2>&1
for /d %%p in ("%temp%\*.*") do rmdir "%%p" /s /q >nul 2>&1
echo [*] Cleaning Windows System Temp Files...
del /s /f /q "C:\Windows\Temp\*.*" >nul 2>&1
echo.
echo [+] Cleanup completed!
pause
goto MENU

:SYS_REPORT
cls
set REPORT_PATH=%USERPROFILE%\Desktop\System_Health_Report.txt
echo [*] Gathering system diagnostics...
echo ======================================================== > "%REPORT_PATH%"
echo SYSTEM HEALTH REPORT - %DATE% %TIME% >> "%REPORT_PATH%"
echo ======================================================== >> "%REPORT_PATH%"
echo. >> "%REPORT_PATH%"
echo --- BASIC SYSTEM INFO --- >> "%REPORT_PATH%"
systeminfo | findstr /B /C:"Host Name" /C:"OS Name" /C:"OS Version" /C:"System Up Time" /C:"Total Physical Memory" >> "%REPORT_PATH%"
echo. >> "%REPORT_PATH%"
echo --- IP CONFIGURATION --- >> "%REPORT_PATH%"
ipconfig | findstr /C:"IPv4" /C:"Default Gateway" >> "%REPORT_PATH%"
echo. >> "%REPORT_PATH%"
echo --- DISK SPACE --- >> "%REPORT_PATH%"
wmic logicaldisk get caption,description,freespace,size >> "%REPORT_PATH%"
echo.
echo [+] Report saved to Desktop: System_Health_Report.txt
pause
goto MENU

:SFC_SCAN
cls
echo [*] Running System File Checker (sfc /scannow)...
echo [!] Note: Make sure you ran this script as Administrator.
sfc /scannow
pause
goto MENU
