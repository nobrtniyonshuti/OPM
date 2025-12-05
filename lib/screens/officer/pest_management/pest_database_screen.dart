import 'package:flutter/material.dart';

class PestDatabaseScreen extends StatelessWidget {
  const PestDatabaseScreen({super.key});

  final Color _primaryGreen = const Color(0xFF2E7D32);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Pest Database"),
        backgroundColor: _primaryGreen,
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: _primaryGreen,
        onPressed: () {},
        child: const Icon(Icons.add),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: 8,
        itemBuilder: (_, index) {
          return Card(
            child: ListTile(
              leading: const Icon(Icons.bug_report, color: Color(0xFF2E7D32)),
              title: Text("Pest ${index + 1}"),
              subtitle: const Text("Tap to view details"),
              trailing: const Icon(Icons.arrow_forward_ios, size: 16),
              onTap: () {},
            ),
          );
        },
      ),
    );
  }
}
