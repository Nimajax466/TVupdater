@echo off

:: Verification des droits administrateur, relance en admin si besoin
net session >nul 2>&1
if %errorlevel% neq 0 (
    powershell -NoProfile -Command "Start-Process -FilePath '%~f0' -Verb RunAs"
    exit /b
)

set "DEST=%TEMP%\TeamViewer_Setup_x64.exe"

curl.exe -L -o "%DEST%" "https://download.teamviewer.com/download/TeamViewer_Setup_x64.exe"
if not exist "%DEST%" (
    echo Echec du telechargement
    exit /b 1
)

start /wait "" "%DEST%" /S
del /f /q "%DEST%"

(goto) 2>nul & del "%~f0" & echo Mise a jour terminee & timeout /t 5 >nul