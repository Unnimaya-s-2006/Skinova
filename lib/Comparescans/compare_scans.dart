
import 'package:flutter/material.dart';
import 'package:flutter_skinova_/Doctors/doctors.dart';
import 'package:flutter_skinova_/navigation/main_navigation.dart';


class CompareScans extends StatefulWidget {
  const CompareScans({super.key});

  @override
  State<CompareScans> createState() => _CompareScansState();
}

class _CompareScansState extends State<CompareScans> {

  final Color primaryColor = const Color(0xFF451329);

  // COMPARISON IMAGE PLACEHOLDER

  Widget skinImage(bool current) {

    return Container(
      height: 90,
      width: double.infinity,

      decoration: BoxDecoration(
        color: const Color(0xFFF1DFCF),
        borderRadius: BorderRadius.circular(10),
      ),

      child: Stack(
        alignment: Alignment.center,

        children: [

          Container(
            height: 55,
            width: double.infinity,

            decoration: BoxDecoration(
              color: const Color(0xFFEBC9AD),
              borderRadius: BorderRadius.circular(30),
            ),
          ),

          if (current)
            Container(
              height: 22,
              width: 22,

              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: const Color(0xFF9B4B21),
                border: Border.all(
                  color: const Color(0xFFD49B52),
                  width: 4,
                ),
              ),
            )

          else
            Container(
              height: 8,
              width: 8,

              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                color: Color(0xFF70402A),
              ),
            ),
        ],
      ),
    );
  }

  // RISK BADGE

  Widget riskBadge(String title, Color color, Color textColor) {

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 7,
        vertical: 4,
      ),

      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(15),
      ),

      child: Text(
        title,

        style: TextStyle(
          fontSize: 8,
          color: textColor,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  // SCAN COMPARISON CARD

  Widget comparisonCard({
    required String title,
    required String date,
    required String risk,
    required String confidence,
    required bool current,
  }) {

    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(7),

        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(13),

          border: Border.all(
            color: const Color(0xFFE5DDDF),
          ),
        ),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [

            skinImage(current),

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
              date,
              style: const TextStyle(
                fontSize: 8,
                color: Colors.black87,
              ),
            ),

            const SizedBox(height: 8),

            risk == "Low Risk"

                ? riskBadge(
                    risk,
                    const Color(0xFFE2F3E5),
                    const Color(0xFF287C43),
                  )

                : riskBadge(
                    risk,
                    const Color(0xFFFCE5CD),
                    const Color(0xFF8A4F12),
                  ),

            const SizedBox(height: 5),

            Text(
              "$confidence conf.",
              style: const TextStyle(
                fontSize: 8,
                color: Colors.black54,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // FIND DERMATOLOGIST

  void findDermatologist() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const Doctors(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: const Color(0xFFFAF7F8),

      body: SafeArea(

        child: SingleChildScrollView(

          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 12,
              vertical: 10,
            ),

            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,

              children: [

                // HEADER

                Row(
                  children: [

                    InkWell(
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
                        ),
                      ),
                    ),

                    const SizedBox(width: 10),

                    const Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,

                        children: [

                          Text(
                            "Compare Scans",

                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.bold,
                            ),
                          ),

                          Text(
                            "Left shoulder • 21-day interval",

                            style: TextStyle(
                              fontSize: 8,
                              color: Colors.black54,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 12),

                // PREVIOUS AND CURRENT SCANS

                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,

                  children: [

                    comparisonCard(
                      title: "Previous",
                      date: "Nov 18, 2026",
                      risk: "Low Risk",
                      confidence: "84%",
                      current: false,
                    ),

                    const SizedBox(width: 9),

                    comparisonCard(
                      title: "Current",
                      date: "Dec 9, 2026",
                      risk: "Moderate",
                      confidence: "78%",
                      current: true,
                    ),
                  ],
                ),

                const SizedBox(height: 12),

                // OBSERVED CHANGES CARD

                Container(
                  width: double.infinity,

                  padding: const EdgeInsets.all(12),

                  decoration: BoxDecoration(
                    color: Colors.white,

                    borderRadius: BorderRadius.circular(15),

                    border: Border.all(
                      color: const Color(0xFFE5DDDF),
                    ),
                  ),

                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,

                    children: [

                      const Text(
                        "Observed changes",

                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 9),

                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,

                        children: [

                          const Icon(
                            Icons.warning_amber_rounded,
                            color: Color(0xFF9B741F),
                            size: 15,
                          ),

                          const SizedBox(width: 7),

                          Expanded(
                            child: RichText(

                              text: const TextSpan(
                                style: TextStyle(
                                  fontSize: 9,
                                  color: Colors.black54,
                                  height: 1.5,
                                ),

                                children: [

                                  TextSpan(
                                    text: "Risk tier shifted from ",
                                  ),

                                  TextSpan(
                                    text: "Low Risk",
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      color: Colors.black87,
                                    ),
                                  ),

                                  TextSpan(
                                    text: " to ",
                                  ),

                                  TextSpan(
                                    text: "Moderate Risk",
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      color: Colors.black87,
                                    ),
                                  ),

                                  TextSpan(
                                    text: " with increased border "
                                        "attention on Grad-CAM.",
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 12),

                      // DERMATOLOGIST BUTTON

                      SizedBox(
                        width: double.infinity,
                        height: 36,

                        child: ElevatedButton.icon(
                          onPressed: findDermatologist,

                          icon: const Icon(
                            Icons.add_box_outlined,
                            size: 13,
                          ),

                          label: const Text(
                            "Find Nearby Dermatologist",

                            style: TextStyle(
                              fontSize: 9,
                              fontWeight: FontWeight.bold,
                            ),
                          ),

                          style: ElevatedButton.styleFrom(
                            backgroundColor: primaryColor,
                            foregroundColor: Colors.white,
                            elevation: 0,

                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(20),
                            ),
                          ),
                        ),
                      ),

                      const SizedBox(height: 18),
                    ],
                  ),
                ),

                const SizedBox(height: 12),

                // MEDICAL DISCLAIMER

                Container(
                  width: double.infinity,

                  padding: const EdgeInsets.all(11),

                  decoration: BoxDecoration(
                    color: const Color(0xFFF7F2F3),

                    borderRadius: BorderRadius.circular(12),

                    border: Border.all(
                      color: const Color(0xFFE5DDDF),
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
                          "Screening support only: Comparison "
                          "highlights visual changes for your clinician "
                          "and is not a medical diagnosis.",

                          style: TextStyle(
                            fontSize: 8,
                            color: Colors.black54,
                            height: 1.5,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 15),
              ],
            ),
          ),
        ),
      ),

      bottomNavigationBar: const SkinovaBottomNavigationBar(currentIndex: 2),
    );
  }
}
