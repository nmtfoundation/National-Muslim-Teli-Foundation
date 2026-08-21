# AI Teacher for Class 1

Mobile-first Flutter app that acts as a personal teacher: it reads the chapter aloud, asks oral / MCQ / true-false questions, listens to spoken answers, scores them with AI, explains mistakes, and builds progress reports for students, parents, and school admins.

First demo: **EVS · Class 1 · Plants Around Us** (10 questions, Hindi + English).

## Run (demo mode, no keys)

```bash
cd ai_teacher
flutter pub get
flutter run
```

Demo logins (password `demo1234`):

| Role | Email |
| --- | --- |
| Student | student@demo.com |
| Parent | parent@demo.com |
| Admin | admin@demo.com |

Without API keys the app still works: device TTS reads the chapter, oral answers can be typed, and scoring uses keyword matching.

## Production keys

See [docs/AI_INTEGRATION.md](docs/AI_INTEGRATION.md), [docs/FIREBASE_SETUP.md](docs/FIREBASE_SETUP.md), [docs/ANDROID_APK.md](docs/ANDROID_APK.md), [docs/DEPLOYMENT.md](docs/DEPLOYMENT.md), [docs/FIRESTORE_SCHEMA.md](docs/FIRESTORE_SCHEMA.md), and [docs/ARCHITECTURE.md](docs/ARCHITECTURE.md).

```bash
flutter run \
  --dart-define=OPENAI_API_KEY=sk-... \
  --dart-define=ELEVENLABS_API_KEY=... \
  --dart-define=USE_FIREBASE=true
```

## Stack

- Flutter (Android, iOS, web)
- Firebase Auth + Cloud Firestore
- OpenAI GPT (evaluation) + Whisper (speech-to-text)
- ElevenLabs (Hindi/English TTS) with on-device TTS fallback

## Features

1. Chapter reader with Play / Pause / Replay
2. Question session (oral, MCQ, true/false)
3. Voice answer evaluation (Correct / Partially correct / Incorrect + explanation)
4. Progress tracking (date, chapter, attempts, score, time)
5. Parent dashboard (daily time, score %, weak chapters, trend)
6. Admin: add chapters/questions, list students, view reports
