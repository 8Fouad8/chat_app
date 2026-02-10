import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:provider/provider.dart';

import '../../../models/chat_message.dart';
import '../../../services/chat_service.dart';
import '../../../utils/date_formatter.dart';
import '../../../constants.dart';
import '../../../vm/message_input_vm.dart';

class MessageInput extends StatefulWidget {
  final String chatId;

  const MessageInput({super.key, required this.chatId});

  @override
  State<MessageInput> createState() => _MessageInputState();
}

class _MessageInputState extends State<MessageInput> {
  final TextEditingController controller = TextEditingController();

  void sendTextMessage() {
    final text = controller.text.trim();
    if (text.isEmpty) return;

    final message = ChatMessage(
      senderId: FirebaseAuth.instance.currentUser!.uid,
      time: ChatDateFormatter.format(DateTime.now()),
      type: MessageType.text,
      text: text,
    );

    ChatService.sendMessage(message, widget.chatId);
    controller.clear();
  }

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<MessageInputVM>();
    final hasText = controller.text.trim().isNotEmpty;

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
                      onChanged: (_) => setState(() {}),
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

          /// SEND TEXT
          if (hasText)
            IconButton.filled(
              padding: const EdgeInsets.all(10),
              style: ButtonStyle(
                backgroundColor: WidgetStateProperty.all(
                  AppColors.appBarBackground,
                ),
              ),
              icon: const Icon(Icons.send, color: Colors.white),
              onPressed: sendTextMessage,
            )

          /// VOICE RECORD
          else
            IconButton.filled(
              padding: const EdgeInsets.all(10),
              style: ButtonStyle(
                backgroundColor: WidgetStateProperty.all(
                  vm.isRecording
                      ? Colors.red
                      : AppColors.appBarBackground,
                ),
              ),
              icon: Icon(
                vm.isRecording ? Icons.stop : Icons.mic,
                color: Colors.white,
              ),
              onPressed: () async {
                if (!vm.isRecording) {
                  await vm.startRecording();
                } else {
                  await vm.stopRecording(widget.chatId);
                }
              },
            ),
        ],
      ),
    );
  }
}
