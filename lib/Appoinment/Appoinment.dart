
import 'package:flutter/material.dart';
import 'package:flutter_skinova_/History/history.dart';
import 'package:flutter_skinova_/HomePage/home.dart';
import 'package:flutter_skinova_/Learn/learn.dart';
import 'package:flutter_skinova_/Profile/profile.dart';
import 'package:flutter_skinova_/Scan/Scan.dart';
class Appointment extends StatefulWidget {
  const Appointment({super.key});

  @override
  State<Appointment> createState() => _AppointmentState();
}

class _AppointmentState extends State<Appointment> {

  final Color primaryColor = const Color(0xFF451329);
  final Color backgroundColor = const Color(0xFFFAF7F8);

  // SELECTED VISIT TYPE

  int selectedVisit = 0;

  // SELECTED DATE

  int selectedDate = 0;

  // SELECTED TIME

  int selectedTime = 0;

  // AI REPORT SHARING

  bool shareReport = true;

  // APPOINTMENT DATES

  final List<Map<String, String>> dates = [

    {
      "day": "Fri",
      "date": "Dec 11",
    },

    {
      "day": "Mon",
      "date": "Dec 14",
    },

    {
      "day": "Tue",
      "date": "Dec 15",
    },

    {
      "day": "Wed",
      "date": "Dec 16",
    },
  ];

  // APPOINTMENT TIME SLOTS

  final List<String> times = [

    "09:30 AM",
    "11:15 AM",
    "02:00 PM",
    "04:15 PM",
  ];

  // COMMON TEXT STYLE

  Widget sectionTitle(String title) {

    return Padding(
      padding: const EdgeInsets.only(bottom: 8),

      child: Text(
        title,

        style: const TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.w600,
          color: Colors.black87,
        ),
      ),
    );
  }

  // DOCTOR INFORMATION CARD

  Widget doctorCard() {

    return Container(
      width: double.infinity,

      padding: const EdgeInsets.all(11),

      decoration: BoxDecoration(
        color: Colors.white,

        borderRadius: BorderRadius.circular(17),

        border: Border.all(
          color: const Color(0xFFE5DDDF),
        ),
      ),

      child: Row(
        children: [

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,

              children: [

                const Text(
                  "Board-Certified Dermatologist",

                  style: TextStyle(
                    fontSize: 8,
                    color: Color(0xFF66526B),
                  ),
                ),

                const SizedBox(height: 4),

                const Text(
                  "Dr. Karthik S, MD",

                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 4),

                const Text(
                  "420 Oakridge Medical Plaza, Suite 3B",

                  style: TextStyle(
                    fontSize: 8,
                    color: Colors.black54,
                  ),
                ),
              ],
            ),
          ),

          Container(
            height: 35,
            width: 35,

            decoration: BoxDecoration(
              color: const Color(0xFFF4E3E8),
              borderRadius: BorderRadius.circular(10),
            ),

            child: Icon(
              Icons.medical_services_outlined,
              color: primaryColor,
              size: 18,
            ),
          ),
        ],
      ),
    );
  }

  // VISIT TYPE CARD

  Widget visitTypeCard({
    required int index,
    required IconData icon,
    required String title,
    required String subtitle,
  }) {

    bool isSelected = selectedVisit == index;

    return Expanded(
      child: GestureDetector(

        onTap: () {

          setState(() {
            selectedVisit = index;
          });
        },

        child: Container(
          height: 65,

          padding: const EdgeInsets.all(9),

          decoration: BoxDecoration(
            color: isSelected
                ? primaryColor
                : Colors.white,

            borderRadius: BorderRadius.circular(13),

            border: Border.all(
              color: isSelected
                  ? primaryColor
                  : const Color(0xFFE5DDDF),
            ),
          ),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,

            children: [

              Icon(
                icon,
                size: 14,

                color: isSelected
                    ? Colors.white
                    : Colors.black87,
              ),

              const SizedBox(height: 4),

              Text(
                title,

                style: TextStyle(
                  fontSize: 9,
                  fontWeight: FontWeight.bold,

                  color: isSelected
                      ? Colors.white
                      : Colors.black87,
                ),
              ),

              const SizedBox(height: 2),

              Text(
                subtitle,

                style: TextStyle(
                  fontSize: 8,

                  color: isSelected
                      ? Colors.white70
                      : Colors.black54,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // DATE SELECTION CARD

  Widget dateCard(int index) {

    bool isSelected = selectedDate == index;

    return Expanded(
      child: GestureDetector(

        onTap: () {

          setState(() {
            selectedDate = index;
          });
        },

        child: Container(
          height: 42,

          decoration: BoxDecoration(
            color: isSelected
                ? primaryColor
                : Colors.white,

            borderRadius: BorderRadius.circular(12),

            border: Border.all(
              color: isSelected
                  ? primaryColor
                  : const Color(0xFFE5DDDF),
            ),
          ),

          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,

            children: [

              Text(
                dates[index]["day"]!,

                style: TextStyle(
                  fontSize: 8,
                  color: isSelected
                      ? Colors.white
                      : Colors.black54,
                ),
              ),

              const SizedBox(height: 2),

              Text(
                dates[index]["date"]!,

                style: TextStyle(
                  fontSize: 9,
                  fontWeight: FontWeight.bold,

                  color: isSelected
                      ? Colors.white
                      : Colors.black87,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // TIME SELECTION CARD

  Widget timeCard(int index) {

    bool isSelected = selectedTime == index;

    return Expanded(
      child: GestureDetector(

        onTap: () {

          setState(() {
            selectedTime = index;
          });
        },

        child: Container(
          height: 32,

          alignment: Alignment.center,

          decoration: BoxDecoration(
            color: isSelected
                ? const Color(0xFFF4E1E7)
                : Colors.white,

            borderRadius: BorderRadius.circular(20),

            border: Border.all(
              color: isSelected
                  ? const Color(0xFFB98A9E)
                  : const Color(0xFFE5DDDF),
            ),
          ),

          child: Text(
            times[index],

            style: const TextStyle(
              fontSize: 9,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ),
    );
  }

  // AI SCREENING REPORT CARD

  Widget screeningCard() {

    return GestureDetector(

      onTap: () {

        setState(() {
          shareReport = !shareReport;
        });
      },

      child: Container(
        width: double.infinity,

        padding: const EdgeInsets.all(10),

        decoration: BoxDecoration(
          color: Colors.white,

          borderRadius: BorderRadius.circular(16),

          border: Border.all(
            color: const Color(0xFFE5DDDF),
          ),
        ),

        child: Row(
          children: [

            // IMAGE PLACEHOLDER

            Container(
              height: 36,
              width: 36,

              decoration: BoxDecoration(
                color: const Color(0xFFEAD5C4),
                borderRadius: BorderRadius.circular(8),
              ),

              child: const Icon(
                Icons.image_outlined,
                size: 18,
                color: Color(0xFF8B634D),
              ),
            ),

            const SizedBox(width: 9),

            // REPORT DETAILS

            const Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,

                children: [

                  Text(
                    "Atypical Melanocytic Nevus",

                    style: TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  SizedBox(height: 4),

                  Text(
                    "Dec 9  ·  Moderate Risk",

                    style: TextStyle(
                      fontSize: 8,
                      color: Colors.black54,
                    ),
                  ),
                ],
              ),
            ),

            // SELECTION ICON

            Icon(
              shareReport
                  ? Icons.check_circle
                  : Icons.circle_outlined,

              color: shareReport
                  ? primaryColor
                  : Colors.black38,

              size: 14,
            ),
          ],
        ),
      ),
    );
  }

  // CONFIRM APPOINTMENT

  void confirmAppointment() {

    showDialog(
      context: context,

      builder: (context) {

        return AlertDialog(

          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),

          title: const Text(
            "Confirm Appointment",

            style: TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.bold,
            ),
          ),

          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,

            children: [

              const Text(
                "Your appointment details:",

                style: TextStyle(fontSize: 11),
              ),

              const SizedBox(height: 10),

              Text(
                "Doctor: Dr. Karthik S, MD",
                style: const TextStyle(fontSize: 10),
              ),

              const SizedBox(height: 6),

              Text(
                "Visit: ${selectedVisit == 0 ? "In-Person" : "Video Consult"}",
                style: const TextStyle(fontSize: 10),
              ),

              const SizedBox(height: 6),

              Text(
                "Date: ${dates[selectedDate]["day"]}, ${dates[selectedDate]["date"]}",
                style: const TextStyle(fontSize: 10),
              ),

              const SizedBox(height: 6),

              Text(
                "Time: ${times[selectedTime]}",
                style: const TextStyle(fontSize: 10),
              ),

              const SizedBox(height: 6),

              Text(
                "Share AI report: ${shareReport ? "Yes" : "No"}",
                style: const TextStyle(fontSize: 10),
              ),
            ],
          ),

          actions: [

            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },

              child: Text(
                "Cancel",
                style: TextStyle(color: primaryColor),
              ),
            ),

            ElevatedButton(
              onPressed: () {

                Navigator.pop(context);

                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text(
                      "Appointment request submitted successfully.",
                    ),
                  ),
                );
              },

              style: ElevatedButton.styleFrom(
                backgroundColor: primaryColor,
                foregroundColor: Colors.white,
              ),

              child: const Text(
                "Confirm",
                style: TextStyle(fontSize: 10),
              ),
            ),
          ],
        );
      },
    );
  }

  // BOTTOM NAVIGATION

  Widget bottomNavigation() {

    return BottomNavigationBar(
      currentIndex: 0,

      type: BottomNavigationBarType.fixed,

      backgroundColor: Colors.white,

      selectedItemColor: primaryColor,
      unselectedItemColor: Colors.black54,

      selectedFontSize: 9,
      unselectedFontSize: 9,

      onTap: (index) {

        Widget? page;

        switch (index) {

          case 0:
            page = const HomePage();
            break;

          case 1:
            page = const Scan();
            break;

          case 2:
            page = const History();
            break;

          case 3:
            page = const Learn();
            break;

          case 4:
            page = const Profile();
            break;
        }

        if (page != null) {

          Navigator.pushReplacement(
            context,

            MaterialPageRoute(
              builder: (context) => page!,
            ),
          );
        }
      },

      items: const [

        BottomNavigationBarItem(
          icon: Icon(Icons.home_outlined, size: 17),
          label: "Home",
        ),

        BottomNavigationBarItem(
          icon: Icon(Icons.camera_alt_outlined, size: 17),
          label: "Scan",
        ),

        BottomNavigationBarItem(
          icon: Icon(Icons.history, size: 17),
          label: "History",
        ),

        BottomNavigationBarItem(
          icon: Icon(Icons.menu_book_outlined, size: 17),
          label: "Learn",
        ),

        BottomNavigationBarItem(
          icon: Icon(Icons.person_outline, size: 17),
          label: "Profile",
        ),
      ],
    );
  }

  // MAIN SCREEN

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: backgroundColor,

      body: SafeArea(

        child: Column(
          children: [

            // HEADER

            Container(
              padding: const EdgeInsets.symmetric(
                horizontal: 12,
                vertical: 10,
              ),

              decoration: const BoxDecoration(
                border: Border(
                  bottom: BorderSide(
                    color: Color(0xFFEAE3E5),
                  ),
                ),
              ),

              child: Row(
                children: [

                  InkWell(
                    onTap: () {
                      Navigator.pop(context);
                    },

                    child: Container(
                      height: 29,
                      width: 29,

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
                          "Book Appointment",

                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        SizedBox(height: 2),

                        Text(
                          "City Dermatology & Laser Center",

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
            ),

            // APPOINTMENT FORM

            Expanded(
              child: SingleChildScrollView(

                padding: const EdgeInsets.symmetric(
                  horizontal: 13,
                  vertical: 10,
                ),

                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,

                  children: [

                    // DOCTOR CARD

                    doctorCard(),

                    const SizedBox(height: 15),

                    // VISIT TYPE

                    sectionTitle("Visit type"),

                    Row(
                      children: [

                        visitTypeCard(
                          index: 0,
                          icon: Icons.medical_services_outlined,
                          title: "In-Person",
                          subtitle: "Dermoscopy exam",
                        ),

                        const SizedBox(width: 8),

                        visitTypeCard(
                          index: 1,
                          icon: Icons.video_call_outlined,
                          title: "Video Consult",
                          subtitle: "Initial review",
                        ),
                      ],
                    ),

                    const SizedBox(height: 15),

                    // DATE AND TIME

                    sectionTitle("Select date & time"),

                    Row(
                      children: [

                        for (int i = 0; i < dates.length; i++) ...[

                          dateCard(i),

                          if (i != dates.length - 1)
                            const SizedBox(width: 6),
                        ],
                      ],
                    ),

                    const SizedBox(height: 8),

                    // TIME SLOTS

                    Row(
                      children: [

                        timeCard(0),

                        const SizedBox(width: 7),

                        timeCard(1),
                      ],
                    ),

                    const SizedBox(height: 7),

                    Row(
                      children: [

                        timeCard(2),

                        const SizedBox(width: 7),

                        timeCard(3),
                      ],
                    ),

                    const SizedBox(height: 16),

                    // SHARE AI REPORT

                    sectionTitle(
                      "Share AI screening with doctor",
                    ),

                    screeningCard(),

                    const SizedBox(height: 15),

                    // CONFIRM BUTTON

                    SizedBox(
                      width: double.infinity,
                      height: 41,

                      child: ElevatedButton.icon(
                        onPressed: confirmAppointment,

                        icon: const Icon(
                          Icons.calendar_month_outlined,
                          size: 14,
                        ),

                        label: const Text(
                          "Confirm Appointment",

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

                    const SizedBox(height: 15),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),

    
    );
  }
}
