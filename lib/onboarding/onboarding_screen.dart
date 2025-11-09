import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../common/providers/auth_provider.dart';

class OnboardingScreen extends ConsumerStatefulWidget {
  const OnboardingScreen({super.key});
  @override
  ConsumerState<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends ConsumerState<OnboardingScreen> {
  final _formKey = GlobalKey<FormState>();
  final _name = TextEditingController();
  final _email = TextEditingController();
  final _phone = TextEditingController();

  bool _profilePhoto = false;
  bool _cv = false;
  bool _citizenship = false;

  @override
  void dispose() {
    _name.dispose();
    _email.dispose();
    _phone.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final auth = ref.read(authProvider.notifier);
    final cs = Theme.of(context).colorScheme;

    Widget uploadButton({
      required String label,
      required bool uploaded,
      required VoidCallback onToggle,
    }) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label.toLowerCase(), style: Theme.of(context).textTheme.bodyMedium),
          const SizedBox(height: 8),
          SizedBox(
            width: double.infinity,
            child: FilledButton.tonalIcon(
              onPressed: onToggle,
              icon: Icon(uploaded ? Icons.check_circle : Icons.upload),
              label: Text(uploaded ? 'uploaded' : 'upload photo'),
              style: FilledButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 14),
              ),
            ),
          ),
        ],
      );
    }

    return Scaffold(
      appBar: AppBar(title: const Text('Onboarding')),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            // Full Name
            Align(
              alignment: Alignment.centerLeft,
              child: Text('Full Name',
                  style: Theme.of(context).textTheme.titleSmall?.copyWith(
                    decoration: TextDecoration.underline,
                    fontWeight: FontWeight.w600,
                  )),
            ),
            const SizedBox(height: 6),
            TextFormField(
              controller: _name,
              decoration: const InputDecoration(
                filled: true,
                labelText: 'Full Name',
              ),
              validator: (v) => (v == null || v.trim().isEmpty) ? 'Required' : null,
            ),
            const SizedBox(height: 12),

            // Email
            Align(
              alignment: Alignment.centerLeft,
              child: Text('Email',
                  style: Theme.of(context).textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.w600,
                  )),
            ),
            const SizedBox(height: 6),
            TextFormField(
              controller: _email,
              decoration: const InputDecoration(
                filled: true,
                labelText: 'Email',
              ),
              keyboardType: TextInputType.emailAddress,
            ),
            const SizedBox(height: 12),

            // Mobile Number
            Align(
              alignment: Alignment.centerLeft,
              child: Text('Mobile Number',
                  style: Theme.of(context).textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.w600,
                  )),
            ),
            const SizedBox(height: 6),
            TextFormField(
              controller: _phone,
              decoration: const InputDecoration(
                filled: true,
                labelText: 'Mobile Number',
              ),
              keyboardType: TextInputType.phone,
              validator: (v) => (v == null || v.trim().isEmpty) ? 'Required' : null,
            ),
            const SizedBox(height: 20),

            // Upload sections (mock toggles)
            Text('upload profile photo', style: Theme.of(context).textTheme.bodyMedium),
            const SizedBox(height: 8),
            SizedBox(
              width: double.infinity,
              child: FilledButton.tonalIcon(
                onPressed: () => setState(() => _profilePhoto = !_profilePhoto),
                icon: Icon(_profilePhoto ? Icons.check_circle : Icons.upload),
                label: Text(_profilePhoto ? 'uploaded' : 'upload photo'),
                style: FilledButton.styleFrom(padding: const EdgeInsets.symmetric(vertical: 14)),
              ),
            ),
            const SizedBox(height: 16),

            Text('upload cv', style: Theme.of(context).textTheme.bodyMedium),
            const SizedBox(height: 8),
            SizedBox(
              width: double.infinity,
              child: FilledButton.tonalIcon(
                onPressed: () => setState(() => _cv = !_cv),
                icon: Icon(_cv ? Icons.check_circle : Icons.upload),
                label: Text(_cv ? 'uploaded' : 'upload photo'),
                style: FilledButton.styleFrom(padding: const EdgeInsets.symmetric(vertical: 14)),
              ),
            ),
            const SizedBox(height: 16),

            Text('upload citizenship', style: Theme.of(context).textTheme.bodyMedium),
            const SizedBox(height: 8),
            SizedBox(
              width: double.infinity,
              child: FilledButton.tonalIcon(
                onPressed: () => setState(() => _citizenship = !_citizenship),
                icon: Icon(_citizenship ? Icons.check_circle : Icons.upload),
                label: Text(_citizenship ? 'uploaded' : 'upload photo'),
                style: FilledButton.styleFrom(padding: const EdgeInsets.symmetric(vertical: 14)),
              ),
            ),
            const SizedBox(height: 24),

            // Submit
            SizedBox(
              width: double.infinity,
              child: FilledButton(
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    auth.submitOnboarding(
                      name: _name.text.trim(),
                      email: _email.text.trim(),
                      phone: _phone.text.trim(),
                      profilePhotoUploaded: _profilePhoto,
                      cvUploaded: _cv,
                      citizenshipUploaded: _citizenship,
                    );
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Submitted for approval')),
                    );
                  }
                },
                style: FilledButton.styleFrom(
                  backgroundColor: Colors.grey.shade600,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                ),
                child: const Text('submit'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}