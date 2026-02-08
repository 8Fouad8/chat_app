import 'package:chat_app/firebase_options.dart';
import 'package:chat_app/screens/chat_screen.dart';
import 'package:chat_app/screens/home_page.dart';
import 'package:chat_app/screens/sign_in_page.dart';
import 'package:chat_app/screens/sign_up_page.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:device_preview/device_preview.dart';
import 'package:firebase_core/firebase_core.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  runApp(
    DevicePreview(
      builder: (context) => const RealChatApp(), // Wrap your app
    ),
  );
}

class RealChatApp extends StatelessWidget {
  const RealChatApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Chat App',
      // theme: ThemeData(
      //   useMaterial3: false,
      // ),
      routes: {
        SignInScreen.id: (context) => SignInScreen(),
        SignUpScreen.id: (context) => SignUpScreen(),
        HomeScreen.id: (context) => const HomeScreen(),
        ChatScreen.id: (context) => const ChatScreen(),
      },
      initialRoute: FirebaseAuth.instance.currentUser != null
          ? HomeScreen.id
          : SignUpScreen.id,
    );
  }
}
