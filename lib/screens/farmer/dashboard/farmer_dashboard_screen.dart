import 'package:flutter/material.dart';

// IMPORT YOUR SCREENS
import '../../common/notifications_screen.dart';
import '../../common/settings_screen.dart';

import '../pests/pest_list_screen.dart';
import '../methods/organic_methods_screen.dart';
import '../reports/report_issue_screen.dart';
import '../reports/report_history_screen.dart';

class FarmerDashboardScreen extends StatelessWidget {
  const FarmerDashboardScreen({super.key});

  // Colors
  final Color _primaryGreen = const Color(0xFF2E7D32);
  final Color _lightGreen = const Color(0xFFA5D6A7);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Farmer Dashboard'),
        backgroundColor: _primaryGreen,
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const NotificationsScreen()),
              );
            },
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
            const SizedBox(height: 30),
            _buildQuickNavigation(context),
            const SizedBox(height: 30),
            _buildRecentActivity(),
          ],
        ),
      ),
    );
  }

  // Welcome Section
  Widget _buildWelcomeSection() {
    return Row(
      children: [
        const Icon(
          Icons.agriculture,
          size: 80,
          color: Color(0xFF2E7D32),
        ),
        const SizedBox(width: 16),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: const [
            Text(
              'Welcome, Farmer!',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Color(0xFF2E7D32),
              ),
            ),
            SizedBox(height: 4),
            Text(
              'Ready to manage your farm?',
              style: TextStyle(fontSize: 16, color: Colors.black54),
            ),
          ],
        ),
      ],
    );
  }

  // Quick Navigation Cards
  Widget _buildQuickNavigation(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Quick Actions',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Color(0xFF2E7D32),
          ),
        ),
        const SizedBox(height: 16),
        GridView.count(
          crossAxisCount: 2,
          shrinkWrap: true,
          crossAxisSpacing: 16,
          mainAxisSpacing: 16,
          physics: const NeverScrollableScrollPhysics(),
          children: [
            _buildQuickCard(
              icon: Icons.bug_report,
              label: 'Pests',
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const PestListScreen()),
                );
              },
            ),
            _buildQuickCard(
              icon: Icons.auto_awesome_motion,
              label: 'Methods',
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const OrganicMethodsScreen()),
                );
              },
            ),
            _buildQuickCard(
              icon: Icons.report,
              label: 'Report Issue',
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const ReportIssueScreen()),
                );
              },
            ),
            _buildQuickCard(
              icon: Icons.history,
              label: 'Report History',
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const ReportHistoryScreen()),
                );
              },
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildQuickCard(
      {required IconData icon, required String label, required VoidCallback onTap}) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: _lightGreen.withOpacity(0.2),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: _primaryGreen),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 40, color: _primaryGreen),
            const SizedBox(height: 8),
            Text(
              label,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                color: Color(0xFF2E7D32),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Recent Activity Section
  Widget _buildRecentActivity() {
    final List<String> activities = [
      "Reported pest infestation in maize field",
      "Added a new organic method for tomatoes",
      "Viewed pest identification guide",
      "Checked report history",
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Recent Activity',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Color(0xFF2E7D32),
          ),
        ),
        const SizedBox(height: 12),
        ListView.separated(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: activities.length,
          separatorBuilder: (_, __) => const Divider(),
          itemBuilder: (context, index) {
            return ListTile(
              leading: const Icon(Icons.check_circle, color: Color(0xFF2E7D32)),
              title: Text(activities[index]),
              trailing: const Icon(Icons.arrow_forward_ios, size: 16),
            );
          },
        ),
      ],
    );
  }

  // Drawer
  Widget _buildDrawer(BuildContext context) {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          DrawerHeader(
            decoration: BoxDecoration(
              color: _primaryGreen,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                Icon(
                  Icons.agriculture,
                  color: Colors.white,
                  size: 50,
                ),
                SizedBox(height: 10),
                Text(
                  'AgriGuard',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  'Farmer Dashboard',
                  style: TextStyle(color: Colors.white70),
                ),
              ],
            ),
          ),

          // Drawer Items
          ListTile(
            leading: const Icon(Icons.bug_report, color: Color(0xFF2E7D32)),
            title: const Text('Pests'),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const PestListScreen()),
              );
            },
          ),

          ListTile(
            leading: const Icon(Icons.auto_awesome_motion, color: Color(0xFF2E7D32)),
            title: const Text('Methods'),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const OrganicMethodsScreen()),
              );
            },
          ),

          ListTile(
            leading: const Icon(Icons.report, color: Color(0xFF2E7D32)),
            title: const Text('Reports'),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const ReportHistoryScreen()),
              );
            },
          ),

          ListTile(
            leading: const Icon(Icons.settings, color: Color(0xFF2E7D32)),
            title: const Text('Settings'),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const SettingsScreen()),
              );
            },
          ),

          const Divider(),

          ListTile(
            leading: const Icon(Icons.logout, color: Color(0xFF2E7D32)),
            title: const Text('Logout'),
            onTap: () {
              Navigator.pop(context);
              Navigator.pop(context);
            },
          ),
        ],
      ),
    );
  }
}
