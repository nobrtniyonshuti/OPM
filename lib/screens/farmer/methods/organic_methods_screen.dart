import 'package:flutter/material.dart';
import 'method_details_screen.dart';

class OrganicMethodsScreen extends StatelessWidget {
  const OrganicMethodsScreen({super.key});

  final Color primaryGreen = const Color(0xFF2E7D32);

  @override
  Widget build(BuildContext context) {
    final methods = [
      {"name": "Neem Oil Spray", "icon": Icons.local_florist},
      {"name": "Garlic-Pepper Solution", "icon": Icons.spa},
      {"name": "Crop Rotation", "icon": Icons.autorenew},
      {"name": "Biological Control", "icon": Icons.eco},
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text("Organic Methods"),
        backgroundColor: primaryGreen,
      ),

      body: ListView.separated(
        padding: const EdgeInsets.all(12),
        itemCount: methods.length,
        separatorBuilder: (_, __) => const Divider(),

        itemBuilder: (context, index) {
          return ListTile(
            leading: Icon(methods[index]["icon"] as IconData,
                color: primaryGreen),
            title: Text(
              methods[index]["name"].toString(),
              style: const TextStyle(fontSize: 18),
            ),
            trailing: const Icon(Icons.arrow_forward_ios, size: 16),

            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => MethodDetailsScreen(
                    methodName: methods[index]["name"].toString(),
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
