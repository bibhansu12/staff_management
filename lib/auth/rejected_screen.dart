import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../common/providers/auth_provider.dart';

class RejectedScreen extends ConsumerWidget {
  const RejectedScreen({super.key});
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final auth = ref.read(authProvider.notifier);
    return Scaffold(
      appBar: AppBar(title: const Text('Application Rejected')),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.cancel_outlined, size: 56, color: Colors.red),
              const SizedBox(height: 12),
              const Text(
                'Your application was rejected.\nPlease contact your admin.',
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 16),
              TextButton(onPressed: auth.signOut, child: const Text('Go to login')),
            ],
          ),
        ),
      ),
    );
  }
}