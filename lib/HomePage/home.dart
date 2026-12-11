
import 'package:flutter/material.dart';
import 'package:flutter_skinova_/Doctors/doctors.dart';
import 'package:flutter_skinova_/Results/results.dart';
import 'package:flutter_skinova_/navigation/main_navigation.dart';

class HomePage extends StatefulWidget {
  final bool showBottomNav;
  final ValueChanged<int>? onSelectTab;

  const HomePage({
    super.key,
    this.showBottomNav = true,
    this.onSelectTab,
  });

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {

  final Color primaryColor = const Color(0xFF451329);
  final Color backgroundColor = const Color(0xFFFAF7F8);

  // TAB SWITCHING / BOTTOM NAVIGATION

  void selectTab(int index) {
    if (widget.onSelectTab != null) {
      widget.onSelectTab!(index);
      return;
    }

    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(
        builder: (context) => MainNavigation(initialIndex: index),
      ),
      (route) => false,
    );
  }

  // COMMON SECTION TITLE

  Widget sectionTitle(
    String title, {
    String? action,
    VoidCallback? onActionTap,
  }) {

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,

      children: [

        Text(
          title,
          style: const TextStyle(
            fontSize: 11,
            fontWeight: FontWeight.bold,
            color: Colors.black87,
          ),
        ),

        if (action != null)
          GestureDetector(
            onTap: onActionTap ??
                () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text("$action selected")),
                  );
                },

            child: Text(
              action,
              style: TextStyle(
                fontSize: 8,
                color: primaryColor,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
      ],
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
              horizontal: 10,
              vertical: 7,
            ),

            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,

              children: [

                // HEADER SECTION

                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,

                  children: [

                    Row(
                      children: [

                        const CircleAvatar(
                          radius: 12,
                          backgroundColor: Color(0xFFE8DDE1),
                          child: Icon(
                            Icons.person,
                            size: 17,
                            color: Color(0xFF451329),
                          ),
                        ),

                        const SizedBox(width: 8),

                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,

                          children: [

                            const Text(
                              "Good morning,",
                              style: TextStyle(
                                fontSize: 8,
                                color: Colors.black54,
                              ),
                            ),

                            const Text(
                              "Maya Patel",
                              style: TextStyle(
                                fontSize: 10,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),

                    Container(
                      height: 30,
                      width: 30,

                      decoration: BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: const Color(0xFFE5DDDF),
                        ),
                      ),

                      child: IconButton(
                        padding: EdgeInsets.zero,

                        onPressed: () {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text("No new notifications"),
                            ),
                          );
                        },

                        icon: const Icon(
                          Icons.notifications_none,
                          size: 17,
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 9),

                // SCREENING DISCLAIMER

                Container(
                  width: double.infinity,

                  padding: const EdgeInsets.all(9),

                  decoration: BoxDecoration(
                    color: const Color(0xFFF7F2F3),
                    borderRadius: BorderRadius.circular(9),
                    border: Border.all(
                      color: const Color(0xFFE5DADD),
                    ),
                  ),

                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,

                    children: [

                      Icon(
                        Icons.shield_outlined,
                        color: primaryColor,
                        size: 13,
                      ),

                      const SizedBox(width: 7),

                      const Expanded(
                        child: Text(
                          "Screening support only: AI predictions are "
                          "preliminary and not a medical diagnosis.",

                          style: TextStyle(
                            fontSize: 8,
                            color: Colors.black87,
                            height: 1.4,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 9),

                // SKIN SCAN BANNER

                Container(
                  width: double.infinity,

                  padding: const EdgeInsets.all(12),

                  decoration: BoxDecoration(
                    color: primaryColor,
                    borderRadius: BorderRadius.circular(15),
                  ),

                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,

                    children: [

                      const Text(
                        "Check a skin spot",

                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),

                      const SizedBox(height: 5),

                      const Text(
                        "Capture or upload a clear photo for "
                        "EfficientNet triage and Grad-CAM visual insights.",

                        style: TextStyle(
                          fontSize: 8,
                          color: Colors.white,
                          height: 1.5,
                        ),
                      ),

                      const SizedBox(height: 9),

                      SizedBox(
                        height: 29,

                        child: ElevatedButton.icon(
                          onPressed: () => selectTab(1),

                          icon: const Icon(
                            Icons.camera_alt_outlined,
                            size: 13,
                          ),

                          label: const Text(
                            "Start Skin Scan",
                            style: TextStyle(
                              fontSize: 9,
                              fontWeight: FontWeight.bold,
                            ),
                          ),

                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.white,
                            foregroundColor: primaryColor,
                            elevation: 0,

                            padding: const EdgeInsets.symmetric(
                              horizontal: 11,
                            ),

                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(20),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 10),

                // RECENT ASSESSMENT

                sectionTitle(
                  "Recent assessment",
                  action: "See all",
                  onActionTap: () => selectTab(2),
                ),

                const SizedBox(height: 6),

                Container(
                  width: double.infinity,

                  padding: const EdgeInsets.all(10),

                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: const Color(0xFFE5DDDF),
                    ),
                  ),

                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,

                    children: [

                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,

                        children: [

                          const Text(
                            "Left Forearm Nevus",
                            style: TextStyle(
                              fontSize: 10,
                              fontWeight: FontWeight.bold,
                            ),
                          ),

                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 7,
                              vertical: 4,
                            ),

                            decoration: BoxDecoration(
                              color: const Color(0xFFE4F4E7),
                              borderRadius: BorderRadius.circular(12),
                            ),

                            child: const Row(
                              children: [

                                Icon(
                                  Icons.circle,
                                  size: 5,
                                  color: Color(0xFF287C43),
                                ),

                                SizedBox(width: 4),

                                Text(
                                  "Low Risk",
                                  style: TextStyle(
                                    fontSize: 7,
                                    color: Color(0xFF287C43),
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 4),

                      const Text(
                        "Dec 6, 2026  •  84% confidence",

                        style: TextStyle(
                          fontSize: 8,
                          color: Colors.black54,
                        ),
                      ),

                      const SizedBox(height: 8),

                      const Text(
                        "Routine monitoring recommended. Low risk "
                        "does not prove a lesion is harmless — re-scan "
                        "in 30 days or consult a doctor if it changes.",

                        style: TextStyle(
                          fontSize: 8,
                          color: Colors.black87,
                          height: 1.5,
                        ),
                      ),

                      const SizedBox(height: 8),

                      const Divider(
                        height: 1,
                        color: Color(0xFFEAE3E5),
                      ),

                      const SizedBox(height: 7),

                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,

                        children: [

                          const Text(
                            "Next follow-up: Jan 5, 2027",

                            style: TextStyle(
                              fontSize: 7,
                              color: Colors.black54,
                            ),
                          ),

                          OutlinedButton(
                            onPressed: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => const Results(),
                                ),
                              );
                            },

                            style: OutlinedButton.styleFrom(
                              minimumSize: const Size(0, 25),

                              padding: const EdgeInsets.symmetric(
                                horizontal: 10,
                              ),

                              side: const BorderSide(
                                color: Color(0xFFE5DDDF),
                              ),

                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(15),
                              ),
                            ),

                            child: Text(
                              "View Analysis",
                              style: TextStyle(
                                fontSize: 8,
                                color: primaryColor,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 10),

                // QUICK ACCESS

                sectionTitle("Quick access"),

                const SizedBox(height: 6),

                Row(
                  children: [

                    Expanded(
                      child: quickAccessCard(
                        Icons.local_hospital_outlined,
                        "Find Doctors",
                        "Nearby clinics & booking",
                        const Color(0xFFF2E7EB),
                        () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const Doctors(),
                            ),
                          );
                        },
                      ),
                    ),

                    const SizedBox(width: 9),

                    Expanded(
                      child: quickAccessCard(
                        Icons.menu_book_outlined,
                        "ABCDE Guide",
                        "Mole warning signs",
                        const Color(0xFFFBEBD9),
                        () => selectTab(3),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 10),

                // SKIN HEALTH TIP

                sectionTitle("Skin health tip"),

                const SizedBox(height: 6),

                Container(
                  width: double.infinity,

                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: const Color(0xFFE5DDDF),
                    ),
                  ),

                  clipBehavior: Clip.antiAlias,

                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,

                    children: [

                      // DECORATIVE SKINCARE ILLUSTRATION

                      Container(
                        height: 78,
                        width: double.infinity,

                        color: const Color(0xFFF5EBDD),

                        child: Stack(
                          alignment: Alignment.center,

                          children: [

                            Positioned(
                              bottom: -18,
                              child: Container(
                                height: 55,
                                width: 190,

                                decoration: const BoxDecoration(
                                  color: Color(0xFFD8B78D),
                                  shape:BoxShape.circle,
                                ),
                              ),
                            ),

                            const Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.end,

                              children: [

                                Icon(
                                  Icons.spa,
                                  size: 43,
                                  color: Color(0xFF79543B),
                                ),

                                SizedBox(width: 12),

                                Icon(
                                  Icons.local_florist,
                                  size: 55,
                                  color: Color(0xFF8B6244),
                                ),

                                SizedBox(width: 12),

                                Icon(
                                  Icons.wb_sunny_outlined,
                                  size: 37,
                                  color: Color(0xFFBC8652),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),

                      Padding(
                        padding: const EdgeInsets.all(9),

                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,

                          children: [

                            const Text(
                              "Daily broad-spectrum SPF",

                              style: TextStyle(
                                fontSize: 9,
                                fontWeight: FontWeight.bold,
                              ),
                            ),

                            const SizedBox(height: 4),

                            const Text(
                              "Apply SPF 30+ every morning, even on "
                              "overcast days, and reapply every two hours outdoors.",

                              style: TextStyle(
                                fontSize: 8,
                                color: Colors.black54,
                                height: 1.5,
                              ),
                            ),
                          ],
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

      // BOTTOM NAVIGATION BAR

      bottomNavigationBar: widget.showBottomNav
          ? const SkinovaBottomNavigationBar(currentIndex: 0)
          : null,
    );
  }

  // QUICK ACCESS CARD WIDGET

  Widget quickAccessCard(
    IconData icon,
    String title,
    String subtitle,
    Color iconBackground,
    VoidCallback onTap,
  ) {

    return InkWell(
      onTap: onTap,

      borderRadius: BorderRadius.circular(10),

      child: Container(
        padding: const EdgeInsets.all(9),

        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(10),

          border: Border.all(
            color: const Color(0xFFE5DDDF),
          ),
        ),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [

            Container(
              height: 25,
              width: 25,

              decoration: BoxDecoration(
                color: iconBackground,
                borderRadius: BorderRadius.circular(6),
              ),

              child: Icon(
                icon,
                size: 15,
                color: const Color(0xFF451329),
              ),
            ),

            const SizedBox(height: 7),

            Text(
              title,
              style: const TextStyle(
                fontSize: 9,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 3),

            Text(
              subtitle,
              style: const TextStyle(
                fontSize: 7,
                color: Colors.black54,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
