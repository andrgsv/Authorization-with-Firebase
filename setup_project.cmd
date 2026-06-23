@echo off
setlocal
cd /d "%~dp0"

set "FLUTTER=C:\develop\flutter\bin\flutter.bat"

if not exist "%FLUTTER%" (
  where flutter >nul 2>nul
  if errorlevel 1 (
    echo Flutter was not found.
    echo Expected path: C:\develop\flutter\bin\flutter.bat
    pause
    exit /b 1
  )
  set "FLUTTER=flutter"
)

echo Creating Flutter Android project...
call "%FLUTTER%" create --platforms=android --org=com.example --project-name=firebase_auth_app --no-pub .
if errorlevel 1 (
  echo Flutter project creation failed.
  pause
  exit /b 1
)

echo Copying application files...
copy /Y "project_files\main.dart" "lib\main.dart" >nul
copy /Y "project_files\pubspec.yaml" "pubspec.yaml" >nul
copy /Y "project_files\README.md" "README.md" >nul
if exist "test" rmdir /S /Q "test"

echo Configuring Firebase Gradle plugin...
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0configure_gradle.ps1"
if errorlevel 1 (
  echo Firebase Gradle configuration failed.
  pause
  exit /b 1
)

echo Loading packages...
call "%FLUTTER%" pub get
if errorlevel 1 (
  echo flutter pub get failed.
  pause
  exit /b 1
)

echo Place google-services.json into android\app\ before running the app.
echo.
echo DONE.
pause
