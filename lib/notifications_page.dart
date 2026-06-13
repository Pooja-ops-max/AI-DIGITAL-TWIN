import 'package:flutter/material.dart';

class NotificationsPage extends StatelessWidget {
  const NotificationsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0B1020),

      appBar: AppBar(
        backgroundColor: const Color(0xFF0B1020),
        elevation: 0,

        title: const Text(
          "Notifications",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),

      body: ListView(
        padding: const EdgeInsets.all(20),

        children: [
          /// TODAY LABEL
          const Text(
            "Today",
            style: TextStyle(
              color: Colors.white,
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 20),

          /// NOTIFICATION 1
          notificationCard(
            icon: Icons.medication,
            iconColor: Colors.orangeAccent,
            title: "Medicine Reminder",
            subtitle: "Time to take Thyronorm 62.5 mcg",
            time: "5 mins ago",
          ),

          const SizedBox(height: 15),

          /// NOTIFICATION 2
          notificationCard(
            icon: Icons.analytics,
            iconColor: Colors.cyanAccent,
            title: "Health Score Updated",
            subtitle: "Your health score improved to 92%",
            time: "20 mins ago",
          ),

          const SizedBox(height: 15),

          /// NOTIFICATION 3
          notificationCard(
            icon: Icons.upload_file,
            iconColor: Colors.lightBlueAccent,
            title: "Report Uploaded",
            subtitle: "Blood test report uploaded successfully",
            time: "1 hour ago",
          ),

          const SizedBox(height: 30),

          /// YESTERDAY LABEL
          const Text(
            "Yesterday",
            style: TextStyle(
              color: Colors.white,
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 20),

          /// NOTIFICATION 4
          notificationCard(
            icon: Icons.smart_toy,
            iconColor: Colors.greenAccent,
            title: "AI Diagnosis Ready",
            subtitle: "AI completed symptom analysis",
            time: "Yesterday",
          ),

          const SizedBox(height: 15),

          /// NOTIFICATION 5
          notificationCard(
            icon: Icons.favorite,
            iconColor: Colors.redAccent,
            title: "Heart Rate Alert",
            subtitle: "Heart rate slightly elevated today",
            time: "Yesterday",
          ),
        ],
      ),
    );
  }

  /// NOTIFICATION CARD
  static Widget notificationCard({
    required IconData icon,
    required Color iconColor,
    required String title,
    required String subtitle,
    required String time,
  }) {
    return Container(
      padding: const EdgeInsets.all(18),

      decoration: BoxDecoration(
        color: const Color(0xFF121A2F),
        borderRadius: BorderRadius.circular(22),
      ),

      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,

        children: [
          /// ICON
          Container(
            padding: const EdgeInsets.all(14),

            decoration: BoxDecoration(
              color: iconColor.withOpacity(0.15),
              borderRadius: BorderRadius.circular(18),
            ),

            child: Icon(icon, color: iconColor, size: 30),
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

                const SizedBox(height: 8),

                Text(
                  subtitle,
                  style: const TextStyle(color: Colors.grey, fontSize: 15),
                ),

                const SizedBox(height: 10),

                Text(
                  time,
                  style: const TextStyle(
                    color: Colors.cyanAccent,
                    fontSize: 13,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
