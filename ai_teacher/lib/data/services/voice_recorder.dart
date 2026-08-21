import 'dart:io';

import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:record/record.dart';

class VoiceRecorder {
  VoiceRecorder() : _recorder = AudioRecorder();

  final AudioRecorder _recorder;
  String? _path;

  Future<bool> hasPermission() async {
    final mic = await Permission.microphone.request();
    return mic.isGranted || await _recorder.hasPermission();
  }

  Future<void> start() async {
    final ok = await hasPermission();
    if (!ok) {
      throw StateError('Microphone permission denied');
    }
    final dir = await getTemporaryDirectory();
    _path = '${dir.path}/answer-${DateTime.now().millisecondsSinceEpoch}.m4a';
    await _recorder.start(
      const RecordConfig(encoder: AudioEncoder.aacLc),
      path: _path!,
    );
  }

  Future<File?> stop() async {
    final path = await _recorder.stop();
    if (path == null) return null;
    return File(path);
  }

  Future<void> dispose() => _recorder.dispose();
}
