class UserModel {
  final int id;
  final String name;
  final String email;
  final String nationalId;
  final String type;
  final int roleId;

  UserModel({
    required this.id,
    required this.name,
    required this.email,
    required this.nationalId,
    required this.type,
    required this.roleId,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'] ?? 0,
      name: json['name'] ?? "",
      email: json['email'] ?? "",
      nationalId: json['national_id'] ?? "",
      type: json['role_type'] ?? "",
      roleId: json['role_id'] ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'email': email,
      'national_id': nationalId,
      'role_type': type,
    };
  }

  Map<String, dynamic> toJsonForCache() {
    return {
      'id': id,
      'name': name,
      'email': email,
      'national_id': nationalId,
      'role_type': type,
    };
  }

  UserModel copyWith({
    int? id,
    String? name,
    String? email,
    String? nationalId,
    String? type,
    int? roleId,
  }) {
    return UserModel(
      id: id ?? this.id,
      name: name ?? this.name,
      email: email ?? this.email,
      nationalId: nationalId ?? this.nationalId,
      type: type ?? this.type,
      roleId: roleId ?? this.roleId,
    );
  }

  factory UserModel.empty() => UserModel(
    id: 0,
    name: '',
    email: '',
    nationalId: '',
    type: '',
    roleId: 0,
  );
}
