import '../../core/constants/enums.dart';

class User {
  final String id;
  final String email;
  final String name;
  final String? photoUrl;
  final String? phone;
  final UserRole role;
  final DateTime createdAt;
  final bool isVerified;

  User({
    required this.id,
    required this.email,
    required this.name,
    this.photoUrl,
    this.phone,
    this.role = UserRole.user,
    required this.createdAt,
    this.isVerified = false,
  });

  Map<String, dynamic> toMap() => {
    'id': id,
    'email': email,
    'name': name,
    'photoUrl': photoUrl,
    'phone': phone,
    'role': role.name,
    'createdAt': createdAt.toIso8601String(),
    'isVerified': isVerified,
  };

  factory User.fromMap(Map<String, dynamic> map) => User(
    id: map['id'] ?? '',
    email: map['email'] ?? '',
    name: map['name'] ?? '',
    photoUrl: map['photoUrl'],
    phone: map['phone'],
    role: UserRole.values.firstWhere(
      (e) => e.name == map['role'],
      orElse: () => UserRole.user,
    ),
    createdAt: DateTime.parse(map['createdAt']),
    isVerified: map['isVerified'] ?? false,
  );
}
