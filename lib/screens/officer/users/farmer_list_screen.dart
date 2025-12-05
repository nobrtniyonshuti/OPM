import 'package:flutter/material.dart';

class FarmerListScreen extends StatelessWidget {
  const FarmerListScreen({super.key});

  final Color _primaryGreen = const Color(0xFF2E7D32);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Farmers"),
        backgroundColor: _primaryGreen,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: 12,
        itemBuilder: (_, index) {
          return Card(
            child: ListTile(
              leading: const Icon(Icons.person, color: Color(0xFF2E7D32)),
              title: Text("Farmer ${index + 1}"),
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
