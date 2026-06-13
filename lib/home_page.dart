import 'package:flutter/material.dart';

import 'medical_profile_page.dart';
import 'ai_diagnosis_page.dart';
import 'upload_report_page.dart';
import 'analytics_page.dart';
import 'medication_page.dart';
import 'settings_page.dart';
import 'notifications_page.dart';
import 'emergency_page.dart';
import 'timeline_page.dart';
import 'ai_chat_page.dart';

class HomePage extends StatefulWidget {
  final String username;

  const HomePage({super.key, required this.username});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final heartRateController = TextEditingController();
  final systolicController = TextEditingController();
  final diastolicController = TextEditingController();

  String result = '';

  void analyzeVitals() {
    final int heartRate = int.tryParse(heartRateController.text) ?? 0;
    final int systolic = int.tryParse(systolicController.text) ?? 0;
    final int diastolic = int.tryParse(diastolicController.text) ?? 0;

    String analysis = '';

    if (heartRate < 60) {
      analysis += 'Heart Rate is low.\nLie down and rest.\n\n';
    } else if (heartRate <= 100) {
      analysis += 'Heart Rate is normal.\n\n';
    } else {
      analysis +=
          'Heart Rate is high.\nSit calmly and recheck after 5 minutes.\n\n';
    }

    if (systolic < 90 || diastolic < 60) {
      analysis += 'Blood Pressure is low.\nDrink water and lie down.\n';
    } else if (systolic <= 120 && diastolic <= 80) {
      analysis += 'Blood Pressure is normal.\n';
    } else if (systolic <= 139 || diastolic <= 89) {
      analysis += 'Blood Pressure is slightly elevated.\n';
    } else {
      analysis += 'Blood Pressure is high.\nPlease consult a doctor.\n';
    }

    setState(() {
      result = analysis;
    });
  }

  @override
  void dispose() {
    heartRateController.dispose();
    systolicController.dispose();
    diastolicController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0B1020),
      appBar: AppBar(
        backgroundColor: const Color(0xFF0B1020),
        elevation: 0,
        title: const Text(
          'AI Medical Twin',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const NotificationsPage(),
                ),
              );
            },
          ),
          IconButton(
            icon: const Icon(Icons.settings),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const SettingsPage()),
              );
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Hello ${widget.username}!',
              style: const TextStyle(
                color: Colors.white,
                fontSize: 30,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'Your AI Medical Twin is monitoring your health',
              style: TextStyle(color: Colors.grey, fontSize: 16),
            ),
            const SizedBox(height: 30),

            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(25),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(30),
                gradient: const LinearGradient(
                  colors: [Color(0xFF00C6FF), Color(0xFF0072FF)],
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(14),
                        decoration: BoxDecoration(
                          color: Colors.white.withAlpha(46),
                          borderRadius: BorderRadius.circular(18),
                        ),
                        child: const Icon(
                          Icons.health_and_safety,
                          color: Colors.white,
                          size: 32,
                        ),
                      ),
                      const SizedBox(width: 16),
                      const Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Health Snapshot',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 24,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            SizedBox(height: 6),
                            Text(
                              'Stay updated with your profile, reports, and care reminders.',
                              style: TextStyle(
                                color: Colors.white70,
                                fontSize: 14,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),
                  LayoutBuilder(
                    builder: (context, constraints) {
                      final cards = [
                        healthCard(
                          icon: Icons.person,
                          title: 'Profile',
                          value: 'Ready',
                          color: Colors.cyanAccent,
                        ),
                        healthCard(
                          icon: Icons.description,
                          title: 'Reports',
                          value: 'Upload',
                          color: Colors.greenAccent,
                        ),
                        healthCard(
                          icon: Icons.notifications_active,
                          title: 'Alerts',
                          value: 'On',
                          color: Colors.orangeAccent,
                        ),
                      ];

                      if (constraints.maxWidth >= 650) {
                        return Row(
                          children: [
                            for (int i = 0; i < cards.length; i++) ...[
                              Expanded(child: cards[i]),
                              if (i != cards.length - 1)
                                const SizedBox(width: 14),
                            ],
                          ],
                        );
                      }

                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          for (int i = 0; i < cards.length; i++) ...[
                            cards[i],
                            if (i != cards.length - 1)
                              const SizedBox(height: 14),
                          ],
                        ],
                      );
                    },
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: const Color(0xFF121A2F),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Column(
                children: [
                  TextField(
                    controller: heartRateController,
                    keyboardType: TextInputType.number,
                    style: const TextStyle(color: Colors.white),
                    decoration: const InputDecoration(
                      labelText: 'Heart Rate',
                      labelStyle: TextStyle(color: Colors.grey),
                      enabledBorder: UnderlineInputBorder(
                        borderSide: BorderSide(color: Colors.grey),
                      ),
                      focusedBorder: UnderlineInputBorder(
                        borderSide: BorderSide(color: Colors.cyanAccent),
                      ),
                    ),
                  ),
                  const SizedBox(height: 15),
                  TextField(
                    controller: systolicController,
                    keyboardType: TextInputType.number,
                    style: const TextStyle(color: Colors.white),
                    decoration: const InputDecoration(
                      labelText: 'Systolic BP',
                      labelStyle: TextStyle(color: Colors.grey),
                      enabledBorder: UnderlineInputBorder(
                        borderSide: BorderSide(color: Colors.grey),
                      ),
                      focusedBorder: UnderlineInputBorder(
                        borderSide: BorderSide(color: Colors.cyanAccent),
                      ),
                    ),
                  ),
                  const SizedBox(height: 15),
                  TextField(
                    controller: diastolicController,
                    keyboardType: TextInputType.number,
                    style: const TextStyle(color: Colors.white),
                    decoration: const InputDecoration(
                      labelText: 'Diastolic BP',
                      labelStyle: TextStyle(color: Colors.grey),
                      enabledBorder: UnderlineInputBorder(
                        borderSide: BorderSide(color: Colors.grey),
                      ),
                      focusedBorder: UnderlineInputBorder(
                        borderSide: BorderSide(color: Colors.cyanAccent),
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                  ElevatedButton(
                    onPressed: analyzeVitals,
                    child: const Text('Analyze'),
                  ),
                  const SizedBox(height: 20),
                  Text(result, style: const TextStyle(color: Colors.white)),
                ],
              ),
            ),

            const SizedBox(height: 24),

            featureButton(
              context: context,
              icon: Icons.person,
              iconColor: Colors.cyanAccent,
              title: 'Medical Profile',
              subtitle: 'Manage your personal medical data',
              page: const MedicalProfilePage(),
            ),

            const SizedBox(height: 20),

            featureButton(
              context: context,
              icon: Icons.smart_toy,
              iconColor: Colors.cyanAccent,
              title: 'AI Diagnosis',
              subtitle: 'Chat with AI about symptoms and reports',
              page: const AIDiagnosisPage(),
            ),

            const SizedBox(height: 20),

            featureButton(
              context: context,
              icon: Icons.smart_toy,
              iconColor: Colors.purpleAccent,
              title: 'AI Assistant',
              subtitle: 'Ask health questions',
              page: const AIChatPage(),
            ),

            const SizedBox(height: 20),

            featureButton(
              context: context,
              icon: Icons.upload_file,
              iconColor: Colors.lightBlueAccent,
              title: 'Upload Reports',
              subtitle: 'Upload scans, reports and PDFs',
              page: const UploadReportPage(),
            ),

            const SizedBox(height: 20),

            featureButton(
              context: context,
              icon: Icons.analytics,
              iconColor: Colors.greenAccent,
              title: 'Analytics',
              subtitle: 'View your medical insights and trends',
              page: const AnalyticsPage(),
            ),

            const SizedBox(height: 20),

            featureButton(
              context: context,
              icon: Icons.medication,
              iconColor: Colors.orangeAccent,
              title: 'Medication Tracker',
              subtitle: 'Track medicines and reminders',
              page: const MedicationPage(),
            ),

            const SizedBox(height: 20),

            featureButton(
              context: context,
              icon: Icons.emergency,
              iconColor: Colors.redAccent,
              title: 'Emergency',
              subtitle: 'Quick access to emergency services',
              page: const EmergencyPage(),
            ),

            const SizedBox(height: 20),

            featureButton(
              context: context,
              icon: Icons.timeline,
              iconColor: Colors.purpleAccent,
              title: 'Health Timeline',
              subtitle: 'View all uploaded reports in chronological order',
              page: const TimelinePage(),
            ),

            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  static Widget healthCard({
    required IconData icon,
    required String title,
    required String value,
    required Color color,
  }) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFF121A2F),
        borderRadius: BorderRadius.circular(22),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: color, size: 32),
          const SizedBox(height: 18),
          Text(title, style: const TextStyle(color: Colors.grey, fontSize: 15)),
          const SizedBox(height: 8),
          Text(
            value,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  static Widget featureButton({
    required BuildContext context,
    required IconData icon,
    required Color iconColor,
    required String title,
    required String subtitle,
    required Widget page,
  }) {
    return GestureDetector(
      onTap: () {
        Navigator.push(context, MaterialPageRoute(builder: (context) => page));
      },
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(22),
        decoration: BoxDecoration(
          color: const Color(0xFF121A2F),
          borderRadius: BorderRadius.circular(25),
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(15),
              decoration: BoxDecoration(
                color: iconColor.withAlpha(38),
                borderRadius: BorderRadius.circular(18),
              ),
              child: Icon(icon, color: iconColor, size: 35),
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
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    subtitle,
                    style: const TextStyle(color: Colors.grey, fontSize: 15),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
