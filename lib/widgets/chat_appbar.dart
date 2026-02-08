import 'dart:convert';
import 'package:flutter/material.dart';
import '../../../models/user_model.dart';
import '../../../constants.dart';

class ChatAppBar extends StatelessWidget implements PreferredSizeWidget {
  final UserModel user;
  final VoidCallback onBack;

  const ChatAppBar({
    super.key,
    required this.user,
    required this.onBack,
  });

  @override
  Widget build(BuildContext context) {
    return AppBar(
      leading: IconButton(
        icon: const Icon(Icons.arrow_back, color: Colors.white),
        onPressed: onBack,
      ),
      backgroundColor: AppColors.appBarBackground,
      titleSpacing: 0,
      title: Row(
        children: [
          CircleAvatar(
            radius: 18,
            backgroundImage: user.profilePictureUrl.isEmpty
                ? null
                : MemoryImage(base64Decode(user.profilePictureUrl)),
          ),
          const SizedBox(width: 10),
          Text(
            user.userName,
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w500,
              color: Colors.white,
            ),
          ),
        ],
      ),
      actions: const [
        Icon(Icons.videocam, color: Colors.white),
        SizedBox(width: 16),
        Icon(Icons.call, color: Colors.white),
        SizedBox(width: 16),
        Icon(Icons.more_vert, color: Colors.white),
        SizedBox(width: 8),
      ],
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
