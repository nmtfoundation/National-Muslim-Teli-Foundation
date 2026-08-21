# Deployment guide

## Environments

| Mode | How | Data | AI |
| --- | --- | --- | --- |
| Demo | `flutter run` (default) | In-memory + bundled chapter | Local keyword scoring + device TTS |
| Staging | Firebase test project + dart-defines | Firestore | Direct OpenAI/ElevenLabs or functions |
| Production | Release APK/AAB + Cloud Functions secrets | Firestore | Functions only |

## Checklist

1. Complete [FIREBASE_SETUP.md](FIREBASE_SETUP.md)
2. Keep vendor keys in Functions secrets ([AI_INTEGRATION.md](AI_INTEGRATION.md))
3. Deploy rules + functions + seed chapter
4. Build a signed Android artifact ([ANDROID_APK.md](ANDROID_APK.md))
5. Smoke-test:
   - Student: login → Plants Around Us → Play/Pause/Replay → 10 questions → score
   - Parent: daily time, score, weak chapters, trend
   - Admin: add chapter, add question, students, reports
6. Store the upload keystore offline. Rotate OpenAI/ElevenLabs keys if they ever leak into a client build.

## Hosting the docs site (optional)

This repository can still host a static site from the repo root. The mobile app lives in `/ai_teacher` and is not served by GitHub Pages.
