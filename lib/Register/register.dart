
import 'package:flutter/material.dart';

class Register extends StatefulWidget {
  const Register({super.key});

  @override
  State<Register> createState() => _RegisterState();
}

class _RegisterState extends State<Register> {

  final namecontroller = TextEditingController();
  final emailcontroller = TextEditingController();
  final passwordcontroller = TextEditingController();
  final confirmpasswordcontroller = TextEditingController();

  final formkey = GlobalKey<FormState>();

  bool isPasswordVisible = false;
  bool isConfirmPasswordVisible = false;
  bool isAgreed = false;

  final Color primaryColor = const Color(0xFF451329);
  final Color backgroundColor = const Color(0xFFFAF7F8);

  @override
  void dispose() {
    namecontroller.dispose();
    emailcontroller.dispose();
    passwordcontroller.dispose();
    confirmpasswordcontroller.dispose();
    super.dispose();
  }

  void createAccount() {

    if (formkey.currentState!.validate()) {

      if (!isAgreed) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text(
              "Please accept the screening disclaimer",
            ),
          ),
        );

        return;
      }

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            "Registration details validated successfully!",
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: backgroundColor,

      body: SafeArea(

        child: SingleChildScrollView(

          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 14,
              vertical: 16,
            ),

            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,

              children: [

                // HEADER SECTION

                Container(
                  width: double.infinity,

                  padding: const EdgeInsets.all(3),

                  decoration: BoxDecoration(
                    border: Border.all(
                      color: const Color(0xFF6652C8),
                      width: 1.5,
                    ),
                  ),

                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,

                    children: [

                      // SKINOVA LOGO

                      Row(
                        children: [

                          Container(
                            height: 25,
                            width: 25,

                            decoration: BoxDecoration(
                              color: primaryColor,
                              borderRadius: BorderRadius.circular(8),
                            ),

                            child: const Icon(
                              Icons.health_and_safety,
                              color: Colors.white,
                              size: 18,
                            ),
                          ),

                          const SizedBox(width: 8),

                          const Text(
                            "Skinova",
                            style: TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 10),

                      // TITLE

                      const Text(
                        "Create your account",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.black,
                        ),
                      ),

                      const SizedBox(height: 3),

                      const Text(
                        "Track skin checks over time and get personalized "
                        "dermatologist referral guidance.",

                        style: TextStyle(
                          fontSize: 9,
                          color: Colors.black54,
                          height: 1.5,
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 52),

                // REGISTRATION FORM CARD

                Container(
                  width: double.infinity,

                  padding: const EdgeInsets.all(12),

                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(18),
                    border: Border.all(
                      color: const Color(0xFFE5DDDF),
                    ),
                  ),

                  child: Form(
                    key: formkey,

                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,

                      children: [

                        // FULL NAME

                        const Text(
                          "Full name",
                          style: TextStyle(
                            fontSize: 10,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        const SizedBox(height: 5),

                        TextFormField(
                          controller: namecontroller,

                          style: const TextStyle(fontSize: 10),

                          decoration: inputDecoration(
                            "Maya Patel",
                          ),

                          validator: (value) {
                            if (value == null ||
                                value.trim().isEmpty) {
                              return "Please enter your full name";
                            }

                            return null;
                          },
                        ),

                        const SizedBox(height: 10),

                        // EMAIL ADDRESS

                        const Text(
                          "Email address",
                          style: TextStyle(
                            fontSize: 10,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        const SizedBox(height: 5),

                        TextFormField(
                          controller: emailcontroller,

                          keyboardType: TextInputType.emailAddress,

                          style: const TextStyle(fontSize: 10),

                          decoration: inputDecoration(
                            "maya.patel@example.org",
                          ),

                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return "Please enter your email";
                            }

                            if (!RegExp(
                              r'^[^@]+@[^@]+\.[^@]+$',
                            ).hasMatch(value)) {
                              return "Enter a valid email address";
                            }

                            return null;
                          },
                        ),

                        const SizedBox(height: 10),

                        // PASSWORD

                        const Text(
                          "Password",
                          style: TextStyle(
                            fontSize: 10,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        const SizedBox(height: 5),

                        TextFormField(
                          controller: passwordcontroller,

                          obscureText: !isPasswordVisible,

                          style: const TextStyle(fontSize: 10),

                          decoration: inputDecoration(
                            "Minimum 8 characters",
                          ).copyWith(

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

                                size: 16,
                                color: Colors.black54,
                              ),
                            ),
                          ),

                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return "Please enter your password";
                            }

                            if (value.length < 8) {
                              return "Password must contain at least 8 characters";
                            }

                            return null;
                          },
                        ),

                        const SizedBox(height: 10),

                        // CONFIRM PASSWORD

                        const Text(
                          "Confirm password",
                          style: TextStyle(
                            fontSize: 10,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        const SizedBox(height: 5),

                        TextFormField(
                          controller: confirmpasswordcontroller,

                          obscureText: !isConfirmPasswordVisible,

                          style: const TextStyle(fontSize: 10),

                          decoration: inputDecoration(
                            "Re-enter password",
                          ).copyWith(

                            suffixIcon: IconButton(
                              onPressed: () {
                                setState(() {
                                  isConfirmPasswordVisible =
                                      !isConfirmPasswordVisible;
                                });
                              },

                              icon: Icon(
                                isConfirmPasswordVisible
                                    ? Icons.visibility
                                    : Icons.visibility_off,

                                size: 16,
                                color: Colors.black54,
                              ),
                            ),
                          ),

                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return "Please confirm your password";
                            }

                            if (value != passwordcontroller.text) {
                              return "Passwords do not match";
                            }

                            return null;
                          },
                        ),

                        const SizedBox(height: 8),

                        // DISCLAIMER CHECKBOX

                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,

                          children: [

                            SizedBox(
                              height: 20,
                              width: 20,

                              child: Checkbox(
                                value: isAgreed,

                                activeColor: primaryColor,

                                side: const BorderSide(
                                  color: Color(0xFFD9CDD1),
                                ),

                                onChanged: (value) {
                                  setState(() {
                                    isAgreed = value ?? false;
                                  });
                                },
                              ),
                            ),

                            const SizedBox(width: 5),

                            const Expanded(
                              child: Padding(
                                padding: EdgeInsets.only(top: 3),

                                child: Text(
                                  "I understand Skinova offers preliminary AI "
                                  "screening support and is not a substitute "
                                  "for a dermatologist's diagnosis.",

                                  style: TextStyle(
                                    fontSize: 8,
                                    color: Colors.black54,
                                    height: 1.5,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(height: 10),

                        // CREATE ACCOUNT BUTTON

                        SizedBox(
                          width: double.infinity,
                          height: 42,

                          child: ElevatedButton(
                            onPressed: createAccount,

                            style: ElevatedButton.styleFrom(
                              backgroundColor: primaryColor,
                              foregroundColor: Colors.white,

                              elevation: 0,

                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(20),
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

                        const SizedBox(height: 10),

                        const Divider(
                          color: Color(0xFFEAE3E5),
                          height: 1,
                        ),

                        const SizedBox(height: 10),

                        // LOGIN NAVIGATION

                        Center(
                          child: GestureDetector(
                            onTap: () {
                              Navigator.pop(context);
                            },

                            child: RichText(
                              text: TextSpan(

                                style: const TextStyle(
                                  fontSize: 9,
                                  color: Colors.black54,
                                ),

                                children: [

                                  const TextSpan(
                                    text: "Already have an account? ",
                                  ),

                                  TextSpan(
                                    text: "Sign in",
                                    style: TextStyle(
                                      color: primaryColor,
                                      fontWeight: FontWeight.bold,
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
              ],
            ),
          ),
        ),
      ),
    );
  }

  // COMMON INPUT DECORATION

  InputDecoration inputDecoration(String hint) {

    return InputDecoration(
      hintText: hint,

      hintStyle: const TextStyle(
        fontSize: 9,
        color: Colors.black54,
      ),

      filled: true,
      fillColor: const Color(0xFFF7F2F3),

      contentPadding: const EdgeInsets.symmetric(
        horizontal: 10,
        vertical: 12,
      ),

      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(9),
        borderSide: const BorderSide(
          color: Color(0xFFE5DADD),
        ),
      ),

      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(9),
        borderSide: const BorderSide(
          color: Color(0xFFE5DADD),
        ),
      ),

      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(9),
        borderSide: BorderSide(
          color: primaryColor,
        ),
      ),
    );
  }
}
