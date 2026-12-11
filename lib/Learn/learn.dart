
import 'package:flutter/material.dart';
import 'package:flutter_skinova_/navigation/main_navigation.dart';



class Learn extends StatefulWidget {
  final bool showBottomNav;

  const Learn({super.key, this.showBottomNav = true});

  @override
  State<Learn> createState() => _LearnState();
}

class _LearnState extends State<Learn> {

  final Color primaryColor = const Color(0xFF451329);
  final Color backgroundColor = const Color(0xFFFAF7F8);

  // ABCDE GUIDE DATA

  final List<Map<String, String>> abcdeGuide = [

    {
      "letter": "A",
      "title": "Asymmetry",
      "description":
          "One half of the spot does not match the other half.",
    },

    {
      "letter": "B",
      "title": "Border",
      "description":
          "Edges are irregular, scalloped, notched, or poorly defined.",
    },

    {
      "letter": "C",
      "title": "Color",
      "description":
          "Multiple shades of brown, tan, black, red, white, or blue.",
    },

    {
      "letter": "D",
      "title": "Diameter",
      "description":
          "Larger than 6 mm across, though melanomas can be smaller.",
    },

    {
      "letter": "E",
      "title": "Evolving",
      "description":
          "Changing in size, shape, color, or starting to itch or bleed.",
    },
  ];

  // ABCDE GUIDE CARD

  Widget abcdeItem(Map<String, String> item) {

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),

      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,

        children: [

          // LETTER CIRCLE

          Container(
            height: 21,
            width: 21,

            decoration: BoxDecoration(
              color: primaryColor,
              shape: BoxShape.circle,
            ),

            alignment: Alignment.center,

            child: Text(
              item["letter"]!,

              style: const TextStyle(
                color: Colors.white,
                fontSize: 10,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),

          const SizedBox(width: 9),

          // DESCRIPTION

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,

              children: [

                Text(
                  item["title"]!,

                  style: const TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 2),

                Text(
                  item["description"]!,

                  style: const TextStyle(
                    fontSize: 8,
                    color: Colors.black54,
                    height: 1.4,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // SUN PROTECTION CARD

  Widget sunProtectionCard() {

    return Container(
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

          // SUN PROTECTION ILLUSTRATION

          Container(
            height: 100,
            width: double.infinity,

            decoration: const BoxDecoration(
              color: Color(0xFFF5ECDD),
            ),

            child: Stack(
              alignment: Alignment.center,

              children: [

                const Positioned(
                  top: 12,
                  right: 38,

                  child: Icon(
                    Icons.wb_sunny,
                    color: Color(0xFFE6AD50),
                    size: 30,
                  ),
                ),

                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.end,

                  children: const [

                    Icon(
                      Icons.local_florist,
                      size: 40,
                      color: Color(0xFF75875C),
                    ),

                    SizedBox(width: 5),

                    Icon(
                      Icons.spa,
                      size: 65,
                      color: Color(0xFF754B55),
                    ),

                    SizedBox(width: 7),

                    Icon(
                      Icons.wb_sunny_outlined,
                      size: 45,
                      color: Color(0xFFB77D35),
                    ),

                    SizedBox(width: 5),

                    Icon(
                      Icons.beach_access,
                      size: 50,
                      color: Color(0xFF9B683A),
                    ),
                  ],
                ),
              ],
            ),
          ),

          // INFORMATION

          Padding(
            padding: const EdgeInsets.all(10),

            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,

              children: const [

                Text(
                  "Broad-spectrum SPF 30+ daily",

                  style: TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                SizedBox(height: 5),

                Text(
                  "Wear UV-protective clothing, seek shade "
                  "between 10 AM and 4 PM, and avoid indoor "
                  "tanning beds.",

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
    );
  }

  // EXPANDABLE INFORMATION CARD

  Widget informationCard({
    required String title,
    required String subtitle,
    required List<String> details,
  }) {

    return Container(
      margin: const EdgeInsets.only(bottom: 6),

      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),

        border: Border.all(
          color: const Color(0xFFE5DDDF),
        ),
      ),

      child: Theme(
        data: Theme.of(context).copyWith(
          dividerColor: Colors.transparent,
        ),

        child: ExpansionTile(
          tilePadding: const EdgeInsets.symmetric(
            horizontal: 11,
            vertical: 0,
          ),

          childrenPadding: const EdgeInsets.fromLTRB(
            11, 0, 11, 12,
          ),

          iconColor: primaryColor,
          collapsedIconColor: primaryColor,

          trailing: const Icon(
            Icons.arrow_forward_ios,
            size: 12,
          ),

          title: Text(
            title,

            style: const TextStyle(
              fontSize: 10,
              fontWeight: FontWeight.w600,
            ),
          ),

          subtitle: Padding(
            padding: const EdgeInsets.only(top: 3),

            child: Text(
              subtitle,

              style: const TextStyle(
                fontSize: 8,
                color: Colors.black54,
              ),
            ),
          ),

          children: [

            ...details.map(
              (detail) => Padding(
                padding: const EdgeInsets.only(bottom: 6),

                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,

                  children: [

                    Icon(
                      Icons.circle,
                      size: 5,
                      color: primaryColor,
                    ),

                    const SizedBox(width: 7),

                    Expanded(
                      child: Text(
                        detail,

                        style: const TextStyle(
                          fontSize: 9,
                          color: Colors.black54,
                          height: 1.5,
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
              horizontal: 9,
              vertical: 9,
            ),

            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,

              children: [

                // HEADER

                const Text(
                  "Skin Education",

                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 3),

                const Text(
                  "ABCDE mole guide, warning signs, and sun care",

                  style: TextStyle(
                    fontSize: 8,
                    color: Colors.black54,
                  ),
                ),

                const Divider(
                  height: 16,
                  color: Color(0xFFEAE3E5),
                ),

                // ABCDE MOLE GUIDE

                const Text(
                  "ABCDE mole-checking guide",

                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                ),

                const SizedBox(height: 7),

                Container(
                  width: double.infinity,

                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 5,
                  ),

                  decoration: BoxDecoration(
                    color: Colors.white,

                    borderRadius: BorderRadius.circular(15),

                    border: Border.all(
                      color: const Color(0xFFE5DDDF),
                    ),
                  ),

                  child: Column(
                    children: [

                      for (int i = 0; i < abcdeGuide.length; i++) ...[

                        abcdeItem(abcdeGuide[i]),

                        if (i != abcdeGuide.length - 1)
                          const Divider(
                            height: 1,
                            color: Color(0xFFEAE3E5),
                          ),
                      ],
                    ],
                  ),
                ),

                const SizedBox(height: 13),

                // SUN PROTECTION SECTION

                const Text(
                  "Sun protection & skin care",

                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                ),

                const SizedBox(height: 7),

                sunProtectionCard(),

                const SizedBox(height: 13),

                // CONDITIONS AND FAQ

                const Text(
                  "Conditions & FAQs",

                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                ),

                const SizedBox(height: 7),

                informationCard(
                  title: "Common skin conditions",

                  subtitle:
                      "Benign nevi, keratosis, and warning signs",

                  details: [

                    "Benign nevi: Common moles that are "
                    "usually harmless.",

                    "Keratosis: Skin growths that may appear "
                    "rough, thickened, or scaly.",

                    "Warning signs: Changes in size, shape, "
                    "color, itching, or bleeding should be "
                    "evaluated by a dermatologist.",

                    "A healthcare professional should assess "
                    "any suspicious or changing skin lesion.",
                  ],
                ),

                informationCard(
                  title: "Frequently asked questions",

                  subtitle:
                      "How EfficientNet & Grad-CAM work",

                  details: [

                    "What is EfficientNet? It is a deep learning "
                    "image classification architecture that can "
                    "be used to analyse skin lesion images.",

                    "What is Grad-CAM? It is a visualization "
                    "technique that highlights image regions "
                    "that influence a model's prediction.",

                    "Can Skinova diagnose skin cancer? No. "
                    "Skinova provides preliminary screening "
                    "support and does not replace professional "
                    "medical diagnosis.",

                    "Should I consult a dermatologist? Consult "
                    "a healthcare professional if you notice "
                    "a suspicious or changing skin lesion.",
                  ],
                ),

                const SizedBox(height: 12),
              ],
            ),
          ),
        ),
      ),

      bottomNavigationBar: widget.showBottomNav
          ? const SkinovaBottomNavigationBar(currentIndex: 3)
          : null,
    );
  }
}
