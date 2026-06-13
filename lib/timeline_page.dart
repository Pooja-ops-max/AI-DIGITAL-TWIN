import 'package:flutter/material.dart';

class TimelinePage extends StatelessWidget {
  const TimelinePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0B1020),

      appBar: AppBar(
        backgroundColor: const Color(0xFF0B1020),
        elevation: 0,
        title: const Text(
          "Medical Timeline",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),

      body: ListView(
        padding: const EdgeInsets.all(20),

        children: [
          timelineCard(
            icon: Icons.description,
            color: Colors.cyanAccent,
            title: "Blood Test Uploaded",
            subtitle: "CBC, Thyroid and Vitamin reports uploaded successfully.",
            date: "24 May 2026",
          ),

          timelineCard(
            icon: Icons.smart_toy,
            color: Colors.purpleAccent,
            title: "AI Diagnosis Generated",
            subtitle:
                "AI detected possible thyroid imbalance and fatigue risk.",
            date: "23 May 2026",
          ),

          timelineCard(
            icon: Icons.medication,
            color: Colors.orangeAccent,
            title: "Medication Added",
            subtitle: "Levothyroxine 62.5 mcg added to medication tracker.",
            date: "22 May 2026",
          ),

          timelineCard(
            icon: Icons.favorite,
            color: Colors.redAccent,
            title: "Heart Rate Improved",
            subtitle: "Average resting heart rate improved by 6 BPM.",
            date: "20 May 2026",
          ),

          timelineCard(
            icon: Icons.bed,
            color: Colors.greenAccent,
            title: "Sleep Analysis",
            subtitle: "AI detected improved sleep quality this week.",
            date: "18 May 2026",
          ),

          timelineCard(
            icon: Icons.monitor_heart,
            color: Colors.lightBlueAccent,
            title: "Stress Level Reduced",
            subtitle: "Stress indicators reduced compared to previous week.",
            date: "15 May 2026",
          ),

          const SizedBox(height: 30),
        ],
      ),
    );
  }

  static Widget timelineCard({
    required IconData icon,
    required Color color,
    required String title,
    required String subtitle,
    required String date,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 20),
      padding: const EdgeInsets.all(20),

      decoration: BoxDecoration(
        color: const Color(0xFF121A2F),
        borderRadius: BorderRadius.circular(25),
      ),

      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,

        children: [
          Container(
            padding: const EdgeInsets.all(14),

            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.15),
              borderRadius: BorderRadius.circular(18),
            ),

            child: Icon(icon, color: color, size: 30),
          ),

          const SizedBox(width: 18),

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

                const SizedBox(height: 8),

                Text(
                  subtitle,
                  style: const TextStyle(color: Colors.grey, fontSize: 15),
                ),

                const SizedBox(height: 10),

                Text(
                  date,
                  style: const TextStyle(
                    color: Colors.cyanAccent,
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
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
