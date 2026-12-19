#!/bin/sh
set -eu
cd "$(dirname "$0")/.."

if [ ! -f local.properties ]; then
  echo "local.properties is missing. Copy docs/local.properties.example and set sdk.dir."
  exit 1
fi

chmod +x ./gradlew
./gradlew assembleDebug

APK="app/build/outputs/apk/debug/app-debug.apk"
if [ ! -f "$APK" ]; then
  echo "APK not found: $APK"
  exit 1
fi

if ! command -v adb >/dev/null 2>&1; then
  echo "adb was not found. Put Android platform-tools on PATH, or install the APK yourself:"
  echo "$(pwd)/$APK"
  exit 1
fi

adb install -r "$APK"
