# DayKit

<img src="play-assets/daykit_icon_A_faithful_512.png" width="96" alt="DayKit-icoon">

DayKit is een Android-app voor je dag: een wekker die je agenda leest, plus timers, weer, een witgoed-planner en een rekenmachine. Home Assistant is optioneel.

De app staat nog niet in de Play Store. Tot die tijd installeer je hem zelf vanaf deze repository.

- Package: `com.dd.daykit`
- Minimaal: Android 8.0 (API 26)
- Huidige versie: 20

## Wat de app doet

- **Agenda-wekker.** DayKit leest de agenda's op je telefoon en zet je wekker op basis van je afspraken. Verschuift een afspraak, dan schuift het alarm mee.
- **Timers en stopwatch.** Meerdere timers tegelijk, elk met eigen geluid, volume en trilstand.
- **Witgoed-planner.** Reken uit wanneer de was of vaat klaar is, of hoe laat je moet starten om op tijd klaar te zijn.
- **Weer.** Verwachting, dagelijkse melding, waarschuwing bij slecht weer rond een afspraak, en een seintje bij een grote temperatuursprong.
- **Rekenmachine.** Gewoon bij de hand in dezelfde app.
- **Home Assistant (optioneel).** Koppelen met QR of code, scripts starten bij alarm of timer, aanwezigheid, uit-bed-check en wekgeluid via een speaker in huis.

Geen account, geen advertenties. Agenda-gegevens blijven op de telefoon. Locatie wordt alleen gebruikt voor het weer.

## App installeren vanaf git

Je hebt nodig:

- [Git](https://git-scm.com/)
- JDK 17 of nieuwer
- Android SDK (via [Android Studio](https://developer.android.com/studio) is het makkelijkst), met platform 35
- Een Android-telefoon met USB-debugging, of een emulator

### 1. Repository ophalen

```bash
git clone https://github.com/redubbledd1-ops/DayKit.git
cd DayKit
```

### 2. SDK-pad zetten

Kopieer het voorbeeldbestand en vul jouw SDK-pad in:

```bash
copy local.properties.example local.properties
```

Op Windows staat de SDK meestal hier:

```properties
sdk.dir=C\:\\Users\\JOUWNAAM\\AppData\\Local\\Android\\Sdk
```

Op macOS of Linux bijvoorbeeld:

```properties
sdk.dir=/Users/JOUWNAAM/Library/Android/sdk
```

Android Studio maakt `local.properties` ook zelf aan als je het project opent.

### 3. Debug-APK bouwen

Windows:

```bat
gradlew.bat assembleDebug
```

macOS of Linux:

```bash
chmod +x gradlew
./gradlew assembleDebug
```

De APK komt hier terecht:

```text
app/build/outputs/apk/debug/app-debug.apk
```

### 4. Op de telefoon zetten

Zet USB-debugging aan, sluit de telefoon aan, en installeer:

```bash
adb install -r app/build/outputs/apk/debug/app-debug.apk
```

Op Windows kun je ook dit script gebruiken; het bouwt en installeert in één keer:

```bat
scripts\install-debug.bat
```

Daarna DayKit openen. Bij de eerste start vraagt de app om agenda, meldingen, exacte alarmen en locatie. Zonder die rechten kunnen wekker en weer niet goed werken. Op veel telefoons moet je DayKit ook uitzonderen van batterijoptimalisatie, anders kan een alarm te laat of helemaal niet afgaan.

## Home Assistant (optioneel)

DayKit werkt zonder Home Assistant. Wil je de koppeling wel:

1. Kopieer `ha-integration/custom_components/daykit/` naar de `custom_components/` map van je Home Assistant-config.
2. Herstart Home Assistant.
3. Ga naar Instellingen → Apparaten & diensten → Integratie toevoegen → **DayKit**.
4. Koppel de app via Instellingen → Home Assistant, met QR-code of de 6-cijferige code.

Technische details staan in [`ha-integration/README.md`](ha-integration/README.md).

## Projectindeling

```text
app/                 Android-app
ha-integration/      Home Assistant custom integration
play-assets/         icoon- en screenshotmateriaal voor later in de Play Store
docs/                store-teksten
scripts/             lokale bouw- en installatiehulp
```

## Status

DayKit is bruikbaar, maar nog niet in de Play Store. Installeren gaat nu via deze git-repository en een zelfgebouwde APK. Feedback is welkom via [Issues](https://github.com/redubbledd1-ops/DayKit/issues).
