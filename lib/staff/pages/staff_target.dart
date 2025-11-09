import 'package:flutter/material.dart';

// Remove everything else and keep ONLY this widget
class Stafftargetpage extends StatelessWidget {
  const Stafftargetpage({super.key});

  @override
  Widget build(BuildContext context) {
    final targets = <Map<String, String>>[
      {'title': 'Visit 5 shops', 'due': 'Due: Today'},
      {'title': 'Upload 3 ads', 'due': 'Due: This week'},
      {'title': 'Distribute flyers', 'due': 'Due: 12 Oct'},
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('My Targets'),
      ),
      body: ListView.separated(
        padding: const EdgeInsets.all(12),
        itemCount: targets.length,
        separatorBuilder: (_, __) => const SizedBox(height: 8),
        itemBuilder: (context, i) {
          final t = targets[i];
          return Card(
            child: ListTile(
              leading: const Icon(Icons.check_circle_outline),
              title: Text(t['title']!),
              subtitle: Text(t['due']!),
              trailing: const Icon(Icons.chevron_right),
              onTap: () {},
            ),
          );
        },
      ),
    );
  }
}