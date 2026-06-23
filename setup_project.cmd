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

echo Creating Android project files...
call "%FLUTTER%" create --platforms=android --no-pub .
if errorlevel 1 (
  echo Project creation failed.
  echo Make sure this folder is named user_profile_app.
  pause
  exit /b 1
)

echo Copying application files...
copy /Y "project_files\main.dart" "lib\main.dart" >nul
copy /Y "project_files\pubspec.yaml" "pubspec.yaml" >nul
if exist "test" rmdir /S /Q "test"

echo Loading packages...
call "%FLUTTER%" pub get
if errorlevel 1 (
  echo flutter pub get failed.
  pause
  exit /b 1
)

rmdir /S /Q "project_files"

echo.
echo DONE.
echo Open this folder in Android Studio:
echo %CD%
pause
