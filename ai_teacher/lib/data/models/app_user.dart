import '../../core/constants/enums.dart';

class AppUser {
  const AppUser({
    required this.id,
    required this.name,
    required this.email,
    required this.role,
    this.childIds = const [],
    this.classLevel = '1',
  });

  final String id;
  final String name;
  final String email;
  final UserRole role;
  final List<String> childIds;
  final String classLevel;

  Map<String, dynamic> toMap() => {
        'name': name,
        'email': email,
        'role': role.name,
        'childIds': childIds,
        'classLevel': classLevel,
      };

  factory AppUser.fromMap(String id, Map<String, dynamic> map) {
    return AppUser(
      id: id,
      name: map['name'] as String? ?? '',
      email: map['email'] as String? ?? '',
      role: UserRole.values.firstWhere(
        (r) => r.name == map['role'],
        orElse: () => UserRole.student,
      ),
      childIds: List<String>.from(map['childIds'] as List? ?? const []),
      classLevel: map['classLevel'] as String? ?? '1',
    );
  }
}
