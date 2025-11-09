import 'package:flutter/material.dart';

class AdminDashboardPage extends StatelessWidget {
  const AdminDashboardPage({super.key});
  @override
  Widget build(BuildContext context) {
    final cards = <Map<String, dynamic>>[
      {'title': 'Pending Staff', 'value': '8', 'icon': Icons.person_search_outlined},
      {'title': 'Pending Ads', 'value': '23', 'icon': Icons.verified_outlined},
      {'title': 'Active Staff', 'value': '124', 'icon': Icons.group_outlined},
      {'title': 'Today Uploads', 'value': '49', 'icon': Icons.upload_outlined},
    ];
    final wide = MediaQuery.of(context).size.width > 640;
    return GridView.count(
      padding: const EdgeInsets.all(16),
      crossAxisCount: wide ? 4 : 2,
      crossAxisSpacing: 12,
      mainAxisSpacing: 12,
      children: cards
          .map((c) => Card(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(c['icon'] as IconData, size: 28),
              const Spacer(),
              Text(c['title'] as String, style: const TextStyle(fontWeight: FontWeight.w600)),
              Text(c['value'] as String, style: const TextStyle(fontSize: 22)),
            ],
          ),
        ),
      ))
          .toList(),
    );
  }
}