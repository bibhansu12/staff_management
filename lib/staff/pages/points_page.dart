import 'package:flutter/material.dart';

class PointsPage extends StatelessWidget {
  const PointsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final total = 125;
    final items = <Map<String, String>>[
      {'title': 'Ad approved at Shop 1', 'points': '+6 pts', 'date': '2025-10-11'},
      {'title': 'Ad approved at Shop 2', 'points': '+7 pts', 'date': '2025-10-12'},
      {'title': 'Ad approved at Shop 3', 'points': '+9 pts', 'date': '2025-10-13'},
      {'title': 'Ad approved at Shop 4', 'points': '+5 pts', 'date': '2025-10-14'},
    ];
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Card(
          color: Theme.of(context).colorScheme.primaryContainer,
          child: ListTile(
            leading: const Icon(Icons.star, size: 32),
            title: const Text('Total Points'),
            subtitle: Text('$total'),
          ),
        ),
        const SizedBox(height: 12),
        const Text('History', style: TextStyle(fontWeight: FontWeight.w600)),
        const SizedBox(height: 8),
        ...items.map((e) => Card(
          child: ListTile(
            leading: const Icon(Icons.verified_outlined),
            title: Text(e['title']!),
            subtitle: Text(e['date']!),
            trailing: Text(e['points']!, style: const TextStyle(fontWeight: FontWeight.w600)),
          ),
        )),
      ],
    );
  }
}