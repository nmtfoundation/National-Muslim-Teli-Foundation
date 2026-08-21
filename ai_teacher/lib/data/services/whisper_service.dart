import 'dart:convert';
import 'dart:typed_data';

import 'package:http/http.dart' as http;

import '../../core/config/app_config.dart';

/// Speech-to-text via OpenAI Whisper.
class WhisperService {
  WhisperService(this._config, {http.Client? client})
      : _client = client ?? http.Client();

  final AppConfig _config;
  final http.Client _client;

  Future<String> transcribeBytes(
    Uint8List bytes, {
    String filename = 'answer.m4a',
    String language = 'hi',
  }) async {
    if (!_config.hasOpenAi) {
      throw StateError(
        'OPENAI_API_KEY is missing. Demo typing fallback should be used.',
      );
    }

    if (_config.useCloudFunctions && _config.functionsBaseUrl.isNotEmpty) {
      final response = await _client.post(
        Uri.parse('${_config.functionsBaseUrl}/transcribeAudio'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'audioBase64': base64Encode(bytes),
          'filename': filename,
          'language': language,
        }),
      );
      if (response.statusCode >= 400) {
        throw Exception('Whisper function failed: ${response.body}');
      }
      final data = jsonDecode(response.body) as Map<String, dynamic>;
      return data['text'] as String? ?? '';
    }

    final request = http.MultipartRequest(
      'POST',
      Uri.parse('https://api.openai.com/v1/audio/transcriptions'),
    );
    request.headers['Authorization'] = 'Bearer ${_config.openAiApiKey}';
    request.fields['model'] = 'whisper-1';
    request.fields['language'] = language == 'hi' ? 'hi' : 'en';
    request.files.add(
      http.MultipartFile.fromBytes('file', bytes, filename: filename),
    );
    final streamed = await request.send();
    final body = await streamed.stream.bytesToString();
    if (streamed.statusCode >= 400) {
      throw Exception('Whisper failed: $body');
    }
    final data = jsonDecode(body) as Map<String, dynamic>;
    return data['text'] as String? ?? '';
  }
}
