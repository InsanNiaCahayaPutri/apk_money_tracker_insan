class UserProfile {
  const UserProfile({
    required this.fullName,
    required this.email,
    required this.role,
    required this.phoneNumber,
    required this.city,
    required this.joinedLabel,
    required this.membershipLabel,
  });

  final String fullName;
  final String email;
  final String role;
  final String phoneNumber;
  final String city;
  final String joinedLabel;
  final String membershipLabel;

  UserProfile copyWith({
    String? fullName,
    String? email,
    String? role,
    String? phoneNumber,
    String? city,
    String? joinedLabel,
    String? membershipLabel,
  }) {
    return UserProfile(
      fullName: fullName ?? this.fullName,
      email: email ?? this.email,
      role: role ?? this.role,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      city: city ?? this.city,
      joinedLabel: joinedLabel ?? this.joinedLabel,
      membershipLabel: membershipLabel ?? this.membershipLabel,
    );
  }
}
