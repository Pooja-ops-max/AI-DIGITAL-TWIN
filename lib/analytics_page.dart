import 'package:flutter/material.dart';

class AnalyticsPage extends StatelessWidget {
  const AnalyticsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0B1020),

      appBar: AppBar(
        backgroundColor: const Color(0xFF0B1020),
        elevation: 0,
        title: const Text(
          "Health Analytics",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [
            /// AI HEALTH SCORE CARD
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(25),

              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(28),

                gradient: const LinearGradient(
                  colors: [Colors.cyan, Colors.blue],
                ),
              ),

              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,

                children: [
                  Text(
                    "AI Health Score",
                    style: TextStyle(color: Colors.white70, fontSize: 18),
                  ),

                  SizedBox(height: 20),

                  Text(
                    "92%",
                    style: TextStyle(
                      fontSize: 55,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),

                  SizedBox(height: 10),

                  Text(
                    "Your health condition is stable and improving.",
                    style: TextStyle(color: Colors.white, fontSize: 16),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 30),

            /// SECTION TITLE
            const Text(
              "Live Metrics",
              style: TextStyle(
                color: Colors.white,
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 20),

            /// GRID
            GridView.count(
              crossAxisCount: 2,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisSpacing: 15,
              mainAxisSpacing: 15,
              childAspectRatio: 1.1,

              children: [
                analyticsCard(
                  icon: Icons.favorite,
                  title: "Heart Rate",
                  value: "78 BPM",
                  color: Colors.redAccent,
                ),

                analyticsCard(
                  icon: Icons.monitor_heart,
                  title: "Blood Pressure",
                  value: "120/80",
                  color: Colors.greenAccent,
                ),

                analyticsCard(
                  icon: Icons.bedtime,
                  title: "Sleep",
                  value: "7h 45m",
                  color: Colors.purpleAccent,
                ),

                analyticsCard(
                  icon: Icons.water_drop,
                  title: "Hydration",
                  value: "Good",
                  color: Colors.blueAccent,
                ),

                analyticsCard(
                  icon: Icons.local_fire_department,
                  title: "Calories",
                  value: "2100",
                  color: Colors.orangeAccent,
                ),

                analyticsCard(
                  icon: Icons.psychology,
                  title: "Stress",
                  value: "Low",
                  color: Colors.cyanAccent,
                ),
              ],
            ),

            const SizedBox(height: 35),

            /// AI INSIGHTS SECTION
            const Text(
              "AI Insights",
              style: TextStyle(
                color: Colors.white,
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 20),

            insightCard(
              title: "Sleep Improvement",
              subtitle:
                  "AI detected 12% improvement in your sleep quality this week.",
              icon: Icons.nightlight_round,
              color: Colors.purpleAccent,
            ),

            const SizedBox(height: 15),

            insightCard(
              title: "Stress Level Stable",
              subtitle: "Your stress indicators are lower than last month.",
              icon: Icons.spa,
              color: Colors.greenAccent,
            ),

            const SizedBox(height: 15),

            insightCard(
              title: "Hydration Reminder",
              subtitle: "You should drink more water during afternoon hours.",
              icon: Icons.water_drop,
              color: Colors.blueAccent,
            ),

            const SizedBox(height: 35),

            /// PREDICTIONS SECTION
            const Text(
              "AI Predictions",
              style: TextStyle(
                color: Colors.white,
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 20),

            predictionTile(
              title: "Recovery Prediction",
              value: "Excellent",
              color: Colors.greenAccent,
            ),

            const SizedBox(height: 15),

            predictionTile(
              title: "Risk Detection",
              value: "Low Risk",
              color: Colors.orangeAccent,
            ),

            const SizedBox(height: 15),

            predictionTile(
              title: "Energy Forecast",
              value: "High Tomorrow",
              color: Colors.cyanAccent,
            ),

            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  /// ANALYTICS CARD
  static Widget analyticsCard({
    required IconData icon,
    required String title,
    required String value,
    required Color color,
  }) {
    return Container(
      padding: const EdgeInsets.all(18),

      decoration: BoxDecoration(
        color: const Color(0xFF121A2F),
        borderRadius: BorderRadius.circular(25),
      ),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,

        children: [
          Icon(icon, color: color, size: 35),

          const SizedBox(height: 18),

          Text(title, style: const TextStyle(color: Colors.grey, fontSize: 15)),

          const SizedBox(height: 10),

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

  /// INSIGHT CARD
  static Widget insightCard({
    required String title,
    required String subtitle,
    required IconData icon,
    required Color color,
  }) {
    return Container(
      padding: const EdgeInsets.all(20),

      decoration: BoxDecoration(
        color: const Color(0xFF121A2F),
        borderRadius: BorderRadius.circular(22),
      ),

      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(14),

            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.15),
              borderRadius: BorderRadius.circular(16),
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
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 8),

                Text(
                  subtitle,
                  style: const TextStyle(color: Colors.grey, fontSize: 14),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  /// PREDICTION TILE
  static Widget predictionTile({
    required String title,
    required String value,
    required Color color,
  }) {
    return Container(
      padding: const EdgeInsets.all(20),

      decoration: BoxDecoration(
        color: const Color(0xFF121A2F),
        borderRadius: BorderRadius.circular(20),
      ),

      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,

        children: [
          Text(
            title,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 17,
              fontWeight: FontWeight.bold,
            ),
          ),

          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),

            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.15),
              borderRadius: BorderRadius.circular(15),
            ),

            child: Text(
              value,
              style: TextStyle(color: color, fontWeight: FontWeight.bold),
            ),
          ),
        ],
      ),
    );
  }
}
