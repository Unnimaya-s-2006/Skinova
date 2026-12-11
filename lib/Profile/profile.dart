
import 'package:flutter/material.dart';
import 'package:flutter_skinova_/Login/login.dart';
import 'package:flutter_skinova_/navigation/main_navigation.dart';
import 'package:flutter_skinova_/resetpassword/reset_password.dart';

class Profile extends StatefulWidget {
  final bool showBottomNav;

  const Profile({super.key, this.showBottomNav = true});

  @override
  State<Profile> createState() => _ProfileState();
}

class _ProfileState extends State<Profile> {

  final Color primaryColor = const Color(0xFF451329);
  final Color backgroundColor = const Color(0xFFFAF7F8);

  final nameController = TextEditingController(
    text: "Maya Patel",
  );

  final emailController = TextEditingController(
    text: "maya.patel@example.org",
  );

  bool assessmentNotification = true;
  bool followupReminder = true;

  String get userName => nameController.text;
  String get userEmail => emailController.text;

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    super.dispose();
  }

  // EDIT PROFILE

  void editProfile() {

    final nameTempController = TextEditingController(
      text: userName,
    );

    final emailTempController = TextEditingController(
      text: userEmail,
    );

    showDialog(
      context: context,
      builder: (context) {

        return AlertDialog(
          title: const Text("Edit Profile"),

          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [

              TextField(
                controller: nameTempController,
                decoration: const InputDecoration(
                  labelText: "Full name",
                ),
              ),

              TextField(
                controller: emailTempController,
                decoration: const InputDecoration(
                  labelText: "Email address",
                ),
              ),
            ],
          ),

          actions: [

            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text("Cancel"),
            ),

            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: primaryColor,
                foregroundColor: Colors.white,
              ),

              onPressed: () {

                setState(() {
                  nameController.text =
                      nameTempController.text;

                  emailController.text =
                      emailTempController.text;
                });

                Navigator.pop(context);
              },

              child: const Text("Save"),
            ),
          ],
        );
      },
    );
  }

  // CONFIRMATION DIALOG

  void showConfirmation(
    String title,
    String message,
    String action,
  ) {

    showDialog(
      context: context,
      builder: (context) {

        return AlertDialog(
          title: Text(title),

          content: Text(message),

          actions: [

            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text("Cancel"),
            ),

            TextButton(
              onPressed: () {
                Navigator.pop(context);

                if (action == "Sign Out") {
                  Navigator.pushAndRemoveUntil(
                    this.context,
                    MaterialPageRoute(
                      builder: (context) => const Login(),
                    ),
                    (route) => false,
                  );
                  return;
                }

                ScaffoldMessenger.of(this.context)
                    .showSnackBar(
                  SnackBar(
                    content: Text("$action selected"),
                  ),
                );
              },

              child: Text(
                action,
                style: TextStyle(
                  color: primaryColor,
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  // ACCOUNT OPTION ROW

  Widget accountOption(
    String title,
    VoidCallback onTap,
  ) {

    return InkWell(
      onTap: onTap,

      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: 9,
          vertical: 12,
        ),

        child: Row(
          children: [

            Expanded(
              child: Text(
                title,
                style: const TextStyle(
                  fontSize: 10,
                  color: Colors.black87,
                ),
              ),
            ),

            const Icon(
              Icons.chevron_right,
              size: 16,
              color: Colors.black54,
            ),
          ],
        ),
      ),
    );
  }

  // NOTIFICATION OPTION

  Widget notificationOption(
    String title,
    String subtitle,
    bool value,
    Function(bool) onChanged,
  ) {

    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: 9,
        vertical: 7,
      ),

      child: Row(
        children: [

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,

              children: [

                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.w500,
                  ),
                ),

                const SizedBox(height: 4),

                Text(
                  subtitle,
                  style: const TextStyle(
                    fontSize: 8,
                    color: Colors.black54,
                  ),
                ),
              ],
            ),
          ),

          GestureDetector(
            onTap: () {
              onChanged(!value);
            },

            child: Icon(
              value
                  ? Icons.check_circle
                  : Icons.radio_button_unchecked,

              color: value
                  ? primaryColor
                  : Colors.grey,

              size: 15,
            ),
          ),
        ],
      ),
    );
  }

  // SECTION HEADING

  Widget sectionHeading(String title) {

    return Padding(
      padding: const EdgeInsets.only(
        bottom: 5,
      ),

      child: Text(
        title,
        style: const TextStyle(
          fontSize: 10,
          fontWeight: FontWeight.bold,
          color: Colors.black87,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: backgroundColor,

      body: SafeArea(

        child: SingleChildScrollView(

          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 12,
              vertical: 8,
            ),

            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,

              children: [

                // PROFILE HEADER

                Row(
                  mainAxisAlignment:
                      MainAxisAlignment.spaceBetween,

                  children: [

                    const Text(
                      "My Profile",
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    OutlinedButton(
                      onPressed: editProfile,

                      style: OutlinedButton.styleFrom(
                        minimumSize: const Size(0, 25),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                        ),

                        side: const BorderSide(
                          color: Color(0xFFE5DDDF),
                        ),

                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(20),
                        ),
                      ),

                      child: const Text(
                        "Edit Profile",
                        style: TextStyle(
                          fontSize: 8,
                          color: Colors.black87,
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 8),

                // USER PROFILE CARD

                Container(
                  width: double.infinity,

                  padding: const EdgeInsets.all(10),

                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(15),

                    border: Border.all(
                      color: const Color(0xFFE5DDDF),
                    ),
                  ),

                  child: Row(
                    children: [

                      CircleAvatar(
                        radius: 17,

                        backgroundColor:
                            const Color(0xFFE8DDE1),

                        child: Icon(
                          Icons.person,
                          color: primaryColor,
                          size: 22,
                        ),
                      ),

                      const SizedBox(width: 10),

                      Expanded(
                        child: Column(
                          crossAxisAlignment:
                              CrossAxisAlignment.start,

                          children: [

                            Text(
                              userName,
                              style: const TextStyle(
                                fontSize: 10,
                                fontWeight: FontWeight.bold,
                              ),
                            ),

                            const SizedBox(height: 3),

                            Text(
                              userEmail,
                              style: const TextStyle(
                                fontSize: 8,
                                color: Colors.black54,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 10),

                // NOTIFICATIONS AND REMINDERS

                Container(
                  width: double.infinity,

                  padding: const EdgeInsets.symmetric(
                    vertical: 8,
                  ),

                  decoration: BoxDecoration(
                    color: Colors.white,

                    border: Border.all(
                      color: const Color(0xFFE5DDDF),
                    ),
                  ),

                  child: Column(
                    crossAxisAlignment:
                        CrossAxisAlignment.start,

                    children: [

                      Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 9,
                        ),

                        child: sectionHeading(
                          "Notifications & Reminders",
                        ),
                      ),

                      notificationOption(
                        "Assessment completion",
                        "Notify when AI results are ready",
                        assessmentNotification,

                        (value) {
                          setState(() {
                            assessmentNotification = value;
                          });
                        },
                      ),

                      const Divider(
                        height: 1,
                        indent: 9,
                        endIndent: 9,
                        color: Color(0xFFEAE3E5),
                      ),

                      notificationOption(
                        "Follow-up reminders",
                        "30-day mole re-check alerts",
                        followupReminder,

                        (value) {
                          setState(() {
                            followupReminder = value;
                          });
                        },
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 10),

                // ACCOUNT AND SUPPORT

                Container(
                  width: double.infinity,

                  padding: const EdgeInsets.symmetric(
                    vertical: 8,
                  ),

                  decoration: BoxDecoration(
                    color: Colors.white,

                    border: Border.all(
                      color: const Color(0xFFE5DDDF),
                    ),
                  ),

                  child: Column(
                    crossAxisAlignment:
                        CrossAxisAlignment.start,

                    children: [

                      Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 9,
                        ),

                        child: sectionHeading(
                          "Account & Support",
                        ),
                      ),

                      accountOption(
                        "Change password",
                        () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) =>
                                  const ResetPassword(),
                            ),
                          );
                        },
                      ),

                      const Divider(
                        height: 1,
                        indent: 9,
                        endIndent: 9,
                        color: Color(0xFFEAE3E5),
                      ),

                      accountOption(
                        "Privacy & data settings",
                        () {
                          showConfirmation(
                            "Privacy & Data Settings",
                            "Manage your personal information "
                            "and skin assessment data.",
                            "Continue",
                          );
                        },
                      ),

                      const Divider(
                        height: 1,
                        indent: 9,
                        endIndent: 9,
                        color: Color(0xFFEAE3E5),
                      ),

                      accountOption(
                        "Feedback, rating & support",
                        () {
                          showConfirmation(
                            "Feedback & Support",
                            "Thank you for helping us improve Skinova.",
                            "Continue",
                          );
                        },
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 10),

                // SIGN OUT AND DELETE ACCOUNT

                Container(
                  width: double.infinity,

                  padding: const EdgeInsets.all(8),

                  decoration: BoxDecoration(
                    color: Colors.white,

                    border: Border.all(
                      color: const Color(0xFFE5DDDF),
                    ),
                  ),

                  child: Column(
                    children: [

                      SizedBox(
                        width: double.infinity,
                        height: 32,

                        child: OutlinedButton.icon(
                          onPressed: () {

                            showConfirmation(
                              "Sign Out",
                              "Are you sure you want to sign out?",
                              "Sign Out",
                            );
                          },

                          icon: const Icon(
                            Icons.logout,
                            size: 12,
                          ),

                          label: const Text(
                            "Sign Out",
                            style: TextStyle(
                              fontSize: 9,
                            ),
                          ),

                          style: OutlinedButton.styleFrom(
                            foregroundColor: Colors.black87,

                            side: const BorderSide(
                              color: Color(0xFFE5DDDF),
                            ),

                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(20),
                            ),
                          ),
                        ),
                      ),

                      const SizedBox(height: 7),

                      TextButton(
                        onPressed: () {

                          showConfirmation(
                            "Delete Account",
                            "Are you sure you want to delete your "
                            "Skinova account? This action cannot "
                            "be undone.",
                            "Delete",
                          );
                        },

                        child: const Text(
                          "Delete Account",
                          style: TextStyle(
                            fontSize: 8,
                            color: Color(0xFF9B2638),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 12),
              ],
            ),
          ),
        ),
      ),

      bottomNavigationBar: widget.showBottomNav
          ? const SkinovaBottomNavigationBar(currentIndex: 4)
          : null,
    );
  }
}
