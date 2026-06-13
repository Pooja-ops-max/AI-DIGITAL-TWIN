import 'package:flutter/material.dart';

class HealthChart extends StatelessWidget {
  const HealthChart({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 220,

      decoration: BoxDecoration(
        color: const Color(0xFF121A2F),
        borderRadius: BorderRadius.circular(25),
      ),

      child: const Center(
        child: Text(
          "Health Graph Coming Soon",
          style: TextStyle(color: Colors.white, fontSize: 18),
        ),
      ),
    );
  }
}
