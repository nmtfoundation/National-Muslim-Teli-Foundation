# OpenAI, Whisper, and ElevenLabs

API keys must never be committed. Pass them at build/run time or keep them only in Cloud Functions secrets.

## OpenAI (answer evaluation)

- Model: `gpt-4o-mini`
- Endpoint: `POST https://api.openai.com/v1/chat/completions`
- Returns JSON verdict: `correct` | `partially_correct` | `incorrect`

If no key is present, `OpenAiService` scores locally using expected answers and keywords (works for the demo chapter).

## OpenAI Whisper (speech to text)

- Model: `whisper-1`
- Endpoint: `POST https://api.openai.com/v1/audio/transcriptions`
- Language: `hi` or `en`

Student microphone audio is recorded as AAC/M4A, then sent as bytes. Production should call the `transcribeAudio` Cloud Function so the key stays on the server.

Without a key, the student can **type** the oral answer. The quiz still evaluates it.

## ElevenLabs (text to speech)

- Model: `eleven_multilingual_v2` (Hindi + English)
- Endpoint: `POST https://api.elevenlabs.io/v1/text-to-speech/{voiceId}`
- Default voice id: `JBFqnCBsd6RMkjVDRZzb` (override with `ELEVENLABS_VOICE_ID`)

If no ElevenLabs key is present, the app uses **on-device TTS** (`flutter_tts`) so Play / Pause / Replay still work.

## Dart defines

```bash
flutter run \
  --dart-define=OPENAI_API_KEY=sk-... \
  --dart-define=ELEVENLABS_API_KEY=... \
  --dart-define=ELEVENLABS_VOICE_ID=JBFqnCBsd6RMkjVDRZzb
```

## Production

Set `USE_CLOUD_FUNCTIONS=true` and `FUNCTIONS_BASE_URL` so the phone never embeds vendor keys.
