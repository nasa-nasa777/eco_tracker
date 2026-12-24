@echo off
rem Creates the local Git history by project parts and opens the project in VS Code.
cd /d "%~dp0"
if not exist logs mkdir logs
set LOG=logs\git.txt
echo === identity > %LOG%
git --version >> %LOG% 2>&1
git config --global user.name >> %LOG% 2>&1
if errorlevel 1 (
  echo NO IDENTITY >> %LOG%
  goto open
)
if exist .git (
  echo ALREADY A REPOSITORY >> %LOG%
  goto report
)
git init -b main >> %LOG% 2>&1

call :save "Set up Flutter project and Android configuration" .gitignore pubspec.yaml pubspec.lock analysis_options.yaml android docs
call :save "Add data models and statistics with achievements" lib/models
call :save "Add theme, error mapping and shared utilities" lib/utils
call :save "Add Kazakh, Russian and English localization" l10n.yaml lib/l10n
call :save "Add air quality API client with Retrofit and Dio" lib/services/air_quality_api.dart lib/services/air_quality_api.g.dart lib/services/dio_client.dart lib/repositories/air_quality_repository.dart
call :save "Add Firebase auth, Firestore repositories and security rules" lib/repositories firestore.rules
call :save "Add push notifications and local preferences services" lib/services
call :save "Add Cubits for auth, actions, profile, air and settings" lib/bloc
call :save "Add screens, widgets and animations" lib
call :save "Add unit tests for statistics and air quality" test
call :save "Add README and helper scripts" README.md 1_check.bat 2_build_apk.bat 3_install.bat 4_git.bat

:report
echo === log >> %LOG%
git log --oneline >> %LOG% 2>&1
echo === status >> %LOG%
git status --short >> %LOG% 2>&1
echo === files >> %LOG%
git ls-files >> %LOG% 2>&1
:open
echo === END >> %LOG%
start "" "%LOCALAPPDATA%\Programs\Microsoft VS Code\Code.exe" "%~dp0."
type %LOG%
exit /b

:save
set MSG=%~1
:next
shift
if "%~1"=="" goto commit
git add -- "%~1" >> %LOG% 2>&1
goto next
:commit
git commit -q -m "%MSG%" >> %LOG% 2>&1
exit /b
