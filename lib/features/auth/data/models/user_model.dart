import '../../domain/entities/user.dart';

/// Modelo de datos para User con serialización JSON
class UserModel extends User {
  const UserModel({
    super.id,
    required super.name,
    required super.email,
    super.password,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id']?.toString(),
      name: json['name'] ?? '',
      email: json['email'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      if (id != null) 'id': id,
      'name': name,
      'email': email,
      if (password != null) 'password': password,
    };
  }
}
