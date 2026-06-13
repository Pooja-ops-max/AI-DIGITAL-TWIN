import 'package:flutter/material.dart';

class MedicationPage extends StatefulWidget {
  const MedicationPage({super.key});

  @override
  State<MedicationPage> createState() => _MedicationPageState();
}

class _MedicationPageState extends State<MedicationPage> {
  final List<Map<String, dynamic>> medicines = [];

  final TextEditingController medicineController = TextEditingController();

  final TextEditingController dosageController = TextEditingController();

  final TextEditingController timingController = TextEditingController();

  void addMedicine() {
    if (medicineController.text.isNotEmpty &&
        dosageController.text.isNotEmpty &&
        timingController.text.isNotEmpty) {
      setState(() {
        medicines.add({
          "name": medicineController.text,
          "dosage": dosageController.text,
          "timing": timingController.text,
        });
      });

      medicineController.clear();
      dosageController.clear();
      timingController.clear();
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
          "Medication Tracker",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),

      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.cyanAccent,
        onPressed: () {
          showDialog(
            context: context,
            builder: (context) {
              return AlertDialog(
                backgroundColor: const Color(0xFF121A2F),

                title: const Text(
                  "Add Medicine",
                  style: TextStyle(color: Colors.white),
                ),

                content: SingleChildScrollView(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      TextField(
                        controller: medicineController,
                        style: const TextStyle(color: Colors.white),

                        decoration: InputDecoration(
                          hintText: "Medicine Name",
                          hintStyle: const TextStyle(color: Colors.grey),

                          filled: true,
                          fillColor: const Color(0xFF1B233A),

                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(15),
                            borderSide: BorderSide.none,
                          ),
                        ),
                      ),

                      const SizedBox(height: 15),

                      TextField(
                        controller: dosageController,
                        style: const TextStyle(color: Colors.white),

                        decoration: InputDecoration(
                          hintText: "Dosage",
                          hintStyle: const TextStyle(color: Colors.grey),

                          filled: true,
                          fillColor: const Color(0xFF1B233A),

                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(15),
                            borderSide: BorderSide.none,
                          ),
                        ),
                      ),

                      const SizedBox(height: 15),

                      TextField(
                        controller: timingController,
                        style: const TextStyle(color: Colors.white),

                        decoration: InputDecoration(
                          hintText: "Timing",
                          hintStyle: const TextStyle(color: Colors.grey),

                          filled: true,
                          fillColor: const Color(0xFF1B233A),

                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(15),
                            borderSide: BorderSide.none,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                actions: [
                  TextButton(
                    onPressed: () {
                      Navigator.pop(context);
                    },

                    child: const Text(
                      "Cancel",
                      style: TextStyle(color: Colors.grey),
                    ),
                  ),

                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.cyanAccent,
                    ),

                    onPressed: () {
                      addMedicine();
                      Navigator.pop(context);
                    },

                    child: const Text(
                      "Save",
                      style: TextStyle(color: Colors.black),
                    ),
                  ),
                ],
              );
            },
          );
        },

        child: const Icon(Icons.add, color: Colors.black),
      ),

      body: medicines.isEmpty
          ? const Center(
              child: Text(
                "No medications added yet",
                style: TextStyle(color: Colors.grey, fontSize: 18),
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(20),

              itemCount: medicines.length,

              itemBuilder: (context, index) {
                final medicine = medicines[index];

                return Container(
                  margin: const EdgeInsets.only(bottom: 18),
                  padding: const EdgeInsets.all(20),

                  decoration: BoxDecoration(
                    color: const Color(0xFF121A2F),
                    borderRadius: BorderRadius.circular(25),
                  ),

                  child: Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(15),

                        decoration: BoxDecoration(
                          color: Colors.cyanAccent.withValues(alpha: 0.15),
                          borderRadius: BorderRadius.circular(18),
                        ),

                        child: const Icon(
                          Icons.medication,
                          color: Colors.cyanAccent,
                          size: 30,
                        ),
                      ),

                      const SizedBox(width: 18),

                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,

                          children: [
                            Text(
                              medicine["name"],
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                              ),
                            ),

                            const SizedBox(height: 8),

                            Text(
                              "Dosage: ${medicine["dosage"]}",
                              style: const TextStyle(
                                color: Colors.grey,
                                fontSize: 15,
                              ),
                            ),

                            const SizedBox(height: 5),

                            Text(
                              "Timing: ${medicine["timing"]}",
                              style: const TextStyle(
                                color: Colors.grey,
                                fontSize: 15,
                              ),
                            ),
                          ],
                        ),
                      ),

                      IconButton(
                        onPressed: () {
                          setState(() {
                            medicines.removeAt(index);
                          });
                        },

                        icon: const Icon(Icons.delete, color: Colors.redAccent),
                      ),
                    ],
                  ),
                );
              },
            ),
    );
  }
}
