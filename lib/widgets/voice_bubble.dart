import 'package:chat_app/constants.dart';
import 'package:flutter/material.dart';
import '../models/chat_message.dart';
import '../utils/voice_player_util.dart';

class VoiceBubble extends StatelessWidget {
  final ChatMessage message;
  final bool isMe;

  const VoiceBubble({super.key, required this.message, required this.isMe});

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: isMe ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        margin: const EdgeInsets.symmetric(vertical: 4),
        decoration: BoxDecoration(
          color: isMe ? AppColors.endGradient : Colors.grey[300],
                  borderRadius: BorderRadius.only(
                          topLeft: const Radius.circular(16),
                          topRight: const Radius.circular(16),
                          bottomLeft: isMe ? const Radius.circular(16) : const Radius.circular(2),
                          bottomRight: isMe ? const Radius.circular(2) : const Radius.circular(16),
                        ),        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            IconButton(
              icon: const Icon(Icons.play_arrow),
              color: Colors.white,
              onPressed: () {
                VoicePlayerUtil.playBase64(message.voiceBase64!);
              },
            ),
            Text(
              '${message.voiceDuration}s',
              style: const TextStyle(color: Colors.white),
            ),
          ],
        ),
      ),
    );
  }
}
