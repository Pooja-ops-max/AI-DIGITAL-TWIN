import 'package:flutter/material.dart';
import 'package:flutter_gemini/flutter_gemini.dart';

class AIChatPage extends StatefulWidget {
  const AIChatPage({super.key});

  @override
  State<AIChatPage> createState() => _AIChatPageState();
}

class _AIChatPageState extends State<AIChatPage> {
  final TextEditingController controller = TextEditingController();

  String response = "";
  bool loading = false;

  Future<void> askAI() async {
    if (controller.text.trim().isEmpty) {
      setState(() {
        response = "Please enter a question.";
      });
      return;
    }

    setState(() {
      loading = true;
    });

    try {
      final result = await Gemini.instance.text(controller.text.trim());

      setState(() {
        response = result?.output?.toString() ?? "No response received";
        loading = false;
      });
    } catch (e) {
      setState(() {
        response = "Error: $e";
        loading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0B1020),

      appBar: AppBar(
        title: const Text("AI Health Assistant"),
        backgroundColor: const Color(0xFF0B1020),
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),

        child: Column(
          children: [
            TextField(
              controller: controller,

              style: const TextStyle(color: Colors.white),

              decoration: const InputDecoration(
                hintText: "Ask anything...",
                hintStyle: TextStyle(color: Colors.grey),
              ),
            ),

            const SizedBox(height: 20),

            ElevatedButton(onPressed: askAI, child: const Text("Ask AI")),

            const SizedBox(height: 20),

            if (loading) const CircularProgressIndicator(),

            Expanded(
              child: SingleChildScrollView(
                child: Text(
                  response,
                  style: const TextStyle(color: Colors.white, fontSize: 16),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
