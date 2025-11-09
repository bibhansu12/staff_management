import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../common/providers/auth_provider.dart';

class StaffProfilePage extends ConsumerWidget {
  const StaffProfilePage({super.key});
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = ref.watch(authProvider);
    final auth = ref.read(authProvider.notifier);
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        ListTile(
          leading: const CircleAvatar(child: Icon(Icons.person)),
          title: Text(user?.name.isNotEmpty == true ? user!.name : 'Staff Member'),
          subtitle: Text('ID: ${user?.id ?? '-'}'),
          trailing: Chip(label: Text(user?.status.name ?? '')),
        ),
        const Divider(),
        if ((user?.email ?? '').isNotEmpty)
          ListTile(
            leading: const Icon(Icons.email_outlined),
            title: const Text('Email'),
            subtitle: Text(user!.email),
          ),
        if ((user?.phone ?? '').isNotEmpty)
          ListTile(
            leading: const Icon(Icons.phone_outlined),
            title: const Text('Mobile'),
            subtitle: Text(user!.phone),
          ),
        const SizedBox(height: 8),
        const Text('Documents', style: TextStyle(fontWeight: FontWeight.w600)),
        const SizedBox(height: 6),
        Card(
          child: Column(
            children: [
              _docTile('Profile photo', user?.profilePhotoUploaded == true),
              const Divider(height: 1),
              _docTile('CV', user?.cvUploaded == true),
              const Divider(height: 1),
              _docTile('Citizenship', user?.citizenshipUploaded == true),
            ],
          ),
        ),
        const SizedBox(height: 16),
        SwitchListTile(
          value: true,
          onChanged: (_) {},
          title: const Text('Share location'),
          subtitle: const Text('Allow admin to view your live location'),
        ),
        SwitchListTile(
          value: true,
          onChanged: (_) {},
          title: const Text('Notifications'),
          subtitle: const Text('Receive alerts and updates'),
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

  ListTile _docTile(String title, bool uploaded) {
    return ListTile(
      leading: Icon(uploaded ? Icons.check_circle : Icons.radio_button_unchecked,
          color: uploaded ? Colors.green : null),
      title: Text(title),
      trailing: Chip(
        label: Text(uploaded ? 'Uploaded' : 'Missing'),
        backgroundColor: uploaded ? Colors.green.withOpacity(.1) : Colors.red.withOpacity(.1),
      ),
    );
  }
}