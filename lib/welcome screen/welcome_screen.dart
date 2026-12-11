
import 'package:flutter/material.dart';
import 'package:flutter_skinova_/HomePage/home.dart';
import 'package:flutter_skinova_/Login/login.dart';
import 'package:flutter_skinova_/Register/register.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  final Color primaryColor = const Color(0xFF451329);

  final Color backgroundColor = const Color(0xFFFAF7F8);

  // NAVIGATION FUNCTIONS

  void openLogin(BuildContext context) {

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const Login(),
      ),
    );
  }

  void openRegister(BuildContext context) {

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const Register(),
      ),
    );
  }

  void openHome(BuildContext context) {

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const HomePage(),
      ),
    );
  }

  // FEATURE ITEM

  Widget featureItem(
    IconData icon,
    String title,
  ) {

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),

      child: Row(
        children: [

          Icon(
            icon,
            size: 15,
            color: primaryColor,
          ),

          const SizedBox(width: 11),

          Expanded(
            child: Text(
              title,

              style: const TextStyle(
                fontSize: 10,
                color: Colors.black87,
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: backgroundColor,

      body: SafeArea(

        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: 15,
            vertical: 12,
          ),

          child: Column(
            children: [

              // TOP HEADER

              Row(
                children: [

                  // LOGO

                  Container(
                    height: 28,
                    width: 28,

                    decoration: BoxDecoration(
                      color: primaryColor,
                      borderRadius: BorderRadius.circular(8),
                    ),

                    child: const Icon(
                      Icons.health_and_safety_outlined,
                      color: Colors.white,
                      size: 19,
                    ),
                  ),

                  const SizedBox(width: 7),

                  const Text(
                    "Skinova",

                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                    ),
                  ),

                  const Spacer(),

                  // EXPLORE APP

                  GestureDetector(
                    onTap: () {
                      openHome(context);
                    },

                    child: const Text(
                      "Explore app",

                      style: TextStyle(
                        fontSize: 9,
                        color: Colors.black87,
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 45),

              // WELCOME ILLUSTRATION

              Container(
                height: 139,
                width: double.infinity,

                decoration: BoxDecoration(
                  color: const Color(0xFFF0E5D0),

                  borderRadius: BorderRadius.circular(17),

                  border: Border.all(
                    color: const Color(0xFFE3D5C0),
                  ),
                ),

                clipBehavior: Clip.antiAlias,

                child: Image.asset(
                  'assets/welcome_illustration.png',

                  fit: BoxFit.contain,

                  errorBuilder: (context, error, stackTrace) {

                    return Center(
                      child: Icon(
                        Icons.health_and_safety_outlined,
                        size: 75,
                        color: primaryColor,
                      ),
                    );
                  },
                ),
              ),

              const SizedBox(height: 14),

              // MAIN HEADING

              const Align(
                alignment: Alignment.centerLeft,

                child: Text(
                  "Early skin checks,\nmade calm and clear",

                  style: TextStyle(
                    fontSize: 19,
                    fontWeight: FontWeight.bold,
                    height: 1.2,
                    color: Colors.black87,
                  ),
                ),
              ),

              const SizedBox(height: 7),

              // DESCRIPTION

              const Text(
                "Screen skin spots in seconds with AI-guided photo "
                "checks, visual Grad-CAM insights, and nearby "
                "dermatologist referrals.",

                style: TextStyle(
                  fontSize: 10,
                  color: Colors.black54,
                  height: 1.45,
                ),
              ),

              const SizedBox(height: 14),

              // FEATURE CARD

              Container(
                width: double.infinity,

                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 3,
                ),

                decoration: BoxDecoration(
                  color: Colors.white,

                  borderRadius: BorderRadius.circular(17),

                  border: Border.all(
                    color: const Color(0xFFE5DDDF),
                  ),
                ),

                child: Column(
                  children: [

                    featureItem(
                      Icons.camera_alt_outlined,
                      "Guided photo quality & clarity check",
                    ),

                    const Divider(
                      height: 1,
                      color: Color(0xFFEAE3E5),
                    ),

                    featureItem(
                      Icons.biotech_outlined,
                      "Risk-based triage with Grad-CAM explanation",
                    ),

                    const Divider(
                      height: 1,
                      color: Color(0xFFEAE3E5),
                    ),

                    featureItem(
                      Icons.add_box_outlined,
                      "Direct clinic & dermatologist booking",
                    ),
                  ],
                ),
              ),

              const Spacer(),

              // CREATE ACCOUNT BUTTON

              SizedBox(
                width: double.infinity,
                height: 39,

                child: ElevatedButton(
                  onPressed: () {
                    openRegister(context);
                  },

                  style: ElevatedButton.styleFrom(
                    backgroundColor: primaryColor,
                    foregroundColor: Colors.white,
                    elevation: 0,

                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(25),
                    ),
                  ),

                  child: const Text(
                    "Create Account",

                    style: TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 7),

              // SIGN IN BUTTON

              SizedBox(
                width: double.infinity,
                height: 39,

                child: OutlinedButton(
                  onPressed: () {
                    openLogin(context);
                  },

                  style: OutlinedButton.styleFrom(
                    foregroundColor: Colors.black87,

                    backgroundColor: Colors.white,

                    side: const BorderSide(
                      color: Color(0xFFE5DDDF),
                    ),

                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(25),
                    ),
                  ),

                  child: const Text(
                    "Sign In",

                    style: TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 11),

              // MEDICAL DISCLAIMER

              const Text(
                "Preliminary AI screening support only · Not a medical diagnosis",

                textAlign: TextAlign.center,

                style: TextStyle(
                  fontSize: 8,
                  color: Colors.black54,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
