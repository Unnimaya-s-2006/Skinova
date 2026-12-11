
import 'package:flutter/material.dart';
import 'package:flutter_skinova_/Appoinment/Appoinment.dart';
import 'package:flutter_skinova_/Login/login.dart';
import 'package:flutter_skinova_/Results/splash%20screen/splash_screen.dart';
import 'package:flutter_skinova_/welcome%20screen/welcome_screen.dart';


void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,

      title: 'Skinova',

      theme: ThemeData(
        primaryColor: const Color(0xFF451329),

        scaffoldBackgroundColor:
            const Color(0xFFFAF7F8),

        useMaterial3: true,
      ),

      home: SplashScreen(),
    );
  }
}
