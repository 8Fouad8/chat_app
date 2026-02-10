import 'package:chat_app/constants.dart';
import 'package:chat_app/models/user_model.dart';

import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../../models/chat_message.dart';
import 'voice_bubble.dart';

class ChatBubble extends StatelessWidget {
  const ChatBubble({super.key, required this.message, required this.sender});
  final ChatMessage message;
  final UserModel sender;

  @override
  Widget build(BuildContext context) {
    final isMe =
        message.senderId == FirebaseAuth.instance.currentUser!.uid;

    if (message.type == MessageType.voice) {
      return VoiceBubble(message: message, isMe: isMe);
    }

    return Align(
      alignment: isMe ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 4, horizontal: 8),
        padding: const EdgeInsets.all(10),
        constraints: BoxConstraints(
          maxWidth: MediaQuery.of(context).size.width * 0.75,
        ),
        decoration: BoxDecoration(
          color: isMe ? AppColors.endGradient : Colors.white,
          borderRadius: BorderRadius.only(
            topLeft: const Radius.circular(8),
            topRight: const Radius.circular(8),
            bottomLeft:
                isMe ? const Radius.circular(8) : const Radius.circular(2),
            bottomRight:
                isMe ? const Radius.circular(2) : const Radius.circular(8),
          ),
        ),
        child: Column(
          crossAxisAlignment:
              isMe ? CrossAxisAlignment.end : CrossAxisAlignment.start,
          children: [
            // 👤 Sender name (only if not me)
            if (!isMe)
              Padding(
                padding: const EdgeInsets.only(bottom: 4),
                child: Text(
                  sender.userName,
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: AppColors.appBarBackground,
                  ),
                ),
              ),

            // 💬 Message text
            Text(
              message.text!,
              style: TextStyle(
                color: isMe ? Colors.white : Colors.black87,
                fontSize: 15,
              ),
            ),

            const SizedBox(height: 4),

            // ⏰ Time
            Text(
              message.time,
              style: TextStyle(
                fontSize: 11,
                color: isMe ? Colors.white70 : Colors.grey,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
