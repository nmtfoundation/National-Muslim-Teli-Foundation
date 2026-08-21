# Firebase setup

1. Create a Firebase project at https://console.firebase.google.com
2. Enable **Authentication → Email/Password**
3. Create Firestore in production (or test) mode, then deploy rules from this repo
4. Enable Storage if you plan to archive student audio
5. Add Android app with package `com.aiteacher.ai_teacher`
6. Add iOS app with bundle `com.aiteacher.aiTeacher`
7. Download:
   - `android/app/google-services.json`
   - `ios/Runner/GoogleService-Info.plist`
8. Run FlutterFire CLI:

```bash
dart pub global activate flutterfire_cli
cd ai_teacher
flutterfire configure --project YOUR_PROJECT_ID
```

This overwrites `lib/firebase_options.dart` with real keys (safe to commit; they are client IDs, not OpenAI secrets).

9. Create demo users in Authentication with emails:
   - `student@demo.com`
   - `parent@demo.com`
   - `admin@demo.com`

Then copy each Auth UID into Firestore `students` / `parents` / `admins` documents (same document ID as the UID). Update the parent `childIds` array to the student UID.

10. Deploy rules, indexes, and functions:

```bash
cd ai_teacher
npm install -g firebase-tools
firebase login
firebase use --add   # select the project
cd functions && npm install && cd ..
firebase deploy --only firestore:rules,firestore:indexes,functions,storage
```

11. Set function secrets (never put these in the Flutter app for production):

```bash
firebase functions:secrets:set OPENAI_API_KEY
firebase functions:secrets:set ELEVENLABS_API_KEY
firebase functions:secrets:set ELEVENLABS_VOICE_ID
```

12. Seed the Plants Around Us chapter:

```bash
export GOOGLE_APPLICATION_CREDENTIALS=/absolute/path/to/serviceAccount.json
node functions/seed.js
```

13. Run the app against Firebase:

```bash
flutter run --dart-define=USE_FIREBASE=true \
  --dart-define=USE_CLOUD_FUNCTIONS=true \
  --dart-define=FUNCTIONS_BASE_URL=https://REGION-PROJECT.cloudfunctions.net
```

Until Firebase is configured, the app runs fully in **demo mode** with local seed data.
