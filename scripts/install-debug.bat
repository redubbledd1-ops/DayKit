@echo off
setlocal
cd /d "%~dp0\.."

if not exist "local.properties" (
  echo local.properties is missing. Copy docs\local.properties.example and set sdk.dir.
  exit /b 1
)

echo Building debug APK...
call gradlew.bat assembleDebug
if errorlevel 1 exit /b %ERRORLEVEL%

set "APK=app\build\outputs\apk\debug\app-debug.apk"
if not exist "%APK%" (
  echo APK not found: %APK%
  exit /b 1
)

where adb >nul 2>&1
if errorlevel 1 (
  echo adb was not found. Put Android platform-tools on PATH, or install the APK yourself:
  echo %CD%\%APK%
  exit /b 1
)

echo Installing on the connected phone or emulator...
adb install -r "%APK%"
exit /b %ERRORLEVEL%
