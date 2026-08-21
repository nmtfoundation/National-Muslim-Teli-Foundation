import 'dart:io';
import 'dart:typed_data';

import 'package:http/http.dart' as http;
import 'package:path_provider/path_provider.dart';

import '../../core/config/app_config.dart';

/// Text-to-speech via ElevenLabs.
class ElevenLabsService {
  ElevenLabsService(this._config, {http.Client? client})
      : _client = client ?? http.Client();

  final AppConfig _config;
  final http.Client _client;

  Future<File> synthesize(String text, {String languageCode = 'hi'}) async {
    if (!_config.hasElevenLabs) {
      throw StateError('ELEVENLABS_API_KEY is missing.');
    }

    final uri = Uri.parse(
      'https://api.elevenlabs.io/v1/text-to-speech/${_config.elevenLabsVoiceId}',
    );
    final response = await _client.post(
      uri,
      headers: {
        'xi-api-key': _config.elevenLabsApiKey,
        'Content-Type': 'application/json',
        'Accept': 'audio/mpeg',
      },
      body: '''
{
  "text": ${_jsonEscape(text)},
  "model_id": "eleven_multilingual_v2",
  "voice_settings": {"stability": 0.4, "similarity_boost": 0.8}
}
''',
    );
    if (response.statusCode >= 400) {
      throw Exception('ElevenLabs failed: ${response.body}');
    }
    return _writeTemp(response.bodyBytes);
  }

  String _jsonEscape(String text) =>
      '"${text.replaceAll('\\', '\\\\').replaceAll('"', '\\"').replaceAll('\n', '\\n')}"';

  Future<File> _writeTemp(Uint8List bytes) async {
    final dir = await getTemporaryDirectory();
    final file = File(
      '${dir.path}/tts-${DateTime.now().millisecondsSinceEpoch}.mp3',
    );
    await file.writeAsBytes(bytes, flush: true);
    return file;
  }
}
