class UserProfile {
  const UserProfile({
    required this.fullName,
    required this.phoneNumber,
    required this.email,
    required this.city,
  });

  final String fullName;
  final String phoneNumber;
  final String email;
  final String city;

  UserProfile copyWith({
    String? fullName,
    String? phoneNumber,
    String? email,
    String? city,
  }) {
    return UserProfile(
      fullName: fullName ?? this.fullName,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      email: email ?? this.email,
      city: city ?? this.city,
    );
  }

  @override
  bool operator ==(Object other) {
    return other is UserProfile &&
        other.fullName == fullName &&
        other.phoneNumber == phoneNumber &&
        other.email == email &&
        other.city == city;
  }

  @override
  int get hashCode => Object.hash(fullName, phoneNumber, email, city);
}
