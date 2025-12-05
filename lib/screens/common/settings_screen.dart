import 'package:flutter/material.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  final Color _primaryGreen = const Color(0xFF2E7D32);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Settings"),
        backgroundColor: _primaryGreen,
      ),
      body: ListView(
        children: [
          const SizedBox(height: 10),
          _settingHeader("Account"),
          _settingTile(Icons.person, "Profile", () {}),
          _settingTile(Icons.lock, "Change Password", () {}),

          const SizedBox(height: 20),
          _settingHeader("Preferences"),
          _settingTile(Icons.notifications, "Notification Preferences", () {}),
          _settingTile(Icons.language, "Language", () {}),

          const SizedBox(height: 20),
          _settingHeader("System"),
          _settingTile(Icons.info, "About App", () {}),
          _settingTile(Icons.privacy_tip, "Privacy Policy", () {}),
        ],
      ),
    );
  }

  Widget _settingHeader(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      child: Text(
        title,
        style: TextStyle(
          color: _primaryGreen,
          fontSize: 18,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  Widget _settingTile(IconData icon, String title, VoidCallback onTap) {
    return ListTile(
      leading: Icon(icon, color: _primaryGreen),
      title: Text(title),
      trailing: const Icon(Icons.chevron_right),
      onTap: onTap,
    );
  }
}
