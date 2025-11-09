import 'dart:math';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/app_user.dart';

class FakeAuthNotifier extends StateNotifier<AppUser?> {
  FakeAuthNotifier() : super(null);
  final _rand = Random();

  void signInAsStaff() {
    state = AppUser(
      id: 'u${100000 + _rand.nextInt(900000)}',
      role: UserRole.staff,
      status: UserStatus.newUser,
      onboarded: false,
    );
  }

  // Updated: accept fields from the new onboarding form
  void submitOnboarding({
    required String name,
    String email = '',
    String phone = '',
    bool profilePhotoUploaded = false,
    bool cvUploaded = false,
    bool citizenshipUploaded = false,
  }) {
    final u = state;
    if (u == null) return;
    state = u.copyWith(
      name: name,
      email: email,
      phone: phone,
      profilePhotoUploaded: profilePhotoUploaded,
      cvUploaded: cvUploaded,
      citizenshipUploaded: citizenshipUploaded,
      onboarded: true,
      status: UserStatus.pending,
    );
  }

  void approveForPreview() {
    final u = state;
    if (u == null) return;
    state = u.copyWith(status: UserStatus.approved);
  }

  void rejectForPreview() {
    final u = state;
    if (u == null) return;
    state = u.copyWith(status: UserStatus.rejected);
  }

  void signInAsAdmin() {
    state = AppUser(
      id: 'admin1',
      role: UserRole.admin,
      status: UserStatus.approved,
      onboarded: true,
      name: 'Admin',
    );
  }

  void signOut() {
    state = null;
  }
}

final authProvider =
StateNotifierProvider<FakeAuthNotifier, AppUser?>((ref) => FakeAuthNotifier());