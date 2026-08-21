# Android APK build

## Prerequisites

- Flutter 3.32+ (`flutter doctor`)
- Android SDK (API 34+) and a JDK 17
- Accept Android licenses: `flutter doctor --android-licenses`

## Debug APK (sideload to a phone)

```bash
cd ai_teacher
flutter pub get
flutter build apk --debug
```

Output: `build/app/outputs/flutter-apk/app-debug.apk`

## Release APK (Play / school distribution)

1. Create an upload keystore (once):

```bash
keytool -genkey -v -keystore ~/ai-teacher-upload.jks -keyalg RSA -keysize 2048 -validity 10000 -alias upload
```

2. Add `android/key.properties` (do not commit):

```
storePassword=YOUR_STORE_PASSWORD
keyPassword=YOUR_KEY_PASSWORD
keyAlias=upload
storeFile=/absolute/path/to/ai-teacher-upload.jks
```

3. Wire signing in `android/app/build.gradle.kts` (replace the debug signingConfig in `release`).

4. Build:

```bash
flutter build apk --release \
  --dart-define=USE_FIREBASE=true \
  --dart-define=USE_CLOUD_FUNCTIONS=true \
  --dart-define=FUNCTIONS_BASE_URL=https://REGION-PROJECT.cloudfunctions.net
```

Prefer **App Bundle** for Play Store:

```bash
flutter build appbundle --release
```

Output: `build/app/outputs/bundle/release/app-release.aab`

## Split APKs per ABI (smaller files)

```bash
flutter build apk --split-per-abi --release
```

## Install on a device

```bash
adb install -r build/app/outputs/flutter-apk/app-release.apk
```

Microphone permission is requested the first time a student taps the mic.
