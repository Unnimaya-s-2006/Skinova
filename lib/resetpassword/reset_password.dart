
import 'package:flutter/material.dart';


class ResetPassword extends StatefulWidget {
  const ResetPassword({super.key});

  @override
  State<ResetPassword> createState() => _ResetPasswordState();
}

class _ResetPasswordState extends State<ResetPassword> {

  final emailcontroller = TextEditingController();

  final formkey = GlobalKey<FormState>();

  final Color primaryColor = const Color(0xFF451329);
  final Color backgroundColor = const Color(0xFFFAF7F8);

  @override
  void dispose() {
    emailcontroller.dispose();
    super.dispose();
  }

  // SEND RESET LINK

  void sendResetLink() {

    if (formkey.currentState!.validate()) {

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            "Password reset link request submitted successfully!",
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

                        // BACK BUTTON AND TITLE

                        Row(
                          children: [

                            GestureDetector(
                              onTap: () {
                                Navigator.pop(context);
                              },

                              child: Container(
                                height: 30,
                                width: 30,

                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  shape: BoxShape.circle,

                                  border: Border.all(
                                    color: const Color(0xFFE5DDDF),
                                  ),
                                ),

                                child: const Icon(
                                  Icons.arrow_back,
                                  size: 16,
                                  color: Colors.black87,
                                ),
                              ),
                            ),

                            const SizedBox(width: 10),

                            const Text(
                              "Reset password",
                              style: TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w600,
                                color: Colors.black87,
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(height: 16),

                        // HEADER SECTION

                        const Text(
                          "Forgot your password?",

                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF191919),
                          ),
                        ),

                        const SizedBox(height: 3),

                        const Text(
                          "Enter the email linked to your Skinova account "
                          "and we'll send a secure reset link.",

                          style: TextStyle(
                            fontSize: 10,
                            color: Colors.black54,
                            height: 1.5,
                          ),
                        ),

                        const SizedBox(height: 16),

                        // RESET PASSWORD CARD

                        Container(
                          width: double.infinity,

                          padding: const EdgeInsets.all(12),

                          decoration: BoxDecoration(
                            color: Colors.white,

                            borderRadius: BorderRadius.circular(20),

                            border: Border.all(
                              color: const Color(0xFFE5DDDF),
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

                                  style: const TextStyle(
                                    fontSize: 10,
                                  ),

                                  decoration: InputDecoration(
                                    hintText:
                                        "maya.patel@example.org",

                                    hintStyle: const TextStyle(
                                      fontSize: 9,
                                      color: Colors.black54,
                                    ),

                                    filled: true,

                                    fillColor:
                                        const Color(0xFFF7F2F3),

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
                                      r'^[^@]+@[^@]+\.[^@]+$',
                                    ).hasMatch(value)) {
                                      return "Enter a valid email address";
                                    }

                                    return null;
                                  },
                                ),

                                const SizedBox(height: 10),

                                // SEND RESET LINK BUTTON

                                SizedBox(
                                  width: double.infinity,
                                  height: 42,

                                  child: ElevatedButton(

                                    onPressed: sendResetLink,

                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: primaryColor,

                                      foregroundColor: Colors.white,

                                      elevation: 0,

                                      shape: RoundedRectangleBorder(
                                        borderRadius:
                                            BorderRadius.circular(20),
                                      ),
                                    ),

                                    child: const Text(
                                      "Send Reset Link",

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

                                // BACK TO SIGN IN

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
                                            text: "Remembered it? ",
                                          ),

                                          TextSpan(
                                            text: "Back to sign in",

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

                        const SizedBox(height: 30),

                        // SECURITY NOTE

                        Container(
                          width: double.infinity,

                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 5,
                          ),

                          decoration: BoxDecoration(
                            color: const Color(0xFFF7F2F3),

                            border: Border.all(
                              color: const Color(0xFFE5DADD),
                            ),

                            borderRadius: BorderRadius.circular(5),
                          ),

                          child: const Text(
                            "Reset links expire after 15 minutes "
                            "for your account security.",

                            textAlign: TextAlign.center,

                            style: TextStyle(
                              fontSize: 8,
                              color: Colors.black54,
                            ),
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
