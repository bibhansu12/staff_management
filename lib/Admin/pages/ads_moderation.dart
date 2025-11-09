import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Ads Moderation',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        useMaterial3: true,
      ),
      home: const AdminAdsModerationPage(),
    );
  }
}

class AdminAdsModerationPage extends StatelessWidget {
  const AdminAdsModerationPage({super.key});
  @override
  Widget build(BuildContext context) {
    final pending = List.generate(6, (i) => {'shop': 'Shop ${i + 1}', 'user': 'User 00$i', 'status': 'Pending'});
    return Scaffold(
      appBar: AppBar(
        title: const Text('Ads Moderation'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: ListView.separated(
        padding: const EdgeInsets.all(12),
        itemCount: pending.length,
        separatorBuilder: (_, __) => const SizedBox(height: 8),
        itemBuilder: (context, i) {
          final p = pending[i];
          return Card(
            child: ListTile(
              leading: const Icon(Icons.photo),
              title: Text(p['shop']!),
              subtitle: Text('By: ${p['user']} • ${p['status']}'),
              trailing: Wrap(
                spacing: 8,
                children: [
                  OutlinedButton(onPressed: () {}, child: const Text('Reject')),
                  FilledButton(onPressed: () {}, child: const Text('Approve')),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}