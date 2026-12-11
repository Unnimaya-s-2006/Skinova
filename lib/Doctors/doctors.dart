
import 'package:flutter/material.dart';
import 'package:flutter_skinova_/Appoinment/Appoinment.dart';
import 'package:flutter_skinova_/navigation/main_navigation.dart';

class Doctors extends StatefulWidget {
  const Doctors({super.key});

  @override
  State<Doctors> createState() => _DoctorsState();
}

class _DoctorsState extends State<Doctors> {

  final Color primaryColor = const Color(0xFF451329);
  final Color backgroundColor = const Color(0xFFFAF7F8);

  // SAMPLE DOCTOR DETAILS

  final List<Map<String, String>> doctors = [

    {
      "category": "Board-Certified Dermatologist",
      "name": "Dr. Karthik S, MD",
      "clinic": "City Dermatology & Laser Center",
      "address": "420 Oakridge Medical Plaza, Suite 3B",
      "phone": "(415) 555-0194",
    },

    {
      "category": "Hospital Dermatology Unit",
      "name": "Bayview Medical Clinic",
      "clinic": "Dr. Marcus Vance - Dermoscopy & Screening",
      "address": "880 Harbor View Ave, Building C",
      "phone": "(415) 555-0248",
    },
  ];

  // BOOK VISIT BUTTON

  void bookVisit(String doctorName) {

    showDialog(
      context: context,

      builder: (context) {

        return AlertDialog(

          title: const Text(
            "Book an Appointment",
            style: TextStyle(fontSize: 16),
          ),

          content: Text(
            "You selected $doctorName. "
            "Appointment booking will be connected soon.",
            style: const TextStyle(fontSize: 12),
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

  // CLINIC WEBSITE BUTTON

  void openClinicWebsite(String clinicName) {

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          "Website link for $clinicName is not configured yet.",
        ),
      ),
    );
  }

  // DOCTOR INFORMATION CARD

  Widget doctorCard(Map<String, String> doctor) {

    return Container(
      width: double.infinity,
      height: 224,

      margin: const EdgeInsets.only(bottom: 9),

      padding: const EdgeInsets.all(12),

      decoration: BoxDecoration(
        color: Colors.white,

        borderRadius: BorderRadius.circular(19),

        border: Border.all(
          color: const Color(0xFFB8A3C9),
          width: 1,
        ),
      ),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,

        children: [

          // CATEGORY

          Text(
            doctor["category"]!,

            style: const TextStyle(
              fontSize: 8,
              color: Color(0xFF66526B),
              fontWeight: FontWeight.w500,
            ),
          ),

          const SizedBox(height: 5),

          // DOCTOR / CLINIC NAME

          Text(
            doctor["name"]!,

            style: const TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: Colors.black87,
            ),
          ),

          const SizedBox(height: 4),

          // SPECIALIZATION

          Text(
            doctor["clinic"]!,

            style: const TextStyle(
              fontSize: 9,
              color: Colors.black54,
            ),
          ),

          const SizedBox(height: 12),

          // ADDRESS

          Row(
            crossAxisAlignment: CrossAxisAlignment.start,

            children: [

              const Icon(
                Icons.location_on_outlined,
                size: 13,
                color: Colors.black54,
              ),

              const SizedBox(width: 6),

              Expanded(
                child: Text(
                  doctor["address"]!,

                  style: const TextStyle(
                    fontSize: 9,
                    color: Colors.black87,
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 5),

          // PHONE NUMBER

          Row(
            children: [

              const Icon(
                Icons.call_outlined,
                size: 13,
                color: Colors.black54,
              ),

              const SizedBox(width: 6),

              Text(
                doctor["phone"]!,

                style: const TextStyle(
                  fontSize: 9,
                  color: Colors.black87,
                ),
              ),
            ],
          ),

          const SizedBox(height: 10),

          // BUTTONS

          Row(
            children: [

              Expanded(
                child: SizedBox(
                  height: 32,

                  child: ElevatedButton(
                    onPressed: () {
                    Navigator.push(context, MaterialPageRoute(builder: (context)=>Appointment()));
                    },

                    style: ElevatedButton.styleFrom(
                      backgroundColor: primaryColor,
                      foregroundColor: Colors.white,
                      elevation: 0,

                      padding: EdgeInsets.zero,

                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                    ),

                    child: const Text(
                      "Book Visit",

                      style: TextStyle(
                        fontSize: 9,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ),

              const SizedBox(width: 8),

              Expanded(
                child: SizedBox(
                  height: 32,

                  child: OutlinedButton(
                    onPressed: () {
                      openClinicWebsite(doctor["name"]!);
                    },

                    style: OutlinedButton.styleFrom(
                      foregroundColor: Colors.black87,

                      padding: EdgeInsets.zero,

                      side: const BorderSide(
                        color: Color(0xFFE5DDDF),
                      ),

                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                    ),

                    child: const Text(
                      "Clinic Website",

                      style: TextStyle(
                        fontSize: 9,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: backgroundColor,

      body: SafeArea(

        child: Column(
          children: [

            // HEADER

            Container(
              width: double.infinity,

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

                  // BACK BUTTON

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

                  // TITLE

                  const Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,

                      children: [

                        Text(
                          "Find Doctors",

                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        SizedBox(height: 2),

                        Text(
                          "Dermatologists & nearby clinics",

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

            // DOCTOR LIST

            Expanded(
              child: ListView.builder(

                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 10,
                ),

                itemCount: doctors.length,

                itemBuilder: (context, index) {

                  return doctorCard(doctors[index]);
                },
              ),
            ),
          ],
        ),
      ),

      bottomNavigationBar: const SkinovaBottomNavigationBar(currentIndex: 0),
    );
  }
}
