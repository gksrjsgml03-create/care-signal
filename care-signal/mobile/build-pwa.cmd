@echo off
setlocal
cd /d "%~dp0"
call flutter.bat build web --release --no-web-resources-cdn || goto fail
node tool/package-pwa.cjs || goto fail
call share-pwa.cmd
exit /b 0
:fail
pause
exit /b 1
