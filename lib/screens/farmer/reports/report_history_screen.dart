import 'package:flutter/material.dart';

class ReportHistoryScreen extends StatelessWidget {
  const ReportHistoryScreen({super.key});

  final Color primaryGreen = const Color(0xFF2E7D32);

  @override
  Widget build(BuildContext context) {
    final reports = [
      {"title": "Aphid attack on tomatoes", "date": "12 Feb 2025"},
      {"title": "Armyworm in maize field", "date": "03 Feb 2025"},
      {"title": "Whiteflies on beans", "date": "25 Jan 2025"},
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text("Report History"),
        backgroundColor: primaryGreen,
      ),

      body: ListView.separated(
        padding: const EdgeInsets.all(12),
        itemCount: reports.length,
        separatorBuilder: (_, __) => const Divider(),

        itemBuilder: (context, index) {
          return ListTile(
            leading: const Icon(Icons.report, color: Color(0xFF2E7D32)),
            title: Text(
              reports[index]["title"].toString(),
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            subtitle: Text(reports[index]["date"].toString()),
          );
        },
      ),
    );
  }
}
