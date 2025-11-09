import 'package:flutter/material.dart';

class AdminTargetsPage extends StatefulWidget {
  const AdminTargetsPage({super.key});
  @override
  State<AdminTargetsPage> createState() => _AdminTargetsPageState();
}

class _AdminTargetsPageState extends State<AdminTargetsPage> {
  final _targets = <Map<String, String>>[
    {'title': 'Visit 10 shops', 'due': 'This week', 'assignee': 'All'},
    {'title': 'Upload 5 ads', 'due': 'Fri', 'assignee': 'User 002'},
  ];

  void _openCreateTarget() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (_) => Padding(
        padding: EdgeInsets.only(
            left: 16, right: 16,
            bottom: MediaQuery.of(context).viewInsets.bottom + 16, top: 16),
        child: const _CreateTargetForm(),
      ),
    ).then((value) {
      if (value is Map<String, String>) {
        setState(() => _targets.add(value));
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ListView.separated(
        padding: const EdgeInsets.fromLTRB(12, 12, 12, 80),
        itemBuilder: (_, i) {
          final t = _targets[i];
          return Card(
            child: ListTile(
              leading: const Icon(Icons.flag),
              title: Text(t['title']!),
              subtitle: Text('Due: ${t['due']} • For: ${t['assignee']}'),
              trailing: IconButton(
                icon: const Icon(Icons.more_vert),
                onPressed: () {},
              ),
            ),
          );
        },
        separatorBuilder: (_, __) => const SizedBox(height: 8),
        itemCount: _targets.length,
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _openCreateTarget,
        icon: const Icon(Icons.add),
        label: const Text('Create Target'),
      ),
    );
  }
}

class _CreateTargetForm extends StatefulWidget {
  const _CreateTargetForm();
  @override
  State<_CreateTargetForm> createState() => _CreateTargetFormState();
}

class _CreateTargetFormState extends State<_CreateTargetForm> {
  final _title = TextEditingController();
  final _due = TextEditingController();
  String _assignee = 'All Staff';

  @override
  void dispose() {
    _title.dispose();
    _due.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        const Text('New Target', style: TextStyle(fontWeight: FontWeight.w700)),
        const SizedBox(height: 12),
        TextField(controller: _title, decoration: const InputDecoration(labelText: 'Title')),
        const SizedBox(height: 8),
        TextField(controller: _due, decoration: const InputDecoration(labelText: 'Due (e.g., 12 Oct)')),
        const SizedBox(height: 8),
        DropdownButtonFormField<String>(
          value: _assignee,
          items: const [
            DropdownMenuItem(value: 'All Staff', child: Text('All Staff')),
            DropdownMenuItem(value: 'Selected Staff', child: Text('Selected Staff')),
          ],
          onChanged: (v) => setState(() => _assignee = v ?? 'All Staff'),
          decoration: const InputDecoration(labelText: 'Assign to'),
        ),
        const SizedBox(height: 16),
        FilledButton(
          onPressed: () {
            if (_title.text.trim().isEmpty) return;
            Navigator.of(context).pop({
              'title': _title.text.trim(),
              'due': _due.text.trim().isEmpty ? 'Soon' : _due.text.trim(),
              'assignee': _assignee,
            });
          },
          child: const Text('Create'),
        ),
      ],
    );
  }
}