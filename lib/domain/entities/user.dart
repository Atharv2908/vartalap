/// Domain-level user entity — framework-agnostic.
class AppUser {
  final String uid;
  final String phoneNumber;
  final String? displayName;
  final String? photoUrl;

  const AppUser({
    required this.uid,
    required this.phoneNumber,
    this.displayName,
    this.photoUrl,
  });

  AppUser copyWith({
    String? displayName,
    String? photoUrl,
  }) {
    return AppUser(
      uid: uid,
      phoneNumber: phoneNumber,
      displayName: displayName ?? this.displayName,
      photoUrl: photoUrl ?? this.photoUrl,
    );
  }
}

