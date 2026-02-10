import 'package:chat_app/models/user_model.dart';
import 'package:flutter/material.dart';
import 'package:chat_app/services/chat_service.dart';
import 'package:chat_app/models/chat_message.dart';
import 'chat_bubble.dart';

class MessagesList extends StatelessWidget {
  final String chatId;
  final UserModel sender;
  const MessagesList({super.key, required this.chatId, required this.sender});

  @override
  Widget build(BuildContext context) {
    return StreamBuilder(
      stream: ChatService.getMessages(chatId),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }
        if (snapshot.hasError) {
          return Center(child: Text("Error: ${snapshot.error}"));
        }
        if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
          return const Center(child: Text("No messages yet"));
        }

        return ListView.builder(
          padding: const EdgeInsets.all(12),
          itemCount: snapshot.data!.docs.length,
          itemBuilder: (context, index) {
            final msg = ChatMessage.fromMap(
              snapshot.data!.docs[index].data() as Map<String, dynamic>,
            );
            return ChatBubble(message: msg, sender: sender);
          },
        );
      },
    );
  }
}
