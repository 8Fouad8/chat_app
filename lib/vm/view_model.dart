import 'dart:io';
import 'package:chat_app/models/chat_message.dart';
import 'package:chat_app/models/user_model.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import '../utils/image_utils.dart';
final vm = ViewModel();

class ViewModel {
  ValueNotifier<List<UserModel>> users = ValueNotifier([]);
  List<ChatMessage> messages = [];

  Future<void> pickAndUploadProfilePic(String userId) async {
    final picker = ImagePicker();
    final pickedFile =
        await picker.pickImage(source: ImageSource.gallery);

    if (pickedFile == null) return;

    File imageFile = File(pickedFile.path);

    // Compress
    final compressed = await ImageUtils.compressImage(imageFile);

    // Encode
    final base64Image =
        await ImageUtils.encodeToBase64(compressed);

    // Upload to Firestore
    await FirebaseFirestore.instance
        .collection('users')
        .doc(userId)
        .update({
      'profilePictureUrl': base64Image,
    });
  }

}
