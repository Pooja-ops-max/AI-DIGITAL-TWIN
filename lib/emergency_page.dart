import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class EmergencyPage extends StatefulWidget {
  const EmergencyPage({super.key});

  @override
  State<EmergencyPage> createState() => _EmergencyPageState();
}

class _EmergencyPageState extends State<EmergencyPage> {
  final TextEditingController nameController = TextEditingController();

  final TextEditingController relationController = TextEditingController();

  final TextEditingController phoneController = TextEditingController();

  List<Map<String, String>> contacts = [];

  Future<void> makePhoneCall(String phoneNumber) async {
    final Uri url = Uri.parse('tel:$phoneNumber');

    if (await canLaunchUrl(url)) {
      await launchUrl(url);
    } else {
      throw Exception('Could not launch $url');
    }
  }

  void addContact() {
    if (nameController.text.isNotEmpty &&
        phoneController.text.isNotEmpty &&
        relationController.text.isNotEmpty) {
      setState(() {
        contacts.add({
          "name": nameController.text,
          "relation": relationController.text,
          "phone": phoneController.text,
        });
      });

      nameController.clear();
      relationController.clear();
      phoneController.clear();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0B1020),

      appBar: AppBar(
        backgroundColor: const Color(0xFF0B1020),
        elevation: 0,
        title: const Text(
          "Emergency",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [
            /// Emergency Banner
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(25),

              decoration: BoxDecoration(
                color: Colors.redAccent,
                borderRadius: BorderRadius.circular(25),
              ),

              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,

                children: [
                  Icon(Icons.warning_rounded, color: Colors.white, size: 50),

                  SizedBox(height: 20),

                  Text(
                    "Emergency Assistance",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  SizedBox(height: 10),

                  Text(
                    "Quickly contact emergency services and trusted contacts.",
                    style: TextStyle(color: Colors.white70, fontSize: 16),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 30),

            /// Emergency Services
            const Text(
              "Emergency Services",
              style: TextStyle(
                color: Colors.white,
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 20),

            emergencyCard(
              title: "Ambulance",
              subtitle: "Call emergency ambulance service",
              icon: Icons.local_hospital,
              color: Colors.redAccent,
              number: "108",
            ),

            const SizedBox(height: 15),

            emergencyCard(
              title: "Police",
              subtitle: "Call police emergency",
              icon: Icons.local_police,
              color: Colors.blueAccent,
              number: "100",
            ),

            const SizedBox(height: 15),

            emergencyCard(
              title: "Women Helpline",
              subtitle: "Emergency women support",
              icon: Icons.support_agent,
              color: Colors.purpleAccent,
              number: "1091",
            ),

            const SizedBox(height: 35),

            /// Add Contact Section
            const Text(
              "Add Trusted Contacts",
              style: TextStyle(
                color: Colors.white,
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 20),

            textField(
              controller: nameController,
              hint: "Enter Name",
              icon: Icons.person,
            ),

            const SizedBox(height: 15),

            textField(
              controller: relationController,
              hint: "Relation",
              icon: Icons.family_restroom,
            ),

            const SizedBox(height: 15),

            textField(
              controller: phoneController,
              hint: "Phone Number",
              icon: Icons.phone,
            ),

            const SizedBox(height: 20),

            SizedBox(
              width: double.infinity,
              height: 55,

              child: ElevatedButton(
                onPressed: addContact,

                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.redAccent,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(18),
                  ),
                ),

                child: const Text(
                  "Add Contact",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 35),

            /// Display Contacts
            const Text(
              "Trusted Contacts",
              style: TextStyle(
                color: Colors.white,
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 20),

            if (contacts.isEmpty)
              const Text(
                "No contacts added yet",
                style: TextStyle(color: Colors.grey, fontSize: 16),
              ),

            ...contacts.map(
              (contact) => Padding(
                padding: const EdgeInsets.only(bottom: 15),

                child: trustedContactCard(
                  name: contact["name"]!,
                  relation: contact["relation"]!,
                  phone: contact["phone"]!,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget textField({
    required TextEditingController controller,
    required String hint,
    required IconData icon,
  }) {
    return TextField(
      controller: controller,

      style: const TextStyle(color: Colors.white),

      decoration: InputDecoration(
        hintText: hint,
        hintStyle: const TextStyle(color: Colors.grey),

        prefixIcon: Icon(icon, color: Colors.redAccent),

        filled: true,
        fillColor: const Color(0xFF121A2F),

        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(18),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }

  Widget emergencyCard({
    required String title,
    required String subtitle,
    required IconData icon,
    required Color color,
    required String number,
  }) {
    return GestureDetector(
      onTap: () {
        makePhoneCall(number);
      },

      child: Container(
        padding: const EdgeInsets.all(20),

        decoration: BoxDecoration(
          color: const Color(0xFF121A2F),
          borderRadius: BorderRadius.circular(22),
        ),

        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(15),

              decoration: BoxDecoration(
                color: color.withOpacity(0.15),
                borderRadius: BorderRadius.circular(18),
              ),

              child: Icon(icon, color: color, size: 32),
            ),

            const SizedBox(width: 20),

            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,

                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 6),

                  Text(subtitle, style: const TextStyle(color: Colors.grey)),
                ],
              ),
            ),

            const Icon(Icons.call, color: Colors.greenAccent),
          ],
        ),
      ),
    );
  }

  Widget trustedContactCard({
    required String name,
    required String relation,
    required String phone,
  }) {
    return GestureDetector(
      onTap: () {
        makePhoneCall(phone);
      },

      child: Container(
        padding: const EdgeInsets.all(20),

        decoration: BoxDecoration(
          color: const Color(0xFF121A2F),
          borderRadius: BorderRadius.circular(22),
        ),

        child: Row(
          children: [
            const CircleAvatar(
              radius: 28,
              backgroundColor: Colors.redAccent,

              child: Icon(Icons.person, color: Colors.white),
            ),

            const SizedBox(width: 18),

            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,

                children: [
                  Text(
                    name,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 5),

                  Text(relation, style: const TextStyle(color: Colors.grey)),

                  const SizedBox(height: 5),

                  Text(phone, style: const TextStyle(color: Colors.redAccent)),
                ],
              ),
            ),

            const Icon(Icons.phone, color: Colors.greenAccent),
          ],
        ),
      ),
    );
  }
}
