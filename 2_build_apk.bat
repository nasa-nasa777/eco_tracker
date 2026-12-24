@echo off
rem Builds the APK. Output goes to logs\build.txt
cd /d "%~dp0"
if not exist logs mkdir logs
if not exist release mkdir release
set PATH=D:\Flutter\flutter_windows_3.47.3-stable\flutter\bin;%PATH%
set APK=build\app\outputs\flutter-apk\app-release.apk

if not exist android\app\google-services.json (
  echo STOP: android\app\google-services.json not found.
  pause
  exit /b 1
)
rem Remove the old APK so that a failed build cannot look successful.
if exist %APK% del %APK%
echo Building, please wait. Do not close the window...
call flutter build apk --release > logs\build.txt 2>&1
if exist %APK% (
  copy /y %APK% release\EcoTracker.apk >nul
  echo OK: release\EcoTracker.apk
  echo RESULT OK >> logs\build.txt
) else (
  echo FAILED, see logs\build.txt
  echo RESULT FAILED >> logs\build.txt
)
pause
