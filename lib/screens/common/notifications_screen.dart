import 'package:flutter/material.dart';

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  final Color _primaryGreen = const Color(0xFF2E7D32);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Notifications"),
        backgroundColor: _primaryGreen,
      ),
      body: ListView(
        children: [
          _notificationTile(
            icon: Icons.bug_report,
            title: "New Pest Alert Detected",
            subtitle: "A new pest outbreak was reported near your location.",
          ),
          _notificationTile(
            icon: Icons.check_circle,
            title: "Report Approved",
            subtitle: "Your submitted issue report has been reviewed.",
          ),
          _notificationTile(
            icon: Icons.update,
            title: "Method Updated",
            subtitle: "A new organic method has been added.",
          ),
        ],
      ),
    );
  }

  Widget _notificationTile({
    required IconData icon,
    required String title,
    required String subtitle,
  }) {
    return ListTile(
      leading: Icon(icon, color: _primaryGreen, size: 30),
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
      subtitle: Text(subtitle),
      trailing: const Icon(Icons.chevron_right),
    );
  }
}
