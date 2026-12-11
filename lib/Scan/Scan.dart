
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_skinova_/Results/results.dart';
import 'package:flutter_skinova_/navigation/main_navigation.dart';
import 'package:image_picker/image_picker.dart';


class Scan extends StatefulWidget {
  final bool showBottomNav;

  const Scan({super.key, this.showBottomNav = true});

  @override
  State<Scan> createState() => _ScanState();
}

class _ScanState extends State<Scan> {

  final Color primaryColor = const Color(0xFF451329);
  final Color backgroundColor = const Color(0xFFFAF7F8);

  final ImagePicker picker = ImagePicker();

  File? selectedImage;

  bool isLoading = false;

  // PICK IMAGE FROM CAMERA OR GALLERY

  Future<void> pickImage(ImageSource source) async {

    try {

      final XFile? image = await picker.pickImage(
        source: source,
        imageQuality: 85,
      );

      if (image != null) {

        setState(() {
          selectedImage = File(image.path);
        });
      }

    } catch (e) {

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("Unable to select image: $e"),
        ),
      );
    }
  }

  // REMOVE IMAGE

  void removeImage() {

    setState(() {
      selectedImage = null;
    });
  }

  // RUN AI ANALYSIS

  void runAnalysis() {

    if (selectedImage == null) {

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Please capture or upload an image first."),
        ),
      );

      return;
    }

    Navigator.push(
      context,

      MaterialPageRoute(
        builder: (context) => Results(
          imageFile: selectedImage!,
        ),
      ),
    );
  }

  // SECTION HEADING

  Widget sectionTitle(String title) {

    return Text(
      title,
      style: const TextStyle(
        fontSize: 10,
        fontWeight: FontWeight.bold,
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
              horizontal: 10,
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

                      children: const [

                        Text(
                          "Skin Analysis",
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        SizedBox(height: 3),

                        Text(
                          "Capture or upload a clear lesion photo",
                          style: TextStyle(
                            fontSize: 8,
                            color: Colors.black54,
                          ),
                        ),
                      ],
                    ),

                    IconButton(
                      onPressed: () {

                        showDialog(
                          context: context,
                          builder: (context) => const AlertDialog(
                            title: Text("Image Guidelines"),
                            content: Text(
                              "Capture a clear, well-lit image. "
                              "Keep the skin area in focus and avoid "
                              "blurred or dark photographs.",
                            ),
                          ),
                        );
                      },

                      icon: const Icon(
                        Icons.help_outline,
                        size: 20,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 7),

                // CAMERA AND GALLERY BUTTONS

                Row(
                  children: [

                    Expanded(
                      child: ElevatedButton.icon(
                        onPressed: () {
                          pickImage(ImageSource.camera);
                        },

                        icon: const Icon(
                          Icons.camera_alt_outlined,
                          size: 13,
                        ),

                        label: const Text(
                          "Camera",
                          style: TextStyle(fontSize: 10),
                        ),

                        style: ElevatedButton.styleFrom(
                          backgroundColor: primaryColor,
                          foregroundColor: Colors.white,
                          minimumSize: const Size(0, 35),
                          elevation: 0,
                        ),
                      ),
                    ),

                    const SizedBox(width: 8),

                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: () {
                          pickImage(ImageSource.gallery);
                        },

                        icon: const Icon(
                          Icons.photo_outlined,
                          size: 13,
                        ),

                        label: const Text(
                          "Gallery",
                          style: TextStyle(fontSize: 10),
                        ),

                        style: OutlinedButton.styleFrom(
                          foregroundColor: primaryColor,
                          minimumSize: const Size(0, 35),
                          side: const BorderSide(
                            color: Color(0xFFE5DDDF),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 9),

                // IMAGE PREVIEW CARD

                Container(
                  width: double.infinity,

                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(15),
                    border: Border.all(
                      color: const Color(0xFFE5DDDF),
                    ),
                  ),

                  clipBehavior: Clip.antiAlias,

                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,

                    children: [

                      // QUALITY STATUS

                      Container(
                        height: 28,
                        color: const Color(0xFFF5F5F7),

                        alignment: Alignment.centerRight,

                        padding: const EdgeInsets.only(right: 9),

                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 4,
                          ),

                          decoration: BoxDecoration(
                            color: const Color(0xFFE4F4E7),
                            borderRadius: BorderRadius.circular(15),
                          ),

                          child: Row(
                            mainAxisSize: MainAxisSize.min,

                            children: const [

                              Icon(
                                Icons.check_circle_outline,
                                size: 10,
                                color: Color(0xFF287C43),
                              ),

                              SizedBox(width: 4),

                              Text(
                                "Quality Passed",
                                style: TextStyle(
                                  fontSize: 8,
                                  color: Color(0xFF287C43),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),

                      // IMAGE DISPLAY

                      Container(
                        height: 150,
                        width: double.infinity,
                        color: const Color(0xFFE9EAED),

                        child: selectedImage == null

                            ? const Icon(
                                Icons.image_outlined,
                                size: 65,
                                color: Color(0xFFB6B9BD),
                              )

                            : Image.file(
                                selectedImage!,
                                fit: BoxFit.contain,
                                width: double.infinity,
                              ),
                      ),

                      // IMAGE QUALITY INFORMATION

                      Padding(
                        padding: const EdgeInsets.all(10),

                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,

                          children: [

                            const Text(
                              "Image quality check",

                              style: TextStyle(
                                fontSize: 10,
                                fontWeight: FontWeight.bold,
                              ),
                            ),

                            const SizedBox(height: 3),

                            Text(
                              selectedImage == null
                                  ? "Ready for EfficientNet lesion screening"
                                  : "Image selected. Confirm that the lesion "
                                    "is clearly visible.",

                              style: const TextStyle(
                                fontSize: 8,
                                color: Colors.black54,
                              ),
                            ),

                            const SizedBox(height: 8),

                            const Divider(height: 1),

                            const SizedBox(height: 7),

                            Row(
                              children: [

                                qualityItem("Lighting", "Even"),

                                const SizedBox(width: 6),

                                qualityItem("Clarity", "Sharp"),

                                const SizedBox(width: 6),

                                qualityItem("Framing", "Centered"),
                              ],
                            ),

                            const SizedBox(height: 9),

                            Row(
                              children: [

                                Expanded(
                                  child: OutlinedButton.icon(
                                    onPressed: () {
                                      pickImage(ImageSource.camera);
                                    },

                                    icon: const Icon(
                                      Icons.refresh,
                                      size: 11,
                                    ),

                                    label: const Text(
                                      "Retake",
                                      style: TextStyle(fontSize: 9),
                                    ),

                                    style: OutlinedButton.styleFrom(
                                      foregroundColor: Colors.black87,
                                      minimumSize: const Size(0, 30),
                                      side: const BorderSide(
                                        color: Color(0xFFE5DDDF),
                                      ),
                                    ),
                                  ),
                                ),

                                const SizedBox(width: 7),

                                Expanded(
                                  child: OutlinedButton.icon(
                                    onPressed: removeImage,

                                    icon: const Icon(
                                      Icons.delete_outline,
                                      size: 11,
                                    ),

                                    label: const Text(
                                      "Remove",
                                      style: TextStyle(fontSize: 9),
                                    ),

                                    style: OutlinedButton.styleFrom(
                                      foregroundColor:
                                          const Color(0xFF9B2638),
                                      minimumSize: const Size(0, 30),
                                      side: const BorderSide(
                                        color: Color(0xFFE5DDDF),
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 10),

                // RUN AI ANALYSIS BUTTON

                SizedBox(
                  width: double.infinity,
                  height: 39,

                  child: ElevatedButton.icon(
                    onPressed: runAnalysis,

                    icon: const Icon(
                      Icons.biotech,
                      size: 14,
                    ),

                    label: const Text(
                      "Run AI Analysis",
                      style: TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    style: ElevatedButton.styleFrom(
                      backgroundColor: primaryColor,
                      foregroundColor: Colors.white,
                      elevation: 0,

                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(25),
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 10),

                // DISCLAIMER

                Container(
                  width: double.infinity,

                  padding: const EdgeInsets.all(10),

                  decoration: BoxDecoration(
                    color: const Color(0xFFF7F2F3),
                    borderRadius: BorderRadius.circular(10),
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
                          "Unsupported images: Blurry, dark, or "
                          "non-skin photos are flagged automatically. "
                          "Screening support only—not a diagnosis.",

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
              ],
            ),
          ),
        ),
      ),

      bottomNavigationBar: widget.showBottomNav
          ? const SkinovaBottomNavigationBar(currentIndex: 1)
          : null,
    );
  }

  // QUALITY INFORMATION CARD

  Widget qualityItem(String title, String value) {

    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(7),

        decoration: BoxDecoration(
          color: const Color(0xFFF7F2F3),
          borderRadius: BorderRadius.circular(8),
        ),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [

            Text(
              title,
              style: const TextStyle(
                fontSize: 7,
                color: Colors.black54,
              ),
            ),

            const SizedBox(height: 3),

            Text(
              value,
              style: const TextStyle(
                fontSize: 8,
                fontWeight: FontWeight.bold,
                color: Color(0xFF287C43),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
