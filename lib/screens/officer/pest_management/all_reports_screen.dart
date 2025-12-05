import 'package:flutter/material.dart';

class AllReportsScreen extends StatelessWidget {
  const AllReportsScreen({super.key});

  final Color _primaryGreen = const Color(0xFF2E7D32);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("All Farmer Reports"),
        backgroundColor: _primaryGreen,
      ),
      body: ListView.builder(
        itemCount: 10,
        padding: const EdgeInsets.all(12),
        itemBuilder: (context, index) {
          return Card(
            child: ListTile(
              leading: const Icon(Icons.report, color: Color(0xFF2E7D32)),
              title: Text("Report #${index + 1}"),
              subtitle: const Text("Pest infestation reported"),
              trailing: const Icon(Icons.arrow_forward_ios, size: 16),
              onTap: () {
                // TODO navigate to review
              },
            ),
          );
        },
      ),
    );
  }
}
