#!/bin/sh
set -eu
cd "$(dirname "$0")/.."

if [ ! -f local.properties ]; then
  echo "local.properties ontbreekt. Kopieer local.properties.example en vul sdk.dir in."
  exit 1
fi

chmod +x ./gradlew
./gradlew assembleDebug

APK="app/build/outputs/apk/debug/app-debug.apk"
if [ ! -f "$APK" ]; then
  echo "APK niet gevonden: $APK"
  exit 1
fi

if ! command -v adb >/dev/null 2>&1; then
  echo "adb niet gevonden. Zet Android platform-tools op PATH, of installeer de APK zelf:"
  echo "$(pwd)/$APK"
  exit 1
fi

adb install -r "$APK"
