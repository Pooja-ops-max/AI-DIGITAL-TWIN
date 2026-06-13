import 'package:flutter/material.dart';

class ReportsHistoryPage extends StatelessWidget {
  const ReportsHistoryPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0B1020),

      appBar: AppBar(
        backgroundColor: const Color(0xFF0B1020),
        elevation: 0,
        title: const Text(
          "Reports History",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [
            /// TOTAL REPORTS CARD
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(25),

              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(25),
                gradient: const LinearGradient(
                  colors: [Colors.cyan, Colors.blue],
                ),
              ),

              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,

                children: [
                  Text(
                    "Medical Reports",
                    style: TextStyle(color: Colors.white70, fontSize: 18),
                  ),

                  SizedBox(height: 15),

                  Text(
                    "18 Reports",
                    style: TextStyle(
                      fontSize: 42,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),

                  SizedBox(height: 10),

                  Text(
                    "All your uploaded reports & diagnosis history",
                    style: TextStyle(color: Colors.white),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 30),

            /// SECTION TITLE
            const Text(
              "Recent Reports",
              style: TextStyle(
                color: Colors.white,
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 20),

            /// REPORT TILES
            reportTile(
              icon: Icons.description,
              title: "Thyroid Report",
              subtitle: "TSH, T3, T4 Analysis",
              date: "24 May 2026",
              status: "Normal",
              statusColor: Colors.green,
            ),

            const SizedBox(height: 15),

            reportTile(
              icon: Icons.monitor_heart,
              title: "Heart Health Report",
              subtitle: "ECG + Blood Pressure",
              date: "20 May 2026",
              status: "Stable",
              statusColor: Colors.cyan,
            ),

            const SizedBox(height: 15),

            reportTile(
              icon: Icons.bloodtype,
              title: "Blood Test Report",
              subtitle: "CBC + Vitamin Levels",
              date: "16 May 2026",
              status: "Low Iron",
              statusColor: Colors.orange,
            ),

            const SizedBox(height: 15),

            reportTile(
              icon: Icons.psychology,
              title: "AI Diagnosis Session",
              subtitle: "Stress & Fatigue Analysis",
              date: "10 May 2026",
              status: "Completed",
              statusColor: Colors.purpleAccent,
            ),

            const SizedBox(height: 30),

            /// ANALYTICS CARD
            Container(
              padding: const EdgeInsets.all(22),

              decoration: BoxDecoration(
                color: const Color(0xFF121A2F),
                borderRadius: BorderRadius.circular(25),
              ),

              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,

                children: [
                  const Text(
                    "Health Analytics",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 25),

                  analyticsRow("Reports Uploaded", "18", Colors.cyanAccent),

                  const SizedBox(height: 18),

                  analyticsRow("AI Diagnoses", "12", Colors.greenAccent),

                  const SizedBox(height: 18),

                  analyticsRow("Health Score", "92%", Colors.orangeAccent),

                  const SizedBox(height: 18),

                  analyticsRow("Critical Alerts", "0", Colors.redAccent),
                ],
              ),
            ),

            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  /// REPORT TILE
  static Widget reportTile({
    required IconData icon,
    required String title,
    required String subtitle,
    required String date,
    required String status,
    required Color statusColor,
  }) {
    return Container(
      padding: const EdgeInsets.all(18),

      decoration: BoxDecoration(
        color: const Color(0xFF121A2F),
        borderRadius: BorderRadius.circular(22),
      ),

      child: Row(
        children: [
          /// ICON
          Container(
            padding: const EdgeInsets.all(15),

            decoration: BoxDecoration(
              color: Colors.cyan.withValues(alpha: 0.15),
              borderRadius: BorderRadius.circular(18),
            ),

            child: Icon(icon, color: Colors.cyanAccent, size: 30),
          ),

          const SizedBox(width: 18),

          /// TEXTS
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,

              children: [
                Text(
                  title,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 6),

                Text(
                  subtitle,
                  style: const TextStyle(color: Colors.grey, fontSize: 14),
                ),

                const SizedBox(height: 10),

                Text(
                  date,
                  style: const TextStyle(color: Colors.grey, fontSize: 12),
                ),
              ],
            ),
          ),

          /// STATUS
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),

            decoration: BoxDecoration(
              color: statusColor.withValues(alpha: 0.15),
              borderRadius: BorderRadius.circular(14),
            ),

            child: Text(
              status,
              style: TextStyle(color: statusColor, fontWeight: FontWeight.bold),
            ),
          ),
        ],
      ),
    );
  }

  /// ANALYTICS ROW
  static Widget analyticsRow(String title, String value, Color color) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,

      children: [
        Text(title, style: const TextStyle(color: Colors.grey, fontSize: 16)),

        Text(
          value,
          style: TextStyle(
            color: color,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }
}
