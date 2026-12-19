# DayKit

<img src="docs/play-assets/daykit_icon_A_faithful_512.png" width="96" alt="DayKit icon">

**[Download the latest APK](https://github.com/redubbledd1-ops/DayKit/releases/latest/download/DayKit.apk)** · [All downloads](https://github.com/redubbledd1-ops/DayKit/releases/latest)

DayKit is an Android toolkit for your day: a calendar-aware alarm clock, plus timers, weather, an appliance planner, and a calculator. Home Assistant pairing is optional.

The app is not on the Play Store yet. Download the latest APK above, or build it yourself from this repository.

- Package: `com.dd.daykit`
- Minimum: Android 8.0 (API 26)
- Current version: 20

## What it does

- **Calendar alarms.** DayKit reads the calendars on your phone and sets your alarm around upcoming appointments. If a meeting moves, the alarm moves with it.
- **Timers and stopwatch.** Run several timers at once, each with its own sound, volume, and vibration.
- **Appliance planner.** See when a wash or dishwasher cycle will finish, or work backwards from the time you want it done.
- **Weather.** Forecast, daily notification, a warning when bad weather overlaps a calendar appointment, and an alert for a sharp temperature change.
- **Calculator.** A simple calculator in the same app.
- **Home Assistant (optional).** Pair with a QR code or setup code, run scripts when an alarm or timer fires, use presence and out-of-bed checks, and play the wake-up sound on a speaker in the house.

No account, no ads. Calendar data stays on the phone. Location is used only for the weather forecast.

## Install the APK

1. Download [DayKit.apk](https://github.com/redubbledd1-ops/DayKit/releases/latest/download/DayKit.apk).
2. Open the file on your phone.
3. If Android asks, allow installs from this source.
4. Open DayKit and grant calendar, notifications, exact alarms, and location.

## Build from source

You need:

- [Git](https://git-scm.com/)
- JDK 17 or newer
- Android SDK, preferably via [Android Studio](https://developer.android.com/studio), with platform 35
- An Android phone with USB debugging, or an emulator

### 1. Clone the repository

```bash
git clone https://github.com/redubbledd1-ops/DayKit.git
cd DayKit
```

### 2. Point Gradle at your SDK

Copy the example file and fill in your SDK path:

```bash
copy docs/local.properties.example local.properties
```

On Windows the SDK is usually here:

```properties
sdk.dir=C\:\\Users\\YOURNAME\\AppData\\Local\\Android\\Sdk
```

On macOS or Linux, for example:

```properties
sdk.dir=/Users/YOURNAME/Library/Android/sdk
```

Android Studio also creates `local.properties` when you open the project.

### 3. Build a debug APK

Windows:

```bat
gradlew.bat assembleDebug
```

macOS or Linux:

```bash
chmod +x gradlew
./gradlew assembleDebug
```

The APK is written to:

```text
app/build/outputs/apk/debug/app-debug.apk
```

### 4. Install it on the phone

Enable USB debugging, connect the phone, then install:

```bash
adb install -r app/build/outputs/apk/debug/app-debug.apk
```

On Windows you can also build and install in one step:

```bat
scripts\install-debug.bat
```

Open DayKit after installing. On first launch the app asks for calendar, notifications, exact alarms, and location. Without those permissions, alarms and weather cannot work reliably. On many phones you also need to exclude DayKit from battery optimization, otherwise an alarm can fire late or not at all.

## Home Assistant (optional)

DayKit works without Home Assistant. To pair it:

1. Copy `ha-integration/custom_components/daykit/` into the `custom_components/` folder of your Home Assistant config.
2. Restart Home Assistant.
3. Go to Settings → Devices & services → Add integration → **DayKit**.
4. Pair the app from Settings → Home Assistant, using the QR code or the 6-digit code.

Technical details are in [`ha-integration/README.md`](ha-integration/README.md).

## Project layout

```text
app/                 Android app
ha-integration/      Home Assistant custom integration
docs/                store copy, Play Store assets, SDK example file
scripts/             local build and install helpers
```

## Status

DayKit is usable, but not on the Play Store yet. The latest APK is on the [downloads page](https://github.com/redubbledd1-ops/DayKit/releases/latest). Feedback is welcome in [Issues](https://github.com/redubbledd1-ops/DayKit/issues).
