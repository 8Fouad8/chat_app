import 'package:chat_app/constants.dart';
import 'package:chat_app/models/chat_screen_args.dart';
import 'package:chat_app/vm/message_input_vm.dart';
import 'package:chat_app/widgets/chat_appbar.dart';
import 'package:chat_app/widgets/messages_list.dart';
import 'package:chat_app/widgets/message_input.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class ChatScreen extends StatelessWidget {
  const ChatScreen({super.key});
  static const String id = "chat_screen";

  @override
  Widget build(BuildContext context) {
    final args =
        ModalRoute.of(context)!.settings.arguments as ChatScreenArgs;

    return Scaffold(
      backgroundColor: AppColors.chatBackground,
      appBar: ChatAppBar(
        user: args.user,
        onBack: () => Navigator.pop(context),
      ),
      body: Column(
        children: [
          Expanded(child: MessagesList(chatId: args.chatId, sender: args.user,)),
ChangeNotifierProvider(
  create: (_) => MessageInputVM(),
  child: MessageInput(chatId: args.chatId),
)
        ],
      ),
    );
  }
}
