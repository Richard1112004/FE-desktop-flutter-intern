class UserFullInfo {
  final int id;
  final String name;
  final String email;
  final String password;
  final String phone;
  final String province;
  final String street;

  UserFullInfo({
    required this.id,
    required this.name,
    required this.email,
    required this.password,
    required this.phone,
    required this.province,
    required this.street,
  });

  factory UserFullInfo.fromJson(Map<String, dynamic> json) {
    return UserFullInfo(
      id: json['id'] ?? 0,
      name: json['name'] ?? '',
      email: json['email'] ?? '',
      password: json['password'] ?? '',
      phone: json['phone'] ?? '',
      province: json['province'] ?? '',
      street: json['street'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'email': email,
      'password': password,
      'phone': phone,
      'province': province,
      'street': street,
    };
  }

  String get displayName {
    if (name.isNotEmpty) {
      return name;
    }
    return email.split('@')[0];
  }

  String get formattedPhone {
    if (phone.isEmpty) {
      return 'No phone';
    }
    return phone;
  }

  String get fullAddress {
    if (street.isEmpty && province.isEmpty) {
      return 'No address';
    }
    return [street, province].where((s) => s.isNotEmpty).join(', ');
  }

  bool get hasCompleteProfile {
    return name.isNotEmpty && 
           phone.isNotEmpty && 
           (street.isNotEmpty || province.isNotEmpty);
  }
}
