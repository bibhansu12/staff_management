import 'package:flutter/material.dart';
import '../pages/admin_alerts.dart';
import '../pages/admin_approval.dart';
import '../pages/admin_dashboard.dart';
import '../pages/admin_setting.dart';
import '../pages/admin_staff_directory.dart';
import '../pages/admin_target.dart';
import '../pages/ads_moderation.dart';
import '../pages/live_map.dart';

class AdminShell extends StatelessWidget {
  const AdminShell({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 8,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Admin'),
          bottom: const TabBar(
            isScrollable: true,
            tabs: [
              Tab(icon: Icon(Icons.dashboard_outlined), text: 'Dashboard'),
              Tab(icon: Icon(Icons.person_add_alt), text: 'Approvals'),
              Tab(icon: Icon(Icons.flag_outlined), text: 'Targets'),
              Tab(icon: Icon(Icons.verified_outlined), text: 'Ads'),
              Tab(icon: Icon(Icons.notifications_active_outlined), text: 'Alerts'),
              Tab(icon: Icon(Icons.map_outlined), text: 'Live Map'),
              Tab(icon: Icon(Icons.group_outlined), text: 'Directory'),
              Tab(icon: Icon(Icons.settings_outlined), text: 'Settings'),
            ],
          ),
        ),
        body: const TabBarView(
          children: [
            AdminDashboardPage(),
            AdminApprovalsPage(),
            AdminTargetsPage(),
            AdminAdsModerationPage(),
            AdminAlertsAdminPage(),
            AdminLiveMapPage(),
            AdminStaffDirectoryPage(),
            AdminSettingsPage(),
          ],
        ),
      ),
    );
  }
}