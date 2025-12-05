import 'package:flutter/material.dart';
import 'pest_details_screen.dart';
import 'pest_identification_screen.dart';

class PestListScreen extends StatelessWidget {
  const PestListScreen({super.key});

  final Color primaryGreen = const Color(0xFF2E7D32);

  @override
  Widget build(BuildContext context) {
    final pests = [
      {"name": "Armyworm", "icon": Icons.bug_report},
      {"name": "Aphids", "icon": Icons.bug_report},
      {"name": "Stem Borer", "icon": Icons.bug_report},
      {"name": "Whiteflies", "icon": Icons.bug_report},
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text("Pests"),
        backgroundColor: primaryGreen,
        actions: [
          IconButton(
            icon: const Icon(Icons.camera_alt),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                    builder: (_) => const PestIdentificationScreen()),
              );
            },
          ),
        ],
      ),

      body: ListView.separated(
        padding: const EdgeInsets.all(12),
        itemCount: pests.length,
        separatorBuilder: (_, __) => const Divider(),

        itemBuilder: (context, index) {
          return ListTile(
            leading: Icon(pests[index]["icon"] as IconData,
                color: primaryGreen),
            title: Text(pests[index]["name"].toString(),
                style: const TextStyle(fontSize: 18)),
            trailing: const Icon(Icons.arrow_forward_ios, size: 16),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => PestDetailsScreen(
                    pestName: pests[index]["name"].toString(),
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
