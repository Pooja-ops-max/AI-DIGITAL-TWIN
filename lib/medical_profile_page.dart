import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class MedicalProfilePage extends StatefulWidget {
  const MedicalProfilePage({super.key});

  @override
  State<MedicalProfilePage> createState() => _MedicalProfilePageState();
}

class _MedicalProfilePageState extends State<MedicalProfilePage> {
  final nameController = TextEditingController();
  final ageController = TextEditingController();
  final weightController = TextEditingController();
  final heightController = TextEditingController();
  final bloodGroupController = TextEditingController();
  final allergiesController = TextEditingController();
  final conditionsController = TextEditingController();
  final medicationsController = TextEditingController();
  final TextEditingController genderController = TextEditingController();

  Future<void> saveProfile() async {
    String uid = FirebaseAuth.instance.currentUser!.uid;

    await FirebaseFirestore.instance.collection('users').doc(uid).set({
      'name': nameController.text,
      'age': ageController.text,
      'gender': genderController.text,
      'height': heightController.text,
      'weight': weightController.text,
      'updatedAt': Timestamp.now(),
    });
  }

  String gender = "Female";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0B1020),

      appBar: AppBar(
        backgroundColor: const Color(0xFF0B1020),
        title: const Text("Medical Profile"),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),

        child: Column(
          children: [
            const CircleAvatar(
              radius: 50,
              backgroundColor: Colors.cyan,
              child: Icon(Icons.person, size: 50, color: Colors.black),
            ),

            const SizedBox(height: 25),

            buildField("Full Name", Icons.person, nameController),

            buildField("Age", Icons.calendar_today, ageController),

            buildField("Weight (kg)", Icons.monitor_weight, weightController),

            buildField("Height (cm)", Icons.height, heightController),

            buildField("Blood Group", Icons.bloodtype, bloodGroupController),

            const SizedBox(height: 20),

            Container(
              padding: const EdgeInsets.symmetric(horizontal: 20),

              decoration: BoxDecoration(
                color: const Color(0xFF121A2F),
                borderRadius: BorderRadius.circular(18),
              ),

              child: DropdownButton<String>(
                value: gender,
                dropdownColor: const Color(0xFF121A2F),
                isExpanded: true,
                underline: const SizedBox(),

                style: const TextStyle(color: Colors.white, fontSize: 16),

                items: const [
                  DropdownMenuItem(value: "Male", child: Text("Male")),

                  DropdownMenuItem(value: "Female", child: Text("Female")),

                  DropdownMenuItem(value: "Other", child: Text("Other")),
                ],

                onChanged: (value) {
                  setState(() {
                    gender = value!;
                  });
                },
              ),
            ),

            const SizedBox(height: 20),

            buildField("Allergies", Icons.warning, allergiesController),

            buildField(
              "Existing Medical Conditions",
              Icons.medical_information,
              conditionsController,
            ),

            buildField(
              "Current Medications",
              Icons.medication,
              medicationsController,
            ),

            const SizedBox(height: 35),

            SizedBox(
              width: double.infinity,
              height: 60,

              child: ElevatedButton(
                onPressed: () async {
                  await FirebaseFirestore.instance
                      .collection('users')
                      .doc(FirebaseAuth.instance.currentUser!.uid)
                      .set({
                        'name': nameController.text,
                        'age': ageController.text,
                        'gender': gender,
                        'height': heightController.text,
                        'weight': weightController.text,
                        'bloodGroup': bloodGroupController.text,
                        'allergies': allergiesController.text,
                        'conditions': conditionsController.text,
                        'medications': medicationsController.text,
                        'updatedAt': Timestamp.now(),
                      });

                  if (!mounted) return;

                  showDialog(
                    context: context,
                    builder: (context) {
                      return AlertDialog(
                        backgroundColor: const Color(0xFF121A2F),

                        title: const Text(
                          "Profile Saved",
                          style: TextStyle(color: Colors.white),
                        ),

                        content: const Text(
                          "Medical profile stored successfully.",
                          style: TextStyle(color: Colors.grey),
                        ),

                        actions: [
                          TextButton(
                            onPressed: () {
                              Navigator.pop(context);
                            },

                            child: const Text(
                              "OK",
                              style: TextStyle(color: Colors.cyanAccent),
                            ),
                          ),
                        ],
                      );
                    },
                  );
                },

                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.cyanAccent,

                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(18),
                  ),
                ),

                child: const Text(
                  "SAVE PROFILE",
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }

  Widget buildField(
    String hint,
    IconData icon,
    TextEditingController controller,
  ) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 20),

      child: TextField(
        controller: controller,

        style: const TextStyle(color: Colors.white),

        decoration: InputDecoration(
          hintText: hint,

          hintStyle: const TextStyle(color: Colors.grey),

          prefixIcon: Icon(icon, color: Colors.cyanAccent),

          filled: true,
          fillColor: const Color(0xFF121A2F),

          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(18),

            borderSide: BorderSide.none,
          ),
        ),
      ),
    );
  }
}
