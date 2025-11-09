import 'package:flutter/material.dart';

class AdminAlertsAdminPage extends StatefulWidget {
  const AdminAlertsAdminPage({super.key});
  @override
  State<AdminAlertsAdminPage> createState() => _AdminAlertsAdminPageState();
}

class _AdminAlertsAdminPageState extends State<AdminAlertsAdminPage> {
  final _alerts = <Map<String, String>>[
    {'title': 'All Hands Meeting', 'body': 'Tomorrow 9:00 AM', 'target': 'All'},
    {'title': 'Zone Update', 'body': 'Check your area', 'target': 'Selected'},
  ];

  void _compose() {
    showDialog(
      context: context,
      builder: (_) => const _ComposeAlertDialog(),
    ).then((value) {
      if (value is Map<String, String>) setState(() => _alerts.insert(0, value));
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ListView.separated(
        padding: const EdgeInsets.fromLTRB(12, 12, 12, 80),
        itemBuilder: (_, i) {
          final a = _alerts[i];
          return Card(
            child: ListTile(
              leading: const Icon(Icons.notifications_active),
              title: Text(a['title']!),
              subtitle: Text('${a['body']} • To: ${a['target']}'),
            ),
          );
        },
        separatorBuilder: (_, __) => const SizedBox(height: 8),
        itemCount: _alerts.length,
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _compose,
        icon: const Icon(Icons.add_alert),
        label: const Text('Send Alert'),
      ),
    );
  }
}

class _ComposeAlertDialog extends StatefulWidget {
  const _ComposeAlertDialog();
  @override
  State<_ComposeAlertDialog> createState() => _ComposeAlertDialogState();
}

class _ComposeAlertDialogState extends State<_ComposeAlertDialog> {
  final _title = TextEditingController();
  final _body = TextEditingController();
  String _target = 'All';

  @override
  void dispose() {
    _title.dispose();
    _body.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Compose Alert'),
      content: SingleChildScrollView(
        child: Column(
          children: [
            TextField(controller: _title, decoration: const InputDecoration(labelText: 'Title')),
            const SizedBox(height: 8),
            TextField(controller: _body, decoration: const InputDecoration(labelText: 'Message')),
            const SizedBox(height: 8),
            DropdownButtonFormField<String>(
              value: _target,
              items: const [
                DropdownMenuItem(value: 'All', child: Text('All Staff')),
                DropdownMenuItem(value: 'Selected', child: Text('Selected Staff')),
              ],
              onChanged: (v) => setState(() => _target = v ?? 'All'),
              decoration: const InputDecoration(labelText: 'Target'),
            ),
          ],
        ),
      ),
      actions: [
        TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel')),
        FilledButton(
          onPressed: () {
            if (_title.text.trim().isEmpty) return;
            Navigator.pop(context, {
              'title': _title.text.trim(),
              'body': _body.text.trim(),
              'target': _target,
            });
          },
          child: const Text('Send'),
        ),
      ],
    );
  }
}