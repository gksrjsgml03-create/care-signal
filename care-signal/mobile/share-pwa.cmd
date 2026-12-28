@echo off
setlocal
cd /d "%~dp0"
if not exist "build\care-signal-pwa\index.html" (
 echo Run build-pwa.cmd first
 pause
 exit /b 1
)
explorer.exe /select,"%CD%\build\care-signal-pwa"
start "" "https://app.netlify.com/drop"
