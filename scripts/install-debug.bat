@echo off
setlocal
cd /d "%~dp0\.."

if not exist "local.properties" (
  echo local.properties ontbreekt. Kopieer local.properties.example en vul sdk.dir in.
  exit /b 1
)

echo Bouwen van debug-APK...
call gradlew.bat assembleDebug
if errorlevel 1 exit /b %ERRORLEVEL%

set "APK=app\build\outputs\apk\debug\app-debug.apk"
if not exist "%APK%" (
  echo APK niet gevonden: %APK%
  exit /b 1
)

where adb >nul 2>&1
if errorlevel 1 (
  echo adb niet gevonden. Zet Android platform-tools op PATH, of installeer de APK zelf:
  echo %CD%\%APK%
  exit /b 1
)

echo Installeren op aangesloten telefoon of emulator...
adb install -r "%APK%"
exit /b %ERRORLEVEL%
