import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../models/chat_message.dart';
import '../services/chat_service.dart';
import '../utils/date_formatter.dart';
import '../utils/voice_recorder_util.dart';

class MessageInputVM extends ChangeNotifier {
  bool isRecording = false;
  late DateTime _recordStart;

  Future<void> startRecording() async {
    isRecording = true;
    _recordStart = DateTime.now();
    await VoiceRecorderUtil.startRecording();
    notifyListeners();
  }

  Future<void> stopRecording(String chatId) async {
    final base64 = await VoiceRecorderUtil.stopAndEncode();
    final duration = DateTime.now().difference(_recordStart).inSeconds;

    final msg = ChatMessage(
      senderId: FirebaseAuth.instance.currentUser!.uid,
      time: ChatDateFormatter.format(DateTime.now()),
      type: MessageType.voice,
      voiceBase64: base64,
      voiceDuration: duration,
    );

    ChatService.sendMessage(msg, chatId);
    isRecording = false;
    notifyListeners();
  }
  
}
