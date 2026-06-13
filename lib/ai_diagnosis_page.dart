import 'package:flutter/material.dart';

class AIDiagnosisPage extends StatefulWidget {
  const AIDiagnosisPage({super.key});

  @override
  State<AIDiagnosisPage> createState() => _AIDiagnosisPageState();
}

class _AIDiagnosisPageState extends State<AIDiagnosisPage> {
  final TextEditingController _controller = TextEditingController();

  final List<Map<String, dynamic>> messages = [
    {
      "text":
          "Hello 👋 I am your AI Medical Twin.\nDescribe your symptoms to get AI-powered health insights.",
      "isUser": false,
    },
  ];

  void sendMessage() {
    String userMessage = _controller.text.trim();

    if (userMessage.isEmpty) return;

    setState(() {
      messages.add({"text": userMessage, "isUser": true});
    });

    _controller.clear();

    String aiReply = generateDiagnosis(userMessage);

    Future.delayed(const Duration(milliseconds: 800), () {
      setState(() {
        messages.add({"text": aiReply, "isUser": false});
      });
    });
  }

  String generateDiagnosis(String symptoms) {
    symptoms = symptoms.toLowerCase();

    if (symptoms.contains("fever")) {
      return "AI Analysis:\nPossible viral infection or flu detected.\nRecommendation: Stay hydrated and monitor temperature.";
    }

    if (symptoms.contains("headache")) {
      return "AI Analysis:\nHeadache may be related to stress, migraine, dehydration or lack of sleep.";
    }

    if (symptoms.contains("chest pain")) {
      return "AI Alert:\nChest pain can be serious. Please seek medical attention immediately.";
    }

    if (symptoms.contains("stomach")) {
      return "AI Analysis:\nPossible digestive issue detected.\nAvoid oily foods and maintain hydration.";
    }

    if (symptoms.contains("thyroid")) {
      return "AI Analysis:\nSymptoms may be related to thyroid hormone imbalance.\nRegular TSH monitoring is recommended.";
    }

    return "AI Analysis:\nYour symptoms were analyzed successfully.\nFurther medical tests may improve diagnosis accuracy.";
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0B1020),

      appBar: AppBar(
        backgroundColor: const Color(0xFF0B1020),
        elevation: 0,
        title: const Text(
          "AI Diagnosis",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),

      body: Column(
        children: [
          /// Chat Messages
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(20),
              itemCount: messages.length,

              itemBuilder: (context, index) {
                final message = messages[index];
                final isUser = message["isUser"];

                return Align(
                  alignment: isUser
                      ? Alignment.centerRight
                      : Alignment.centerLeft,

                  child: Container(
                    margin: const EdgeInsets.only(bottom: 15),

                    padding: const EdgeInsets.all(18),

                    constraints: const BoxConstraints(maxWidth: 300),

                    decoration: BoxDecoration(
                      color: isUser ? Colors.cyan : const Color(0xFF121A2F),

                      borderRadius: BorderRadius.circular(22),
                    ),

                    child: Text(
                      message["text"],

                      style: TextStyle(
                        color: isUser ? Colors.black : Colors.white,
                        fontSize: 16,
                      ),
                    ),
                  ),
                );
              },
            ),
          ),

          /// Input Area
          Container(
            padding: const EdgeInsets.all(15),

            decoration: const BoxDecoration(
              color: Color(0xFF121A2F),

              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(25),
                topRight: Radius.circular(25),
              ),
            ),

            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _controller,

                    style: const TextStyle(color: Colors.white),

                    decoration: InputDecoration(
                      hintText: "Describe your symptoms...",
                      hintStyle: const TextStyle(color: Colors.grey),

                      filled: true,
                      fillColor: const Color(0xFF1B2338),

                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(18),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),
                ),

                const SizedBox(width: 10),

                GestureDetector(
                  onTap: sendMessage,

                  child: Container(
                    padding: const EdgeInsets.all(15),

                    decoration: BoxDecoration(
                      color: Colors.cyan,
                      borderRadius: BorderRadius.circular(18),
                    ),

                    child: const Icon(Icons.send, color: Colors.black),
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
