
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_skinova_/Doctors/doctors.dart';
import 'package:flutter_skinova_/navigation/main_navigation.dart';


class Results extends StatefulWidget {

  final File? imageFile;

  const Results({
    super.key,
    this.imageFile,
  });

  @override
  State<Results> createState() => _ResultsState();
}

class _ResultsState extends State<Results> {

  final Color primaryColor = const Color(0xFF451329);

  bool showGradCAM = true;
  bool isBookmarked = false;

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
                            "AI Results",
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.bold,
                            ),
                          ),

                          SizedBox(height: 2),

                          Text(
                            "Screening preview • Demo result",
                            style: TextStyle(
                              fontSize: 8,
                              color: Colors.black54,
                            ),
                          ),
                        ],
                      ),
                    ),

                    IconButton(
                      onPressed: () {
                        setState(() {
                          isBookmarked = !isBookmarked;
                        });
                      },

                      icon: Icon(
                        isBookmarked
                            ? Icons.bookmark
                            : Icons.bookmark_border,

                        size: 20,
                        color: primaryColor,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 10),

                // IMAGE AND GRAD-CAM CARD

                Container(
                  width: double.infinity,

                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(
                      color: const Color(0xFFE5DDDF),
                    ),
                  ),

                  clipBehavior: Clip.antiAlias,

                  child: Column(
                    children: [

                      // SELECTED IMAGE

                      SizedBox(
                        height: 155,
                        width: double.infinity,

                        child: widget.imageFile != null
                            ? Image.file(
                                widget.imageFile!,
                                fit: BoxFit.cover,
                              )
                            : Container(
                                color: const Color(0xFFF1DFCF),
                                alignment: Alignment.center,
                                child: const Icon(
                                  Icons.image_outlined,
                                  size: 48,
                                  color: Color(0xFF9D8A7B),
                                ),
                              ),
                      ),

                      // GRAD-CAM AND ORIGINAL PHOTO

                      Padding(
                        padding: const EdgeInsets.all(10),

                        child: Column(
                          children: [

                            Container(
                              height: 32,

                              decoration: BoxDecoration(
                                color: const Color(0xFFF7F2F3),
                                borderRadius: BorderRadius.circular(20),
                              ),

                              child: Row(
                                children: [

                                  Expanded(
                                    child: GestureDetector(
                                      onTap: () {
                                        setState(() {
                                          showGradCAM = true;
                                        });
                                      },

                                      child: Container(
                                        alignment: Alignment.center,

                                        decoration: BoxDecoration(
                                          color: showGradCAM
                                              ? primaryColor
                                              : Colors.transparent,

                                          borderRadius:
                                              BorderRadius.circular(20),
                                        ),

                                        child: Text(
                                          "Grad-CAM",
                                          style: TextStyle(
                                            fontSize: 9,
                                            fontWeight: FontWeight.bold,

                                            color: showGradCAM
                                                ? Colors.white
                                                : Colors.black87,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),

                                  Expanded(
                                    child: GestureDetector(
                                      onTap: () {
                                        setState(() {
                                          showGradCAM = false;
                                        });
                                      },

                                      child: Container(
                                        alignment: Alignment.center,

                                        decoration: BoxDecoration(
                                          color: !showGradCAM
                                              ? primaryColor
                                              : Colors.transparent,

                                          borderRadius:
                                              BorderRadius.circular(20),
                                        ),

                                        child: Text(
                                          "Original Photo",
                                          style: TextStyle(
                                            fontSize: 9,
                                            fontWeight: FontWeight.bold,

                                            color: !showGradCAM
                                                ? Colors.white
                                                : Colors.black87,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),

                            const SizedBox(height: 8),

                            Text(
                              showGradCAM
                                  ? "Grad-CAM visualization will appear "
                                    "after connecting the trained AI model."
                                  : "Original uploaded skin image.",

                              style: const TextStyle(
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

                // AI SCREENING RESULT CARD

                Container(
                  width: double.infinity,

                  padding: const EdgeInsets.all(12),

                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),

                    border: Border.all(
                      color: const Color(0xFFE5DDDF),
                    ),
                  ),

                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,

                    children: [

                      // RISK LEVEL

                      Row(
                        mainAxisAlignment:
                            MainAxisAlignment.spaceBetween,

                        children: [

                          const Text(
                            "AI Screening",
                            style: TextStyle(
                              fontSize: 9,
                              color: Colors.black54,
                            ),
                          ),

                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 9,
                              vertical: 5,
                            ),

                            decoration: BoxDecoration(
                              color: const Color(0xFFFCE5CD),
                              borderRadius: BorderRadius.circular(15),
                            ),

                            child: const Row(
                              children: [

                                Icon(
                                  Icons.access_time,
                                  size: 10,
                                  color: Color(0xFF8A4F12),
                                ),

                                SizedBox(width: 4),

                                Text(
                                  "Demo: Moderate Risk",
                                  style: TextStyle(
                                    fontSize: 8,
                                    color: Color(0xFF8A4F12),
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 8),

                      const Text(
                        "Sample Lesion Classification",

                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 10),

                      // CONFIDENCE SCORE

                      Row(
                        mainAxisAlignment:
                            MainAxisAlignment.spaceBetween,

                        children: [

                          const Text(
                            "Model confidence (sample)",
                            style: TextStyle(
                              fontSize: 9,
                              color: Colors.black54,
                            ),
                          ),

                          const Text(
                            "78%",
                            style: TextStyle(
                              fontSize: 9,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 5),

                      ClipRRect(
                        borderRadius: BorderRadius.circular(10),

                        child: const LinearProgressIndicator(
                          value: 0.78,
                          minHeight: 5,
                          backgroundColor: Color(0xFFEAE3E5),
                          valueColor: AlwaysStoppedAnimation(
                            Color(0xFF995A16),
                          ),
                        ),
                      ),

                      const SizedBox(height: 12),

                      // RECOMMENDATION

                      Container(
                        width: double.infinity,

                        padding: const EdgeInsets.all(10),

                        decoration: BoxDecoration(
                          color: const Color(0xFFFCE5CD),
                          borderRadius: BorderRadius.circular(10),
                        ),

                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,

                          children: [

                            const Text(
                              "Recommended next step",

                              style: TextStyle(
                                fontSize: 10,
                                fontWeight: FontWeight.bold,
                                color: Color(0xFF6E4217),
                              ),
                            ),

                            const SizedBox(height: 5),

                            const Text(
                              "This is sample recommendation text. "
                              "Connect your validated AI model and "
                              "clinical triage rules to display an "
                              "appropriate recommendation.",

                              style: TextStyle(
                                fontSize: 9,
                                color: Color(0xFF6E4217),
                                height: 1.5,
                              ),
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 10),

                      // FIND DERMATOLOGIST BUTTON

                      SizedBox(
                        width: double.infinity,
                        height: 38,

                        child: ElevatedButton.icon(
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => const Doctors(),
                              ),
                            );
                          },

                          icon: const Icon(
                            Icons.add_box_outlined,
                            size: 14,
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
                    ],
                  ),
                ),

                const SizedBox(height: 12),

                // MEDICAL DISCLAIMER

                Container(
                  width: double.infinity,

                  padding: const EdgeInsets.all(12),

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
                        size: 14,
                        color: primaryColor,
                      ),

                      const SizedBox(width: 8),

                      const Expanded(
                        child: Text(
                          "Medical disclaimer: AI predictions are "
                          "preliminary screening support, not a medical "
                          "diagnosis. A low-risk result never proves "
                          "a lesion is harmless.",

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

      bottomNavigationBar: const SkinovaBottomNavigationBar(currentIndex: 1),
    );
  }
}
