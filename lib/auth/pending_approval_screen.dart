import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../common/providers/auth_provider.dart';

class PendingApprovalScreen extends ConsumerWidget {
  const PendingApprovalScreen({super.key});
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final auth = ref.read(authProvider.notifier);
    return Scaffold(
      appBar: AppBar(title: const Text('Awaiting Approval')),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.hourglass_top, size: 56),
              const SizedBox(height: 12),
              const Text(
                'Your profile is pending review by admin.',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 16),
              ),
              const SizedBox(height: 24),
              TextButton.icon(
                onPressed: auth.approveForPreview,
                icon: const Icon(Icons.visibility),
                label: const Text('Preview as Approved (dev only)'),
              ),
              const SizedBox(height: 8),
              TextButton(
                onPressed: auth.rejectForPreview,
                child: const Text('Preview Rejected (dev only)'),
              ),
              const SizedBox(height: 16),
              TextButton(
                onPressed: auth.signOut,
                child: const Text('Sign out'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}