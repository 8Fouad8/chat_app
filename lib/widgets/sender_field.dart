import 'package:chat_app/utils/date_formatter.dart';
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../../../models/chat_message.dart';
import '../../../services/chat_service.dart';
import '../../../constants.dart';

class MessageInput extends StatefulWidget {
  final String chatId;

  const MessageInput({super.key, required this.chatId});

  @override
  State<MessageInput> createState() => _MessageInputState();
}

class _MessageInputState extends State<MessageInput> {
  final TextEditingController controller = TextEditingController();

  void sendMessage() {
    if (controller.text.trim().isEmpty) return;

    final message = ChatMessage(
      text: controller.text.trim(),
      senderId: FirebaseAuth.instance.currentUser!.uid,
      time: ChatDateFormatter.format(DateTime.now()),
         
    );

    ChatService.sendMessage(message, widget.chatId);
    controller.clear();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
      child: Row(
        children: [
          Expanded(
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(24),
              ),
              child: Row(
                children: [
                  const Icon(Icons.emoji_emotions_outlined, color: Colors.grey),
                  const SizedBox(width: 8),
                  Expanded(
                    child: TextField(
                      controller: controller,
                      decoration: const InputDecoration(
                        hintText: "Message",
                        border: InputBorder.none,
                      ),
                    ),
                  ),
                  const Icon(Icons.attach_file, color: Colors.grey),
                  const SizedBox(width: 6),
                  const Icon(Icons.camera_alt, color: Colors.grey),
                ],
              ),
            ),
          ),
          const SizedBox(width: 8),
          controller.text.trim().isEmpty
              ? IconButton.filled(onPressed: () {
                
                
              },icon: const Icon(Icons.mic, color: Colors.grey))
              :
          IconButton.filled(
            padding: const EdgeInsets.all(10),
            style: ButtonStyle(
              backgroundColor:
                  WidgetStateProperty.all(AppColors.appBarBackground),
            ),
            icon: const Icon(Icons.send, color: Colors.white),
            onPressed: sendMessage,
          ),
        ],
      ),
    );
  }
}
