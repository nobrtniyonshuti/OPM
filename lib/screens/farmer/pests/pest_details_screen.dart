import 'package:flutter/material.dart';

class PestDetailsScreen extends StatelessWidget {
  final String pestName;

  const PestDetailsScreen({super.key, required this.pestName});

  final Color primaryGreen = const Color(0xFF2E7D32);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(pestName),
        backgroundColor: primaryGreen,
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [
            const Icon(Icons.bug_report, size: 80, color: Color(0xFF2E7D32)),
            const SizedBox(height: 20),

            Text(
              pestName,
              style: const TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
                color: Color(0xFF2E7D32),
              ),
            ),

            const SizedBox(height: 15),

            const Text(
              "Description:",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 6),

            const Text(
              "This pest causes damage to crops by feeding on leaves, stems, or fruits. "
              "Early identification is important for effective management.",
              style: TextStyle(fontSize: 16),
            ),

            const SizedBox(height: 20),

            const Text(
              "Organic Control Methods:",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 6),

            const Text(
              "- Use neem spray\n"
              "- Introduce natural predators\n"
              "- Crop rotation\n"
              "- Manual removal\n",
              style: TextStyle(fontSize: 16),
            ),
          ],
        ),
      ),
    );
  }
}
