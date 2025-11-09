import 'package:flutter/material.dart';

class StaffAlertsPage extends StatelessWidget {
  const StaffAlertsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final alerts = <Map<String, String>>[
      {'title': 'All Hands Meeting', 'subtitle': 'Tomorrow 9:00 AM'},
      {'title': 'New Target Released', 'subtitle': 'Check your targets tab'},
      {'title': 'Policy Update', 'subtitle': 'Read the latest guidelines'},
    ];
    return ListView.separated(
      padding: const EdgeInsets.all(12),
      itemCount: alerts.length,
      separatorBuilder: (_, __) => const SizedBox(height: 8),
      itemBuilder: (context, i) {
        final a = alerts[i];
        return Card(
          child: ListTile(
            leading: const Icon(Icons.notifications),
            title: Text(a['title']!),
            subtitle: Text(a['subtitle']!),
          ),
        );
      },
    );
  }
}