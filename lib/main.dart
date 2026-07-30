import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart'; // ملف الإعدادات الناتج عن flutterfire configure
import 'screens/login_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,);

   await Firebase.initializeApp(
    options:  FirebaseOptions(
      apiKey: "AIzaSyBs52SpliVut29xPf14pbBRyCEB84wjsyA",
      authDomain: "flutter-project-confrence.firebaseapp.com",
      projectId: "flutter-project-confrence",
      storageBucket: "flutter-project-confrence.firebasestorage.app",
      messagingSenderId: "962094715431",
      appId: "1:962094715431:web:094fdf2c305dd8cab77402",
    ));
  
  runApp(const SitFitApp());
}

class SitFitApp extends StatelessWidget {
  const SitFitApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'SitFit',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        scaffoldBackgroundColor: const Color(0xFFF4F6F9),
      ),
      home: const LoginScreen(),
    );
  }
}