import 'dart:convert';

import 'package:chat_app/constants.dart';
import 'package:chat_app/models/user_model.dart';
import 'package:chat_app/vm/view_model.dart';
import 'package:flutter/material.dart';

class UserCard extends StatelessWidget {
  const UserCard({super.key, required this.user});
final UserModel user ; 
  @override
  Widget build(BuildContext context) {    
    return Container(
            padding: EdgeInsets.symmetric(horizontal: 12, vertical: 5),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              color: Colors.white,
            ),
            child: Row(
              children: [
                InkWell(
             onTap: () {
    vm.pickAndUploadProfilePic(user.id);
  },
    child: Stack(
      children: [
        Container(
          decoration: BoxDecoration(
            border: Border.all(width: 2, color: AppColors.brightGreen),
            shape: BoxShape.circle,
          ),
          child: CircleAvatar(
            radius: 30,
            backgroundColor: Colors.grey.shade200,
            backgroundImage: user.profilePictureUrl.isEmpty
                ? null
                : MemoryImage(
                    base64Decode(user.profilePictureUrl),
                  ),
            child: user.profilePictureUrl.isEmpty
                ? Text(
                    user.userName.substring(0, 1).toUpperCase(),
                    style: TextStyle(
                      fontSize: 22,
                      color: AppColors.appBarBackground,
                      fontWeight: FontWeight.bold,
                    ),
                  )
                : null,
          ),
        ),
        Positioned(
          bottom: 0,
          right: 0,
          child: Icon(Icons.circle, size: 15, color: Colors.green),
        ),
      ],
    ),
  ),
                const SizedBox(width: 12,),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(user.userName,style: TextStyle(fontWeight: FontWeight.bold,fontSize: 18),),
                    Row(
                      spacing: 4,
                      children: [
                        Icon(Icons.email_outlined,color: Colors.grey.shade600, size: 17,),
                        Text(user.email,style: TextStyle(color: Colors.grey.shade600),),
                      ],
                    ),
                    Row(
                      spacing: 4,
                          children: [
                            Icon(Icons.circle, size: 10,color: Colors.green,),
                            Text("Available to chat",style: TextStyle(fontStyle: FontStyle.italic,color: Colors.grey.shade600,fontSize: 14),)
                          ],
                      ),
                  ],
                ),
                Spacer(),
                Column(
                  children: [
                   Text("now",style: TextStyle(color: Colors.black54),),
                   Container(
                    padding: EdgeInsets.all(5),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: Colors.green,
                    ),
                    child: Icon(Icons.messenger_outline_rounded,color: Colors.white,size: 20,)
                    )
                  ],
                )
              ],
            ),
          );
  }
}