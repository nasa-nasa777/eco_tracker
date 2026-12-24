@echo off
rem Packages, code generation, analysis and tests. Output goes to logs\check.txt
cd /d "%~dp0"
if not exist logs mkdir logs
set LOG=logs\check.txt
set PATH=D:\Flutter\flutter_windows_3.47.3-stable\flutter\bin;%PATH%

echo Working, this takes a few minutes. Do not close the window...
echo === pub get > %LOG%
call flutter pub get >> %LOG% 2>&1
echo === gen-l10n >> %LOG%
call flutter gen-l10n >> %LOG% 2>&1
echo === build_runner >> %LOG%
call dart run build_runner build >> %LOG% 2>&1
echo === analyze >> %LOG%
call flutter analyze >> %LOG% 2>&1
echo === test >> %LOG%
call flutter test >> %LOG% 2>&1
echo === devices >> %LOG%
call flutter devices >> %LOG% 2>&1
echo === END >> %LOG%

echo.
echo Done. Log: %LOG%
pause
