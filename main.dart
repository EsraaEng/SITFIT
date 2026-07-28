import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'profile.dart';
import 'Stretching.dart';
import 'settings.dart';
import 'challanges.dart';
import 'editprofile.dart';

void main() async {

  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: const FirebaseOptions(
      apiKey: "AIzaSyBs52SpliVut29xPf14pbBRyCEB84wjsyA",
      authDomain: "flutter-project-confrence.firebaseapp.com",
      projectId: "flutter-project-confrence",
      storageBucket: "flutter-project-confrence.firebasestorage.app",
      messagingSenderId: "962094715431",
      appId: "1:962094715431:web:094fdf2c305dd8cab77402",
    ),
  );
  runApp(Root());
}

class Root extends StatelessWidget {
  const Root({super.key});

  @override
  Widget build(BuildContext context) {
    return  MaterialApp(
      debugShowCheckedModeBanner: false,
      //home: profile(userId: "MsHmzsYfGlPZpzn5u98E") 
      //home: EditProfileScreen(userId: "MsHmzsYfGlPZpzn5u98E")
       home: StretchesScreen() 
      ) ;
  }
}