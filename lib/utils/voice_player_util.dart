import 'dart:convert';
import 'dart:io';
import 'package:audioplayers/audioplayers.dart';
import 'package:path_provider/path_provider.dart';

class VoicePlayerUtil {
  static final AudioPlayer _player = AudioPlayer();

  static Future<void> playBase64(String base64) async {
    final bytes = base64Decode(base64);
    final dir = await getTemporaryDirectory();

    final file = File('${dir.path}/play_voice.ogg');
    await file.writeAsBytes(bytes);

    await _player.play(DeviceFileSource(file.path));
  }
}
