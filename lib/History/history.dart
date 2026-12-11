
import 'package:flutter/material.dart';
import 'package:flutter_skinova_/Comparescans/compare_scans.dart';
import 'package:flutter_skinova_/navigation/main_navigation.dart';


class History extends StatefulWidget {
  final bool showBottomNav;

  const History({super.key, this.showBottomNav = true});

  @override
  State<History> createState() => _HistoryState();
}

class _HistoryState extends State<History> {

  final Color primaryColor = const Color(0xFF451329);
  final Color backgroundColor = const Color(0xFFFAF7F8);

  final List<Map<String, dynamic>> assessments = [

    {
      "title": "Atypical Melanocytic Nevus",
      "location": "Left shoulder",
      "date": "Dec 9, 2026",
      "confidence": "78%",
      "risk": "Moderate Risk",
      "color": const Color(0xFFFCE5CD),
      "riskColor": const Color(0xFF8A4F12),
    },

    {
      "title": "Benign Pigmented Nevus",
      "location": "Left forearm",
      "date": "Dec 6, 2026",
      "confidence": "84%",
      "risk": "Low Risk",
      "color": const Color(0xFFE2F3E5),
      "riskColor": const Color(0xFF287C43),
    },

    {
      "title": "Suspected Basal Cell Lesion",
      "location": "Upper back",
      "date": "Nov 18, 2026",
      "confidence": "89%",
      "risk": "High Risk",
      "color": const Color(0xFFF9DEDE),
      "riskColor": const Color(0xFF9B2638),
    },
  ];

  // VIEW ASSESSMENT DETAILS

  void viewDetails(Map<String, dynamic> item) {

    showDialog(
      context: context,

      builder: (context) {

        return AlertDialog(

          title: const Text(
            "Assessment Details",
            style: TextStyle(fontSize: 16),
          ),

          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,

            children: [

              Text("Assessment: ${item["title"]}"),

              const SizedBox(height: 8),

              Text("Location: ${item["location"]}"),

              const SizedBox(height: 8),

              Text("Date: ${item["date"]}"),

              const SizedBox(height: 8),

              Text("Confidence: ${item["confidence"]}"),

              const SizedBox(height: 8),

              Text("Risk level: ${item["risk"]}"),
            ],
          ),

          actions: [

            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },

              child: Text(
                "Close",
                style: TextStyle(color: primaryColor),
              ),
            ),
          ],
        );
      },
    );
  }

  // DELETE ASSESSMENT

  void deleteAssessment(int index) {

    showDialog(
      context: context,

      builder: (context) {

        return AlertDialog(

          title: const Text("Delete Assessment"),

          content: const Text(
            "Are you sure you want to delete this assessment?",
          ),

          actions: [

            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },

              child: const Text("Cancel"),
            ),

            TextButton(
              onPressed: () {

                setState(() {
                  assessments.removeAt(index);
                });

                Navigator.pop(context);
              },

              child: const Text(
                "Delete",
                style: TextStyle(color: Colors.red),
              ),
            ),
          ],
        );
      },
    );
  }

  // RISK BADGE

  Widget riskBadge(Map<String, dynamic> item) {

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 8,
        vertical: 5,
      ),

      decoration: BoxDecoration(
        color: item["color"],
        borderRadius: BorderRadius.circular(15),
      ),

      child: Row(
        mainAxisSize: MainAxisSize.min,

        children: [

          Icon(
            item["risk"] == "Low Risk"
                ? Icons.check_circle_outline
                : item["risk"] == "High Risk"
                    ? Icons.priority_high
                    : Icons.access_time,

            color: item["riskColor"],
            size: 10,
          ),

          const SizedBox(width: 4),

          Text(
            item["risk"],
            style: TextStyle(
              fontSize: 8,
              color: item["riskColor"],
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  // ASSESSMENT CARD

  Widget assessmentCard(int index) {

    final item = assessments[index];

    return Container(
      width: double.infinity,

      margin: const EdgeInsets.only(bottom: 10),

      padding: const EdgeInsets.all(10),

      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(17),

        border: Border.all(
          color: const Color(0xFFE5DDDF),
        ),
      ),

      child: Column(
        children: [

          Row(
            crossAxisAlignment: CrossAxisAlignment.start,

            children: [

              // IMAGE PLACEHOLDER

              Container(
                height: 46,
                width: 43,

                decoration: BoxDecoration(
                  color: const Color(0xFFF0E6DE),
                  borderRadius: BorderRadius.circular(9),
                ),

                child: const Icon(
                  Icons.image_outlined,
                  color: Color(0xFF9D8A7B),
                  size: 22,
                ),
              ),

              const SizedBox(width: 8),

              // ASSESSMENT INFORMATION

              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,

                  children: [

                    riskBadge(item),

                    const SizedBox(height: 5),

                    Text(
                      item["title"],

                      style: const TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 4),

                    Text(
                      "${item["date"]}  •  ${item["confidence"]} confidence",

                      style: const TextStyle(
                        fontSize: 8,
                        color: Colors.black87,
                      ),
                    ),
                  ],
                ),
              ),

              // DELETE BUTTON

              InkWell(
                onTap: () {
                  deleteAssessment(index);
                },

                child: const Icon(
                  Icons.delete_outline,
                  size: 15,
                  color: Colors.black87,
                ),
              ),
            ],
          ),

          const SizedBox(height: 8),

          const Divider(
            height: 1,
            color: Color(0xFFEAE3E5),
          ),

          const SizedBox(height: 7),

          // LOCATION AND DETAILS

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,

            children: [

              Text(
                item["location"],
                style: const TextStyle(
                  fontSize: 8,
                  color: Colors.black54,
                ),
              ),

              GestureDetector(
                onTap: () {
                  viewDetails(item);
                },

                child: Text(
                  "View Details",

                  style: TextStyle(
                    fontSize: 8,
                    color: primaryColor,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 43),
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
            horizontal: 9,
            vertical: 8,
          ),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,

            children: [

              // HEADER

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,

                children: [

                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,

                    children: [

                      const Text(
                        "History",

                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      Text(
                        "${assessments.length} saved skin assessments",

                        style: const TextStyle(
                          fontSize: 8,
                          color: Colors.black54,
                        ),
                      ),
                    ],
                  ),

                  OutlinedButton.icon(
                    onPressed: () {

                      Navigator.push(
                        context,

                        MaterialPageRoute(
                          builder: (context) =>
                              const CompareScans(),
                        ),
                      );
                    },

                    icon: const Icon(
                      Icons.compare,
                      size: 13,
                    ),

                    label: const Text(
                      "Compare",
                      style: TextStyle(fontSize: 9),
                    ),

                    style: OutlinedButton.styleFrom(
                      foregroundColor: Colors.black87,
                      minimumSize: const Size(0, 30),

                      side: const BorderSide(
                        color: Color(0xFFE5DDDF),
                      ),

                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                    ),
                  ),
                ],
              ),

              const Divider(
                height: 14,
                color: Color(0xFFEAE3E5),
              ),

              // ASSESSMENT LIST

              Expanded(

                child: assessments.isEmpty

                    ? const Center(
                        child: Text(
                          "No saved assessments yet.",
                          style: TextStyle(
                            fontSize: 11,
                            color: Colors.black54,
                          ),
                        ),
                      )

                    : ListView.builder(
                        itemCount: assessments.length,

                        itemBuilder: (context, index) {
                          return assessmentCard(index);
                        },
                      ),
              ),
            ],
          ),
        ),
      ),

      bottomNavigationBar: widget.showBottomNav
          ? const SkinovaBottomNavigationBar(currentIndex: 2)
          : null,
    );
  }
}
