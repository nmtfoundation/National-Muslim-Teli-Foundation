import 'package:flutter_tts/flutter_tts.dart';
import 'package:just_audio/just_audio.dart';

import '../../core/config/app_config.dart';
import 'elevenlabs_service.dart';

class TtsController {
  TtsController(this._config, this._elevenLabs);

  final AppConfig _config;
  final ElevenLabsService _elevenLabs;
  final FlutterTts _deviceTts = FlutterTts();
  final AudioPlayer _player = AudioPlayer();
  bool _playing = false;
  bool _paused = false;

  bool get isPlaying => _playing && !_paused;
  bool get isPaused => _paused;

  Future<void> speak(String text, {required bool hindi}) async {
    await stop();
    _playing = true;
    _paused = false;
    if (_config.hasElevenLabs) {
      try {
        final file = await _elevenLabs.synthesize(
          text,
          languageCode: hindi ? 'hi' : 'en',
        );
        await _player.setFilePath(file.path);
        await _player.play();
        _playing = false;
        return;
      } catch (_) {
        // Fall through to on-device TTS.
      }
    }
    await _deviceTts.setLanguage(hindi ? 'hi-IN' : 'en-IN');
    await _deviceTts.setSpeechRate(0.42);
    await _deviceTts.setPitch(1.05);
    await _deviceTts.speak(text);
  }

  Future<void> pause() async {
    _paused = true;
    await _player.pause();
    await _deviceTts.pause();
  }

  Future<void> resume() async {
    _paused = false;
    if (_config.hasElevenLabs && _player.audioSource != null) {
      await _player.play();
    } else {
      await _deviceTts.speak(''); // no-op if engine does not support resume
    }
  }

  Future<void> stop() async {
    _playing = false;
    _paused = false;
    await _player.stop();
    await _deviceTts.stop();
  }

  Future<void> dispose() async {
    await stop();
    await _player.dispose();
    await _deviceTts.stop();
  }
}
