import 'dart:convert';
import 'dart:io';

import 'package:path_provider/path_provider.dart';
import 'package:record/record.dart';

class VoiceRecorderUtil {
  static final AudioRecorder _recorder = AudioRecorder();
  static String? _currentPath;

  /// Start recording voice as .ogg (opus)
  static Future<void> startRecording() async {
    final hasPermission = await _recorder.hasPermission();
    if (!hasPermission) {
      throw Exception('Microphone permission not granted');
    }

    final dir = await getTemporaryDirectory();
    _currentPath =
        '${dir.path}/voice_${DateTime.now().millisecondsSinceEpoch}.ogg';

    await _recorder.start(
      RecordConfig(
        encoder: AudioEncoder.opus,
        bitRate: 64000,
        sampleRate: 16000,
      ),
      path: _currentPath!,
    );
  }

  /// Stop recording and return Base64 encoded audio
  static Future<String> stopAndEncode() async {
    final path = await _recorder.stop();

    final filePath = path ?? _currentPath;
    if (filePath == null) {
      throw Exception('Recording failed: no file path');
    }

    final file = File(filePath);
    if (!await file.exists()) {
      throw Exception('Recorded file not found');
    }

    final bytes = await file.readAsBytes();
    return base64Encode(bytes);
  }

  /// Safety cleanup
  static Future<void> dispose() async {
    await _recorder.dispose();
  }
}
