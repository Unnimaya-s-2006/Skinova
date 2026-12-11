
import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_skinova_/Login/login.dart';
import 'package:flutter_skinova_/welcome%20screen/welcome_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {

  final Color primaryColor = const Color(0xFF5B263F);

  @override
  void initState() {
    super.initState();

    // Navigate to Login after 3 seconds

    Timer(const Duration(seconds: 3), () {

      if (!mounted) return;

      Navigator.pushReplacement(
        context,

        MaterialPageRoute(
          builder: (context) => const WelcomeScreen(),
        ),
      );
    });
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      backgroundColor: primaryColor,

      body: SafeArea(

        child: Column(
          children: [

            // CENTER CONTENT

            Expanded(
              child: Center(

                child: Column(
                  mainAxisSize: MainAxisSize.min,

                  children: [

                    // LOGO CONTAINER

                    Container(
                      height: 68,
                      width: 68,

                      decoration: BoxDecoration(
                        color: Colors.white,

                        borderRadius: BorderRadius.circular(17),
                      ),

                      child: Center(

                        child: Stack(
                          alignment: Alignment.center,

                          children: [

                            Icon(
                              Icons.shield_outlined,
                              size: 34,
                              color: primaryColor,
                            ),

                            Positioned(
                              top: 24,

                              child: Icon(
                                Icons.add,
                                size: 14,
                                color: primaryColor,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),

                    const SizedBox(height: 14),

                    // APP NAME

                    const Text(
                      "Skinova",

                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                        letterSpacing: 0.3,
                      ),
                    ),

                    const SizedBox(height: 6),

                    // PROJECT DESCRIPTION

                    const Text(
                      "Early Skin Lesion & Dermatological\nTriage Assistant",

                      textAlign: TextAlign.center,

                      style: TextStyle(
                        fontSize: 10,
                        color: Colors.white,
                        height: 1.5,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // BOTTOM LOADING INDICATOR

            Padding(
              padding: const EdgeInsets.only(bottom: 12),

              child: Column(
                children: [

                  Container(
                    height: 4,
                    width: 135,

                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),

                  const SizedBox(height: 10),

                  // MEDICAL DISCLAIMER

                  const Text(
                    "Preliminary AI screening support - Not a medical diagnosis",

                    textAlign: TextAlign.center,

                    style: TextStyle(
                      fontSize: 8,
                      color: Colors.white70,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
