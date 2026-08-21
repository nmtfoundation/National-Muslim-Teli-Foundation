# Folder structure

```
ai_teacher/
  android/                 # Gradle + AndroidManifest permissions
  ios/                     # Info.plist microphone usage
  lib/
    main.dart              # Firebase optional bootstrap
    app.dart               # GoRouter + MaterialApp
    firebase_options.dart  # Replace via flutterfire configure
    core/
      config/              # dart-define AppConfig
      constants/           # colors, copy, enums
      theme/               # child-friendly Material 3 theme
    data/
      models/              # students, chapters, questions, attempts, reports
      repositories/        # Firebase or in-memory implementations
      services/            # OpenAI, Whisper, ElevenLabs, TTS, mic
      seed/                # Class 1 EVS Plants Around Us
    presentation/
      providers/           # Riverpod
      screens/             # student / parent / admin
      widgets/             # large cartoon controls
  functions/               # Cloud Functions proxy + seed
  docs/                    # schema, Firebase, AI, APK, deploy
  assets/seed/             # bundled chapter JSON
  firestore.rules
  firestore.indexes.json
  firebase.json
```

Layers:

- **presentation** never calls HTTP vendors directly
- **repositories** choose Firebase vs demo store from `AppConfig`
- **services** wrap OpenAI / Whisper / ElevenLabs and degrade gracefully
