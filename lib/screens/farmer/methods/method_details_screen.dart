import 'package:flutter/material.dart';

class MethodDetailsScreen extends StatelessWidget {
  final String methodName;

  const MethodDetailsScreen({super.key, required this.methodName});

  final Color primaryGreen = const Color(0xFF2E7D32);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(methodName),
        backgroundColor: primaryGreen,
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Icon(Icons.eco, size: 90, color: Color(0xFF2E7D32)),
            const SizedBox(height: 20),

            Text(
              methodName,
              style: const TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
                color: Color(0xFF2E7D32),
              ),
            ),
            const SizedBox(height: 15),

            const Text(
              "How it works:",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 6),
            const Text(
              "This organic method helps control pests naturally using eco-friendly techniques. "
              "Safe for crops, humans, and the environment.",
              style: TextStyle(fontSize: 16),
            ),

            const SizedBox(height: 20),

            const Text(
              "Usage Instructions:",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 6),

            const Text(
              "- Apply early in the morning\n"
              "- Repeat every 7–10 days\n"
              "- Avoid applying under strong sunlight\n"
              "- Ensure crops are well hydrated before spraying\n",
              style: TextStyle(fontSize: 16),
            ),
          ],
        ),
      ),
    );
  }
}
