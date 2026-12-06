@echo off
setlocal
title Lab Startup Entry Cleanup

echo This script removes ONE per-user startup value used by the lab.
echo.
echo Registry key:
echo   HKCU\Software\Microsoft\Windows\CurrentVersion\Run
echo Value name:
echo   WindowsUpdateHelper
echo.
echo It will NOT delete the Run key or other startup entries.
echo.

reg query "HKCU\Software\Microsoft\Windows\CurrentVersion\Run" /v "WindowsUpdateHelper" >nul 2>&1
if errorlevel 1 (
    echo The value "WindowsUpdateHelper" was not found. Nothing to remove.
    echo.
    pause
    exit /b 0
)

set /p "CONFIRM=Type YES to remove this exact value: "
if /I not "%CONFIRM%"=="YES" (
    echo Cancelled. No changes were made.
    pause
    exit /b 0
)

reg delete "HKCU\Software\Microsoft\Windows\CurrentVersion\Run" /v "WindowsUpdateHelper" /f
if errorlevel 1 (
    echo Removal failed. Check the message above.
    pause
    exit /b 1
)

echo.
echo Removed the "WindowsUpdateHelper" startup value.
echo The Run registry key and all other values were left untouched.
pause
exit /b 0
