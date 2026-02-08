

import 'dart:async';

import 'package:chat_app/models/user_model.dart';
import 'package:chat_app/screens/home_page.dart';

import 'package:chat_app/services/auth_service.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class EmailVerificationScreen extends StatefulWidget {
  const EmailVerificationScreen({super.key});

  @override
  State<EmailVerificationScreen> createState() => _EmailVerificationScreenState();
}

class _EmailVerificationScreenState extends State<EmailVerificationScreen> {


  late final Timer timer;

  @override
  void initState() {
    bool isUserVerified;
     timer = Timer.periodic(Duration(seconds: 3), (_)async{

      isUserVerified = await AuthService.checkIfUserVerified();
      print(isUserVerified);

      if(isUserVerified){
        // print("isverified");
        //Store user into firestore
        final user = UserModel(
          id: FirebaseAuth.instance.currentUser!.uid,
          userName: FirebaseAuth.instance.currentUser!.displayName!,
          email: FirebaseAuth.instance.currentUser!.email!, profilePictureUrl: '');
       await AuthService.saveUserIntoDatabase(user);
        timer.cancel();
        Navigator.pushNamedAndRemoveUntil(context, HomeScreen.id, (route) => false);
      }
    });

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircularProgressIndicator.adaptive(),
            Text("Waiting for verification")
          ],
        ),
      ),
    );
  }
}