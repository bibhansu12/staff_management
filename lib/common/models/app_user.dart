enum UserRole { staff, admin }
enum UserStatus { newUser, pending, approved, rejected }

class AppUser {
  final String id;
  final UserRole role;
  final UserStatus status;
  final bool onboarded;

  // New fields
  final String name;
  final String email;
  final String phone;
  final bool profilePhotoUploaded;
  final bool cvUploaded;
  final bool citizenshipUploaded;

  AppUser({
    required this.id,
    required this.role,
    required this.status,
    required this.onboarded,
    this.name = '',
    this.email = '',
    this.phone = '',
    this.profilePhotoUploaded = false,
    this.cvUploaded = false,
    this.citizenshipUploaded = false,
  });

  AppUser copyWith({
    String? id,
    UserRole? role,
    UserStatus? status,
    bool? onboarded,
    String? name,
    String? email,
    String? phone,
    bool? profilePhotoUploaded,
    bool? cvUploaded,
    bool? citizenshipUploaded,
  }) {
    return AppUser(
      id: id ?? this.id,
      role: role ?? this.role,
      status: status ?? this.status,
      onboarded: onboarded ?? this.onboarded,
      name: name ?? this.name,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      profilePhotoUploaded: profilePhotoUploaded ?? this.profilePhotoUploaded,
      cvUploaded: cvUploaded ?? this.cvUploaded,
      citizenshipUploaded: citizenshipUploaded ?? this.citizenshipUploaded,
    );
  }
}