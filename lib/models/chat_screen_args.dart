import 'package:chat_app/models/user_model.dart';

class ChatScreenArgs {
  final String chatId;
  final UserModel user;

  ChatScreenArgs({
    required this.chatId,
    required this.user,
  });
}
