class UserInfo {
  final int id;
  final String name;
  final String email;
  final String phone;

  UserInfo({
    required this.id,
    required this.name,
    required this.email,
    required this.phone,
  });

  factory UserInfo.fromJson(Map<String, dynamic> json) {
    return UserInfo(
      id: json['id'] ?? 0,
      name: json['name'] ?? '',
      email: json['email'] ?? '',
      phone: json['phone'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {'id': id, 'name': name, 'email': email, 'phone': phone};
  }

  String get displayPhone {
    if (phone.isEmpty) {
      return 'No phone';
    }
    return phone;
  }

  String get displayName {
    if (name.isNotEmpty) {
      return name;
    }
    // Return email username if name is empty
    return email.split('@')[0];
  }

  String get formattedPhone {
    if (phone.isEmpty) {
      return 'No phone';
    }
    return phone;
  }

  bool get hasCompleteProfile {
    return name.isNotEmpty && phone.isNotEmpty;
  }
}
