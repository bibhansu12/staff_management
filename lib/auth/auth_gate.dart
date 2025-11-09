import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../common/providers/auth_provider.dart';
import '../../common/models/app_user.dart';
import 'auth_screen.dart';
import '../onboarding/onboarding_screen.dart';
import 'pending_approval_screen.dart';
import 'rejected_screen.dart';
import '../staff/shell/staff_shell.dart';
import '../Admin/shell/admin_shell.dart';

class AuthGate extends ConsumerWidget {
  const AuthGate({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = ref.watch(authProvider);
    if (user == null) return const AuthScreen();

    if (user.role == UserRole.staff) {
      if (!user.onboarded) return const OnboardingScreen();
      switch (user.status) {
        case UserStatus.pending:
          return const PendingApprovalScreen();
        case UserStatus.rejected:
          return const RejectedScreen();
        case UserStatus.approved:
          return const StaffShell();
        case UserStatus.newUser:
          return const OnboardingScreen();
      }
    }
    return const AdminShell();
  }
}