
import 'package:flutter/material.dart';
import 'package:flutter_skinova_/Register/register.dart';
import 'package:flutter_skinova_/navigation/main_navigation.dart';
import 'package:flutter_skinova_/resetpassword/reset_password.dart';


class Login extends StatefulWidget {
  const Login({super.key});

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {

  final emailcontroller = TextEditingController();
  final passwordcontroller = TextEditingController();

  final formkey = GlobalKey<FormState>();

  bool isPasswordVisible = false;

  final Color primaryColor = const Color(0xFF451329);
  final Color backgroundColor = const Color(0xFFFAF7F8);

  @override
  void dispose() {
    emailcontroller.dispose();
    passwordcontroller.dispose();
    super.dispose();
  }

  void loginUser() {
    if (formkey.currentState!.validate()) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Login details validated successfully"),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: backgroundColor,

      body: SafeArea(

        child: LayoutBuilder(
          builder: (context, constraints) {

            return SingleChildScrollView(

              child: ConstrainedBox(
                constraints: BoxConstraints(
                  minHeight: constraints.maxHeight,
                ),

                child: IntrinsicHeight(

                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 16,
                    ),

                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,

                      children: [

                        // LOGO SECTION

                        Row(
                          children: [

                            Container(
                              height: 26,
                              width: 26,

                              decoration: BoxDecoration(
                                color: primaryColor,
                                borderRadius: BorderRadius.circular(8),
                              ),

                              child: const Icon(
                                Icons.health_and_safety,
                                color: Colors.white,
                                size: 19,
                              ),
                            ),

                            const SizedBox(width: 8),

                            const Text(
                              "Skinova",
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w500,
                                color: Colors.black87,
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(height: 12),

                        // WELCOME TEXT

                        const Text(
                          "Welcome back",
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF191919),
                          ),
                        ),

                        const SizedBox(height: 3),

                        const Text(
                          "Sign in to access your skin assessments, "
                          "follow-up reminders, and triage history.",

                          style: TextStyle(
                            fontSize: 10,
                            color: Colors.black54,
                            height: 1.5,
                          ),
                        ),

                        const SizedBox(height: 85),

                        // LOGIN FORM CARD

                        Container(
                          padding: const EdgeInsets.all(12),

                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(
                              color: const Color(0xFFE7E0E2),
                            ),
                          ),

                          child: Form(
                            key: formkey,

                            child: Column(
                              crossAxisAlignment:
                                  CrossAxisAlignment.start,

                              children: [

                                // EMAIL LABEL

                                const Text(
                                  "Email address",
                                  style: TextStyle(
                                    fontSize: 10,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),

                                const SizedBox(height: 5),

                                // EMAIL FIELD

                                TextFormField(
                                  controller: emailcontroller,

                                  keyboardType:
                                      TextInputType.emailAddress,

                                  style: const TextStyle(fontSize: 11),

                                  decoration: InputDecoration(
                                    hintText: "maya.patel@example.org",
                                    hintStyle: const TextStyle(
                                      fontSize: 10,
                                      color: Colors.black54,
                                    ),

                                    filled: true,
                                    fillColor: const Color(0xFFF7F2F3),

                                    contentPadding:
                                        const EdgeInsets.symmetric(
                                      horizontal: 12,
                                      vertical: 12,
                                    ),

                                    border: OutlineInputBorder(
                                      borderRadius:
                                          BorderRadius.circular(9),
                                      borderSide: const BorderSide(
                                        color: Color(0xFFE5DADD),
                                      ),
                                    ),

                                    enabledBorder: OutlineInputBorder(
                                      borderRadius:
                                          BorderRadius.circular(9),
                                      borderSide: const BorderSide(
                                        color: Color(0xFFE5DADD),
                                      ),
                                    ),

                                    focusedBorder: OutlineInputBorder(
                                      borderRadius:
                                          BorderRadius.circular(9),
                                      borderSide: BorderSide(
                                        color: primaryColor,
                                      ),
                                    ),
                                  ),

                                  validator: (value) {
                                    if (value == null ||
                                        value.isEmpty) {
                                      return "Please enter your email";
                                    }

                                    if (!RegExp(
                                      r'^[^@]+@[^@]+\.[^@]+',
                                    ).hasMatch(value)) {
                                      return "Enter a valid email address";
                                    }

                                    return null;
                                  },
                                ),

                                const SizedBox(height: 10),

                                // PASSWORD LABEL AND FORGOT PASSWORD

                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,

                                  children: [

                                    const Text(
                                      "Password",
                                      style: TextStyle(
                                        fontSize: 10,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),

                                    GestureDetector(
                                      onTap: () {
                                      Navigator.push(
    context,
    MaterialPageRoute(
      builder: (context) => const ResetPassword(),
    ),
  );
                                      },

                                      child: Text(
                                        "Forgot password?",
                                        style: TextStyle(
                                          fontSize: 9,
                                          fontWeight: FontWeight.bold,
                                          color: primaryColor,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),

                                const SizedBox(height: 5),

                                // PASSWORD FIELD

                                TextFormField(
                                  controller: passwordcontroller,

                                  obscureText: !isPasswordVisible,

                                  style: const TextStyle(fontSize: 11),

                                  decoration: InputDecoration(
                                    hintText: "Enter your password",

                                    hintStyle: const TextStyle(
                                      fontSize: 10,
                                      color: Colors.black54,
                                    ),

                                    filled: true,
                                    fillColor: const Color(0xFFF7F2F3),

                                    contentPadding:
                                        const EdgeInsets.symmetric(
                                      horizontal: 12,
                                      vertical: 12,
                                    ),

                                    suffixIcon: IconButton(
                                      onPressed: () {
                                        setState(() {
                                          isPasswordVisible =
                                              !isPasswordVisible;
                                        });
                                      },

                                      icon: Icon(
                                        isPasswordVisible
                                            ? Icons.visibility
                                            : Icons.visibility_off,

                                        size: 17,
                                        color: Colors.black54,
                                      ),
                                    ),

                                    border: OutlineInputBorder(
                                      borderRadius:
                                          BorderRadius.circular(9),
                                      borderSide: const BorderSide(
                                        color: Color(0xFFE5DADD),
                                      ),
                                    ),

                                    enabledBorder: OutlineInputBorder(
                                      borderRadius:
                                          BorderRadius.circular(9),
                                      borderSide: const BorderSide(
                                        color: Color(0xFFE5DADD),
                                      ),
                                    ),

                                    focusedBorder: OutlineInputBorder(
                                      borderRadius:
                                          BorderRadius.circular(9),
                                      borderSide: BorderSide(
                                        color: primaryColor,
                                      ),
                                    ),
                                  ),

                                  validator: (value) {
                                    if (value == null ||
                                        value.isEmpty) {
                                      return "Please enter your password";
                                    }

                                    if (value.length < 6) {
                                      return "Password must contain at least 6 characters";
                                    }

                                    return null;
                                  },
                                ),

                                const SizedBox(height: 10),

                                // SIGN IN BUTTON

                                SizedBox(
                                  width: double.infinity,
                                  height: 42,

                                  child: ElevatedButton(
                                    onPressed: () {
                                      Navigator.pushReplacement(
                                        context,
                                        MaterialPageRoute(
                                          builder: (context) =>
                                              const MainNavigation(),
                                        ),
                                      );
                                    },

                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: primaryColor,
                                      foregroundColor: Colors.white,

                                      shape: RoundedRectangleBorder(
                                        borderRadius:
                                            BorderRadius.circular(12),
                                      ),

                                      elevation: 0,
                                    ),

                                    child: const Text(
                                      "Sign In",
                                      style: TextStyle(
                                        fontSize: 11,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                ),

                                const SizedBox(height: 10),

                                // REGISTER NAVIGATION

                                Center(
                                  child: GestureDetector(
                                    onTap: () {

                                      Navigator.push(
                                        context,

                                        MaterialPageRoute(
                                          builder: (context) =>
                                              const Register(),
                                        ),
                                      );

                                    },

                                    child: RichText(
                                      text: TextSpan(
                                        style: const TextStyle(
                                          fontSize: 10,
                                          color: Colors.black54,
                                        ),

                                        children: [

                                          const TextSpan(
                                            text: "New to Skinova? ",
                                          ),

                                          TextSpan(
                                            text: "Create account",
                                            style: TextStyle(
                                              color: primaryColor,
                                              fontWeight:
                                                  FontWeight.bold,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ),

                              ],
                            ),
                          ),
                        ),

                        const Spacer(),

                        const SizedBox(height: 50),

                        // DISCLAIMER SECTION

                        Container(
                          width: double.infinity,

                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 12,
                          ),

                          decoration: BoxDecoration(
                            color: const Color(0xFFF7F2F3),
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(
                              color: const Color(0xFFE5DADD),
                            ),
                          ),

                          child: Row(
                            crossAxisAlignment:
                                CrossAxisAlignment.start,

                            children: [

                              Icon(
                                Icons.shield_outlined,
                                color: primaryColor,
                                size: 15,
                              ),

                              const SizedBox(width: 9),

                              const Expanded(
                                child: Text(
                                  "Screening support only: Skinova provides "
                                  "preliminary AI skin triage, not a medical "
                                  "diagnosis.",

                                  style: TextStyle(
                                    fontSize: 9,
                                    color: Colors.black87,
                                    height: 1.5,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),

                      ],
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
