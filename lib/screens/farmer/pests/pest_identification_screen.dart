import 'package:flutter/material.dart';

class PestIdentificationScreen extends StatelessWidget {
  const PestIdentificationScreen({super.key});

  final Color primaryGreen = const Color(0xFF2E7D32);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Identify Pest"),
        backgroundColor: primaryGreen,
      ),

      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,

          children: [
            const Icon(Icons.camera_alt,
                size: 100, color: Color(0xFF2E7D32)),
            const SizedBox(height: 20),

            const Text(
              "Pest Identification",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 10),

            const Text(
              "Use the camera to detect pests on your crops.",
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.black54),
            ),

            const SizedBox(height: 30),

            ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                backgroundColor: primaryGreen,
                minimumSize: const Size(200, 50),
              ),
              onPressed: () {
                // TODO: Add image upload / camera detection later
              },
              icon: const Icon(Icons.camera),
              label: const Text("Open Camera"),
            ),
          ],
        ),
      ),
    );
  }
}
