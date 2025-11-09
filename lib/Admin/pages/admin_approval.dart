import 'package:flutter/material.dart';

class AdminApprovalsPage extends StatelessWidget {
  const AdminApprovalsPage({super.key});
  @override
  Widget build(BuildContext context) {
    final demoApplicants = List.generate(5, (i) => {'name': 'User ${i + 1}', 'id': 'u00$i'});
    return ListView.separated(
      padding: const EdgeInsets.all(12),
      itemBuilder: (_, i) {
        final a = demoApplicants[i];
        return Card(
          child: ListTile(
            leading: const CircleAvatar(child: Icon(Icons.person)),
            title: Text(a['name']!),
            subtitle: Text('ID: ${a['id']}'),
            trailing: Wrap(
              spacing: 8,
              children: [
                OutlinedButton(
                  onPressed: () {},
                  child: const Text('Reject'),
                ),
                FilledButton(
                  onPressed: () {},
                  child: const Text('Approve'),
                ),
              ],
            ),
          ),
        );
      },
      separatorBuilder: (_, __) => const SizedBox(height: 8),
      itemCount: demoApplicants.length,
    );
  }
}