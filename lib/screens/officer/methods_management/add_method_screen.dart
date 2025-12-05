import 'package:flutter/material.dart';

class AllMethodsScreen extends StatelessWidget {
  const AllMethodsScreen({super.key});

  final Color _primaryGreen = const Color(0xFF2E7D32);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("All Methods"),
        backgroundColor: _primaryGreen,
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: _primaryGreen,
        onPressed: () {},
        child: const Icon(Icons.add),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: 6,
        itemBuilder: (_, index) {
          return Card(
            child: ListTile(
              leading:
                  const Icon(Icons.auto_awesome_motion, color: Color(0xFF2E7D32)),
              title: Text("Method ${index + 1}"),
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
