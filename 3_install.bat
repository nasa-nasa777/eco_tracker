@echo off
rem Installs the APK on the connected phone and starts it.
cd /d "%~dp0"
set ADB=%LOCALAPPDATA%\Android\sdk\platform-tools\adb.exe
set LOG=logs\install.txt

echo Waiting for the phone...
"%ADB%" devices -l > %LOG% 2>&1
"%ADB%" install -r release\EcoTracker.apk >> %LOG% 2>&1
"%ADB%" shell monkey -p kz.uib.eco_tracker -c android.intent.category.LAUNCHER 1 >> %LOG% 2>&1
type %LOG%
pause
