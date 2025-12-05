import 'package:flutter/material.dart';

// Officer Screens
import '../pest_management/all_reports_screen.dart';
import '../pest_management/report_review_screen.dart';
import '../pest_management/pest_database_screen.dart';
import '../pest_management/add_new_pest_screen.dart';

// Methods Screens with aliases
import '../methods_management/all_methods_screen.dart' as methods;

// Users
import '../users/farmer_list_screen.dart';

// Common
import '../../common/notifications_screen.dart';
import '../../common/settings_screen.dart';

class OfficerDashboardScreen extends StatelessWidget {
  const OfficerDashboardScreen({super.key});

  static const Color primaryGreen = Color(0xFF2E7D32);
  static const Color lightGreen = Color(0xFFA5D6A7);

  void _navigate(BuildContext context, Widget page) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => page),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Officer Dashboard'),
        backgroundColor: primaryGreen,
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications),
            onPressed: () => _navigate(context, NotificationsScreen()),
          ),
        ],
      ),
      drawer: _buildDrawer(context),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildWelcomeSection(),
            const SizedBox(height: 20),
            _buildQuickActions(context),
            const SizedBox(height: 20),
            _buildRecentActivity(),
          ],
        ),
      ),
    );
  }

  Widget _buildWelcomeSection() {
    return Row(
      children: const [
        Icon(Icons.shield, size: 70, color: primaryGreen),
        SizedBox(width: 12),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Welcome, Officer!",
              style: TextStyle(
                fontSize: 23,
                fontWeight: FontWeight.bold,
                color: primaryGreen,
              ),
            ),
            Text(
              "Monitor and manage farmer reports.",
              style: TextStyle(color: Colors.black54),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildQuickActions(BuildContext context) {
    final actions = [
      {"icon": Icons.report, "label": "All Reports", "page": AllReportsScreen()},
      {"icon": Icons.bug_report, "label": "Pest Database", "page": PestDatabaseScreen()},
      {"icon": Icons.auto_awesome_motion, "label": "Methods", "page": methods.AllMethodsScreen()},
      {"icon": Icons.people, "label": "Farmers", "page": FarmerListScreen()},
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          "Quick Actions",
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: primaryGreen,
          ),
        ),
        const SizedBox(height: 15),
        GridView.count(
          crossAxisCount: 2,
          shrinkWrap: true,
          crossAxisSpacing: 16,
          mainAxisSpacing: 16,
          physics: const NeverScrollableScrollPhysics(),
          children: actions.map((a) => _quickCard(
            icon: a["icon"] as IconData,
            label: a["label"] as String,
            onTap: () => _navigate(context, a["page"] as Widget),
          )).toList(),
        ),
      ],
    );
  }

  Widget _quickCard({required IconData icon, required String label, required VoidCallback onTap}) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: lightGreen.withOpacity(0.2),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: primaryGreen),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 40, color: primaryGreen),
            const SizedBox(height: 8),
            Text(label, style: const TextStyle(fontWeight: FontWeight.bold, color: primaryGreen)),
          ],
        ),
      ),
    );
  }

  Widget _buildRecentActivity() {
    final activities = [
      "Reviewed 2 new pest reports",
      "Approved organic control method",
      "Updated pest database",
      "Replied to 3 farmer reports",
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          "Recent Activity",
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: primaryGreen,
          ),
        ),
        const SizedBox(height: 10),
        ListView.separated(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: activities.length,
          separatorBuilder: (_, __) => const Divider(),
          itemBuilder: (context, index) => ListTile(
            leading: const Icon(Icons.check_circle, color: primaryGreen),
            title: Text(activities[index]),
            trailing: const Icon(Icons.arrow_forward_ios, size: 16),
            onTap: () {},
          ),
        ),
      ],
    );
  }

  Widget _buildDrawer(BuildContext context) {
    final drawerItems = [
      {"icon": Icons.report, "label": "All Reports", "page": AllReportsScreen()},
      {"icon": Icons.verified, "label": "Review Reports", "page": ReportReviewScreen()},
      {"icon": Icons.bug_report, "label": "Pest Database", "page": PestDatabaseScreen()},
      {"icon": Icons.add_box, "label": "Add New Pest", "page": AddNewPestScreen()},
      {"icon": Icons.auto_awesome_motion, "label": "All Methods", "page": methods.AllMethodsScreen()},
      // {"icon": Icons.add_circle_outline, "label": "Add Method", "page": addMethod.AddMethodScreen()},
      {"icon": Icons.people, "label": "Farmer Accounts", "page": FarmerListScreen()},
      {"icon": Icons.settings, "label": "Settings", "page": SettingsScreen()},
    ];

    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          const DrawerHeader(
            decoration: BoxDecoration(color: primaryGreen),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(Icons.shield, size: 50, color: Colors.white),
                SizedBox(height: 10),
                Text("AgriGuard", style: TextStyle(fontSize: 22, color: Colors.white)),
                Text("Officer Panel", style: TextStyle(color: Colors.white70)),
              ],
            ),
          ),
          ...drawerItems.map((item) => _drawerItem(context,
              icon: item["icon"] as IconData,
              label: item["label"] as String,
              page: item["page"] as Widget)),
          const Divider(),
          ListTile(
            leading: const Icon(Icons.logout, color: primaryGreen),
            title: const Text("Logout"),
            onTap: () {
              Navigator.pop(context);
              Navigator.pop(context);
            },
          ),
        ],
      ),
    );
  }

  Widget _drawerItem(BuildContext context,
      {required IconData icon, required String label, required Widget page}) {
    return ListTile(
      leading: Icon(icon, color: primaryGreen),
      title: Text(label),
      onTap: () => _navigate(context, page),
    );
  }
}
