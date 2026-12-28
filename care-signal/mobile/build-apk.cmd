@echo off
setlocal
cd /d "%~dp0"
where flutter.bat >nul 2>&1 || goto fail
echo [1/4] Downloading Flutter packages...
call flutter.bat pub get || goto fail
echo [2/4] Checking survey logic...
call dart.bat --enable-asserts test\session_check.dart || goto fail
echo [3/4] Testing the app...
call flutter.bat test || goto fail
echo [4/4] Building Android demo APK...
call flutter.bat build apk --debug || goto fail
if not exist "build\app\outputs\flutter-apk\app-debug.apk" goto fail
echo SUCCESS: build\app\outputs\flutter-apk\app-debug.apk
explorer.exe /select,"%CD%\build\app\outputs\flutter-apk\app-debug.apk"
pause
exit /b 0
:fail
echo Build failed. Check flutter doctor. Remove private details before sharing errors.
pause
exit /b 1
