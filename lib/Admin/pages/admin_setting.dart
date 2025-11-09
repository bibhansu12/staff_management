import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../common/providers/auth_provider.dart';

class AdminSettingsPage extends ConsumerWidget {
  const AdminSettingsPage({super.key});
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    bool defaultPoints = true;
    final auth = ref.read(authProvider.notifier);
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        SwitchListTile(
          value: defaultPoints,
          onChanged: (_) {},
          title: const Text('Use default points per ad'),
          subtitle: const Text('Change in Firebase later'),
        ),
        ListTile(
          leading: const Icon(Icons.key),
          title: const Text('Join code'),
          subtitle: const Text('Configure after backend'),
          trailing: const Icon(Icons.edit),
          onTap: () {},
        ),
        const SizedBox(height: 8),
        OutlinedButton.icon(
          onPressed: auth.signOut,
          icon: const Icon(Icons.logout),
          label: const Text('Sign out'),
        ),
      ],
    );
  }
}